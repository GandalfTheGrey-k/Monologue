MONOLOGUE  -  version 0.1.8.1 (alpha)
A roleplay voice addon for WoW Forever

Your character talks on their own. They say a line when they pull with a big move (Charge,
Pyroblast, Hammer of Justice), greet friends, call out rivals and react to the world, all in
their race's accent. You can shape who they are on the My Voice tab.

This is an ALPHA build for friends. Things will break. Please report them (see BUG REPORTS).


INSTALLING
----------
1. Close the game.
2. Put the folder "Monologue_v.1" in:
       World of Warcraft\_forever_\Interface\AddOns\
   The folder must be named exactly Monologue_v.1, and Monologue_v.1.toc must sit directly
   inside it (not in a second Monologue_v.1 folder inside the first).
3. Start the game. On the character screen, click AddOns and make sure Monologue is ticked.
   If it says "out of date", tick "Load out of date AddOns".
4. Log in. A welcome card appears after a few seconds. Type /mono to open the settings.


UPDATING
--------
1. Close the game.
2. Delete the old Monologue_v.1 folder from AddOns (your settings are kept: they live in
   the WTF folder, not in the addon folder).
3. Download the newest Monologue_v.1.zip:
       https://github.com/GandalfTheGrey-k/Monologue/releases/latest
4. Extract it into AddOns as in INSTALLING, start the game, and type /mono version.


NEW IN 0.1.8.1
--------------
- The Earthen Ring is its own allegiance now, apart from the Cenarion Circle.

NEW IN 0.1.8.0
--------------
- About 1,900 new lines for zones, named places, famous quests and well-known NPCs.
- Pick from three lines: a keybind or /mono pick shows three, click the one to say.
- Moods that drift with your day, and quiet party bubbles (both optional).
- Lines you've used stay used after a reload or logging out.
- Make a whole character in the simple view: upbringing, trait, clan, hometown, allegiance.
- Every race has its own dropdown for how you treat them.
- Greet and Say Something always have something for strangers. Menu text fits its boxes.

NEW IN 0.1.7.1
--------------
- Boss taunts are real taunts: every boss is insulted with its own lore, and in a fight
  Taunt always uses them.
- Lower and Upper Blackrock Spire are told apart (/mono dungeon shows which half).
- No line speaks for the other faction any more.
- Fixed lines failing in boss fights since the latest game patch.

NEW IN 0.1.7.0
--------------
- Monologue knows where you are: every zone and capital, and over a hundred named places
  (Goldshire, Sentinel Hill, the Crossroads, Booty Bay, Southshore...), have their own
  lines. It knows whose land it is too: at ease at home, wary on enemy roads.
- Talk about your quests: lines when you take, work on and hand in a quest, and for the
  creatures your quests want. 36 well-known quests have their own lines. Voice Lines >
  Talk about my quests.
- Talk to NPCs: Greet, Say Something and Taunt work on friendly NPCs, well-known ones by
  name and anyone else by what they do (innkeepers, guards, flight masters...).
- Raids have their own lines, boss taunts and greetings were rewritten from the lore, and
  bosses and leaders don't repeat themselves.
- Errors are saved for /mono bug.

NEW IN 0.1.6.7
--------------
- Taunt a boss mid-scene: in dungeons and raids, while a boss talks before its fight, the
  Taunt button answers it with lines from its lore and your race, class and faction.
  Every boss in every dungeon and raid has its own taunts.
- Greet and Say Something work on bosses too: greet a boss or remark on it to your group.
- The world's leaders: Bolvar, Magni, Tyrande, Jaina, Thrall, Vol'jin, Cairne, Sylvanas,
  Tirion and more answer to Greet, Say Something and Taunt. Your own leader gets respect
  (and loyal ribbing), the other side's gets the cold shoulder.

NEW IN 0.1.6.6
--------------
- Your race and class together: 45 pairs have their own lines from the lore (a Dwarf
  paladin of the Silver Hand, a Darkspear shaman and the loa, a Forsaken mage who studied
  in Dalaran). Class lines that only fit one race are gone from the shared pools.
- Your race's own tongue: greeting your own race may come out in Dwarvish, Darnassian,
  Zandali and the rest. Only your race can read it. My Voice > Your tongue, or /mono tongue.
- Lines fit your role in a group: healers no longer say "get behind me". My Voice > Role in
  a group, or /mono role.
- You never say your own name as if talking to someone else.
- Accents fit the sentence: whole-remark swaps only where they stand alone, no broken
  swaps or doubled words. A plainer Dwarf voice, closer to the dwarves of the game.
- Greetings fit the hour, no "Mark my words!" before a hello, and fewer stuck line pools.

