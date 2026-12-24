# Interface
This document describes what the player sees on screen and how each window behaves. Keys and mouse are in [Controls](controls.md), and the login and character screens are in [Accounts and characters](accounts_and_characters.md).

The rules are decided. The numbers are starting values, meant to be tuned by playtesting. Colours and fonts are in [Colours](../graphics/colors.md), and the drawing style is in [Visual style](../graphics/view.md).

## Game screen

Every player sees the same piece of the world, 30 metres wide and 16.9 metres high, whatever their screen. A bigger monitor makes things larger but shows no more, so it gives no advantage.

![Layout of the game screen: the panels leave the full 7 metre skill range visible](images/game_screen.svg)

The interface is designed on a canvas of 1920 × 1080 pixels, which at the current 64 pixels per metre gives this view. The canvas is scaled to the browser window, down to 1024 × 576, because a browser on a small laptop leaves only about 1366 × 650 pixels for the game. Windows with another shape get bars at the edges.

This matters for combat. Showing 1280 × 720 pixels without scaling would cover only 5.6 metres above and below the character, so a target at the full 7 metres could be off the screen.

| Part | What it shows |
| --- | --- |
| Own frame | Name, level, health and class resource with numbers, active effects. Clicking it selects yourself. |
| Party | The other party members, see [Party panel](#party-panel) |
| Selected target | Name, level, rank (normal, strong or boss), health, active effects, cast bar. NPCs show only a name and role. |
| Attack target | A smaller frame under the selected target, only when the two differ, for example when healing a friend |
| Tracked quests | Quest name and current objective with its count |
| Hotbar | Four skills on 1 to 4, four consumables on 5 to 8, and a thin experience bar underneath |
| Cast or charge bar | Only during a cast or charge. A charge bar shows the current damage multiplier. |
| Window buttons | Inventory, equipment, quests, map, friends and menu, each with its key |

### In the world

- **Selected target:** a solid ring on the ground. **Attack target:** crossed swords above its health bar. Different shapes keep them apart for colour-blind players.
- **Names and health bars:** players and NPCs always show a name. Monsters show name, level and health bar when hurt, selected or under the pointer.
- **Quest givers:** "!" for an available quest, "?" for one that can be handed in.
- **Numbers:** damage and healing float up from the target. Critical hits are larger and end in "!". Players see only numbers they caused or received.
- **Pointer:** it changes shape over a monster, an NPC, an object and loot, so the player knows what a right-click will do.
- **Messages:** a refused action shows a short reason above the hotbar for 2 seconds, such as "Out of range", "Not enough Rage" or "No target".

### Hotbar

- **Skills** have fixed places, in the order of the skill tables. A skill that is still locked shows a lock and its level.
- **Consumables** are dragged in from the inventory. A slot remembers the kind of item and shows how many are left. At zero it turns grey and stays. Potions and resource tonics share one cooldown, so it shows on all their slots together, but not on food.
- **Not usable now:** cooldowns show a dark sweep and the seconds left. A skill without enough resource is tinted and marked with a drop. One that is out of range has a red key number and a line through it.
- **Pointing at a slot** shows cost, cooldown, range and effect, with damage worked out for this character.

## Windows and panels

All windows follow the same rules:

- Opening a window never pauses the game, and the character can still be attacked.
- Its key opens and closes it, and so does the X in its corner.
- Windows can be dragged, stay inside the screen and remember their place on this computer.
- Text is at least 22 pixels high on the 1920 × 1080 canvas, which is about 13 pixels in the browser on a small laptop. The interface can be enlarged to 125% or 150%.
- Colour is never the only signal. Every colour comes with a shape, icon or word.

Item numbers, prices and party rules belong to their own design pages. This page only says how they are shown.

### Inventory

- A grid of 5 by 4 slots, 20 in total, with gold underneath.
- **Pointing** at an item shows its name, effect and selling price. For equipment it also shows the difference from what is worn, such as "+1.5 damage".
- **Right-click** uses a consumable or puts on equipment. **Dragging** moves an item, merges stacks or fills a hotbar slot. **Shift-drag** splits a stack.
- **Dragging an item out of the window** destroys it after a confirmation. It is not dropped on the ground, because that would allow trading between players.
- **When full,** picking up loot is refused with "Inventory full", and the loot stays on the ground.

### Equipment and stats

- The character stands in the middle with its four slots around it: weapon, head, body and charm. The charm slot shows a lock until level 4. Next to the character are level, experience, health, defense, power stat, weapon damage and critical chance.
- Right-clicking a worn item takes it off, if the inventory has room. Equipment cannot be changed during combat.
- Equipment that cannot be worn shows the reason in words, such as "Needs level 3".

### Quest log

- A list of quests on the left. On the right are the story, the objectives with counts, the rewards and who to return to.
- Each quest has Track and Abandon buttons. Abandon asks for confirmation and says that the counts are lost.
- A new quest is tracked by itself if fewer than 3 are tracked.

### Conversation with an NPC

- A panel shows the NPC's name, the text and buttons for the possible answers. A quest offer shows its objectives and rewards before Accept.
- It closes when the player walks more than 5 metres away or is defeated. Closing it never accepts or refuses anything.

### Map

- The map opens as a window and shows the current area with place names, the player, party members and tracked quest areas.
- Quest areas are shown as circles, not exact points. Monsters and other players are not shown, to keep exploring worthwhile.
- Clicking the map does not move the character. There is no minimap in the MVP.

### Party panel

- One row for each other member: name, class icon, level, health and resource. The leader has a crown.
- Clicking a row selects that player, so the next heal goes to them. This works even when they are off screen, and range still applies.
- A member too far away for a heal is dimmed. A disconnected member is grey, with "disconnected" and the time left of their 5 minutes.
- Left-clicking a player selects them. A small menu button on their target frame then offers Invite, Whisper, Add friend and Block. Leave party, Remove and Make leader are on the party rows.
- An invitation appears as a small panel with Accept, Decline and the seconds left. It never covers the middle of the screen.

### Chat panel

- One list shows all channels, each line starting with its channel: [Local], [Party], [From Ada] or [To Ada]. Tabs filter it to one channel.
- Enter opens the text box on the last channel used. /l, /p and /w followed by a name switch channel, and /r answers the last private message. While typing, no key triggers a skill or window.
- A message can have 200 characters, with a counter from 150. The panel keeps the last 200 lines until logout.
- Clicking a name offers Whisper, Invite, Add friend and Block. Messages show as plain text, so links are not clickable.
- After 10 quiet seconds the background fades and only the text stays. Local messages also appear above the speaker's head for 5 seconds.

### Friends

A list with online friends first, showing name, level, class and zone. Requests wait at the top with Accept and Decline. Each friend has Whisper, Invite and Remove.

### Shop

- Trader goods are on the left, and the player's inventory and gold are on the right. Every item shows its price.
- The player selects an item, picks an amount and presses **Buy for 15 gold** or **Sell for 6 gold**. The button shows the total, so there is no extra confirmation. Selling equipment does ask for one.
- Prices the player cannot afford are marked, and the button says what is missing: gold, inventory space, level or class.
- A Buy back tab lists the last 10 sales until logout. The shop closes when the player walks more than 5 metres away. Being hit does not close it.

### Defeat

The screen dims, says what defeated the player, and shows a button to return to the last safe location. The button works at once, and after 60 seconds the player returns automatically. A line reminds them that nothing is lost.

### Menu and settings

- **Menu:** Continue, Settings, Log out and, outside the browser, Quit game.
- **Settings:** volume for music and for sounds, interface size, full screen, key bindings, damage numbers on or off. They are stored on the computer, in the browser's storage or in a file, not in the account. If the browser keeps nothing, for example in a private window, the game starts with the default settings.

## How to tell it is built correctly

- [ ] At 1280 × 720 and at 3840 × 2160 the same part of the world is visible.
- [ ] A monster 7 metres away in any direction is on screen and can be clicked.
- [ ] A Monk who clicks a party row and presses 2 heals that player and keeps hitting the same monster.
- [ ] In a browser window of 1366 × 650 pixels, all text can be read and no panel covers another.

## Not covered yet

- Sound.
- Languages other than English, controllers and touch screens.
