# Accounts and characters
This document describes how a player gets into the game, creates a character, and leaves and comes back without losing anything.

The rules are decided. The numbers are starting values, meant to be tuned by playtesting.

## Account and login

A player needs an account name and a password, nothing else. The MVP asks for no email address, so it stores no contact details.

### Creating an account

1. The player enters an account name, a password and the password again.
2. The game creates the account and shows a **recovery code** once, with a Copy button. The player ticks "I saved this code" to continue.
3. The player goes straight to character creation.

| Field | Rule |
| --- | --- |
| Account name | 3 to 20 letters or digits, unique, capitals ignored. Other players never see it. |
| Password | 10 to 128 characters, any characters allowed. Common passwords are refused, and the message says why. |
| Recovery code | 20 random letters and digits. Entering it with the account name sets a new password and gives a new code. |

The 10-character minimum is a guess at what players accept. The [NIST guideline](https://pages.nist.gov/800-63-4/sp800-63b/authenticators) asks for 15 when a password is the only protection, and rejects rules such as "one digit and one symbol".

### Logging in

- **Screen:** account name, password, a Log in button, and links to Create account and Forgot password. Enter logs in. The account name can be remembered on the computer, the password never.
- **Wrong details:** the message is always "Account name or password is wrong", so nobody can test which names exist this way.
- **Too many tries:** after 5 wrong tries for one account from the same internet address, the next try has to wait 30 seconds. The real owner, on another address, is not locked out. The wait doubles each time, up to 15 minutes.
- **One session per account:** logging in somewhere else takes over. The first game closes with "Your account logged in somewhere else".
- **Old version:** the game says that an update is needed and links to it.
- **Server unreachable or full:** the screen says which of the two it is and offers Try again.

Passwords and recovery codes are never stored as text, only as Argon2id hashes with at least the [OWASP minimum settings](https://cheatsheetseries.owasp.org/cheatsheets/Password_Storage_Cheat_Sheet.html). The connection is always encrypted, except on a developer's own computer.

In the browser, the login and account forms are ordinary web page fields shown over the game. Password managers and pasting do not work reliably in fields that the game draws itself.

### Adding email later

Email will be needed after the MVP, for example to recover an account. Existing accounts must be able to add an address without being made again:

- Every account has its own internal number, and characters belong to that number, not to the account name.
- An email address is an extra, optional field. An account without one keeps working.
- Account names contain only letters and digits, so they can never be confused with an email address.

## Characters

An account holds up to 4 characters, enough to try every class. Characters share nothing: each has its own level, items, gold, quests and friends.

### Character list

The list shows each character's name, class, level and place, with the last played one selected. Its buttons are Play, Create, Delete and Log out. A new account skips the list and opens character creation.

### Creating a character

Everything happens on one screen:

1. **Choose a class.** Four cards show the class name, its look, one sentence and its two starting skills. No class is selected at first, so nobody picks the Warrior by accident.
2. **Enter a name.** The game checks it when the player stops typing and says at once if it is taken.
3. **Press Create.** The button stays disabled until both are filled in. The character then enters the world.

| Class | Sentence on the card | Starting skills |
| --- | --- | --- |
| Warrior | Tough fighter who stands close and takes the hits. | Heavy Strike, Guard |
| Mage | Fragile caster who strikes from afar and holds enemies in place. | Firebolt, Frost Snare |
| Ranger | Archer who keeps their distance and picks their shots. | Aimed Shot, Roll Back |
| Monk | Quick fighter who strikes up close and heals others. | Palm Strike, Mending Touch |

- **Class is permanent.** The screen says so. Trying another class means making another character.
- **Look:** each class has one fixed look in the MVP.
- **Name:** 3 to 16 letters from A to Z, stored with one capital at the start. It is unique in the whole game, because private messages and friends use it. Offensive names and names of characters in the game are refused. Names cannot be changed in the MVP.

### Deleting a character

The player types the character's name to confirm. The character disappears from the list, and its name stays reserved for 30 days. During that time whoever runs the server can restore it.

## Saving, logging out and losing the connection

The game saves by itself, and players never see a Save button. A server crash costs at most 30 seconds of walking, never items, gold, experience or quest progress.

### What is saved, and when

| Data | Saved |
| --- | --- |
| Level, experience, gold, inventory, equipment, quest progress, friends, blocked players, mutes, items on the hotbar | At once, on every change |
| Position, health, resource, remaining cooldowns, last safe location | Every 30 seconds, and when the player leaves |
| Monsters, loot on the ground, running fights, chat | Never |

The marble bag for critical hits is not saved, because the combat rules fill it again after each login. Changes that belong together are saved together or not at all. Selling an item, for example, removes the item and adds the gold in one step.

### Logging out

- **In a safe area,** logging out is immediate.
- **Elsewhere,** a 10-second countdown runs. Moving, using a skill or getting into combat cancels it. It cannot start during combat.
- **Log out** returns to the character list. **Quit game** does the same and then closes the game. The browser version does not have it, because players close the tab instead.

### Losing the connection

Closing the tab or window, reloading the page, a crash and a network failure all count as losing the connection.

1. The server notices at once if the connection closes, and otherwise within 10 seconds, because its regular WebSocket pings get no answer. Until then the character stays in the world and can be hit.
2. The character then disappears, and monsters forget it, as the [combat rules](combat_rules.md) say for disconnected players.
3. The game shows "Connection lost, reconnecting" and retries for 60 seconds without asking for the password. After that it returns to the login screen. Reloading the page in the same tab also reconnects without a password, for up to 5 minutes.
4. The player's place in the party is kept for 5 minutes, and so is anything they earned from a monster that was defeated meanwhile.

### Switching to another browser tab

Browsers [pause a Godot game](https://github.com/godotengine/godot-docs/blob/4.8/tutorials/export/exporting_for_web.rst) while its tab is hidden. This is common and must not count as a lost connection.

- The browser itself still answers the server's pings, so the player stays logged in.
- The character stays in the world, keeps making basic attacks and can be hit. Holding the mouse button to walk ends.
- The game tells the server when its tab is hidden, and the server stops sending world updates. When the tab is shown again, the game asks for the complete current state instead of replaying what it missed.
- If the browser puts the tab to sleep completely, the normal rules for a lost connection apply.

### Where and how the player comes back

| Situation | Place | Health, resource and cooldowns |
| --- | --- | --- |
| Connection lost, back within 5 minutes | Exactly where they were | As they were |
| Logged out, back within 5 minutes | Same spot in a safe area, otherwise the last safe location | As they were |
| Away longer than 5 minutes | Same spot in a safe area, otherwise the last safe location | Full health, starting resource, no cooldowns |
| Defeated before leaving | Last safe location | As after any defeat |

- **Coming back in the wild:** hostile monsters ignore the player for 5 seconds, or until the player acts.
- **Server restarts:** players get warnings 5 minutes and 1 minute ahead. Everyone then returns to the same spot as after a lost connection, and time while the server is down does not count. Parties and loot on the ground do not survive a restart.
- **Logging out in the wild leads to town** so that nobody wakes up in danger. It also frees a character that is stuck.

## How to tell it is built correctly

- [ ] A new player gets from the login screen into the world with an account, a class and a name, and nothing else.
- [ ] A wrong account name and a wrong password give the same message.
- [ ] The recovery code sets a new password, and the same code then no longer works.
- [ ] Logging in on a second computer closes the first game, and the character is never in the world twice.
- [ ] Two players who create the same name at the same moment do not both get it.
- [ ] Stopping the server by force right after a sale leaves either the item or the gold, never both or neither.
- [ ] Pulling the network cable for 30 seconds in the meadow brings the player back to the same spot, with the same health and party.
- [ ] Logging out in the meadow takes 10 seconds, is cancelled by being hit, and leads back to town.
- [ ] A player who switches to another tab for 2 minutes and returns is still logged in and sees the current state within 2 seconds.
- [ ] Reloading the page puts the character back on the same spot without asking for the password.
- [ ] A password manager can fill in the login form in the browser.
- [ ] An email address can be added to a test account without changing its name, password or characters.

## Not covered yet

- What the game must do to keep the promises in the [privacy notice](../../PRIVACY.md) and the [code of conduct](../../CODE_OF_CONDUCT.md):
  - Show both when an account is created, and ask the player to confirm the minimum age.
  - Let a player delete the whole account, not only a character.
  - Erase old logs, deleted characters and unused accounts after the times in the privacy notice.
  - Export everything stored about one account.
  - Let an administrator change an offensive character name.
- Tools for moderators. An administrator can mute a character for a set time, but how they do that is not designed. Banning has no rule yet.
