extends GutTest

const FRAME: float = 0.02

var _clock: ServerClock
var _shown: ShownStep


func before_each() -> void:
	_clock = ServerClock.new()
	_shown = ShownStep.new()


func test_is_a_little_in_the_past() -> void:
	# The answer comes at step 1000.
	_clock.add_answer(10.0, 10.0, 1000.0)
	_shown.advance(FRAME, 10.0, _clock)
	assert_almost_eq(_shown.get_step(), 996.0, 0.01, "0.2 seconds are 4 steps")


func test_is_further_in_the_past_with_a_long_delay() -> void:
	_clock.add_answer(9.7, 10.0, 997.0)
	_shown.advance(FRAME, 10.0, _clock)
	assert_almost_eq(_shown.get_step(), 994.0, 0.01, "0.3 seconds are 6 steps")


func test_a_change_of_the_clock_makes_no_jump() -> void:
	_clock.add_answer(10.0, 10.0, 1000.0)
	_shown.advance(FRAME, 10.0, _clock)
	_clock.reset()
	_clock.add_answer(10.0, 10.0, 998.0)

	var now: float = 10.0
	for frame: int in 200:
		var before: float = _shown.get_step()
		now += FRAME
		_shown.advance(FRAME, now, _clock)
		assert_between(_shown.get_step() - before, 0.35, 0.45)
	assert_almost_eq(_shown.get_step(), _clock.get_step(now) - 4.0, 0.01)
