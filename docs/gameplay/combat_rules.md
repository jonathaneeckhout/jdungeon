# Combat rules and starter skills
This document gives the exact combat rules, class numbers, monster numbers and
starter skills for the MVP. [Combat](combat.md) describes the intent behind
them.

The rules are decided. The numbers are starting values, checked with a small
simulation and meant to be tuned by playtesting. That covers health, damage,
costs, cooldowns, ranges, durations, chances and unlock levels.

## Healing and monster targets in short

**Healing an ally while fighting a monster.** Select the player, in the world or in the party panel, and press the skill key. The heal goes to the selected player, or to the caster if no player is selected. Selecting a player does not stop the fight: basic attacks continue on the monster the caster was already attacking. Area heals are placed on the ground and heal every player inside.

**Who a monster attacks without a tank.** It attacks whoever has built up the most threat, which is mostly whoever has hurt it most. It switches only when someone passes its current target by more than 10%. Without a tank, the attacks therefore move around the party. No class gets a built-in threat bonus, so no role is mandatory.

## Stats and formulas

Each class has one power stat that drives all of its damage and healing. Every hit rolls its damage between a minimum and a maximum, and players can land critical hits. Attacks never miss.

### Class stats

Each cell shows the level 1 value, then the gain per level.

| Class | Health | Defense | Power stat | Basic attack | Attack every | Range |
| --- | --- | --- | --- | --- | --- | --- |
| Warrior | 120, +6 | 120, +21 | Strength 10, +0.5 | 1.0 × Power | 2.0 s | 1.5 m |
| Monk | 100, +5 | 80, +14 | Dexterity 10, +0.5 | 0.75 × Power | 1.5 s | 1.5 m |
| Ranger | 90, +5 | 60, +11 | Dexterity 10, +0.5 | 0.9 × Power | 2.0 s | 7 m |
| Mage | 80, +4 | 40, +7 | Intellect 10, +0.5 | 0.7 × Power | 2.0 s | 7 m |

**Distance** is measured in virtual metres (m), as a straight line from centre to centre, in any direction and with fractions allowed. Nothing snaps to a grid. One project-wide setting, `PIXELS_PER_METRE`, converts metres to pixels. It starts at 64. Only code that places things in the game world uses pixels. Design documents and skill data always use metres.

Players move at 4.5 metres per second.

### Damage

```math
\text{Power} = \text{weapon roll} + \text{power stat}
```

```math
\text{reduction} = \frac{\text{defense}}{\text{defense} + 400 + 85 \times \text{attacker level}}
```

```math
\text{damage} = \text{multiplier} \times \text{Power} \times \text{critical} \times (1 - \text{reduction}) \times (1 - \text{damage-taken effect})
```

- The reduction formula comes from [Stats](stats.md).
- **Weapon roll:** every weapon has a minimum and maximum damage, 20% below and above its average. Any value in between is equally likely, fractions included. A level 1 weapon averages 10, so it rolls 8 to 12. A weapon that matches the player's level averages 0.5 more per level.
- **Average Power** is therefore 20 at level 1 and 22 at level 3.
- **Critical hits:** 1 in 10 player hits is critical, decided by the marble bag below. Critical is 1.5 for those hits and 1 for all others. The chance is the same for every class.
- **Separate rolls:** an area skill rolls damage and critical separately for each target. Damage over time rolls each time it hurts, but is never critical.
- **Monsters** have no weapon or Power. Their attack value, rolled 20% either way, replaces multiplier × Power. They do not land critical hits.
- Round once, at the end, to the nearest whole number, with halves rounding up. The minimum is 1.
- A shield absorbs the rounded damage before health does.
- Damage beyond the target's remaining health is discarded.

Threat counts the final damage, so a critical hit also builds more threat.

### Critical hits: the marble bag

Each player has a bag of 10 marbles, and 1 of them is critical. Every hit or heal that can be critical takes one marble out at random. When the bag is empty, it is filled again. Every full bag therefore gives exactly one critical hit, and there are never more than 18 normal hits between two of them. With independent 10% rolls, about 1 gap in 7 would be longer than that.

The bag follows these rules:

