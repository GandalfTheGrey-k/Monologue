# Contributing to Monologue

Thanks for helping. Monologue is an alpha addon for WoW Forever, and the most useful things right now are bug reports, lines that sound wrong, and ideas from people who play with it.

## Reporting a bug

1. In game, type **`/mono bug`** right after the problem. It builds a report with your version, settings and recent errors.
2. Press **Select Report**, then **Ctrl+C**.
3. Paste it into Discord, or into a [new bug report](https://github.com/GandalfTheGrey-k/Monologue/issues/new?template=bug_report.yml) with a sentence about what you expected to happen.

If a Lua error box appeared, include its text too. `/console scriptErrors 1` makes the game show them.

## Suggesting lines or features

[Open a feature request](https://github.com/GandalfTheGrey-k/Monologue/issues/new?template=feature_request.yml). For lines, say where they'd be said (a class, a race, a dungeon, a moment) and give a few examples. Read the [voice guide](docs/VOICE_GUIDE.md) first: lines are plain English (the accent is added on top), specific to Azeroth, mostly calm, and never in the third person.

## Changing the addon

Monologue is plain Lua for the WoW Forever client (Lua 5.1). There's no build step: the folder in `Interface\AddOns\` is the addon.

1. Fork the repository and clone it into `World of Warcraft\_forever_\Interface\AddOns\Monologue_v.1`.
2. Make your change, then `/reload` in game to load it.
3. Test it in game. `/mono debug` shows why each line was or wasn't said, and `/mono status` shows what the engine sees.
4. Open a pull request describing what changed and how you tested it.

[Architecture](docs/ARCHITECTURE.md) explains how the files fit together. A few rules keep the addon safe and stable:

- **Speak only inside the player's own key press.** The client blocks chat from addons at any other time. Background moments queue a line for the next key press, or show it locally.
- **Keep the core inside Lua 5.1's limits.** `Monologue_Core.lua` is close to the limit of 200 local variables in one chunk. New settings go in the `Tune` table and new code in `Engine:` methods, not new top-level locals.
- **Data files are pure data.** Files in `races/`, `classes/`, `situations/`, `dungeons/` and the other data folders only fill `MonologueEngine.Data`. They don't call game functions or register events.
- **Saved settings stay compatible.** Players upgrade over old saved variables. New settings need defaults, and nothing should be renamed without a migration.
- **WoW Forever lore only.** Classic Azeroth plus WoW Forever's additions (the Skyborne, the new dungeons). Nothing from later expansions.

## Releases

Versions follow `0.1.x` during the alpha. A release is a tag: pushing `v0.1.6.2` builds `Monologue_v.1.zip` and publishes it on the [Releases page](https://github.com/GandalfTheGrey-k/Monologue/releases), with that version's section of the [changelog](CHANGELOG.md) as the notes. Update the version in `Monologue_v.1.toc` and `Engine.VERSION` in `Monologue_Core.lua` first.
