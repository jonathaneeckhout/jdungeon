extends GutTest
## Finds paths on the real test map, in a world of its own.

const TestMap: PackedScene = preload("res://shared/maps/test_map/test_map.tscn")
const CLOSE: Vector2 = Vector2(0.1, 0.1)
## How far the middle of a character stays from a wall, in metres.
const MARGIN: float = 0.4

var _map: GameMap


func before_each() -> void:
	var viewport: SubViewport = SubViewport.new()
	add_child_autofree(viewport)
	_map = TestMap.instantiate()
	viewport.add_child(_map)
	var is_ready: Callable = func() -> bool:
		return not _map.find_path(_map.get_arrival(), Vector2.ZERO).is_empty()
	assert_true(await wait_until(is_ready, 5.0))


func test_walks_straight_when_nothing_is_in_the_way() -> void:
	var path: PackedVector2Array = _map.find_path(Vector2(5, 5), Vector2(15, 30))
	var length: float = 0.0
	for index: int in path.size() - 1:
		length += path[index].distance_to(path[index + 1])
	assert_almost_eq(length, Vector2(5, 5).distance_to(Vector2(15, 30)), 0.05)


func test_walks_around_walls() -> void:
	var path: PackedVector2Array = _map.find_path(Vector2(18, 15), Vector2(23, 15))
	assert_gt(path.size(), 2)
	assert_almost_eq(path[-1], Vector2(23, 15), CLOSE)
	_assert_avoids_walls(path)


func test_every_way_through_the_map_avoids_walls() -> void:
	for target: Vector2 in [Vector2(59, 1), Vector2(59, 39), Vector2(37, 13), Vector2(37, 31)]:
		var path: PackedVector2Array = _map.find_path(_map.get_arrival(), target)
		assert_almost_eq(path[-1], target, CLOSE)
		_assert_avoids_walls(path)


func test_a_spot_in_a_wall_leads_to_the_nearest_spot_beside_it() -> void:
	# The wall is from 20 to 21 metres, so this is nearest to its left side.
	var path: PackedVector2Array = _map.find_path(Vector2(10, 15), Vector2(20.3, 15))
	assert_almost_eq(path[-1], Vector2(19.6, 15), CLOSE)


## If a part is closed off, Godot does not lead to the spot nearest to it.
func test_every_part_of_the_map_can_be_reached() -> void:
	var paths: NavigationPolygon = (_map.get_node("Paths") as NavigationRegion2D).navigation_polygon
	assert_gt(paths.get_polygon_count(), 0)
	for index: int in paths.get_polygon_count():
		var middle: Vector2 = Vector2.ZERO
		var corners: PackedInt32Array = paths.get_polygon(index)
		for corner: int in corners:
			middle += WorldScale.to_metres(paths.vertices[corner]) / corners.size()
		var path: PackedVector2Array = _map.find_path(_map.get_arrival(), middle)
		assert_almost_eq(path[-1], middle, CLOSE)
		_assert_avoids_walls(path)


func test_a_spot_outside_the_map_leads_to_its_edge() -> void:
	var path: PackedVector2Array = _map.find_path(Vector2(10, 15), Vector2(-50, 15))
	assert_almost_eq(path[-1], Vector2(MARGIN, 15), CLOSE)


## Fails if the walls were moved without baking the paths again.
func _assert_avoids_walls(path: PackedVector2Array) -> void:
	for index: int in path.size() - 1:
		for part: int in 101:
			var spot: Vector2 = path[index].lerp(path[index + 1], part / 100.0)
			for wall: Polygon2D in _map.get_node("Paths").get_children():
				var local: Vector2 = WorldScale.to_pixels(spot) - wall.position
				if Geometry2D.is_point_in_polygon(local, wall.polygon):
					fail_test("%s is inside %s" % [spot, wall.name])
					return
