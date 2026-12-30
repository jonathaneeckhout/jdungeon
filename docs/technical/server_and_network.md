# Server and network
This document describes how the server keeps all players in step, and which technology the MVP uses.

The rules are decided. The numbers are starting values, meant to be tuned by playtesting.

The server decides everything that matters, and the player's game only asks. A changed game client can therefore not give itself gold, damage or speed.

| The player's game | The server |
| --- | --- |
| Sends requests: walk there, attack this, use skill 2, buy 3 bread | Checks each request and carries it out or refuses with a reason |
| Shows the world as the server last described it | Keeps positions, health, cooldowns, loot, quests, gold and chat |
| Starts walking at once, without waiting for the answer | Has the final word on every position |
| Never knows the marble bag or a monster's next choice | Rolls all chances |

## Timing

These are starting values, not yet tested.

| Rule | Value |
| --- | --- |
| Server steps | 20 per second. "At the same moment" in the combat rules means in the same step. |
| Position updates to players | 10 per second |
| Health, effects, skills and loot | Sent in the step where they change |
| Other players and monsters | Shown about 0.2 seconds in the past, so they move smoothly. [A bit more](#hiding-the-delay) on a slow connection. |
| What a player is told about | Everything within 25 metres, dropped again beyond 30. The corner of the screen is 17.2 metres away. |
| Party members farther away | Position, health and resource once per second |
| Target size | 100 players online, 40 of them in view of each other |

## Hiding the delay

The game should feel right with a delay of up to 150 milliseconds and stay playable up to 300. The rules for range, pressing early and charge skills add small margins to the combat rules.

- **Walking:** if the player's game and the server disagree by less than 0.5 metres, the character slides to the right place. Beyond 2 metres it jumps. In between, it slides faster. The slow slide is 1 metre per second and the fast one 4. Being up to 0.1 seconds earlier or later at the same place does not count as a disagreement. These three numbers are guesses.
- **Other characters:** they are shown 0.2 seconds in the past. If the delay is above 100 milliseconds, this becomes half the delay plus 0.15 seconds, because the next position would otherwise often arrive too late. With 300 milliseconds of delay that is 0.3 seconds. The 0.15 is a guess.
- **Skills:** the button reacts at once, but damage, cost and cooldown appear when the server confirms. A refused skill costs nothing.
- **Range:** the server accepts a skill or attack up to 0.5 metres beyond its range, because the player sees monsters slightly late.
- **Pressing early:** a skill pressed in the last 0.3 seconds of the 1-second wait, or of its own cooldown, is used as soon as it can be.
- **Charge skills:** the player's game reports how long the key was held. The server accepts this if it is within 0.2 seconds of its own measurement, and otherwise uses its own.
- **Two requests at once:** the server handles requests in the order they arrive. If two players accept the last place in a party, the second is told that the party is full.

## How the code is organised

Client and server are one Godot project, so both always use the same messages and the same maps.

| Folder | Holds |
| --- | --- |
| `client` | Graphics, sound, screens, input, and smoothing of movement |
| `server` | Fights, monsters, loot, quests, saving, and the checks on every request |
| `shared` | The messages, maps, path finding, and data such as items and skills |

- `client` and `server` never use each other's files. Both may use `shared`, and `shared` uses neither.
- Each kind of character has two scenes: a small one for the server, and one with graphics for the client. No scene or script serves both by asking "am I the server?".
- Client and server each have their own start scene: `client/main.tscn` and `server/main.tscn`.
- A map is one scene in `shared/maps`, with its walls, paths and graphics together. Map graphics are the only art in `shared`.
- An automatic test, `tests/test_boundaries.gd`, checks which folders use each other.

## Messages

The game uses Godot's remote procedure calls (RPCs). They are all declared in `shared`, in one place, and pass each message on to the client or server code.

That place is the scene `shared/network/network.tscn`. Both start scenes include it as `Main/Network`, because Godot delivers a message to the node with the same path on the other side. It passes messages on as signals, so it does not need to know the client or the server.

**Network version:** before any message, both sides compare one number, `Network.VERSION`. If it differs, the server does not let the client in, and the client says that an update is needed. Every pull request that adds, removes or changes a message raises this number. Godot numbers the messages, so without this check a message from an old client can arrive as a different one.

**Positions** go out as one compact message per player, 10 times per second. It holds the number of the server step and the position of every character that player is told about. All positions in it are from the same moment. If a player's connection falls behind, the server skips position messages for that player and later sends the newest one. It has fallen behind when more than 4 KB still waits to be sent, which is a guess.

**Everything else** has its own message and is never skipped: a character appearing or disappearing, health, effects, skills, loot, chat, and all requests from the player.

MultiplayerSynchronizer and MultiplayerSpawner are not used for characters. In a test of the network load alone, with 100 clients on one computer that each saw 40 to 60 characters, all moving, they were fast enough, but they give less control over what is sent when:

| Method | Server load, one processor core | Data per player |
| --- | --- | --- |
| One RPC per character | 31% | 60 KB per second |
| MultiplayerSynchronizer | 7% | 10 KB per second |
| One compact message | 5% | 5 KB per second |

**Ids:** the server gives every character in the world its own number, and messages use that number. A player's character is never identified by its connection or by a node name, so it stays the same character after reconnecting.

## Walking

1. The client sends the destination, finds a path and starts walking at once. While the mouse button is held, it sends a new destination at most 5 times per second. That number is a guess.
2. The server finds its own path on the same map and moves the character by its own clock. It never uses a position, speed or time measured by the client to move a character.
3. Differences are corrected as described in [Hiding the delay](#hiding-the-delay).

The client predicts only its own character's walking. It shows everything else as the server reports it. Characters [walk through each other](../gameplay/controls.md#details-of-moving-and-clicking), so both paths depend only on the map and rarely differ.

## Clock

The client asks the server for its time 4 times per second and estimates from the last 5 answers how long messages take and which step the server is at. It takes the step from the fastest answer, so one slow answer does not make the estimate jump. After a pause, such as a hidden browser tab, the estimate is right again within 2 seconds. These numbers are guesses.

The client uses this clock only to show things. The server sends the client's time back with the answer, but never uses it.

## Maps on the server

The one server program runs both maps, each as its own separate Godot world. Walls, paths and characters on one map do not affect the other. A player is only told about characters on their own map, except for party members and friends as described in the [multiplayer rules](../gameplay/multiplayer_rules.md).

Two rules keep it possible to split the maps over several servers later:

- **Maps never touch each other directly.** Code for one map does not read or change anything on another. Accounts, saving, parties, friends and private messages belong to no map, so they work the same on both.
- **Changing maps always goes through one handover step.** This covers walking through an exit, and respawning at a Rootstone on the other map.

The handover works like this:

1. The old map removes the character and packs up everything that belongs to it: what is saved, plus its health, resource, cooldowns, active effects and critical hit bag.
2. The new map places the character from that package alone, at the arrival spot. The character keeps its id.
3. If the new map cannot take the character, it goes back to where it stood. It is never on two maps at once, and never lost.

**Not in the MVP:** giving a map its own server, or running a second copy of a busy map. A server per map spreads the load, but parties, friends and private messages must then work between servers, and there is more to host. It also does not help when everyone is on the same map, which needs copies instead. This is decided on measurements, once monsters and combat exist.

## Testing with several players

- **By hand:** one server and two clients, started together from the Godot editor.
- **Slow connections:** an adjustable delay on all messages, for test builds only.
- **Crowds:** clients without graphics that walk around by themselves, up to the target of 100 players.

## Limits against abuse

- Requests beyond 30 per second from one player are ignored. A player who keeps flooding the server is disconnected: more than 30 in each of 5 seconds in a row. The 5 seconds are a guess.
- The server writes a log of gold, item and level changes with the reason for each, so mistakes and cheating can be traced. It does not log passwords.

## Technology

| Part | Choice | Why |
| --- | --- | --- |
| Engine | Godot 4.8, [released on 10 December 2026](https://godotengine.org/download/archive/4.8-stable/) | Current stable version, and contributors know Godot |
| Language | GDScript | Godot 4 projects in C# [cannot be exported to the web](https://github.com/godotengine/godot-docs/blob/4.8/tutorials/export/exporting_for_web.rst) |
| Players use | Mainly the browser, also Windows and Linux | A link is the easiest way in. Everything must work in the browser first. |
| Browsers | Current desktop versions of Chrome, Edge and Firefox. Safari as far as it works. | Godot warns about problems with Safari's graphics support |
| Drawing | Godot's Compatibility renderer, exported without threads | The other renderers do not work in browsers, and without threads the game runs on more websites |
| Connection | Encrypted WebSocket for everyone | Browsers cannot use Godot's low-level networking, and one method is simpler than two |
| Server | One Godot program without graphics, for login and all MVP maps | Contributors start one server, not three programs |
| Database | SQLite, one file | Nothing to install, and enough for one server |

- **Download size:** at most 40 MB before the player can log in, which takes about 16 seconds at 20 megabits per second. A bar shows the progress. The limit is a guess, to be checked with the first build.
- **Server add-ons:** Godot has neither SQLite nor Argon2id password hashing built in, so the server needs an add-on for each. They belong only in the server, because add-ons of that kind make a browser build harder to host.
- **Room to grow:** only one part of the server code talks to the database, so that PostgreSQL can replace SQLite later.

## How to tell it is built correctly

- [ ] A changed client that asks for a skill during its cooldown, at twice the range or without resource is refused.
- [ ] A changed client that reports a false time or speed does not walk faster than anyone else.
- [ ] A character on one map is not stopped by walls or seen by players on the other.
- [ ] A character that changes maps keeps its health, resource, cooldowns, active effects and party.
- [ ] If the new map refuses a character, the character is back on the old map, with nothing lost.
- [ ] With 100 test clients, 40 of them in view of each other, the server still makes 20 steps per second.
- [ ] With 150 milliseconds of added delay, all four classes can finish the first journey.
- [ ] All tests in the design documents pass in Chrome and in Firefox, not only in the desktop version.

## Not covered yet

- How the server is hosted, backed up and paid for.
