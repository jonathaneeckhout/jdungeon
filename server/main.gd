extends Node
## Start scene of the server.

const ANY_ADDRESS: String = "*"
const OWN_COMPUTER: String = "127.0.0.1"

var port: int = CommandLine.get_option("port", str(Network.DEFAULT_PORT)).to_int()
## For development only: anyone can enter with any name, without a password.
var dev_login: bool = CommandLine.has_option("dev-login")

## How many steps the server has made since it started.
var _step: int = 0
var _characters: OnlineCharacters = OnlineCharacters.new()
## By connection.
var _request_limits: Dictionary[int, RequestLimit] = {}

@onready var _network: Network = $Network
@onready var _map: RunningMap = $RunningMap


func _ready() -> void:
	Engine.physics_ticks_per_second = Network.STEPS_PER_SECOND

	_map.setup(_network)
	_network.request_check = _is_request_allowed
	_network.hello_received.connect(_on_hello_received)
	_network.enter_requested.connect(_on_enter_requested)
	_network.walk_requested.connect(_on_walk_requested)
	_network.time_requested.connect(_on_time_requested)
	(multiplayer as SceneMultiplayer).peer_authentication_failed.connect(_on_peer_refused)
	multiplayer.peer_connected.connect(_on_peer_connected)
	multiplayer.peer_disconnected.connect(_on_peer_disconnected)

	var peer: WebSocketMultiplayerPeer = WebSocketMultiplayerPeer.new()
	var error: Error = peer.create_server(port, OWN_COMPUTER if dev_login else ANY_ADDRESS)
	if error != OK:
		push_error("Cannot listen on port %d: %s" % [port, error_string(error)])
		get_tree().quit(1)
		return
	multiplayer.multiplayer_peer = peer
	print("Server listening on port %d" % port)
	if dev_login:
		print("WARNING: --dev-login: anyone can enter without a password, from this computer only")


func _physics_process(_delta: float) -> void:
	_step += 1
	_map.make_step(_step)


## Returns whether this client has not sent too many requests. A client that keeps sending too
## many is disconnected.
func _is_request_allowed(peer_id: int) -> bool:
	var limit: RequestLimit = _request_limits.get_or_add(peer_id, RequestLimit.new())
	var allowed: bool = limit.allow(Time.get_ticks_usec() / 1_000_000.0)
	if limit.is_flooding():
		# Later, because Godot is still reading from the connection.
		_disconnect_flooding_client.call_deferred(peer_id)
		return false
	return allowed


func _disconnect_flooding_client(peer_id: int) -> void:
	if peer_id in multiplayer.get_peers():
		print("Client %d keeps sending too many requests" % peer_id)
		(multiplayer as SceneMultiplayer).disconnect_peer(peer_id)
		# Godot does not report a client that the server itself disconnects.
		_on_peer_disconnected(peer_id)


func _on_peer_connected(peer_id: int) -> void:
	print("Client %d connected" % peer_id)


func _on_peer_disconnected(peer_id: int) -> void:
	print("Client %d disconnected" % peer_id)
	_request_limits.erase(peer_id)
	var character: OnlineCharacter = _characters.find_by_peer(peer_id)
	if character == null:
		return
	_characters.remove(character)
	_map.remove_character(character.id)
	print("%s left the world" % character.name)


## It has another network version, or left or stayed silent before sending its version.
func _on_peer_refused(peer_id: int) -> void:
	print("Client %d was not let in" % peer_id)


func _on_hello_received(peer_id: int) -> void:
	print("Client %d says hello" % peer_id)
	_network.send_welcome(peer_id)


func _on_enter_requested(peer_id: int, wanted_name: String) -> void:
	var character_name: String = CharacterName.with_capital(wanted_name)
	var problem: String = _find_enter_problem(peer_id, character_name)
	if not problem.is_empty():
		print("Client %d cannot enter: %s" % [peer_id, problem])
		_network.send_enter_refused(peer_id, problem)
		return

	var character: OnlineCharacter = _characters.add(character_name, peer_id)
	print("%s entered the world as character %d" % [character.name, character.id])
	_network.send_entered(peer_id, character.id)
	_map.add_character(character)


func _on_walk_requested(peer_id: int, destination: Vector2) -> void:
	var character: OnlineCharacter = _characters.find_by_peer(peer_id)
	if character != null:
		_map.walk(character.id, destination)


## The client's own time is only sent back, never used.
func _on_time_requested(peer_id: int, sent_at: float) -> void:
	_network.send_time(peer_id, sent_at, _step + Engine.get_physics_interpolation_fraction())


## Returns why this client cannot enter the world, or an empty text if it can.
func _find_enter_problem(peer_id: int, character_name: String) -> String:
	if not dev_login:
		return "This server does not accept logins"
	if _characters.find_by_peer(peer_id) != null:
		return "You are already in the world"
	var problem: String = CharacterName.find_problem(character_name)
	if problem.is_empty() and _characters.find_by_name(character_name) != null:
		return "%s is already in the world" % character_name
	return problem
