class_name Network
extends Node
## Declares every message between client and server.
##
## The client and server start scenes both include this scene as [code]Main/Network[/code],
## because Godot delivers a message to the node with the same path on the other side.
## Received messages are passed on as signals, so this script knows neither side.

## Server: a client says hello.
signal hello_received(peer_id: int)
## Client: the server has answered the hello.
signal welcome_received

const DEFAULT_ADDRESS: String = "localhost"
const DEFAULT_PORT: int = 9080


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
