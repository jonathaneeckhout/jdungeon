extends GutTest
## Uses a made-up clock, and a map without walls.

const SPEED: float = 4.5
const FRAME: float = 0.02
const CLOSE: Vector2 = Vector2.ONE * 0.01

var _walk: OwnWalk
var _now: float


func before_each() -> void:
	_now = 0.0
	var find_path: Callable = func(from: Vector2, to: Vector2) -> PackedVector2Array:
		return PackedVector2Array([from, to])
	_walk = OwnWalk.new(Vector2.ZERO, SPEED, find_path)
	_advance(1.0)


func test_walks_at_once() -> void:
	_walk.walk_to(Vector2(9, 0))
	_advance(FRAME)
	assert_almost_eq(_walk.get_position(), Vector2(SPEED * FRAME, 0), CLOSE)


func test_an_old_position_that_was_right_changes_nothing() -> void:
	_walk.walk_to(Vector2(9, 0))
	_advance(1.0)
	_walk.correct(Vector2(SPEED * 0.7, 0), _now - 0.3, _now)
	_advance(1.0)
	assert_almost_eq(_walk.get_position(), Vector2(9, 0), CLOSE)


func test_a_server_that_is_one_step_later_changes_nothing() -> void:
	_walk.walk_to(Vector2(20, 0))
	_advance(1.0)
	_walk.correct(Vector2(SPEED * 0.65, 0), _now - 0.3, _now)
	_advance(1.0)
	assert_almost_eq(_walk.get_position(), Vector2(9, 0), CLOSE)


func test_a_small_difference_slides_slowly() -> void:
	_walk.correct(Vector2(0, 0.4), _now, _now)
	assert_eq(_walk.get_position(), Vector2.ZERO)
	_advance(0.2)
	assert_almost_eq(_walk.get_position(), Vector2(0, 0.2), CLOSE)
	_advance(1.0)
	assert_almost_eq(_walk.get_position(), Vector2(0, 0.4), CLOSE)


func test_a_larger_difference_slides_faster() -> void:
	_walk.correct(Vector2(0, 1.9), _now, _now)
	_advance(0.2)
	assert_almost_eq(_walk.get_position(), Vector2(0, 0.8), CLOSE)
	_advance(1.0)
	assert_almost_eq(_walk.get_position(), Vector2(0, 1.9), CLOSE)


func test_a_difference_is_corrected_only_once() -> void:
	# Every answer is 0.3 seconds old, so some do not know the slide yet.
	for time: int in 20:
		_walk.correct(Vector2(0, 0.4), _now - 0.3, _now)
		_advance(0.1)
		assert_lte(_walk.get_position().y, 0.41)
	assert_almost_eq(_walk.get_position(), Vector2(0, 0.4), CLOSE)


func test_a_large_difference_jumps_and_the_walk_goes_on() -> void:
	_walk.walk_to(Vector2(20, 0))
	_advance(1.0)
	# The server has walked on for 0.2 seconds since then.
	_walk.correct(Vector2(10, 0), _now - 0.2, _now)
	assert_almost_eq(_walk.get_position(), Vector2(10.9, 0), CLOSE)
	_advance(5.0)
	assert_almost_eq(_walk.get_position(), Vector2(20, 0), CLOSE)


func test_a_jump_before_the_first_click_does_not_walk() -> void:
	_walk.correct(Vector2(10, 0), _now - 0.2, _now)
	_advance(1.0)
	assert_eq(_walk.get_position(), Vector2(10, 0))


func _advance(seconds: float) -> void:
	for frame: int in roundi(seconds / FRAME):
		_now += FRAME
		_walk.advance(FRAME, _now)
