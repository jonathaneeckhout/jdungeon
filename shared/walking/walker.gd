class_name Walker
extends RefCounted
## Moves along a path at a steady speed. All distances are in metres.

var position: Vector2

var _speed: float
## The corners that are still ahead. The next one comes first.
var _corners: PackedVector2Array = []


## [param speed] is in metres per second.
func _init(start: Vector2, speed: float) -> void:
	position = start
	_speed = speed


func is_walking() -> bool:
	return not _corners.is_empty()


## Follows these corners from now on, instead of the path so far.
func follow(corners: PackedVector2Array) -> void:
	_corners = corners.duplicate()


## Walks for this many seconds, or until the end of the path.
func advance(seconds: float) -> void:
	var left: float = _speed * seconds
	while left > 0.0 and is_walking():
		var distance: float = position.distance_to(_corners[0])
		if distance > left:
			position = position.move_toward(_corners[0], left)
			return
		position = _corners[0]
		_corners.remove_at(0)
		left -= distance
