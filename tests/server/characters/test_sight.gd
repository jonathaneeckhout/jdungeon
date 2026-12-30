extends GutTest

const NOBODY: Array[int] = []

var _sight: Sight


func before_each() -> void:
	_sight = Sight.new()


func test_appears_within_25_metres_and_disappears_beyond_30() -> void:
	_look(26.0)
	assert_eq(_sight.appeared, NOBODY)
	_look(25.0)
	assert_eq(_sight.appeared, [2] as Array[int])
	_look(29.9)
	assert_eq(_sight.disappeared, NOBODY)
	assert_eq(_sight.appeared, NOBODY, "it is told once")
	assert_eq(_sight.get_seen(), [2] as Array[int])
	_look(30.1)
	assert_eq(_sight.disappeared, [2] as Array[int])
	_look(26.0)
	assert_eq(_sight.appeared, NOBODY, "still too far to come back")
	assert_eq(_sight.disappeared, NOBODY)
	_look(24.0)
	assert_eq(_sight.appeared, [2] as Array[int])


func test_disappears_when_it_left_the_map() -> void:
	_look(5.0)
	_sight.update(Vector2.ZERO, {})
	assert_eq(_sight.disappeared, [2] as Array[int])


func _look(distance: float) -> void:
	_sight.update(Vector2.ZERO, {2: Vector2(distance, 0)})
