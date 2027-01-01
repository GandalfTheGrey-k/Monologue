# Changelog

Every release of Monologue, newest first. Downloads are on the [Releases page](https://github.com/GandalfTheGrey-k/Monologue/releases).

## [Unreleased]

## [0.1.8.1] - 2027-01-01

- **New allegiance: the Earthen Ring,** with its own lines about the elements and the spirits, for fights, greetings, quiet moments, and elementals, the Twilight's Hammer, demons and naga.
- "Cenarion Circle / Earthen Ring" is now just "Cenarion Circle": they're two separate groups. If you'd picked it, you still have it.

## [0.1.8.0] - 2027-01-01

- **Far more to say about places, quests and people.** About 1,900 new lines. Every zone and capital now has at least 12 lines for Say Something and 6 greetings, and every named place at least 6. The 36 famous quests have at least 6 lines while you're on them and 4 each for taking them and handing them in, and the well-known NPCs at least 6 per button from their own side. Lines for one faction, race or class come in threes at least.
- **Pick from three lines.** A new keybind (Key Bindings > AddOns > Monologue) and `/mono pick` open a small window with three lines for your target or the moment: a greeting, a remark and a taunt where they fit. Click one to say exactly that line, or ask for three others.
- **Moods that drift.** "Let it drift" is a new choice for Mood today (also `/mono mood drift`). Deaths and a long road make your character weary, rest, food, a level or a good find cheer them up, a run of kills or a boss makes them fierce, and losing someone in your group or a fight with an enemy player makes them grim. It wears off in about twenty minutes. A mood you pick yourself stays as you set it. 80 new mood lines.
- **Quiet party bubbles.** Optional, off by default (Voice Lines tab, `/mono bubbles on`). Lines your character says on their own never go to public chat: they show in a bubble on your screen, and on the screens of group members who run this version. The buttons still speak aloud. You can hide other people's bubbles.
- **No repeats after a reload.** Monologue now remembers which lines you've used across reloads and logging out, so a line doesn't come back until the others like it have had their turn.
- **Fixed: quests you'd finished.** With a quest's objectives done, Say Something could still ask where the last wolf was. It now moves on to a quest with work left, or talks about handing it in.
- **Fixed: lines for taking a quest** never used the ones written for hunting, gathering or exploring.
- **Fixed: ability lines switched off for good.** If the game once refused a line in a kind of place, such as boss fights, ability lines stayed off there. Each game update now earns those places another try.
- **Fixed: raids during restricted fights.** When the game kept the raid's name secret, Monologue forgot which raid you were in. It now goes by the zone. A duel request with a secret name no longer causes an error.
- **Fixed: loading screens.** Leaving in the middle of a boss fight could leave Monologue thinking it was still going, and a fall could carry over into the next place.
- **Bug reports** now include errors from every part of Monologue, and no longer list old ones from earlier versions. Messages for a group you've left are dropped.
- **Fixed: Greet and Say Something on a stranger.** On a friendly player you hadn't marked as a friend, set a stance toward or greeted before, Greet often had nothing to say and printed "No greeting lines fit". Say Something greets first, so it failed the same way. There are now greetings for someone you don't know yet, with lines for their race and for your own kin. Your character sheet's own greetings still come first. Pressing Greet again on someone you just greeted now gives a word of small talk instead of "You greeted them a moment ago."
- **Make a character in the simple view.** It now has Your Story: upbringing, defining trait, clan, hometown and allegiance. "Follow Growth Arc" reads "None (just my race and class)" there unless you've set personalities by level. Brand-new players start with the Greet and Say Something buttons on.
- **Race stances in one list.** Cross-Race Stances on My Voice now shows every race with its own dropdown. Your choice is saved as you pick it, with no Add / Set button.
- **Fixed: menu text outside its boxes.** The window is a little wider, buttons grow to fit their words, and the status text on General and Voice Lines stays inside the window. Long story titles, names and notes end in "..." instead of running over their neighbours. A mood picked in the simple view now shows on My Voice too.

## [0.1.7.1] - 2026-12-28

- **Boss taunts are real taunts now.** Every boss's own taunts were rewritten as insults aimed at it, drawn from its lore: VanCleef hears about the farmers he robbed, Mograine about the father he murdered, Rend that he's a dragon's doorman. In a boss fight, Taunt now always uses these lines instead of the plain shared ones ("Big for nothing.").
- **Fixed: lines failing in restricted moments.** Since the latest game patch, the game sometimes keeps a few answers secret (whether you're away, whether a creature is targeting you) in moments like boss fights. Monologue tripped over them, and lines and ability-press reactions failed. Every such answer is now read as "unknown" instead.
- **No more speaking for the other side.** A few lines that either faction could say spoke for one side: a Dwarf could tell Rend "Thrall sends his regards.", and a Horde player could tell Thermaplugg that Mekkatorque sends his. Those now fit whoever says them, and the last mentions of the Lich King are gone.
- **Lower and Upper Blackrock Spire are told apart.** The game gives both the same name, so lines about Rend's arena and the dragon eggs could come up in the lower halls, and spider and ogre lines in the upper. Monologue now works out which half you're in from the hall you're in and the bosses you target or kill. Each half has its own lines and its own last boss (Wyrmthalak below, Drakkisath above), and going on to the Upper Spire after the Lower counts as a new run. `/mono dungeon` shows which half it thinks you're in.

## [0.1.7.0] - 2026-12-24

- **Bosses and leaders don't repeat themselves.** Taunt, Greet and Say Something on a boss or a leader now go through every line that fits you (the boss's own, your race's, your class's, your faction's) before any comes round again. Before, a race or class with only a line or two for that boss heard it nearly every third press.
  - **More to say:** every boss has 3 more greetings and 3 more remarks, every leader 3 more of each for each side, and the shared boss greetings and remarks have 6 more each.
- **Boss taunts rewritten.** Every boss's taunts are new, about 1,600 lines, each tied to its lore or its fight: who sent you (Nara Wildmane for the Fang lords, Neeru Fireblade for Taragaman, Eva Sarkhoff for Krastinov), who it betrayed, and what it does (Ossirian's crystals, Viscidus freezing, Mandokir's raptor). Lines that only repeated a boss's title, stock jabs and puns are gone, and a few lore mistakes were fixed. The four Fang lords in Wailing Caverns no longer share their taunts.
- **Boss greetings rewritten too.** About 500 greetings that only named a boss's title ("Gyth. Rend's dragon.") now say something to it: who sent you, what it guards, what it did.
- **Raids have their own place.** Inside a raid, Say Something and greetings have raid lines ("Wait for the call. Nobody pulls early.") where before they had nothing for the place.
- **Monologue knows where you are.** Every zone and capital has its own lines, and so do over a hundred named places in them (Goldshire, Sentinel Hill, the Crossroads, Booty Bay, Southshore, Tarren Mill, Light's Hope...). They come up in idle lines, Say Something and greetings. It also knows whose land you're on: at ease on your own side's roads, wary on the enemy's ("Keep your voice down. This is their road."), watchful on contested ground, and careful with your purse in a goblin town. A line saying you're safe isn't said on enemy or contested ground. About 1,000 new lines. `/mono context` shows the zone, the place and whose land it is.
- **Talk about your quests.** Taking a quest, finishing a step and handing one in can each bring a line. Say Something may talk about the quest you're on ("Only 4 more, then I'm done here."), and Taunt and Say Something know the creatures your quests want. About 35 well-known quests have their own lines: the Defias Brotherhood, Mankrik's wife, Hidden Enemies, the Green Hills of Stranglethorn, Onyxia's chains on both sides, the Molten Core and Blackwing Lair attunements, the Scepter of the Shifting Sands, Tirion Fordring's chain and more. Turn it off with **Talk about my quests** on the Voice Lines tab.
- **Talk to NPCs.** Greet, Say Something and Taunt work on friendly NPCs. Fifteen well-known ones have their own lines (Gryan Stoutmantle, Marshal Dughan, Lord Grayson Shadowbreaker, Mathias Shaw, Mankrik, Neeru Fireblade, Rexxar, Hemet Nesingwary, Itharius, Duke Hydraxis, Lord Maxwell Tyrosus and more), and anyone else answers by what they do: innkeepers, flight masters, trainers, merchants, guards, bankers, auctioneers, stable masters, battlemasters and your quest givers. Before, Greet on an NPC said "Target a friendly player".
- **Raids have their own lines.** Zoning into Molten Core, Onyxia's Lair, Blackwing Lair, Zul'Gurub or either Ahn'Qiraj or Naxxramas can bring a line, and Say Something inside has lines for that raid and for who you are.
- **Errors are kept.** When something inside Monologue fails, it's noted and the last five are saved with your settings, so `/mono bug` can show them after a reload. Before, most were silently dropped.
- **Room to grow.** Internal settings moved out of the main file, which was close to a limit in the game's Lua that would have stopped the addon loading.

## [0.1.6.7] - 2026-12-18

- **Taunt a boss mid-scene.** In dungeons and raids, while a boss talks before its fight (VanCleef on his ship, Rend on his drake, Majordomo calling up Ragnaros, Nefarius on his balcony), the Taunt button answers it, whoever you have targeted. The line comes from the boss's lore and from who you are: a Dwarf has words for Thaurissan, a Troll for Hakkar, a Night Elf for Eranikus, an Orc for Rend, a Forsaken for Kel'Thuzad. Targeting a boss before the pull works too.
  - **Every boss has its own lines:** all of them, in every Classic and Forever dungeon and every raid from Molten Core to Naxxramas, from Cookie and Sneed to Patchwerk and Sapphiron. About 1,200 new lines.
  - **In the fight too:** these lines now mix into the Taunt button's boss taunts, and raid bosses are recognised for the first time.
  - **Your own voice:** every race and class also has its own taunts for any boss, mixed in with the boss's.
- **Greet and talk to bosses.** Greet and Say Something work on bosses too, not just Taunt: target one (or press while it talks before its fight) and greet it or remark on it to your group, from its lore. Every boss has its own lines. About 1,700 new lines.
- **The world's leaders.** Target Bolvar, Anduin, Lady Prestor, Magni, Mekkatorque, Tyrande, Fandral, Jaina, Thrall, Vol'jin, Cairne, Baine, Magatha, Hamuul, Sylvanas, Varimathras, Eitrigg, Tirion Fordring, Baron Revilgaz or Gazlowe and press Greet, Say Something or Taunt.
  - **Your own side or theirs:** your own leader gets respect, and a Taunt at them is loyal ribbing ("Warchief, your armor's getting a bit tight around the middle."). The other side's leader gets a cold greeting and real insults.
  - **Who you are:** a Gnome thanks Magni for taking in Gnomeregan's people, a Forsaken bows to the Dark Lady who freed them, a Human reminds Thrall of Durnholde, a Paladin tells Eitrigg that Tirion still speaks of him. About 580 new lines.

## [0.1.6.6] - 2026-12-13

- **Greetings fit the hour.** Your accent no longer turns "Hello" into "Good day" after dark, and "Good day, ..." lines wait for daytime. Accent words and oaths that name a time of day are only used when it fits.
- **No "Mark my words!" before a hello.** Oaths that back up a claim ("Mark my words!", "I swear it!", "Trust me!") aren't put in front of greetings any more.
- **Lines fit your role in a group.** Healers no longer tell people to get behind them, tanks don't promise heals, and healers don't shout for a healer. Monologue works out whether you're tanking, healing or dealing damage (a tank stance or form, your group role, your character sheet, then your talents). In a group, tanks, healers and damage dealers each have their own lines when someone drops low, in a fight, at a kill and when they're hurt themselves. Set it yourself on My Voice (**Role in a group**) or with `/mono role`.
- **You never talk to yourself by name.** With yourself targeted (healers do it all the time), a line meant for someone else could come out with your own name in it ("Stay with me, Fanci." said by Fanci). Those lines are now held back, and so is any line about a friend that would turn out to be you.
- **Your race's own tongue.** A Dwarf greeting another Dwarf may do it in Dwarvish, and Tauren, Trolls, Night Elves, Gnomes, the Forsaken and the Skyborne the same in theirs. Your own race reads it; everyone else sees the game's garble. With someone of your race about, the odd aside in your tongue, the things you'd only say among your own ("Don't tell the elves, but their wine tastes like grape juice."). A stranger who speaks your tongue may get an answer in it. Lines in your tongue have no accent, since the accent is how you sound in Common. About 270 new lines.
  - **Hearing other tongues:** any character may remark on a language they don't know ("Dwarvish. Sounds like someone's arguing over ale.", "Orcish. Close. Hands on weapons."). Not often, and not about the same tongue twice in a while.
  - **Your choice:** My Voice > **Your tongue**: Off, With my own race (the default), or Sometimes in public too (also the odd aside and battle cry where others can see the garble). Same as `/mono tongue`, which also tells you which tongue you speak. Humans and Orcs only speak their faction's language, so for them it's just the remarks.
- **Accents that fit the sentence.** Swaps that are a whole remark on their own (hello, thanks, yes, good job, watch out, I don't know, good morning...) now only happen where they stand alone: "Thanks!" becomes "Much obliged!", but "thanks for the help" stays as typed. No more "The spirits are silent what that means" or "no my thanks".
  - **Fixed swaps that broke a sentence:** "my friends" no longer becomes "my the clan", "to the death" no longer "to the the grave", "in danger" no longer "in a threat", "hurry up" no longer "walk with purpose up", and no more doubled words ("starlit starlit night").
  - **Names stay as written at the start of a sentence too:** "Thunder Bluff" and "Eldre'Thalas" no longer get a Troll accent.
  - **"The Dwarves are welcome"**, not "The Dwarf are welcome": race names in greetings are plural when they mean the whole people.
- **A plainer Dwarf voice, closer to the dwarves of the game.** Aye, lad and lass, ye and yer, me for my, wee, nae, dinnae and cannae, ale and Thunderbrew, "Och!" and "Fer Khaz Modan!". The heavy Scots words are gone (braw, ken, auld, frae, hame, tae), along with swaps that didn't fit ("home" turning into "hearth", "gold" into "bullion", "tired" into "knackered").
- **Your race and class together.** A Dwarf paladin talks of the Silver Hand and the Hall of Mysteries, a Darkspear shaman of the loa and Sen'jin, a Forsaken mage of the Dalaran they studied in before they died, an Orc warlock of the Shadow Council's shame. 45 race and class pairs have their own fight, kill, low-health and idle lines, battle cries and homeland lines. About 600 new lines. Skyborne mages of the High Order and Windshaper shamans each sound like their own side.
  - **Class lines that only fit one race are gone from the shared pools.** A Tauren paladin no longer shouts "For the Silver Hand!", an Orc shaman no longer prays to the Earth Mother, and a Troll mage no longer studied in Dalaran. Those lines now go to the races they belong to.
  - **More lore in race lines:** Human, Night Elf, Orc, Tauren, Troll and Forsaken greetings and duel lines now mention their own places and people (the Lion's Pride, the Sentinels, the Valley of Honor, Bloodhoof Village, the Echo Isles).
  - **Within the timeline:** Troll lines no longer name Bwonsamdi, who belongs to a later age. The spirits and the loa take his place.
- **Fewer stuck line pools.** A pool whose last few lines didn't fit the moment could go quiet until the next reload. It now shuffles a fresh deck.

## [0.1.6.5] - 2026-12-07

- **Lines fit where you are and when.** Monologue reads the time of day (morning, day, evening, night, by the server clock) and the place: the wilds, a cave or building, a town, a capital's streets, an inn, a dungeon. It also notices when you're mounted. `/mono context` shows what it sees.
  - **New lines for the moment:** about 570, for each time of day and each place, for the land you're in (forest, desert, snow, swamp, jungle, plains, mountains, scorched or blighted country), for riding, and for friendly ribbing and small talk in the morning, the evening, a town, the wilds, indoors and on a mount. Say Something and idle chatter sometimes use them.
  - **In your own voice:** about 860 more for every race and class. Each race has its own lines for each time of day, each place and each land, and for its homeland (a Dwarf in Ironforge is home; a Dwarf in Tanaris grumbles that you can't mine sand). Each class has its own for each time of day and place. They mix, so a Troll Warlock in the Barrens at dusk hears Troll lines about the open grass, Warlock lines about the wilds and the shared ones.
  - **Lines that don't fit are held back:** no "stars are out" in a dungeon or a cave, no "Morning" at dusk, no inn talk on city streets, no "Sit by the fire" with no fire about, no "{mob}" line with no creature around. This covers character sheets too.
  - **Towns and inns:** Booty Bay, Gadgetzan, Ratchet, Everlook, Goldshire and other towns count as towns, not inns. A capital's streets are the city; its inn is an inn. Walking into a city no longer says an inn line, and stories at an inn don't start on city streets.
  - **Night:** fight lines about the night stay outdoors.
- **Greetings remember.** Monologue keeps when you last greeted each player (90 days, 400 names). A hello can be about the time apart ("Back so soon?", "Haven't seen you in days", "It's been an age"), the place or the time of day, and a stranger may hear "Don't think we've met". Pressing Greet mid-fight gives a quick nod.
- **Dungeon lore on the way in.** Zoning into a Classic dungeon can bring a bit of its history: "So this is where VanCleef's been hiding.", "Arugal summoned the worgen to fight the Scourge. It didn't go to plan.", "The Barovs gave Caer Darrow to the Scourge." About half your entry lines on your first two runs, then less often. Alliance and Horde each know some of it their own way (Gryan Stoutmantle wants proof VanCleef's dead; a Horde player couldn't care less). 165 lines across all 19 Classic dungeons. `/mono dungeon` counts them.
- **One entry line per group.** When the group zones in together, only one person remarks on it, as intended. Before, everyone's entry line could go off at once.
- **Closing oaths go at the end.** A My Voice oath that wraps up a point ("And that's the truth of it.", "So I say.") is now said after the line, not before it. It's never added to a greeting or a question.

## [0.1.6.4] - 2026-12-04

- **Dungeon conversations.** When someone in your group says a line about the dungeon, another Monologue user may answer it, and the first may have the last word. 140 lines across all 28 dungeons have answers written for them ("That wail again. Makes my teeth itch." / "It's the dreamer. He doesn't sleep well."), and every other dungeon line has answers that fit (entering, inside, a boss down, the end). Answers can come mid-fight, said on your next key press. Buddies can answer a friend's dungeon lines with `Answer.Dungeon`.
- **Much more to say.** About 2,500 new lines, so you hear the same thing far less often:
  - Every kind of creature has 12 kill lines (was 6).
  - Party banter answers and last words, mood, oath, nemesis, catchphrase and companion lines have 12 each.
  - Every trait, upbringing, allegiance and profession has at least 8 lines of each kind.
  - Emote replies and greetings by race and stance have 8 each, and greetings for a particular race have 6.
  - Every named dungeon boss has at least 6 pull lines; many had only 1.
  - More player taunts, friendly ribbing, PvP story pieces, guild greetings and duel banter.
  Some older lines were reworded so fewer of them shout ("!") or open with a name.
- **More variety in dungeons.** 32 new dungeon lines, and fewer lines in each dungeon start the same way ("Mind the...").
- **One dungeon remark at a time.** When someone in the group says a line about the dungeon, everyone else's dungeon lines of that kind (about the place, a boss, entering, finishing) wait a minute, so the whole group no longer remarks on the same wail at once.
- **Fixes.**
  - Characters with several-word names ("Tara Page") no longer answer their own lines ("Anything good, Tara Page?").
  - `{mob}` names the creature you're targeting instead of "that thing" when a line is said in the background.
- **Companion only when summoned.** Type `/mono companion learn` and summon your pet once. From then on she's only mentioned while she's out: dying or logging in puts her away, and summoning her brings her back. Lines that name her (`{companion}`, her name, or the last word of it, like "bird") are kept back while she's away, and a sheet can list more words in `CompanionWords`. A hunter's or warlock's pet with the companion's name follows that pet. Without learning a summon, nothing changes.

## [0.1.6.3] - 2026-12-04

- **Pick your story.** The story card offers three stories to choose from: your last world-PvP fight always first (win or lose), then journey stories you haven't told lately, and one of your own.
- **World-PvP stories.** Every world-PvP fight is remembered: who it was (race, class, level), where, how many of them, how close it got, and your record against them. It's told as a 5-7 line story, with lines for each enemy class, being outnumbered, level gaps, revenge and long-running rivals. `/mono story pvp` tells the last one.
- **More detailed journey stories.** Runs remember who went down and to what, who raised you, and how long it took, and every part of a story has more variety.
- When you answer someone's story, your opener is its own line.
- **Creature taunts that fit.** Taunting a creature now knows far more kinds: bandits, goblins, gnomes, Grimtotem, Dalaran mages, kodos, thunder lizards, basilisks, hydras, yetis, silithid, oozes, plants, skeletons, ghouls, ghosts, imps, felhounds, voidwalkers, infernals, fire, water, earth and air elementals, and any other humanoid. Every kind has twice as many taunts. About half the time the taunt is about the moment instead: it's hitting a friend (named), casting, nearly dead, you're badly hurt, it's rare, elite, far above or below you, a caster, the tenth one you've pulled, hasn't seen you yet, or killed you last time. Character sheets can add their own (`FoeLines.Context`).
- **Taunting something off a friend.** When your Taunt, Growl, Mocking Blow or challenging shout/roar takes a creature off someone in your group, you may name them as you do it ("Leave Fanci alone. Look at me."). If they run Monologue they hear about it and thank you on their next key press. Even without that, when a creature that was hitting you moves to a groupmate (they taunted it or won it back), you may thank them. Buddies can have their own `Rescue` and `Rescued` lines.
- **Aggro moments.** Pull something off the tank mid-fight and you may apologise ("Sorry. Sorry. Get it off me."). Tank and lose one to a groupmate and you may grumble ("Oi. That one's mine."). If your taunt doesn't take and the creature stays on your friend, you may say so, and they aren't thanked for a rescue that didn't happen. Rescues go into your journey stories ("Carl pulled three beasts off me"). Buddies can have their own `Pulled`, `Lost` and `Resisted` lines.
- **Fixes.**
  - Winning aggro back by damage now counts, and tanks (bears, Righteous Fury) no longer thank the DPS who pulled aggro off them.
  - A quirk's `{item}` now names its item.
  - A PvP fight you've just told is no longer offered first.
  - Long story titles are clipped cleanly.
  - A line refused for having no group no longer uses up the cooldown.
  - Messages from other Monologue users are checked more strictly.
  - A few small speed-ups: party health, spell names and story tokens.
- **Buddies.** A character sheet can give particular players their own lines: greetings, ribbing, small talk, answers, last words, comebacks, thanks, and lines when they fall, when you're hurt and they're healing you, when you pull and when you win together. Two friends with sheets for each other trade lines back and forth. See [character sheets](docs/CHARACTER_SHEETS.md#buddies-lines-for-a-particular-friend).

## [0.1.6.2] - 2026-12-01

- **Conversations work.** Back-and-forth between Monologue users (answers, the last word, greeting back, comebacks) is much more reliable: messages between your addons arrive in seconds, replies wait up to 30 seconds for your next key press and aren't pushed out by other lines, and the last word is no longer blocked. `/mono talk` shows what was said back and forth, and why a reply didn't come.
- **Say Something is always friendly to your own side.** Once you've met someone, it's friendly small talk that fits the moment. Ribbing is only the Taunt button, and on a race you're Warm or Admiring toward it's gentle teasing.

## [0.1.6.1] - 2026-11-29

- **Say Something.** A new button (opt-in on the Voice Lines tab or the simple page), keybind and `/mono say`: one line that fits right now. Badly hurt, a boss, something you just killed, what you're fighting, a friend (a hello, then friendly small talk), an enemy player (a taunt), the dungeon you're in, swimming, drunk or night, or your own idle voice. It counts down when /s needs a moment, so the line always goes out aloud.
- **Rib your friends.** The Taunt button, keybind and `/mono taunt` on a player of your own side gives them some good-natured ribbing, picked for the moment: their race and class, your two races together (a dwarf ribbing a gnome), whether they're your friend, in your group or guild, far above or below your level, AFK, hurt or dead, and where you are (an inn, a city, a dungeon, at night). If they run Monologue, they may fire a comeback, often aimed at your race.

## [0.1.6] - 2026-11-29

- **Character sheets come first.** A character with a profile now sounds like themselves first: their own kill, idle, loot and greeting lines lead, and their own everyday moments replace the shared ones.
- **Engineering gadgets talk.** Grenades, bombs, the Explosive Sheep, dragonlings, the Net-o-Matic, death and shrink rays, rocket boots, repair bots and fireworks each have their own lines.
- **Fewer repeats.** The busiest everyday moments (mounting, quest turn-ins, mail, merchants, gathering...) have half again as many lines.
- **Every dungeon has its own lines** (about 2,400 in all, so long runs stay fresh). All 19 Classic 5-mans and the nine new WoW Forever dungeons: entering, fighting inside, named bosses, the last boss and leaving early. They change with your faction, and with your race and class where it matters (a Dwarf in Uldaman, a Paladin in Stratholme). Character sheets can add their own.
- **Your runs are remembered.** First visits, coming back for the tenth time, and whatever killed you there last time.
- **Taunt when I charge** (*My Voice → Enemy Faction*): every Charge at an enemy player says a taunt.
- **Taunt bosses and creatures.** The Taunt button, keybind and `/mono taunt` now work on any enemy you target: headline dungeon bosses have their own taunts, other bosses get ones that name them, and creatures get taunts for what they are (murlocs, the Defias, undead, spiders...).
- **More about what you're fighting.** About 20 more kinds of foe are recognised (troll tribes, furbolgs, worgen, the Twilight's Hammer, Burning Blade, Cult of the Damned, Blackrock orcs, whelps, boars, cats, bats, scorpids, vultures and more). Pull lines mention the foe more often, and kill lines can be about what you just killed ("The Brotherhood's a man short.").
- **Tracker for dungeon lines.** `/mono dungeon` shows the dungeon you're in and what each kind of dungeon line tried this visit, and what held it back.
- **Stories by the fire.** Your character keeps a journal of the road: dungeons cleared, bosses, close calls, deaths, rares, new places, level milestones and PvP wins. Light a campfire or sit at an inn and a small card offers to tell a story from it, in /say, one click per line. A party member with Monologue may answer with one of their own. Also a keybind and `/mono story`; `/mono journal` shows what you've done.
- **Longer, epic stories.** Journey stories now run 5-7 lines: a hook, who and where, the first trouble, the worst moment, the turn, how it ended and a last word, all from what really happened (who was with you, deaths, bosses, loot).
- **Write your own stories.** A new **Stories** tab: give a story a title and write it one part per line; each part is said on its own click, with your accent. Pick which story to tell on the story card, or let it surprise you. The card can be turned off on the same tab or with `/mono storypopup off`.

## [0.1.5.1] - 2026-11-27

- **A simple view.** `/mono` now opens one page with just the essentials: personality, temperament, accent, mood, companion, how chatty, out loud or only in your own chat, taunts, the on-screen buttons and a box to try your accent. **Show all options...** opens the full menu, and **Simple view** on the General tab comes back. Both views change the same settings. New players start on the simple view; if you played before, you keep the full menu (a one-time card at login invites you to try the simple one).
- **Quirks** (Abilities tab): your character's own little habits. *When I equip or loot a* **shield**, *enter* **Duskwood**, *target a* **spider**, *or someone says* **beard**, *say one of my lines.* Optional conditions (in or out of combat, in a dungeon, at an inn, a profession, a mood) and how often. Saved per character and shared through **Export**. `/mono quirks` lists them.
- **Companion** (My Voice): type your pet's name (or just "the bird") and your character talks to it now and then after kills, over loot, while idle and when hurt. Handy because companions can't be renamed in game. `{companion}` works in your own lines too.
- **Profiles can have quirks too**, e.g. a line whenever a new shield is picked up, only for a given profession.
- The welcome card now asks before opening anything.

## [0.1.5] - 2026-11-27

- **Every class sounds like itself.** Hunter, Mage, Paladin, Priest, Rogue, Shaman and Warlock lines are rewritten (140–165 lines each), and no line is shared between classes. Signature moves have their own lines: Polymorph, Counterspell, Ice Block, Hammer of Justice, Divine Shield, Psychic Scream, Mind Control, Sap, Kick, Vanish, Purge, Fear, Death Coil, Banish, Scatter Shot, Freezing Trap and more. Crowd control, interrupts and heals now speak mid-fight now and then.
- **No more talking about yourself in the third person.** "The bear doesn't knock" is now "I don't knock", and so on across druids, races and profiles.
- **Talking with other Monologue users** (Voice Lines tab, "Talk with other Monologue users"):
  - When another user greets you, your character greets them back. You won't greet the same group member over and over.
  - Banter becomes a short back-and-forth: the first speaker sometimes has the last word.
  - New moments: level-ups, loot, and thanking the player who raised you.
  - Answers change with who they are to you: friends get warmer ones, races you've set a cool stance toward get grudging ones, and someone of your own class gets ribbing.
  - Duels: a line when you challenge or accept. When both duelists run Monologue, the loser concedes and the winner answers.
  - Total RP names are used when people have them.
- **Far fewer repeated lines.** About 2,400 new lines: every clan, upbringing, profession, trait, allegiance, emote reply, PvP and stance pool now has at least 6. Small pools are picked less often, a temperament now adds to your race's battle cries and greetings instead of replacing them, and Monologue remembers your last 40 lines across logins so they don't come straight back.

## [0.1.4.5] - 2026-11-24

- **Taunts for the other faction.** Choose how mean your character is on *My Voice → Enemy Faction* (or `/mono taunts`): **Off** (default), **Civil** (an honest rivalry), **Rough** (trash talk) or **Savage** (race nicknames to their face). Taunts come up when you target an enemy player you have no grudge with yet, and now and then as you open a fight.
- **Taunt button and keybind.** An optional **Taunt** button (Voice Lines tab) says a taunt at your enemy player target right away. Also a keybind (*Key Bindings → AddOns → Monologue*) and `/mono taunt` for macros.
- **Race nicknames in your chat** (My Voice → Enemy Faction, or `/mono nicknames`): swaps race names for nicknames in what you type and say, for the other faction's races or every race. "The orcs are coming" becomes "The green skins are coming".

  | Race | Nickname | Race | Nickname |
  |---|---|---|---|
  | Orc | green skin | Human | pinkskin |
  | Troll | tusk sucker | Dwarf | stumpy |
  | Tauren | grass muncher | Gnome | ankle biter |
  | Undead | bone back | Night Elf | pointy |
  | Skyborne | feather duster | | |

- **Translate on Shift+Enter or Ctrl+Enter** (General tab, or `/mono sendkey`): plain Enter sends your message exactly as typed, and holding Shift or Ctrl as you press Enter sends it in your accent. The preview shows which key to press.

## [0.1.4.1] - 2026-11-23

- **Druid lines rewritten.** Moonfire, Wrath, Starfire, Rake, Entangling Roots, Faerie Fire, the combat openers and the big-cooldown, routine and low-health reactions are calmer and more specific, with fewer shouted lines.
- **More variety for druids.** Moonfire, Wrath, Rake and Maul now have their own lines for enemy players, elites, rares and groups; Feral Charge, Entangling Roots and Bash have their own lines for enemy players.

## [0.1.4] - 2026-11-23

- **New Abilities tab: every spell can speak.** Spells without lines of their own now speak for their kind: **Attack** can open a fight, **Burst**, **Defend**, **Interrupt** and **Heal** may also speak mid-fight now and then. Harmful spells, heals and interrupts are sorted automatically; change any spell's kind, or make it **Silent**, on the Abilities tab or with `/mono map`. No class, form or spec is left quiet.
- **Every Nth cast.** A spell you use a lot can speak only on every 2nd, 3rd, 5th or 10th cast.
- **Your own lines for any spell or moment.** Pick a spell, an everyday moment or a kind of move on the Abilities tab and add lines. They join Monologue's own and travel with **Export**.
- **Bear and cat lines.** Maul, Growl, Demoralizing Roar, Bash, Feral Charge, Faerie Fire (Feral), Pounce and Ravage now have lines, so druids talk in bear form too.
- **More everyday moments.** Flight masters, trainers, merchants, mailboxes, quest hand-ins, profession windows, mining, herbalism, skinning, fishing, full bags, running out of air, a long fall, and your pet being summoned or falling (with lines for each warlock demon).
- **Answer NPCs who yell.** Now and then your character answers a creature yelling close by. Never in a boss fight.
- **Party banter.** When you say a line aloud in a group, another Monologue user may answer you a moment later. Only one answers each time.
- **Mood today.** Grim, Weary, Cheerful or Fierce (My Voice tab, `/mono mood`) colours some of your lines and how often you speak.
- **The waiting line, on screen.** A small bubble shows a line waiting for your next key press; click it to say it, right-click to skip.
- **Lines from your own macros.** `/mono say interrupt 30` after `/cast Kick` says something now and then.
- **Send as typed.** Start a message with `!!` to skip the accent.
- **Typo fixes** (General tab, off by default): common typos and one-letter slips ("wepaon" → "weapon", "ironforg" → "Ironforge"). Try it with `/mono test <text>`.
- **Quiet in dungeons** (Abilities tab): automatic lines a quarter as often in dungeons, none in raids.

## [0.1.3] - 2026-11-22

- **Oaths replace openers and closers.** The old bits glued onto lines ("Pull up a stool, … pass the jug.") are gone. Now and then a short oath comes *before* a greeting, a kill line, a low-health line or a battle cry, as its own sentence ("Gol'kosh! FER IRONFORGE!"). Never on chat you type. Your old custom openers and closers carry over as **My Oaths**.
- **Preview above the chat box.** See how your message will come out while you type; what you see is what's sent.
- **Words Never Translated.** Your own list of names and words the accent never touches (`/mono keep <word>`). Titles stay with names ("Lady Jaina").
- **In / out of character.** A keybind (or `/mono ic` / `/mono ooc`) switches translation and automatic lines off and on. The minimap book goes grey while you're out of character.
- **Smarter "lad / lass".** Words you call someone ("friend" → lad, lass, mate) follow the pronouns in your own line, never your target.
- **Fewer repeats in a fight.** At most 2 lines per fight, each move speaks once per fight, and the same mob won't get a second pull line for 10 minutes.
- **Everyday moments.** An occasional line when you eat or drink, mount up, walk into an inn or city, or see a party member fall.
- **Speech effects.** Slurred when you're drunk, shaky when you're badly hurt (General tab).
- **Guild greeting fixed.** Your My Voice guild greeting now works in any guild and comes before race greetings.
- **Real Dwarf battle cries.** "KHAZ MODAN!", "GOL'KOSH!", "REMEMBER GRIM BATOL!"

## [0.1.2] - 2026-11-21

- Spell lines react to the target: rares, elites, enemy players, low health and groups get matching lines.
- Pull lines lead with the spell's own line, then a reaction to the moment, then your identity.
- Background lines wait a short while for your next key press, and are dropped once the moment has passed.
- Real battle cries, and safer translation.

## [0.1.1] - 2026-11-21

- Pick which chat channels get your accent (Translate in).

## [0.1.0] - 2026-11-21

First alpha release.

- The voice engine: signature-move pull lines, reactions to the world, live details, a variety mixer across every layer of your character, and echo suppression between party members.
- The character builder (My Voice): clans, hometowns, allegiances, professions, upbringing, traits, character anchors and dialect strength.
- Party banter between Monologue users, score-aware rivals, duel banter and nemesis warnings.

[0.1.6.6]: https://github.com/GandalfTheGrey-k/Monologue/releases/tag/v0.1.6.6
[0.1.6.5]: https://github.com/GandalfTheGrey-k/Monologue/releases/tag/v0.1.6.5
[0.1.6.4]: https://github.com/GandalfTheGrey-k/Monologue/releases/tag/v0.1.6.4
[0.1.6.3]: https://github.com/GandalfTheGrey-k/Monologue/releases/tag/v0.1.6.3
[0.1.6.2]: https://github.com/GandalfTheGrey-k/Monologue/releases/tag/v0.1.6.2
[0.1.6.1]: https://github.com/GandalfTheGrey-k/Monologue/releases/tag/v0.1.6.1
[0.1.6]: https://github.com/GandalfTheGrey-k/Monologue/releases/tag/v0.1.6
[0.1.5.1]: https://github.com/GandalfTheGrey-k/Monologue/releases/tag/v0.1.5.1
[0.1.5]: https://github.com/GandalfTheGrey-k/Monologue/releases/tag/v0.1.5
[0.1.4.5]: https://github.com/GandalfTheGrey-k/Monologue/releases/tag/v0.1.4.5
[0.1.4.1]: https://github.com/GandalfTheGrey-k/Monologue/releases/tag/v0.1.4.1
[0.1.4]: https://github.com/GandalfTheGrey-k/Monologue/releases/tag/v0.1.4
[0.1.3]: https://github.com/GandalfTheGrey-k/Monologue/releases/tag/v0.1.3
[0.1.2]: https://github.com/GandalfTheGrey-k/Monologue/releases/tag/v0.1.2
[0.1.1]: https://github.com/GandalfTheGrey-k/Monologue/releases/tag/v0.1.1
[0.1.0]: https://github.com/GandalfTheGrey-k/Monologue/releases/tag/v0.1.0
