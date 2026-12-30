class_name World
extends Node2D
## Shows the map and the characters on it. The player's own character walks at once, and all
## others are shown as the server described them, slightly in the past.

## The player wants to walk to this spot, in metres.
signal walk_requested(destination: Vector2)

const CharacterScene: PackedScene = preload("res://client/characters/character.tscn")
const PLAYER_DATA: PlayerData = preload("res://shared/data/player/player.tres")

var _own_id: int = 0
var _shown: Dictionary[int, Character] = {}
## Null while the player's own character is not in the world.
var _own_walk: OwnWalk
## The newest position of the player's own character from the server, until it is used.
var _has_own_news: bool = false
var _own_news_step: int = 0
var _own_news_spot: Vector2
## Where the server saw each of the other characters, by step.
var _trails: Dictionary[int, Trail] = {}
var _shown_step: ShownStep = ShownStep.new()

@onready var _map: GameMap = $Map
@onready var _characters: Node2D = $Characters
@onready var _camera: Camera2D = $Camera
@onready var _walk_input: WalkInput = $WalkInput


func _ready() -> void:
	_walk_input.walk_requested.connect(_on_walk_requested)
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
	if id == _own_id:
		_own_walk = OwnWalk.new(spot, PLAYER_DATA.walking_speed, _map.find_path)
	else:
		_trails[id] = Trail.new()
	_place(id, spot)


func remove_character(id: int) -> void:
	if not _shown.has(id):
		return
	_shown[id].queue_free()
	_shown.erase(id)
	_trails.erase(id)
	if id == _own_id:
		_own_walk = null
		_has_own_news = false


## Remembers where every character was at this step of the server.
func add_positions(server_step: int, ids: PackedInt32Array, spots: PackedVector2Array) -> void:
	for index: int in ids.size():
		var id: int = ids[index]
		if id == _own_id:
			_has_own_news = true
			_own_news_step = server_step
			_own_news_spot = spots[index]
		elif _trails.has(id):
			_trails[id].add(server_step, spots[index])


## Moves everyone on by this many seconds, until [param now] on the client's own clock.
func advance(seconds: float, now: float, clock: ServerClock) -> void:
	if not clock.is_known():
		return
	_advance_own(seconds, now, clock)
	_shown_step.advance(seconds, now, clock)
	for id: int in _trails:
		var trail: Trail = _trails[id]
		if not trail.is_empty():
			trail.forget_before(_shown_step.get_step())
			_place(id, trail.get_spot(_shown_step.get_step()))


func _advance_own(seconds: float, now: float, clock: ServerClock) -> void:
	if _own_walk == null:
		return
	_own_walk.advance(seconds, now)
	if _has_own_news:
		_has_own_news = false
		_own_walk.correct(_own_news_spot, clock.get_sending_time(_own_news_step), now)
	_place(_own_id, _own_walk.get_position())


func _place(id: int, spot: Vector2) -> void:
	_shown[id].place(spot)
	if id == _own_id:
		_camera.position = WorldScale.to_pixels(spot)


func _set_open(is_open: bool) -> void:
	visible = is_open
	_camera.enabled = is_open
	_walk_input.process_mode = PROCESS_MODE_INHERIT if is_open else PROCESS_MODE_DISABLED


func _on_walk_requested(destination: Vector2) -> void:
	if _own_walk != null:
		_own_walk.walk_to(destination)
	walk_requested.emit(destination)
