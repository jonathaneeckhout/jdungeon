class_name Network
extends Node
## Declares every message between client and server.
##
## The client and server start scenes both include this scene as [code]Main/Network[/code],
## because Godot delivers a message to the node with the same path on the other side.
## Received messages are passed on as signals, so this script knows neither side.
##
## Before any message, both sides send each other their network version. Godot numbers the
## messages, so between two versions a message can arrive as a different one.

## Server: a client says hello.
signal hello_received(peer_id: int)
## Client: the server has answered the hello.
signal welcome_received
## Server: a client wants to enter the world with this name.
signal enter_requested(peer_id: int, character_name: String)
## Client: the player is in the world as the character with this id.
signal entered(character_id: int)
## Client: the player cannot enter the world with that name.
signal enter_refused(reason: String)
## Client: a character is in the world. The player's own character is reported too.
signal character_appeared(character_id: int, character_name: String)
## Client: a character is no longer in the world.
signal character_disappeared(character_id: int)
## Server: a client asks for the server's time.
signal time_requested(peer_id: int, sent_at: float)
## Client: the server was at this step when it answered the question sent at that time.
signal time_received(sent_at: float, server_step: float)
## Both: the other side has another network version. No message can be sent to it.
signal version_refused(peer_id: int)

## Raise this in every pull request that adds, removes or changes a message.
const VERSION: int = 3
## Both sides count time in steps of the server.
const STEPS_PER_SECOND: int = 20
const DEFAULT_ADDRESS: String = "localhost"
const DEFAULT_PORT: int = 9080

## The version this side reports. Only tests change it.
var version: int = VERSION


func _ready() -> void:
	var api: SceneMultiplayer = multiplayer as SceneMultiplayer
	api.auth_callback = _on_version_received
	api.peer_authenticating.connect(_on_peer_authenticating)


## Client: say hello to the server.
func send_hello() -> void:
	_request_hello.rpc_id(MultiplayerPeer.TARGET_PEER_SERVER)


## Server: answer the hello of one client.
func send_welcome(peer_id: int) -> void:
	_receive_welcome.rpc_id(peer_id)


## Client: ask to enter the world with this name.
func send_enter(character_name: String) -> void:
	_request_enter.rpc_id(MultiplayerPeer.TARGET_PEER_SERVER, character_name)


## Server: tell one client that it is in the world as this character.
func send_entered(peer_id: int, character_id: int) -> void:
	_receive_entered.rpc_id(peer_id, character_id)


## Server: tell one client why it cannot enter the world.
func send_enter_refused(peer_id: int, reason: String) -> void:
	_receive_enter_refused.rpc_id(peer_id, reason)


## Server: tell one client that a character is in the world.
func send_character_appeared(peer_id: int, character_id: int, character_name: String) -> void:
	_receive_character_appeared.rpc_id(peer_id, character_id, character_name)


## Server: tell one client that a character is no longer in the world.
func send_character_disappeared(peer_id: int, character_id: int) -> void:
	_receive_character_disappeared.rpc_id(peer_id, character_id)


## Client: ask for the server's time. The answer repeats [param sent_at], the time on the
## client's own clock.
func send_time_request(sent_at: float) -> void:
	_request_time.rpc_id(MultiplayerPeer.TARGET_PEER_SERVER, sent_at)


## Server: tell one client the time. The part of [param server_step] after the point is how
## far the server is on the way to the next step.
func send_time(peer_id: int, sent_at: float, server_step: float) -> void:
	_receive_time.rpc_id(peer_id, sent_at, server_step)


@rpc("any_peer", "call_remote", "reliable")
func _request_hello() -> void:
	# Godot also lets clients call "any_peer" messages on each other.
	if multiplayer.is_server():
		hello_received.emit(multiplayer.get_remote_sender_id())


@rpc("authority", "call_remote", "reliable")
func _receive_welcome() -> void:
	welcome_received.emit()


@rpc("any_peer", "call_remote", "reliable")
func _request_enter(character_name: String) -> void:
	if multiplayer.is_server():
		enter_requested.emit(multiplayer.get_remote_sender_id(), character_name)


@rpc("authority", "call_remote", "reliable")
func _receive_entered(character_id: int) -> void:
	entered.emit(character_id)


@rpc("authority", "call_remote", "reliable")
func _receive_enter_refused(reason: String) -> void:
	enter_refused.emit(reason)


@rpc("authority", "call_remote", "reliable")
func _receive_character_appeared(character_id: int, character_name: String) -> void:
	character_appeared.emit(character_id, character_name)


@rpc("authority", "call_remote", "reliable")
func _receive_character_disappeared(character_id: int) -> void:
	character_disappeared.emit(character_id)


@rpc("any_peer", "call_remote", "reliable")
func _request_time(sent_at: float) -> void:
	if multiplayer.is_server():
		time_requested.emit(multiplayer.get_remote_sender_id(), sent_at)


@rpc("authority", "call_remote", "reliable")
func _receive_time(sent_at: float, server_step: float) -> void:
	time_received.emit(sent_at, server_step)


func _on_peer_authenticating(peer_id: int) -> void:
	(multiplayer as SceneMultiplayer).send_auth(peer_id, _get_version_data())


func _on_version_received(peer_id: int, data: PackedByteArray) -> void:
	if data == _get_version_data():
		(multiplayer as SceneMultiplayer).complete_auth(peer_id)
	else:
		# The other side is never let in. It is not disconnected here, because it might
		# then miss our version. The client leaves by itself, and otherwise Godot
		# disconnects it after SceneMultiplayer.auth_timeout.
		version_refused.emit(peer_id)


## Text, so that every later version can still be compared with it.
func _get_version_data() -> PackedByteArray:
	return str(version).to_utf8_buffer()
