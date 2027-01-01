# Monologue

[![Download](https://img.shields.io/badge/Download-Monologue__v.1.zip-2ea44f?style=for-the-badge&logo=github)](https://github.com/GandalfTheGrey-k/Monologue/releases/latest/download/Monologue_v.1.zip)

[![Latest release](https://img.shields.io/github/v/release/GandalfTheGrey-k/Monologue?include_prereleases&label=release)](https://github.com/GandalfTheGrey-k/Monologue/releases)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue)](LICENSE)
![WoW Forever](https://img.shields.io/badge/WoW-Forever-8a2be2)

**A roleplay voice for your WoW Forever character.** Monologue gives your character something to say: a line when they open a fight with a big move, a hello for friends, a call-out for a rival, a remark about the dungeon they're in, a story by the campfire. Everything is said in your race's accent, and shaped by the character you build.

> **Alpha.** Things will break. When they do, type **`/mono bug`** and paste the report into Discord, or [open an issue](https://github.com/GandalfTheGrey-k/Monologue/issues/new/choose).

## Features

- **A voice in every fight.** Signature moves (Charge, Polymorph, Hammer of Justice...) open fights with a line. Every class sounds like itself, and every spell can be given a voice on the Abilities tab.
- **Your character, not a template.** Race, class, clan, hometown, allegiance, traits, upbringing, mood and companion all shape what's said. Write a character sheet and your character sounds like nobody else.
- **Part of the world.** Lines come from WoW lore, within the WoW Forever timeline. Race and class pairs have their own: a Dwarf paladin speaks of the Silver Hand, a Darkspear shaman of the loa, a Forsaken mage of the Dalaran they studied in before they died.
- **Your race's own tongue.** Greet someone of your race and your character may do it in Dwarvish, Darnassian or Zandali. Only your own kind can read it.
- **Accents in your own chat.** What you type comes out in your race's accent, with a live preview above the chat box. You choose the channels and the strength.
- **Knows where you are.** Every Classic 5-man and the nine new WoW Forever dungeons have their own lines, with named bosses, by faction, race and class. About 50 kinds of foe are recognised.
- **Talks with other players.** Monologue users in a group answer each other's lines, greet each other back and fire comebacks. In a group, tanks, healers and damage dealers each sound like their role. Rivals, duels and friends are remembered.
- **Stories by the fire.** A journal of your adventures, told as 5 to 7 line stories at a campfire or inn. Write your own on the Stories tab.
- **Knows where you are.** Every zone, capital and over a hundred named places have their own lines, and so does whose land you're on. Lines for the quests you're on, the creatures they want, and the friendly NPCs you meet, from innkeepers and guards to Gryan Stoutmantle and Rexxar.
- **Bosses and leaders talk back.** Every dungeon and raid boss, and the world's leaders from Bolvar and Magni to Thrall and Sylvanas, has its own lines for Greet, Say Something and Taunt, shaped by your race, class and faction. Taunt a boss while it talks before its fight.
- **Say exactly what you want.** Pick from three lines that fit the moment, or let quiet bubbles keep the chatter inside your group.
- **One-press buttons.** Battle Cry, Greet, Taunt (enemies, bosses, leaders, creatures, or friends in good fun) and Say Something (a line for the moment). Each is also a keybind.
- **Plays by the rules.** Monologue only speaks inside your own key presses, never in trade or general chat, and never more than one line every 6 seconds.

## Install

1. Download [`Monologue_v.1.zip`](https://github.com/GandalfTheGrey-k/Monologue/releases/latest/download/Monologue_v.1.zip). Don't use GitHub's "Code → Download ZIP": WoW won't load that folder.
2. Extract it into `World of Warcraft\_forever_\Interface\AddOns\`, so that `AddOns\Monologue_v.1\Monologue_v.1.toc` exists.
3. Start the game (or `/reload`) and type **`/mono`**.

Updating: delete the old `Monologue_v.1` folder and extract the new zip in its place. Your settings are kept. The [player guide](docs/GUIDE.md#install) has step-by-step help.

## Getting started

| Command | What it does |
|---|---|
| `/mono` | Open the settings (a simple page first, with **Show all options** for the full menu) |
| `/mono say` | Say something that fits the moment |
| `/mono story` | Tell a story from your journey |
| `/mono test <text>` | Hear a line in your accent, without sending it |
| `/mono bug` | Make a bug report to paste into Discord |
| `/mono help` | Every command |

Start on **My Voice**: pick a personality, temperament, clan and hometown, and your character finds their voice.

## Documentation

| | |
|---|---|
| [Player guide](docs/GUIDE.md) | Every tab, setting and slash command, and troubleshooting |
| [Changelog](CHANGELOG.md) | What changed in each release |
| [Character sheets](docs/CHARACTER_SHEETS.md) | Give one character their own lines, kept private on your PC |
| [Voice guide](docs/VOICE_GUIDE.md) | How Monologue's lines are written |
| [Architecture](docs/ARCHITECTURE.md) | How the addon works inside, for contributors |
| [Contributing](CONTRIBUTING.md) | Reporting bugs, suggesting lines, sending changes |

## License

[MIT](LICENSE). World of Warcraft and its characters and places belong to Blizzard Entertainment; Monologue is a fan-made addon and isn't affiliated with or endorsed by Blizzard.
