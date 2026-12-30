extends GutTest

var _trail: Trail


func before_each() -> void:
	_trail = Trail.new()
	_trail.add(10.0, Vector2(0, 0))
	_trail.add(12.0, Vector2(4, 0))
	_trail.add(14.0, Vector2(4, 4))


func test_is_between_two_known_moments() -> void:
	assert_eq(_trail.get_spot(11.0), Vector2(2, 0))
	assert_eq(_trail.get_spot(12.0), Vector2(4, 0))
	assert_eq(_trail.get_spot(13.5), Vector2(4, 3))


func test_stands_still_outside_the_known_moments() -> void:
	assert_eq(_trail.get_spot(1.0), Vector2(0, 0))
	assert_eq(_trail.get_spot(99.0), Vector2(4, 4))


func test_finds_the_nearest_place_between_two_moments() -> void:
	assert_eq(_trail.find_nearest(Vector2(3, 1), 11.0, 11.4), Vector2(2.8, 0))
	assert_eq(_trail.find_nearest(Vector2(5, 2), 11.0, 14.0), Vector2(4, 2), "after the corner")
	assert_eq(_trail.find_nearest(Vector2(5, 2), 11.0, 12.5), Vector2(4, 1), "not later")
	assert_eq(_trail.find_nearest(Vector2(5, 9), 20.0, 21.0), Vector2(4, 4), "after the end")


func test_forgetting_keeps_what_is_still_needed() -> void:
	_trail.forget_before(13.0)
	assert_eq(_trail.get_spot(13.0), Vector2(4, 2))
	assert_eq(_trail.get_spot(11.0), Vector2(4, 0), "the start is forgotten")
	_trail.forget_before(99.0)
	assert_eq(_trail.get_spot(99.0), Vector2(4, 4))
