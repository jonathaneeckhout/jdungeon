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

## MVP characters

Positions are explained in [World](world.md).

| Name | Place | Role | Who they are |
| --- | --- | --- | --- |
| Fernand | Stillroot (6, 14) | Quest giver | Grumpy old farmer, once a fighter |
| Milk Lady | Stillroot (-10, 6) | Trader, quest giver | Sells food and potions, and buys any loot |
| Turtur | Stillroot (12, -4) | Trader, quest giver | Turtle blacksmith who sells equipment |
| Gate guard | Stillroot (2, 19) | Ambient | Warns that the forest is not like the meadow |
| Bram | Stillroot (-6, -10) | Ambient | Former lumberjack who will not go back |
| Warden Hale | Forest Camp (4, 24) | Quest giver | Leads the search for the missing lumberjacks |
| Oda | Forest Camp (-5, 18) | Trader | Camp cook with food and potions, who buys any loot |
| Camp scout | Forest Camp (0, 29) | Ambient | Watches the track |

One character may have two roles. The trader and quest options then appear in the same conversation.
