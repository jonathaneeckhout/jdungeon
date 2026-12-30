class_name RequestLimit
extends RefCounted
## Counts the requests of one client, so that nobody can flood the server.

const MAX_PER_SECOND: int = 30
## A client that sends too much in this many seconds in a row is flooding the server. This is
## a guess. A slow connection can deliver several seconds of requests at once, but that is
## over within one or two seconds.
const FLOODING_SECONDS: int = 5

## The second in which the last request came.
var _second: int = 0
var _count: int = 0
## How many seconds in a row before this one had too many requests.
var _seconds_over: int = 0


## Counts a request that arrives at [param now], in seconds. Returns whether it may be handled.
func allow(now: float) -> bool:
	var second: int = floori(now)
	if second != _second:
		var follows: bool = second == _second + 1
		_seconds_over = _seconds_over + 1 if follows and _count > MAX_PER_SECOND else 0
		_second = second
		_count = 0
	_count += 1
	return _count <= MAX_PER_SECOND


func is_flooding() -> bool:
	return _seconds_over >= FLOODING_SECONDS
