class_name Sight
extends RefCounted
## Which characters one player is told about.
##
## A character disappears farther away than it appears, so that somebody who walks along the
## edge does not come and go all the time.

## In metres. The corner of the screen is 17.2 metres away.
const APPEAR_DISTANCE: float = 25.0
const DISAPPEAR_DISTANCE: float = 30.0

## Filled by [method update]: who came into sight and who is gone since the update before.
var appeared: Array[int] = []
var disappeared: Array[int] = []

var _seen: Dictionary[int, bool] = {}


## Looks around from [param from]. [param positions] holds everyone on the map by id.
func update(from: Vector2, positions: Dictionary[int, Vector2]) -> void:
	appeared.clear()
	disappeared.clear()
	for id: int in _seen:
		if not positions.has(id) or from.distance_to(positions[id]) > DISAPPEAR_DISTANCE:
			disappeared.append(id)
	for id: int in disappeared:
		_seen.erase(id)
	for id: int in positions:
		if not _seen.has(id) and from.distance_to(positions[id]) <= APPEAR_DISTANCE:
			_seen[id] = true
			appeared.append(id)


func get_seen() -> Array[int]:
	return _seen.keys()
