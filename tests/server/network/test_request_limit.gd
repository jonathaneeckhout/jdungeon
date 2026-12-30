extends GutTest

var _limit: RequestLimit


func before_each() -> void:
	_limit = RequestLimit.new()


func test_ignores_requests_beyond_30_in_a_second() -> void:
	assert_eq(_send(100, 10), 30)
	assert_eq(_send(30, 11), 30, "a new second")


func test_too_many_requests_for_5_seconds_in_a_row_is_flooding() -> void:
	for second: int in 5:
		_send(31, second)
		assert_false(_limit.is_flooding())
	_send(1, 5)
	assert_true(_limit.is_flooding())


func test_a_quiet_second_in_between_is_not_flooding() -> void:
	for second: int in 20:
		_send(10 if second % 4 == 0 else 100, second)
		assert_false(_limit.is_flooding())


func test_a_pause_in_between_is_not_flooding() -> void:
	for second: int in 20:
		_send(100, second * 2)
		assert_false(_limit.is_flooding())


## Returns how many of these requests were allowed.
func _send(count: int, second: int) -> int:
	var allowed: int = 0
	for index: int in count:
		if _limit.allow(second + float(index) / count):
			allowed += 1
	return allowed