NEW IN 0.1.6.5
--------------
- Lines fit where you are and when: the time of day, the wilds, a town, a city, an inn,
  indoors, a dungeon, riding, and the land (forest, desert, snow...). Lines that don't
  fit are held back. /mono context shows what Monologue sees.
- Every race and class has its own lines for each moment, and each race for its homeland.
- Dungeon lore: zoning into a Classic dungeon, your character may say a bit of its history.
- Greetings remember when you last met someone.
- Closing oaths ("And that's the truth of it.") go after the line, not before.
- Fix: only one person in a group remarks on entering a dungeon.

NEW IN 0.1.6.4
--------------
- Dungeon conversations: when someone in your group says a line about the dungeon, another
  Monologue user may answer it, and the first may have the last word. Only one person
  remarks on the dungeon at a time.
- About 2,500 new lines across the addon, so lines repeat far less often.
- Companion only when summoned: /mono companion learn, then summon your pet once.
- Fixes: characters with two-word names no longer answer their own lines, and {mob} names
  your target instead of "that thing".

NEW IN 0.1.6.3
--------------
- Pick your story from three on the story card, including your last world-PvP fight
  (/mono story pvp). Journey stories remember who fell, who raised you, how long it took
  and who kept pulling things off you.
- Creature taunts fit what you're fighting (74 kinds) and the moment (it's hitting a
  friend, casting, nearly dead, rare, elite...).
- Taunt something off a friend and you may name them; they may thank you. Pull aggro off
  the tank and you may apologise; lose it as the tank and you may grumble; a resisted
  taunt gets a line too.
- Buddies: character sheets can give particular players their own lines.
- Fixes: quirk {item}, stricter checks on messages from other users, small speed-ups.

NEW IN 0.1.6.2
--------------
- Conversations between Monologue users work much more reliably (answers, last words,
  greeting back, comebacks). /mono talk shows what happened and why.
- Say Something is friendly small talk with your own side; ribbing is the Taunt button
  (gentle on races you're warm toward).

NEW IN 0.1.6.1
--------------
- Say Something: a button (opt-in), keybind and /mono say. One line that fits the moment.
- Friendly ribbing: Taunt a player on your own side for good-natured jabs that fit them
  and the moment. If they run Monologue, they may fire back.
- Stories: the card counts down between lines so every line goes out in /s.
- Group members aren't greeted mid-run any more (only right after they join).

NEW IN 0.1.6
------------
- Every dungeon has its own lines: all 19 Classic 5-mans and the nine new WoW Forever
  dungeons. Entering, fights, named bosses, the last boss, leaving early; by faction,
  race and class. Your runs are remembered. /mono dungeon shows what fired.
- Taunt bosses and creatures with the Taunt button, keybind or /mono taunt.
- Taunt a boss mid-scene: in dungeons and raids, while a boss talks before its fight,
  the Taunt button answers it with lines from its lore and your race, class and faction.
- Greet, Say something and Taunt all work on bosses and on the world's leaders (Bolvar,
  Magni, Tyrande, Thrall, Sylvanas, Cairne and more): pick how you deal with each one.
  Taunt when I charge (My Voice > Enemy Faction): every Charge at an enemy player.
- More about what you're fighting: 20 more kinds of foe, foe pull and kill lines.
- Stories: a journal of your adventures, told as 5-7 line stories at a campfire or
  inn (a card you can turn off), the keybind or /mono story. Write your own on the
  new Stories tab. /mono journal, /mono stories.
- Character sheets come first; engineering gadgets talk; fewer repeats.


NEW IN 0.1.5.1
--------------
- A simple view: /mono opens one page with just the essentials. Show all options for the
  full menu; Simple view on the General tab to come back. Same settings either way.
- Quirks (Abilities tab): "when I equip a shield / enter Duskwood / target a spider /
  someone says 'beard', say one of my lines", with optional conditions. /mono quirks.
- Companion (My Voice): your pet's name; your character talks to it now and then.


NEW IN 0.1.5
------------
- Every class sounds like itself: seven classes rewritten, no lines shared between classes,
  and signature moves (Polymorph, Fear, Kick, Vanish, Hammer of Justice...) have their own lines.
- No more characters talking about themselves in the third person.
- Talking with other Monologue users: greetings back, back-and-forth banter, level-ups, loot,
  thanks after a resurrection, duel talk, and answers shaped by who they are to you.
  No more greeting the same group member over and over.
- Far fewer repeated lines: about 2,400 new lines, smarter line picking, and a memory of
  your last 40 lines that survives a relog.


NEW IN 0.1.4.5
--------------
- Taunts for the other faction (My Voice > Enemy Faction, /mono taunts): Off (default),
  Civil, Rough or Savage (race nicknames to their face).
