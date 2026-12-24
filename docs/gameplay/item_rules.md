# Item and gold rules
This document gives the exact equipment, consumables, inventory, prices and
trader rules for the MVP. [Items](items.md) and [Currency](currency.md)
describe the intent behind them. Levels and experience are in
[Progression rules](progression_rules.md).

These choices are decided:

- There are four equipment slots for now: weapon, head, body and charm.
- Damage comes only from weapons and levels. Armour makes players tougher, so
  solo fights stay at 6 to 8 seconds.
- Some monsters drop gold.
- Equipment drops are a plain percentage chance. The loot rules will be reworked
  after the MVP.

The names, prices and other numbers are starting values, meant to be tuned by
playtesting.

## Equipment

There are four slots, and each has one job. Values are added to the class stats.

| Slot | Gives | Who can wear it |
| --- | --- | --- |
| Weapon | Damage | One class |
| Head | Maximum health | Everyone |
| Body | Defense | Everyone |
| Charm | One of three bonuses, chosen by the player | Everyone, from level 4 |

**Requirements:** the player's level must be at least the item's level. Weapons also need the right class. Nothing else is required.

### Weapons

Every class gets the same damage at the same level, so only the name and look differ.

| Level | Damage | Warrior | Mage | Ranger | Monk | Comes from | Buy | Sell |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | 8 to 12 | Worn Sword | Worn Staff | Worn Bow | Worn Wraps | Start | Not sold | 5 |
| 2 | 8.4 to 12.6 | Fernand's Old Sword | Fernand's Old Staff | Fernand's Old Bow | Fernand's Old Wraps | First quest | Not sold | 5 |
| 3 | 8.8 to 13.2 | Iron Sword | Ash Staff | Ash Bow | Leather Wraps | Trader | 60 | 15 |
| 5 | 9.6 to 14.4 | Steel Sword | Yew Staff | Yew Bow | Studded Wraps | Trader | 200 | 50 |
| 5 | 10.4 to 15.6 | Rootbound Sword | Rootbound Staff | Rootbound Bow | Rootbound Wraps | Boss | Not sold | 60 |

### Armour

| Level | Head | Health | Buy | Sell | Body | Defense | Buy | Sell |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | Cloth Cap | +8 | 15 | 3 | Padded Vest | +40 | 25 | 6 |
| 3 | Leather Cap | +12 | 30 | 7 | Leather Vest | +60 | 40 | 10 |
| 5 | Studded Cap | +16 | 100 | 25 | Studded Vest | +80 | 120 | 30 |

### Charms

Each charm is level 4, costs 80 gold and sells for 20.

| Charm | Bonus | Good for |
| --- | --- | --- |
| Charm of Vigour | +12 health | Everyone, and the Mage most |
| Charm of Stone | +40 defense | Whoever the monsters attack |
| Charm of Luck | Critical chance of 15% instead of 10% | Damage. The bag becomes 3 critical marbles in 20. |

### Rules

- **When:** equipment can be changed anywhere, but not in combat.
- **Health:** putting on a cap raises maximum health and leaves current health alone. Taking it off lowers current health only if it is above the new maximum.
- **Swapping:** the old item goes into the slot the new one came from. Taking an item off needs a free slot.
- **Fixed values:** two items with the same name are always identical. Equipment never wears out.
- **Drops:** each player rolls separately, and every win is a new roll. A strong monster has a 25% chance to give a cap or vest for its level, each equally likely. If no armour has exactly that level, it is the next lower one. The boss has a 25% chance to give the Rootbound weapon for the player's class. After four wins 68% of players have it, and after eight 90%. Normal monsters drop no equipment.

Items that change a skill wait until after the MVP.

## Consumables

There are two families: food between fights and potions during them.

| Item | Effect | Buy | Sell | Stack | Comes from |
| --- | --- | --- | --- | --- | --- |
| Bread | Food | 5 | 1 | 20 | Trader, lumberjacks, 2 at the start |
| Boar Meat, Carrot, Unripe Berries, Apple | Food | Not sold | 2 | 20 | Half of all normal monsters drop food |
| Health Potion | 25% of maximum health at once | 15 | 3 | 10 | Trader, 1 at the start |
| Mana Potion | 40 Mana at once | 12 | 3 | 10 | Trader |
| Rage Tonic | 40 Rage at once | 12 | 3 | 10 | Trader |
| Focus Potion | 40 Focus at once | 12 | 3 | 10 | Trader |
| Spirit Tonic | 40 Spirit at once | 12 | 3 | 10 | Trader |

- **Food** restores 5% of maximum health per second for 10 seconds, only out of combat. Moving is allowed. Entering combat ends it, and the food is used up. Eating again restarts the 10 seconds.
- **Potions and tonics** share one 30-second cooldown, so in a long fight the player chooses between health and resource.
- **Using one** is instant and allowed while moving, casting or charging. It does not start the 1-second wait between skills.
- **Wasted use:** the game refuses, without using the item up, if the health or resource is already full. Only the right class can drink a resource item.
- **No level requirement.** Health potions and food restore a percentage, so the same item works at every level.

