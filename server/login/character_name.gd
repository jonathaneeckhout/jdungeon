class_name CharacterName
extends RefCounted
## The rules for the name of a character: 3 to 16 letters from A to Z, stored with one
## capital at the start.

const MIN_LENGTH: int = 3
const MAX_LENGTH: int = 16


## Returns why [param text] cannot be a name, or an empty text if it can.
static func find_problem(text: String) -> String:
	if text.length() < MIN_LENGTH or text.length() > MAX_LENGTH:
		return "A name has %d to %d letters" % [MIN_LENGTH, MAX_LENGTH]
	for letter: String in text:
		if not (letter >= "a" and letter <= "z") and not (letter >= "A" and letter <= "Z"):
			return "A name has only letters from A to Z"
	return ""


## Returns [param text] with one capital at the start.
static func with_capital(text: String) -> String:
	return text.left(1).to_upper() + text.substr(1).to_lower()
