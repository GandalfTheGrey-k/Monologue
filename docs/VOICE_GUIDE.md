# Monologue Voice Guide

The standard every voice line in Monologue is written to: the race, class and persona packs, the
character builder (`identity/`), lines for the moment (`situations/`), dungeons (`dungeons/`), and
character sheets.

## What a good line sounds like

A line is something a real person in Azeroth would actually say mid-fight or in passing:
short, specific, and in their own voice. Most people don't make speeches while swinging an axe.

- **Specific beats grand.** "That's for Thelsamar." beats "Feel the wrath of the Alliance!"
  Name real Classic places, kin, gear, food, weather, old fights, aches and habits.
- **Mostly calm.** Shout when it matters. No more than about a third of a pool may end in `!`.
- **Mixed shapes.** Mix 2-word grunts, half sentences, asides, orders and the odd longer thought
  (up to about 14 words). Not every line is a complete sentence.
- **Talk to someone.** Lines are said to the enemy, to an ally, to yourself, or to nobody.
  Vary who.
- **Character first.** It should be clear who is speaking (race, class, persona) without the line
  saying so outright. Never "As a warrior, I..." or "Dwarves never...".
- **Tokens sparingly.** At most about one line in eight starts with `{target}`. A name in the
  middle or at the end reads more naturally.

## Banned

Stock phrases and devices that make lines sound generic or machine-written:

- "unleashed", "feel the (wrath / fury / power / might) of", "taste my / taste the", "prepare to
  (die / meet)", "witness", "behold", "you'll regret", "here we go", "bring it", "time to",
  "let's dance", "lights out", "game over", "say hello to", "you picked the wrong", "is that all
  you've got", "now you've done it", "nowhere to run", "end of the line".
- Puns ("Ice to meet you", "Chill out", "Leaf it to me").
- The same opening words across a pool ("Feel the...", "By the..." five times).
- Spell names shouted as a line ("Fireball!"). The game already shows the cast.
- Describing what the spell does ("I charge at you!").
- Exclamation stacks ("!!", "?!") and ALL CAPS, except battle cries.

## Filler moves are silent

Only **signature moves** have lines: gap-closers and openers, crowd control, big cooldowns and
finishers. Rotation spells (Heroic Strike, Rend, Sinister Strike, Fireball, Frostbolt, Smite,
Wrath, Shadow Bolt, Lightning Bolt...) have no lines and never trigger speech.

## Personality

Combat and spell lines are written once per **persona** (set on My Voice or Personality by Level).
The race accent is added on top by the translator, so write persona lines in plain English.

| Persona | Attitude | Sounds like |
|---|---|---|
| Default (none) | The class's own working voice: competent, unshowy | "Hold them there." |
| Eager Rookie | Nervous, keen, narrates themself, half-surprised it worked | "Okay. Okay! That actually worked." |
| Cynical Mercenary | Transactional, dry, bored, thinks about pay | "This is billed by the hour." |
| Grizzled Veteran | Economical, tired, practical, has seen worse | "Seen this one before. Keep your feet." |
| Zealous Crusader | Devout, absolute, sees the fight as judgment | "The Light keeps the ledger. You're overdue." |

Greetings and battle cries are shaped by the **Racial Temperament** preset
(three per race, set on My Voice). Write each temperament's pools so that two characters of the
same race with different temperaments are easy to tell apart.

Lines in a race's own tongue (`situations/Tongues.lua`) get no accent: the accent is how a
character sounds in Common. Write them as that race talking among its own: home, family, what
they really think of the other races. Only that race can read them, so they can be franker.

Class pools must suit every race that can take the class, Undead Paladins and Dwarf
Shamans included, so they name no homeland, leader, order or faith of one race. Lines that
belong to a race and class together (a Dwarf paladin of the Silver Hand, a Tauren shaman and
the Earth Mother, a Forsaken mage who studied in Dalaran) go in `situations/Callings.lua`. Keep
them inside the canon timeline: Classic Azeroth and Forever's own additions only.

Boss taunts that know who you are go in `dungeons/BossLore.lua`: for each boss, lines anyone
can say, and lines for a faction, race or class with a real tie to that boss (a Dwarf at
Thaurissan, a Troll at Hakkar, a Night Elf at Eranikus). Name only what the player would
know from the game: the boss's story, its place and its people. The shared race and class
taunts there name `{boss}` and must fit any boss.

