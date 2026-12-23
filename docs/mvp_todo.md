# MVP To-Do
This document tracks the design decisions still needed before the MVP can be
considered fully defined. Check items off as they are resolved and documented.

## Recommended next step

Define one complete player journey and use it as the backbone of the MVP:

> Create character → enter town → accept quest → travel to zone → fight
> enemies → collect loot → sell loot → buy consumables → complete quest →
> level up → return safely.

## MVP success criteria

- [ ] Define what a player must be able to do from login to logout.
- [ ] Define what proves the MVP is playable and fun.

## World structure

- [ ] Starting town.
- [ ] Starting zones.
- [ ] Travel rules between areas.
- [ ] Safe areas.
- [ ] Enemy zones.
- [ ] Respawn locations.

## Content scope

- [x] Number of classes and skills per class.
- [ ] Number of enemies and bosses.
- [ ] Number of NPCs (ambient, quest givers, traders).
- [ ] Number of quests and quest chains.
- [ ] Equipment and consumables list.
- [ ] Required maps or zones.

## Combat rules

Documented in [Combat rules and starter skills](gameplay/combat_rules.md).

- [x] Attack speed and range.
- [x] Skill cooldowns.
- [x] Resource generation and costs (Mana, Rage, Focus, Spirit).
- [x] Damage formulas.
- [x] Healing rules.
- [x] Aggro and threat behavior.
- [x] Enemy respawn rules.

## Character lifecycle

- [ ] Account creation and login.
- [ ] Character creation.
- [ ] Class selection.
- [ ] Level limit.
- [ ] Save and load behavior.
- [ ] Logout and disconnect handling.

## Progression details

- [ ] Experience curve.
- [ ] Level-up rewards.
- [x] Skill unlock rules.
- [ ] Equipment requirements.
- [ ] Death and respawn implementation.

## Economy

- [ ] Gold sources and sinks.
- [ ] Item buy and sell prices.
- [ ] Consumable availability.
- [ ] Inventory size and stack limits.
- [ ] Trader behavior.

## Multiplayer rules

- [ ] Party creation and invitations.
- [ ] Party range.
- [ ] Shared quest progress.
- [ ] Experience eligibility.
- [ ] Encounter contribution rules.
- [ ] Chat behavior (local, party, private).
- [ ] Friends list behavior.

## Player interfaces

- [ ] Login and character screens.
- [ ] HUD.
- [ ] Hotbar.
- [ ] Inventory.
- [ ] Equipment screen.
- [ ] Quest log.
- [ ] Map.
- [ ] Party panel.
- [ ] Chat panel.
- [ ] NPC shop interface.

## Community and project rules

- [ ] How contributors propose features.
- [ ] Who approves design changes.
- [ ] Coding and documentation standards.
- [ ] How gameplay changes are tested.
- [ ] How design documents stay synchronized with implementation.

## Documentation gaps

The current gameplay documents establish direction but intentionally do not
define:

- [ ] Exact numbers.
- [ ] MVP content.
- [ ] Map and zone boundaries.
- [ ] Detailed UI behavior.
- [ ] Technical multiplayer behavior.
- [ ] Acceptance tests.
