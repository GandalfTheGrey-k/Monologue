--[[
    Monologue Data Module: Foe taunts
    PURE DATA TABLE, loaded after situations/Foes.lua. More to say to whatever you're fighting:
      * FoeNameKeys: more creatures recognised by name (bandits, goblins, kodos, oozes, plants...)
      * FoeSubkinds: finer kinds inside a creature type (Undead: Skeleton, Ghoul, Ghost;
        Demon: Imp, Felhound, Voidwalker, Infernal; Elemental: Fire, Water, Earth, Air)
      * New kinds: FoeLines (Kill, Taunt) and pull lines for each
      * More taunts for every kind in Foes.lua
      * FoeTauntContext: taunts about the moment, used about half the time they fit (it's
        hitting your friend, it's casting, it's nearly dead, it's rare, it's far above you...)

    A character sheet adds its own context taunts with
    Profiles["Name"].FoeLines = { Context = { Protect = {...}, Casting = {...} } }.

    Tokens: {mob} the creature, {ally} the friend it's hitting, {count} how many you've pulled
    here, {killer} what killed you last. Plain English; the accent goes on top.
--]]

local Data = MonologueEngine.Data
local S = Data.Situations
local F = Data.FoeLines

---------------------------------------------------------------------------
-- More creatures by name (checked after the gangs in Monologue_Core.lua, before beast
-- families and types). First match wins.
---------------------------------------------------------------------------

Data.FoeNameKeys = {
    { "%f[%a]frostmane", "Troll" }, { "%f[%a]shatterspear", "Troll" },
    { "%f[%a]stonevault", "Trogg" }, { "%f[%a]rockjaw", "Trogg" }, { "%f[%a]stonesplinter", "Trogg" },
    { "%f[%a]tunnel rat", "Kobold" },
    { "%f[%a]southsea", "Bloodsail" }, { "%f[%a]pirate", "Bloodsail" },
    { "%f[%a]grimtotem", "Grimtotem" },
    { "%f[%a]dalaran", "Dalaran" },
    { "%f[%a]goblin", "Goblin" },
    { "%f[%a]gnome", "Gnome" }, { "%f[%a]gnomish", "Gnome" },
    { "%f[%a]bandit", "Bandit" }, { "%f[%a]thug", "Bandit" }, { "%f[%a]footpad", "Bandit" },
    { "%f[%a]brigand", "Bandit" }, { "%f[%a]highwayman", "Bandit" }, { "%f[%a]cutthroat", "Bandit" },
    { "%f[%a]smuggler", "Bandit" }, { "%f[%a]thief", "Bandit" }, { "%f[%a]outlaw", "Bandit" },
    { "%f[%a]poacher", "Bandit" }, { "%f[%a]rustler", "Bandit" }, { "%f[%a]wastewander", "Bandit" },
    { "%f[%a]ruffian", "Bandit" },
    { "%f[%a]kodo", "Kodo" },
    { "%f[%a]thunder lizard", "ThunderLizard" }, { "%f[%a]thunderhead", "ThunderLizard" },
    { "%f[%a]basilisk", "Basilisk" },
    { "%f[%a]hydra", "Hydra" },
    { "%f[%a]yeti", "Yeti" }, { "%f[%a]wendigo", "Yeti" },
    { "%f[%a]silithid", "Silithid" }, { "%f[%a]hive'", "Silithid" },
    { "%f[%a]ooze", "Ooze" }, { "%f[%a]slime", "Ooze" }, { "%f[%a]sludge", "Ooze" },
    { "%f[%a]lasher", "Plant" }, { "%f[%a]bloodpetal", "Plant" }, { "%f[%a]treant", "Plant" },
    { "%f[%a]bog beast", "Plant" }, { "%f[%a]fungal", "Plant" }, { "%f[%a]mushroom", "Plant" },
    { "%f[%a]sapling", "Plant" },
}

-- Finer kinds inside a creature type, by name. Only used when the creature IS that type,
-- so an "Ember Worg" stays a wolf.
Data.FoeSubkinds = {
    Undead = {
        { "%f[%a]skelet", "Skeleton" }, { "%f[%a]bone", "Skeleton" }, { "%f[%a]skull", "Skeleton" },
        { "%f[%a]ghoul", "Ghoul" }, { "%f[%a]zombie", "Ghoul" }, { "%f[%a]rotting", "Ghoul" },
        { "%f[%a]plague", "Ghoul" }, { "%f[%a]flesh", "Ghoul" }, { "%f[%a]corpse", "Ghoul" },
        { "%f[%a]ghost", "Ghost" }, { "%f[%a]spirit", "Ghost" }, { "%f[%a]banshee", "Ghost" },
        { "%f[%a]wraith", "Ghost" }, { "%f[%a]phantom", "Ghost" }, { "%f[%a]spectr", "Ghost" },
        { "%f[%a]specter", "Ghost" }, { "%f[%a]apparition", "Ghost" }, { "%f[%a]haunt", "Ghost" },
        { "%f[%a]shade", "Ghost" },
    },
    Demon = {
        { "%f[%a]imp%f[%A]", "Imp" }, { "%f[%a]imp minion", "Imp" },
        { "%f[%a]felhound", "Felhound" }, { "%f[%a]fel hound", "Felhound" },
        { "%f[%a]voidwalker", "Voidwalker" }, { "%f[%a]void", "Voidwalker" },
        { "%f[%a]infernal", "Infernal" },
    },
    Elemental = {
        { "%f[%a]fire", "FireElemental" }, { "%f[%a]flame", "FireElemental" }, { "%f[%a]lava", "FireElemental" },
        { "%f[%a]magma", "FireElemental" }, { "%f[%a]ember", "FireElemental" }, { "%f[%a]blaze", "FireElemental" },
        { "%f[%a]cinder", "FireElemental" }, { "%f[%a]inferno", "FireElemental" }, { "%f[%a]scorch", "FireElemental" },
        { "%f[%a]water", "WaterElemental" }, { "%f[%a]tidal", "WaterElemental" }, { "%f[%a]tide", "WaterElemental" },
        { "%f[%a]brine", "WaterElemental" }, { "%f[%a]wave", "WaterElemental" }, { "%f[%a]sea elemental", "WaterElemental" },
        { "%f[%a]earth", "EarthElemental" }, { "%f[%a]rock", "EarthElemental" }, { "%f[%a]stone", "EarthElemental" },
        { "%f[%a]rumbler", "EarthElemental" }, { "%f[%a]boulder", "EarthElemental" }, { "%f[%a]crag", "EarthElemental" },
        { "%f[%a]obsidian", "EarthElemental" },
        { "%f[%a]air", "AirElemental" }, { "%f[%a]wind", "AirElemental" }, { "%f[%a]cyclone", "AirElemental" },
        { "%f[%a]tornado", "AirElemental" }, { "%f[%a]dust devil", "AirElemental" }, { "%f[%a]gust", "AirElemental" },
        { "%f[%a]whirlwind", "AirElemental" }, { "%f[%a]tempest", "AirElemental" }, { "%f[%a]zephyr", "AirElemental" },
    },
}

