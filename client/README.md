# Client

The player's game: graphics, sound, screens, input, and smoothing of movement.

- Start scene: `main.tscn`, which is also the start scene of the project.
- May use `shared`, never `server`.
- One folder per feature, such as `inventory/` or `combat/`, made when the feature is
  built. It holds the scenes, scripts, art and sound of that feature together.
- What several features use goes in `common/`.
- The client asks and shows. It never decides damage, loot or prices.
