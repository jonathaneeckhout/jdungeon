extends Node
## Start scene of the player's game.

var address: String = CommandLine.get_option("address", Network.DEFAULT_ADDRESS)
var port: int = CommandLine.get_option("port", str(Network.DEFAULT_PORT)).to_int()

@onready var _network: Network = $Network
@onready var _status: Label = $Status


func _ready() -> void:
	_network.welcome_received.connect(_on_welcome_received)
	multiplayer.connected_to_server.connect(_on_connected_to_server)
	multiplayer.connection_failed.connect(_on_connection_failed)
	multiplayer.server_disconnected.connect(_on_server_disconnected)

	var url: String = "ws://%s:%d" % [address, port]
	_show_status("Connecting to %s" % url)
	var peer: WebSocketMultiplayerPeer = WebSocketMultiplayerPeer.new()
	var error: Error = peer.create_client(url)
	if error != OK:
		_show_status("Cannot connect: %s" % error_string(error))
		return
	multiplayer.multiplayer_peer = peer


func _show_status(text: String) -> void:
	_status.text = text
	print(text)


func _on_connected_to_server() -> void:
	_network.send_hello()


func _on_welcome_received() -> void:
	_show_status("Connected")


func _on_connection_failed() -> void:
	_show_status("The server does not answer")


func _on_server_disconnected() -> void:
	_show_status("Connection lost")
