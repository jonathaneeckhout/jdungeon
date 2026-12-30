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

	_get_world(anna).walk_requested.emit(ARRIVAL + Vector2(3, 0))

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


func _get_walker(server: Node, character_name: String) -> Walker:
	for child: Node in server.get_node("RunningMap").get_children():
		var character: PlayerCharacter = child as PlayerCharacter
		if character != null and character.online.name == character_name:
			return character.walker
	return null
