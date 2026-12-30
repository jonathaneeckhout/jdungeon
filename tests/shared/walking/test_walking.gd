extends SideTest
## Players who walk, over real connections.

## Where characters enter the test map, in metres.
const ARRIVAL: Vector2 = Vector2(10, 15)


func before_all() -> void:
	_port = 19082


func test_players_see_each_other_walk() -> void:
	_start_side(ServerMain)
	var anna: Node = await _start_client_in_world("Anna")
	var bert: Node = await _start_client_in_world("Bert")
	assert_true(await _wait_for_names(anna, ["Anna", "Bert"]))
	assert_eq(_get_spot(anna, "Anna"), ARRIVAL)

	_click(anna, ARRIVAL + Vector2(3, 0))

	assert_true(await _wait_for_spot(anna, "Anna", ARRIVAL + Vector2(3, 0)))
	assert_true(await _wait_for_spot(bert, "Anna", ARRIVAL + Vector2(3, 0)))
	assert_eq(_get_spot(bert, "Bert"), ARRIVAL)
	var camera: Camera2D = _get_world(anna).get_node("Camera")
	assert_eq(WorldScale.to_metres(camera.position), _get_spot(anna, "Anna"))


func test_a_player_far_away_disappears_and_comes_back() -> void:
	var server: Node = _start_side(ServerMain)
	var anna: Node = await _start_client_in_world("Anna")
	var bert: Node = await _start_client_in_world("Bert")
	assert_true(await _wait_for_names(anna, ["Anna", "Bert"]))
	var walker: Walker = _get_walker(server, "Bert")

	walker.position = ARRIVAL + Vector2(35, 0)
	assert_true(await _wait_for_names(anna, ["Anna"]))
	assert_true(await _wait_for_names(bert, ["Bert"]))

	walker.position = ARRIVAL + Vector2(20, 0)
	assert_true(await _wait_for_names(anna, ["Anna", "Bert"]))
	assert_eq(_get_spot(anna, "Bert"), ARRIVAL + Vector2(20, 0), "it appears in the right place")


func test_false_destinations_do_no_harm() -> void:
	var server: Node = _start_side(ServerMain)
	var anna: Node = await _start_client_in_world("Anna")
	var network: Network = anna.get_node("Network")
	var walker: Walker = _get_walker(server, "Anna")

	network.send_walk(Vector2(NAN, 1))
	network.send_walk(Vector2(INF, -INF))
	await wait_seconds(0.3)
	assert_eq(walker.position, ARRIVAL)

	network.send_walk(Vector2(-1e30, ARRIVAL.y))
	await wait_seconds(0.3)
	assert_true(walker.position.is_finite())
	assert_between(walker.position.distance_to(ARRIVAL), 0.1, 3.0)


func test_a_client_without_a_character_cannot_walk() -> void:
	var server: Node = _start_side(ServerMain)
	var client: Node = await _start_client_at_login()
	watch_signals(server.get_node("Network"))
	(client.get_node("Network") as Network).send_walk(Vector2.ZERO)
	assert_true(await wait_for_signal(server.get_node("Network").walk_requested, TIMEOUT))


func test_flooding_does_not_make_a_player_faster_and_ends_in_a_disconnect() -> void:
	var server: Node = _start_side(ServerMain)
	var anna: Node = await _start_client_in_world("Anna")
	var bert: Node = await _start_client_in_world("Bert")
	var network: Network = anna.get_node("Network")
	var walker: Walker = _get_walker(server, "Anna")
	var first_step: int = server.get("_step")

	var started_at: int = Time.get_ticks_msec()
	while _get_status(anna) == "Connected" and Time.get_ticks_msec() - started_at < 10_000:
		for request: int in 10:
			network.send_walk(ARRIVAL + Vector2(0, 20))
		await wait_process_frames(1)
		var walked: float = (int(server.get("_step")) - first_step) * 4.5 / 20.0
		if walker.position.distance_to(ARRIVAL) > walked + 0.01:
			fail_test("too fast")
			break

	assert_eq(_get_status(anna), "Connection lost")
	assert_gt(walker.position.distance_to(ARRIVAL), 5.0, "it did walk")
	assert_true(await _wait_for_names(bert, ["Bert"]))
	assert_eq(_get_status(bert), "Connected")


