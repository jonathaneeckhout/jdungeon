class_name Trail
extends RefCounted
## Where a character was at which moment. Between two known moments it went in a straight line.
##
## The moments only have to go up. They can be seconds or steps of the server. All positions are
## in metres.

## The oldest comes first. A moment and its position are at the same place in both lists.
var _moments: PackedFloat64Array = []
var _spots: PackedVector2Array = []


func is_empty() -> bool:
	return _moments.is_empty()


func clear() -> void:
	_moments.clear()
	_spots.clear()


## Adds where the character was at [param moment], which is later than all moments so far.
func add(moment: float, spot: Vector2) -> void:
	_moments.append(moment)
	_spots.append(spot)


## Returns where the character was. Before the first known moment and after the last one, it
## stands still. The trail must not be empty.
func get_spot(moment: float) -> Vector2:
	var next: int = _moments.bsearch(moment)
	if next == 0:
		return _spots[0]
	if next == _moments.size():
		return _spots[-1]
	var weight: float = inverse_lerp(_moments[next - 1], _moments[next], moment)
	return _spots[next - 1].lerp(_spots[next], weight)


## Returns the place closest to [param spot] where the character was between two moments. The
## trail must not be empty.
func find_nearest(spot: Vector2, first_moment: float, last_moment: float) -> Vector2:
	var start: Vector2 = get_spot(first_moment)
	var nearest: Vector2 = start
	for index: int in range(_moments.bsearch(first_moment), _moments.size() + 1):
		var is_last: bool = index == _moments.size() or _moments[index] >= last_moment
		var end: Vector2 = get_spot(last_moment) if is_last else _spots[index]
		var candidate: Vector2 = Geometry2D.get_closest_point_to_segment(spot, start, end)
		if candidate.distance_squared_to(spot) < nearest.distance_squared_to(spot):
			nearest = candidate
		if is_last:
			break
		start = end
	return nearest


## Moves the whole trail, as if the character had always walked this much beside it.
func shift(offset: Vector2) -> void:
	for index: int in _spots.size():
		_spots[index] += offset


## Forgets what is not needed to know where the character was from [param moment] on.
func forget_before(moment: float) -> void:
	while _moments.size() >= 2 and _moments[1] <= moment:
		_moments.remove_at(0)
		_spots.remove_at(0)
