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
   godot --headless res://server/main.tscn
   ```

2. Start a client by pressing **Run Project** in the editor, or with:

   ```bash
   godot
   ```

The client shows "Connected" when the server has answered. It uses port 9080 on your own
computer. To change that, put the options after `--`:

```bash
godot --headless res://server/main.tscn -- --port=9000
godot -- --address=localhost --port=9000
```

The connection is not encrypted yet, so use it only for development.

## Run the tests

The tests use [GUT](https://github.com/bitwes/Gut), which is part of the project in
`addons/gut`. Run them in the **GUT** panel of the editor, or with:

```bash
godot --headless -s addons/gut/gut_cmdln.gd
```

After a fresh clone, open the project in the editor once before using the command.

GUT 9.7.1 is made for Godot 4.7. Update it when there is a version for Godot 4.8.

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
