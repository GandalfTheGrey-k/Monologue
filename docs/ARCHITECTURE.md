# Architecture

How Monologue is put together, for anyone changing it. Players want the [player guide](GUIDE.md) instead.

## The one rule everything follows

The WoW client only lets an addon send `/say`, `/yell` or `/emote` from inside the player's own key press or click (a *hardware event*). Anything else raises "Interface action failed because of an AddOn". So every line Monologue says comes from one of two routes:

- **On a key press.** An ability press, a button, a keybind or a `/mono` command can speak at once.
- **In the background.** Everything else (a party member answering, someone waving at you, the end of a fight) is either **queued** and said on your next key press, or **shown only in your own chat**, depending on the player's *Greetings & reactions* setting.

On top of that: at most one public line every 6 seconds (`Tune.SEND_MIN_GAP`), a quiet gap between automatic lines (`globalBreath`, 45 s by default), and at most two lines per fight.

## Files

| File | What it does |
|---|---|
| `Monologue_v.1.toc` | Load order and saved variables |
| `Monologue_Core.lua` | The engine: events, profile building, line picking, speech routing, comms, journal, dungeons, stories, slash commands |
| `engine/Awareness.lua` | Where you are and what you're doing: territory, zone and landmark lines, raids, the quest log, NPCs by name or role. Loaded right after Core; hooks into `Engine:Context`, `ContextPool`, `PickSomething`, `TauntCreature` and `FigureAt` |
| `engine/Memory.lua` | Which lines have been used, per pool, kept across logins (`MonologueCharDB.UsedLines`). `GetShuffledLine` leaves them out when it deals a deck. |
| `engine/Mood.lua` | The drifting mood: events add points (`Engine:MoodEvent`), points wear off, `GetMood` asks `DriftingMood`. |
| `engine/Choices.lua` | Pick from three. `PeekLine` runs a button's own code with `State.Choosing` set: nothing is drawn, spent or said, and `Speak` hands the finished line back. `SayChoice` says it. |
| `engine/Bubbles.lua` | Quiet party bubbles: `Speak`'s route for automatic lines when they're on, and the `U` addon message. |
| `Monologue_Translator.lua` | The accent: hooks the chat box, translates what you type and what Monologue says, live preview |
| `Monologue_Words.lua` | Typo fixes for typed chat |
| `Monologue_RPBridge.lua` | Fills `{tokens}` in lines (`{target}`, `{zone}`, `{boss}`...), reads Total RP 3 / MSP names |
| `Monologue_Quirks.lua` | Player-made quirks: "when X happens, say one of my lines" |
| `Monologue_UI.lua` | The `/mono` window, the simple view, on-screen buttons, the story card |
| `Bindings.xml` | Keybinds (Battle Cry, Greet, Taunt, Say Something, Story, in character) |

Data folders hold pure data tables under `MonologueEngine.Data`, loaded after the engine:

| Folder | Contents |
|---|---|
| `races/` | Each race's accent rules, greetings, battle cries, temperaments and clans |
| `classes/` | Each class's spell lines (signature moves), combat openers and reactions |
| `personas/` | Optional personalities (Eager Rookie, Grizzled Veteran...) that colour a class |
| `identity/` | The character builder: upbringings, traits, allegiances, hometowns, professions, character anchors |
| `situations/` | Lines for the moment: foes, everyday moments, moods, banter, taunts and ribbing, stories, engineering gadgets |
| `dungeons/` | Each dungeon's lines, bosses, and race and class angles |
| `zones/` | Zone lines for world PvP (`Zones.lua`), and each zone's and named place's own lines (`Places.lua`) |
| `guilds/`, `groups/` | Optional guild and group packs |
| `profiles/` | The template for character sheets (see [character sheets](CHARACTER_SHEETS.md)) |

Files starting with `_Template` document the schema for that folder.

