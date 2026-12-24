# Progression rules
This document gives the exact levels, experience, level-up rewards and respawn
rules for the MVP. [Progression](progression.md) describes the intent behind
them. Equipment, consumables and gold are in [Item and gold rules](item_rules.md).

The level limit of 5 is decided. The other numbers are starting values, checked
with a small simulation and meant to be tuned by playtesting.

## Levels and experience

Reaching level 5 takes 1,500 experience. The five solo quests of the MVP and the monsters they ask for give 1,336 of that, or 89%.

```math
\text{experience to the next level} = 150 \times L
```

| Level | To the next level | Normal monster of this level | Quest of this level |
| --- | --- | --- | --- |
| 1 | 150 | 10 | 50 |
| 2 | 300 | 12 | 100 |
| 3 | 450 | 14 | 150 |
| 4 | 600 | 16 | 200 |
| 5 | Limit | 18 | None |

This is how a solo player who does every solo quest moves through the levels:

| Quest | Required monsters | Monsters give | Quest gives | Total so far | Reaches |
| --- | --- | --- | --- | --- | --- |
| Something in the Roots | 6 boars, 4 moles | 108 | 50 | 158 | Level 2, at 150 |
| Axes in the Stumps | 10 bushlings | 140 | 100 | 398 | Still level 2 |
| Milk for the Camp | None | 0 | 100 | 498 | Level 3, at 450 |
| The Lost Crew | 12 stumplings | 168 | 150 | 816 | Still level 3 |
| What the Mould Wants | 10 lumberjacks, 10 cap hounds | 320 | 200 | 1,336 | Level 4 on the way, at 900 |

The last 164 are about 11 more monsters along the way. A player who also does the two group quests needs no extra ones.

- **Monsters** give 8 + 2 × their level. Strong monsters give 4 times that and bosses 10 times.
- **Quests** give 50 × their level, once per character. The boss quest is level 5, where experience no longer counts, so it gives other rewards.
- **Sharing:** the table shows what each eligible player gets. [Multiplayer rules](multiplayer_rules.md#credit-for-a-fight) decides who is eligible.
- **Weaker monsters** give 20% less for each level they are below the player, and never less than 20%. Round to the nearest whole number.
- **Stronger monsters** count as at most 2 levels above the player. A level 1 player in a boss fight gets 140 experience instead of 180.
- **Carrying over:** experience beyond a level counts towards the next, and one reward can give several levels.
- **At level 5** the bar shows as full, and further experience is discarded.

The first quest, Something in the Roots, always gives level 2: 6 boars and 4 moles give 108, the hand-in 50, and 8 carries over.

### Level-up rewards

Every level raises health, defense and the power stat automatically, as listed in the
[combat rules](combat_rules.md#class-stats). It also restores health in full, even during a fight. There are no points to spend. A defeated player who levels up stays defeated.

| Level | What is new |
| --- | --- |
| 1 | Two skills, a weapon, and level 1 armour at the trader |
| 2 | Third skill, and a better weapon from the first quest |
| 3 | Fourth skill, and level 3 weapon and armour |
| 4 | The charm slot |
| 5 | Level 5 weapon and armour, and the boss weapon |

## Defeat and respawn

The walk back is the only cost of defeat.

1. At 0 health the player is defeated. Casts, charges, effects and food stop, and every monster removes them from its threat list.
2. The character lies on the ground and cannot act. The player can still look around and chat.
3. A "Return" button appears at once. After 60 seconds the player returns automatically.
4. The character appears at their last selected safe location, out of combat, with full health and the resource their class starts with.

- **Kept:** experience, items, equipment, gold and quest progress.
- **Not reset:** cooldowns keep running, and the critical bag stays as it was.
- **Safe location:** a new character starts with the Rootstone in Stillroot. Right-clicking another one selects it.
- **Logging out while defeated:** the player comes back at the safe location, as in step 4.
- **Reviving:** players cannot revive each other in the MVP.

## Do the numbers fit the combat rules?

Yes for solo play. The boss needs its own numbers. A script played 4,000 fights per class against a normal monster of the same level.

| Typical fight time | Warrior | Monk | Ranger | Mage |
| --- | --- | --- | --- | --- |
| Level 1, starting weapon only | 7.5 s | 6 s | 8 s | 6 s |
| Level 3, level 3 equipment | 7.5 s | 6 s | 8 s | 6 s |
| Level 5, still in level 3 equipment | 7.5 s | 6 s | 8 s | 6 s |
| Level 5, level 5 equipment | 7.5 s | 6 s | 8 s | 6 s |
| Level 5, boss weapon and Charm of Luck | 6 s | 6 s | 6 s | 6 s |

- **Best equipment:** 38% of the Monk's fights with the boss weapon and Charm of Luck fall outside 6 to 8 seconds, almost all because they are faster. Without those two items it is 6%.
- **Armour matters most to the fragile classes:** at level 5 it cuts the health a Ranger loses per fight from about 31% to 25%, and a Mage from 28% to 21%.
- **Levelling:** 50 to 54 minutes to level 5 for a solo player who follows the five solo quests, with 22 seconds between fights and 4 minutes of walking and talking per quest. Both are guesses, and a new player will take longer.
- **In a party:** four players finish each fight faster but still walk between them. An estimate is about 20% more experience per hour than alone.
- **Boss:** with level 5 armour, two parties of three won 66% and 93% of 300 fights each. That is with the merged multipliers of × 12 health and × 2.5 attack. The MVP boss, Grudgewood, has × 24 health and × 2.5 attack instead. A separate simulation tested it with level 5 trader equipment: parties of four that play well won 78% to 100% of fights, and parties of three 2% to 67%.

**Not tested:** the Charm of Stone, potions and tonics, movement inside fights, groups of monsters, and boss abilities other than a double hit every third attack.

## How to tell it is built correctly

- [ ] A level 1 player with 108 experience who receives 50 becomes level 2 with 8 experience.
- [ ] A level 2 player with 0 experience who receives 800 becomes level 4 with 50.
- [ ] A level 5 player's experience never changes, whatever they defeat.
- [ ] A level 4 player gets 4 experience for a wild boar, and a level 1 player gets 140 for the boss.
- [ ] A defeated player returns with full health and the same experience, items, gold and quest progress.
