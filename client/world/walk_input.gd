class_name WalkInput
extends Node2D
## Turns right-clicks on the ground into places to walk to.

## The player points at this spot, in metres.
signal walk_requested(destination: Vector2)

## In seconds. While the button is held, a new destination is sent this often.
const HOLD_INTERVAL: float = 0.2

var _is_held: bool = false
var _since_request: float = 0.0


func _process(delta: float) -> void:
	# Asked here too, because a panel can catch the moment at which the button is let go.
	if not _is_held or not Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
		_is_held = false
		return
	_since_request += delta
	if _since_request >= HOLD_INTERVAL:
		_request_walk()


## Clicks on a panel never get here.
func _unhandled_input(event: InputEvent) -> void:
	var click: InputEventMouseButton = event as InputEventMouseButton
	if click == null or click.button_index != MOUSE_BUTTON_RIGHT:
		return
	_is_held = click.pressed
	if click.pressed:
		_request_walk()


func _request_walk() -> void:
	_since_request = 0.0
	walk_requested.emit(WorldScale.to_metres(get_global_mouse_position()))
