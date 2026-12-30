class_name GameMap
extends Node2D
## A map with its walls, paths and graphics. Client and server find the same paths on it.
##
## Walls are the shapes inside [code]Paths[/code]. After changing them, select that node and
## press "Bake NavigationPolygon", or characters still walk around the old walls.

@onready var _paths: NavigationRegion2D = $Paths
@onready var _arrival: Marker2D = $Arrival


## Returns the spot where characters enter the map, in metres.
func get_arrival() -> Vector2:
	return WorldScale.to_metres(_arrival.position)


## Returns the corners of the way around the walls, in metres. It ends at the nearest spot that
## can be reached. It is empty while Godot has not prepared the map yet, which takes a moment.
func find_path(from: Vector2, to: Vector2) -> PackedVector2Array:
	var navigation_map: RID = _paths.get_navigation_map()
	if NavigationServer2D.map_get_iteration_id(navigation_map) == 0:
		return PackedVector2Array()
	var corners: PackedVector2Array = NavigationServer2D.map_get_path(
		navigation_map, WorldScale.to_pixels(from), WorldScale.to_pixels(to), true
	)
	for index: int in corners.size():
		corners[index] = WorldScale.to_metres(corners[index])
	return corners
