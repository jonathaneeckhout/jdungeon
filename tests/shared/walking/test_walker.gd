extends GutTest

const CLOSE: Vector2 = Vector2(0.001, 0.001)


func test_walks_at_its_speed_along_the_corners_and_stops_at_the_end() -> void:
	var walker: Walker = Walker.new(Vector2.ZERO, 4.5)
	walker.follow([Vector2.ZERO, Vector2(3, 0), Vector2(3, 6)])

	walker.advance(1.0)
	assert_almost_eq(walker.position, Vector2(3, 1.5), CLOSE, "4.5 metres, around the corner")
	assert_true(walker.is_walking())

	walker.advance(1.0)
	assert_almost_eq(walker.position, Vector2(3, 6), CLOSE)
	assert_false(walker.is_walking())


func test_new_paths_do_not_make_it_faster() -> void:
	var walker: Walker = Walker.new(Vector2.ZERO, 4.5)
	for step: int in 20:
		for request: int in 10:
			walker.follow([walker.position, Vector2(100, 0)])
		walker.advance(0.05)
	assert_almost_eq(walker.position, Vector2(4.5, 0), CLOSE)


func test_stays_without_a_path() -> void:
	var walker: Walker = Walker.new(Vector2(1, 2), 4.5)
	walker.advance(1.0)
	assert_eq(walker.position, Vector2(1, 2))


func test_players_walk_at_the_speed_of_the_design() -> void:
	var data: PlayerData = load("res://shared/data/player/player.tres")
	assert_eq(data.walking_speed, 4.5)
