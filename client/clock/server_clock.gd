class_name ServerClock
extends RefCounted
## Estimates the delay to the server and which step the server is at now.
##
## Every answer of the server gives one measurement. The step comes from the fastest of the
## last few answers, because a slow one says little about when the server sent it. Old
## measurements are soon replaced, so a wrong estimate corrects itself after a pause.
##
## Only for showing things: the server never uses a time from the client.
##
## All times are in seconds on the client's own clock.

## How many of the last answers count. All are replaced within 2 seconds, see
## [constant REQUEST_INTERVAL].
const MEASUREMENT_COUNT: int = 5
## Time between two questions to the server.
const REQUEST_INTERVAL: float = 0.25

## How long each of the last answers took, there and back. The oldest comes first.
var _delays: Array[float] = []
## The step at which the client's clock was 0, according to each of those answers.
var _first_steps: Array[float] = []


func reset() -> void:
	_delays.clear()
	_first_steps.clear()


## Adds the answer to a question sent at [param sent_at]. The server was at
## [param server_step] when it answered.
func add_answer(sent_at: float, received_at: float, server_step: float) -> void:
	# The best guess is that both directions took equally long.
	var answered_at: float = (sent_at + received_at) / 2.0
	_delays.append(received_at - sent_at)
	_first_steps.append(server_step - answered_at * Network.STEPS_PER_SECOND)
	if _delays.size() > MEASUREMENT_COUNT:
		_delays.pop_front()
		_first_steps.pop_front()


## Returns whether the server has answered, so that there is an estimate.
func is_known() -> bool:
	return not _delays.is_empty()


## Returns the time a message takes to the server and back. This is the middle one of the last
## answers, so one slow answer does not change it much.
func get_delay() -> float:
	if not is_known():
		return 0.0
	var sorted: Array[float] = _delays.duplicate()
	sorted.sort()
	return sorted[sorted.size() / 2]


## Returns the step the server is at. The part after the point is how far it is on the way to
## the next step.
func get_step(now: float) -> float:
	if not is_known():
		return 0.0
	var fastest: int = _delays.find(_delays.min())
	return _first_steps[fastest] + now * Network.STEPS_PER_SECOND


## Returns when the client sent the requests that arrived at this step of the server.
func get_sending_time(server_step: float) -> float:
	if not is_known():
		return 0.0
	var fastest: int = _delays.find(_delays.min())
	var arrived_at: float = (server_step - _first_steps[fastest]) / Network.STEPS_PER_SECOND
	# This is right even if one direction is slower than the other: the mistake in the estimated
	# step and the mistake in "half of the delay" cancel out.
	return arrived_at - _delays[fastest] / 2.0
