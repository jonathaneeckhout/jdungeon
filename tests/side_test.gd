class_name SideTest
extends GutTest
## Helps tests that run the real server and client start scenes in one process, each with its
## own connection.

const TIMEOUT: float = 5.0

const ServerMain: PackedScene = preload("res://server/main.tscn")
const ClientMain: PackedScene = preload("res://client/main.tscn")

## Each test file uses another one, so that several can run at the same time.
var _port: int = 0
var _steps_per_second: int
var _sides: Array[Node] = []


func before_each() -> void:
	_steps_per_second = Engine.physics_ticks_per_second


func after_each() -> void:
	for side: Node in _sides:
		_stop_side(side)
	_sides.clear()
	Engine.physics_ticks_per_second = _steps_per_second


func _start_side(
	scene: PackedScene, version: int = Network.VERSION, dev_login: bool = true, delay: int = 0
) -> Node:
	# Each side has a Godot world of its own, as if it were a separate program.
	var side: SubViewport = SubViewport.new()
	add_child_autofree(side)
	get_tree().set_multiplayer(MultiplayerAPI.create_default_interface(), side.get_path())
	var main: Node = scene.instantiate()
	main.set("port", _port)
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
	peer.create_client("ws://localhost:%d" % _port)
	api.multiplayer_peer = peer
	return api


func _authenticate_changed_client(peer_id: int, side: Node, sent_version: String) -> void:
	var api: SceneMultiplayer = side.multiplayer as SceneMultiplayer
	if not sent_version.is_empty():
		api.send_auth(peer_id, sent_version.to_utf8_buffer())
	api.complete_auth(peer_id)


func _stop_side(main: Node) -> void:
	main.process_mode = Node.PROCESS_MODE_DISABLED
	if main.multiplayer.has_multiplayer_peer():
		main.multiplayer.multiplayer_peer.close()


func _wait_for_status(client: Node, status: String) -> bool:
	return await wait_until(func() -> bool: return _get_status(client) == status, TIMEOUT)


func _start_client_at_login(delay: int = 0) -> Node:
	var client: Node = _start_side(ClientMain, Network.VERSION, true, delay)
	assert_true(await _wait_for_status(client, "Connected"))
	return client


func _start_client_in_world(character_name: String, delay: int = 0) -> Node:
	var client: Node = await _start_client_at_login(delay)
	_enter(client, character_name)
	var in_world: Callable = func() -> bool: return _get_world(client).visible
	assert_true(await wait_until(in_world, TIMEOUT), "%s is in the world" % character_name)
	return client


func _enter(client: Node, character_name: String) -> void:
	(_get_login_screen(client).get_node("%Name") as LineEdit).text = character_name
	(_get_login_screen(client).get_node("%Enter") as Button).pressed.emit()


func _wait_for_names(client: Node, names: Array[String]) -> bool:
	return await wait_until(func() -> bool: return _get_names(client) == names, TIMEOUT)


## Returns the names above the characters that this client shows, in alphabetical order.
func _get_names(client: Node) -> Array[String]:
	var names: Array[String] = []
	for character: Node in _get_world(client).get_node("Characters").get_children():
		names.append((character.get_node("Name") as Label).text)
	names.sort()
	return names


## Returns where this client shows the character with this name, in metres.
func _get_spot(client: Node, character_name: String) -> Vector2:
	for character: Node2D in _get_world(client).get_node("Characters").get_children():
		if (character.get_node("Name") as Label).text == character_name:
			return WorldScale.to_metres(character.position)
	return Vector2.INF


func _wait_for_spot(client: Node, character_name: String, spot: Vector2) -> bool:
	var is_there: Callable = func() -> bool:
		return _get_spot(client, character_name).distance_to(spot) < 0.1
	return await wait_until(is_there, TIMEOUT)


func _wait_for_problem(client: Node, problem: String) -> bool:
	var label: Label = _get_login_screen(client).get_node("%Problem")
	return await wait_until(func() -> bool: return label.text == problem, TIMEOUT)


func _get_login_screen(client: Node) -> LoginScreen:
	return client.get_node("%LoginScreen")


func _get_world(client: Node) -> World:
	return client.get_node("%World")


func _get_status(client: Node) -> String:
	return (client.get_node("%Status") as Label).text


func _get_try_again(client: Node) -> Button:
	return client.get_node("%TryAgain")
