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
        Dwarf = {
            "My cousins' greed lit this fire. We'll be the ones to put it out.",
            "Thaurissan wanted a weapon, and he got a master. Serves him right.",
            "I've stood by forges all my life, and I've never felt heat that hated me.",
        },
        Tauren = {
            "The earth mother weeps for what burns here.",
            "Fire has its place in the world. This is not it.",
            "I left my totem by the door. It did not want to come in.",
        },
    },
    Classes = {
        SHAMAN = {
            "The fire here isn't wild. It's been enslaved. Can you feel it?",
            "Every flame in here bends toward him. They haven't any choice.",
            "I asked the fire to let us pass. It screamed.",
        },
        MAGE = {
            "Frost spells are worth their weight in gold down here.",
            "I'm freezing things as fast as I can, and they're still melting.",
            "Don't anybody ask me for a fire spell. Look around you.",
        },
        WARLOCK = {
            "Imps would feel right at home. I don't.",
            "My imp wants to stay. We're going to have words about that.",
            "I know a thing or two about burning, and I'd still like to leave.",
        },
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
        Human = {
            "She sat in our king's court and whispered in Bolvar's ear. I want her gone.",
            "I bowed to her once, in the keep. I've felt sick about it ever since.",
            "She smiled at all of us while Westfall starved.",
        },
        Orc = {
            "Her father's schemes helped chain the red dragons to my clan's old masters. I remember.",
            "My people were sold to dragons before. Never again.",
            "Hang her head over the gate at home, and let every orc walk under it.",
        },
    },
    Classes = {
        WARRIOR = {
            "Keep her facing the wall. Whatever happens, keep her facing the wall.",
            "If she turns round, that's my fault. So she's not turning round.",
            "Let her look at me. Only at me.",
        },
        ROGUE = {
            "Treasure piles everywhere. I'm not touching any of it. Probably.",
            "I've found the soft spot behind the knee. Everything's got one.",
            "There's a tail on this end, and I've met it once already.",
        },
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
        Dwarf = {
            "Dark Irons below, dragons above. This mountain was ours once.",
            "My people cut these stairs. Look what's walking on them.",
            "I don't mind the dragons so much as what they've done to the stonework.",
        },
        Orc = {
            "The Blackrock clan held these halls. Now dragons rule them.",
            "Those orcs up here bred dragons for him and called it honor.",
            "My clan wore chains like these. I'd know the sound anywhere.",
        },
    },
    Classes = {
        PRIEST = {
            "He calls out each of our classes. Be ready when he says 'priest'.",
            "If my healing starts to hurt, tell me fast. He can do that.",
            "I've never prayed on top of a volcano before. It focuses the mind.",
        },
        HUNTER = {
            "He'll break my bow when he calls on hunters. I've got spares.",
            "My pet doesn't like the smell up here, and she's fond of bad smells.",
            "That's a lot of wings. I'll start with the closest.",
        },
        DRUID = {
            "When he calls on druids, I turn into a cat. He thinks that's funny.",
            "Nature never made anything with five colours of scale. He did.",
            "There's nothing growing up here. Not even moss.",
        },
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
        Troll = {
            "My people's oldest gods are chained here. We'll set them free.",
            "My grandmother would spit if she saw what they feed him in here.",
            "These stones know my blood. I'd like them not to taste it.",
        },
        NightElf = {
            "The trolls once held most of this world. This is what's left of their empire.",
            "We fought their empires when the world was young. I'd hoped it was finished.",
            "They carved serpents over every door. Nobody thought to ask why.",
        },
    },
    Classes = {
        PRIEST = {
            "Hakkar's priests serve blood. Mine serve the Light. We'll see who wins.",
            "They bleed for him, and he only ever gets thirstier.",
            "I know what real faith sounds like, and it isn't that chanting.",
        },
        SHAMAN = {
            "The loa are crying out. Can't you hear them?",
            "Bat, snake, spider, tiger, panther. They're tied up in there like dogs.",
            "The spirits here are so old that they've forgotten how to be asked nicely.",
        },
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
        NightElf = {
            "My people sealed this place behind the Scarab Wall a thousand years ago. Fandral's son died in that war.",
            "I know some of the names carved by that wall.",
            "Valstann Staghelm was torn apart in front of his father. I was told that as a child.",
        },
        Tauren = {
            "The Cenarion Circle sent us. The earth here is sick.",
            "The silithid eat the land from underneath, where it can't cry out.",
            "I walk with the Circle on this one. The earth asked us to.",
        },
    },
    Classes = {
        DRUID = {
            "The Cenarion Circle remembers this war. Every druid does.",
            "I've looked for one green thing since we came in. There isn't one.",
            "We sealed this once, with roots and stone. Roots don't hold forever.",
        },
        MAGE = {
            "Moam eats magic. I'm keeping my distance.",
            "That obsidian's soaking up every spark I throw at it.",
            "I've read about this city. The books were far too cheerful.",
        },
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
        NightElf = {
            "My ancestors sealed this evil away. We came back to finish it.",
            "They sang about this war to me when I was little. It wasn't a lullaby.",
            "Ten thousand years of watching the wrong things, and this was under us all along.",
        },
        Troll = {
            "Even the oldest loa would fear what's under this temple.",
            "The loa went quiet when we came down the stairs. All of them.",
            "My people fought these bugs when we had an empire. We didn't tell nice stories about it.",
        },
    },
    Classes = {
        PRIEST = {
            "The whispers tug at my mind. The Light keeps them out. Mostly.",
            "It knows my name, and it uses my mother's voice to say it.",
            "If I start talking and it isn't to you, shake me.",
        },
        PALADIN = {
            "There's no Light down here. I'll have to bring my own.",
            "I've said the same prayer four times, and something keeps answering. It isn't the Light.",
            "Stay close to me. I'll hold this little bit of light as long as I can.",
        },
        WARLOCK = {
            "I've heard demons whisper. This is something older.",
            "My demons won't go any further. I've never seen them frightened before.",
            "It made me an offer just now. I didn't like how good it was.",
        },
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
    Alliance = {
        "Lordaeron was ours. This floating tomb is what's left of it.",
        "These were our neighbours. They deserve better than stitches and straw.",
        "We left Lordaeron to this. I'd like to start putting it right.",
    },
    Horde = {
        "The Forsaken want this place torn down stone by stone.",
        "The Dark Lady broke free of this place's masters. We've come to settle it for her.",
        "They'd put every one of us on a slab in here. Burn it down.",
    },
    Races = {
        Scourge = {
            "I know these halls. Kel'Thuzad's power made me what I am. Now I'll unmake him.",
            "Somewhere in here there's a table with my name on it. I want to break it.",
            "He's whispering to me. I've told him I'm busy.",
        },
        Human = {
            "Stratholme is just below us. I can't forget what happened there.",
            "I keep checking the faces. I can't stop myself.",
            "My father was a farmer up here. He ate the bread.",
        },
    },
    Classes = {
        PALADIN = {
            "The Light burns bright here. The dead don't like it.",
            "Those four carried hammers like mine. It could have been any of us.",
            "The Ashbringer's in here somewhere, and it's been turned.",
        },
        PRIEST = {
            "The Light has never been needed so much as here.",
            "I can't save them. I can let them go. That'll have to do.",
            "There's someone weeping behind that wall, and I don't think they're alive.",
        },
        MAGE = {
            "Kel'Thuzad was one of Dalaran's best. I'd rather not end like him.",
            "He told Dalaran it was research. That's how it always starts.",
            "It's his cold, not winter's. I can't turn it the way I'm used to.",
        },
    },
}
