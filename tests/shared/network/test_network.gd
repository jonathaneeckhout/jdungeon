extends GutTest
## Runs the real server and client start scenes in one process, each with its own
## connection.

const PORT: int = 19080
const TIMEOUT: float = 5.0

const ServerMain: PackedScene = preload("res://server/main.tscn")
const ClientMain: PackedScene = preload("res://client/main.tscn")

var _steps_per_second: int
var _sides: Array[Node] = []


func before_each() -> void:
	_steps_per_second = Engine.physics_ticks_per_second


func after_each() -> void:
	for side: Node in _sides:
		_stop_side(side)
	_sides.clear()
	Engine.physics_ticks_per_second = _steps_per_second


func test_client_is_welcomed_by_server() -> void:
	var server: Node = _start_side(ServerMain)
	var client: Node = _start_side(ClientMain)
	var server_network: Network = server.get_node("Network")
	var client_network: Network = client.get_node("Network")
	watch_signals(server_network)

	var welcomed: bool = await wait_for_signal(client_network.welcome_received, TIMEOUT)

	assert_true(welcomed, "the client receives the welcome")
	assert_signal_emitted_with_parameters(
		server_network, "hello_received", [client.multiplayer.get_unique_id()]
	)
	assert_eq(_get_status(client), "Connected")
	assert_false(_get_try_again(client).visible, "there is nothing to try again")


func test_two_clients_are_welcomed() -> void:
	var server: Node = _start_side(ServerMain)
	var clients: Array[Node] = [_start_side(ClientMain), _start_side(ClientMain)]

	for client: Node in clients:
		assert_true(await _wait_for_status(client, "Connected"))
	assert_eq(server.multiplayer.get_peers().size(), 2)


func test_client_with_another_version_is_refused(
	version: int = use_parameters([Network.VERSION - 1, Network.VERSION + 1])
) -> void:
	var server: Node = _start_side(ServerMain)
	var server_network: Network = server.get_node("Network")
	watch_signals(server_network)
	watch_signals(server.multiplayer)
	var client: Node = _start_side(ClientMain, version)

	assert_true(await _wait_for_status(client, "An update of the game is needed"))
	assert_false(_get_try_again(client).visible, "trying again does not help")
	assert_false(client.multiplayer.has_multiplayer_peer(), "the client has left")

	# Long enough for a hello or a wrong "Connection lost" to arrive.
	await wait_seconds(0.5)
	assert_eq(_get_status(client), "An update of the game is needed")
	assert_signal_emitted(server.multiplayer, "peer_authentication_failed")
	assert_signal_not_emitted(server_network, "hello_received")
	assert_signal_not_emitted(server.multiplayer, "peer_connected")


func test_server_drops_a_changed_client_that_stays(
	sent_version: String = use_parameters(["", "another version"])
) -> void:
	var server: Node = _start_side(ServerMain)
	(server.multiplayer as SceneMultiplayer).auth_timeout = 0.5
	watch_signals(server.get_node("Network"))
	watch_signals(server.multiplayer)
	var client: SceneMultiplayer = _start_changed_client(sent_version)
	watch_signals(client)

	assert_true(await wait_for_signal(client.server_disconnected, TIMEOUT), "it is dropped")
	assert_signal_emitted(client, "peer_authenticating", "it was connected first")
	assert_signal_emitted(server.multiplayer, "peer_authentication_failed")
	assert_signal_not_emitted(server.multiplayer, "peer_connected")
	assert_signal_not_emitted(server.get_node("Network"), "hello_received")


func test_try_again_when_the_server_does_not_answer() -> void:
	var client: Node = _start_side(ClientMain)
	assert_true(await _wait_for_status(client, "The server does not answer"))
	assert_true(_get_try_again(client).visible)

	_start_side(ServerMain)
	_get_try_again(client).pressed.emit()

	assert_true(await _wait_for_status(client, "Connected"))
	assert_false(_get_try_again(client).visible)


func test_try_again_when_the_connection_is_lost() -> void:
	var server: Node = _start_side(ServerMain)
	var client: Node = _start_side(ClientMain)
	assert_true(await _wait_for_status(client, "Connected"))

	_stop_side(server)
	assert_true(await _wait_for_status(client, "Connection lost"))
	assert_true(_get_try_again(client).visible)

	_start_side(ServerMain)
	_get_try_again(client).pressed.emit()

	assert_true(await _wait_for_status(client, "Connected"))
	assert_false(_get_try_again(client).visible)


