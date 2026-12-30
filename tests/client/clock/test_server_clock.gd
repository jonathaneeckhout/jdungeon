extends GutTest
## Uses a made-up client clock and server, so that no test has to wait.

## How far the server was when the client's clock was at 0.
const FIRST_STEP: float = 1000.0
const CLOSE: float = 0.01

var _clock: ServerClock


func before_each() -> void:
	_clock = ServerClock.new()


func test_nothing_is_known_before_the_first_answer() -> void:
	assert_false(_clock.is_known())
	_answer(1.0, 0.1)
	assert_true(_clock.is_known())
	_clock.reset()
	assert_false(_clock.is_known())


func test_one_answer_gives_the_delay_and_the_step() -> void:
	# Sent at 10.0, answered at 10.1 and received at 10.2.
	_clock.add_answer(10.0, 10.2, 500.0)

	assert_almost_eq(_clock.get_delay(), 0.2, CLOSE)
	assert_almost_eq(_clock.get_step(10.2), 502.0, CLOSE)
	assert_almost_eq(_clock.get_step(11.2), 522.0, CLOSE, "20 steps per second")


func test_one_slow_answer_does_not_change_the_estimate() -> void:
	_answer_regularly(0.0, 5, 0.1)

	# Only the way back is slow, which is the worst case.
	_clock.add_answer(1.25, 3.3, _real_step(1.3))

	assert_almost_eq(_clock.get_delay(), 0.1, CLOSE)
	assert_almost_eq(_clock.get_step(3.3), _real_step(3.3), CLOSE)


func test_the_delay_follows_a_lasting_change() -> void:
	_answer_regularly(0.0, 5, 0.1)
	_answer_regularly(1.25, 5, 0.3)

	assert_almost_eq(_clock.get_delay(), 0.3, CLOSE)
	assert_almost_eq(_clock.get_step(3.0), _real_step(3.0), CLOSE)


func test_recovers_after_a_pause_in_which_the_clock_ran_on() -> void:
	_answer_regularly(0.0, 5, 0.3)
	# This answer waited until the end of the pause of 10 seconds.
	_clock.add_answer(1.25, 11.25, _real_step(1.4))
	assert_almost_eq(_clock.get_step(11.25), _real_step(11.25), CLOSE, "at once")

	_answer_regularly(11.25, 5, 0.3)
	assert_almost_eq(_clock.get_step(13.25), _real_step(13.25), CLOSE)
	assert_almost_eq(_clock.get_delay(), 0.3, CLOSE)


func test_recovers_after_a_pause_in_which_the_clock_stood_still() -> void:
	# A sleeping computer can stop the client's clock. The server is then 10 seconds further.
	var skipped: float = 10.0 * Network.STEPS_PER_SECOND
	_answer_regularly(0.0, 5, 0.3)

	# The game goes on at 1.25. These are the answers that arrive in the next 2 seconds.
	var sent_at: float = 1.25 + ServerClock.REQUEST_INTERVAL
	while sent_at + 0.3 <= 3.25:
		_answer(sent_at, 0.3, skipped)
		sent_at += ServerClock.REQUEST_INTERVAL

	assert_almost_eq(_clock.get_step(3.25), _real_step(3.25) + skipped, CLOSE)


func test_knows_when_the_requests_for_a_step_were_sent() -> void:
	# 0.05 seconds to the server and 0.25 back, so the estimated step is wrong.
	_clock.add_answer(10.0, 10.3, _real_step(10.05))
	assert_almost_eq(_clock.get_sending_time(_real_step(20.05)), 20.0, CLOSE)


func _real_step(now: float) -> float:
	return FIRST_STEP + now * Network.STEPS_PER_SECOND


func _answer(sent_at: float, delay: float, skipped: float = 0.0) -> void:
	_clock.add_answer(sent_at, sent_at + delay, _real_step(sent_at + delay / 2.0) + skipped)


func _answer_regularly(start: float, count: int, delay: float) -> void:
	for index: int in count:
		_answer(start + index * ServerClock.REQUEST_INTERVAL, delay)
