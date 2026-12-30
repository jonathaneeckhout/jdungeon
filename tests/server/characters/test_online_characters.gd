extends GutTest

var _characters: OnlineCharacters


func before_each() -> void:
	_characters = OnlineCharacters.new()


func test_finds_a_character_by_name_and_by_connection() -> void:
	var anna: OnlineCharacter = _characters.add("Anna", 20)
	var bert: OnlineCharacter = _characters.add("Bert", 30)

	assert_eq(_characters.find_by_name("Anna"), anna)
	assert_eq(_characters.find_by_peer(30), bert)
	assert_null(_characters.find_by_name("Carl"))
	assert_null(_characters.find_by_peer(40))


func test_a_removed_character_is_gone_and_its_id_is_not_used_again() -> void:
	var first: OnlineCharacter = _characters.add("Anna", 20)
	_characters.remove(first)
	assert_eq(_characters.get_all().size(), 0)
	assert_null(_characters.find_by_name("Anna"))

	assert_ne(_characters.add("Anna", 20).id, first.id)
