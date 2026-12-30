# Project setup

How to open JDungeon on your own computer.

## What you need

- [Godot 4.8](https://godotengine.org/download/archive/4.8-stable/), the standard
  version. The project uses GDScript, so the .NET version is not needed.
- [Git](https://git-scm.com/).

## Open the project

1. Clone the repository:

   ```bash
   git clone https://github.com/jonathaneeckhout/jdungeon.git
   ```

2. Start Godot, choose **Import**, and select `project.godot` in the cloned folder.

Godot creates a `.godot/` folder the first time. It is a local cache and is not
committed.

## Run the game

The game needs a server and at least one client. In these commands, `godot` stands for
the Godot program on your computer.

1. Start the server from the project folder:

   ```bash
   godot --headless res://server/main.tscn -- --dev-login
   ```

2. Start a client by pressing **Run Project** in the editor, or with:

   ```bash
   godot
   ```

The client shows "Connected" when the server has answered. Type a name of 3 to 16 letters
and press **Enter** to be in the world.

`--dev-login` lets anyone enter with any name, without a password. The server then only
accepts connections from your own computer. Without this option it refuses every login.
**Never use it on a server for real players.**

The game uses port 9080 on your own computer. To change that, put the options after `--`:

```bash
godot --headless res://server/main.tscn -- --dev-login --port=9000
godot -- --address=localhost --port=9000
```

To test a slow connection, add `--delay=150` to a client. Every message then takes 75
milliseconds longer in each direction, so 150 there and back. It works in debug builds
only. The corner of the game shows the measured delay. That is a bit more than what you
added, because messages also wait for the next frame.

The connection is not encrypted yet, so use it only for development.

### Run it in the browser

Install the export templates once on each computer, in the editor under
**Editor → Manage Export Templates**. Then, from the project folder:

1. Make the browser build. Repeat this after every change to the client or `shared`:

   ```bash
   mkdir -p build/web
   godot --headless --export-debug Web
   ```

2. Start the server as described above, and in another terminal a web server for the
   page, because the game does not work when opened as a file:

   ```bash
   python3 -m http.server 8000 --bind 127.0.0.1 --directory build/web
   ```

3. Open `http://localhost:8000`.

A browser has no command line, so put options in the address of the page:
`http://localhost:8000/?delay=150&port=9000`. This works in debug builds only.

Keep the game visible: browsers pause a hidden tab. `export_presets.cfg` holds the
settings of the build and is shared by everyone, so never put a password or key in it.

### Start everything from the editor

Godot can start one server and two clients with a single press of **Run Project**. Set
this up once on each computer, because Godot does not store it in the project:

1. Open **Debug → Customize Run Instances**.
2. Tick **Enable Multiple Instances** and set the number to 3.
3. For the first instance, tick **Override Main Run Args** and enter these launch
   arguments:

   ```text
   --headless --scene res://server/main.tscn -- --dev-login
   ```

4. Leave the other two empty. They become the clients.

The output of all three appears in the editor.

## Run the tests

The tests use [GUT](https://github.com/bitwes/Gut), which is part of the project in
`addons/gut`. Run them in the **GUT** panel of the editor, or with:

```bash
godot --headless -s addons/gut/gut_cmdln.gd
```

To run one test file, add its name:

```bash
godot --headless -s addons/gut/gut_cmdln.gd -gselect=test_command_line
```

After a fresh clone, and after adding a script with a new `class_name`, open the project
in the editor or run this first:

```bash
godot --headless --import
```

Read the output, not only the last line. GUT skips a test file with a script error and
still says that all tests passed.

GUT 9.7.1 is made for Godot 4.7. Update it when there is a version for Godot 4.8. Its
`.import` files already have the settings that Godot 4.8 adds. If Godot changes them again,
leave that out of your commits.

## Check the formatting

With [uv](https://docs.astral.sh/uv/getting-started/installation/), install the
[GDScript Toolkit](https://github.com/scony/godot-gdscript-toolkit) once:

```bash
uv tool install gdtoolkit==4.8.0
```

Then format and check the code:

```bash
gdformat client server shared tests
gdlint client server shared tests
```

## Godot AI

[Godot AI](https://github.com/hi-godot/godot-ai) lets an AI assistant, such as
Claude Code, work with the open Godot editor. The plugin is part of the project, in
`addons/godot_ai`, and is already enabled. You only need the steps below if you want
to use it. The rules on [AI and creativity](../../CONTRIBUTING.md#ai-and-creativity)
apply.

1. **Install uv**, which the plugin uses to download and start its Python server.
   On Linux and macOS:

   ```bash
   curl -LsSf https://astral.sh/uv/install.sh | sh
   ```

   For Windows, see the [uv installation guide](https://docs.astral.sh/uv/getting-started/installation/).
2. **Start the server.** Click **Reload Plugin** in the Godot AI dock, or restart
   Godot.
3. **Connect your assistant.** In the dock, open **Clients & Tools**, choose your app
   and click **Configure**. Then restart the assistant.

Without uv, the dock says that no server command was found. You can ignore that if you
do not use Godot AI.

The plugin sends anonymous telemetry unless you turn it off in its settings.

Update the plugin in its own pull request, so that everyone uses the same version.

### Turn it off

1. Open **Project → Project Settings → Plugins** and untick **Godot AI**.
2. If you connected an assistant, remove the server there too. For Claude Code:

   ```bash
   claude mcp remove godot-ai -s user
   ```

Turning the plugin off changes `project.godot`, which everyone shares. Leave that
change out of your commits, or it is turned off for everyone. To undo it, tick the
plugin again.

### If it does not start

| Problem | What to do |
| --- | --- |
| "No godot-ai server command was found" | Install uv, then click **Reload Plugin** in the dock. If the message stays, restart Godot from a new terminal. |
| uv is too old | The plugin needs uv 0.9.25 or newer. Run `uv self update` and restart Godot. |
| The assistant does not see the editor | Check that Godot is open with the plugin enabled, then restart the assistant. |
