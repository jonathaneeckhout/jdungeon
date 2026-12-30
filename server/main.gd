extends Node
## Start scene of the server.

const STEPS_PER_SECOND: int = 20

var port: int = CommandLine.get_option("port", str(Network.DEFAULT_PORT)).to_int()

@onready var _network: Network = $Network


func _ready() -> void:
	Engine.physics_ticks_per_second = STEPS_PER_SECOND

	_network.hello_received.connect(_on_hello_received)
	(multiplayer as SceneMultiplayer).peer_authentication_failed.connect(_on_peer_refused)
	multiplayer.peer_connected.connect(_on_peer_connected)
	multiplayer.peer_disconnected.connect(_on_peer_disconnected)

	var peer: WebSocketMultiplayerPeer = WebSocketMultiplayerPeer.new()
	var error: Error = peer.create_server(port)
	if error != OK:
		push_error("Cannot listen on port %d: %s" % [port, error_string(error)])
		get_tree().quit(1)
		return
	multiplayer.multiplayer_peer = peer
	print("Server listening on port %d" % port)


func _on_peer_connected(peer_id: int) -> void:
	print("Client %d connected" % peer_id)


func _on_peer_disconnected(peer_id: int) -> void:
	print("Client %d disconnected" % peer_id)


## It has another network version, or left or stayed silent before sending its version.
func _on_peer_refused(peer_id: int) -> void:
	print("Client %d was not let in" % peer_id)


func _on_hello_received(peer_id: int) -> void:
	print("Client %d says hello" % peer_id)
	_network.send_welcome(peer_id)
