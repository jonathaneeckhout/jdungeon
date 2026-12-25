# Acceptance tests

Every rule and sheet ends with acceptance tests: short checks that say when it is
built correctly. Whoever builds it makes them pass, and the reviewer checks them.

## How to write one

Each test names a starting situation, one action, and a result that can be seen or
measured. "Combat feels good" is not a test. "A Firebolt from 7.6 m does nothing
and costs no Mana" is.

| Kind | Used for | Who runs it |
| --- | --- | --- |
| Automatic | Formulas, timers, rewards, saved data | A script, on every pull request |
| Two players | Anything another player sees or shares | The reviewer, with two game windows |
| Playtest | Length, difficulty, clarity, fun | People, before a release |

Random rolls are fixed in automatic tests, so that the same test always gives the
same result. A change to a gameplay number also needs a simulation or a playtest,
because an automatic test cannot say whether a number is good.

## Tests for the combat rules

These tests check [Combat rules and starter skills](gameplay/combat_rules.md).
"Boar" is the level 1 normal monster in its worked fight. Two tests also use a rule
from outside that page:

- **C6:** the server accepts a skill up to 0.5 m beyond its range, to hide network
  delay.
- **C17:** a monster does not respawn while a player stands within 4 m of its spawn
  point.

| Test | Situation and action | Expected result | Kind |
| --- | --- | --- | --- |
| C1 | A level 1 Warrior with a weapon roll of 10 hits the boar with a fully charged Heavy Strike, not critical | 36 damage | Automatic |
| C2 | The same Warrior rolls 11 and lands a critical basic attack | 29 damage | Automatic |
| C3 | A player with a newly filled marble bag makes 100 single-target hits | Exactly 10 are critical, with never more than 18 normal hits between two of them | Automatic |
| C4 | A Mage starts Firebolt and moves after 1 second | No damage, no Mana spent, no cooldown | Automatic |
| C5 | A Mage is hit while casting Firebolt | The cast finishes on time | Automatic |
| C6 | A Mage uses Firebolt, which has a range of 7 m, on a monster 7.6 m away | Nothing is spent, and the player is told why | Automatic |
| C7 | A Monk fighting a boar selects another player within 5 m and uses Mending Touch | That player is healed, and basic attacks on the boar continue after the cast | Two players |
| C8 | A Monk with no player selected uses Mending Touch | The Monk is healed | Automatic |
| C9 | A Monk's heal of 30 lands on a player who misses 10 health and is on a monster's list | 10 health restored, and the Monk gains 5 threat | Automatic |
| C10 | A monster's target has 100 threat, and another player goes from 110 to 111 | It keeps its target at 110 and switches at 111 | Automatic |
| C11 | A Warrior uses Challenge on a monster attacking someone else | It attacks the Warrior for the next 4 seconds | Two players |
| C12 | A player stands next to a passive monster without harming it | It never attacks | Automatic |
| C13 | A player walks to within 4 m of a hostile monster in clear sight | It attacks, and the player starts with 1 threat | Automatic |
| C14 | A player lures a monster more than 15 m from its spawn point | It walks back, cannot be harmed, and returns to full health | Automatic |
| C15 | A Mage uses Frost Snare on a strong monster, and a second Mage does the same 6 seconds after the root ends | The first root lasts 1.5 seconds. The second Frost Snare does damage but does not root. | Automatic |
| C16 | A Warrior uses Cleave with a passive monster in range that nobody is fighting or has selected | That monster takes no damage | Automatic |
| C17 | A normal monster is defeated, with no player within 4 m of its spawn point | A new one appears after 30 seconds | Automatic |
| C18 | Ten players of each class each fight five even-level normal monsters alone | The median fight takes 6 to 8 seconds for every class | Playtest |
| C19 | Three boars standing together are fighting a player who stands still in open ground | Each stops 1.2 m from the player and at least 1 m from the others, and all three attack | Automatic |
| C20 | A player surrounded by seven monsters walks away through them | The player is not slowed or stopped | Two players |
| C21 | Eight monsters fight one player who stands still | All eight attack | Automatic |

Tests for other rules belong in the document that describes them, in the same form.
