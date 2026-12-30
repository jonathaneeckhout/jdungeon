extends GutTest
## Presses the real mouse button in the root window.

var _input: WalkInput


func before_each() -> void:
	_input = WalkInput.new()
	add_child_autofree(_input)
	watch_signals(_input)


func after_each() -> void:
	_press(MOUSE_BUTTON_RIGHT, false)


func test_a_click_asks_once() -> void:
	_press(MOUSE_BUTTON_RIGHT, true)
	_press(MOUSE_BUTTON_RIGHT, false)
	await wait_seconds(0.5)
	assert_signal_emit_count(_input, "walk_requested", 1)


func test_holding_asks_at_most_5_times_per_second() -> void:
	_press(MOUSE_BUTTON_RIGHT, true)
	await wait_seconds(1.1)
	assert_between(get_signal_emit_count(_input, "walk_requested"), 4, 6)


func test_the_left_button_does_not_walk() -> void:
	_press(MOUSE_BUTTON_LEFT, true)
	_press(MOUSE_BUTTON_LEFT, false)
	await wait_process_frames(2)
	assert_signal_not_emitted(_input, "walk_requested")


func _press(button: MouseButton, pressed: bool) -> void:
	var event: InputEventMouseButton = InputEventMouseButton.new()
	event.button_index = button
	event.pressed = pressed
	Input.parse_input_event(event)
	Input.flush_buffered_events()
