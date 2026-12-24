--[[
    Monologue Data Module: Raids
    PURE DATA TABLE. Lines for the raids themselves (the bosses are in BossLore.lua,
    BossTalk.lua and BossMore.lua).

    Data.Raids["Raid Name"] = {
        aliases = { other names the client may report },
        Enter  = {...},     -- zoning in (held for your next key press, like a dungeon's)
        Inside = {...},     -- Say something while you're in there
        Alliance = {...}, Horde = {...},          -- Inside lines for one side only
        Races = { Dwarf = {...} }, Classes = { MAGE = {...} },   -- Inside lines for who you are
    }

    WoW Forever canon only: Classic Azeroth. Naxxramas floats over the Plaguelands.
    Plain English: the race accent is added on top. {dungeon} is the raid's name.
--]]

local Data = MonologueEngine.Data
Data.Raids = Data.Raids or {}
local R = Data.Raids

R["Molten Core"] = {
    Enter = {
        "The heat hits like a wall. This is Ragnaros's house.",
        "Molten Core. Keep your fire resistance on and your head down.",
        "Lava on every side. Watch where you step.",
        "The Firelord sleeps under all this. Let's wake him properly.",
        "Douse the runes as we go. The Waterlords are counting on us.",
        "Down past the Dark Irons and into the fire. Here we are.",
    },
    Inside = {
        "Thaurissan called the Firelord up and it cost his people everything.",
        "Mind the core hounds. Kill them together or they get back up.",
        "Every rune we douse weakens the Firelord's hold on this place.",
        "Majordomo Executus runs this place for his master. He won't run it long.",
        "Duke Hydraxis gave us the water. Don't waste it.",
        "The rock itself is angry down here.",
        "Lava surgers. Stay off the edges.",
        "My boots are smoking. That can't be good.",
        "Somewhere below us, Ragnaros is waiting for his summons.",
        "Sulfuras is down here somewhere, in a burning hand.",
        "Firelords, giants, hounds. All of them his.",
        "Even the air tastes of ash.",
    },
    Races = {
        Dwarf = { "My cousins' greed lit this fire. We'll be the ones to put it out." },
        Tauren = { "The earth mother weeps for what burns here." },
    },
    Classes = {
        SHAMAN = { "The fire here isn't wild. It's been enslaved. Can you feel it?" },
        MAGE = { "Frost spells are worth their weight in gold down here." },
        WARLOCK = { "Imps would feel right at home. I don't." },
    },
}

R["Onyxia's Lair"] = {
    Enter = {
        "The Wyrmbog. Onyxia's lair is through here.",
        "Her whelps are everywhere. Stay off the eggs.",
        "Dustwallow's worst secret, right at the end of this cave.",
        "Mind your feet. Those eggs hatch.",
        "Get your amulet out. She's expecting company.",
        "Smells of sulphur and old bones. We're close.",
    },
    Inside = {
        "When she takes to the air, spread out. Her breath fills the whole cave.",
        "Watch the eggs on the walls. Whelps by the dozen.",
        "If she breathes deep, find a wall to hide behind.",
        "She's been playing at court for years. Down here she's just a dragon.",
        "Bones of everyone who came before us. Some still in their armor.",
        "Stay off her tail and stay out of her face.",
        "The Black Dragonflight never fights fair.",
        "Her head would look good above a city gate.",
        "This is where she sleeps when she isn't plotting.",
        "Count the treasure later. Live first.",
    },
    Alliance = {
        "Lady Prestor sat beside the regent for years, and this is what she really is.",
        "Marshal Windsor gave everything to unmask her. We finish it for him.",
        "Stormwind's court was full of her whispers.",
    },
    Horde = {
        "The Warchief knows what she really is now. He wants her head.",
        "She's been stirring up trouble for the Horde for years. No more.",
        "Her kin in the marsh have been raiding our outposts. That ends here.",
    },
    Races = {
        Human = { "She sat in our king's court and whispered in Bolvar's ear. I want her gone." },
        Orc = { "Her father's schemes helped chain the red dragons to my clan's old masters. I remember." },
    },
    Classes = {
        WARRIOR = { "Keep her facing the wall. Whatever happens, keep her facing the wall." },
        ROGUE = { "Treasure piles everywhere. I'm not touching any of it. Probably." },
    },
}

R["Blackwing Lair"] = {
    aliases = { "Blackwing's Lair" },
    Enter = {
        "Top of Blackrock Spire. Nefarian's own halls.",
        "Blackwing Lair. Every experiment he's ever run is waiting up here.",
        "Lord Victor Nefarius knows we're coming. He always does.",
        "Smell that? Something dead and something burning.",
        "The black dragonflight's last stronghold on this mountain. Let's go.",
        "Stay sharp. His lab tricks start right away.",
    },
    Inside = {
        "He's breeding a new flight up here. Every colour at once.",
        "Vaelastrasz was red once. Look what Nefarian did to him.",
        "The suppression devices. Turn them off before they turn us off.",
        "Razorgore's eggs. Smash them all and keep moving.",
        "Chromaggus has five breaths. Pray we only meet two of them.",
        "Those drakonid were bred for this. So were we, really.",
        "Every bone in these halls was once something's experiment.",
        "This is where the black dragonflight hatches its worst ideas.",
        "Mind the vents. Blackwing's built to kill whoever walks in.",
        "There's chromatic blood on the floor. Don't step in it.",
    },
    Races = {
        Dwarf = { "Dark Irons below, dragons above. This mountain was ours once." },
        Orc = { "The Blackrock clan held these halls. Now dragons rule them." },
    },
    Classes = {
        PRIEST = { "He calls out each of our classes. Be ready when he says 'priest'." },
        HUNTER = { "He'll break my bow when he calls on hunters. I've got spares." },
        DRUID = { "When he calls on druids, I turn into a cat. He thinks that's funny." },
    },
}

R["Zul'Gurub"] = {
    Enter = {
        "Zul'Gurub. Hakkar's temple city, right in the jungle.",
        "The Gurubashi capital. Their priests have gone mad for the Blood God.",
        "The Zandalari asked us here. Let's not disappoint them.",
        "Snakes, spiders, bats, panthers. Every high priest has a pet.",
        "Drums in the jungle. They know we're here.",
        "Into the city of the Blood God. Mind the bridges.",
    },
    Inside = {
        "Hakkar's priests each serve an animal god. Kill the priest, free the loa.",
        "The Edge of Madness changes every few weeks. Never know who's there.",
        "Jin'do the Hexxer. Kill his totems before you try anything else.",
        "Mind the snakes in the water. They come up fast.",
        "Bloodlord Mandokir rides a raptor. Don't let it see you level up.",
        "The Zandalari want Hakkar gone before he spreads.",
        "Blood on the altars. Fresh blood.",
        "Every bridge here creaks like it's about to drop.",
        "Mind the trees. Bats like to hang in them.",
        "This was the greatest troll city in the south. Look at it now.",
    },
    Races = {
        Troll = { "My people's oldest gods are chained here. We'll set them free." },
        NightElf = { "The trolls once held most of this world. This is what's left of their empire." },
    },
    Classes = {
        PRIEST = { "Hakkar's priests serve blood. Mine serve the Light. We'll see who wins." },
        SHAMAN = { "The loa are crying out. Can't you hear them?" },
    },
}

R["Ruins of Ahn'Qiraj"] = {
    aliases = { "Ahn'Qiraj Ruins" },
    Enter = {
        "Past the Scarab Wall. The ruins of Ahn'Qiraj.",
        "The gate's open, and now the war comes home to them.",
        "Sand and bugs and old stone. Silithus at its finest.",
        "The Cenarion Circle has people in here. Let's find them.",
        "General Rajaxx holds the outer ruins. He's had it his way long enough.",
        "The gong rang, and here we are. No turning back.",
    },
    Inside = {
        "The qiraji have been waiting a thousand years for this.",
        "Lieutenant General Andorov and his Kaldorei are holding the line. Help them.",
        "Ossirian has a crystal weakness. Pull him to the right one.",
        "Moam eats mana. Keep yours low near him.",
        "Buru wants to crush one of us. Make it someone fast.",
        "Bugs in the sand, bugs in the walls, bugs in my boots.",
        "These ruins were a city, once. A city of insects.",
        "The silithid hive goes deeper than anyone's mapped.",
        "Keep an eye on the dunes. They move.",
        "The War of the Shifting Sands started here. We'll end it here.",
    },
    Races = {
        NightElf = { "My people sealed this place behind the Scarab Wall a thousand years ago. Fandral's son died in that war." },
        Tauren = { "The Cenarion Circle sent us. The earth here is sick." },
    },
    Classes = {
        DRUID = { "The Cenarion Circle remembers this war. Every druid does." },
        MAGE = { "Moam eats magic. I'm keeping my distance." },
    },
}

R["Temple of Ahn'Qiraj"] = {
    aliases = { "Ahn'Qiraj Temple", "Ahn'Qiraj" },
    Enter = {
        "The temple of Ahn'Qiraj. Something old sleeps below us.",
        "This is the qiraji heart. C'Thun is at the bottom of it.",
        "Prophet Skeram first. He likes to split into three.",
        "The bronze dragons are prisoners here. We're getting them out.",
        "Nothing about this place feels right.",
        "Deep breath. This is what the War of the Shifting Sands was about.",
    },
    Inside = {
        "The emperors are twins. Keep them apart or they heal each other.",
        "Princess Huhuran poisons the whole group. Keep the cures ready.",
        "Viscidus can be frozen and shattered. Mages, you know what to do.",
        "Ouro tunnels under the sand. Watch the ground.",
        "C'Thun's eye sees everything in this place.",
        "The bronze dragons here are Nozdormu's own brood, imprisoned for centuries.",
        "Whispers in the walls. Ignore them.",
        "Every corner of this temple was built for something that isn't us.",
        "Fankriss breeds worms faster than we can kill them.",
        "My head aches just from being down here.",
    },
    Races = {
        NightElf = { "My ancestors sealed this evil away. We came back to finish it." },
        Troll = { "Even the oldest loa would fear what's under this temple." },
    },
    Classes = {
        PRIEST = { "The whispers tug at my mind. The Light keeps them out. Mostly." },
        PALADIN = { "There's no Light down here. I'll have to bring my own." },
        WARLOCK = { "I've heard demons whisper. This is something older." },
    },
}

R["Naxxramas"] = {
    Enter = {
        "Naxxramas. Kel'Thuzad's necropolis, floating over the Plaguelands.",
        "The Argent Dawn got us in. Let's make it count.",
        "Four quarters and a frost wyrm. Then Kel'Thuzad himself.",
        "The air in here is dead. Stale and cold.",
        "Light's Hope sent us up. Let's bring Light into this place.",
        "Spiders, plague, knights or constructs. Pick a wing.",
    },
    Inside = {
        "Anub'Rekhan's wing is full of webs. Mind your feet.",
        "The plague quarter. Don't breathe deep.",
        "The Four Horsemen were heroes once. Mograine among them.",
        "Patchwerk wants to play. Keep your healers up.",
        "Sapphiron's lair is where the cold is worst.",
        "This place was built for one thing: spreading the plague.",
        "Every corridor smells of death and old stone.",
        "Kel'Thuzad was a man once. A Kirin Tor mage. He chose this.",
        "The constructs are stitched from the dead of Lordaeron.",
        "When the necropolis falls, the Plaguelands breathe easier.",
    },
    Alliance = { "Lordaeron was ours. This floating tomb is what's left of it." },
    Horde = { "The Forsaken want this place torn down stone by stone." },
    Races = {
        Scourge = { "I know these halls. Kel'Thuzad's power made me what I am. Now I'll unmake him." },
        Human = { "Stratholme is just below us. I can't forget what happened there." },
    },
    Classes = {
        PALADIN = { "The Light burns bright here. The dead don't like it." },
        PRIEST = { "The Light has never been needed so much as here." },
        MAGE = { "Kel'Thuzad was one of Dalaran's best. I'd rather not end like him." },
    },
}
