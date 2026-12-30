# Contributing to JDungeon

JDungeon is made by players for players. This guide explains how an idea becomes
part of the game, who decides, and what a contribution should look like. It
applies to everyone, and to every agent working for someone. The
[code of conduct](CODE_OF_CONDUCT.md) applies everywhere in the project.

## AI and creativity

Contributions made with AI are welcome. We see AI as an accelerator for people's
creativity, not as a replacement for it. The ideas, the taste and the
responsibility stay with people.

- **Review your own work first.** Read, run and understand everything you submit
  before you ask someone else to look at it. Unreviewed AI output, or slop, will
  be sent back.
- **Say so.** If AI made a substantial part of the work, mention it in the pull
  request.
- **A person is responsible.** Every contribution has a person who can explain it
  and answers questions about it.

## From idea to game

Every new monster, quest, item, skill or rule follows the same path.

```mermaid
flowchart LR
  idea[Idea<br/>issue] --> fits{Fits the game?}
  fits -- no --> closed[Closed or kept for later,<br/>with a reason]
  fits -- yes --> sheet[Design sheet<br/>pull request]
  sheet --> approved{Approved?}
  approved -- changes needed --> sheet
  approved -- yes --> task[Build task<br/>issue]
  task --> build[Build<br/>pull request with tests]
  build --> checks{Checks pass?}
  checks -- fix --> build
  checks -- yes --> game[In the game]
```

1. **Idea.** Anyone opens an issue that answers three questions: what is it, what
   does it add for the player, and which existing content is closest to it? No
   numbers are needed.
2. **First decision.** The idea is accepted, kept for later, or closed. Each
   answer comes with a reason.
3. **Design sheet.** Anyone copies the matching [template](docs/templates),
   fills it in, and opens a pull request. Discussion happens there. Merging it
   means the design is approved.
4. **Build task.** An approved sheet gets an issue labelled `ready to build`. It
   links the sheet and says what is included, what is not, and which acceptance
   tests must pass. If something is still unclear, the task is not ready.
5. **Build.** One pull request per task, with the tests. If the builder has to
   guess, the sheet is corrected first, in the same pull request, and the
   approver is asked to look at it.

### Smaller changes take a shorter path

| Change | What it needs |
| --- | --- |
| Typo, broken link, or bug fix that follows the design | A pull request |
| A number in an approved design | A pull request that changes the sheet and the game, with a simulation or playtest result |
| New content that uses only existing rules | The full path |
| A new rule, or a change to one | The full path, with a design document instead of a sheet |

## Who decides

| Role | Can do | Who |
| --- | --- | --- |
| Contributor | Propose, write sheets, build, review, playtest | Anyone, including agents |
| Area lead | Approve sheets and pull requests in one area, such as art or quests | Nobody yet. Jonathan can invite people who have contributed well. |
| Maintainer | Approve everything, change rules, settle disagreements | [Jonathan](https://github.com/jonathaneeckhout) |

- **During the MVP, only the maintainer approves designs.**
- **Agents never approve.** They can propose, build and review, but a person makes
  both design decisions.
- **Designs are judged on merit:** first against the
  [design principles](docs/gameplay/overview.md#design-principles), then on
  whether they can be built with existing rules.
- **Disagreement:** both options are written down in the pull request with one
  argument each, and the maintainer picks.
- **Changing a decision:** open a new pull request on the sheet that says what has
  been learned since.

## Design documents and sheets

Templates are in [docs/templates](docs/templates). A filled-in sheet goes in
`docs/content/monsters/`, `docs/content/quests/`, `docs/content/items/` or
`docs/content/skills/`, one file each, named after its `id`.

- Distances are in virtual metres, times in seconds, and speeds in metres per
  second.
- An `id` is lower case with underscores and never changes, even if the name does.
- A number is written down in one place. Other documents link to it.
- A number nobody has tested yet is marked as a guess.
- Every rule has at least one example with numbers that can be checked by hand.
- "Not covered yet" lists what is missing, so that nobody fills the gap silently.

## Code

- **Engine and language:** Godot 4.8 with GDScript.
- **Setup:** [Project setup](docs/technical/project_setup.md) explains how to open the
  project.
- **Folders:** `client`, `server` and `shared`, as described in
  [Server and network](docs/technical/server_and_network.md#how-the-code-is-organised).
  Inside them, files are grouped by feature, not by type: a scene, its script and its
  art stay together.
- **Tests:** in `tests`, with [GUT](https://github.com/bitwes/Gut).
  [Project setup](docs/technical/project_setup.md#run-the-tests) explains how to run them.
- **Style:** the [official GDScript style guide](https://docs.godotengine.org/en/4.8/tutorials/scripting/gdscript/gdscript_styleguide.html),
  with static types. File names are in snake_case.
- **Formatting:** [GDScript Toolkit](https://github.com/scony/godot-gdscript-toolkit).
  [Project setup](docs/technical/project_setup.md#check-the-formatting) explains how to
  run it.
- **Numbers:** health, damage, prices and times come from data files, never from
  the code itself.
- **Server decides:** the server works out every hit, reward and purchase. The
  client only asks and shows.

## Art and sound

The pull request names the maker, the source and the licence of every file. If an
image or sound was generated, it also names the tool. The same facts go in
[CREDITS.md](CREDITS.md).

Images follow the [visual style](docs/graphics/view.md), which fixes the drawing
style, colours and dimensions. If you use an image tool, start with
[Generating images](docs/graphics/generating_images.md). Sound is not covered yet.

## Pull requests

A pull request covers one task. It says what changed, which sheet it follows, and
how to test it. The [acceptance tests](docs/acceptance_tests.md) of that sheet
must pass.

## Keeping design and game in step

The approved design is the truth. If the game behaves differently, one of the two
has a bug, and someone opens an issue labelled `design mismatch`.

1. **Change both together.** A pull request that changes how the game behaves also
   changes the sheet or rule it came from. Without that it is not merged.
2. **Status on every sheet.** `proposed` while its pull request is open,
   `approved` once the approver merges it, and `built` once it is in the game.
3. **An automatic check, once there is a game.** Each sheet starts with a small
   block of facts that a script can read. On every pull request, the script
   compares that block with the game's data for every `built` sheet, and fails if
   they differ. Until then, reviewers do this by hand.
4. **A read-through before each release.** Someone plays through what is new with
   the sheets open.