-- Names that mark a spellcaster (for the Caster context taunts)
Data.FoeCasterWords = {
    "mage", "wizard", "sorcer", "warlock", "shaman", "priest", "mystic", "seer", "oracle", "witch",
    "geomancer", "acolyte", "conjurer", "enchanter", "summoner", "invoker", "channeler", "apprentice",
    "necromancer", "shadowcaster", "hexer", "cultist", "medicine man", "spellbinder", "darkcaster",
    "augur", "occultist", "magus", "illusionist", "pyromancer", "evoker", "druid", "adept",
}

---------------------------------------------------------------------------
-- New kinds: kill lines, taunts and pull lines
---------------------------------------------------------------------------

local NEW = {
    Humanoid = {
        Pull = { "People. Worse than beasts.", "Armed and angry. Careful.", "Watch the ones at the back.", "They've seen us.",
            "Someone's paying them. Let's be expensive.", "Mind the casters.", "These ones fight dirty.", "Keep together." },
        Kill = { "Should have walked away.", "Rest, whoever you were.", "That's one fewer.", "You fought well. Not well enough.",
            "Down and done.", "Somebody will miss you. Not me.",
                "You picked this fight. I finished it.", "Stay down. You lost.", "I'd have let you walk away. Once.",
                "That's the end of your road.", "Whatever you were after, it wasn't worth it.", "Rest easy. Or don't." },
        Taunt = { "Put the weapon down. Or don't.", "You chose a bad day to cross me.", "Whoever pays you, it isn't enough.",
            "Go home. While you can still walk.", "You look tired. Let me help with that.", "I've met tougher farmhands.",
            "Is that rust on your sword?", "Your friends left. I'd go too.", "Look at me when I'm hitting you.",
            "Last chance to run.", "All talk so far.", "Show me what they taught you." },
    },
    Bandit = {
        Pull = { "Bandits.", "Watch your purse.", "Thieves on the road.", "Cutthroats. Mind your back.",
            "They'll go for the weak ones.", "Highwaymen.", "Keep your coin close.", "Ambush." },
        Kill = { "The road's safer now.", "No more robbing.", "Bandit down.", "Thief, caught.", "Your loot's mine now.",
            "That's one less cutpurse.",
                "Highway's clear.", "Rob someone else. Oh.", "Your purse, please. Thank you.",
                "Crime doesn't pay. Clearly.", "Another one off the roads.", "Should've picked an honest trade." },
        Taunt = { "Your purse or your life? I'll take both.", "Thief. Come here.", "Rob someone else.", "The road's mine now.",
            "Highway robbery, is it?", "Your gang's running.", "Hand it over.", "Cheap knife, cheap thug.",
            "I'm not a merchant cart.", "Ambush me, then.", "Your boss sends you out alone? Rude.",
            "Whatever you stole, it wasn't worth this." },
    },
    Goblin = {
        Pull = { "Goblins. Mind the bombs.", "Watch your coin.", "They'll blow something up.", "Small and sneaky.",
            "Explosives. Careful.", "Cheap tricks coming.", "A goblin with a grudge.", "Money-grubbers." },
        Kill = { "Goblin finished.", "Out of business.", "Debts paid.", "No more haggling.", "Pockets empty.",
            "Your profits are mine now.",
                "That's a bad deal for you.", "Final payment.", "Your trade prince can write it off.",
                "Money can't buy this back.", "Ledger closed.", "Your coin purse is lighter. So are you." },
        Taunt = { "How much to make you leave?", "Your prices are robbery.", "Little green swindler.", "Booty Bay won't miss you.",
            "Bomb me, then.", "Ears like sails.", "Count your coins. Quickly.", "Sell me a reason.",
            "Stop haggling and fight.", "No refunds.", "Greedy green thing.", "Whatever you're selling, I'm not buying." },
    },
    Gnome = {
        Pull = { "Gnomes. Mind the bombs.", "Leper gnomes. Poor souls.", "Small but sneaky.", "Radiation. Stay back.",
            "Mind the wrench.", "Tiny tinkers.", "Gadgets. Watch it.", "They go for the ankles." },
        Kill = { "Gnome down.", "Short fall.", "No more sparking.", "Poor thing.", "Rest, little tinker.", "Quiet now, small one.",
            "Sorry, little one.", "That's a gear loose.", "Lie still, small fry.", "Short fight.",
            "Your workshop can keep you.", "There, there. It's over." },
        Taunt = { "Small, sick and angry.", "Gnomeregan's lost. Let it go.", "Tiny wrench, tiny threat.", "Come up to my knees.",
            "Stop squeaking.", "Thermaplugg's lot.", "I could punt you over a hill.", "Your gadget's sparking.",
            "Short and sour.", "Green and glowing. Lovely.", "Shoo, little one.", "Fix yourself first." },
    },
    Grimtotem = {
        Pull = { "Grimtotem. Big and angry.", "Mind the totems.", "They stomp.", "Kill the totems first.",
            "Tauren gone bad.", "Magatha's lot.", "Heavy hitters.", "Watch the war stomp." },
        Kill = { "Grimtotem down.", "One less traitor.", "The totem's fallen.", "Rest, outcast.",
            "Your clan's a warrior short.", "Back to the earth.",
                "The Earth Mother turns from you.", "Your hatred dies here.", "One less Grimtotem plotting in the hills.",
                "Down, traitor.", "Magatha can bury you.", "Your grudge ends with you." },
        Taunt = { "Your totems are crooked.", "Magatha's errand-runner.", "Cairne would be ashamed.", "Big horns, small mind.",
            "Thunder Bluff didn't want you.", "Stomp, then.", "Hide behind your totems.", "Outcast.",
            "The Earth Mother isn't listening.", "Come down off your bluff.", "Traitor to your own people.",
            "Your ancestors are looking away." },
    },
    Dalaran = {
        Pull = { "Dalaran mages.", "Spellcasters. Interrupt them.", "Mind the frost.", "They'll sheep someone.",
            "Rush the casters.", "Arcane trouble.", "Kirin Tor rejects.", "Watch for fireballs." },
        Kill = { "Mage down.", "Spell broken.", "Lesson over.", "No more casting.", "Back to Dalaran. In a box.",
            "Out of mana. Out of luck.",
                "The Kirin Tor won't miss you.", "No more lessons for you.", "Your spells end here.",
                "Your spellbook's closed.", "Should've studied harder.", "Magic's no shield." },
        Taunt = { "Your city's behind a wall. You're not.", "Mages. Always mages.", "Read a book somewhere else.",
            "Blink, then.", "The Kirin Tor sent you out here?", "Wave your wand.", "Robes don't stop axes.",
            "Spell not ready? Pity.", "Arcane nonsense.", "Turn me into a sheep, then.", "Bookworm.",
            "All that study for this?" },
    },
    Kodo = {
        Pull = { "Kodo. Mind the stomp.", "Big beast.", "Don't get trampled.", "Thick hide on that one.",
            "It's slow. Use it.", "Heavy hitter.", "Watch the charge.", "Kodo. Long fight." },
        Kill = { "Kodo down.", "Big fall.", "That's a lot of hide.", "Rest, big grey.", "Plenty of meat there.",
            "That shook the ground.",
                "The ground's stopped shaking.", "Rest, old one.", "Big grey, still.",
                "That's a lot of kodo to step over.", "Gentle giant. Mostly.", "The herd's one short." },
        Taunt = { "Big grey lump.", "Lumber over here.", "Stomp all you like.", "I've seen faster mountains.",
            "Your hide's mine.", "Bellow, then.", "Too big to miss.", "Get off the road.",
            "Slow and stubborn. Like me.", "Heavy feet, heavy fall.", "Come on, kodo.", "Big beast, small brain." },
    },
    ThunderLizard = {
        Pull = { "Thunder lizard. Mind the lightning.", "Stay spread out.", "It's charged up.", "Thick hide.",
            "Mind the horns.", "Loud and heavy.", "Lightning breath.", "Big one." },
        Kill = { "Thunder's quiet.", "Lizard down.", "No more crackling.", "Sparks gone.", "Big lizard, down.",
            "The ground's still now.",
                "That was a lot of lizard.", "The storm in its belly's out.", "Hide like a wall. Didn't help.",
                "The plains can breathe now.", "Big tail, still now.", "Earthquake over." },
        Taunt = { "Spark at me, then.", "Stomp and crackle.", "Your lightning tickles.", "Big lizard, loud mouth.",
            "Thunder? I've heard louder.", "Come here, storm-back.", "Shake the ground, then.", "Horns down.",
            "I'm not afraid of a bit of noise.", "Rumble at me.", "Your hide's sparking.", "Charge me." },
    },
    Basilisk = {
        Pull = { "Basilisk. Don't meet its eyes.", "Mind the gaze.", "Crystal spines.", "Petrification. Careful.",
            "It'll turn you to stone.", "Watch the stare.", "Tough hide.", "Rock-lizard." },
        Kill = { "Basilisk down.", "No more staring.", "Eyes closed.", "The crystals are mine.", "Stone-gazer, done.",
            "Spines and all.",
                "Stony stare, shut.", "Turn to stone yourself.", "Crystal back and all.", "That gaze is done.",
                "My legs still work. Yours don't.", "Lie flat, lizard." },
        Taunt = { "Stare all you like.", "I'm not turning to stone.", "Crystal-back.", "Your eyes don't work on me.",
            "Come on, rock-lizard.", "Glare at me.", "Shiny spines. I'll take them.", "Slow eyes, slow feet.",
            "Turn me to stone, then. Try.", "Hiss and glare.", "Pretty spikes.", "Look away. Or don't." },
    },
    Hydra = {
        Pull = { "Hydra. Lots of heads.", "Mind the spit.", "Swamp beast.", "Poison. Careful.", "Watch every head.",
            "Big one in the water.", "Stay out of reach.", "Bites from three sides." },
        Kill = { "Hydra down.", "All heads quiet.", "Every head.", "Heads down.", "Three for one.", "That's a lot of neck.",
            "Every neck, still.", "Necks tangled.", "Count the heads. All down.",
            "That's a lot of teeth on the floor.", "More heads, more trouble. Fewer now.", "Swim away. Oh." },
        Taunt = { "Which head do I talk to?", "Three heads, no brains.", "Snap with all of them.", "Hiss in chorus.",
            "Too many heads. I'll fix that.", "Out of the swamp, then.", "Spray me, then.", "Heads up. All of them.",
            "One at a time. Or all at once.", "Swamp-snake.", "Ugly three times over.", "Bite, bite, bite." },
    },
    Yeti = {
        Pull = { "Yeti. Mind the claws.", "Big and furry.", "Snow beast.", "It roars.", "Strong arms.",
            "Watch the fists.", "Cold-hardy.", "Big one." },
        Kill = { "Yeti down.", "Melted.", "The snow's quiet.", "Rest, big fur.", "That's a fine pelt.", "One less yeti.",
            "Big fur, big fall.", "Back to the snow drifts.", "That roar's done.", "Ice in its beard. Still now.",
            "The mountain's quieter.", "Off to the great cave in the sky." },
        Taunt = { "Big furry snowball.", "Roar, then.", "Shaggy brute.", "I've been colder than you.", "Your fur's matted.",
            "Snow-beast.", "Thump the snow, then.", "Your hide's coming home with me.", "Big feet, small brain.",
            "Come down the mountain.", "Howl at the snow.", "All fur, no fight." },
    },
    Silithid = {
        Pull = { "Silithid. Watch the swarm.", "Bugs.", "The hive's awake.", "Mind the sting.", "Hard shells.",
            "They swarm.", "Insects. Lots of them.", "Something's buzzing." },
        Kill = { "Silithid down.", "Squashed bug.", "Carapace cracked.", "One less bug.", "The hive's a drone short.",
            "Stamped flat.",
                "Bug squashed.", "Back to the hive. In spirit.", "Chitin everywhere.",
                "The sands are one bug cleaner.", "That clicking's stopped.", "Hard shell. Soft inside." },
        Taunt = { "Bug.", "Crawl back to your hive.", "Click at me.", "All legs and shell.", "I'll crack your carapace.",
            "Your hive's next.", "Buzz off.", "Scuttle over here.", "Your queen won't miss you.", "Insect.",
            "Swarm, then.", "Stamp. Stamp." },
    },
    Ooze = {
        Pull = { "Ooze. Don't touch it.", "Slime. Mind the acid.", "It splits.", "Sticky.", "Disgusting.",
            "Mind your armour.", "It dissolves things.", "Blob." },
        Kill = { "Mopped up.", "Splat.", "Just a puddle now.", "Ooze down.", "Wipe it off.", "My boots are ruined.",
            "It's on my sleeve now. Lovely.", "Off my boots. Off.", "Slop.", "That's the blob dealt with.",
            "Mop's needed.", "Gross. But done." },
        Taunt = { "Wobble at me.", "You're just a puddle.", "Gloop.", "I'll mop you up.", "Squelch over here.",
            "Disgusting thing.", "You're dripping.", "Come on, blob.", "Ooze, then.", "Shapeless thing.",
            "Don't touch my boots.", "Bubble at me." },
    },
    Plant = {
        Pull = { "Plants. Mind the vines.", "Lashers.", "Watch the thorns.", "It's rooted. Pull it.", "Poison spores.",
            "Living weeds.", "Mind your feet.", "Burn them." },
        Kill = { "Weeded.", "Cut down.", "Pruned.", "Back to compost.", "Leaves everywhere.", "Plant down.",
            "Roots cut.", "Mulch now.", "Stems and leaves everywhere.", "That's the garden tidied.",
            "Sap on my blade.", "Wilt." },
        Taunt = { "Weed.", "I'll prune you.", "Grow somewhere else.", "Back in the soil.", "Wilt, then.", "Lash at me.",
            "Thorny little thing.", "I've seen scarier shrubs.", "Your roots are showing.", "Come on, hedge.",
            "You need water. And manners.", "Stop swaying." },
    },
    Skeleton = {
        Pull = { "Skeletons.", "Bones on the move.", "Blunt weapons work best.", "Mind the archers.",
            "Rattling. Here they come.", "Dry bones.", "Undead soldiers.", "Smash them." },
        Kill = { "Back to a pile.", "Bones everywhere.", "Collapsed.", "Dust.", "Skeleton down.", "Clatter.",
            "Back in the ground, bones.", "The necromancer can glue you back. Good luck.",
            "Pick yourself up. Oh. Can't.", "Old bones, broken.", "That's a skull for the pile.",
            "Stay in pieces." },
        Taunt = { "Clatter over here.", "Clack your jaw.", "No skin, no sense.", "I can see right through you.",
            "Your bones are brittle.", "Somebody wants their ribs back.", "Dry old bones.", "Grin at me.",
            "Hold your skull on tight.", "Dust in armour.", "You're all elbows.", "I've seen fuller graveyards." },
    },
    Ghoul = {
        Pull = { "Ghouls. Mind the claws.", "Rotting things.", "They're hungry.", "Plague. Don't get bitten.",
            "Mindless. Fast, though.", "The smell.", "Corpses on their feet.", "Lots of them." },
        Kill = { "Stay rotten.", "Ghoul down.", "Quiet, corpse.", "Back in the dirt.", "No more shambling.", "Burn the body.",
            "Lie down and rot.", "Bones and rags.", "That's a ghoul finished.", "Stop twitching.",
            "Teeth and claws, still.", "The worms can finish the job." },
        Taunt = { "You're falling apart.", "Stop shambling.", "You smell of the grave.", "Hungry? Not for me.",
            "Rot somewhere else.", "Your arm's hanging off.", "Groan at me.", "Mindless thing.",
            "Shamble over here.", "You've got bits missing.", "Flies follow you everywhere.", "Gnaw on this." },
    },
    Ghost = {
        Pull = { "Ghosts. Cold ones.", "Spirits. Mind the fear.", "It wails.", "Restless dead.", "Mind the silence.",
            "Banshees. Cover your ears.", "Cold in here.", "Lost souls." },
        Kill = { "Laid to rest.", "Faded.", "Gone on.", "Peace, spirit.", "Ghost down.", "Quiet at last.",
            "The living can have the place back.", "Whatever held you here, it's gone.", "Let go.",
            "The cold's leaving.", "Fade.", "Go find your peace." },
        Taunt = { "Boo.", "I don't scare easy.", "Haunt someone else.", "Wail at me.", "Float over here.",
            "You're see-through.", "Moan all you like.", "Go on to the next world.", "Lost soul. Come here.",
            "Your chains don't scare me.", "Rest. You've earned it. Later.", "I've seen scarier fog." },
    },
    Imp = {
        Pull = { "Imps.", "Mind the firebolts.", "Little demons.", "Fast and annoying.", "Pests.", "They burn.",
            "Squash them.", "Small fire." },
        Kill = { "Imp down.", "Stamped out.", "Fizzled.", "Little pest, gone.", "Pop.", "Snuffed.",
            "Tiny flame, out.", "Go cackle at your master.", "Small, loud and gone.",
            "That's the annoying one dealt with.", "Back where you came from, little one.",
            "Should've stayed in the warlock's pocket." },
        Taunt = { "Tiny fire-thrower.", "Squeak, then.", "Your master's elsewhere.", "Little horns.", "Stop giggling.",
            "Flick some fire at me.", "I'll step on you.", "Firebolt me. Go on.", "Pest.", "Knee-high and nasty.",
            "Scamper over here.", "Burnt little rat." },
    },
    Felhound = {
        Pull = { "Felhounds. Mind your mana.", "Magic-eaters.", "Casters back.", "Demon dogs.", "They hunt magic.",
            "Spell lock. Careful.", "Fast ones.", "Fel beasts." },
        Kill = { "Hound down.", "No more sniffing.", "Bad dog. Done.", "Leash cut.", "Fel mutt, gone.", "Down for good.",
            "Mana-eater, eaten.", "Down, mutt.", "Stop sniffing my spells.", "Demon dog, done.", "Heel. Forever.",
            "Fel's gone out of it." },
        Taunt = { "Here, hellhound.", "Sniff me out, then.", "Drink my magic, then.", "Fel mutt.", "Down, hound.",
            "Your tentacles are twitching.", "Snarl at me.", "Bad hound.", "Chew on this, mutt.",
            "Your master's whistling. Go.", "Leash yourself.", "Fetch, hound." },
    },
    Voidwalker = {
        Pull = { "Voidwalker. It'll soak hits.", "Shadow demon.", "Big and slow.", "Kill the warlock.",
            "It takes a beating.", "Void creature.", "Cold shadow.", "Patience. It's tough." },
        Kill = { "The Void's quiet.", "Gone dark.", "Voidwalker down.", "Nothing left.", "Shadow scattered.", "Empty.",
            "Void to void.", "Shadow's thinned.", "Back to nothing.", "Gone dark. Good.", "Empty space now.",
            "That's the cold gone." },
        Taunt = { "Empty thing.", "Nothing inside.", "Shadow and noise.", "Come on, shade.", "You're a hole with arms.",
            "Back to the Void.", "Float at me.", "No face. No fear.", "Suffer at me, then.",
            "Darkness doesn't scare me.", "You soak up hits? Soak this.", "Big blue nothing." },
    },
    Infernal = {
        Pull = { "Infernal. It burns.", "Stay out of the fire.", "Big burning rock.", "Fel fire.", "Mind the aura.",
            "Hits like a falling star.", "Hot.", "Fell from the sky." },
        Kill = { "Crumbled.", "Cooled.", "Infernal down.", "Rubble.", "Its fire's gone out.", "Embers.",
            "Smoking stones.", "Stone and fire, out.", "Back to the meteor.", "Crumble away.", "That's cooled.",
            "Hot rocks, cold now." },
        Taunt = { "Hot rock.", "Fell from the sky? Fall again.", "Burn, then.", "You're a meteor with legs.",
            "Smoulder at me.", "Green fire. How original.", "Stomp and burn.", "Molten lump.",
            "I've had hotter baths.", "Sit down, rock.", "Come on, lump.", "Crash into me." },
    },
    FireElemental = {
        Pull = { "Fire. Stay back.", "It burns.", "Mind the flames.", "Fire elemental.", "Hot one.", "Watch your feet.",
            "Burning.", "Fire magic." },
        Kill = { "Snuffed out.", "Ash.", "Put out.", "The fire's gone.", "Cinders.", "Smoke.",
            "Flame gone.", "Embers in the dust.", "Nothing left but scorch marks.", "Smoke on the air.",
            "That's the heat gone.", "Out like a candle." },
        Taunt = { "Burn out.", "You're just a bonfire.", "I'll put you out.", "Flicker at me.", "Hot air.",
            "Come here, candle.", "Smoulder somewhere else.", "Ash soon.", "Crackle at me.",
            "I've got water. Somewhere.", "Spark.", "Your flame's guttering." },
    },
    WaterElemental = {
        Pull = { "Water elemental. Mind the frost.", "It's slippery.", "Watery thing.", "Mind the waves.", "Cold water.",
            "It freezes you.", "The tide's turning.", "Big puddle." },
        Kill = { "Drained.", "Evaporated.", "Spilled.", "Dried up.", "Water down.", "Soaked into the ground.",
            "Just a wet patch.", "Mist.", "Splashed away.", "The sea can have you back.", "Damp ground.",
            "Wet boots. Worth it." },
        Taunt = { "Puddle.", "Splash at me.", "I'll drain you.", "Wave all you like.", "You're just a bad tide.",
            "Drip over here.", "Soggy thing.", "Come on, puddle.", "Ripple, then.", "I've waded through worse.",
            "Gurgle, then.", "Splash." },
    },
    EarthElemental = {
        Pull = { "Earth elemental. Hard hitter.", "Rocks on the move.", "Mind the quake.", "Tough as stone.",
            "Blunt weapons.", "Slow, heavy.", "It shakes the ground.", "Stone thing." },
        Kill = { "Rubble now.", "Crumbled to gravel.", "Back to stone.", "Broken.", "Rock down.", "Landslide over.",
            "Gravel.", "Stones settling.", "Back to the mountain.", "Pebbles everywhere.", "Earth to earth.",
            "Dust and quiet." },
        Taunt = { "Pile of rocks.", "Rumble, then.", "I break stone for fun.", "Crumble.", "Rock-head.",
            "Slow as a landslide.", "Shake, then.", "I've mined bigger.", "Come on, boulder.", "Pebble.",
            "Stone-face.", "Gravel with legs." },
    },
    AirElemental = {
        Pull = { "Air elemental. Mind the knockback.", "Wind. Hold on.", "Cyclone.", "Lightning in it.",
            "Don't get thrown.", "Fast one.", "Stay grounded.", "Spinning." },
        Kill = { "Calm.", "Blown out.", "Still air.", "The wind's dropped.", "Scattered on the breeze.", "Quiet.",
            "Breeze.", "Nothing but a draught now.", "That's the gale done.", "Blown away.", "Air's clear.",
            "A sigh, and gone." },
        Taunt = { "Just wind.", "Blow away.", "Gust at me.", "You're a breeze.", "Whirl over here.", "Spin, then.",
            "Huff and puff.", "Breezy.", "I'll calm you down.", "You're nothing but noise.",
            "Blow somewhere else.", "I've stood in worse weather." },
    },
}
-- Each finer kind falls back to its type's lines on a character sheet
Data.FoeParent = Data.FoeParent or {}
for parent, subs in pairs(Data.FoeSubkinds) do
    for _, entry in ipairs(subs) do Data.FoeParent[entry[2]] = parent end