- Taunt button (Voice Lines tab), keybind and /mono taunt: taunt your enemy target now.
- Race nicknames in your chat (/mono nicknames): orcs -> green skins, trolls -> tusk
  suckers, tauren -> grass munchers, undead -> bone backs, night elves -> pointies,
  humans -> pinkskins, dwarves -> stumpies, gnomes -> ankle biters, Skyborne -> feather
  dusters.
- Translate only on Shift+Enter or Ctrl+Enter if you like (General tab, /mono sendkey);
  plain Enter then sends your message as typed.


NEW IN 0.1.4.1
--------------
- Druid lines rewritten: calmer, more specific, fewer shouted lines.
- Druids get their own lines against enemy players, elites, rares and in groups
  (Moonfire, Wrath, Rake, Maul; Feral Charge, Entangling Roots and Bash against players).


NEW IN 0.1.4
------------
- New Abilities tab: spells without their own lines speak for their kind (Attack, Burst,
  Defend, Interrupt, Heal), sorted automatically. Change a spell's kind or make it Silent
  there or with /mono map. Every Nth cast, quiet in dungeons, and your own lines for any
  spell or everyday moment (they travel with Export).
- Druids: bear and cat lines (Maul, Growl, Demoralizing Roar, Bash, Feral Charge, Faerie
  Fire (Feral), Pounce, Ravage).
- More everyday moments: flight masters, trainers, merchants, mailboxes, quest hand-ins,
  profession windows, gathering, fishing, full bags, running out of air, a long fall,
  your pet (lines for each warlock demon).
- Answer NPCs who yell nearby. Party banter between Monologue users in a group.
- Mood today: Grim, Weary, Cheerful or Fierce (My Voice tab, /mono mood).
- A bubble shows the line waiting for your next key press; click it to say it.
- /mono say <kind> [chance] for your own macros. Start a message with !! to skip the accent.
- Typo fixes (General tab, off by default), including one-letter slips. /mono test <text>.


NEW IN 0.1.3
------------
- Oaths replace the old openers and closers: now and then a short oath ("Gol'kosh!") before a
  greeting, kill line, low-health line or battle cry. Never on chat you type. Your old
  custom openers and closers carry over as My Oaths.
- Preview above the chat box while you type (General tab). What you see is what is sent.
- Words Never Translated (My Voice tab, /mono keep <word>). Titles stay with names.
- In / out of character: keybind, /mono ic, /mono ooc. The minimap book goes grey when out.
- "lad / lass" follows the pronouns in your own line, never your target.
- In a fight: at most 2 lines, each move once, no repeat pull line for the same mob (10 min).
- Everyday moments: eating, mounting, walking into an inn or city, a party member falling.
- Speech effects: slurred when drunk, shaky when badly hurt (General tab).
- Guild greeting works in any guild. Real Dwarf battle cries.


QUICK START
-----------
- Just play. Every few pulls, a signature move says a line in /s. Ordinary attacks (Heroic
  Strike, Fireball spam...) stay quiet.
- /mono opens the settings. It has four tabs:
    General      accent strength, chat preview, send key, speech effects, typo fixes, Strict Safe-Mode,
                 debug
    Voice Lines  where and how often you speak (sliders), the Battle Cry, Greet and Taunt buttons,
                 everyday moments, the waiting-line bubble, NPC yells, party banter
    My Voice     your character: personality, clan, hometown, allegiance, upbringing,
                 traits, oath / nemesis / catchphrase / companion, mood, taunts and race nicknames,
                 My Oaths, words never translated, your own lines and word swaps
    Abilities    what kind of move each spell is (Attack, Burst, Defend, Interrupt, Heal,
                 Silent; every Nth cast), quiet in dungeons, and your own lines for any
                 spell or everyday moment, and quirks: "when I equip a shield / enter
                 Duskwood / target a spider / someone says 'beard', say one of my lines"
- Start a chat message with !! to send it exactly as typed (no accent).
- Quick picks worth trying first (My Voice tab):
    Persona preset, Racial Temperament, Clan / Lineage, Hometown, Allegiance / Order,
    Upbringing, Defining Trait, Dialect Strength (Full / Light Flavor / Clean)
- Rivals & Friends (button on the General tab): mark friends and see your rival ledger.
  Right-click a player's portrait for "Monologue: Add Friend". The Ally and Duo quick-picks
  give them their own greetings.


