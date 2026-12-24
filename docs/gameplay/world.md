# World

This document describes the places of the MVP, how players travel between them and
where they are safe. Distances are in virtual metres (m), as defined in
[Combat rules](combat_rules.md). Names and numbers are starting values that can
still change.

Map 1 is Stillroot with Clover Meadow, for levels 1 to 3. Map 2 is the Waking Forest, for levels 3 to 5. All players share both maps, and there are no private copies.

![Map of Stillroot and Clover Meadow. North is to the right.](images/map_stillroot.svg)

![Map of the Waking Forest. North is to the right.](images/map_waking_forest.svg)

Positions are metres east and north of the Rootstone in Stillroot for map 1, and
of the southern entrance for map 2.

| Map | Place | East | North | Kind |
| --- | --- | --- | --- | --- |
| 1 | Stillroot | -20 to 20 | -20 to 20 | Safe town, Rootstone at (0, 0) |
| 1 | Clover Meadow | -20 to 20 | 40 to 80 | Passive monsters |
| 1 | Dug-up Path | 10 to 40 | 95 to 125 | Passive monsters |
| 1 | Gorse Hollow | -60 to -30 | 85 to 115 | One strong monster |
| 2 | Forest Camp | -10 to 10 | 10 to 30 | Safe camp, Rootstone at (0, 20) |
| 2 | Bramble Rise | -45 to 45 | 45 to 75 | Hostile monsters |
| 2 | The Cut | -50 to -10 | 85 to 125 | Hostile monsters, abandoned lumber camps |
| 2 | Mould Dell | 10 to 50 | 85 to 125 | Hostile monsters |
| 2 | Splinter Hollow | -45 to -15 | 130 to 155 | One strong monster |
| 2 | Grudge Clearing | Centre 25 | Centre 155 | Boss, 15 m radius |

## Travel

- The path at the Split Stump leads to the forest and is open from the start. Nothing stops a level 1 player, because players should discover danger for themselves.
- Changing maps takes 2 seconds of standing in the exit. It is not possible while in combat.
- Players arrive in a spot where no monster can reach them. They cannot be attacked for 3 seconds or until they act.
- The forest track is safe to walk. No hostile monster has its spawn point within 8 m of it, except at the Grudge Clearing.

## Safe areas and respawning

- Stillroot and the Forest Camp are safe. No monster spawns in them or can enter.
- Each has a Rootstone. Right-clicking it makes it the player's safe place, and new characters start with the one in Stillroot.
- A defeated player returns to that Rootstone with full health and loses nothing.
- Normal monsters respawn after 30 seconds, strong ones after 2 minutes and the boss after 10 minutes. A monster does not respawn while a player stands within 4 m of its spawn point.

## Background

Centuries ago the world broke into Shards that drift apart. Radix is the last one that still holds its place, and Stillroot is its town. Players never get this as a speech. They pick it up from names, a few lines of dialogue and the Split Stump. It comes from the old [Idea Page](https://github.com/jonathaneeckhout/jdungeon/wiki/Idea-Page), which also describes the Waking Forest.

The lore is a light background. Nobody is bound to it, and contributors can deviate
where needed.

## Acceptance checks

- [ ] Walking the forest track from the entrance to its last bend starts no fight.
- [ ] No monster can enter Stillroot or the Forest Camp.
- [ ] A defeated player returns to the Rootstone they last used, with full health.
