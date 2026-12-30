# JDungeon

A 2D MMORPG in Godot 4.8 and GDScript, played mainly in the browser. One Godot project
holds the client and the server.

The design in `docs/` is the truth. When a rule or number you need is missing or seems
wrong, ask the person you work with instead of choosing one silently.

## Where to look

- **Asked to do a step** ("do step 1"): follow [the build plan](docs/technical/build_plan.md).
  Do that step or part only.
- **Before touching messages, movement, maps or timing:** read
  [Server and network](docs/technical/server_and_network.md).
- **Before touching login, characters, saving or reconnecting:** read
  [Accounts and characters](docs/gameplay/accounts_and_characters.md).
- **Before touching mouse or keyboard input:** read [Controls](docs/gameplay/controls.md).
- **Any other gameplay:** find its page in the list in [README.md](README.md).
- **Running, testing and formatting:** use the commands in
  [Project setup](docs/technical/project_setup.md).
- **Code rules and pull requests:** [CONTRIBUTING.md](CONTRIBUTING.md). Each folder also
  has a `README.md` that says what belongs in it.

## Traps in this project

- **New `class_name`:** run `godot --headless --import` before the tests, or the command
  line does not know the class.
- **A green test run can hide a broken test.** GUT skips a test file that does not parse
  and still exits with 0. Check that the output has no `SCRIPT ERROR` and that the number
  of scripts and tests is what you expect.
- **Import noise:** opening or importing the project can change `.import` files in
  `addons/gut`. Leave those out of commits. Do commit the `.uid` file next to each new
  script.
- **Node paths matter:** client and server must both have the messages at `Main/Network`.
- **Every message a client can send** starts with `_is_request_accepted()`. It checks
  `multiplayer.is_server()`, because Godot also lets clients call those messages on each
  other, and it limits the number of requests.
- **`addons/`** is code from others. Change it only in a pull request that updates the
  add-on.
- **Open editor:** Jonathan often has the project open in Godot. If the Godot AI tools
  are available, use them to change scenes that are open there. If they are not, change
  the files and ask for a reload in the editor.

## Before you say a step is done

1. The tests pass, read as described above, and `gdformat` and `gdlint` find nothing.
2. You started the server and a client and read their output for errors.
3. You gave the person the "Check by hand" list of the step, and said what you could not
   check yourself.

Commit when the person has tried the result and asks for it.
