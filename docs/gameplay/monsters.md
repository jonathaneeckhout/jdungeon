# Monsters

This document lists every monster and boss of the MVP. Names and numbers are starting
values that can still change after playtesting.

The MVP has six normal monsters, two strong ones and one boss. Health, attack and defense follow the [combat rules](combat_rules.md), which give a boss 24 times the health of a normal monster.

| Monster | Rank, level | Health | Attack | Defense | Behaviour | Special ability | Drops |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Wild boar | Normal, 1 | 120 | 8 | 50 | Passive | None | Leather scraps, boar meat |
| Blue mole | Normal, 2 | 126 | 8.4 | 59 | Passive | None | Mole claw, carrot |
| Bushling | Normal, 3 | 132 | 8.8 | 68 | Hostile | None | Tangled twigs, unripe berries |
| Stumpling | Normal, 3 | 132 | 8.8 | 68 | Hostile | Root Snag | Amber sap, apple |
| Molded lumberjack | Normal, 4 | 138 | 9.2 | 77 | Hostile | Overhead Chop | Broken axe head, bread, 4 to 8 gold (50%) |
| Cap hound | Normal, 4 | 138 | 9.2 | 77 | Hostile | Pounce | Magic mushroom, apple |
| Old Gorse | Strong, 3 | 792 | 17.6 | 68 | Passive | Gore | Gorse tusk |
| Old Splinter | Strong, 4 | 828 | 18.4 | 77 | Hostile | Stump Slam | Heartwood, 15 to 25 gold (always) |
| Grudgewood | Boss, 5 | 3,456 | 24 | 86 | Hostile | See "The boss" below | Grudgewood amber, 40 to 60 gold (always) |

The first drop listed always falls, and food falls half the time. Gold comes on top, and each player with credit rolls their own. Credit is defined in [Multiplayer rules](multiplayer_rules.md#credit-for-a-fight).

The strong monsters and the boss can also drop equipment. Old Gorse and Old Splinter have a 25% chance of a cap or vest, and Grudgewood has a 25% chance of the Rootbound weapon for the player's class. The details are in [Item and gold rules](item_rules.md).

## Abilities

- **Root Snag:** every fourth attack also roots its target for 2 seconds.
- **Overhead Chop:** every third attack winds up for 1.5 seconds and then does double damage. It misses a player who is more than 2.5 m away when it lands.
- **Pounce:** a hound that starts a fight from 2 to 5 m away leaps to its target and attacks at once.
- **Gore:** every third attack does double damage, as in the combat rules' worked fight.
- **Stump Slam:** every 12 seconds, Old Splinter winds up for 2 seconds and then does double damage to everyone within 3 m. It makes no other attacks while winding up.

Every wind-up marks the area it will hit on the ground. Two seconds is enough to walk 9 m, so escaping takes attention and not fast reactions.

## Artwork

What each monster looks like is in [Monsters: looks](../graphics/monsters.md). Until new art is made, these pictures from the old game can serve as placeholders. They are in [`assets/images/enemies`](https://github.com/jonathaneeckhout/jdungeon/tree/old-game/assets/images/enemies) on the `old-game` branch, under the BSD 2-Clause License.

| Monster | Folder |
| --- | --- |
| Wild boar, Old Gorse | `boar` |
| Blue mole | `bluemole` |
| Bushling | `bushman` |
| Stumpling | `treetrunkguy` |
| Molded lumberjack | `moldeddruvar` |
| Cap hound | `mushroomdog` |
| Old Splinter | `hoppingtreetrunk` |
| Grudgewood | `floatingtree` |

## The boss: Grudgewood

Grudgewood is an ancient tree with the lumberjacks' axes still in its bark. Four level 5 players beat it in about 50 seconds if they step out of its slams and free each other from its roots.

It attacks every 2 seconds for 24 on average, like any other monster. It also uses an ability every 8 seconds, starting 8 seconds into the fight. Root Slam and Grasping Roots take turns, with Root Slam first.

| Ability | What happens | What players do |
| --- | --- | --- |
| Root Slam | A circle of 3 m radius appears under its current target and stays there. After 2.5 seconds, everyone inside takes 3.5 times its attack. It makes no other attacks meanwhile. | Walk out of the circle, or use Guard or Arcane Ward |
| Grasping Roots | A Holding Root grabs a random player who is not its current target. That player cannot move and takes 0.7 times its attack every 2 seconds, for up to 10 seconds. | Everyone attacks the root to free them |
| Wake the Stumps | Once, at half health, two level 3 stumplings appear and attack two random players | Use area skills, or let a Warrior take them on |

### Exact rules

- **Holding Root:** 72 health and 86 defense. It cannot be stunned, rooted or slowed, and gives no experience or loot. The held player can still attack and use skills, but Roll Back and Rushing Kick do not move them.
- **Only one player fighting:** Grasping Roots takes the current target.
- **Challenge** works on the boss. It decides who the next Root Slam lands on, so a Warrior can place it away from the group.
- **More than four players:** nothing changes. The boss keeps the same health and abilities, so larger groups find it easier. Scaling may come after the MVP.
- **Giving up:** more than 15 m from its spawn point, or with nobody left, it walks back and heals fully. Its roots and stumplings disappear.
- **No role is required.** No ability needs a particular class.
- **Summoned stumplings** give no experience or loot and do not count for *The Lost Crew*. The boss's own reward covers the whole fight.
- **When Grudgewood is defeated,** its living roots and stumplings disappear at once, any held player is free, and a Root Slam that has not landed yet is cancelled.

## Simulated fights

A simplified simulation supports these numbers. Each result is 800 fights with random rolls, at level 5 with 16 extra health and 80 extra defense from equipment. "Plays well" means each player leaves 9 slams in 10 and everyone attacks the roots. "Ignores abilities" means nobody does either.

| Party against Grudgewood | Plays well | Ignores abilities | Typical length |
| --- | --- | --- | --- |
| Warrior, Mage, Ranger, Monk | 100% wins | 35% wins | 52 s |
| Two Warriors, two Rangers | 100% | 0% | 48 s |
| Mage, Ranger, two Monks | 98% | 0% | 56 s |
| Two Mages, two Rangers | 98% | 2% | 54 s |
| Four Warriors | 100% | Not tested | 56 s |
| Four Mages | 84% | Not tested | 68 s |
| Four Monks | 78% | Not tested | 60 s |
| Warrior, Mage, Ranger | 67% | Not tested | 72 s |
| Two Warriors, Ranger | 40% | Not tested | 78 s |
| Mage, Ranger, Monk | 2% | Not tested | 92 s |
| Mage, Ranger | 0% | Not tested | None won |

- **Someone often falls.** Without a Warrior, most fights had at least one player defeated, even when the party won. That is the first thing to watch in a playtest.
- **Old Gorse and Old Splinter:** every pair tested won all its fights, in 19 to 25 seconds. Three players needed 13 or 14. A lone Warrior or Monk never won.
- **Normal forest monsters:** every class won every fight, even one level below the monster. They usually lost 11% to 26% of their health.
- **Not simulated:** walking distances, the exact shape of areas, Root Snag, Pounce, Frost Snare, Roll Back, and more than four players.

## Acceptance checks

- [ ] A player outside the Root Slam circle when it lands takes no damage from it.
- [ ] Defeating a Holding Root frees the player at once.
- [ ] The stumplings appear once per fight, when Grudgewood first drops to half health.
- [ ] When the whole party leaves or is defeated, Grudgewood heals fully and its roots and stumplings disappear.
