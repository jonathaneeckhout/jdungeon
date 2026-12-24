---
id: quest_id
name: Quest name
status: proposed          # proposed, approved or built
level: 1
players: 1                # how many it is meant for
giver: npc_id
hand_in: npc_id
requires: []              # quests that must be finished first
repeatable: no
objectives:
  - {do: defeat, target: monster_id, count: 6}
  - {do: interact, target: object_id}
rewards:
  experience: 0
  gold: 0
  items: []
idea_from: link to the issue
---

# Quest name

**In one sentence:** what does the player do, and why do they care?

## Steps

| Order | Objective | Text in the quest log | Where |
| --- | --- | --- | --- |

## Dialogue

Offer, while active, hand-in and after. At most three sentences each.

## Sharing the world

- What happens when several players do this at once?
- What happens when a player leaves, is defeated, or abandons the quest?

## New rules or content needed

"None", or a list with links to the sheets.

## Numbers checked

Expected time, experience and gold, and which numbers are guesses.

## Acceptance tests

| Test | Situation and action | Expected result | Kind |
| --- | --- | --- | --- |
