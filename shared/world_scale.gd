class_name WorldScale
extends RefCounted
## Converts between metres, which all rules, data and messages use, and the pixels in which
## Godot places things in the world.

const PIXELS_PER_METRE: float = 64.0


static func to_pixels(metres: Vector2) -> Vector2:
	return metres * PIXELS_PER_METRE


static func to_metres(pixels: Vector2) -> Vector2:
	return pixels / PIXELS_PER_METRE
