class_name ClockText
extends Label
## Shows the delay and the estimated server step as text, for development.


func show_clock(clock: ServerClock, now: float) -> void:
	visible = clock.is_known()
	if visible:
		text = (
			"Delay: %d ms\nServer step: %d"
			% [roundi(clock.get_delay() * 1000.0), floori(clock.get_step(now))]
		)
