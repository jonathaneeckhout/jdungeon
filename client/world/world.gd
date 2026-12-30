class_name World
extends Node2D
## Shows the map and the characters on it, as the server last described them.

## The player wants to walk to this spot, in metres.
signal walk_requested(destination: Vector2)

const CharacterScene: PackedScene = preload("res://client/characters/character.tscn")

var _own_id: int = 0
var _shown: Dictionary[int, Character] = {}

@onready var _characters: Node2D = $Characters
@onready var _camera: Camera2D = $Camera
@onready var _walk_input: WalkInput = $WalkInput


func _ready() -> void:
	_walk_input.walk_requested.connect(walk_requested.emit)
	close()


## Shows the world for the player's own character [param own_id].
func open(own_id: int) -> void:
	_own_id = own_id
	_set_open(true)


## Hides the world and forgets everyone in it.
func close() -> void:
	for id: int in _shown.keys():
		remove_character(id)
	_set_open(false)


func add_character(id: int, character_name: String, spot: Vector2) -> void:
	remove_character(id)
	var character: Character = CharacterScene.instantiate()
	_shown[id] = character
	_characters.add_child(character)
	character.setup(character_name, id == _own_id)
	_place(id, spot)


func remove_character(id: int) -> void:
	if _shown.has(id):
		_shown[id].queue_free()
		_shown.erase(id)


## Puts every character where it was at this step of the server.
func show_positions(_server_step: int, ids: PackedInt32Array, spots: PackedVector2Array) -> void:
	for index: int in ids.size():
		if _shown.has(ids[index]):
			_place(ids[index], spots[index])


func _place(id: int, spot: Vector2) -> void:
	_shown[id].place(spot)
	if id == _own_id:
		_camera.position = WorldScale.to_pixels(spot)


func _set_open(is_open: bool) -> void:
	visible = is_open
	_camera.enabled = is_open
	_walk_input.process_mode = PROCESS_MODE_INHERIT if is_open else PROCESS_MODE_DISABLED
