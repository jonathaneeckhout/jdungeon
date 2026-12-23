# Combat
Combat is real-time and target-based. Players make decisions by selecting
targets, choosing skills, moving into or out of range, and coordinating with
other players.

The exact formulas, numbers and skills are in
[Combat rules and starter skills](combat_rules.md).

## Starting combat

The player selects an interactable monster and uses the attack interaction.
The character automatically performs basic attacks while the target remains
valid and within range. The player can stop, change targets, or move away.

Monsters in starting areas are passive. Monsters in more dangerous areas are
hostile and automatically attack players who enter their threat range.

## Skills

Each class has four skills, which are always available. Skills are activated
from a hotbar using keyboard shortcuts or mouse clicks. Skills use cooldowns
and may use a class-specific resource.

Class resources support different combat identities: Rage for the Warrior,
Mana for the Mage, Focus for the Ranger, and Spirit for the Monk. Each class
has its own rules for generating and spending its resource.

Some skills are instant, some are cast, and some are charged by holding the key.
Moving cancels a cast or charge at no cost.

Using a skill does not cancel basic attacks, though a cast or charge delays the
next one. Selecting another player, for example to heal them, does not stop
basic attacks either. Movement, attacking another monster, losing a valid
target, or manually stopping combat can interrupt the basic attack cycle.

## Positioning

Range, obstacles, area effects, and enemy placement matter. Players should be
able to make useful positioning decisions without requiring constant
reaction-speed inputs. Facing is not a required combat mechanic.

## Difficulty

Enemy difficulty increases through statistics, abilities, behaviors, and group
requirements. Bosses also have increased health and damage, unique abilities,
recognizable attack patterns, and mechanics that require teamwork.

Normal content supports solo progression. Harder monsters and bosses are
intended to require cooperation.

## Defeat

When a player reaches zero health, the character is defeated and respawns at
the last selected safe location. The initial design applies no experience,
item, currency, or equipment penalty.