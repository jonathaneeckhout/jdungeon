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


func test_both_start_scenes_have_the_network_at_the_same_path() -> void:
	assert_eq(_get_network_path(ServerMain), "Main/Network")
	assert_eq(_get_network_path(ClientMain), "Main/Network")


func _start_side(scene: PackedScene, version: int = Network.VERSION) -> Node:
	var side: Node = Node.new()
	add_child_autofree(side)
	get_tree().set_multiplayer(MultiplayerAPI.create_default_interface(), side.get_path())
	var main: Node = scene.instantiate()
	main.set("port", PORT)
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
