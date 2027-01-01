# Monologue player guide

Everything Monologue does, tab by tab, plus every slash command and answers to common problems. New here? The [README](../README.md) has the short version.

## Install

1. **Download** `Monologue_v.1.zip` from the [latest release](https://github.com/GandalfTheGrey-k/Monologue/releases/latest/download/Monologue_v.1.zip).

   > ⚠️ **Do not use GitHub's green "Code → Download ZIP" button.** That gives you a folder called `Monologue-main`, and WoW won't load the addon from it.

2. **Extract** the zip into your AddOns folder:
   `World of Warcraft\_forever_\Interface\AddOns\`

3. **Check the path.** This file must exist:
   ```
   World of Warcraft\_forever_\Interface\AddOns\Monologue_v.1\Monologue_v.1.toc
   ```
   A common mistake is a folder inside a folder (`AddOns\Monologue_v.1\Monologue_v.1\...`). If you see that, move the inner `Monologue_v.1` up one level.

4. **Start the game**, or type **`/reload`** if you're already logged in. On the character screen, open **AddOns** and make sure **Monologue** is ticked. If it says "out of date", tick **Load out of date AddOns**.

5. Log in. A **welcome card** appears after a few seconds (once per character). Type **`/mono`** to open the settings.

## Updating

1. **Close the game** (or log out to the character screen).
2. **Delete** the old folder `World of Warcraft\_forever_\Interface\AddOns\Monologue_v.1`. This clears out any files the new version no longer uses.
3. **Download** the new `Monologue_v.1.zip` from the [latest release](https://github.com/GandalfTheGrey-k/Monologue/releases/latest/download/Monologue_v.1.zip); that link always gives the newest version.
4. **Extract** it into `AddOns\` exactly as in [Install](#install), and check that `AddOns\Monologue_v.1\Monologue_v.1.toc` exists.
5. **Start the game** and type **`/mono version`** to confirm the new version number.

Your settings and character data are kept: they live in WoW's saved variables (`WTF` folder), not in the addon folder, so deleting the old folder is safe.

If a group or guild member runs a newer version, Monologue tells you once in chat. Every release and its notes are on the [Releases page](https://github.com/GandalfTheGrey-k/Monologue/releases).

---

## First steps

- **Just play.** Every few pulls, a *signature move* (Charge, Execute, Pyroblast, Polymorph, Hammer of Justice…) says a line in `/s`. Ordinary attacks (Heroic Strike, Fireball spam…) stay quiet on purpose.
- **Why only on a key press?** The game only lets addons speak in `/s` during your own button press. Things that happen *without* a press (a friend waving at you, someone emoting, a party member's call-out) are said on your **next ability press**, or shown only in your chat, depending on the **Greetings & reactions** setting.
- **Open `/mono` → My Voice** to give your character a clan, hometown, allegiance, traits and more. That's what makes two characters of the same class sound different.

---

## The /mono window

**New to Monologue?** `/mono` opens the **simple view**: one page with just the essentials. It covers who you are (personality, temperament, accent, mood, companion), your story (upbringing, trait, clan, hometown, allegiance), how you talk (how chatty, out loud or only in your own chat, taunts, the on-screen buttons) and a box to try your accent. **Show all options...** opens the full menu below, and **Simple view** (bottom of the General tab) brings you back. Both views change the same settings, so switching never loses anything. If you played before the simple view existed, you start on the full menu. `/mono simple` and `/mono full` switch from chat.

The full menu has five tabs (**General**, **Voice Lines**, **My Voice**, **Abilities**, **Stories**) and a **Report Bug** button in the header.

### General tab

| Control | What it does |
|---|---|
| **Monologue is on** | Master switch for the whole addon. |
| **Lighter accent in group chat (party, raid, instance)** | Steps the accent down to Light in group chat so calls stay readable. |
| **Accent strength** | How thick the accent is everywhere: **Off**, **Light** (vocabulary), **Standard** (+ accent, the odd oath), **Unhinged** (+ more oaths). The accent applies to lines you *type* too; oaths never do. |
| **Greetings & reactions** | What happens to lines that don't come from a key press: said in `/s` on your **next ability press** (greetings wait 10 seconds, other lines up to a minute), or shown **only in your chat**. |
| **Personality by Level** | Optional: pick a persona (Eager Rookie, Cynical Mercenary, Grizzled Veteran, Zealous Crusader) for each level range, so your character grows up as you level. |
| **Try Your Accent** | Type any line and press **Translate** to hear it in your character's accent. Nothing is sent. |
| **Debug Mode** | Prints `[Monologue Debug]` lines showing why each line was or wasn't said. Off by default. |
| **Strict Safe-Mode (Manual & Local Only)** | For players who want **zero automated public chat**. Every automatic line (pulls, greetings, reactions, party banter) shows *only in your own chat window*. Typed chat is still translated, and the Battle Cry and Greet buttons still speak. Same as `/mono safemode`. |
| **Translate in** | Pick which chat channels get your accent: **Say, Yell, Party, Raid, Instance, Guild, Officer, Whisper**. Covers both what you type and Monologue's own lines. Default: Say, Yell and Party. Numbered channels (trade, general, LFG) are never translated. |
| **Preview above the chat box** | While you type, a line just above the chat box shows how your message will come out. What you see is exactly what is sent. On by default. |
| **Speech effects** | Your words slur when you're drunk (more the drunker you are: "Thish ish my lasht pint") and shake when you're badly hurt in a fight ("W-we need to fall back..."). On by default. |
| **Fix common typos** | Fixes words with one clear spelling in your typed chat ("teh" → "the", "dont" → "don't", "i" → "I"), and one-letter slips when only one real word fits ("wepaon" → "weapon", "ironforg" → "Ironforge"). Names, links, SHOUTING and Words Never Translated are left alone. Off by default. Try it with `/mono test <text>`. |

| **Translate on** | **Enter** (default): everything you type in a Translate-in channel gets your accent. **Shift+Enter only** or **Ctrl+Enter only**: plain Enter sends your message exactly as typed; hold Shift or Ctrl as you press Enter to send it translated. Same as `/mono sendkey`. |

**Send as typed:** start a message with `!!` to send it exactly as you wrote it, with no accent (the `!!` is dropped).
| **Rivals & Friends** | Opens the roster window (see below). |

### Voice Lines tab

Where and how often your character speaks in `/s`.

| Control | What it does |
|---|---|
| **Speak in /s when I use abilities** | Master switch for spoken lines. |
| **Place switches** | Turn speech on or off separately for **Open world (mobs)**, **World PvP (players)**, **Dungeons**, **Raids**, **Battlegrounds** and **Boss fights** (boss fights are off by default; the game may block chat there anyway). |
| **Against mobs, say a line about every… (1–10 pulls)** | Pull pacing: how many mob pulls between lines. |
| **Wait at least this long between lines… (30 sec – 10 min)** | Minimum spacing between ability-press lines. |
| **Chance of other reactions** | Scales how often greetings, duel lines, PvP lines and other reactions fire (off → double). |
| **React to the world** | How often a pull line reacts to the moment instead (an undead target, a rare, low mana, the mob that killed you…). Your spell's own lines still lead on most pulls. |
| **Battle Cry / Greet / Taunt / Say buttons** | Optional on-screen buttons. **Battle Cry** shouts a line. **Greet** says hello to your target, and glows when a greeting or reply is waiting to be said. **Taunt** jeers at your target: an enemy player (at your Enemy Faction level), a boss, a creature (with lines for what it is, and often for the moment: it's hitting your friend, casting, nearly dead, far above you...), or (in good fun) someone on your own side. In a dungeon or raid, while a boss talks before its fight (VanCleef on his ship, Rend on his drake, Majordomo calling up Ragnaros), **Taunt** answers the boss whatever you have targeted, with lines from its lore and your race, class and faction. Bosses and the world's leaders (Bolvar, Magni, Mekkatorque, Tyrande, Jaina, Thrall, Vol'jin, Cairne, Sylvanas, Tirion and others) answer to all three buttons: **Greet** addresses them, **Say Something** remarks on them, **Taunt** mocks them. Your own leader gets respect and loyal ribbing, the other side's gets the cold shoulder, and your race and class change what you say (a Gnome thanks Magni for taking in Gnomeregan's people, a Human reminds Thrall of Durnholde). Friendly NPCs answer too: well-known ones by name (Gryan Stoutmantle, Marshal Dughan, Mankrik, Neeru Fireblade, Rexxar, Hemet Nesingwary and others), and anyone else by what they do (innkeepers, flight masters, trainers, merchants, guards, bankers, auctioneers, stable masters, battlemasters, the people who gave you quests). A Taunt at a friendly NPC is ribbing ("Your ale tastes like dishwater."). **Say Something** otherwise picks a line that fits the moment. Right-drag to move them. Rather not have buttons? Each one is also a keybind (*Key Bindings → AddOns → Monologue*) and a slash command for macros: `/mono cry`, `/mono greet`, `/mono taunt`, `/mono say`. |
| **Pick from three** | A keybind (*Key Bindings → AddOns → Monologue*) or `/mono pick`, no button. A small window shows three lines for your target or the moment: a greeting, a remark and a taunt where they fit. Click one to say exactly that. **Three others** deals again, and looking doesn't use a line up. Drag the window to move it. |
| **Reply when players emote at me** | Answers `/wave`, `/bow`, `/cheer`, `/hug` and the like. |
| **Everyday moments** | Now and then a short line when you sit down to eat or drink, mount up, walk into an inn or city, talk to a flight master, trainer or merchant, open a mailbox or your profession window, hand in a quest, mine, pick herbs, skin or fish, run out of bag space or air, take a long fall, summon your pet or lose it, or see a party member fall. |
| **Talk about my quests** | Now and then a line when you take a quest, finish a step ("That's the last of them.") or hand one in. Say Something may mention the quest you're on ("Only 4 more, then I'm done here."), and Taunt and Say Something know the creatures your quests want ("You're on my list, Defias Trapper."). About 35 well-known quests have their own lines: the Defias Brotherhood, Mankrik's wife, Hidden Enemies, the Green Hills of Stranglethorn, Onyxia's chains, the Scepter of the Shifting Sands and more. Needs **Everyday moments** on. |
| **Show the waiting line** | When a line is waiting for your next key press, a small bubble shows it. Left-click (or your Greet key) says it, right-click skips it, right-drag moves the bubble. |
| **Taunting something off a friend** | When your taunt ability takes a creature off someone in your group, you sometimes name them as you do it. When a groupmate takes a creature off you, you may thank them (said on your next key press). |
| **Where and when** | Lines fit the moment. Monologue reads the time of day from the server clock (morning, day, evening, night) and where you are: the wilds, a cave or building, a town such as Booty Bay or Goldshire, a capital's streets, an inn, a dungeon. Out in the wilds it knows the land too: forest, desert, snow, swamp, jungle, plains, mountains, scorched or blighted country. It also notices when you're mounted, and when you're in your race's homeland. It knows the zone and the named places in it (Goldshire, Sentinel Hill, the Crossroads, Booty Bay, Southshore, Tarren Mill, Light's Hope and over a hundred more), and whose land it is: your own side's, the enemy's, contested, or a neutral town like Gadgetzan. Each has its own lines, so Westfall talks about the Defias and Southshore about Tarren Mill, and on enemy ground your character keeps their voice down. Inside a raid, Say Something has lines for that raid. Your race and class have their own lines for each moment, so a Gnome Rogue and a Tauren Druid in the same inn don't sound alike. Say Something, idle chatter, greetings and friendly ribbing sometimes talk about it ("Long shadows. Watch your step.", "Somebody's singing. Badly."). A line that only fits somewhere else is held back: no "stars are out" in a dungeon, no "Morning" at dusk, no inn talk on city streets, no "Sit by the fire" with no fire about. `/mono context` shows what Monologue thinks the moment is. |
| **Greetings remember** | Monologue remembers when you last greeted each player (90 days, 400 names). A hello can be "Back so soon?" a few hours later, "Haven't seen you in days" after a few days, or "It's been an age" after a month. Strangers may hear "Don't think we've met" (after the first two weeks, once it knows who you've met). Pressing Greet mid-fight gives a quick nod. |
| **Your role** | In a group your lines fit what you do. A healer says "Stay with me, Tara." when someone drops low, a tank says "Get behind me", and a damage dealer calls for the healer. Healers never tell people to get behind them, and tanks never promise heals. Monologue works it out from a tank stance or form, your group role, your character sheet or your talents, or you can set it on My Voice. |
| **Your race and class** | Some race and class pairs have lines of their own on top of the class's: a Dwarf paladin of the Silver Hand, a Darkspear shaman and the loa, a Night Elf druid and Moonglade, a Forsaken priest of the Shadow. They come up in fights, at kills, when you're hurt, in idle chatter, in your homeland and now and then as a battle cry. |
| **Your race's tongue** | Greeting someone of your own race, your character may do it in your race's language (Dwarvish, Gnomish, Darnassian, Gutterspeak, Taurahe, Zandali). With your own kind about, the odd aside goes out in it too. Your own race reads it; everyone else sees garble. A stranger who speaks your tongue may get an answer in it, and hearing a language you don't know may bring a remark. Humans and Orcs only know their faction's language. |
| **Dungeon lore** | Zoning into a Classic dungeon, your character may say a bit of its history, the kind of thing the quest givers and tavern talk would have told them: who's down there and why. Most often on your first couple of runs. Alliance and Horde characters know some of it differently. |
| **Dungeon talk** | When someone in your group says a line about the dungeon, another Monologue user may answer it (many lines have answers written for them), and the first may have the last word. Only one person remarks on the dungeon at a time; the others wait a minute. |
| **Aggro slips** | Pull something off the tank and you may apologise. As the tank, lose one to a groupmate and you may grumble. If your taunt doesn't take, you may say so. Each is said on your next key press. |
| **Answer NPCs who yell** | Now and then your character answers a creature or NPC yelling close by ("Big words, Hogger. Come say them closer."). Never in a boss fight. |
| **Talk with other Monologue users** | When you say a line aloud in a group, another party member who runs Monologue may answer you a moment later, and you may have the last word. Greetings get greeted back and ribbing gets a comeback. Only one person answers each time. `/mono talk` shows the back-and-forth. |
| **Quiet party bubbles** | Off by default. When it's on, the lines your character says on their own (reactions, ability presses, moments) never go to public chat. They show in a bubble on your screen, and on the screens of group members who run Monologue 0.1.8.0 or newer. Greet, Taunt, Say Something, Battle Cry and a picked line still speak aloud. In a boss fight where the game blocks addon messages, only you see them. Right-drag a bubble to move them all. |
| **Show others' bubbles** | Show the quiet bubbles of group members who use them. |
| **Remember used lines** | A line you've said doesn't come back until the others like it have had their turn, even after a reload or logging out. |
| **Right Now** | Live status: is speech on here, when the next line is possible, pull progress, and what your lines could react to. |

The engine also keeps a fixed **45-second "breath"** between any two automatic lines, and never sends more than one automatic `/s`, `/y` or `/e` line every 6 seconds. In a fight it says **at most 2 lines**, each move speaks **once per fight**, and the same mob or player won't get a second pull line for 10 minutes.

### My Voice tab (character builder)

Everything here is saved **per character** and sits on top of your race and class lines.

**Identity & Persona**
- **Persona preset:** the attitude of your combat lines (Eager Rookie, Cynical Mercenary, Grizzled Veteran, Zealous Crusader), or follow *Personality by Level*.
- **Racial Temperament:** three flavours per race (for example Dwarf: *Jovial Tavern-Keep*, *Grumpy Iron-Vet*, *Rune & Stone Scholar*). Each changes greetings and battle cries, and nudges the accent.
- **Reset Customizations**, **Fill Starter Examples**, **Preview My Voice** (prints a sample greeting, line and battle cry in your chat).

**Azeroth Identity**
- **Clan / Lineage:** only your race's clans are listed (for example Bronzebeard, Wildhammer, Dark Iron and Clanless for dwarves; Frostwolf, Warsong and others for orcs). An optional **Custom name** box overrides the display name.
- **Hometown / Origin:** grouped by region (Eastern Kingdoms, Kalimdor & Skies, Horde Homelands, Neutral Ports), or **type your own**. Coming home earns a homecoming line, a fallen home (Gnomeregan, Lordaeron, Stromgarde…) earns a "reclaim it" line, and being far away can make you homesick.
- **Allegiance / Order:** Independent, Scarlet Crusade, Defias Brotherhood, Argent Dawn, Stormwind Crown / SI:7, Explorers' League, Cenarion Circle / Earthen Ring, Steamwheedle Cartel, Bloodsail Buccaneers, Thorium Brotherhood, Horde War-Council. Each brings its own combat lines, greetings and reactions to its enemies (the Scarlet Crusade has opinions about undead).
- **Profession / Trade:** **Auto-Detect** reads your learned professions, or pick one yourself, including *Scribe / Cartographer* and *Sellsword / Caravan Guard*. Trade lines come out in cities, at the repair vendor and in quiet moments.

**Character Builder**
- **Upbringing:** six defining backgrounds (*Survived the Scourge*, *Raised in the Tavern*, *Apprenticed in a Forge*, *Trained by the Watch*, *Grew Up on the Open Road*, *Touched by Magic*).
- **Defining Trait + Secondary Trait:** Tavern-Warm, Oath-Bound, Cynical, Plague-Hardened, Stoic, Hot-Blooded. Both colour your lines. The primary trait sets how you react when a party member is in trouble or a big fight is won.
- **Character Anchors** (free text, all optional):
  - **Oath:** finish "I swore …". Used as `{oath}`.
  - **Nemesis:** a name. Used as `{nemesis}`.
  - **Catchphrase:** a sentence you always say. Used as `{catchphrase}`.
  - **Companion:** a pet or animal friend's name (or just "the bird"). Used as `{companion}`, and your character talks to it now and then after kills, while idle, over loot and when hurt. Handy because companions can't be renamed in game.
    - To mention it only while it's summoned, type `/mono companion learn` and summon it once. Dying or logging in puts it away; summoning it brings it back. `/mono companion` shows whether it's out, and `/mono companion forget` undoes this.
  - Your hometown works the same way as `{hometown}`.
- **Dialect Strength:** **Full Dialect** (your General-tab accent), **Light Flavor** (key word swaps and the odd oath, no respelling), **Clean** (plain spelling; your clan, allegiance and traits still shape *what* you say).

**Mood today**
Grim, Weary, Cheerful or Fierce (or Normal). A share of your greetings, idle chatter, kill lines and low-health lines take on the mood, and Weary or Grim characters speak a little less, Cheerful ones a little more. Same as `/mono mood`.

**Let it drift** leaves it to how the day goes. Dying or a long time without rest makes your character Weary. Resting, eating, a new level or a good find makes them Cheerful. A run of kills or a boss down makes them Fierce. A death in your group, or losing to an enemy player, makes them Grim. It changes at most once every five minutes and wears off in about twenty. `/mono context` shows the mood and why. A mood you pick yourself never changes on its own.

**Role in a group**
Auto (default), Tank, Healer or Damage. Auto works it out from a tank stance or form, your group role, your character sheet, then your talents. The note beside it shows what Monologue thinks right now. Same as `/mono role`.

**Your tongue**
Off, With my own race (default) or Sometimes in public too. Which lines go out in your race's own language. Sometimes also says the odd aside and battle cry in it where anyone can hear the garble. The note beside it says which tongue you speak. Same as `/mono tongue`.

**Cross-Race Stances**
Every race has its own dropdown: default, warm, admiring, playful, wary, gruff or disdainful. It sets how you greet friendly players of that race, and is saved as you pick it.

**Enemy Faction**
- **Taunts:** Off (default), Civil, Rough or Savage. Said when you target an enemy player you have no grudge with yet, and now and then as you open a fight. Savage uses the race nicknames. The other faction sees /say as gibberish; your own side hears every word. Same as `/mono taunts`.
- **Taunt when I charge an enemy player:** Charge or Intercept (Feral Charge for druids) at a player of the other faction always says a taunt. This character only. Same as `/mono chargetaunt on|off`.
- **Race nicknames:** Off, the other faction's races, or every race. Swaps race names in what you type and say (orcs → green skins, night elves → pointies). Same as `/mono nicknames`.

**Your own lines**
- **My Oaths:** short exclamations like "By my blade!", added to your race's own. Now and then one is said before a greeting, a kill line, a low-health line or a battle cry ("By Magni's beard! Another one down."). Never on chat you type.
- **Words Never Translated:** names and words the accent never touches, in any letter case (shared by all your characters), e.g. `battlehammer`. Capitalised names mid-sentence and titles with names ("Lady Jaina") are kept automatically.
- **Word & Phrase Swaps:** "friend → pal, mate, comrade" (separate variants with commas). Words you use to *address* someone follow the pronouns in your own line: "Thanks, friend, she saved us" gives "lass", "he" or "him" gives "lad", and a line with neither gives "mate" or "pal". Who you are targeting is never used.
- **Signature Battle Cries:** added to your Battle Cry pool. Each has a **Preview**.
- **Guild Greeting:** said when you target a guildmate. Use `{target}` for their name.
- Live details work in your own lines too: `{weapon}`, `{spell}`, `{mob}`, `{party}`, `{myhp}` and more (`/mono tokens` lists them).

**Export / Import**
**Export** copies your whole voice as a `MONO1:` string; press Ctrl+C and send it to a friend. They paste it and press **Import**. Anything that doesn't fit their character (a clan from another race, say) is skipped with a note.

### Abilities tab

Saved **per character** (the two checkboxes are for all characters).

**What Kind of Move**
Every spell you cast shows up here. Spells with their own lines (Charge, Rake, Maul...) keep them. Any other spell speaks from a shared pool for its kind, so no class, form or spec is ever silent:

| Kind | When it speaks |
|---|---|
| **Attack** | Can open a fight, like a signature move. Harmful spells get this automatically. |
| **Burst** | A big cooldown: can open a fight and may also speak mid-fight. Your choice only. |
| **Defend · Interrupt · Heal** | May also speak mid-fight now and then. Interrupts and heals are spotted automatically. |
| **Silent** | Never speaks, even a spell that has its own lines. |

Next to each spell, **Every cast / 2nd / 3rd / 5th / 10th** lets a spell you use a lot speak only on every Nth cast. Untick **Spells without their own lines speak for their kind** to go back to signature moves only. The fight limits still apply: two lines a fight, each move once. `/mono map <spell> <kind>` does the same from chat.

**Pacing**
**Quiet in dungeons**: automatic lines a quarter as often in dungeons, and none in raids.

**Quirks**
Your character's own little habits: *when something happens, say one of your lines.* Pick:

| Choice | Options |
|---|---|
| **When** | I equip or loot an item · I enter a place · I target someone or something · someone near me says a word |
| **Matching** | Text to look for: an item's name, type or quality (*shield*, *staff*, *epic*); a zone or subzone (*Duskwood*); a target's name, type, race or class (*Hogger*, *spider*, *undead*); a whole word in /say, /yell or group chat (*beard*). Blank matches anything, except for chat. |
| **Only if** | Always · in combat · out of combat · in a dungeon or raid · at an inn or in a city · my profession is (or isn't) … · my mood is … |
| **How often** | Every time · often · sometimes · rarely |

Then type a line and **Add Line**; more lines with the same choices join the same quirk. `{target}` is your target or whoever spoke, `{item}` the item. Examples: *When I target **spider**, say "Nope. Nope. Not again."* · *When I enter **Duskwood**, say "I hate this forest."* · *When someone says **beard**, say "Leave the beard out of this, {target}."* Each quirk has a cooldown, nothing fires at login, and your own messages never set off a chat quirk. Saved per character and included in **Export**. `/mono quirks` lists them.

**My Lines for a Spell or Moment**
Pick a spell you've cast, an everyday moment (Mining, Merchant, Pet Summon...) or a kind of move, and add your own lines. They join the lines Monologue already has; a spell with none gets yours alone. Tokens like `{target}` and `{zone}` work, and **Export** on My Voice includes them.

### Stories tab

Your character keeps a journal of the road: dungeon runs (who was with you, who fell, who raised you, the bosses, the loot), close calls, rares, new places, level milestones and every world-PvP fight. At a campfire you light, or a while after you sit down at an inn, a small card offers to tell a story from it: 5 to 7 lines in `/s`, one click per line (the button counts down while `/s` needs a moment). A party member with Monologue may answer with a story of their own.

| Control | What it does |
|---|---|
| **Show the story card at campfires and inns** | Turns the card on or off (also `/mono storypopup on\|off`). The keybind and `/mono story` always work. |
| **Your own stories when telling at random** | How often a random story is one you wrote (default 30%). |
| **My Stories** | Your written stories, each with **Tell**, **Edit** and **Delete**. **New story** starts a blank one. |
| **Write a Story** | A title, and one part per line (up to 10 parts of 230 characters). Each part is said on its own click, with your accent. **Preview** shows it in your own chat only. |

The card offers **three stories to choose from**: your last world-PvP fight first (win or lose), then the best journey stories you haven't told lately, and one of your own when you've written some. World-PvP stories remember who you fought (their race, class and level), where, how many of them there were, how close it got and your record against them. `/mono story pvp` tells the last fight; `/mono journal` lists your journal and recent fights.

### Rivals & Friends (roster)

Open it with the **Rivals & Friends** button on the General tab, `/mono roster`, or a **right-click on the minimap button**. It has three tabs:

- **Friends:** players you've marked (`/mono friend`, or right-click their portrait → **Monologue: Add Friend**). Each row shows name, race, note and date added. Click **Edit** to change the note. The **Duo** and **Ally** quick-picks give that friend their own dedicated greetings.
- **Rivals:** enemy players you've fought, with their **tier**, your **K – D** record against them, and where you **last saw** them. Tiers grow with your history: *First Clash → Déjà Vu → Rematch → Vendetta / Dominance → Nemesis*.
  - Lines change with the score: cocky when you're ahead, bitter when you're behind, "let's settle it" when tied.
  - **Pin** a rival to keep them from being cleared out.
  - When you're grouped and spot a sworn enemy, you warn your party ("Keep your guard up…"), at most once every 5 minutes. Party members running Monologue may back you up.
- **Duels:** your **W – L** record and **last zone** against each opponent, kept separate from rivals. Marked friends you've duelled sometimes get teased about the score when you greet them.

---

## Slash commands

All commands start with `/mono` (`/mono help` lists them in game).

**Everyday**

| Command | What it does |
|---|---|
| `/mono` | Open the settings window |
| `/mono lines` · `/mono voice` · `/mono abilities` | Open the Voice Lines, My Voice or Abilities tab |
| `/mono quirks` | List your quirks (and open the Abilities tab) |
| `/mono role <auto\|tank\|healer\|damage>` | Your role in a group. With nothing after it, shows the role and why |
| `/mono roster` | Open Rivals & Friends |
| `/mono toggle` | Turn Monologue on or off |
| `/mono safemode` | Strict Safe-Mode on/off |
| `/mono cry [yell\|say]` | Shout a battle cry now |
| `/mono greet` | Greet your friendly target (or say a waiting line) |
| `/mono talk` | What's been said back and forth with other Monologue users, and why a reply didn't come |
| `/mono say` | Say something that fits the moment (also a button and a keybind) |
| `/mono taunt` | Taunt your target now: an enemy player, a boss, a creature, or (in good fun) someone on your own side. While a dungeon or raid boss is talking before its fight, it answers the boss |
| `/mono taunts <off\|civil\|rough\|savage>` | How mean you are to the other faction |
| `/mono tongue <off\|kin\|sometimes>` | Speaking your race's own tongue. With nothing after it, says which tongue you speak |
| `/mono chargetaunt <on\|off>` | Always taunt when you Charge or Intercept an enemy player |
| `/mono dungeon` | The dungeon you're in, whether it has its own lines, and your runs there |
| `/mono story [title]` | Tell a story, a journey one or one of yours by title (again for each next line) |
| `/mono stories` | List your written stories |
| `/mono storypopup <on\|off>` | The story card at campfires and inns |
| `/mono journal` | Your journal: what you've done on the road |
| `/mono nicknames <off\|enemy\|all>` | Race nicknames in your chat (orcs → green skins) |
| `/mono sendkey <enter\|shift\|ctrl>` | Translate typed chat on Enter, or only on Shift+Enter / Ctrl+Enter |
| `/mono ic` · `/mono ooc` | In character, or out of character (no translation, no automatic lines; the minimap book goes grey). Also a keybind: *Key Bindings → AddOns → Monologue* |
| `/mono keep <word>` · `/mono unkeep <word>` | Add or remove a word that is never translated (`/mono keep` lists them) |
| `/mono mood <grim\|weary\|cheerful\|fierce\|drift\|off>` | How your character feels today, or let it drift with how the day goes |
| `/mono pick` | Choose from three lines for your target or the moment (also a keybind) |
| `/mono bubbles <on\|off>` | Quiet party bubbles: automatic lines only for you and Monologue users in your group |
| `/mono map <spell> <attack\|burst\|defend\|interrupt\|heal\|none\|auto>` | What kind of move a spell is (`/mono map` lists your choices) |
| `/mono test <text>` | Show what a message would turn into (accent and typo fixes), without sending it |
| `/mono say <kind> [chance %]` | A line on demand, for your own macros. Kinds: `idle`, `kill`, `pull`, `hurt`, `interrupt`, `heal`, `defend`, `greet`, `cry`. See the example below. |
| `/mono friend [note]` · `/mono unfriend [name]` · `/mono friends` | Mark, unmark, list friends |
| `/mono rivals` · `/mono duels` | List your rivals or duel records |
| `/mono pin <name>` · `/mono unpin <name>` | Protect a rival from being cleared |
| `/mono button` · `/mono minimap [reset]` | Show/hide the Battle Cry button or minimap button |
| `/mono welcome` · `/mono version` | Show the welcome card or your version |

**Macros:** a `/mono` command in a macro counts as a key press, so the line is said aloud. For example, to say something now and then when you interrupt:

```
/cast Kick
/mono say interrupt 30
```

`30` means a 30% chance. Cooldowns, the 45-second breath and the 2-lines-per-fight limit still apply, so it never spams.

**Tuning**

| Command | What it does |
|---|---|
| `/mono chatty <0-3>` | Reaction chance multiplier |
| `/mono background <local\|queue>` | Background lines: chat only, or said on your next press |
| `/mono crychannel <yell\|say>` | Default battle-cry channel |
| `/mono reload` | Rebuild your voice from the data packs |

**Testing & troubleshooting**

| Command | What it does |
|---|---|
| `/mono bug` | **Bug report window:** copy and paste into Discord |
| `/mono status` | Active layers, growth stage, safe-mode state |
| `/mono debug [on\|off]` | Show why lines are or aren't said |
| `/mono identity` | Your clan, hometown, allegiance, traits, dialect |
| `/mono situations` | What your lines could react to right now |
| `/mono context` | Where and when Monologue thinks you are (time of day, inn, town, wilds, the land, your homeland, indoors, mounted) |
| `/mono tokens` | Live details available right now (`{weapon}`, `{spell}`, …) |
| `/mono party` | Party members who also run Monologue |
| `/mono castchat [retry]` | Places where the game blocked `/s` (retry re-tests them) |
| `/mono probe` | One-time test: can an ability press send `/s` on this client? |
| `/mono hooks` | Typed-chat accent hook status |
| `/mono companion` · `learn` · `forget` | Is your companion out / learn its summon spell / forget it |
| `/mono triggers` · `/mono spellid` | Check class spell IDs / print the ID of every spell you cast |
| `/mono namecheck` | What name each API returns for your target |
| `/mono feat <KEY>` · `/mono feats` | Unlock or list boss feats |

---

## FAQ & troubleshooting

**How do I share my character's voice with a friend?**
`/mono` → **My Voice** → **Export**, then Ctrl+C. Your friend pastes the `MONO1:` string into the same box and presses **Import**. It replaces their custom voice; anything that doesn't fit their character (a clan of another race, say) is skipped and listed.

**The accent is too strong (or too weak).**
**General → Accent strength** sets it everywhere. For your character only, **My Voice → Dialect Strength → Light Flavor** (words only, no respelling) or **Clean** (plain spelling).

**How does Strict Safe-Mode work?**
With it on, nothing automatic is ever said publicly for you. Pull lines, greetings, reactions and party banter appear only in *your* chat window. Your typed chat is still translated, and clicking **Battle Cry** or **Greet** (or `/mono cry`) still speaks, because those are your own explicit actions. Toggle it on the General tab or with `/mono safemode`.

**How do I send a bug report?**
Type **`/mono bug`** (or click **Report Bug** at the top of the `/mono` window), write one line in **What happened?**, click **Select Report**, press **Ctrl+C**, and paste it into Discord. The report includes your settings and the last 15 things Monologue did, even if debug mode was off. It contains no account info.

**Nothing is ever said.**
- Lines are spaced out on purpose. On **Voice Lines**, set *about every* to **1 pull** and *wait at least* to **30 sec** to test.
- Only signature moves speak; try Charge, Execute, Pyroblast, Polymorph…
- Check **Speak in /s when I use abilities** and the place switches.
- Is **Strict Safe-Mode** on? Then lines only show in your own chat.
- Turn on **Debug Mode** and pull: the debug lines say exactly why.

**Lines show in my chat but nobody else sees them.**
That's *Greetings & reactions → only in my chat*, Strict Safe-Mode, or a place where the game blocks chat (some boss fights). The **Right Now** box on Voice Lines tells you which. `/mono castchat retry` re-tests a blocked place.

**"Interface action failed because of an AddOn"**
Send a `/mono bug` report right after. Monologue switches `/s` off for that kind of place by itself; `/mono castchat retry` tries again later.

**The minimap button or window is gone.**
`/mono minimap reset` brings the button back; `/mono` always opens the window. If clicking the button says the core engine didn't load, there was a Lua error at login: type `/console scriptErrors 1`, `/reload`, and send us the error.

**Is this safe to use?**
Monologue only speaks inside your own button presses, never from timers. It never posts to trade, general, LFG or any numbered channel, and never whispers anyone. Party features use quiet addon messages (party, raid and guild only). It never presses, casts or moves anything for you.

Still stuck? Type `/mono bug` and paste the report into Discord, or [open an issue](https://github.com/GandalfTheGrey-k/Monologue/issues/new/choose).
