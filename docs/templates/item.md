---
id: item_id
name: Item name
status: proposed          # proposed, approved or built
type: loot                # weapon, equipment, food, potion, loot or quest
level: 1
classes: all              # or a list of classes
slot: none                # weapon, head, body or charm, if it can be worn
stats: {}                 # for example {damage: 10}, the average of a weapon
stack: 20
buy: not sold             # price in gold at a trader
sell: 1
found: [monster_id, quest_id, trader_id]
idea_from: link to the issue
---

# Item name

**In one sentence:** why is a player happy to get this?

## What the player sees

Looks, and the text shown when pointing at it.

## What it does

The effect when used or worn, with cooldown and when it cannot be used.

## Compared with

The closest existing item, and when a player would pick each one.

## New rules needed

"None", or each thing the rules cannot do yet.

## Numbers checked

What was compared or calculated, and which numbers are guesses.

## Acceptance tests

| Test | Situation and action | Expected result | Kind |
| --- | --- | --- | --- |
