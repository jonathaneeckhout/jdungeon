# Shared: data

The numbers and facts of the game, as typed Godot resources (`.tres`).

- One folder per kind: `items/`, `skills/`, `monsters/` and `quests/`, made with the
  first file of that kind.
- One file per design sheet, named after its `id`, such as `items/bread.tres`.
- `player/player.tres` holds the numbers that are the same for every player.
- Everything here is sent to players with the game. What a player may not know belongs
  in `server`.
