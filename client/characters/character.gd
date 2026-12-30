class_name Character
extends Node2D
## A character as the player sees it, a plain shape with a name for now.

const OWN_COLOR: Color = Color("d9b45b")
const OTHER_COLOR: Color = Color("7d9bb5")

@onready var _body: Polygon2D = $Body
@onready var _name: Label = $Name


func setup(character_name: String, is_own: bool) -> void:
	_name.text = character_name
	_body.color = OWN_COLOR if is_own else OTHER_COLOR


## Puts the character at this spot, in metres.
func place(spot: Vector2) -> void:
	position = WorldScale.to_pixels(spot)
