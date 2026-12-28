# Server

Fights, monsters, loot, quests, saving, and the checks on every request.

- Start scene: `main.tscn`. [Project setup](../docs/technical/project_setup.md) explains
  how to run it.
- May use `shared`, never `client`.
- One folder per feature, such as `combat/` or `quests/`, made when the feature is
  built. Use the same name as in `client` when both sides have a part of it.
- No graphics or sound.