- **Filling:** the bag is first filled at the player's first hit after logging in. It carries over between fights and through defeat, so leaving a fight cannot refresh it.
- **When a marble is taken:** when the hit or heal lands. A cancelled cast or charge takes none.
- **Area skills** take one marble for each target.
- **Other chances:** the bag is the smallest one that gives the exact chance. For example, 15% is 3 critical marbles in 20. If a player's chance changes, the current bag is finished first.
- **Hidden:** the bag is kept on the server and never shown, because a player who knew it could save a big skill for the critical marble.

Damage ranges do not use a bag. They are rolled fresh for each hit.

### Healing and shields

Healing is multiplier × Power × critical, rolled and rounded the same way. Healing over time is never critical. Shields use average Power and are never critical, so players can count on their size. Defense does not affect healing or shields, and healing stops at maximum health.

Out of combat, players regain 1% of maximum health per second. Food is faster and works only out of combat. A health potion restores 25% of maximum health, with a 30-second cooldown.

### Timing

- A basic attack lands when its timer is ready, the target is in range and in sight, and the player is standing still. The timer keeps running while the player moves.
- The first basic attack is immediate.
- After a player starts any skill, they cannot start another for 1 second.
- An instant skill neither delays nor resets basic attacks.
- When things happen at the same moment, resolve resource regeneration, then damage and healing over time. Then each player finishes a cast or charge, makes a basic attack and starts a new skill, in that order. Monsters act last.
- Combat ends 5 seconds after a player last dealt, took or healed damage, once no monster has that player on its threat list.

### Instant, cast and charge skills

| Type | How it is used | When it takes effect |
| --- | --- | --- |
| Instant | Press the key. Can be used while moving. | At once |
| Cast | Press the key and stand still until the bar fills | When the bar is full |
| Charge | Hold the key and stand still while power builds, then release | On release. Damage rises evenly from the lowest to the highest multiplier, and full charge releases by itself. |

These rules cover both casts and charges:

- **Target:** fixed when the skill starts. The player can then select someone else without changing it.
- **Cost and cooldown:** both apply when the skill takes effect. The player needs the full cost to start.
- **Basic attacks:** held until the skill ends. One that became ready in the meantime lands right after it, and the timer restarts from there.
- **Cancelling:** moving, pressing Esc, being stunned or being defeated cancels it, with no cost or cooldown. So does the target being defeated, leaving sight, or being more than 2 metres beyond the skill's range at the end.
- **Taking damage** does not interrupt or slow it.
- **From the hotbar:** clicking a charge skill starts it, and clicking again releases it.

### Resources

Every resource has a maximum of 100.

| Class | Resource | Starts at | Gains in combat | Out of combat |
| --- | --- | --- | --- | --- |
| Warrior | Rage | 0 | 10 per basic attack landed, 5 per monster hit taken | Loses 5 per second |
| Mage | Mana | 100 | 5 per second | 10 per second |
| Ranger | Focus | 100 | 5 per second, plus 5 per basic attack landed from 4 or more metres away | 10 per second |
| Monk | Spirit | 50 | 8 per basic attack landed | Returns to 50 at 5 per second |

### Effects

