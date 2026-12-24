# Targets
This document describes the different types of targets in the game and how players can interact with them.

## Selectable targets
A selectable target is an entity a player can select. Selecting it highlights the target and may show additional information or available options.

A player can have only one selected target at a time. Selecting another target automatically unselects the previous one. A selected target remains selected until the player selects something else, clears the selection, or the target is no longer available.

Selection does not necessarily mean the player can interact with the target. For example, a distant creature might be selectable so the player can inspect it, even when it is out of reach.

## Interactable targets
An interactable target is a target the player can perform an action on. The available action depends on the target and may require the player to be within range or meet other conditions.

Examples of interactable targets include monsters, NPCs, and loot. A player
might attack a monster, speak with a quest giver, buy an item from a trader, or
collect loot.

Some interactable targets must be selected before the player can interact with them. Others can be interacted with directly. If an interaction is unavailable—for example, because the player is too far away—the game should indicate why when practical.

## Target types
Selectable and interactable describe different capabilities, so a target can be:
- Selectable and interactable: A monster the player can inspect and attack.
- Selectable but not interactable: A distant landmark the player can inspect.
- Interactable but not selectable: A door the player can open directly.
- Neither: A decorative object with no gameplay function.

A target may support multiple interactions, and the available options can depend on the player’s state, the target’s state, or the game’s rules.

## Shared encounters

Players who contribute enough to an encounter receive individual
[credit](multiplayer_rules.md#credit-for-a-fight). This prevents a shared-world
encounter from becoming unavailable merely because another player reached it
first.
