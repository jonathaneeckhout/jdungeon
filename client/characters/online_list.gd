class_name OnlineList
extends Label
## Shows who is in the world as text, until there is a map to show them on.

var _own_id: int = 0
var _names: Dictionary[int, String] = {}


## Shows an empty list for the player's own character [param own_id].
func open(own_id: int) -> void:
	_own_id = own_id
	_names.clear()
	_update_text()
	show()


func add_character(id: int, character_name: String) -> void:
	_names[id] = character_name
	_update_text()


func remove_character(id: int) -> void:
	_names.erase(id)
	_update_text()


func _update_text() -> void:
	var lines: PackedStringArray = ["In the world:"]
	for id: int in _names:
		lines.append("%s (you)" % _names[id] if id == _own_id else _names[id])
	text = "\n".join(lines)
