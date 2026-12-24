# Items
Items support character progression and exploration.

The exact items, prices and inventory rules are in
[Item and gold rules](item_rules.md).

## Inventory

Players have a finite, slot-based inventory. Items of the same type can stack,
subject to a stack limit. Equipment is stored separately from the general
inventory.

The initial design does not use weight-based carrying capacity.

## Equipment

Equipment uses four slots for now: weapon, head, body and charm. It improves
understandable character statistics. Items that support alternative skill builds
or modify an ability may be added after the MVP.

Equipment should have clear identities and a small set of predictable
statistics. Randomized affixes and complex set bonuses are not required for
the initial design.

Class restrictions should be light. Specialized equipment may require a class,
but equipment should remain understandable and useful.

## Consumables

Consumables provide short-term recovery or utility. They are purchased from
trader NPCs, found as loot, or awarded by quests.

### Food

Food replenishes health over time. Food is intended for recovery between
encounters rather than emergency use during dangerous combat.

### Health potions

Health potions restore health immediately. They are intended for emergency
recovery during combat and should have a use restriction or cooldown to prevent
unlimited healing.

### Class-resource consumables

Class-resource consumables restore or grant the resource used by a class:

- **Mana potions** restore Mana for the Mage.
- **Rage tonics** restore or grant Rage for the Warrior.
- **Focus potions** restore Focus for the Ranger.
- **Spirit tonics** restore Spirit for the Monk.

Resource consumables should not replace class mechanics. They provide recovery
options and preparation choices, while normal resource generation remains part
of each class's combat identity.

### Other utility consumables

Additional consumables, such as antidotes or temporary resistance items, may be
added when a status effect or environmental hazard gives them a clear purpose.
The initial design should avoid consumables that are mandatory for ordinary
play.

## Loot

Monsters and quests provide equipment and other rewards. Loot should not create
competition between players for basic progression. Players who meaningfully
participate in an encounter receive individual progression credit.

Loot is personal. Every player with at least 5% credit for a monster gets their
own drops, which nobody else can see or take. Each drop is a plain percentage
chance, rolled separately for each player. The loot rules will be reworked after
the MVP.

Trader NPCs provide an alternative source of equipment, consumables, and other
defined items. Players can buy these items with gold and sell unwanted loot to
traders for gold.

Trading is not part of the initial design.