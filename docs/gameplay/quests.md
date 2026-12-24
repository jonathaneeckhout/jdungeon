# Quests
Quests give players objectives and connect exploration, combat, NPCs, and the
world.

## Structure

Quest-giver NPCs offer, advance, and complete quests. Quest chains exist, but
the game does not require one overarching main story. Players discover
objectives naturally through NPCs, locations, exploration, and the results of
previous quests.

Quests may ask players to:

- Defeat enemies.
- Travel to or discover locations.
- Interact with NPCs or objects.
- Collect a required item.

Quest choices may change the current conversation or objective, but do not
permanently alter the shared world.

## Tracking

The game provides a quest log with readable objectives and restrained map
markers. Guidance should help players understand what to do without removing
the value of exploration.

## Completion

Players can abandon and restart quests. The initial design avoids permanent
quest failure and time pressure.

Quest experience and rewards are granted individually. Players
make progress together by fighting together, in a party or not, as described in
[Multiplayer rules](multiplayer_rules.md#credit-for-a-fight).

## MVP quests

Five quests form the main chain, *The Forest Wakes*, and three are side quests.

The story: lumberjacks cut too deep into the old forest, and it woke up. The animals fled, a mould took the lumberjacks, and the oldest tree sends its roots towards the town.

| Quest | From | Level | Available after | Objectives | For |
| --- | --- | --- | --- | --- | --- |
| [1. Something in the Roots](first_player_journey.md) | Fernand | 1 | Start | Defeat 6 wild boars and 4 blue moles, look at the Split Stump | Solo |
| 2. Axes in the Stumps | Turtur | 2 | Quest 1 | Defeat 10 bushlings, collect 3 old axes on Bramble Rise | Solo |
| 3. The Lost Crew | Warden Hale | 3 | Quest 2 | Search 3 abandoned camps in the Cut, defeat 12 stumplings | Solo |
| 4. What the Mould Wants | Warden Hale | 4 | Quest 3 | Defeat 10 molded lumberjacks and 10 cap hounds, find the foreman's journal in Mould Dell | Solo |
| 5. The Oldest Grudge | Warden Hale | 5 | Quest 4 | Defeat Grudgewood | Four players |
| Milk for the Camp | Milk Lady | 2 | Quest 1 | Bring a milk crate to Oda, use the camp's Rootstone | Solo |
| Big as My Shed | Fernand | 3 | Quest 1 | Defeat Old Gorse | Two or three players |
| Splinters | Warden Hale | 4 | Quest 3 | Defeat Old Splinter | Two or three players |

- **Handing in:** each quest ends with the character who gave it. *Milk for the Camp* ends with Oda.
- **Collected objects:** the axes, camps and journal are world objects that every player can use for themselves. Quest items take no inventory slot and cannot be sold.
- **Level** is a suggestion, not a requirement. The "available after" column is the only lock.
- **Group quests** can be accepted alone, but the log says how many players are recommended.
- **After the last quest,** Hale says the roots have stopped, for now. Grudgewood still returns every 10 minutes, because quests never change the shared world.
- **Experience:** each quest gives 50 × its level, as described in [Progression rules](progression_rules.md). With the required fights, quests 1 to 4 and the milk quest give a solo player 1,336 of the 1,500 experience needed for level 5. About 11 extra monsters are enough for the rest.

Escort quests are not part of the MVP.

### Acceptance checks

- [ ] A solo player can finish quests 1 to 4 and *Milk for the Camp* with every class.
- [ ] Ten players can search the same abandoned camp without waiting for each other.
