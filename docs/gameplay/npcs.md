# NPCs
Non-player characters (NPCs) populate the shared world and provide services or
context for players.

## NPC roles

The initial design supports three NPC roles:

### Ambient NPCs

Ambient NPCs have no gameplay purpose beyond making the world feel populated.
They may have names, locations, and short dialogue, but they do not provide
quests, trade, progression, or required interactions.

Ambient NPCs should not block paths or interfere with combat. Their presence
should support the atmosphere of towns and other public spaces.

### Quest givers

Quest-giver NPCs offer, advance, and complete quests. They may be part of a
quest chain, but quest chains do not need to form one overarching main story.

Quest dialogue and objectives should clearly communicate what the player can
do. Quest choices may change the current conversation or objective, but do not
permanently alter the shared world.

### Traders

Trader NPCs sell equipment, consumables, or other defined items in exchange for
gold. Traders also allow players to sell unwanted loot for gold.

Prices should be visible before a transaction is confirmed. Buying and selling
items with a trader is an NPC interaction and does not require player-to-player
trading.

Trading with NPCs is distinct from player-to-player trading. Player-to-player
trading is not part of the initial design.

## Interaction

NPCs are selectable and interactable targets. Players use the normal interaction
control to talk to them. If an NPC is out of range, the player approaches
before the interaction is attempted.

Essential NPCs remain available to all players in the shared world. Their
availability is not consumed by another player's interaction.
