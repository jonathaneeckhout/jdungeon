---
id: sporecap
name: Sporecap
status: proposed
level: 3
rank: strong
behaviour: hostile
places: [waking_forest]
group_size: 1
experience: standard
gold: 0
drops:
  - {item: spore_cap, chance: 100%}
idea_from: https://github.com/jonathaneeckhout/jdungeon/issues/166
---

# Sporecap

> This is a filled-in example of the [monster template](../monster.md). The Sporecap
> is not part of the MVP.

It is based on the "Caster" from
[issue #166](https://github.com/jonathaneeckhout/jdungeon/issues/166), an enemy
that prepares a large attack, so that players choose between interrupting it and
running away.

**In one sentence:** a walking mushroom that swells up to burst, and the group must
stop it together or get out of the way.

## What the player sees

A mushroom about 2 m tall that waddles after its target. When it prepares Spore
Burst it stops, swells for 3 seconds and glows brighter. A circle on the ground
shows how far the burst will reach. If it is interrupted, it deflates with a wheeze.

## What the player has to decide

- **Stay and interrupt:** put enough damage into it before the 3 seconds are over.
  This keeps the fight short, but everyone still inside is hit if it fails.
- **Step out:** walking out takes less than a second. The Warrior and Monk then
  cannot attack until the burst is over, and casts are cancelled.

Three players can count on interrupting it. Two players have to judge whether their
best skills are ready.

## Stats

These follow from level 3 and strong rank, with no exceptions: 792 health, 17.6
attack and 68 defense.

## Abilities

| Ability | When it is used | Who it hits and range | Effect | How players answer it |
| --- | --- | --- | --- | --- |
| Spore Burst | First 6 seconds after the fight starts, then 6 seconds after the last one ended | Every player within 4 m when it ends | A 3-second cast, then 2 × attack to each player. It does not move or attack while casting. | Deal 10% of its maximum health (80 damage) during the cast, stun it, or stand more than 4 m away |

After a burst or an interruption, its next normal attack comes 2 seconds later.

| Player at level 3, wearing only a weapon | Health | Normal hit | Spore Burst |
| --- | --- | --- | --- |
| Warrior | 132 | 14 | 28 |
| Monk | 110 | 15 | 30 |
| Ranger | 100 | 16 | 31 |
| Mage | 88 | 16 | 33 |

These are averages. Each hit varies by 20% either way.

## New rules needed

1. Monsters can cast. The combat rules describe casting only for players.
2. A monster's attack can hit every player in an area.
3. Damage can interrupt a monster's cast. Players' casts are never interrupted by
   damage.

Other monsters can use the first two as well, so they belong in the combat rules and
not in this sheet.

## Numbers checked

A script based on the combat simulation played 2,000 fights for each group and
choice.

| Group | Burst interrupted when everyone stays | Fight length, staying | Fight length, stepping out |
| --- | --- | --- | --- |
| Warrior, Mage, Monk | 100% | 12 s | 13.5 s |
| Mage, Ranger, Monk | 100% | 12 s | 13 s |
| Warrior, Monk | 75% | 22 s | 28.6 s |
| Mage, Monk | 68% | 21.5 s | 22 s |
| Ranger, Mage | 51% | 21.5 s | 21.5 s |

- **Danger:** a Ranger and Mage who always stay lose at least one player in 13% of
  fights. Nobody was defeated when they stepped out.
- **Why not a normal monster:** a first version for one player was usually defeated
  before its burst mattered, because a solo fight lasts only 6 to 8 seconds.
- **Not covered:** potions, armour, walking other than leaving the circle, and
  players who save skills for the interruption. Saving them should make interrupting
  easier.
- **Guesses:** all numbers in the ability table. The script supports them, but nobody
  has played them.

## Acceptance tests

| Test | Situation and action | Expected result | Kind |
| --- | --- | --- | --- |
| S1 | Players deal 80 damage in total during the cast | The cast stops, and nobody takes burst damage | Automatic |
| S2 | Players deal 79 damage in total during the cast | The burst happens after 3 seconds | Automatic |
| S3 | One player stands 3.9 m away and another 4.1 m away when it bursts | Only the first is hit | Two players |
| S4 | A level 3 Mage with no equipment besides a weapon takes a burst with an average roll | 33 damage | Automatic |
| S5 | It casts Spore Burst with a player next to it | It does not move or make normal attacks until the cast ends | Automatic |
| S6 | Two new players meet it for the first time | Both can say afterwards what the circle meant | Playtest |
