class_name RunningMap
extends SubViewport
## A map that runs on the server, with the characters on it.
##
## It is a viewport with a Godot world of its own, so that walls and paths of one map do not
## affect another. It never draws anything.

const PlayerScene: PackedScene = preload("res://server/characters/player_character.tscn")
## Positions go out once every this many steps, which is 10 times per second.
const STEPS_PER_UPDATE: int = 2
## In metres. No map is this large. It keeps the numbers in a request within reason.
const FARTHEST_DESTINATION: float = 10_000.0
## More bytes than this still waiting to be sent means that a connection has fallen behind.
## This is a guess.
const MAX_WAITING_BYTES: int = 4096

var _network: Network
var _characters: Dictionary[int, PlayerCharacter] = {}

@onready var _map: GameMap = $Map


func setup(network: Network) -> void:
	_network = network


func add_character(online: OnlineCharacter) -> void:
	var character: PlayerCharacter = PlayerScene.instantiate()
	character.setup(online, _map.get_arrival())
	_characters[online.id] = character
	add_child(character)


## The others are told at the next update, because they no longer see the character.
func remove_character(id: int) -> void:
	if _characters.has(id):
		_characters[id].queue_free()
		_characters.erase(id)


## Sends a character on its way to a destination that a client asked for, in metres.
func walk(id: int, destination: Vector2) -> void:
	if not _characters.has(id) or not destination.is_finite():
		return
	var walker: Walker = _characters[id].walker
	var limit: Vector2 = Vector2.ONE * FARTHEST_DESTINATION
	walker.follow(_map.find_path(walker.position, destination.clamp(-limit, limit)))


## Makes one step of the server, and tells the players about it when it is time.
func make_step(step: int) -> void:
	for character: PlayerCharacter in _characters.values():
		character.walk(1.0 / Network.STEPS_PER_SECOND)
	if step % STEPS_PER_UPDATE == 0:
		_send_updates(step)


func _send_updates(step: int) -> void:
	var positions: Dictionary[int, Vector2] = {}
	for id: int in _characters:
		positions[id] = _characters[id].walker.position
	for id: int in _characters:
		_send_update(_characters[id], step, positions)


func _send_update(player: PlayerCharacter, step: int, positions: Dictionary[int, Vector2]) -> void:
	var peer_id: int = player.online.peer_id
	# Asked first, so that only what waited since earlier counts.
	var is_behind: bool = _network.get_waiting_bytes(peer_id) > MAX_WAITING_BYTES

	player.sight.update(player.walker.position, positions)
	for id: int in player.sight.disappeared:
		_network.send_character_disappeared(peer_id, id)
	for id: int in player.sight.appeared:
		var character_name: String = _characters[id].online.name
		_network.send_character_appeared(peer_id, id, character_name, positions[id])
	if is_behind:
		return

	var ids: PackedInt32Array = player.sight.get_seen()
	var seen_positions: PackedVector2Array = []
	for id: int in ids:
		seen_positions.append(positions[id])
	_network.send_positions(peer_id, step, ids, seen_positions)
