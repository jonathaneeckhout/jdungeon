class_name OwnWalk
extends RefCounted
## Walks the player's own character without waiting for the server, and corrects it when the
## server says that it is somewhere else.
##
## A position from the server is always old: it does not include the clicks that were still on
## their way. So it is compared with where the character was here when the client had sent just
## the clicks that the server knew about.
##
## Distances are in metres, and times in seconds on the client's own clock.

## Up to this difference the character slides slowly to the right place, and faster beyond it.
const SMALL_DIFFERENCE: float = 0.5
## Beyond this difference the character jumps.
const JUMP_DIFFERENCE: float = 2.0
## In metres per second, on top of walking. These are guesses.
const SLOW_SLIDE_SPEED: float = 1.0
const FAST_SLIDE_SPEED: float = 4.0
## Being this much earlier or later than the server at the same place is no difference, because
## a click waits up to one step before the server handles it. This is a guess.
const TIME_MARGIN: float = 0.1
## How long the client remembers where the character was. Much longer than any playable delay.
const REMEMBERED_TIME: float = 2.0

var _walker: Walker
## Gets two positions and returns the corners of the way between them.
var _find_path: Callable
var _trail: Trail = Trail.new()
## How far the character still has to slide.
var _difference: Vector2 = Vector2.ZERO
## Where the player clicked last. Before the first click there is none.
var _destination: Vector2 = Vector2.INF


func _init(start: Vector2, speed: float, find_path: Callable) -> void:
	_walker = Walker.new(start, speed)
	_find_path = find_path


func get_position() -> Vector2:
	return _walker.position


func walk_to(destination: Vector2) -> void:
	_destination = destination
	_walker.follow(_find_path.call(_walker.position, destination))


## Walks and slides for this many seconds, until [param now].
func advance(seconds: float, now: float) -> void:
	_walker.advance(seconds)
	_slide(seconds)
	_trail.add(now, _walker.position)
	_trail.forget_before(now - REMEMBERED_TIME)


## Compares with a position from the server. It includes the clicks that the client had sent
## at [param sent_at].
func correct(server_spot: Vector2, sent_at: float, now: float) -> void:
	if _trail.is_empty():
		return
	var own_spot: Vector2 = _trail.find_nearest(
		server_spot, sent_at - TIME_MARGIN, sent_at + TIME_MARGIN
	)
	_difference = server_spot - own_spot
	if _difference.length() > JUMP_DIFFERENCE:
		_start_again(server_spot, sent_at, now)


func _slide(seconds: float) -> void:
	if _difference.is_zero_approx():
		return
	var is_small: bool = _difference.length() < SMALL_DIFFERENCE
	var speed: float = SLOW_SLIDE_SPEED if is_small else FAST_SLIDE_SPEED
	var slide: Vector2 = _difference.limit_length(speed * seconds)
	_difference -= slide
	_walker.position += slide
	# Otherwise the next position from the server would correct the same difference again.
	_trail.shift(slide)


## Walks again from where the server saw the character, with the time that has passed since. It
## needs a new path, because the old one can be on the other side of a wall.
func _start_again(server_spot: Vector2, sent_at: float, now: float) -> void:
	_difference = Vector2.ZERO
	_trail.clear()
	_trail.add(sent_at, server_spot)
	_walker.position = server_spot
	if _destination.is_finite():
		walk_to(_destination)
	advance(maxf(now - sent_at, 0.0), now)
