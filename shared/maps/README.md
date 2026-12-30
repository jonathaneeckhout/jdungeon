# Shared: maps

One folder per map, with one scene that holds its walls, paths and graphics together, so
that they always match. Tilesets are stored here too.

- The root of a map uses `game_map.gd`, with a node `Paths` and a node `Arrival`.
- Walls are inside `Paths`. After changing one, select `Paths` and press **Bake
  NavigationPolygon**, or characters still walk around the old walls.
- Every part that is not a wall must be reachable. Fill closed-off places with a wall,
  because Godot does not find the nearest reachable spot to a place inside them.

`test_map` is for development only.

Map graphics are the only art in `shared`. List their source and licence in
[CREDITS.md](../../CREDITS.md).
