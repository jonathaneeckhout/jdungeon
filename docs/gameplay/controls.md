# Controls
This document describes how the player controls the game using the mouse and
keyboard.

## Selecting
To select a target, move the mouse pointer over a selectable target and click the left mouse button. The target will become selected.

Clicking the left mouse button on an area without a selectable target clears the current selection.

Press the unselect key to clear the current selection and stop basic attacks. By default, this is the Esc key, see [What Esc does](#what-esc-does). If a skill is being cast, charged or aimed, the first press cancels that skill instead.

Selecting a player, in the world or in the party panel, does not stop basic attacks on a monster.

## Movement
To move, point to an area without an interactable target and click the right
mouse button. The player will move toward that location.

Movement uses click-to-move. Keyboard movement is not part of the initial
control design.

## Interacting
To interact with a target, point to an interactable target and click the right
mouse button. The player will attempt the target's available interaction, such
as talking to a quest giver, collecting loot, or attacking a monster.

If the target is out of range, the player will move toward it and interact when
close enough, if that interaction supports approach movement. If the
interaction cannot be performed, the game should indicate why when practical.

## Details of moving and clicking

- **Holding the right button** on the ground keeps the character walking towards the pointer.
- **Obstacles:** the character walks around them. If a spot cannot be reached, it goes to the nearest point that can.
- **Other characters are not obstacles:** players, monsters and NPCs walk through each other. Nobody can block a gate or a path. In a fight, monsters [spread out around their target](combat_rules.md#where-monsters-stand).
- **Attacking** a monster out of range walks the character up to it, until it is within attack range. The character then keeps following that monster until the player moves, stops or changes target. It never follows during a cast or charge.
- **Distance:** talking to NPCs and using objects work from 2 metres, and looting from 1.5 metres. The character walks there first.
- **Right-clicking an NPC, an object or loot** does not change the selected target.
- **Overlapping targets:** a left-click prefers monsters, then players, then NPCs. A right-click prefers monsters, then NPCs, then objects such as the Rootstone, then loot. Among equals, the one closest to the pointer wins.
- **Clicks on a panel or window** never reach the world behind it.

## Keys

Movement is by mouse only, so the letter keys are free for windows. All keys can be changed in the settings, and they go by position on the keyboard, so 1 to 8 also work on AZERTY.

| Key | Action |
| --- | --- |
| 1 to 4 | Skills. Hold the key for a charge skill. |
| 5 to 8 | Consumables |
| B | Inventory |
| C | Equipment and stats |
| L | Quest log |
| M | Map |
| O | Friends |
| Enter | Start typing in chat, or send |
| Esc, or the key left of 1 | See [What Esc does](#what-esc-does) |

### What Esc does

Each press does the first thing on this list that applies:

1. Leave the chat box or another text field.
2. Cancel a cast, a charge or an armed skill.
3. Clear the selection and stop basic attacks.
4. Close the window opened last.
5. Open the menu.

In a browser, Esc also leaves full screen, and the game cannot prevent that. The key left of 1 therefore does the same as Esc.

### Keys the browser keeps

- The game uses no function keys and no combinations with Ctrl, Alt or Cmd, because browsers use those themselves. Ctrl+W, for example, closes the tab.
- Right-clicking the game never opens the browser's own menu.
- Full screen starts only from a button or key press, and sound only after the first click. Browsers allow neither by itself.

## How to tell it is built correctly

- [ ] Typing "1234 bclm" in chat uses no skill and opens no window.
- [ ] A player walks straight through another player, a monster and an NPC.
