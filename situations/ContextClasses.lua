--[[
    Monologue Data Module: your class's own lines for where you are and when
    PURE DATA TABLE. Loaded after situations/ContextRaces.lua. Follow docs/VOICE_GUIDE.md.

    ClassContext [classFile] = { Morning, Day, Evening, Night, Wilds, Town, City, Inn, Indoors }
    Idle lines in the class's working voice. They share the turn with the shared pools and
    your race's lines (see the top of situations/ContextRaces.lua). Time lines are said
    outdoors only.

    Every race of the class says these, of either faction, so no homeland, people or faith
    of one race: Undead Paladins, Dwarf and Skyborne Shamans and Skyborne Druids included.
    WoW Forever canon only.
--]]

local Data = MonologueEngine.Data

Data.ClassContext = {
    WARRIOR = {
        Morning = {
            "Stiff shoulders. Every single morning.",
            "Sharpen first. Then eat.",
            "Mail's cold this early. Bites right through.",
        },
        Day = {
            "Hot in the plate. Hot in everything.",
            "Good day for drills.",
            "Strap's loose. Hold on.",
        },
        Evening = {
            "Oil the mail before it rusts.",
            "Long day. My shield arm knows it.",
            "A good meal, then a whetstone.",
        },
        Night = {
            "I sleep in my armour. Old habit.",
            "Keep the blade where I can reach it.",
            "Dark's no reason to stop. Just a reason to look harder.",
        },
        Wilds = {
            "Good open ground for a fight.",
            "Plenty of room to swing out here.",
            "Keep your eyes on the ridges.",
        },
        Town = {
            "Smithy first. This blade's notched.",
            "Somebody here has a training dummy, I hope.",
            "Militia's thin. I could teach them a thing or two.",
        },
        City = {
            "Shiny armour everywhere. Never seen a fight.",
            "The arms trainer here owes me a bout.",
            "Too crowded to draw steel. Pity.",
        },
        Inn = {
            "Back to the wall. Always.",
            "Two plates of whatever's hot.",
            "Arm wrestling? Later, maybe.",
        },
        Indoors = {
            "No room to swing in here.",
            "Narrow. Good place to hold a line.",
            "Doorways are where fights are won.",
        },
    },

    PALADIN = {
        Morning = {
            "Prayers first. Then the road.",
            "The Light rises with the day.",
            "Polish the hammer. Polish the vow.",
        },
        Day = {
            "Steady work, honest heat.",
            "Somebody needs help today. Somebody always does.",
            "Plate in the sun. A penance of sorts.",
        },
        Evening = {
            "A vigil soon. I'll keep it.",
            "Thank the Light for one more day.",
            "Dusk. A good hour for reflection.",
        },
        Night = {
            "The Light doesn't sleep. Nor do I, much.",
            "A long vigil, but a quiet one.",
            "Darkness is just an absence. I can fill it.",
        },
        Wilds = {
            "The Light walks every road.",
            "The Silver Hand rode roads like this, once.",
            "Plenty of evil hides in empty country.",
        },
        Town = {
            "Ordinary people. Worth protecting.",
            "Someone here needs a healer. I can tell.",
            "A small chapel would do this town good.",
        },
        City = {
            "So many souls. So much to guard.",
            "Corruption loves a crowd.",
            "Every alley hides someone in trouble.",
        },
        Inn = {
            "One cup, no more.",
            "Even a vow needs a hot meal.",
            "I'll pay for the table. Keep it quiet.",
        },
        Indoors = {
            "Close quarters. Keep your shield up.",
            "The Light's the same under a roof.",
            "Dim. Let me fix that.",
        },
    },

    HUNTER = {
        Morning = {
            "Fresh tracks at first light. Best time.",
            "My pet's been awake an hour, grumbling.",
            "Dew on the grass shows every footprint.",
        },
        Day = {
            "Game hides from the midday heat. So should we.",
            "Wind's shifting. Mind your scent.",
            "Check the bowstring. Heat loosens it.",
        },
        Evening = {
            "Dusk hunters are coming out. Careful.",
            "Clean the kill, then supper.",
            "Good light for a long shot. Soft.",
        },
        Night = {
            "My pet hears things I can't.",
            "Eyes glowing in the brush. Count them.",
            "Fewer arrows in the dark. Make them count.",
        },
        Wilds = {
            "Tracks everywhere. Busy country.",
            "Plenty of game out here.",
            "Upwind. Always upwind.",
        },
        Town = {
            "Stable's round the back. Good.",
            "Need arrows. Lots of arrows.",
            "Townsfolk keep staring at my pet.",
        },
        City = {
            "Too many smells. My pet's going mad.",
            "Nobody in a city knows how to skin a boar.",
            "Keep close. Don't chase the pigeons.",
        },
        Inn = {
            "Don't feed it from the table.",
            "My pet sleeps by the door. Nobody argue.",
            "Real meat, cooked properly. Lovely.",
        },
        Indoors = {
            "Animals hate walls. So do I.",
            "Poor room for shooting.",
            "Short sight lines. I don't like it.",
        },
    },

    ROGUE = {
        Morning = {
            "Too bright. Too early.",
            "Mornings are for people with clean consciences.",
            "Check the pockets. Yes, everything's mine.",
        },
        Day = {
            "Broad daylight. Very inconvenient.",
            "Hide in plain sight. Best trick there is.",
            "Crowds at noon are good for business.",
        },
        Evening = {
            "Shadows are getting longer. Good.",
            "Almost my hour.",
            "Sharpen the little knives now. Quiet work later.",
        },
        Night = {
            "Good dark. Very good dark.",
            "Every lock looks friendlier now.",
            "Soft boots, quiet feet.",
        },
        Wilds = {
            "No pockets to pick out here.",
            "Bandit country. I'd know.",
            "Good ground for an ambush. Just saying.",
        },
        Town = {
            "Back door, side window, roof.",
            "Somebody here's got secrets. Everybody does.",
            "The guard changes on the hour. Noted.",
        },
        City = {
            "Mind your purse. Not from me. Probably.",
            "Ravenholdt would love a city like this.",
            "So many marks. So little time.",
        },
        Inn = {
            "Sit where you can see the door.",
            "Cards? I don't cheat. Much.",
            "Listen more, drink less.",
        },
        Indoors = {
            "Tight spaces. My favourite.",
            "Count the exits. Two. Good.",
            "Quiet floorboards. Rare thing.",
        },
    },

    PRIEST = {
        Morning = {
            "A quiet prayer before the road.",
            "The day starts with gratitude. Or tea.",
            "Bandages rolled, prayers said.",
        },
        Day = {
            "Drink water. You'll thank me later.",
            "Somebody will need mending before sundown.",
            "Long walk. Good for thinking.",
        },
        Evening = {
            "A prayer for those who didn't make it today.",
            "Rest soon. Even healers tire.",
            "Evening prayers are the honest ones.",
        },
        Night = {
            "I've sat up with the sick through nights like this.",
            "Faith keeps a candle lit.",
            "Sleep. I'll keep watch for a while.",
        },
        Wilds = {
            "So many wounded on these roads.",
            "Mind the brambles. I'm short on bandages.",
            "Peaceful, for now. I'll take it.",
        },
        Town = {
            "Is there a sickhouse here? Someone always needs one.",
            "Small towns keep their faith close.",
            "I'll bless the well before we go.",
        },
        City = {
            "So much noise. So little peace.",
            "The temples here are full. Good.",
            "Alms first, shopping second.",
        },
        Inn = {
            "Water, please. And whatever's hot.",
            "Someone always gets hurt in a bar fight.",
            "Quiet corner. I need to think.",
        },
        Indoors = {
            "Hushed. Like a chapel.",
            "Close walls carry every whisper.",
            "A good place to pray, actually.",
        },
    },

    SHAMAN = {
        Morning = {
            "The fire took well. Good omen.",
            "The earth's restless today.",
            "Air's clear. The spirits are calm.",
        },
        Day = {
            "The sun's strength is the fire's strength.",
            "Streams are low. The water spirits are thirsty.",
            "Strong winds. Something's moving.",
        },
        Evening = {
            "The elements settle at dusk.",
            "A fire and a quiet word with the spirits.",
            "The earth cools. Listen to it.",
        },
        Night = {
            "The spirits speak louder in the dark.",
            "The fire's spirit keeps me company.",
            "The water is still. So should we be.",
        },
        Wilds = {
            "The spirits are loud out here.",
            "The earth here is old and patient.",
            "Every stone has a voice. Listen.",
        },
        Town = {
            "A few totems would do this town good.",
            "The well spirit's tired. Overused.",
            "Their hearth fires are healthy, at least.",
        },
        City = {
            "Hard to hear the earth under paving stones.",
            "The elements are crowded out.",
            "Too many voices, not enough spirits.",
        },
        Inn = {
            "The hearth spirit likes this place.",
            "A strong fire. It's happy.",
            "Water, not ale. The spirits notice.",
        },
        Indoors = {
            "The air spirit hates being trapped.",
            "Stone walls. The earth is close.",
            "Still air. Still water. Uneasy.",
        },
    },

    MAGE = {
        Morning = {
            "Conjured breakfast again. Tastes of nothing.",
            "Too early for theory.",
            "Reading by daylight. Cheaper than candles.",
        },
        Day = {
            "Too hot for robes.",
            "A day like this, I'd rather be in a library.",
            "Warm out. The frost comes slower.",
        },
        Evening = {
            "Lamps lit soon. Then real study.",
            "The ley lines feel calmer at dusk.",
            "A tired mind makes bad fire.",
        },
        Night = {
            "Good hours for study. Fewer interruptions.",
            "The arcane feels closer after dark.",
            "Conjured light. Small, but mine.",
        },
        Wilds = {
            "No libraries for miles.",
            "Strange energies in this land. Noted.",
            "Walking. A portal would be quicker.",
        },
        Town = {
            "Does this town have a bookshop? No.",
            "They stare at the robes. Always the robes.",
            "I'll need more reagents.",
        },
        City = {
            "Somewhere here there's a decent library.",
            "The mages' quarter first. Then food.",
            "Every city has a tower someone should study.",
        },
        Inn = {
            "I could conjure better water than this.",
            "Quiet corner, good candle, done.",
            "The stew's fine. The ale is a crime.",
        },
        Indoors = {
            "Careful with fire in a room this small.",
            "Bookshelves would make this place.",
            "Echoes. Good for practice.",
        },
    },

    WARLOCK = {
        Morning = {
            "The imp hates mornings. So do I.",
            "Daylight. Everybody's so cheerful.",
            "Soul shards counted. All there.",
        },
        Day = {
            "Too much sun for my liking.",
            "My demon's restless. It hates the heat.",
            "Folk cross the road when they see me. Fine.",
        },
        Evening = {
            "Better. The shadows grow.",
            "The imp wants dinner. It won't get any.",
            "Dusk is honest about what's coming.",
        },
        Night = {
            "The shadows are friendlier now.",
            "Things whisper louder in the dark. Some of them to me.",
            "The pacts feel close in the dark.",
        },
        Wilds = {
            "Nobody out here to complain about the sulphur.",
            "Plenty of room for a summoning circle.",
            "Quiet country. My demon likes it.",
        },
        Town = {
            "Folk stare. Let them.",
            "Keep the imp off the market stalls.",
            "Small town. Big rumours about me, I expect.",
        },
        City = {
            "Keep the demon out of sight. Guards get twitchy.",
            "Lots of people. Lots of fear. Interesting.",
            "The city guards know my face. Not fondly.",
        },
        Inn = {
            "No, the imp can't have ale.",
            "People clear a table when I sit. Convenient.",
            "A drink. Then quiet.",
        },
        Indoors = {
            "Close walls. Good for whispering.",
            "Dark corners. My kind of room.",
            "A flat floor. Good for drawing circles.",
        },
    },

    DRUID = {
        Morning = {
            "Dew on the grass. Good.",
            "The birds wake before me. Every time.",
            "Stretch. A cat always stretches first.",
        },
        Day = {
            "Heat makes me sleepy as a bear.",
            "Bees busy everywhere. Good sign.",
            "The land's quiet at midday. Resting.",
        },
        Evening = {
            "Owls stirring. My kind of hour.",
            "The land cools and breathes.",
            "Crickets starting up. Good.",
        },
        Night = {
            "Good dark for an owl's eyes.",
            "The wild is busiest in the dark.",
            "Moonglade must be lovely now.",
        },
        Wilds = {
            "The land breathes easier away from roads.",
            "This place needs no tending. Good.",
            "I could sleep under that tree for a week.",
        },
        Town = {
            "Gardens here are well kept. Someone cares.",
            "The dogs don't trust me. Fair.",
            "Too many fences.",
        },
        City = {
            "Too many people. I'd rather be a cat in a tree.",
            "Cities forget the land under them.",
            "The Cenarion Circle would hate this noise.",
        },
        Inn = {
            "Herb tea, if they have it.",
            "The kitchen cat keeps looking at me.",
            "Smoke and ale. I'll sit near the window.",
        },
        Indoors = {
            "Walls. The bear in me hates walls.",
            "Nothing grows in here. Not even moss.",
            "Smells like a den. Good.",
        },
    },
}
