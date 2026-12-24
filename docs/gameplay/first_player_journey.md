# First player journey

## The journey in short

A new player arrives in the town of Stillroot, helps old Fernand find out why boars are ruining the fields, and reaches level 2. It takes a practised player about 6 minutes. A new player probably needs 10 to 15, which only a playtest can confirm.

The journey uses one town, one zone, one quest, three characters and two kinds of monster. It can be played alone from start to finish, by every class.

**What is settled:** the [combat rules and skills](combat_rules.md), passive monsters in starting areas, no penalty for defeat, gold earned by selling loot, and distances in virtual metres (m). **Everything else here is a starting value that can still change**, including all names and numbers.

## The place

Town and meadow are one continuous outdoor map, so walking out of the gate shows no loading screen.

![Map of Stillroot and Clover Meadow. North is to the right.](images/map_stillroot.svg)

Positions are metres east and north of the Rootstone, the standing stone in the town square.

| Place | East | North | What it is |
| --- | --- | --- | --- |
| Rootstone | 0 | 0 | Where new characters appear and defeated players return |
| Stillroot | -20 to 20 | -20 to 20 | Safe town, with one gate in the north wall at (0, 20) |
| Clover Meadow | -20 to 20 | 40 to 80 | Trampled fields with 10 wild boars |
| Dug-up Path | 10 to 40 | 95 to 125 | Broken track with 8 blue moles |
| Split Stump | 30 | 130 | The quest's last stop |
| Waking Forest | All | 135 and beyond | The next map, open from the start but dangerous |

- **Safe town:** no monster spawns in Stillroot or can enter it. The nearest boar gives up at least 5 m before the gate.
- **Spawns:** monsters stand at least 8 m apart, never in groups, and wander up to 3 m from their spawn point.
- **Room for others:** with a 30-second respawn, the meadow supplies about 20 boars a minute. That is enough for several players at once.

### Characters

| Name | East, north | Role | What they do |
| --- | --- | --- | --- |
| Fernand | 6, 14 | Quest giver | A grumpy old farmer who says they were once a great fighter |
| Milk Lady | -10, 6 | Trader | Sells supplies and buys any loot |
| Turtur | 12, -4 | Trader | A turtle blacksmith who sells equipment and buys any loot |

The story behind the place is in [World](world.md).

## The journey step by step

1. **Create a character.** The player picks a name and one of the four classes. Each class shows one sentence and its two starting skills. The class cannot be changed later.
2. **Arrive.** The character appears beside the Rootstone with a weapon, 2 loaves of bread and 1 health potion. Fernand stands 15 m away with a quest marker overhead.
3. **Accept the quest.** Right-clicking Fernand walks the character over and opens the conversation. Accepting adds *Something in the Roots* to the quest log and marks the meadow on the map.
4. **Walk to Clover Meadow.** The boars are passive, so the player chooses the first fight.
5. **Defeat 6 wild boars.** Each fight takes 6 to 9 seconds. The player learns basic attacks, both skills, picking up loot and eating bread between fights.
6. **Defeat 4 blue moles.** They are level 2, so they hit slightly harder. The player has to watch their health and food.
7. **Look at the Split Stump.** An axe is stuck in a dead stump that has grown fresh green leaves. All its roots point towards the town. Looking at it completes the last objective.
8. **Walk back.** Stillroot is about 30 seconds away. Nothing attacks on the way.
9. **Sell loot and buy supplies.** The Milk Lady pays at least 38 gold for the scraps and claws. That buys, for example, a health potion and 4 loaves, or a padded vest from Turtur.
10. **Hand in the quest.** Fernand gives 50 experience and a better weapon. This always brings the player to level 2, if extra fights have not done so already.
11. **Level up.** Health is restored in full, stats rise, and a third skill appears on the hotbar with a short explanation.
12. **Choose what is next.** Fernand mentions a huge boar beyond the meadow that nobody should face alone. The player can log out safely in town or go and try the new skill.

Steps 9 and 10 can be done in either order.

### If the player is defeated

They return to the Rootstone with full health and keep everything, including quest progress. The boars are 13 seconds away and the moles 25. The monster they were fighting heals, as the combat rules say.

### If the player logs out or disconnects

The character, inventory, gold and quest progress are saved. They come back where they left if that is in town, and at the Rootstone otherwise. A player who only lost the connection and is back within 5 minutes returns to exactly the same spot.

## Quest: Something in the Roots

Fernand wants the boars out of the fields. The player finds that the animals are fleeing the forest.

| Order | Objective | Text in the quest log |
| --- | --- | --- |
| 1 | Defeat 6 wild boars | Drive the boars out of Clover Meadow (0/6) |
| 2 | Defeat 4 blue moles | Clear the moles from the Dug-up Path (0/4) |
| 3 | Interact with the Split Stump | Look at the stump by the forest |
| 4 | Talk to Fernand | Tell Fernand what you saw |

**Rewards:** 50 experience and one level 2 weapon for the player's class.

- Objectives unlock in order. Moles defeated before objective 2 starts give experience and loot but do not count.
- The stump never changes and is never used up, so any number of players can look at it.
- The quest can be abandoned and restarted. Its counts then start again. It can be completed once per character.

**Dialogue**