Greet and Say something lines for bosses go in `dungeons/BossTalk.lua` (Greet speaks to the
boss, Say is a remark for the room). The world's leaders go in `situations/Leaders.lua`, with
`Own` lines for their own faction, `Other` for the other side, and `Any` for neutral figures.
A Taunt at your own leader is loyal ribbing, never treason. Keep to the Classic era: Bolvar
rules as regent for the boy king Anduin, and the missing king goes unnamed.

A boss's taunts all live in `dungeons/BossLore.lua`; more Greet and Say lines go in
`dungeons/BossMore.lua` (`G` and `S` lists). Each taunt should rest on something true about that
boss: who it serves, who it betrayed, who sent you, or what it does in the fight. A line that only
restates its title ("X, lord of Y"), a stock jab that fits any foe, or a pun doesn't count. Every boss keeps at least 6 lines of its own per button, and every leader
at least 7 per side, because each press draws from one deck of everything that fits who you are:
no line comes round again until the rest have been said, so a small pool shows fast.

## Lines that know where you are

Some lines only make sense in one place or on one job. They live in their own files and the
engine (`engine/Awareness.lua`) picks them when they fit:

| File | What it holds | When it's used |
|---|---|---|
| `zones/Places.lua` | Each zone's lines, and its named places (`Subzones`) | Idle lines, Say Something and greetings, out in the world |
| `situations/Territory.lua` | Lines for your own land, the enemy's, contested ground and neutral towns | Same, outside capitals and inns |
| `dungeons/Raids.lua` | Each raid's `Enter` and `Inside` lines | Zoning in; Say Something inside |
| `situations/Quests.lua` | Lines for any quest (`Generic`) and for well-known ones (`Named`, by exact title) | Taking, working on, finishing and handing in a quest; the creatures it wants |
| `situations/NPCs.lua` | Notable NPCs by name, any other by role (innkeeper, guard, flight master...) | Greet, Say Something and Taunt on a friendly NPC |
| `situations/Strangers.lua` | A friendly player you don't know yet: anyone, their race, your own kin | Greet, and Say Something's first hello, when no friend note, guild, stance or sheet greeting fits |

How to write them:

- **Say something only that place has.** "Sentinel Hill. The People's Militia holds it." beats
  "Nice town." A zone line can be said anywhere in the zone, so don't name a spot inside it.
- **Either faction can say it** unless it's in an `Alliance` or `Horde` list. A Horde player can
  stand in Goldshire.
- **Quest tokens:** `{quest}`, `{giver}`, `{objective}` (one creature or item, singular: "Need another
  {objective}."), `{count}` (only in `Counted` lists), `{where}`. Don't start a line with `{giver}`;
  its fallback is "the one who sent me".
- **NPC Taunts are ribbing**, never a threat: "Your ale tastes like dishwater."
- **"safe here" and "home ground"** are held back on hostile or contested ground (`MomentWords.safehere`).
- **Minimum sizes:**
  - Zones: 12 idle and 6 greet lines. Named places: 6 idle, and 3 greet where they have any.
  - Named quests: 6 idle, 4 for taking it, 4 for handing it in, 4 per target. Generic quest lists: 6.
  - Named NPCs: 6 per button for `Own` or `Any`, 4 for `Other`. NPC roles: 6 per button.
  - Territories: 8 idle and 4 greet lines. Raids: 6 entry and 10 inside lines.
  - Any list for one faction, race or class: 3.
- **Name something true of the place or person**: who lives there, what happened, what you can see.
  A line that would fit anywhere doesn't count.

## Pool sizes

| Pool | Minimum |
|---|---|
| Signature spell, Default | 10 |
| Signature spell, each persona | 6 |
| Friend / guild greetings, duel win / loss | 8 |
| Signature spell context (`.Player`, `.Elite`, `.Rare`, `.Party`) | 4 (aim for 6) |
| Each PvP tier, rival tier, emote reply kind, stance | 4 |

## Before you commit lines

Run the linter in the scratchpad (`voice_lint.py <addon folder>`). It flags banned phrases,
exclamation and `{target}`-first ratios, puns, repeated openings and lines that shout the spell name.