func test_players_in_the_world_see_each_other() -> void:
	_start_side(ServerMain)
	var anna: Node = await _start_client_in_world("anna")
	assert_true(await _wait_for_list(anna, ["Anna (you)"]))
	assert_false(_get_login_screen(anna).visible)

	var bert: Node = await _start_client_in_world("BERT")
	assert_true(await _wait_for_list(bert, ["Anna", "Bert (you)"]))
	assert_true(await _wait_for_list(anna, ["Anna (you)", "Bert"]))


func test_a_name_can_be_used_again_after_its_player_left() -> void:
	_start_side(ServerMain)
	var anna: Node = await _start_client_in_world("Anna")
	var bert: Node = await _start_client_in_world("Bert")
	assert_true(await _wait_for_list(anna, ["Anna (you)", "Bert"]))

	_stop_side(bert)
	assert_true(await _wait_for_list(anna, ["Anna (you)"]))

	await _start_client_in_world("Bert")
	assert_true(await _wait_for_list(anna, ["Anna (you)", "Bert"]))


func test_a_refused_name_says_why_and_can_be_corrected() -> void:
	_start_side(ServerMain)
	var anna: Node = await _start_client_in_world("Anna")
	var other: Node = await _start_client_at_login()

	_enter(other, "anna")
	assert_true(await _wait_for_problem(other, "Anna is already in the world"))
	_enter(other, "Al")
	assert_true(await _wait_for_problem(other, "A name has 3 to 16 letters"))
	_enter(other, "Bert2")
	assert_true(await _wait_for_problem(other, "A name has only letters from A to Z"))
	assert_true(_get_login_screen(other).visible)
	assert_true(await _wait_for_list(anna, ["Anna (you)"]))

	_enter(other, "Bert")
	assert_true(await _wait_for_list(other, ["Anna", "Bert (you)"]))


func test_a_changed_client_cannot_enter_twice() -> void:
	_start_side(ServerMain)
	var anna: Node = await _start_client_in_world("Anna")
	assert_true(await _wait_for_list(anna, ["Anna (you)"]))
	var network: Network = anna.get_node("Network")
	watch_signals(network)

	network.send_enter("Bert")

	assert_true(await wait_for_signal(network.enter_refused, TIMEOUT))
	assert_signal_emitted_with_parameters(
		network, "enter_refused", ["You are already in the world"]
	)
	assert_signal_not_emitted(network, "character_appeared")


func test_a_changed_client_cannot_send_a_request_to_another_client() -> void:
	_start_side(ServerMain)
	var anna: Node = await _start_client_in_world("Anna")
	var bert: Node = await _start_client_in_world("Bert")
	var anna_network: Network = anna.get_node("Network")
	var bert_network: Network = bert.get_node("Network")
	watch_signals(anna_network)

	bert_network._request_enter.rpc_id(anna.multiplayer.get_unique_id(), "Carl")

	await wait_seconds(0.5)
	assert_signal_not_emitted(anna_network, "enter_requested")


func test_nobody_can_enter_without_the_development_login() -> void:
	_start_side(ServerMain, Network.VERSION, false)
	var client: Node = await _start_client_at_login()

	_enter(client, "Anna")

	assert_true(await _wait_for_problem(client, "This server does not accept logins"))
	assert_true(_get_login_screen(client).visible)
	assert_false(_get_online_list(client).visible)


func test_a_lost_connection_leads_back_to_the_login_screen() -> void:
	var server: Node = _start_side(ServerMain)
	var anna: Node = await _start_client_in_world("Anna")
	_stop_side(server)
	assert_true(await _wait_for_status(anna, "Connection lost"))
	assert_false(_get_online_list(anna).visible)
	assert_false(_get_login_screen(anna).visible)

	_start_side(ServerMain)
	_get_try_again(anna).pressed.emit()

	assert_true(await _wait_for_status(anna, "Connected"))
	assert_true(_get_login_screen(anna).visible)
	_enter(anna, "Anna")
	assert_true(await _wait_for_list(anna, ["Anna (you)"]))


func test_clients_with_and_without_delay_know_the_same_server_step() -> void:
	var server: Node = _start_side(ServerMain)
	var fast: Node = _start_side(ClientMain)
	var slow: Node = _start_side(ClientMain, Network.VERSION, true, 200)
	assert_true(await _wait_for_status(fast, "Connected"))
	assert_true(await _wait_for_status(slow, "Connected"))
	await wait_seconds(1.5)

	var fast_clock: ServerClock = fast.get("_clock")
	var slow_clock: ServerClock = slow.get("_clock")
	var now: float = Time.get_ticks_usec() / 1_000_000.0
	assert_between(fast_clock.get_delay(), 0.0, 0.1)
	assert_between(slow_clock.get_delay(), 0.2, 0.3)
	# One step is 0.05 seconds.
	assert_almost_eq(fast_clock.get_step(now), float(server.get("_step")), 2.0)
	assert_almost_eq(slow_clock.get_step(now), fast_clock.get_step(now), 1.0)
	assert_true((slow.get_node("%ClockText") as Label).visible)

	_stop_side(server)
	assert_true(await _wait_for_status(slow, "Connection lost"))
	await wait_process_frames(2)
	assert_false((slow.get_node("%ClockText") as Label).visible, "nothing is known any more")


