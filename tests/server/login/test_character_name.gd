extends GutTest


func test_accepts_names_that_follow_the_rules(
	text: String = use_parameters(["Bob", "anna", "ABCDEFGHIJKLMNOP"])
) -> void:
	assert_eq(CharacterName.find_problem(text), "")


func test_refuses_a_wrong_length(
	text: String = use_parameters(["", "Al", "ABCDEFGHIJKLMNOPQ"])
) -> void:
	assert_eq(CharacterName.find_problem(text), "A name has 3 to 16 letters")


func test_refuses_anything_but_letters_from_a_to_z(
	text: String = use_parameters(["Bert2", "An na", "Anna\n", "Zoë", "Аnna", "An-na", "A[]b"])
) -> void:
	assert_eq(CharacterName.find_problem(text), "A name has only letters from A to Z")


func test_stores_one_capital_at_the_start(
	text: String = use_parameters(["anna", "ANNA", "aNnA", "Anna"])
) -> void:
	assert_eq(CharacterName.with_capital(text), "Anna")