func test_the_own_character_reacts_at_once_and_does_not_jerk() -> void:
	var server: Node = _start_side(ServerMain)
	var anna: Node = await _start_client_in_world("Anna", 300)
	assert_true(await _wait_for_names(anna, ["Anna"]))
	# Lets the map get ready, and the clock measure the delay.
	await wait_seconds(1.0)
	var goal: Vector2 = ARRIVAL + Vector2(4, 0)

	_click(anna, goal)
	await wait_seconds(0.12)
	assert_gt(_get_spot(anna, "Anna").x, ARRIVAL.x + 0.2, "it walks already")
	assert_eq(_get_walker(server, "Anna").position, ARRIVAL, "the server does not know yet")

	var last: float = 0.0
	var started_at: int = Time.get_ticks_msec()
	while Time.get_ticks_msec() - started_at < 2000:
		await wait_process_frames(1)
		var x: float = _get_spot(anna, "Anna").x
		if x < last - 0.001:
			fail_test("it went back from %f to %f" % [last, x])
			break
		last = x
	assert_almost_eq(_get_spot(anna, "Anna"), goal, Vector2.ONE * 0.01)
	assert_almost_eq(_get_walker(server, "Anna").position, goal, Vector2.ONE * 0.01)


func test_another_character_moves_evenly_and_stops_in_the_same_place() -> void:
	_start_side(ServerMain)
	var anna: Node = await _start_client_in_world("Anna")
	var bert: Node = await _start_client_in_world("Bert", 300)
	assert_true(await _wait_for_names(bert, ["Anna", "Bert"]))
	await wait_seconds(1.0)
	var goal: Vector2 = ARRIVAL + Vector2(6, 0)
	_click(anna, goal)

	var last: float = ARRIVAL.x
	var last_at: float = Time.get_ticks_usec() / 1_000_000.0
	var standing: float = 0.0
	while last < goal.x - 0.01 and standing < TIMEOUT:
		await wait_process_frames(1)
		var now: float = Time.get_ticks_usec() / 1_000_000.0
		var x: float = _get_spot(bert, "Anna").x
		var is_on_the_way: bool = last > ARRIVAL.x + 0.1 and x < goal.x - 0.5
		if is_on_the_way and now - last_at > 0.001 and x <= last:
			fail_test("it stopped or went back at %f" % x)
			break
		standing = standing + now - last_at if x == last else 0.0
		last = x
		last_at = now
	assert_true(await _wait_for_spot(bert, "Anna", goal))
	assert_true(await _wait_for_spot(anna, "Anna", goal))


func test_false_positions_do_not_make_a_player_faster() -> void:
	var server: Node = _start_side(ServerMain)
	var anna: Node = await _start_client_in_world("Anna")
	var bert: Node = await _start_client_in_world("Bert")
	assert_true(await _wait_for_names(bert, ["Anna", "Bert"]))
	var network: Network = anna.get_node("Network")
	var walker: Walker = _get_walker(server, "Anna")
	var id: int = _get_world(anna).get("_own_id")
	var goal: Vector2 = ARRIVAL + Vector2(0, 8)
	var false_ids: PackedInt32Array = [id]
	var false_spots: PackedVector2Array = [goal]
	var first_step: int = server.get("_step")

	# Claims to be at the goal already, in its own game and in messages to the server.
	_click(anna, goal)
	for time: int in 5:
		var own_walk: OwnWalk = _get_world(anna).get("_own_walk")
		(own_walk.get("_walker") as Walker).position = goal
		network.send_positions(1, first_step + 1000, false_ids, false_spots)
		network.send_character_appeared(1, id, "Anna", goal)
		await wait_seconds(0.1)
		var walked: float = (int(server.get("_step")) - first_step) * 4.5 / 20.0
		assert_lte(walker.position.distance_to(ARRIVAL), walked + 0.01)
	assert_engine_error_count(10, "Godot refuses every message that only the server may send")
	assert_gt(walker.position.distance_to(ARRIVAL), 0.5, "it did walk")
	assert_lt(_get_spot(bert, "Anna").distance_to(ARRIVAL), 3.0, "others see the truth")
	assert_true(await _wait_for_spot(anna, "Anna", goal), "its own game is corrected")


func _click(client: Node, spot: Vector2) -> void:
	(_get_world(client).get_node("WalkInput") as WalkInput).walk_requested.emit(spot)


func _get_walker(server: Node, character_name: String) -> Walker:
	for child: Node in server.get_node("RunningMap").get_children():
		var character: PlayerCharacter = child as PlayerCharacter
		if character != null and character.online.name == character_name:
			return character.walker
	return null
