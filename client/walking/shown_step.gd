class_name ShownStep
extends RefCounted
## The step of the server at which other characters are shown. It is a little in the past, so
## that the positions before and after it are both known.
##
## It runs evenly, while the estimate of the clock makes small jumps.

## In seconds.
const TIME_IN_PAST: float = 0.2
## The time between two positions, 0.1 seconds, and some room for one that is late. This is a
## guess. It counts only if the delay is so long that [constant TIME_IN_PAST] is not enough.
const TIME_BETWEEN_POSITIONS: float = 0.15
## How much faster or slower than the server it runs to get back to the right step.
const CATCH_UP: float = 0.1
## In steps. If it is wrong by more, for example after a pause, it jumps.
const JUMP_DIFFERENCE: float = 10.0

var _step: float = 0.0


func get_step() -> float:
	return _step


func advance(seconds: float, now: float, clock: ServerClock) -> void:
	var in_past: float = maxf(TIME_IN_PAST, clock.get_delay() / 2.0 + TIME_BETWEEN_POSITIONS)
	var wanted: float = clock.get_step(now) - in_past * Network.STEPS_PER_SECOND
	var steps: float = seconds * Network.STEPS_PER_SECOND
	_step += steps
	if absf(wanted - _step) > JUMP_DIFFERENCE:
		_step = wanted
	else:
		_step = move_toward(_step, wanted, steps * CATCH_UP)
