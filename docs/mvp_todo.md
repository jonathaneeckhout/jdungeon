# MVP To-Do
This document tracks the design decisions needed before the MVP can be
considered fully defined. Every item on the original list is now decided and
documented. The numbers are starting values that still need playtesting.

## Player journey

The backbone of the MVP is one complete player journey, documented in
[First player journey](gameplay/first_player_journey.md):

> Create character → enter town → accept quest → travel to zone → fight
> enemies → collect loot → sell loot → buy consumables → complete quest →
> level up → return safely.

## MVP success criteria

Documented in [MVP success criteria](mvp_success.md).

- [x] Define what a player must be able to do from login to logout.
- [x] Define what proves the MVP is playable and fun.

## World structure

Documented in [World](gameplay/world.md).

- [x] Starting town.
- [x] Starting zones.
- [x] Travel rules between areas.
- [x] Safe areas.
- [x] Enemy zones.
- [x] Respawn locations.

## Content scope

- [x] Number of classes and skills per class:
  [Combat rules and starter skills](gameplay/combat_rules.md).
- [x] Number of enemies and bosses: [Monsters](gameplay/monsters.md).
- [x] Number of NPCs (ambient, quest givers, traders):
  [NPCs](gameplay/npcs.md).
- [x] Number of quests and quest chains: [Quests](gameplay/quests.md).
- [x] Equipment and consumables list:
  [Item and gold rules](gameplay/item_rules.md).
- [x] Required maps or zones: [World](gameplay/world.md).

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

Documented in
[Accounts and characters](gameplay/accounts_and_characters.md), and the level
limit in [Progression rules](gameplay/progression_rules.md).

- [x] Account creation and login.
- [x] Character creation.
- [x] Class selection.
- [x] Level limit.
- [x] Save and load behavior.
- [x] Logout and disconnect handling.

## Progression details

Documented in [Progression rules](gameplay/progression_rules.md), and equipment
in [Item and gold rules](gameplay/item_rules.md).

- [x] Experience curve.
- [x] Level-up rewards.
- [x] Skill unlock rules.
- [x] Equipment requirements.
- [x] Death and respawn implementation.

## Economy

Documented in [Item and gold rules](gameplay/item_rules.md).

- [x] Gold sources and sinks.
- [x] Item buy and sell prices.
- [x] Consumable availability.
- [x] Inventory size and stack limits.
- [x] Trader behavior.

## Multiplayer rules

Documented in [Multiplayer rules](gameplay/multiplayer_rules.md).

- [x] Party creation and invitations.
- [x] Party range.
- [x] Shared quest progress.
- [x] Experience eligibility.
- [x] Encounter contribution rules.
- [x] Chat behavior (local, party, private).
- [x] Friends list behavior.

## Player interfaces

Documented in [Interface](gameplay/interface.md), and the login and character
screens in [Accounts and characters](gameplay/accounts_and_characters.md).

- [x] Login and character screens.
- [x] HUD.
- [x] Hotbar.
- [x] Inventory.
- [x] Equipment screen.
- [x] Quest log.
- [x] Map.
- [x] Party panel.
- [x] Chat panel.
- [x] NPC shop interface.

## Community and project rules

Documented in [Contributing](../CONTRIBUTING.md) and
[Acceptance tests](acceptance_tests.md).

- [x] How contributors propose features.
- [x] Who approves design changes.
- [x] Coding and documentation standards.
- [x] How gameplay changes are tested.
- [x] How design documents stay synchronized with implementation.

## Documentation gaps

These were missing from the first version of the gameplay documents.

- [x] Exact numbers, as starting values, in the rules pages linked above.
- [x] MVP content: [Monsters](gameplay/monsters.md),
  [Quests](gameplay/quests.md) and [Item and gold rules](gameplay/item_rules.md).
- [x] Map and zone boundaries: [World](gameplay/world.md).
- [x] Detailed UI behavior: [Interface](gameplay/interface.md) and
  [Controls](gameplay/controls.md).
- [x] Technical multiplayer behavior:
  [Server and network](technical/server_and_network.md).
- [x] Acceptance tests: [Acceptance tests](acceptance_tests.md), and the
  checks at the end of the rules pages.

## Still to define

These topics were not on the original list. The ones without a tick have no
document yet.

- [x] Visual style: colour scheme, dimensions and style, so that people can
  contribute and generate images that fit together. Documented in
  [Visual style](graphics/view.md).
- [ ] Sound.
- [ ] Hosting, backups and running costs of the server.
- [ ] Tools for moderators, such as muting and banning.
- [x] Code of conduct: [Code of conduct](../CODE_OF_CONDUCT.md).
- [ ] A public contact address for reports and data requests, to fill in in the
  code of conduct and the privacy notice.
- [ ] Privacy notice and minimum age: drafted in [Privacy notice](../PRIVACY.md).
  The hosting and email companies still have to be filled in.
- [ ] What the game must do to keep those promises, listed at the end of
  [Accounts and characters](gameplay/accounts_and_characters.md).
