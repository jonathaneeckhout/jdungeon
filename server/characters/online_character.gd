class_name OnlineCharacter
extends RefCounted
## A player's character that is in the world.

## Stays the same for as long as the character is in the world. Messages use this id, never
## the connection.
var id: int
var name: String
var peer_id: int


func _init(new_id: int, new_name: String, new_peer_id: int) -> void:
	id = new_id
	name = new_name
	peer_id = new_peer_id
