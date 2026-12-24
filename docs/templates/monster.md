---
id: monster_id
name: Monster name
status: proposed          # proposed, approved or built
level: 1
rank: normal              # normal, strong or boss
behaviour: passive        # passive or hostile
places: [place_id]
group_size: 1
experience: standard      # or a number, with the reason below
gold: 0                   # or [lowest, highest], for monsters that drop gold
drops:
  - {item: item_id, chance: 100%}
idea_from: link to the issue
---

# Monster name

**In one sentence:** what makes this fight different from the others?

## What the player sees

Looks, size in metres, sounds, and how it moves.

## What the player has to decide

The choice this monster forces, and what a good and a bad choice lead to.

## Stats

Health, attack and defense follow from level and rank in the combat rules. List
only what differs, and why.

## Abilities

| Ability | When it is used | Who it hits and range | Effect | How players answer it |
| --- | --- | --- | --- | --- |

## New rules needed

"None", or each thing the combat rules cannot do yet.

## Numbers checked

What was calculated, simulated or played, and which numbers are guesses.

## Acceptance tests

| Test | Situation and action | Expected result | Kind |
| --- | --- | --- | --- |