- Using the same effect again restarts its duration and does not stack.
- When two effects change the same thing, only the strongest applies. This follows the proposal in [issue #67](https://github.com/jonathaneeckhout/jdungeon/issues/67).
- Stunned targets cannot move, attack or use skills. Rooted targets cannot move but can still attack.
- Stuns, roots and slows last half as long on strong monsters and bosses. After a stun or root ends, any monster is immune to that effect for 10 seconds.

## Targeting

A player has one selected target, and separately one attack target, which is the monster their basic attacks hit.

- **Left-click** selects a player or monster, and leaves the attack target alone. Clicking a party panel entry selects that player.
- **Right-click on a monster** selects it and makes it the attack target.
- **Clicking empty ground with the left button** clears only the selection.
- **Esc** cancels a cast, a charge or an armed skill if there is one. Otherwise it clears the selection and stops basic attacks.

| Skill target | Who it hits | If that fails |
| --- | --- | --- |
| Enemy | The selected monster, which becomes the attack target. If no monster is selected, the current attack target. | "No target" message |
| Ally | The selected player. If no player is selected, the caster. | Never fails for lack of a target |
| Self | The caster | Always works |
| Area around the caster | Every monster within the radius | Can be used with no monster in range |
| Area around an enemy | The monster an Enemy skill would hit, and every monster within the radius | "No target" message |
| Healing area | Every player, the caster included, inside a circle placed on the ground under the pointer | Placed at the farthest reachable point towards the pointer |
| Ground point (after the MVP) | The spot under the pointer, or the farthest reachable point towards it | Never fails for lack of a target |

- **Clicking a healing area or ground skill on the hotbar** arms it, because the pointer is on the hotbar. The next left-click on the ground uses it. Esc cancels.
- **Out of range or out of sight:** the skill does nothing, says why, and spends no resource or cooldown. The character does not walk there by itself.
- **Who counts as an ally:** any player, in the party or not.
- **Area skills** never hurt players, and never hit passive monsters that nobody is fighting, except the selected one.

## Monsters and threat

### Monster stats

A normal monster has 120 health, 8 attack and 50 defense at level 1. Attack is an average, so each hit rolls between 6.4 and 9.6. Each level adds 6 health, 0.4 attack and 9 defense. Players grow at a similar rate, so an even-level fight takes about as long at level 50 as at level 1.

| Rank | Health | Attack | Meant for |
| --- | --- | --- | --- |
| Normal | × 1 | × 1 | One player |
| Strong | × 6 | × 2 | Two or three players |
| Boss | × 24 | × 2.5 | Four players |

Monsters attack every 2 seconds from 1.5 metres. Their first attack comes 1 second after they reach their first target. They wander at 2 metres per second and chase at 4, slightly slower than a player. Each monster of the MVP, with its abilities, is in [Monsters](monsters.md).

Some abilities have a **wind-up**: the monster marks the area it will hit, waits, and then hits everyone still inside. The marked area does not move, and the monster makes no basic attacks during the wind-up.

### How a fight starts

- **Passive monsters** fight back only when a player harms them.
- **Hostile monsters** also attack any player who comes within 4 metres in clear sight. That player starts with 1 threat.
- Monsters placed as a group join the fight together.

### Where monsters stand

Characters [walk through each other](controls.md#details-of-moving-and-clicking), but monsters in a fight do not stand on top of their target or of each other. The server decides where they stand.

- **Stopping:** a monster stops 1.2 metres from its target, just inside its range of 1.5. It follows again when the target is out of range.
- **Spreading out:** each monster takes the nearest free spot around its target that it can reach, at least 1 metre from other fighting monsters. It does not walk to the far side if there is room in front, so area skills can still hit a group.
- **Too many:** seven monsters fit around one player. Any more stand closer together, and none of them waits for a turn.
- **Standing on a monster:** if a player stops less than 0.6 metres from a monster that is attacking them, it steps back to 1.2 metres.
- **Attacks come first:** moving to a better spot never delays an attack. A monster does not move during a wind-up, or while stunned or rooted.
- **Holding Roots** are an exception, because they grow on the player they hold.

These distances are guesses and are the same for every monster. Large ones, such as Grudgewood, may need more space once their pictures are in the game.

**Example:** three boars chase a player from the south. The first stops 1.2 metres south of the player. The other two stop on either side of it, 1 metre away and also 1.2 metres from the player. A Flame Burst on the middle boar, with its radius of 2 metres, hits all three.

### Threat

Each monster keeps its own threat list, with one number per player.

| Action | Threat gained |
| --- | --- |
| Damage to this monster | 1 per point dealt |
| Healing a player on this monster's list | 0.5 per point of health restored |
| A shield absorbing this monster's damage | 0.5 per point absorbed, to whoever cast the shield |

Just before each attack, the monster chooses its target:

1. If a Challenge is active on it, it attacks the challenger.
2. If it has no target, or its target has left the list, it takes the player with the most threat. The nearest player wins a tie.
3. If another player has more than 1.1 times its current target's threat, it switches to the player with the most threat.
4. Otherwise it keeps its target.

A player leaves the list when defeated, disconnected, or more than 15 metres from the monster.

### Changing maps

A player cannot change maps while in combat. After arriving, they cannot be attacked for 3 seconds or until they act.

### Giving up and coming back

A monster gives up when its list is empty or it is more than 15 metres from its spawn point. It then walks back, cannot be harmed on the way, and returns to full health. After a defeat, normal monsters respawn in 30 seconds, strong ones in 2 minutes and bosses in 10 minutes. A monster does not respawn while a player is within 4 metres of its spawn point. Monsters placed as a group start these timers only when the whole group is defeated or has given up.

Who is rewarded for a defeat is described in [Multiplayer rules](multiplayer_rules.md#credit-for-a-fight).

## Starter skills

In the MVP each class has exactly four skills, and all four are always on the hotbar. There is no loadout to choose. Two skills are known at level 1, and the others unlock at levels 2 and 3. Of the 16 skills, 9 are instant, 5 are cast and 2 are charged. Defensive and movement skills are instant, so a player can always react.

"1.5 ×" means 1.5 × Power, before the target's defense. A range such as "1.0 to 2.0 ×" runs from an immediate release to a full charge.

### Warrior

| Skill | Level | Use | Target and range | Rage | Cooldown | Effect |
| --- | --- | --- | --- | --- | --- | --- |
| Heavy Strike | 1 | Charge, up to 1.5 s | Enemy, 1.5 m | 20 | 4 s | 1.0 to 2.0 × damage |
| Guard | 1 | Instant | Self | 20 | 12 s | Take 40% less damage for 4 s |
| Cleave | 2 | Instant | Around the caster, 2 m | 25 | 6 s | 0.9 × damage to each monster |
| Challenge | 3 | Instant | Enemy, 7 m | 0 | 10 s | Your threat rises to match the highest on its list. It attacks you for 4 s, bosses included. |

### Mage

| Skill | Level | Use | Target and range | Mana | Cooldown | Effect |
| --- | --- | --- | --- | --- | --- | --- |
| Firebolt | 1 | Cast, 1.5 s | Enemy, 7 m | 20 | 3 s | 2.2 × damage |
| Frost Snare | 1 | Cast, 1 s | Enemy, 7 m | 20 | 12 s | 0.5 × damage and a 3 s root |
| Arcane Ward | 2 | Instant | Ally, 7 m | 25 | 10 s | Shield that absorbs 1.5 × for 8 s |
| Flame Burst | 3 | Cast, 2 s | Around an enemy, 7 m away, 2 m radius | 30 | 8 s | 1.6 × damage to each monster |

### Ranger

| Skill | Level | Use | Target and range | Focus | Cooldown | Effect |
| --- | --- | --- | --- | --- | --- | --- |
| Aimed Shot | 1 | Charge, up to 2 s | Enemy, 7 m | 30 | 6 s | 1.0 to 2.5 × damage |
| Roll Back | 1 | Instant | Self | 20 | 12 s | Move up to 4 m away from the selected monster, stopping at obstacles. Lose 30% of your threat on every monster. |
| Crippling Shot | 2 | Instant | Enemy, 7 m | 20 | 10 s | 0.6 × damage and a 50% slow for 5 s |
| Poison Arrow | 3 | Instant | Enemy, 7 m | 25 | 10 s | 0.4 × damage every 2 s, five times. The first comes 2 s after the hit. |

### Monk

| Skill | Level | Use | Target and range | Spirit | Cooldown | Effect |
| --- | --- | --- | --- | --- | --- | --- |
| Palm Strike | 1 | Instant | Enemy, 1.5 m | 20 | 4 s | 1.4 × damage |
| Mending Touch | 1 | Cast, 1 s | Ally, 5 m | 30 | 6 s | Heal 1.5 × |
| Rushing Kick | 2 | Instant | Enemy, 6 m | 15 | 10 s | Dash to the target and deal 0.8 × damage |
| Circle of Renewal | 3 | Cast, 2 s | Healing area up to 5 m away, 3 m radius | 50 | 20 s | Heal 1.3 × for each player inside when the cast ends |

### After the MVP

These eight skills are ideas for when loadouts return. They are not part of the MVP.

| Skill | Class | Use | Target and range | Cost | Cooldown | Effect |
| --- | --- | --- | --- | --- | --- | --- |
| Stagger | Warrior | Instant | Enemy, 1.5 m | 20 Rage | 15 s | 0.5 × damage and a 2 s stun |
| Second Wind | Warrior | Instant | Self | 40 Rage | 30 s | Restore 25% of your maximum health |
| Blink | Mage | Instant | Ground point, 5 m | 20 Mana | 15 s | Move there at once, if there is a clear line to it |
| Weaken | Mage | Instant | Enemy, 7 m | 25 Mana | 15 s | Target deals 25% less damage for 6 s |
| Volley | Ranger | Cast, 1.5 s | Around an enemy, 7 m away, 2 m radius | 35 Focus | 10 s | 1.4 × damage to each monster |
| Field Dressing | Ranger | Cast, 1.5 s | Ally, 5 m | 25 Focus | 15 s | Heal 0.4 × every 2 s, five times |
| Low Sweep | Monk | Charge, up to 1 s | Around the caster, 2 m | 25 Spirit | 8 s | 0.7 to 1.2 × damage and a 30% slow for 3 s to each monster |
| Iron Breath | Monk | Instant | Ally, 5 m | 25 Spirit | 15 s | Target takes 30% less damage for 5 s |

## Worked fights

The two fights below use average rolls and no critical hits, so every step can be checked by hand. In play, each number varies. For the level 1 fight:

| Hit | Lowest | Average | Highest | Critical |
| --- | --- | --- | --- | --- |
| Warrior basic attack | 16 | 18 | 20 | 24 to 30 |
| Heavy Strike, full charge | 33 | 36 | 40 | 49 to 60 |
| Boar hit on the Warrior | 5 | 6 | 8 | Never |

For example, a weapon roll of 11 gives a Power of 21. A critical basic attack then does 1.0 × 21 × 1.5 × 0.907 = 29.

### One Warrior against a boar, level 1

The Warrior wins in 7.5 seconds and keeps 100 of 120 health. The boar is a normal, passive monster, and both start in melee range.

- **Warrior hits:** the boar's 50 defense gives 50 ÷ (50 + 400 + 85) = 9.3% reduction. A basic attack does 1.0 × 20 × 0.907 = 18. Heavy Strike does 2.0 × 20 × 0.907 = 36 at full charge, and 18 if released at once.
- **Boar hits:** the Warrior's 120 defense gives 120 ÷ (120 + 485) = 19.8% reduction. A boar hit does 8 × 0.802 = 6, or 8 × 0.802 × 0.6 = 4 during Guard.

| Time | What happens | Boar health | Warrior health | Rage |
| --- | --- | --- | --- | --- |
| 0 s | Basic attack 18 | 102 | 120 | 10 |
| 1 s | Boar hits for 6 | 102 | 114 | 15 |
| 2 s | Basic attack 18, starts charging Heavy Strike | 84 | 114 | 25 |
| 3 s | Boar hits for 6, and the charge continues | 84 | 108 | 30 |
| 3.5 s | Heavy Strike at full charge, 36 | 48 | 108 | 10 |
| 4 s | Basic attack 18, Guard | 30 | 108 | 0 |
| 5 s | Boar hits for 4 | 30 | 104 | 5 |
| 6 s | Basic attack 18 | 12 | 104 | 15 |
| 7 s | Boar hits for 4 | 12 | 100 | 20 |
| 7.5 s | Heavy Strike is ready again. Released at once, it is enough for the last 12. | 0 | 100 | 0 |

### Three players without a Warrior against a strong boar, level 3

A Mage, a Ranger and a Monk win in 15.5 seconds with nobody defeated. The boar changes target twice. The Monk heals the whole group once and the Mage once, while the boar stays the Monk's attack target.

The boar has 132 × 6 = 792 health, 8.8 × 2 = 17.6 attack and 68 defense. Its one ability is Gore: every third attack does double damage. Everyone stands within 1.5 metres, so nobody walks and the Ranger gets no distance bonus. Power is 22.

| Player | Health | Basic attack | Skill damage | Boar hit | Gore |
| --- | --- | --- | --- | --- | --- |
| Mage | 88 | 14 | Firebolt 44, Flame Burst 32 | 16 | 33 |
| Ranger | 100 | 18 | Aimed Shot 50 at full charge, Crippling Shot 12, Poison Arrow 8 each time | 16 | 31 |
| Monk | 110 | 15 | Palm Strike 28, Rushing Kick 16 | 15 | 30 |

Arcane Ward absorbs 33, Mending Touch heals 33, and Circle of Renewal heals each player for 29. Each row covers everything up to and including one boar attack. Threat is listed as it stands when the boar chooses.

| Time | Mage | Ranger | Monk | Boar health | Threat: Mage / Ranger / Monk | Boar attacks |
| --- | --- | --- | --- | --- | --- | --- |
| 0–1 s | 0: basic, starts Firebolt | 0: basic, Poison Arrow. 1: Crippling Shot | 0: basic, Palm Strike | 705 | 14 / 30 / 43 | Monk for 15, now 95 |
| 1.5–3 s | 1.5: Firebolt lands, starts Flame Burst | 2: poison, basic, starts Aimed Shot | 1.5: basic, Rushing Kick. 3: basic | 589 | 58 / 56 / 89 | Monk for 15, now 80 |
| 3.5–5 s | 3.5: Flame Burst lands, basic, Arcane Ward on the Monk. 4.5: starts Firebolt | 4: poison, Aimed Shot lands, basic | 4.5: basic | 452 | 104 / 132 / 104 | **Switches to the Ranger** with Gore for 31, now 69. 132 is above 104 × 1.1 = 114.4. The Ward runs out unused. |
| 5.5–7 s | 6: Firebolt lands, basic | 5.5: Roll Back (132 threat drops to 92.4). 6: poison, basic | 6: basic, starts Circle of Renewal | 353 | 162 / 118.4 / 119 | **Switches to the Mage** for 16, now 72 |
| 7.5–9 s | 8: basic. 9: starts Firebolt | 8: poison, basic | 8: **Circle of Renewal** heals the Mage 16 (now 88), the Ranger 29 (now 98) and the Monk 29 (now 109). The Monk gains 37 threat, then lands a basic. | 298 | 176 / 144.4 / 171 | Mage for 16, now 72 |
| 9.5–11 s | 10.5: Firebolt lands, basic | 10: poison, basic, Poison Arrow. 11: Crippling Shot | 9.5: basic. 11: basic | 172 | 234 / 182.4 / 201 | Mage with Gore for 33, now 39 |
| 11.5–13 s | 11.5: starts Flame Burst | 12: poison, basic | 12.5: basic, starts Mending Touch on the Mage | 131 | 234 / 208.4 / 216 | Mage for 16, now 23 |
| 13.5–15 s | 13.5: Flame Burst lands, basic. 14: starts Firebolt | 14: poison, basic, starts Aimed Shot | 13.5: **Mending Touch** heals the Mage 33 (now 56). 14: basic | 44 | 280 / 234.4 / 247.5 | Mage for 16, now 40 |
| 15.5 s | Firebolt lands for the last 44 | Still charging | None | 0 | Not needed | Defeated before it attacks |

The Mage ends on 40 of 88 health, the Ranger on 98 of 100 and the Monk on 109 of 110.

### What a wider simulation showed

A small script that plays these rules with simple, fixed skill choices gave these results:

- **Solo, level 1:** over 4,000 fights per class with random rolls, every class always beat a normal monster. The Monk finished in 6 to 8 seconds in 91% of fights, and the other classes in at least 96%. The rest were faster. The median health lost was 17% for the Warrior, 21% for the Monk, 28% for the Mage and 31% for the Ranger.
- **Three players without a Warrior against the strong boar, level 3:** they won all 4,000 fights, and everyone survived in more than 99% of them.
- **Boss with Gore, level 3, with an earlier value of 12 × health:** over 1,500 fights each, five of six parties of four always won. Two Mages with two Rangers won 98%. The one party of three tried won 4% to 35%, depending on how the Monk spent Spirit, and the one pair never won. Winning parties of four took about 20 to 34 seconds.
- **The boss of the MVP,** with its own abilities and 24 × health, is simulated in [Monsters](monsters.md).
- **Not covered:** movement, including casts cancelled by moving, potions, groups of monsters, Frost Snare, and the skills listed for after the MVP.

## Related rules

- Equipment stats are in [Item and gold rules](item_rules.md).
- Experience and levelling are in [Progression rules](progression_rules.md).
- Monster and boss abilities are in [Monsters](monsters.md).
