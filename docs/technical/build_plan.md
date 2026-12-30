# Build plan: network skeleton

This page describes the first part of the game to build: players who log in, see each
other walk, and change maps. There are no monsters, fights or items yet.

The rules are in the design pages. This page only says what to build in which order, and
links to them.

## How to work through it

1. Open the project in Godot, and start a new Claude Code chat in the project folder.
2. Say "do step 1", or "do step 4a" for a step with parts.
3. Go through **Check by hand** yourself.
4. Commit on a branch and open one pull request for that step or part. It includes the
   tests, and changes **Status** below to "Done".

If a step turns out differently than planned, change this page in the same pull request.
If a rule in a design page changes, change that page too.

| Step | Result | Status |
| --- | --- | --- |
| [1. Connect](#1-connect) | A client connects from the browser, and an outdated one is refused | Done |
| [2. Temporary login](#2-temporary-login) | You type a name and are in the world | Done |
| [3. Clock sync](#3-clock-sync) | The client knows the server's time and the delay | Done |
| [4a. Walk on the server](#4a-walk-on-the-server) | Two windows see each other walk | To do |
| [4b. Walk smoothly](#4b-walk-smoothly) | Your own character reacts at once, others move smoothly | To do |
| [5. Change maps](#5-change-maps) | Characters move safely between two maps | To do |
| [6. Real accounts and saving](#6-real-accounts-and-saving) | Passwords, characters and saved positions, in five parts | To do |

**Check by hand** means in the browser, unless the step says otherwise, because the game
must [work there first](server_and_network.md#technology). Use Chrome, and repeat it in
Firefox before a step is done. Place two browser windows side by side: a hidden tab is
paused. While building, desktop windows are quicker.

Commands are in [Project setup](project_setup.md). Options marked **new** do not exist
until the step that adds them.

## 1. Connect

**Already there:** the server listens, the client connects and says hello, the server
answers, and the client shows "Connected". Tests cover this.

**Build**

- The [browser build](#the-browser-build), and how to make and open it in
  [Project setup](project_setup.md).
- A network version: one number in `shared/network`, raised in every pull request that
  adds, removes or changes a message.
- A check of that number before any message is sent. Use the authentication phase of
  Godot's `SceneMultiplayer` (`auth_callback`, `send_auth` and `complete_auth`).
- A client with another version sees that an update is needed, and is disconnected.
- A "Try again" button when the server does not answer or the connection is lost.
- A line about this check in [Server and network](server_and_network.md#messages).

**Why not simply put the version in the hello message?** Godot numbers the messages. If a
newer server has more of them, an old client's message can arrive as a different one.
This was tried in Godot 4.8: a hello from an old client ran another function on the
server.

**Leave out:** the link to the update, the message that the server is full, encryption.

**Check by hand**

- [ ] Start the server and open the game in Chrome, in Firefox and as a desktop window.
      All three show "Connected".
- [ ] Stop the server. The client says that the connection is lost. Start the server
      again and press "Try again". The client connects.
- [ ] Change the network version, start only the server, and change it back. Then start
      a client. It says that an update is needed, and the server never reports a hello
      from it.

## 2. Temporary login

> **For development only.** Anyone can enter with any name, without a password. It must
> never be open to real players. Step 6b removes it.

**Build**

- A screen with one name field and an Enter button.
- The server checks the name with the
  [rules for character names](../gameplay/accounts_and_characters.md#creating-a-character),
  as far as length, letters and capitals go. It refuses a name that is already in the
  world, and says why.
- The server gives the character an [id of its own](server_and_network.md#messages) and
  keeps a list of who is in the world. The client shows that list as text for now.
- **New** server option `--dev-login`. Without it the server refuses every login. With it
  the server only accepts connections from the same computer, by listening on
  `127.0.0.1`, and prints a warning.
- The new option in the commands and the editor setup of [Project setup](project_setup.md).

**Differs from the real design:** no account, password, character list or class. A second
login with the same name is refused, while a real account
[takes over](../gameplay/accounts_and_characters.md#logging-in). Nothing is saved.

**Leave out:** lists of offensive and reserved names, and the real login screen.

**Check by hand**

- [ ] Two clients enter as "Anna" and "Bert". Both see both names.
- [ ] A third client is refused as "anna", "Al" and "Bert2", each time with the reason.
- [ ] Close Bert's window. The name disappears for Anna, and can be used again.
- [ ] Start the server without `--dev-login`. Nobody can enter.

## 3. Clock sync

**Build**

- The client regularly asks the server for its time, and estimates the delay and the
  current server step. One slow answer must not make the estimate jump.
- The estimate recovers after the game was paused, as happens in a
  [hidden browser tab](../gameplay/accounts_and_characters.md#switching-to-another-browser-tab).
- **New** option `--delay=150` for the [slow connection test](server_and_network.md#testing-with-several-players).
  It adds that many milliseconds to the round trip, half in each direction, and keeps
  messages in order. It works in debug builds only.
- Options in the address of the page, such as `?delay=150`, because a browser has no
  command line. This works in debug builds only, so that nobody can send a player a link
  that connects the real game to another server.
- A small text in the corner with the delay and the estimated server step.

The client uses this clock only to show things. The server
[never uses a time from the client](server_and_network.md#walking) to move a character.

**Leave out:** anything that moves.

**Check by hand**

- [ ] Without the option, the delay is close to 0 and the step rises by 20 each second.
- [ ] One client with `--delay=150` and one without show almost the same step. The first
      shows a delay of about 150 milliseconds.

An automatic test checks the recovery: after a gap of 10 seconds, the estimate is right
again within 2 seconds.

## 4a. Walk on the server

**Build**

- One plain test map in `shared/maps`, larger than the distance at which characters
  disappear, with a few walls and a walkable area. Simple shapes are enough.
- The map runs on the server in its
  [own Godot world](server_and_network.md#maps-on-the-server) from the start. Step 5 then
  adds a second one instead of rebuilding this one.
- `PIXELS_PER_METRE` in `shared`. All other code and data uses
  [metres](../gameplay/combat_rules.md).
- Right-click to walk, and hold the button to keep walking, as in
  [Controls](../gameplay/controls.md#details-of-moving-and-clicking) and
  [Walking](server_and_network.md#walking). The server finds the path and moves the
  character.
- [Positions](server_and_network.md#messages) in one compact message per player, plus
  separate messages when a character appears or disappears, at the
  [distances and rates](server_and_network.md#timing) of the design.
- The [limit on requests](server_and_network.md#limits-against-abuse).
- A camera on your own character with the
  [view of the design](../gameplay/interface.md#game-screen). `project.godot` now
  has the stretch aspect `expand`, which shows more of the world on a wide screen. The
  design wants bars at the edges, so it becomes `keep` on a 1920 × 1080 canvas.

At the end of this part, characters move in small jumps and react late. That is expected.

**Leave out:** smooth movement, the real maps, art, monsters, selecting targets.

**Check by hand**

- [ ] Two windows see each other walk to where was clicked, around the walls.
- [ ] A click inside a wall walks to the nearest spot that can be reached.
- [ ] Two characters walk straight through each other.
- [ ] Walk far away from the other player. They disappear, and come back when you return.
- [ ] A wide and a square window show the same piece of the world, with bars.

## 4b. Walk smoothly

**Build**

- Your own character starts walking at once on the client, which finds its own path.
- [Corrections](server_and_network.md#hiding-the-delay) when client and server disagree.
- Other characters are shown [slightly in the past](server_and_network.md#timing) with
  the clock of step 3, between two known positions.

**Leave out:** prediction of anything except your own walking, and the test with 100
clients.

**Check by hand**, with `--delay=150` on one client

- [ ] Your own character reacts at once to a click, and does not jerk back.
- [ ] The other character moves smoothly in both windows, also around corners.
- [ ] Both windows agree on where a character stopped.
- [ ] It is still playable with `--delay=300`.

An automatic test also checks that a client which sends false positions or far too many
requests does not walk faster.

## 5. Change maps

**Build**

- A second test map, clearly different, and an exit on each map.
- The [handover](server_and_network.md#maps-on-the-server) as the only way to change
  maps. The package holds what a character has now: id, name and connection. Later
  features add their own data to it.
- The [2 seconds in the exit](../gameplay/world.md#travel), and arrival at a fixed spot.
- What happens when the new map refuses the character. An automatic test makes it refuse.
- The client loads the new map and forgets every character of the old one.

**Leave out:** the real maps, Rootstones, the rules about combat and about protection on
arrival, and showing party members on another map.

**Check by hand**

- [ ] Walk into the exit and out again within 2 seconds. Nothing happens.
- [ ] Stand in it for 2 seconds. You are on the other map, and gone from the first window.
- [ ] With one player on each map, neither sees the other or is stopped by the other
      map's walls.
- [ ] Both change maps at the same moment, and back. Nobody is lost or seen twice.
- [ ] Close a window in the middle of a change. The name can be used again.

## 6. Real accounts and saving

This is the largest step, so it has five parts, each with its own chat and pull request.
The rules for all of them are in
[Accounts and characters](../gameplay/accounts_and_characters.md).

| Part | Build | Check by hand |
| --- | --- | --- |
| **6a. Add-ons and database** | Choose and add SQLite and Argon2id for the [server only](server_and_network.md#technology). All database code goes in `server/database`. | Both add-ons work on every system you develop on. The client starts without them. |
| **6b. Accounts** | Create an account, recovery code, log in, waiting after wrong tries, taking over a session. Remove the temporary login and `--dev-login`. | Log in again after a server restart. A second login closes the first game. The database file holds no readable password or recovery code. |
| **6c. Characters** | Character list, create with class and name, delete. A class is only stored, it does nothing yet. | Two accounts cannot use the same character name. A deleted name stays reserved. |
| **6d. Saving and logging out** | Save the position, and log out with the countdown outside a safe area. One test map gets a safe area. | Stop the server by force. At most 30 seconds of walking are lost. |
| **6e. Reconnecting** | Reconnect without a password, and come back in the [right place](../gameplay/accounts_and_characters.md#where-and-how-the-player-comes-back). | Restart the server while a client is in the wild. The player is back on the same spot. |

**For 6e, leaving the page:** when a player opens another page in the same tab, Chromium
keeps the game paused in memory with its connection open. The character then stays in the
world and its name stays taken. The browser build must close the connection when the player
leaves the page, so that it counts as losing the connection. Check by hand: open another
address in the tab of one player, and the other player sees the character disappear.

**To decide before 6a:** which Argon2id add-on to use. None has been chosen, and the two
found so far are little used or not stable. This is about passwords, so Jonathan decides.

**Leave out:** health, items, gold and quests, because they do not exist yet.

**Not ready for real players after this step.** That also needs an encrypted connection,
hosting, and the open points at the end of
[Accounts and characters](../gameplay/accounts_and_characters.md#not-covered-yet).

## The browser build

Part of step 1. [Project setup](project_setup.md#run-it-in-the-browser) says how to make
and open it. It was tried with Godot 4.8 in Chrome and Firefox, and the build is 32 MB, or
10 MB if the web host compresses it.

- **Export templates:** each developer installs them once, in the editor under
  **Editor → Manage Export Templates**.
- **Preset:** `export_presets.cfg` with one preset called "Web", marked as runnable, that
  exports to `build/web/index.html`. Git already ignores `build`. The file is committed,
  so it must never hold a password or key.
- **Threads and extensions off:** `variant/thread_support` and
  `variant/extensions_support` are both `false`, as the
  [design asks](server_and_network.md#technology).
- **Left out of the build:** `exclude_filter="addons/*, server/*, tests/*, build/*"`.
  Players do not need these, and the last one keeps an older build out of the new one.
- **Command:** the folder `build/web` must exist first.

  ```bash
  godot --headless --export-debug Web
  ```

- **Opening it:** the page must come from a web server, not from a file. The editor has
  **Run in Browser** under **Remote Deploy**, which was not tried. Without the editor,
  `python3 -m http.server 8000 --bind 127.0.0.1` in `build/web` works, at
  `http://localhost:8000`.