- **Offer:** "Back in my day, boars ran from me. Now they run through my clover. Drive a few off, will you? And see what those moles did to the path."
- **While active:** "Still boars out there. I can hear them chewing."
- **At the stump:** "The stump is dead, but its leaves are green. Every root points towards Stillroot."
- **Hand-in:** "Pointing at us? Hm. Those animals weren't attacking anything. They were running. Take this, it served me well."
- **After:** "There's a boar past the meadow as big as my shed. Don't go alone. I did once."

## Monsters

Both are normal, passive monsters that use the standard stats from the combat rules and have no special abilities.

| Monster | Level | Health | Attack | Defense | Experience | Drops |
| --- | --- | --- | --- | --- | --- | --- |
| Wild boar | 1 | 120 | 8 | 50 | 10 | Leather scraps (always), boar meat (50%) |
| Blue mole | 2 | 126 | 8.4 | 59 | 12 | Mole claw (always), carrot (50%) |

## Items

| Item | Buy | Sell | Stack | What it does |
| --- | --- | --- | --- | --- |
| Bread | 5 | 1 | 20 | Food |
| Boar meat | Not sold | 2 | 20 | Food |
| Carrot | Not sold | 2 | 20 | Food |
| Health potion | 15 | 3 | 10 | Restores 25% of maximum health, 30 s cooldown |
| Leather scraps | Not sold | 3 | 20 | Only for selling |
| Mole claw | Not sold | 5 | 20 | Only for selling |
| Class weapon | Not sold | 5 | 1 | See below |

- **Food** restores 5% of maximum health per second for 10 seconds. It works only out of combat, stops when combat starts, and moving is allowed. All food is equal for now, so meat and carrots are a choice between eating and selling.
- **Inventory** has 20 slots. The equipped weapon does not use one.
- **Gold:** the player starts with 0. The required fights always give 6 leather scraps and 4 mole claws, worth 38 gold.

| Class | Starting weapon, level 1 (8 to 12 damage) | Quest reward, level 2 (8.4 to 12.6 damage) |
| --- | --- | --- |
| Warrior | Worn Sword | Fernand's Old Sword |
| Mage | Worn Staff | Fernand's Old Staff |
| Ranger | Worn Bow | Fernand's Old Bow |
| Monk | Worn Wraps | Fernand's Old Wraps |

## Reaching level 2

Level 2 needs 150 experience. The quest's fights give 108 and the hand-in gives 50, so the total is 158, and 8 carries over to level 3. A player who fights four or five more monsters than needed levels up in the field instead.

| Class | Health | Defense | Power stat | New skill |
| --- | --- | --- | --- | --- |
| Warrior | 120 to 126 | 120 to 141 | 10 to 10.5 | Cleave |
| Mage | 80 to 84 | 40 to 47 | 10 to 10.5 | Arcane Ward |
| Ranger | 90 to 95 | 60 to 71 | 10 to 10.5 | Crippling Shot |
| Monk | 100 to 105 | 80 to 94 | 10 to 10.5 | Rushing Kick |

## Playing it with others

- **Credit:** every player who contributed at least 5% of a monster's health gets its full experience and one quest count, in a party or not. Damage, healing and shields all count. One basic attack is enough on a boar or mole. The full rules are in [Multiplayer rules](multiplayer_rules.md).
- **Loot:** each of those players gets their own drops on the ground, which only they can see and take, for 5 minutes.
- **Consequence:** two players who share every fight finish the quest together, and each still earns at least 38 gold.

## Simulated fights

The journey works with the combat rules, with room to improve for the Ranger and Mage. A script played the ten fights 4,000 times per class, with 15 seconds between fights and food eaten below 60% health.

| Class | Boar fight | Mole fight | Lowest health, typical run | Food eaten | Runs with a defeat |
| --- | --- | --- | --- | --- | --- |
| Warrior | 7.5 s | 7.5 s | 54% | 1.4 | 0% |
| Monk | 6 s | 7.5 s | 71% | 0 | 0% |
| Ranger | 8 s | 8 s | 41% | 4.0 | 1.0% |
| Mage | 6 s | 6 s | 47% | 4.0 | 0.5% |

- Fight times are medians. A Warrior's fight lasts up to 9 seconds, just over the 6 to 8 second goal.
- With only 8 seconds between fights, the Ranger is defeated in 2.5% of runs and the Mage in 2.3%.
- A player who never starts a fight below half health was never defeated.
- Two loaves plus drops give about 7 pieces of food on average, against 4 eaten.
- The script ignores walking during fights, potions, Frost Snare and Roll Back. The last two should help the Mage and Ranger.

## Acceptance checks

- [ ] A new character of each class can go from creation to level 2 without help from another player.
- [ ] The character starts at the Rootstone with the listed items and 0 gold.
- [ ] No boar or mole attacks a player who has not harmed it.
- [ ] No monster can enter Stillroot.
- [ ] Selling 6 leather scraps and 4 mole claws gives exactly 38 gold.
- [ ] A player who fights only the required monsters has 108 experience before the hand-in and is level 2 with 8 after it.
- [ ] Levelling up restores health, raises the stats as listed and adds the class's third skill.
- [ ] Being defeated during the quest loses no items, gold, experience or progress.
- [ ] Logging out and back in at any step keeps the quest progress.
- [ ] Two players who both hurt the same boar both get 10 experience and one count.

## Related pages

- [World](world.md): the other places and the Waking Forest.
- [Monsters](monsters.md): the huge boar, the boss and all other monsters.
- [Quests](quests.md): what comes after this quest.
