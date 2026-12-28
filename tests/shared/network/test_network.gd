extends GutTest
## Runs the real server and client start scenes in one process, each with its own
## connection.

const PORT: int = 19080
const TIMEOUT: float = 5.0

const ServerMain: PackedScene = preload("res://server/main.tscn")
const ClientMain: PackedScene = preload("res://client/main.tscn")

var _steps_per_second: int


func before_each() -> void:
	_steps_per_second = Engine.physics_ticks_per_second


func after_each() -> void:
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
	assert_eq((client.get_node("Status") as Label).text, "Connected")

	client.multiplayer.multiplayer_peer.close()
	server.multiplayer.multiplayer_peer.close()


func test_both_start_scenes_have_the_network_at_the_same_path() -> void:
	assert_eq(_get_network_path(ServerMain), "Main/Network")
	assert_eq(_get_network_path(ClientMain), "Main/Network")


func _start_side(scene: PackedScene) -> Node:
	var side: Node = Node.new()
	add_child_autofree(side)
	get_tree().set_multiplayer(MultiplayerAPI.create_default_interface(), side.get_path())
	var main: Node = scene.instantiate()
	main.set("port", PORT)
	side.add_child(main)
	return main


func _get_network_path(scene: PackedScene) -> String:
	var main: Node = autofree(scene.instantiate())
	for child: Node in main.get_children():
		if child is Network:
			return "%s/%s" % [main.name, child.name]
	return ""
