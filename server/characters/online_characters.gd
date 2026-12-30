class_name OnlineCharacters
extends RefCounted
## Everyone who is in the world.

var _characters: Array[OnlineCharacter] = []
var _next_id: int = 1


func add(name: String, peer_id: int) -> OnlineCharacter:
	var character: OnlineCharacter = OnlineCharacter.new(_next_id, name, peer_id)
	_next_id += 1
	_characters.append(character)
	return character


func remove(character: OnlineCharacter) -> void:
	_characters.erase(character)


func get_all() -> Array[OnlineCharacter]:
	return _characters.duplicate()


## Returns null if nobody in the world has this name.
func find_by_name(name: String) -> OnlineCharacter:
	for character: OnlineCharacter in _characters:
		if character.name == name:
			return character
	return null


## Returns null if this connection has no character in the world.
func find_by_peer(peer_id: int) -> OnlineCharacter:
	for character: OnlineCharacter in _characters:
		if character.peer_id == peer_id:
			return character
	return null
