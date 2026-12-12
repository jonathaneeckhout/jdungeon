# Stats
This document describes the stats used by entities and how they affect gameplay.

## Health
Health represents an entity’s life. Each entity has a maximum health value, which is also its starting health unless the game specifies otherwise. An entity’s current health cannot exceed its maximum health.

When an entity’s health reaches 0, it is considered dead and normally can no longer interact with the game. Any exceptions, such as revival or scripted interactions, are defined by the game’s rules.

## Defense
Defense reduces the damage an entity takes. Damage reduction depends on the defender’s total defense, a constant k, and the attacker’s level:
```
damage reduction (%) = defense / (defense + k + 85 × attacker level) × 100
```

`defense` is the defender’s total defense. `k` is a constant; in this game, `k = 400`. `The 85 × attacker level` term represents how much additional defense is needed for each attacker level to maintain the same damage reduction.

For example, with 100 defense against a level 1 attacker:
```
damage reduction = 100 / (100 + 400 + 85) × 100 ≈ 17.4%
```

Damage taken is the incoming damage multiplied by the portion not reduced:
```
damage taken = incoming damage × (1 − damage reduction / 100)
```
## Strength
Strength represents physical power. It increases the effectiveness of physical attacks and may also affect actions that rely on physical force.

## Intellect
Intellect represents mental or magical ability. It increases the effectiveness of abilities that rely on intellect, such as spells or other magical effects.

## Dexterity
Dexterity represents coordination, speed, and precision. It may affect actions such as accuracy, evasion, attack speed, or abilities that rely on precise movement.

## Level
Level indicates an entity’s current progression and provides a general indication of its strength. Players and monsters have levels.