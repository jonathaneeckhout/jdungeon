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
## Both: the other side has another network version. No message can be sent to it.
signal version_refused(peer_id: int)

## Raise this in every pull request that adds, removes or changes a message.
const VERSION: int = 1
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


@rpc("any_peer", "call_remote", "reliable")
func _request_hello() -> void:
	# Godot also lets clients call "any_peer" messages on each other.
	if multiplayer.is_server():
		hello_received.emit(multiplayer.get_remote_sender_id())


@rpc("authority", "call_remote", "reliable")
func _receive_welcome() -> void:
	welcome_received.emit()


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