Lua 5.1 allows at most 200 locals in a file's main chunk, and Core is a big file. New code goes in
`engine/` as `Engine:` methods, and its settings go on `Engine.Tune` (Core's `Tune` table), not in
new top-level locals. Shared helpers are on `Engine` too (`Engine.Clean`, `Engine.UsablePool`).
Errors inside a handler go through `Engine:Try(label, fn, ...)`, which keeps the last five in
`MonologueDB.errorLog` for `/mono bug`.

## Building a character's profile

At login (and on level-up, guild change or a My Voice edit) `Engine:BuildActiveProfile` merges layers into `Engine.ActiveProfile`, each over the last:

**race → class → persona (by level) → guild pack → character sheet (`Data.Profiles[name]`)**

Lists replace the lower layer's list of the same name; word swaps merge. The player's My Voice settings (`MonologueCharDB.CustomVoice`) are read alongside it when lines are picked.

## Picking a line

Most lines come from `Engine:PickLayeredPool(kind)`, which mixes every layer the character has set up for a moment (`Combat`, `Kill`, `Idle`, `Loot`, `LowHP`, `Greet`). Each layer has a weight (`LAYER_WEIGHTS`): the character sheet leads, then the class or spell, traits, clan and upbringing, allegiance, hometown and professions, race, live details and the current dungeon. A layer with few lines is chosen less often.

Lines are drawn from shuffled decks (`GetShuffledLine`), so a pool is used up before any line repeats, and the last 40 lines said are remembered across sessions. Lines a party member just said are skipped.

Pull lines (`SayPullLine`) lead with the move's own lines, then react to the moment: a named boss, the dungeon, the kind of foe (`FoeKey`), a situation (low mana, a rare, revenge on what killed you), or the character's identity.

## Saying it

`Engine:Speak` takes a line through the translator (the accent) and the token filler, then:

- on a key press, sends it with `SendChatMessage`;
- otherwise queues it (`QueueSpeech`, one waiting line, with a lifetime by kind) or prints it locally.

`FlushPendingSpeech` says a waiting line on the next key press. A reply in a conversation (`kind = "reply"`) waits longer and isn't pushed out by ordinary lines.

## Talking to other Monologue users

Addon messages on prefix `MONO_RP`, party and raid only (a few also over guild), at most one every 2 seconds, with conversation messages first. Each directed message is sent only once its line has really been said.

| Message | Meaning |
|---|---|
| `I^...` | Who I am (allegiance, clan, trait, upbringing, banter on or off) |
| `Q` | Who's here? (sent on joining a group) |
| `B^topic` | I just said a line about a topic (kill, idle, loot, eat, mount, rest, level) |
| `R^name^topic` | I answered your line, so you may have the last word |
| `G^name` | I greeted you |
| `J^name` | I ribbed you (a comeback may follow) |
| `T^name` | I thanked you for raising me |
| `D^name^phase` | Duel talk |
| `W` | I said the victory line for this fight |
| `Y^kind` | I told a story |
| `S^hash` | I said this line (so you don't say it too) |
| `L` | I'm on low health |
| `N^...` | I spotted a sworn enemy |

Only one user answers each line: the answerer rotates by name every minute, so every client agrees without negotiating.

## Saved variables

- `MonologueDB` (account): settings, button positions, pacing.
- `MonologueCharDB` (per character): My Voice (`CustomVoice`, including quirks, written stories and companion), rivals, duels, friends, the journal and adventures (`Journal`), dungeon runs (`Dungeons`), the ability map and recent lines.

`Engine:ExportCustomVoice` / `ImportCustomVoice` turn My Voice into a shareable string (`MONO1:` followed by records).

## Commands for debugging

- `/mono debug` prints why each line was or wasn't said.
- `/mono status` shows what the engine sees: race, class, persona, layers.
- `/mono dungeon` shows what each kind of dungeon line tried this visit.
- `/mono talk` shows the conversation log with other users.
- `/mono bug` collects all of the above, with recent Lua errors, into one report.
