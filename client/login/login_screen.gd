class_name LoginScreen
extends VBoxContainer
## Asks for a name to enter the world with. For development only, until there are accounts.

signal enter_pressed(character_name: String)

@onready var _name: LineEdit = %Name
@onready var _enter: Button = %Enter
@onready var _problem: Label = %Problem


func _ready() -> void:
	_enter.pressed.connect(_on_enter_pressed)
	_name.text_submitted.connect(func(_text: String) -> void: _on_enter_pressed())


## Shows the screen, ready for a name.
func open() -> void:
	show()
	show_problem("")


## Lets the player try again, and says why the last try was refused.
func show_problem(problem: String) -> void:
	_problem.text = problem
	_enter.disabled = false
	_name.grab_focus()


func _on_enter_pressed() -> void:
	# Disabled while the server has not answered yet.
	if _enter.disabled:
		return
	_enter.disabled = true
	_problem.text = ""
	enter_pressed.emit(_name.text)