SLASH COMMANDS
--------------
  /mono              open the settings (the simple view first; Show all options for the rest)
  /mono simple | full   switch between the simple one-page menu and all options
  /mono bug          make a bug report to copy into Discord
  /mono safemode     Strict Safe-Mode on/off (see below)
  /mono help         every command
  /mono identity     show your clan, hometown, allegiance, traits
  /mono situations   what your lines could react to right now (target, mana, night...)
  /mono party        party members who also run Monologue
  /mono greet        greet your target (or say a waiting line)
  /mono taunt        taunt your enemy player target
  /mono taunts <off|civil|rough|savage>   how mean you are to the other faction
  /mono chargetaunt <on|off>   always taunt when you Charge an enemy player
  /mono dungeon      the dungeon you're in and whether it has its own lines
  /mono story [title]  tell a story (again for the next line)
  /mono stories      your written stories (Stories tab)
  /mono storypopup on|off   the story card at campfires and inns
  /mono journal      what you've done on the road
  /mono nicknames <off|enemy|all>   race nicknames in your chat
  /mono sendkey <enter|shift|ctrl>  translate on Enter, or only on Shift/Ctrl+Enter
  /mono ic | ooc     in character / out of character (also a keybind)
  /mono keep <word>  a word that is never translated (/mono unkeep removes it)
  /mono mood <grim|weary|cheerful|fierce|drift|off>   how your character feels today
                     (drift: it follows how the day goes)
  /mono pick         choose from three lines for your target or the moment (also a keybind)
  /mono bubbles <on|off>   automatic lines only for you and Monologue users in your group
  /mono say <kind> [chance]   a line on demand, for macros, e.g. "/mono say interrupt 30"
                     (idle, kill, pull, hurt, interrupt, heal, defend, greet, cry)
  /mono map <spell> <kind>   what kind of move a spell is (attack, burst, defend,
                     interrupt, heal, none, auto); /mono map lists your choices
  /mono test <text>  show what a message would turn into, without sending it
  /mono cry          battle cry
  No buttons? Greet, Battle Cry and Taunt are also keybinds: Key Bindings > AddOns > Monologue.
  /mono debug        show [Monologue Debug] lines in chat
  /mono version      your version


HOW IT STAYS SAFE
-----------------
- The game only allows /s from a real key press. Monologue only speaks inside your own ability
  presses and clicks, never from timers or background events.
- At most one automated /s, /y or /e line every 6 seconds. Faster lines only show in your chat.
- It never posts to trade, general, LFG or any numbered channel, and never whispers anyone.
- Party banter uses quiet addon messages (party, raid and guild only, at most one every
  10 seconds). Other players without Monologue never see them.
- It doesn't press, cast or move anything for you. It only listens.
- Strict Safe-Mode (General tab, or /mono safemode): every automated line shows ONLY in your
  own chat window. Typed chat is still translated into your accent, and the Battle Cry and
  Greet buttons still speak. Turn it on if you want to test with zero public chatter.


BUG REPORTS
-----------
1. Type /mono bug (or click "Report Bug" at the top of the /mono window).
2. Write one line in "What happened?", e.g. "Charged a mob, nothing was said".
3. Click "Select Report", press Ctrl+C, and paste it into our Discord.
The report includes your settings and the last few things Monologue did, so it helps even
if you weren't in debug mode. It contains no account info, only your character's race,
class, level and zone.


TROUBLESHOOTING
---------------
"Nothing is ever said"
  - Lines are spaced out on purpose. On the Voice Lines tab, set "about every N pulls" to 1
    and "wait at least" to 30 sec to test.
  - Only signature moves speak. Try Charge, Execute, Pyroblast, Polymorph, Hammer of Justice...
  - Check "Speak in /s when I use abilities" and the place switches on the Voice Lines tab.
  - Strict Safe-Mode on? Lines then only show in your own chat.
  - /mono debug, then pull: the debug lines say exactly why a line was or wasn't said.

"Lines show in my chat but nobody else sees them"
  - That's local mode, Strict Safe-Mode, or a place where the game blocks chat (some boss
    fights). The Voice Lines tab's "Right Now" box says which. /mono castchat retry re-tests
    a place that was blocked.

"Interface action failed because of an AddOn"
  - Please send a /mono bug report right after it happens. Monologue switches /s off for
    that kind of place by itself; /mono castchat retry tries again later.

"The accent is too much / too little"
  - General tab: Accent strength. My Voice tab: Dialect Strength (Light Flavor or Clean).

"The window or minimap button is gone"
  - /mono minimap reset brings the minimap button back. /mono always opens the window.

"Lua error popup"
  - Copy it into Discord along with /mono bug. Monologue keeps the last 3 of its own errors
    in the report.

Thanks for testing!

LICENSE
-------
Monologue is free software under the MIT license (see LICENSE). World of Warcraft belongs
to Blizzard Entertainment; Monologue is a fan-made addon, not made or endorsed by Blizzard.
Source, guides and releases: https://github.com/GandalfTheGrey-k/Monologue