func test_both_start_scenes_have_the_network_at_the_same_path() -> void:
	assert_eq(_get_network_path(ServerMain), "Main/Network")
	assert_eq(_get_network_path(ClientMain), "Main/Network")


func _start_side(
	scene: PackedScene, version: int = Network.VERSION, dev_login: bool = true, delay: int = 0
) -> Node:
	var side: Node = Node.new()
	add_child_autofree(side)
	get_tree().set_multiplayer(MultiplayerAPI.create_default_interface(), side.get_path())
	var main: Node = scene.instantiate()
	main.set("port", PORT)
	if scene == ServerMain:
		main.set("dev_login", dev_login)
	else:
		main.set("delay", delay)
	(main.get_node("Network") as Network).version = version
	side.add_child(main)
	_sides.append(main)
	return main


## Starts a client that accepts every server, and sends [param sent_version] as its
## version, or nothing if that is empty.
func _start_changed_client(sent_version: String) -> SceneMultiplayer:
	var side: Node = Node.new()
	add_child_autofree(side)
	_sides.append(side)
	var api: SceneMultiplayer = SceneMultiplayer.new()
	get_tree().set_multiplayer(api, side.get_path())
	api.auth_callback = func(_peer_id: int, _data: PackedByteArray) -> void: pass
	api.peer_authenticating.connect(_authenticate_changed_client.bind(side, sent_version))
	var peer: WebSocketMultiplayerPeer = WebSocketMultiplayerPeer.new()
	peer.create_client("ws://localhost:%d" % PORT)
	api.multiplayer_peer = peer
	return api


func _authenticate_changed_client(peer_id: int, side: Node, sent_version: String) -> void:
	var api: SceneMultiplayer = side.multiplayer as SceneMultiplayer
	if not sent_version.is_empty():
		api.send_auth(peer_id, sent_version.to_utf8_buffer())
	api.complete_auth(peer_id)


func _stop_side(main: Node) -> void:
	if main.multiplayer.has_multiplayer_peer():
		main.multiplayer.multiplayer_peer.close()


func _wait_for_status(client: Node, status: String) -> bool:
	return await wait_until(func() -> bool: return _get_status(client) == status, TIMEOUT)


func _start_client_at_login() -> Node:
	var client: Node = _start_side(ClientMain)
	assert_true(await _wait_for_status(client, "Connected"))
	return client


func _start_client_in_world(character_name: String) -> Node:
	var client: Node = await _start_client_at_login()
	_enter(client, character_name)
	var in_world: Callable = func() -> bool: return _get_online_list(client).visible
	assert_true(await wait_until(in_world, TIMEOUT), "%s is in the world" % character_name)
	return client


func _enter(client: Node, character_name: String) -> void:
	(_get_login_screen(client).get_node("%Name") as LineEdit).text = character_name
	(_get_login_screen(client).get_node("%Enter") as Button).pressed.emit()


func _wait_for_list(client: Node, names: Array[String]) -> bool:
	var expected: String = "\n".join(["In the world:"] + names)
	return await wait_until(
		func() -> bool: return _get_online_list(client).text == expected, TIMEOUT
	)


func _wait_for_problem(client: Node, problem: String) -> bool:
	var label: Label = _get_login_screen(client).get_node("%Problem")
	return await wait_until(func() -> bool: return label.text == problem, TIMEOUT)


func _get_login_screen(client: Node) -> LoginScreen:
	return client.get_node("%LoginScreen")


func _get_online_list(client: Node) -> OnlineList:
	return client.get_node("%OnlineList")


func _get_status(client: Node) -> String:
	return (client.get_node("%Status") as Label).text


func _get_try_again(client: Node) -> Button:
	return client.get_node("%TryAgain")


func _get_network_path(scene: PackedScene) -> String:
	var main: Node = autofree(scene.instantiate())
	for child: Node in main.get_children():
		if child is Network:
			return "%s/%s" % [main.name, child.name]
	return ""
