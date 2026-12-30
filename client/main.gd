extends Node
## Start scene of the player's game.

var address: String = CommandLine.get_option("address", Network.DEFAULT_ADDRESS)
var port: int = CommandLine.get_option("port", str(Network.DEFAULT_PORT)).to_int()

var _was_connected: bool = false

@onready var _network: Network = $Network
@onready var _status: Label = %Status
@onready var _try_again: Button = %TryAgain
@onready var _login_screen: LoginScreen = %LoginScreen
@onready var _online_list: OnlineList = %OnlineList


func _ready() -> void:
	_network.welcome_received.connect(_on_welcome_received)
	_network.version_refused.connect(_on_version_refused)
	_network.entered.connect(_on_entered)
	_network.enter_refused.connect(_login_screen.show_problem)
	_network.character_appeared.connect(_online_list.add_character)
	_network.character_disappeared.connect(_online_list.remove_character)
	_login_screen.enter_pressed.connect(_network.send_enter)
	multiplayer.connected_to_server.connect(_on_connected_to_server)
	multiplayer.connection_failed.connect(_on_connection_ended)
	multiplayer.server_disconnected.connect(_on_connection_ended)
	_try_again.pressed.connect(_connect_to_server)
	_connect_to_server()


func _connect_to_server() -> void:
	_was_connected = false
	_try_again.hide()
	var url: String = "ws://%s:%d" % [address, port]
	_show_status("Connecting to %s" % url)
	var peer: WebSocketMultiplayerPeer = WebSocketMultiplayerPeer.new()
	var error: Error = peer.create_client(url)
	if error != OK:
		_show_status("Cannot connect: %s" % error_string(error))
		_try_again.show()
		return
	multiplayer.multiplayer_peer = peer


func _leave_because_outdated() -> void:
	var peer: MultiplayerPeer = multiplayer.multiplayer_peer
	# Taken away first, so that closing it is not reported as a lost connection.
	multiplayer.multiplayer_peer = null
	peer.close()
	# No "Try again", because this version of the game will be refused every time.
	_try_again.hide()
	_show_status("An update of the game is needed")


func _show_status(text: String) -> void:
	_status.text = text
	print(text)


func _on_connected_to_server() -> void:
	_was_connected = true
	_network.send_hello()


func _on_welcome_received() -> void:
	_show_status("Connected")
	_login_screen.open()


func _on_entered(character_id: int) -> void:
	_login_screen.hide()
	_online_list.open(character_id)


func _on_version_refused(_peer_id: int) -> void:
	# Godot crashes if the connection is taken away while it is still reading from it.
	_leave_because_outdated.call_deferred()


func _on_connection_ended() -> void:
	_login_screen.hide()
	_online_list.hide()
	_show_status("Connection lost" if _was_connected else "The server does not answer")
	_try_again.show()
