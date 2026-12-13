# Character sheets

My Voice covers most of what makes a character sound like themselves. A **character sheet** goes further: it's a Lua data file that gives one named character their own lines, which come first whenever they fit. Use one when you want your character to say things nobody else would.

## Keep yours in its own addon

Don't put your sheet inside the `Monologue_v.1` folder: the next update replaces that folder. Make a small addon of your own next to it instead. It loads after Monologue, stays on your PC, and survives every update.

```
Interface\AddOns\
├── Monologue_v.1\                      (Monologue itself)
└── Monologue_MyCharacters\             (yours)
    ├── Monologue_MyCharacters.toc
    └── Thrain\
        ├── _Core.lua
        └── _Combat.lua
```

`Monologue_MyCharacters.toc`:

```
## Interface: 16001
## Title: Monologue |cff00ccff(My Characters)|r
## Notes: My own Monologue character sheets.
## Dependencies: Monologue_v.1

Thrain\_Core.lua
Thrain\_Combat.lua
```

Use the same `## Interface:` number as `Monologue_v.1.toc`. Tick the addon on the character screen, then `/reload`.

To share a sheet with a friend through this repository, put its addon folder in `characters/`. Each release builds it as its own zip (for example `Monologue_FanciLight.zip`) next to `Monologue_v.1.zip`.

## Writing the sheet

Start from the template in [`profiles/_Template_Character.lua`](../profiles/_Template_Character.lua) (one file) or [`profiles/_Template_Character/`](../profiles/_Template_Character/) (split across files). Every file adds to the same table:

```lua
MonologueEngine.Data.Profiles["Thrain"] = MonologueEngine.Data.Profiles["Thrain"] or {}

MonologueEngine.Data.Profiles["Thrain"].ProfileLines = {
    Kill = { "Back to the stone with you.", "That's one for the ledger." },
    Idle = { "Quiet. I don't trust quiet." },
}
```

A sheet can also say the character's role in a group: `MonologueEngine.Data.Profiles["Thrain"].Role = "TANK"` (or `"HEALER"`, `"DAMAGE"`). A role set on My Voice, a tank stance or form, or a role picked in the group finder comes first.

The key is the character's name as shown in game. Spaces, hyphens and capitals don't matter, so `"CarlNage"` matches "Carl Nage". Use `"Name-Realm"` to tie a sheet to one realm.

### What a sheet can hold

| Section | What it's for |
|---|---|
| `ProfileLines` | Your own Kill, Idle, Loot, Greet, Combat and LowHP lines. These lead over every other layer. |
| `SpellLines` | Lines for specific spells, e.g. `["Charge"] = { Default = { ... } }` |
| `CombatOpeners` | Pull lines for moves without lines of their own |
| `SpellReactions` | `Tier1_MajorCD` (big cooldowns), `Tier3_LowHP` (low health) |
| `BattleCry` | The Battle Cry button and `/mono cry` |
| `FriendGreetings`, `GuildGreetings`, `RaceGreetings` | Greetings by who you're greeting |
| `Moments` | Everyday moments: `Mount`, `EatDrink`, `Rest`, `QuestDone`, `Fishing`... |
| `CompanionLines` | Lines to your companion (set the Companion field on My Voice) |
| `CompanionWords` | Other words for your companion, e.g. `{ "macaw", "parrot" }`. With `/mono companion learn`, lines with these (or its name) are kept back while it isn't summoned |
| `DungeonLines` | Your own lines for a dungeon: `["The Deadmines"] = { Enter = {...}, Inside = {...}, Done = {...}, Lore = {...} }`. `Lore` lines join the dungeon's own lore on the way in. |
| `FoeLines` | Your own kill or taunt lines for a kind of foe: `Murloc = { Kill = {...} }`. `Context` holds taunts for the moment: `Protect` (it's hitting `{ally}`), `Casting`, `Finish`, `Hurt`, `Rare`, `Elite`, `Bigger`, `Tiny`, `Caster`, `Again` (`{count}`), `Unaware`, `Revenge`, and `Resisted` (your taunt didn't take, `{target}` = the friend it's still on) |
| `EngineeringLines` | Lines for engineering gadgets: `Explosive`, `Sheep`, `Pet`, `Net`, `Gadget`, `Escape`, `Utility` |
| `Stories` | Stories for the campfire: `Origin` tales can be told any time |
| `StoryParts` | Your own pieces for journey stories: `Open`, `Middle`, `Close`, `Coda` |
| `Situations` | Reactions to the moment: `Dungeon`, `Night`, `Revenge`... |
| `Buddies` | Lines for particular players, by name. See below. |
| `Dialect` | Word and phrase swaps on top of your race's accent |
| `PvPLines`, `RivalOpeners` | Lines for rivals, by how deep the grudge goes |
| `GrowthStages` | Changes by level range (1-19, 20-49, 50-60) |

## Buddies: lines for a particular friend

A sheet can name other players and give them their own lines. Use it for a friend you play with all the time, or a rival in your own guild.

```lua
MonologueEngine.Data.Profiles["Thrain"].Buddies = {
    ["Fanci Light"] = {
        Greet = { "Fanci. Still shining like a lantern, I see." },
        Rib = { "You heal like you're writing a letter to someone you don't like." },
        LowHP = { "Fanci! Any time now!" },
    },
}
```

| Key | When it's said |
|---|---|
| `Greet`, `GreetBack` | Greeting them, or greeting them back |
| `Rib` | The Taunt button with them targeted |
| `Chat` | Say Something with them targeted |
| `Answer` | Answering a line of theirs: `{ Any = {...}, Kill = {...}, Loot = {...}, EatDrink = {...}, Dungeon = {...} }` (`Dungeon`: their lines about the dungeon you're in) |
| `Close` | Having the last word after they answer you |
| `Comeback` | Answering when they rib you |
| `Thanks` | They raised you |
| `AllyDown` | They fall in a fight |
| `LowHP`, `Pull`, `Victory` | You're badly hurt, open a fight, or win, with them in your group |
| `Rescue` | Your taunt (Taunt, Growl, Mocking Blow, a challenging shout or roar) takes a creature off them |
| `Rescued` | They take a creature off you, with a taunt or by winning it back |
| `Pulled` | You pull a creature off them mid-fight (they're the tank) |
| `Lost` | You're the tank and a creature goes after them |
| `Resisted` | Your taunt doesn't take and the creature stays on them |
| `Story` | The last word in a story you shared |

The name matches with or without spaces and capitals, and the first name alone works too. Buddy lines are used most of the time they fit, and the usual lines fill in the rest. If your friend runs Monologue, give their sheet a buddy entry for you, and your characters will trade lines back and forth.

## Writing good lines

Plain English: your race's accent is added on top. Keep lines short and specific to your character, mostly calm, and never in the third person ("I", not "Thrain"). The [voice guide](VOICE_GUIDE.md) has the full style.

Lines that name a time or place are only said when it fits: "Morning, {target}." only in the morning, "Evening." only in the evening or at night, "stars are out" only outdoors after dark, "in here" only indoors or at an inn, "out here" only out in the world, "by the fire" only at an inn or a campfire. The full list is `MomentWords` in `situations/Context.lua`. Give a pool a few lines that fit anywhere so it always has something to say.

Check your sheet loaded with `/mono status` (it names the active profile), and `/mono debug` to see which layer each line came from.