end

for key, entry in pairs(NEW) do
    F[key] = F[key] or {}
    F[key].Kill = F[key].Kill or entry.Kill
    F[key].Taunt = F[key].Taunt or entry.Taunt
    S[key] = S[key] or entry.Pull
end

---------------------------------------------------------------------------
-- More taunts for the kinds in Foes.lua
---------------------------------------------------------------------------

local MORE = {
    Any = { "You've been staring at me. Stop.", "Hold still. This won't take long.", "Don't run. It's embarrassing.",
        "I've had a long day. You're the last bit of it.", "You'll do.", "Easy now. Or not easy. Your choice." },
    Undead = { "Bones rattle when they're scared, you know.", "Whoever raised you did a poor job.",
        "Go back to sleep, old thing.", "You're missing a jaw. Talk anyway.", "The grave wants you back.",
        "Dead once. Twice is easy." },
    Demon = { "The Legion sent you? It must be short-staffed.", "Horns don't impress me.", "This world isn't yours to burn.",
        "I've seen imps with more menace.", "Your master's leash is showing.", "Come and burn, then." },
    Dragonkin = { "Your mother wouldn't be proud.", "All those scales and still nervous.", "Fly off, or stand and fight.",
        "I'll have one of those scales for my shield.", "The flights will forget you.", "Roar louder. I can't hear you." },
    Elemental = { "Nobody bound you properly, did they?", "Go back to your plane.", "You're just a temper with no body.",
        "I'll scatter you.", "A shaman would be ashamed of you.", "Rage all you like." },
    Giant = { "I'll climb you if I have to.", "Knees first. Then the rest.", "The ground shakes. I don't.",
        "You'll make a fine bridge.", "All that height and no sense.", "Bend down. I want to see your face." },
    Mechanical = { "Who wound you up?", "One good kick and you're spare parts.", "Gnomes built better than you.",
        "You're leaking oil.", "I'll find your off switch.", "Tick, tick. Come on." },
    Beast = { "Nothing personal, animal.", "Go home to your den.", "You're on my road.", "Bare your teeth all you like.",
        "Wild thing. Come on.", "Easy, now. Easy." },
    Spider = { "Your web's in my way.", "Skitter over here.", "All those eyes and you still didn't see me coming.",
        "Mind your fangs.", "Stop dangling and fight.", "I've burned bigger webs than yours." },
    Raptor = { "Hiss at me again.", "Your pack's not here to help.", "Run. I'm faster than I look.", "Claws and nerves.",
        "Quit pacing.", "Show me how you hunt." },
    Wolf = { "Down, boy.", "Bark at someone else.", "I've tamed worse than you.", "Your teeth are blunt.",
        "No moon to howl at here.", "The pack's run off. Just you now." },
    Bear = { "Back to your cave.", "Nap's over.", "Stand up tall, then.", "Big claws. Bigger mistake.",
        "I'll take that fur.", "Hibernate on someone else." },
    Crocolisk = { "Leave the riverbank.", "Your teeth are crooked.", "I'll have a new belt out of you.",
        "Wide jaws, small brain.", "Swim away while you can.", "Thick skin. Not thick enough." },
    Murloc = { "Gurgle louder.", "Back to the surf.", "Your whole village is next.", "You flop like a trout.",
        "Stop shrieking.", "You smell of fish and bad ideas." },
    Kobold = { "Mind your candle.", "Dig somewhere else.", "Tiny miner.", "Your tunnels are mine now.", "Stop yipping.",
        "Your candle's going out." },
    Gnoll = { "Sit, dog.", "Heel.", "Hogger isn't coming.", "Mangy and loud.", "Chew on this, gnoll.", "Stop drooling." },
    Trogg = { "Squat little thing.", "Crawl back under the mountain.", "You're uglier than the cave.", "Dig, trogg.",
        "Stone-skinned and stupid.", "Uldaman wants you back." },
    Ogre = { "One head or two? Doesn't matter.", "Big and dumb. Come here.", "Your club's bigger than your brain.",
        "Lumber over, then.", "Stop dribbling.", "Me smash? You wish." },
    Harpy = { "Mind your talons.", "Shrill thing.", "Get off your perch.", "Squawk at me again.", "Plucked soon.",
        "Your nest's next." },
    Centaur = { "Stop prancing.", "Gallop off while you can.", "Your clan's a disgrace.", "Rear up, then.",
        "Hooves, horns and no manners.", "I'll take your bow." },
    Quilboar = { "Stop rooting about.", "Thorns don't scare me.", "Grunt at me, then.", "Your warren's next.",
        "Snout up.", "Mud-wallower." },
    Naga = { "Back to the deep.", "Your scales are dull.", "Stop hissing.", "Six arms, no sense.",
        "The sea won't save you.", "Come out of the shallows." },
    Satyr = { "Hooves and horns. How original.", "The night elves remember you.", "You traded your soul for horns.",
        "Hop over here.", "Fel-stained goat.", "Your forest's done with you." },
    Defias = { "VanCleef's not paying you.", "Red bandana, red face.", "Bandits in Westfall. Again.",
        "The Brotherhood's a joke.", "Steal from someone else.", "Mask off. Let's see you." },
    Scarlet = { "Your crusade's mad.", "Burn this, zealot.", "Red tabard, bad ideas.", "Pray harder.",
        "Not everyone's undead, you fools.", "The Light's ashamed of you." },
    Syndicate = { "Alterac's crown is dust.", "Hired knife.", "Thieves hiding in the hills.", "Your Syndicate's bankrupt.",
        "Pick a pocket. Not mine.", "Come out of the shadows." },
    DarkIron = { "Your emperor's a coward.", "The fire's gone to your head.", "The mountain remembers what you did.",
        "Sooty little rebel.", "Your forges are going out.", "Thaurissan's done for." },
    Bloodsail = { "Back to your ship.", "Sail off, pirate.", "Your parrot's braver than you.",
        "Booty Bay sends its regards.", "Rum-soaked rat.", "Scuttle this." },
    Venture = { "Stop cutting my trees.", "Your boss won't pay for the funeral.", "A hard hat won't help.",
        "Greedy little goblin.", "Your shredder's not here.", "What's my cut, then?" },
    Troll = { "Stop cackling.", "Your tribe's next.", "Tusks up, then.", "Mind your hex.", "Zul'jin isn't coming.",
        "Grow that back." },
    Furbolg = { "Sorry, big one. Come on.", "Your tribe's lost its way.", "Paws up.", "Hairy and angry.",
        "I'll have your totem.", "Maul me, then." },
    Worgen = { "Bad wolf.", "Fetch this.", "Arugal's leash is long.", "Sit, wolf.", "The curse doesn't scare me.",
        "Show me your fangs." },
    Twilight = { "Your hammer's falling on you.", "Cho'gall's nonsense.", "Pray to nothing.",
        "End of the world? End of you.", "Chant all you like.", "Mad as a sack of cats." },
    BurningBlade = { "Your blade's dull.", "Fel fire won't save you.", "Gul'dan's fools.", "Sell another soul.",
        "The demons left you here.", "Burn yourself." },
    CultDamned = { "Your plague's weak.", "Kel'Thuzad's fools.", "Bones and robes.", "Raise yourself, then.",
        "Your master's forgotten you.", "Plague-lover." },
    Blackrock = { "Your warchief's a fraud.", "Rend's dog.", "Black armour, black heart.", "Your Horde's dead.",
        "Blackrock trash.", "Come on, grunt." },
    Whelp = { "Go find your mother.", "Little firebreath.", "Puff all you like.", "Your wings are too small.",
        "Scaly little pest.", "Sneeze fire somewhere else." },
    Boar = { "Snout first, then.", "Charge, you hog.", "I'm hungry. You're dinner.", "Little tusks.", "Pig-headed.",
        "Dig your hooves in." },
    Cat = { "Stop prowling.", "Purr for me.", "Fangs out, then.", "Big kitty.", "No pouncing.", "Whiskers and spite." },
    Bat = { "Stop flapping.", "Leathery little pest.", "Back up to the ceiling.", "Echo this.", "Shriek, then.",
        "Too many teeth for a bird." },
    Scorpid = { "Tail down.", "Claws and a stinger. Fancy.", "Crawl back under the sand.", "Pinch me, then.",
        "Skitter over.", "Desert pest." },
    ["Carrion Bird"] = { "Circle somewhere else.", "Not dinner yet.", "Bald-headed scavenger.", "Pick at someone else.",
        "Dive, then.", "Bone-picker." },
    Gorilla = { "Beat your chest, then.", "Big ape.", "Banana thief.", "Throw something.", "Knuckle-dragger.",
        "Hairy brute." },
    Hyena = { "Cackle, then.", "Stop laughing.", "Scavenger trash.", "Mangy mutt.", "Your pack's run.",
        "Laughing at nothing." },
    Owl = { "Stop staring.", "Hoot, then.", "Feathers everywhere soon.", "Night bird.", "Swoop at me.",
        "Big-eyed nuisance." },
    Tallstrider = { "Kick, then.", "Stop strutting.", "Silly legs.", "Run on those stilts.", "Bird-brain.",
        "Peck at me, then." },
    Turtle = { "Your shell won't save you.", "Snap, then, slowcoach.", "Out you come.", "Slowest fight of my life.",
        "Hard back, soft head.", "I've got all day." },
    ["Wind Serpent"] = { "Stop slithering in the air.", "Breathe lightning, then.", "Feathered worm.", "Sky snake.",
        "Down here.", "Spark at me, snake." },
    Crab = { "Clack at me.", "Shell-back.", "Scuttle off.", "Pinch, then.", "Claws up, crab.", "Dinner." },
}
for key, extra in pairs(MORE) do
    local entry = F[key]
    if type(entry) == "table" and type(entry.Taunt) == "table" then
        local have = {}
        for _, line in ipairs(entry.Taunt) do have[line] = true end
        for _, line in ipairs(extra) do
            if not have[line] then entry.Taunt[#entry.Taunt + 1] = line; have[line] = true end
        end
    end
end

---------------------------------------------------------------------------
-- Taunts about the moment (Taunt button, keybind, /mono taunt at a creature)
---------------------------------------------------------------------------

Data.FoeTauntContext = {
    -- It's hitting a friend in your group ({ally})
    Protect = {
        "Leave {ally} alone. Look at me.",
        "Off {ally}. Now.",
        "Hey. Wrong target.",
        "You want {ally}? Go through me.",
        "Over here. {ally}'s busy.",
        "Pick on someone who hits back.",
        "Step back, {ally}. I've got it.",
        "Eyes on me, not {ally}.",
        "That's my friend you're hitting.",
        "Turn around. I'm the problem.",
        "Not {ally}. Me.",
        "Get your claws off them.",
    },
    -- It's casting a spell
    Casting = {
        "Stop waving your hands.",
        "Finish that spell. I dare you.",
        "No spells. Fight properly.",
        "Mumbling won't save you.",
        "I'll shut that mouth before you finish.",
        "Casting? At me? Brave.",
        "Whatever that is, it won't work.",
        "Keep chanting. I'm coming anyway.",
        "Hands down.",
        "Not that spell. Not today.",
        "Interrupt that.",
        "Magic tricks. Lovely.",
    },
    -- It's nearly dead
    Finish = {
        "Nearly done, you.",
        "One more.",
        "You're running out of fight.",
        "Stay down this time.",
        "Wobbling, are we?",
        "Not long now.",
        "Last legs.",
        "Lie down. It's easier.",
        "You're done. You just don't know it.",
        "One good hit left in me. For you.",
        "Almost over.",
        "Give up. Please.",
    },
    -- You're badly hurt
    Hurt = {
        "I'm still standing.",
        "Is that all? I've bled worse.",
        "You'll have to hit harder.",
        "Hurt? Yes. Done? No.",
        "Not dead yet.",
        "Lucky hits. That's all.",
        "I've got one more in me.",
        "Bleeding doesn't make me slower.",
        "You'll go down first.",
        "Scratches.",
        "Still here.",
        "Keep swinging. I'll keep standing.",
    },
    -- A rare creature
    Rare = {
        "I've heard about you, {mob}.",
        "So you're the one.",
        "Rare, are you? Not for long.",
        "I've been looking for you.",
        "They say you're hard to find. Found you.",
        "Your head's worth a fair bit.",
        "Every hunter in the zone wants you. I got here first.",
        "A legend, they said. Let's see.",
        "You're the reason I came this way.",
        "One of a kind. Let's keep it that way.",
    },
    -- An elite
    Elite = {
        "Big one. Good.",
        "They said you'd be tough.",
        "Finally, a proper fight.",
        "You look important.",
        "Elite? I'll be the judge of that.",
        "Big and proud. Come on.",
        "I like a challenge.",
        "Let's see what makes you special.",
        "You'll take a while. That's fine.",
        "All that armour. I'll find the gap.",
    },
    -- It's far above your level
    Bigger = {
        "I know you're bigger. I don't care.",
        "This is a bad idea. Come on, then.",
        "You're way out of my league. Good.",
        "Brave or daft? We'll see.",
        "Everyone's got to start somewhere.",
        "Bigger than me. Slower too, I hope.",
        "If I go down, I go down swinging.",
        "I'm not running. Yet.",
        "You've got a few years on me. Doesn't matter.",
        "Big mistake. Probably mine.",
    },
    -- It's far below your level
    Tiny = {
        "Run along, little one.",
        "You're not worth the swing.",
        "Go home. Grow up a bit.",
        "Really? You?",
        "I've stepped on bigger.",
        "Brave little thing.",
        "Shoo.",
        "Not today, small fry.",
        "I'll go easy. No, I won't.",
        "You should have run.",
    },
    -- A spellcaster by name, not casting right now
    Caster = {
        "Put the staff down.",
        "Robes won't stop a blade.",
        "Spell-flinger. Come here.",
        "Get your book out. It won't help.",
        "I'm closer than you'd like.",
        "Too slow to cast.",
        "Mages fold fast up close.",
        "Fancy hands. Weak arms.",
        "What's the spell for this?",
        "Should have studied swords.",
    },
    -- You've pulled a lot of these here ({count})
    Again = {
        "Another one? That's {count}.",
        "{count} of you so far. Keep coming.",
        "You all look the same.",
        "Your friends tried this. Ask them how it went.",
        "Same face, same ending.",
        "I'm counting, you know. You're {count}.",
        "Didn't the others warn you?",
        "Back again? Different one. Same result.",
        "How many of you are there?",
        "I'll run out of patience before you run out of friends.",
    },
    -- It hasn't noticed you yet
    Unaware = {
        "Hey. You.",
        "Look this way.",
        "Wake up.",
        "Over here.",
        "Behind you.",
        "Excuse me.",
        "Hello there. Bad news.",
        "Turn around.",
        "Ready or not.",
        "Surprise.",
    },
    -- The creature that killed you last ({mob})
    Revenge = {
        "Remember me?",
        "You again. Good.",
        "I've been waiting for this.",
        "Last time was luck.",
        "You killed me once. Never again.",
        "Round two, {mob}.",
        "I came back for you.",
        "My turn.",
        "I don't forget a face.",
        "Let's settle it.",
    },
}