## Gold and traders

A solo player earns about 600 gold on the way to level 5. Buying every weapon and piece of armour for one class, plus one charm, costs 670. Most upgrades are therefore affordable soon after they unlock, but not all at once.

| At this point | Gold in hand | What it can buy |
| --- | --- | --- |
| Reaching level 2 | 38 | Padded Vest and some bread |
| Reaching level 3 | 108 | Level 3 weapon and vest |
| Reaching level 4 | 134 | Charm, and the level 3 cap |
| Reaching level 5 | About 350 | Level 5 weapon and vest, with the cap soon after |

These are the simulated solo player's amounts, after buying the upgrades in the rows above when back in town.

### Where gold comes from

- **Loot:** every normal monster drops one item that sells for 1 + 2 × its level, such as Leather Scraps for 3 or a Mole Claw for 5. Strong monsters drop loot worth 4 times that, and bosses 10 times.
- **Quests:** 10 × the quest's level, so the boss quest gives 50. The first quest gives a weapon instead.
- Gold drops come on top of loot, and are listed below. New characters start with 0 gold.

This is all the loot that exists only to be sold. It always drops, and traders do not sell it.

| Loot | From | Sells for |
| --- | --- | --- |
| Leather Scraps | Wild boar, level 1 | 3 |
| Mole Claw | Blue mole, level 2 | 5 |
| Tangled Twigs | Bushling, level 3 | 7 |
| Amber Sap | Stumpling, level 3 | 7 |
| Broken Axe Head | Molded lumberjack, level 4 | 9 |
| Magic Mushroom | Cap hound, level 4 | 9 |
| Gorse Tusk | Old Gorse, strong, level 3 | 28 |
| Heartwood | Old Splinter, strong, level 4 | 36 |
| Grudgewood Amber | Grudgewood, boss, level 5 | 110 |

Three monsters also drop gold, because they carry the lost lumberjacks' coins. Which ones and how much is a guess.

| Monster | Chance | Gold |
| --- | --- | --- |
| Molded lumberjack | 50% | 4 to 8 |
| Old Splinter | Always | 15 to 25 |
| Grudgewood | Always | 40 to 60 |

Each whole amount is equally likely. Every player with credit rolls their own gold and collects it like other drops, but it uses no inventory slot.

### Where it goes

Equipment is the main cost, then potions and bread. There are no repair, travel or respawn costs. Once a player owns everything, gold is only useful for consumables. That is acceptable in the MVP, because without trading a rich player cannot raise prices for others.

### Traders

| Trader | Sells |
| --- | --- |
| Milk Lady in Stillroot, Oda in the Forest Camp | Bread, Health Potion and the four resource items |
| Turtur | All equipment marked with a buying price |

- **Selling:** every trader buys any item. A bought item sells for a quarter of its price, rounded down and never below 1. Equipped items and quest items cannot be sold.
- **Prices** are fixed, the same for everyone, and shown before confirming. Stock never runs out.
- **Buying** needs enough gold and room for the whole purchase, or nothing happens. Items the player cannot wear yet are shown with the reason, but cannot be bought.
- **Buying back:** the last 10 sales can be undone at the same price until the player logs out.
- **Distance:** the shop opens within 2 m and closes beyond 5 m. Any number of players can use one trader at once.
- **Server:** it checks the price, gold, space and distance for every purchase and sale.

## Inventory

The inventory has 20 slots. Equipped items and gold do not use one.

| Item | Stack limit |
| --- | --- |
| Loot for selling, and food | 20 |
| Potions and tonics | 10 |
| Equipment | 1 |

- **New items** first fill existing stacks of the same item, then the first free slot.
- **When it is full:** loot that does not fit stays where it is, buying is refused, and a quest with an item reward cannot be handed in. Each shows an "Inventory full" message. Experience is never blocked.
- **Throwing away** an item destroys it after a confirmation. It is not dropped for others.
- **Quest items** are counted in the quest log and use no slot.
- There is no bank, and slots cannot be bought in the MVP.

## How to tell it is built correctly

- [ ] A level 2 player cannot buy or wear a level 3 weapon, and a Mage cannot wear a sword.
- [ ] No equipment can be changed in combat.
- [ ] A Health Potion costs 15 gold and sells for 3, and Bread sells for 1.
- [ ] Buying without enough gold or space changes neither gold nor inventory.
- [ ] A sale can be bought back at the same price until the player logs out.
- [ ] With 20 full slots, loot that does not fit stays where it is, and the experience still arrives.
- [ ] Using a Mana Potion also starts the cooldown of the Health Potion, but not of food.
- [ ] Food cannot be eaten in combat, and stops when combat starts.
- [ ] Over 1,000 simulated boss wins, a player gets between 210 and 290 Rootbound weapons, always for their own class.
- [ ] A wild boar never drops gold. A molded lumberjack drops 4 to 8 gold about half the time, also when the inventory is full.
