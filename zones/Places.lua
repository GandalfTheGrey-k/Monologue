--[[
    Monologue Data Module: Places
    PURE DATA TABLE. Lines for the zone you're in and the named places in it. They join
    the moment pool used by idle lines, Say something and greetings, out in the world (not
    in an instance). The PvP lines for each zone stay in zones/Zones.lua.

    Data.Places["Zone"] = {
        Idle = {...}, Greet = {...},                      -- anyone
        Alliance = {...}, Horde = {...},                  -- Idle lines for one side
        Races = { Human = {...} }, Classes = { MAGE = {...} },   -- Idle lines for who you are
        Subzones = { ["Sentinel Hill"] = { Idle = {...}, Greet = {...}, Alliance = {...}, ... } },
    }
    In a named place its own lines take the zone's turn, with a few of the zone's mixed in.
    The zone and subzone names are the ones the client shows (GetRealZoneText, GetSubZoneText).

    WoW Forever canon only: Classic Azeroth. Plain English: the race accent is added on top.
    Lines must suit either faction unless they're in an Alliance or Horde list.
--]]

local Data = MonologueEngine.Data
Data.Places = Data.Places or {}
local P = Data.Places

---------------------------------------------------------------------------
-- Eastern Kingdoms: the capitals
---------------------------------------------------------------------------
P["Stormwind City"] = {
    Idle = {
        "Stormwind. White stone and blue banners as far as you can see.",
        "The city was burned to the ground once. You'd never know it now.",
        "The canals keep the whole city moving.",
        "Stonemasons built these walls. Half of them never got paid.",
        "The Stockade's full again, I hear.",
        "Busy streets. Everyone's in a hurry in Stormwind.",
        "Gryphons overhead, coming and going all day.",
        "You can smell the bread from the Trade District three canals away.",
        "Somebody's always fishing in the canals. I've never seen them catch much.",
        "They rebuilt all this after the First War. Stone by stone.",
        "The Mage Quarter smells of cut grass and burnt spells.",
        "Every street here looks like the last one until you learn the bridges.",
    },
    Greet = {
        "Hello. Welcome to Stormwind.",
        "Good day. Busy city, isn't it?",
        "Well met. Lost in the canals again?",
        "Good morning. Heading for the Trade District?",
        "Hello there. Mind the guards, they're in a mood.",
        "Hail. Did you come in by gryphon?",
    },
    Alliance = {
        "The heart of the Alliance. It's good to be back.",
        "Every road in the Alliance leads here sooner or later.",
        "I always stand a little straighter when I come through those gates.",
    },
    Horde = {
        "The heart of the Alliance. Keep your hood up.",
        "Blue and gold on every wall. I've never felt so looked at.",
        "One shout from a guard and the whole city comes running.",
    },
    Races = {
        Human = {
            "Home. The Gilded Rose, a hot meal, the Cathedral bells.",
            "My first time through those gates, I couldn't stop staring. Still can't, some days.",
            "The masons who raised these walls deserved better than they got.",
        },
        Dwarf = {
            "Fine stonework. Not Ironforge fine, but fine.",
            "The tram gets me here before my ale goes warm.",
            "They build up, we build down. Takes all sorts.",
        },
        NightElf = {
            "So much stone. Not a living tree in sight, except in the park.",
            "This city is younger than I am. I try not to mention it.",
            "The people here hurry as if they'll die tomorrow. I suppose some will.",
        },
        Gnome = {
            "So many of our people live here now. Since Gnomeregan.",
            "The tram runs under the sea and hardly leaks. That's our work.",
            "All these canals and not one proper pump. I could fix that.",
        },
    },
    Subzones = {
        ["Trade District"] = {
            Idle = {
                "The Trade District. Every merchant in the city, shouting at once.",
                "The auction house is packed again.",
                "Mind your purse. Busy streets, quick hands.",
                "The bank's got a line out the door.",
                "Someone's selling the same sword they were selling yesterday.",
                "The gryphon roost is just up the steps, if you follow the smell.",
            },
            Greet = {
                "Hello. Buying or selling today?",
                "Good day. Seen anything worth the price?",
                "Hello there. Hold on to your coins.",
            },
        },
        ["Old Town"] = {
            Idle = {
                "Old Town. SI:7 keeps an eye on everyone down here.",
                "Rough end of the city, this.",
                "The Pig and Whistle's just round the corner.",
                "The command center's always got a few soldiers loitering outside.",
                "Shaw's people have a door down here. Nobody admits it.",
                "Narrow streets, old brick, and always somebody in a doorway.",
            },
            Greet = {
                "Hello. Careful who you talk to in Old Town.",
                "Evening. Stopping at the Pig and Whistle?",
                "Hail. Keep to the lit streets round here.",
            },
        },
        ["Cathedral Square"] = {
            Idle = {
                "The Cathedral of Light. The bells carry across the whole city.",
                "Priests and paladins everywhere in the square.",
                "The orphans play round the fountain. Somebody should feed them.",
                "The orphanage is right on the square. Too many children in it.",
                "You can find a paladin here at any hour. They're always up.",
                "Even people who never pray slow down when they cross this square.",
            },
            Greet = {
                "The Light be with you. Hello.",
                "Good day. Going in to light a candle?",
                "Hello there. Peaceful corner, this one.",
            },
        },
        ["The Dwarven District"] = {
            Idle = {
                "The Dwarven District. Smells of the forge, like home for some.",
                "Smiths and miners. The deeprun tram's just there.",
                "Hammers ringing all day long down here.",
                "Coal smoke and hot iron. My eyes are watering.",
                "If you want a blade sharpened, this is the street.",
                "That rumble under your feet is the tram pulling in.",
            },
        },
        ["Stormwind Keep"] = {
            Idle = {
                "The keep. Bolvar holds court for the boy king here.",
                "Guards on every step of the keep.",
                "The throne's been empty for a long time.",
                "Little Anduin's too young for that crown. Everyone here knows it.",
                "Nobles whispering in every corner of this place.",
                "King Wrynn went missing, and the whole kingdom still waits for news.",
            },
        },
        ["Valley of Heroes"] = {
            Idle = {
                "Lothar's statue watches the gate. He earned it.",
                "The Valley of Heroes. Good place to feel small.",
                "Plenty of heroes on that list. Not one farmer.",
                "Turalyon, Alleria, Khadgar, Kurdran, Danath. They went through the Portal and never came home.",
                "The statues look bigger every time I walk under them.",
                "A long bridge, a lot of stone eyes watching you cross it.",
            },
        },
    },
}

P["Ironforge"] = {
    Idle = {
        "Ironforge. Carved right out of the mountain.",
        "The Great Forge never cools. Can you feel the heat?",
        "Hammers ringing from every corner.",
        "Warm in here. A good mountain keeps the cold out.",
        "The dwarves built this place to last forever. It might.",
        "Everyone's got soot on their face in Ironforge.",
        "The whole city runs in a ring. Keep walking and you'll end up where you started.",
        "The gates have stood against armies. You can see why.",
        "There's a gryphon roost indoors. Only dwarves would think of that.",
        "Lava on one side, the auction house on the other.",
        "King Magni's hall is right by the Great Forge. He likes the noise.",
        "The snow outside never makes it past the gate.",
    },
    Greet = {
        "Hello. Warm enough in here for you?",
        "Well met. Mind the forge, it bites.",
        "Good to see you. Fancy an ale?",
        "Hello there. Come in out of the snow?",
        "Good day. Been round the ring yet?",
        "Hail. Shake the snow off your boots.",
    },
    Horde = {
        "Inside a mountain full of dwarves. Quietly, now.",
        "One way in, and it's guarded by cannons. I hate this already.",
        "So many dwarves. And every one of them has a hammer.",
    },
    Races = {
        Dwarf = {
            "Home. The forge, the ale, the noise. All of it.",
            "My father walked me round the Great Forge before I could walk myself.",
            "Smell that? Hot iron and stale beer. I've missed it.",
        },
        Gnome = {
            "We share their halls since Gnomeregan fell. They've been good to us.",
            "Tinker Town isn't Gnomeregan. It's ours, though, and nothing's glowing.",
            "One day we'll go home. Until then, the dwarves keep a warm mountain.",
        },
        Human = {
            "Never seen stonework like it. Not even in Stormwind.",
            "It's snowing outside and I'm sweating through my shirt.",
            "My neck hurts from looking up at those ceilings.",
        },
        NightElf = {
            "Under a mountain. I miss the sky.",
            "The mountain hums. I doubt they even notice it anymore.",
            "They hollowed out a mountain and made it a home. I don't know whether to admire it.",
        },
    },
    Subzones = {
        ["The Great Forge"] = {
            Idle = {
                "The Great Forge. The heart of Ironforge.",
                "Smiths and smelters as far as I can see.",
                "Molten metal pouring like water. Stand back.",
                "The High Seat's just behind the forge. The king hears every hammer.",
                "You could cook supper by standing here with a pan.",
                "They say this forge has burned since before the city had a name.",
            },
        },
        ["Tinker Town"] = {
            Idle = {
                "Tinker Town. The gnomes made a home of it.",
                "Something in here is always about to explode.",
                "Gears, springs and steam. Mekkatorque's people are busy.",
                "The tram to Stormwind leaves from the back there.",
                "Something just went bang. Nobody looked up.",
                "The gnomes lost a whole city and built a workshop. That says a lot about them.",
            },
            Greet = {
                "Hello. Mind the clockwork.",
                "Good day. Is that smoke supposed to be there?",
                "Hello there. Catching the tram?",
            },
        },
        ["The Commons"] = {
            Idle = {
                "The Commons. Bank, auction house and every merchant.",
                "Busy, busy, busy.",
                "The Commons is the best place to watch people.",
                "First thing everyone sees when they come in from the cold.",
                "The Stonefire Tavern's got a fire going and a seat free.",
                "Half of these people have been standing here since this morning.",
            },
        },
        ["The Mystic Ward"] = {
            Idle = {
                "The Mystic Ward. Priests and mages, all in robes.",
                "Quiet in here. Quieter than the rest of the city.",
                "Even the dwarves whisper in the Mystic Ward.",
                "The mages here keep to themselves. Blue light in the windows at all hours.",
                "You can barely hear the hammers from this side.",
                "The dwarves have priests to spare. They all seem to live down here.",
            },
        },
        ["Hall of Explorers"] = {
            Idle = {
                "The Hall of Explorers. History, in stone and bone.",
                "Old maps and older bones in here.",
                "The Explorers' League has found half the world's secrets.",
                "There's the skeleton of something huge in here. I'd have hated to meet it.",
                "Brann Bronzebeard filled half these shelves, then wandered off again.",
                "The library here goes back further than most kingdoms.",
            },
        },
    },
}

P["Undercity"] = {
    Idle = {
        "Under the ruins of Lordaeron. The Forsaken made this their home.",
        "Green sludge in every canal. Don't fall in.",
        "Quiet down here. Too quiet.",
        "The Dark Lady rules from the Royal Quarter.",
        "The old crypts of Lordaeron. Now a capital.",
        "Smells like death and potions.",
        "There's a throne room up there where a king was murdered by his own son.",
        "The lifts never stop. Neither does the dripping.",
        "Abominations for guards. Stitched together and very polite about it.",
        "It's built in circles. I've passed that same skull three times.",
        "They rang Lordaeron's bells up above, once. Nobody rings them now.",
        "No sun, no wind, no weather. Just that green light.",
    },
    Greet = {
        "Hello. Mind the sludge.",
        "Well met. Find your way all right?",
        "Hello. Took the lift down, did you?",
        "Good evening. Or morning. Hard to tell down here.",
        "Hail. Watch your step by the canal.",
        "Hello there. Lost? Follow the ring round.",
    },
    Alliance = {
        "Lordaeron's capital, full of the dead. Stay close.",
        "A kingdom of men stood here. I won't forget that.",
        "The plague that made them is still brewing somewhere in these halls.",
    },
    Races = {
        Scourge = {
            "Home. Such as it is.",
            "Nobody stares at my jaw here. It's restful.",
            "We dug a home out of a tomb. I'd call that making the best of it.",
        },
        Orc = {
            "The Forsaken are allies. I keep telling myself that.",
            "The guards have stitches. I've stopped asking why.",
            "Give me a red sky and open ground. This place presses down on me.",
        },
        Tauren = {
            "No earth beneath my hooves. Just stone and the dead.",
            "My horns scrape on every doorway in this city.",
            "I hold my breath as long as I can. It is not long enough.",
        },
        Troll = {
            "Plenty of voodoo down here. Not the good kind.",
            "The spirits down here don't rest, and nobody's listening to them.",
            "Green water, mon. Nobody should have green water.",
        },
    },
    Subzones = {
        ["The Apothecarium"] = {
            Idle = {
                "The Royal Apothecary Society. Don't touch anything.",
                "Something's bubbling in every corner.",
                "I'd rather not know what they're brewing.",
                "The new plague gets one step closer every time I walk past.",
                "Jars. Hundreds of jars. Some of them blinked.",
                "Those cages aren't empty, and they aren't all full of animals.",
            },
        },
        ["The Trade Quarter"] = {
            Idle = {
                "The Trade Quarter. Merchants in the dark.",
                "Bank, auction house, and a lot of bones.",
                "Business goes on, even for the dead.",
                "You can buy thread, leather and a spare hand on the same street.",
                "The bankers here never go home. I don't think they've got one.",
                "Right under the old throne room. Business on top of bones.",
            },
        },
        ["Royal Quarter"] = {
            Idle = {
                "The Royal Quarter. The Dark Lady is near.",
                "Varimathras stands beside her. I don't like it.",
                "The banshee queen's court. Keep your voice low.",
                "Sylvanas was a ranger once. You can still see it in how she stands.",
                "A dreadlord at a queen's shoulder. Somebody should worry about that.",
                "The hall's enormous, and every footstep echoes back at you.",
            },
        },
    },
}

---------------------------------------------------------------------------
-- Eastern Kingdoms: the Alliance's lands
---------------------------------------------------------------------------
P["Elwynn Forest"] = {
    Idle = {
        "Elwynn. Green fields and quiet woods.",
        "Kobolds in the mines, gnolls in the hills. Elwynn has its troubles.",
        "Hogger's still out there somewhere.",
        "Farmland as far as you can see.",
        "The road to Stormwind runs straight through here.",
        "Murlocs at Crystal Lake again.",
        "Apple trees, split-rail fences, sheep. Hard to believe there's a war on.",
        "Two farms down here have been feuding over a pig and a necklace for years.",
        "Defias hiding out by the vineyards, I hear.",
        "Bears by Eastvale, wolves by the road. Keep the torch lit.",
        "You can see Stormwind's towers over the trees on a clear day.",
        "The lumber, the food, the copper. The whole city lives off this forest.",
    },
    Greet = {
        "Hello. Lovely day in Elwynn.",
        "Good day. Off to Stormwind?",
        "Well met. Watch out for the gnolls.",
        "Morning. The road's clear as far as Goldshire.",
        "Hello there. Nice and quiet out here, for a change.",
        "Hail. Seen any wolves by the road?",
    },
    Horde = {
        "So this is Elwynn. Soft country.",
        "Fat cattle, full barns and hardly a guard on the road.",
        "All this good timber, and they use it for fences.",
    },
    Races = {
        Human = {
            "Elwynn. Every human child knows these woods.",
            "My mother used to say the kobolds would get me if I wandered off. She wasn't wrong.",
            "Smell of cut hay and woodsmoke. That's home.",
        },
        Orc = {
            "The Horde marched through these woods once. Long ago.",
            "My elders burned their way through here. I don't know what to feel about it.",
            "Green, soft, full of game. I can see why the old Horde wanted it.",
        },
    },
    Subzones = {
        ["Goldshire"] = {
            Idle = {
                "Goldshire. The Lion's Pride Inn is always full.",
                "Marshal Dughan keeps the peace here. Mostly.",
                "Every new recruit passes through Goldshire.",
                "The smith's hammer never stops. Neither do the duels outside the inn.",
                "There's something odd about one of those houses at night. Don't ask me.",
                "Crystal Lake's just down the road, murlocs and all.",
            },
            Greet = {
                "Hello. Fancy a drink at the Lion's Pride?",
                "Evening. Here for the inn or for the trouble?",
                "Hello there. Is the Marshal in?",
            },
        },
        ["Northshire Valley"] = {
            Idle = {
                "Northshire. The abbey's bells carry all the way up here.",
                "Kobolds and wolves. The valley's first lessons.",
                "Brother Paxton's healing everyone again.",
                "Vineyards on one side, wolves on the other.",
                "The Defias got into the vineyard. Right under the abbey's nose.",
                "Feels a long way from the war in here. It isn't.",
            },
        },
        ["Northshire Abbey"] = {
            Idle = {
                "Northshire Abbey. Where it all began for so many.",
                "The priests here have seen a thousand recruits.",
                "The library's small, but the monks will talk your ear off about it.",
                "Marshal McBride's sending another one out the door with a sword too big for them.",
                "It burned in the First War. The clerics who died here are still remembered.",
                "Cool stone, candle smoke, somebody praying quietly.",
            },
        },
        ["Fargodeep Mine"] = {
            Idle = {
                "Fargodeep Mine. Kobolds took it from the miners.",
                "Dark in here. Candles everywhere.",
                "You can hear them muttering about candles from the entrance.",
                "There's still gold dust down here. That's what the kobolds are after.",
                "The tunnels split and split again. Mark your way.",
                "Whatever they say about a goldtooth in here, he's real.",
            },
        },
        ["Eastvale Logging Camp"] = {
            Idle = {
                "The logging camp. Busy saws and busy gnolls.",
                "Lumber for Stormwind comes from here.",
                "Mind the wolves past the last stump. They're not shy.",
                "The horses here are the finest in the kingdom. Ask anyone who sells them.",
                "Sawdust on everything, even the soup.",
                "As far east as Elwynn goes. After this it's Redridge.",
            },
        },
    },
}

P["Westfall"] = {
    Idle = {
        "Westfall. Farms gone to dust and scarecrows.",
        "The Defias took half this land.",
        "Harvest golems walking the fields. Nobody's minding them.",
        "Farmers who stayed are tougher than any soldier.",
        "Gnolls and Defias and murlocs on the coast. Poor Westfall.",
        "Stormwind forgot this place. The Defias didn't.",
        "You can see the lighthouse from almost anywhere on the coast.",
        "Those harvesters were built to cut wheat. Now they cut anything that moves.",
        "Every farmhouse I pass has a door hanging open.",
        "Dust in my eyes, dust in my teeth.",
        "The Saldeans are still farming out there. Stubborn people. I like them.",
        "The sea's right there, and the ground's still dry as bone.",
    },
    Greet = {
        "Hello. Rough country, this.",
        "Good to see you. Watch out for red bandanas.",
        "Well met. Westfall needs all the help it can get.",
        "Hail. The road's bad past the Saldean farm.",
        "Hello there. Coming from Sentinel Hill?",
        "Afternoon. Keep clear of the harvesters.",
    },
    Alliance = {
        "Westfall was Stormwind's breadbasket once. Look at it now.",
        "The crown's soldiers are all somewhere else. Farmers hold this line.",
        "We ask for troops, and Stormwind sends its sympathies.",
    },
    Races = {
        Human = {
            "My family knew farmers out here. I hope they got out.",
            "My own people turned into this. Defias were Stormwind men once.",
            "I'd like to see this wheat gold again before I die.",
        },
        Dwarf = {
            "Flat country. No mountains to hide in.",
            "The wind never quits out here. Nothing to stop it.",
            "Dig a well, I keep telling them. Dig it deep.",
        },
    },
    Subzones = {
        ["Sentinel Hill"] = {
            Idle = {
                "Sentinel Hill. The People's Militia holds it.",
                "Gryan Stoutmantle's tower stands over the fields.",
                "The only safe place in Westfall, and barely.",
                "Farmers asleep on the floor, pitchforks by the door.",
                "You can spot a Defias lookout from the top of that tower.",
                "Somebody's got a pot of stew on. Best thing in Westfall.",
            },
            Greet = {
                "Hello. The Militia could use you.",
                "Hail. Come to sign up with Gryan?",
                "Hello there. Any trouble on the road in?",
            },
        },
        ["Moonbrook"] = {
            Idle = {
                "Moonbrook. The Defias own this town.",
                "The old town hall hides something underneath.",
                "Empty houses, red bandanas. Keep moving.",
                "There was a schoolhouse here once. Look at it.",
                "Somebody's watching us from that upstairs window.",
                "Every cart goes in full and comes out empty. Where's it all going?",
            },
        },
        ["The Dead Acre"] = {
            Idle = {
                "The Dead Acre. Nothing grows here anymore.",
                "Even the scarecrows look sad.",
                "The soil's so dry it cracks when you step on it.",
                "A family lived off this field once. Hard to picture.",
                "Harvest watchers still walk the rows. There's nothing left to harvest.",
                "If the wind picks up, you lose sight of the road.",
            },
        },
        ["Jangolode Mine"] = {
            Idle = {
                "Jangolode Mine. Defias work it now.",
                "Strange noises from the mine.",
                "Kobolds got in there too. They always do.",
                "Copper, mostly. Not worth dying for, and people still do.",
                "Fresh boot prints going in. None coming out.",
                "The timbers are creaking. I'd not stand under that one.",
            },
        },
    },
}

P["Redridge Mountains"] = {
    Idle = {
        "Redridge. Red rocks and Blackrock orcs.",
        "Gnolls in the hills, orcs from the mountains.",
        "The lake's beautiful. The murlocs aren't.",
        "Lakeshire's been fighting off the Blackrock for years.",
        "Every peak here has a watchtower. Every one's needed.",
        "The bridge into Lakeshire is always being repaired.",
        "The red dust gets into everything you own.",
        "Lake Everstill's so clear you can see the murlocs coming.",
        "Half the able hands in Lakeshire are off at some other war.",
        "Dragon whelps on the ridges. Small ones, but they still burn.",
        "The pass up to the Burning Steppes is a long, hard climb.",
        "You can hear the gnolls laughing at night, up by the canyon.",
    },
    Greet = {
        "Hello. Watch the hills for orcs.",
        "Good day. Pretty country, dangerous country.",
        "Well met. Off to Lakeshire?",
        "Hello there. Come up from Elwynn?",
        "Hail. The bridge is open, more or less.",
        "Afternoon. Is that smoke from the keep?",
    },
    Horde = {
        "The Blackrock orcs here aren't ours. Not anymore.",
        "Gath'Ilzogg calls himself a warlord. Our Warchief wouldn't let him guard a pig.",
        "They call every orc out here the enemy. Some days I see why.",
    },
    Races = { Orc = {
        "The Blackrock clan. Traitors to the Horde, every one.",
        "Those are my people's faces up there, wearing the wrong banner.",
        "They still follow the old ways. Burn, take, move on. We left that behind.",
    } },
    Subzones = {
        ["Lakeshire"] = {
            Idle = {
                "Lakeshire. Fishing boats and guard towers.",
                "The Lakeshire Inn sits right on the water.",
                "Magistrate Solomon writes letters to Stormwind. Nobody answers.",
                "The bridge has been half finished for as long as I've known it.",
                "Smells of fish and fresh-cut timber.",
                "The town hall's got a wall of wanted posters.",
            },
            Greet = {
                "Hello. Lovely lake, isn't it?",
                "Hail. Catching anything today?",
                "Good day. Any word from Stonewatch?",
            },
        },
        ["Stonewatch Keep"] = {
            Idle = {
                "Stonewatch Keep. Blackrock orcs hold it now.",
                "The keep was ours once.",
                "Gath'Ilzogg sits up there and sends raiders down to the lake.",
                "The tower fell in, and they never bothered to clear it.",
                "Count the campfires. That's a lot of orcs.",
                "Whoever holds this keep holds the whole valley.",
            },
        },
    },
}

P["Duskwood"] = {
    Idle = {
        "Duskwood. It's always night here.",
        "Wolf-men in the woods. Undead in the graveyards.",
        "Something howls out there every night.",
        "The trees are black and twisted. This was Brightwood, once.",
        "Ghouls by the roadside. Walk fast.",
        "Stitches haunts these roads. Watch for him.",
        "The fog comes up off the river and never really leaves.",
        "Something's following us. It's probably just a wolf. Probably.",
        "There's a hermit by the cemetery who asks for strange things. Don't help him.",
        "I keep thinking it'll be morning soon.",
        "Spiders the size of hounds in those trees. Don't look up.",
        "The Scythe of Elune brought the wolf-men here, or so they say in town.",
    },
    Greet = {
        "Hello. Don't wander off the road.",
        "Good to see a living face.",
        "Well met. Stay in the lamplight.",
        "Hail. You're alive, aren't you? Good.",
        "Hello there. Walk with me a while, I don't like this road.",
        "Evening. It's always evening.",
    },
    Races = {
        Human = {
            "Brightwood was beautiful once. My grandmother told me.",
            "I grew up on stories about this forest. They left out the worst ones.",
            "There are family names on those gravestones I recognise.",
        },
        NightElf = {
            "Something unnatural darkened these woods.",
            "Elune's light should never have been used like this.",
            "The wolf-men carry a curse that began with my own people.",
        },
        Scourge = {
            "The dead walk here, and not the free kind.",
            "Somebody raised these poor fools and left them to wander. Rude.",
            "The villagers see my face and reach for a pitchfork. Every time.",
        },
    },
    Subzones = {
        ["Darkshire"] = {
            Idle = {
                "Darkshire. The Night Watch keeps the lamps lit.",
                "Lamplight, wary faces, closed shutters.",
                "Commander Althea Ebonlocke runs the Night Watch here.",
                "The town's all volunteers now. Stormwind called the soldiers away.",
                "Madame Eva reads fortunes here. None of them are good.",
                "Every door's barred. Every window's got a candle.",
            },
            Greet = {
                "Hello. Got your torch?",
                "Evening. Any trouble on the road?",
                "Hail. Is the Night Watch hiring again?",
            },
        },
        ["Raven Hill"] = {
            Idle = {
                "Raven Hill. The cemetery's restless.",
                "Every grave here's been dug up. Twice.",
                "Ravens on every fence post.",
                "Morbent Fel's in that house on the hill. Leave him to it if you can.",
                "Fresh dirt. And it's been pushed up from below.",
                "The chapel's empty, and the crypt isn't.",
            },
        },
        ["Karazhan"] = {
            Idle = {
                "Karazhan. Medivh's tower.",
                "Nobody goes near that tower if they can help it.",
                "Every window's dark but one. Who's up there?",
                "The last Guardian died in that tower, and it hasn't been quiet since.",
                "They say you can hear a ball going on inside. Music and all.",
                "The tower doesn't look the same twice. I've checked.",
            },
        },
    },
}

P["Stranglethorn Vale"] = {
    Idle = {
        "Stranglethorn. Hot, wet and full of teeth.",
        "Raptors, panthers, tigers. Everything here wants you dead.",
        "Troll ruins everywhere in the jungle.",
        "Nesingwary's hunters have cleared half the jungle. The other half is waiting.",
        "Pirates on the coast, trolls inland. Lovely.",
        "The jungle's so thick you can't see the sky.",
        "I've sweated through everything I own.",
        "Gorillas on one side of the river, crocolisks in it.",
        "The Venture Company's out here too, cutting whatever stands still.",
        "King Bangalash is up on that rise. White tiger, bad temper.",
        "Something's eaten my rations. I think it's watching me.",
        "Murlocs, naga, basilisks. And that's just the beach.",
    },
    Greet = {
        "Hello. Watch out for the panthers.",
        "Good to see you. Hot enough?",
        "Well met. Lost a page of the Green Hills, have you?",
        "Hail. Anything big on the road?",
        "Hello there. Going down to Booty Bay?",
        "Afternoon. Drink some water, you look half cooked.",
    },
    Races = {
        Troll = {
            "The Gurubashi ruled all of this once. Now look at them.",
            "The Skullsplitters and the Bloodscalps, still fighting over scraps of an empire.",
            "The jungle raised my people. It doesn't know me now, but I know it.",
        },
        Gnome = {
            "So many things in this jungle are bigger than me. All of them, really.",
            "The ferns are taller than I am. I've lost sight of the road twice.",
            "Something in there just roared, and I felt it in my goggles.",
        },
    },
    Subzones = {
        ["Booty Bay"] = {
            Idle = {
                "Booty Bay. Goblins, pirates and money.",
                "The Salty Sailor's always loud.",
                "The Bloodsail Buccaneers hate this town. The feeling's mutual.",
                "Baron Revilgaz runs the town from the top floor. Nothing happens without his cut.",
                "The planks creak, the fish stink, and there's a fight on the pier. I love it.",
                "The boat to Ratchet's late again.",
                "There's more rum than water in this town.",
            },
            Greet = {
                "Hello. Welcome to Booty Bay. Watch your gold.",
                "Afternoon. Waiting on the Ratchet boat?",
                "Hail. Don't play cards with anyone here.",
            },
        },
        ["Grom'gol Base Camp"] = {
            Idle = {
                "Grom'gol. The Horde's foothold in the jungle.",
                "The zeppelin tower's the only way in and out.",
                "Trolls and orcs, holding the line against the jungle.",
                "Spikes on every wall, and the raptors still try.",
                "Named for Grom Hellscream. He'd have liked it out here.",
                "The wyverns hate the heat as much as I do.",
            },
        },
        ["Nesingwary's Expedition"] = {
            Idle = {
                "Nesingwary's camp. More trophies than tents.",
                "Hunters from all over come here.",
                "Panther pelts drying in the sun.",
                "Ajeck and Sir Erlgadin are arguing about rifles again.",
                "Panthers, tigers, raptors. He wants the lot, in order.",
                "There's a tent, a fire and a dead raptor. Everything a hunter needs.",
            },
            Greet = {
                "Hello. Here for the hunt?",
                "Hail. Bagged your tigers yet?",
                "Hello there. Careful where you point that rifle.",
            },
        },
        ["Gurubashi Arena"] = {
            Idle = {
                "The Gurubashi Arena. Blood on the sand.",
                "Every few hours, someone fights for a chest of gold here.",
                "Trolls built it to watch people die. Nothing's changed but the crowd.",
                "Short John Mithril leaves the chest, then gets well out of the way.",
                "Nobody's your friend once you're past that gate.",
                "Look at the stains on the sand, and think twice.",
            },
        },
        ["Zul'Gurub"] = {
            Idle = {
                "The walls of Zul'Gurub. Hakkar's city.",
                "Drums from behind the walls. The priests are busy.",
                "The Zandalari keep a close watch on those gates. They're frightened of something.",
                "The gates were shut for years. Something opened them.",
                "Whoever's chanting in there hasn't stopped since yesterday.",
                "Jungle's gone quiet all round here. Even the birds left.",
            },
        },
    },
}

P["Dun Morogh"] = {
    Idle = {
        "Dun Morogh. Snow, wind and dwarves.",
        "Cold enough to freeze your beard.",
        "The troggs came up from Gnomeregan. They're everywhere now.",
        "Ice trolls in the hills. Frostmane, they call themselves.",
        "Wolves and bears in the snow. Keep moving.",
        "The road to Ironforge winds up into the mountain.",
        "Somebody's brewing. You can smell the barley on the wind.",
        "My breath's freezing before it leaves my mouth.",
        "The gryphons come in low over the gates of Ironforge. Worth stopping for.",
        "Wendigos in the caves up there. Big, white and hungry.",
        "Dark Irons have been seen in the passes again.",
        "More snow tonight, by the look of those clouds.",
    },
    Greet = {
        "Hello. Cold enough for you?",
        "Well met. Off to Ironforge?",
        "Good day. Keep warm.",
        "Hail. Is the road up to the gates clear?",
        "Hello there. You've got ice in your hair.",
        "Evening. There's a fire going down in Kharanos.",
    },
    Horde = {
        "Dwarf country. Cold and hostile, in every way.",
        "I can't feel my feet, and every dwarf has a rifle. Wonderful.",
        "Nothing but snow, stone and people who want me dead.",
    },
    Races = {
        Dwarf = {
            "The mountains of home. Nothing like them anywhere.",
            "Snow under my boots and the mountain at my back. That's how it should be.",
            "I had my first ale in Kharanos. My second, too. I forget the rest.",
        },
        Gnome = {
            "Gnomeregan is just over there. I try not to look.",
            "On a clear night you can see the glow from our old vents.",
            "We'll get it back. I've got plans. Drawings, even.",
        },
        Troll = {
            "Frostmane trolls. Cousins, of a sort. Not friendly ones.",
            "No troll should live in snow like this. Their blood must be ice.",
            "My fingers don't bend in this cold, and I need them to bend.",
        },
    },
    Subzones = {
        ["Kharanos"] = {
            Idle = {
                "Kharanos. Thunderbrew Distillery's here.",
                "The best ale in Dun Morogh, they say.",
                "Warm hearths in Kharanos. Thank the Light.",
                "A cart's stuck in the snow again. Third one today.",
                "The gryphons fly over, and the smith never looks up.",
                "Everyone stops here to warm their hands on the way up to Ironforge.",
            },
            Greet = {
                "Hello. Have a Thunderbrew on me.",
                "Evening. Saved me a seat by the fire?",
                "Hail. Cold road up from the valley?",
            },
        },
        ["Coldridge Valley"] = {
            Idle = {
                "Coldridge Valley. Where dwarves and gnomes learn the ropes.",
                "Troggs in the caves. Wolves in the snow.",
                "Cold, but quiet. A good place to start.",
                "The tunnel out's the only way through the ridge.",
                "Anvilmar's half hall, half forge. Very dwarven.",
                "You can always tell a new recruit by how fast they give up on dry socks.",
            },
        },
        ["Gnomeregan"] = {
            Idle = {
                "Gnomeregan. The gnomes' lost city.",
                "Radiation and troggs. Don't go in without friends.",
                "Thermaplugg sold out his whole city for a title.",
                "The gas was meant for the troggs. It got the gnomes instead.",
                "That green glow round the door's not a welcome light.",
                "The leper gnomes don't know who they were. That's the worst of it.",
            },
        },
        ["Brewnall Village"] = {
            Idle = {
                "Brewnall Village. Even the frozen lake has a brewer.",
                "Three dwarves, one lake and a great deal of beer.",
                "The ice is thick enough to stand on. I think.",
                "I came for directions and left with a mug in each hand.",
                "Someone here swears the cold's what makes it taste right.",
                "Quiet spot. Nobody's ever in a hurry to leave it.",
            },
        },
    },
}

P["Loch Modan"] = {
    Idle = {
        "Loch Modan. The great dam holds back the lake.",
        "Troggs everywhere, digging up the hills.",
        "The Dark Irons are always poking around.",
        "Good country for mining. If the troggs would let you.",
        "The lake shines like silver in the sun.",
        "Bears and boars in the hills. Good hunting.",
        "If that dam ever goes, the Wetlands will be the Wet Ocean.",
        "The Mo'grosh ogres hold the hills up north.",
        "There's a dig at Ironband's, down in the south. Troggs got there first.",
        "Buzzards circling. Something didn't make it through the pass.",
        "The mountaineers could hit a coin from across this lake.",
        "They hold a hunters' camp out at the Farstrider Lodge. Fine company, tall stories.",
    },
    Greet = {
        "Hello. Lovely loch, isn't it?",
        "Well met. Watch out for troggs.",
        "Good day. Off to Thelsamar?",
        "Hail. Did you walk up through the pass?",
        "Hello there. Water's high today.",
        "Evening. Any sign of Dark Irons on the road?",
    },
    Races = {
        Dwarf = {
            "The Stonewrought Dam. Dwarven work, holding back a whole lake.",
            "I could sit by this water with a pipe until I turned to stone.",
            "Good rock, good ale, good fishing. Keep your jungles.",
        },
        Gnome = {
            "Engineers. We'd have built that dam better. And taller.",
            "I've read the plans for that dam. Seven mistakes. It stands anyway.",
            "I can't see over the reeds, so you'll have to tell me about the view.",
        },
    },
    Subzones = {
        ["Thelsamar"] = {
            Idle = {
                "Thelsamar. Quiet little town.",
                "The Stoutlager Inn's always got a seat.",
                "Mountaineers keep watch on the roads here.",
                "They hang sausages in the window here that could stop a war.",
                "Smoke from every chimney, and nobody in a rush.",
                "The Dark Irons have tried to burn this town more than once.",
            },
            Greet = {
                "Hello. Fancy a Stoutlager?",
                "Hail. Here for the blood sausage?",
                "Evening. Is there room at the Stoutlager?",
            },
        },
        ["Stonewrought Dam"] = {
            Idle = {
                "The Stonewrought Dam. Don't look down.",
                "Dwarves built this. It'll last forever.",
                "The Dark Irons would love to blow a hole in this.",
                "You can feel the whole lake leaning on the other side.",
                "Long way down to the Wetlands from here. A very long way.",
                "Carved faces as big as houses, and water pouring out between them.",
            },
        },
        ["Algaz Station"] = {
            Idle = {
                "Algaz Station. The road north to the Wetlands.",
                "The guards here watch the troggs come and go.",
                "Somebody has to count who goes through that tunnel.",
                "Dun Algaz is dark, narrow and a fine place for an ambush.",
                "The mountaineers keep a pot of something hot on. Bless them.",
                "Check your straps here. There's nowhere to stop on the way down.",
            },
        },
    },
}

P["Wetlands"] = {
    Idle = {
        "The Wetlands. Mud up to your knees.",
        "Raptors in the hills, murlocs in the marshes.",
        "The Dragonmaw orcs are still out there.",
        "Grim Batol's somewhere east. Nobody goes there.",
        "Rain, rain and more rain.",
        "Crocolisks in every pond.",
        "My boots went in a while ago. I don't think I'm getting them back.",
        "There's a big dig up at Whelgar's. Raptors chased them all out.",
        "Gnolls in the moss, oozes in the puddles.",
        "Red dragons still watch the road to Grim Batol.",
        "They say the Dragonmaw never got word that the war ended.",
        "It's the only place I know where the frogs are louder than the orcs.",
    },
    Greet = {
        "Hello. Keep your boots dry.",
        "Well met. Wet enough for you?",
        "Good day. Mind the mud.",
        "Hail. Is the road above water today?",
        "Hello there. Come off the boat?",
        "Evening. Found anywhere dry?",
    },
    Races = {
        Dwarf = {
            "Grim Batol was ours once. A curse lies on it now.",
            "The Wildhammers once lived at Grim Batol. What the Dark Irons' sorceress did there never washed out.",
            "The dig at Whelgar's is ours by rights. Somebody tell the raptors.",
        },
        Orc = {
            "The Dragonmaw clan enslaved dragons here. Not our finest hour.",
            "They kept the Dragonqueen in chains up there and called it victory.",
            "The Dragonmaw still fight a war that was lost before I was grown.",
        },
    },
    Subzones = {
        ["Menethil Harbor"] = {
            Idle = {
                "Menethil Harbor. Ships to Theramore and Auberdine.",
                "The keep's half sunk into the marsh.",
                "Fish and salt and wet wood.",
                "Named for Lordaeron's royal house. Not a lucky name anymore.",
                "The boat's late, the rain isn't.",
                "Gulls, ropes, and a dock worker swearing at both.",
                "Two boats, and I always end up standing on the wrong pier.",
            },
            Greet = {
                "Hello. Waiting for a boat?",
                "Hail. Which boat are you after?",
                "Evening. Is the inn still above water?",
            },
        },
        ["Dun Modr"] = {
            Idle = {
                "Dun Modr. The Dark Irons hold it now.",
                "Bridge to Arathi's just past here.",
                "Longbraid's people are camped outside their own town.",
                "There was a good inn here before the Dark Irons came.",
                "The Thandol Span's just north. Mind the gap in the middle.",
                "They took this town overnight. Somebody was asleep on watch.",
            },
        },
    },
}

---------------------------------------------------------------------------
-- Eastern Kingdoms: the Forsaken's lands and the north
---------------------------------------------------------------------------
P["Tirisfal Glades"] = {
    Idle = {
        "Tirisfal. Grey skies and grey trees.",
        "The Scarlet Crusade still holds the monastery.",
        "Ruins of Lordaeron everywhere you look.",
        "Plague-touched pumpkins in the fields.",
        "Quiet, mournful country.",
        "The Forsaken took this land back from the Scourge.",
        "The bats here are bigger than my pack.",
        "There's a dead king's palace on that hill, and the gates are still open.",
        "The mills stopped turning years ago. The blades still creak.",
        "Darkhounds by the road. Don't let them circle you.",
        "Somebody's lit the lanterns. Who do they light them for?",
        "The Scarlets burn first and ask nothing after.",
    },
    Greet = {
        "Hello. Gloomy day. Every day is.",
        "Well met. Watch out for Scarlets.",
        "Hello. Heading for Brill?",
        "Evening. I think it's evening.",
        "Hail. Did you come down from the zeppelin tower?",
        "Hello there. Careful of the hounds tonight.",
    },
    Alliance = {
        "Lordaeron's heartland. Its people are dead or Forsaken now.",
        "The crown prince came home to these fields and murdered them.",
        "We grew up singing songs about this country. Look at it.",
    },
    Races = {
        Scourge = {
            "I woke up here. Most of us did.",
            "The farmhouse over that hill was mine, I think. Somebody else's bones are in it now.",
            "Grey sky, cold ground, no birds. I've grown fond of it.",
        },
        Human = {
            "This was part of Lordaeron. Humans lived here, once.",
            "These road signs still have names I know on them.",
            "I keep looking at every walking corpse and wondering whose cousin it was.",
        },
        Tauren = {
            "This land is sick. I can feel it in my hooves.",
            "The grass does not sing here. It only waits.",
            "I said a prayer for this ground. I do not think it was heard.",
        },
    },
    Subzones = {
        ["Brill"] = {
            Idle = {
                "Brill. The Gallows' End Tavern never closes.",
                "Brill's full of Forsaken and the odd orc.",
                "Plague cauldrons bubbling at the edge of town.",
                "The zeppelins leave from just up the road.",
                "Somebody's drinking in the graveyard again. That's probably the locals.",
                "It looks like any small town. Then you notice nobody's breathing.",
            },
            Greet = {
                "Hello. Want a drink at the Gallows' End?",
                "Evening. Off to catch the zeppelin?",
                "Hail. The bartender's dead, but the drinks are fine.",
            },
        },
        ["Deathknell"] = {
            Idle = {
                "Deathknell. Where the Forsaken wake.",
                "The grave-diggers are always busy here.",
                "Every Forsaken remembers waking up in Deathknell.",
                "There's a crypt with its door open, and another one's just walked out.",
                "The first thing they teach you here is which corpses are friendly.",
                "An empty chapel and a full graveyard. It's getting emptier, though.",
            },
        },
        ["Scarlet Monastery"] = {
            Idle = {
                "The Scarlet Monastery. Fanatics inside.",
                "Scarlet banners on every wall.",
                "Every one of them thinks everybody else has the plague.",
                "They say Whitemane prays in there from dawn to dusk.",
                "It was a place of learning once. They still have the library.",
                "Torches on the walls, and the smell of something they've been burning.",
            },
        },
    },
}

P["Silverpine Forest"] = {
    Idle = {
        "Silverpine. Dark woods and wolf-men.",
        "Shadowfang Keep looms over the forest.",
        "Arugal's wolf-men are everywhere.",
        "Gnolls and spiders under the pines.",
        "The wall of Gilneas is just south. Shut tight.",
        "The Forsaken guard these roads. Barely.",
        "The pines grow so close there's no telling what's behind them.",
        "Ambermill's full of Dalaran wizards. Nobody invited them.",
        "A river of fog runs off the lake every night.",
        "The bears here are sick. You can see it in how they walk.",
        "Lanterns on the road, and then a long stretch with none.",
        "Arugal called his beasts from somewhere else, and now they won't leave.",
    },
    Greet = {
        "Hello. Stay away from the keep.",
        "Well met. Heard the howling?",
        "Hello. Dark woods, aren't they?",
        "Hail. Is the road to the Sepulcher open?",
        "Evening. Stay out of the trees.",
        "Hello there. Something's moving over by the fence.",
    },
    Races = {
        Scourge = {
            "These woods belong to the Forsaken. The wolf-men haven't heard.",
            "My feet know this road. I must have walked it alive.",
            "The Dalaran wizards think they can camp on our land. How sweet.",
        },
        Human = {
            "Gilneas shut its gates on the world. I don't blame them.",
            "Dalaran meant those wolf-men as a weapon. Now look who's hunted.",
            "Behind that wall, there are people who still sleep soundly. I hate that a little.",
        },
    },
    Subzones = {
        ["The Sepulcher"] = {
            Idle = {
                "The Sepulcher. The Forsaken outpost in Silverpine.",
                "Graves and Forsaken. Fitting.",
                "Bats hang from the roof of the Sepulcher.",
                "The flight master keeps his bats in the crypt. Of course he does.",
                "They dug this place for the dead, and the dead put up shop signs.",
                "High Executor Hadrec sends people out at dusk. Fewer come back at dawn.",
            },
        },
        ["Pyrewood Village"] = {
            Idle = {
                "Pyrewood. The villagers look normal by day.",
                "Something's wrong with this village at night.",
                "Scratch marks on the inside of the doors.",
                "They smile at you until the sun goes down.",
                "No dogs. A village this size, and not one dog.",
                "Whatever Arugal did, these people still live with it.",
            },
        },
        ["Shadowfang Keep"] = {
            Idle = {
                "Shadowfang Keep. Arugal's lair.",
                "Howls from inside the walls.",
                "Baron Silverlaine lived up there. They say he still does, after a fashion.",
                "One light in the top tower. He's awake.",
                "Ravens won't land on those battlements.",
                "The bridge is down and the gate's open. I don't like how easy that is.",
            },
        },
    },
}

P["Hillsbrad Foothills"] = {
    Idle = {
        "Hillsbrad. Green hills and an old war.",
        "Southshore and Tarren Mill. They hate each other.",
        "Durnholde Keep is up there. Where Thrall was a slave.",
        "Syndicate thieves everywhere.",
        "The farms are burning again.",
        "Battle on these hills almost every day.",
        "Some farmer's ploughing between two battlefields. What else can he do?",
        "Count the graves along the road. Then count the fresh ones.",
        "There's a yeti cave up past the mill. I can smell it from here.",
        "Every signpost's got arrows stuck in it.",
        "The Syndicate will rob you no matter what banner you carry.",
        "The river's low. You can see old helmets in the mud.",
    },
    Greet = {
        "Hello. Which side of the war are you on today?",
        "Well met. Stay off the road between the towns.",
        "Hello. Quiet day? Unlikely.",
        "Hail. Who's winning today?",
        "Afternoon. I'd leave the road, if I were you.",
        "Hello there. Hear that? They've started again.",
    },
    Alliance = {
        "Southshore's ours. Tarren Mill's the enemy.",
        "If Southshore falls, there's nothing between them and the sea.",
        "I know half the names on that memorial. I don't want to know the rest.",
    },
    Horde = {
        "Tarren Mill holds the hills. Southshore's the enemy.",
        "The apothecaries say they need those farms. I don't ask what for.",
        "We hold the mill, and we'll still hold it in the morning.",
    },
    Races = {
        Orc = {
            "Durnholde. The internment camps. Thrall broke free from there.",
            "My people sat behind fences here and forgot what they were.",
            "They sent a slave to fight in their arena, and he learned how to be a Warchief.",
        },
        Human = {
            "My people held the orcs in camps near here. Not our best idea.",
            "Lordaeron's south coast. This was all peaceful farmland when I was small.",
            "We built those camps because we couldn't bear to kill them. Nobody thanked us.",
        },
        Scourge = {
            "Tarren Mill. Some of us lived here, before.",
            "They call us monsters, and they're farming our old fields.",
            "I remember the apple orchards. I don't remember the taste.",
        },
    },
    Subzones = {
        ["Southshore"] = {
            Idle = {
                "Southshore. Fish and guards and fear.",
                "Southshore's always braced for an attack.",
                "The Southshore inn has a view of the sea.",
                "Murlocs under the dock, and nobody's got time for them.",
                "The guards sleep in their boots here.",
                "Marshal Redpath wants volunteers again. Nobody meets his eye.",
            },
            Greet = {
                "Hello. Keep an eye on the hills.",
                "Hail. Did the watch see anything last night?",
                "Evening. Boots on, just in case.",
            },
        },
        ["Tarren Mill"] = {
            Idle = {
                "Tarren Mill. Forsaken and watchful.",
                "The apothecaries are busy in Tarren Mill.",
                "Every Forsaken here is waiting for the next raid.",
                "They've turned the old church into a laboratory.",
                "That well's been covered. I won't ask why.",
                "Nobody here sleeps, so the watch never changes.",
            },
            Greet = {
                "Hello. Tarren Mill is ready.",
                "Hail. Anything burning yet?",
                "Evening. Don't drink from the well.",
            },
        },
        ["Durnholde Keep"] = {
            Idle = {
                "Durnholde Keep. The Syndicate holds it now.",
                "Thrall grew up in that keep. A slave.",
                "Blackmoore drank away his evenings up there, and trained a gladiator.",
                "Orange masks on the walls. Syndicate, all of them.",
                "Taretha Foxton died here for being kind to an orc.",
                "The cells are still in there. The doors came off a long time ago.",
            },
        },
    },
}

P["Alterac Mountains"] = {
    Idle = {
        "Alterac. Cold peaks and ruins.",
        "Alterac's lords betrayed the Alliance. Look where it got them.",
        "Ogres, Syndicate, yetis. Lovely neighbours.",
        "Dalaran's ruins are just west of here.",
        "Snow on the peaks all year round.",
        "Old ruins in every valley.",
        "The wind up here cuts through armor like it's not there.",
        "Frostwolves one side, Stormpikes the other, and one frozen valley between.",
        "The Syndicate's all that's left of the old nobility. Thieves with family names.",
        "Crushridge ogres moved into the capital. They like the furniture.",
        "There's a lake down there, and a purple dome beside it.",
        "One wrong step and the snow takes you down the whole mountain.",
    },
    Greet = {
        "Hello. Cold up here.",
        "Well met. Watch for ogres.",
        "Hello. Seen Dalaran's ruins?",
        "Hail. Is the pass still open?",
        "Afternoon. Hear that? Yetis.",
        "Hello there. Come up from Hillsbrad?",
    },
    Races = {
        Human = {
            "Perenolde sold out his own kingdom. Alterac paid for it.",
            "When the Horde came, Alterac opened its passes to them. My grandfather spat when he said the name.",
            "A whole kingdom struck off the map for one man's cowardice.",
        },
    },
    Subzones = {
        ["Ruins of Alterac"] = {
            Idle = {
                "The ruins of Alterac. The Syndicate's home.",
                "Once a capital. Now a hideout.",
                "There's an ogre asleep in what used to be the throne room.",
                "The Alliance tore these walls down itself. It had cause.",
                "You can still make out the crest over that arch.",
                "Old silver under all this rubble, they say. And an ogre on top of it.",
            },
        },
        ["Dalaran"] = {
            Idle = {
                "Dalaran. What's left of it.",
                "The violet city. In ruins, behind a dome.",
                "The crater's all that Archimonde left. He drew it in the sand, and it fell.",
                "The wizards won't say what they're doing in there.",
                "Can you hear it humming? I can feel it in my teeth.",
                "The Kirin Tor don't want visitors. They've been very clear about it.",
            },
        },
    },
}

P["Arathi Highlands"] = {
    Idle = {
        "Arathi. The old kingdom of Stromgarde.",
        "Raptors and ogres in the hills.",
        "Stromgarde's in ruins. Syndicate and ogres fight over it.",
        "The Witherbark trolls hold the east.",
        "Long grass and old walls.",
        "The basin's always a battlefield.",
        "The Thandol Span's the only way south, and half of it's missing.",
        "Those standing stones hum if you get close. Something's bound in them.",
        "Farmers at Go'Shek's, still bringing in the crop with a war next door.",
        "The grass is so tall you can't see the raptors until they move.",
        "Boulderfist ogres down by the keep. Loud, stupid, and there's a lot of them.",
        "The wall at the west end's older than anybody's kingdom.",
    },
    Greet = {
        "Hello. Fine country, if you ignore the ogres.",
        "Well met. Long road, this.",
        "Hello. Off to Refuge Pointe?",
        "Hail. How's the road by Stromgarde?",
        "Afternoon. Good wind today.",
        "Hello there. Did the Span hold for you?",
    },
    Races = {
        Human = {
            "Arathor. The first human kingdom. It started here.",
            "Thoradin united the tribes here. Every human line goes back to this grass.",
            "Trollbane's heir is still fighting for his father's city. I wish him luck.",
        },
        Troll = {
            "The Witherbark used to rule these hills.",
            "They broke the trolls in the old wars, right in these hills. Elves and humans together.",
            "The Witherbark lost their heads to worse gods. I won't weep for them.",
        },
    },
    Subzones = {
        ["Refuge Pointe"] = {
            Idle = {
                "Refuge Pointe. The Alliance's foothold in Arathi.",
                "Soldiers of Stromgarde, without a city.",
                "A handful of tents, and they call it an army.",
                "They can see Stromgarde's towers from here. That must sting.",
                "Captain Nials has a map with more crosses on it than roads.",
                "The gryphons are tethered facing the road. Ready to go.",
            },
        },
        ["Hammerfall"] = {
            Idle = {
                "Hammerfall. Where orcs once broke free.",
                "The Horde's outpost in Arathi.",
                "This was an internment camp. They kept the walls and changed the flag.",
                "Orgrim Doomhammer fell near here, setting his people free.",
                "Drum Fel's got a face like a shut gate.",
                "The name's for a hammer that dropped when a great orc died.",
            },
        },
        ["Stromgarde Keep"] = {
            Idle = {
                "Stromgarde Keep. A city in ruins.",
                "Ogres in the courtyards. Syndicate on the walls.",
                "Three sides fighting over one broken city, and none of them can keep it.",
                "Galen Trollbane wants his father's sword back.",
                "Strom was the first city men ever built. This is how it ends.",
                "The fountain's dry, and there's an ogre sitting in it.",
            },
        },
    },
}

P["The Hinterlands"] = {
    Idle = {
        "The Hinterlands. Wild country.",
        "Wildhammer dwarves ride gryphons here.",
        "Troll ruins and owlbeasts.",
        "Jintha'Alor is up in the hills. Vilebranch trolls.",
        "Green hills and deep forest.",
        "The Hinterlands. Hardly anyone lives here.",
        "I saw a gryphon dive at a wolf just now. The wolf lost.",
        "The Vilebranch file their teeth. I saw them do it.",
        "There's an elven lodge out at Quel'Danil. They don't like callers.",
        "Good timber, clean water, and nobody for miles.",
        "That's a waterfall. I'd heard it for an hour before I found it.",
        "Jintha'Alor goes up and up. Every step has a troll on it.",
    },
    Greet = {
        "Hello. Wild country, this.",
        "Well met. Watch the skies for gryphons.",
        "Hello. Here for the trolls?",
        "Hail. First face I've seen all day.",
        "Afternoon. Did you see those gryphons?",
        "Hello there. Lost, or just walking?",
    },
    Races = {
        Dwarf = {
            "The Wildhammers. Our cousins, wild as their gryphons.",
            "They sleep in trees and ride birds. And they call us the strange ones.",
            "A Wildhammer shook my hand just now. I can't feel my fingers.",
        },
        Troll = {
            "Revantusk trolls are friends. The Vilebranch are not.",
            "The Revantusk kept their own minds. That's rare among forest trolls.",
            "The Vilebranch chase after Hakkar's shadow. It'll eat them, too.",
        },
    },
    Subzones = {
        ["Aerie Peak"] = {
            Idle = {
                "Aerie Peak. Wildhammer gryphons everywhere.",
                "Falstad Wildhammer rules from up here.",
                "That's a stone gryphon the size of a castle. They live in it.",
                "Don't stand under the perches. Trust me.",
                "You can see the whole Hinterlands from that ledge.",
                "The Wildhammers will talk to their gryphons before they talk to you.",
            },
        },
        ["Revantusk Village"] = {
            Idle = {
                "Revantusk Village. Friendly trolls, for once.",
                "The Revantusk fight the Vilebranch.",
                "They signed on with the Horde on their own terms. Smart.",
                "Fish drying on racks, and a wind rider asleep on the sand.",
                "Primal Torntusk runs the village. Nobody argues twice.",
                "It's a long climb up from this beach to anywhere.",
            },
        },
    },
}

P["Western Plaguelands"] = {
    Idle = {
        "The Western Plaguelands. Death everywhere.",
        "Andorhal's full of the dead.",
        "The Scarlets fight the Scourge. Neither of them are friends.",
        "Scholomance sits on the lake. A school for necromancers.",
        "Rotten farms and dead fields.",
        "The plague's in the soil. Don't eat anything that grows here.",
        "There are four cauldrons out here, and every one's still bubbling.",
        "I passed a scarecrow. It turned its head.",
        "The bears are bald and the wolves are worse.",
        "Uther's tomb is over that way. Somebody still leaves flowers.",
        "No crows. They know better than to eat what dies here.",
        "The fields are orange. Fields shouldn't be orange.",
    },
    Greet = {
        "Hello. Stay alive out here.",
        "Well met. Good to see someone breathing.",
        "Hello. Watch out for the plague.",
        "Hail. Say something, so I know you're not one of them.",
        "Afternoon. Don't drink from the river.",
        "Hello there. Are the cauldrons still burning?",
    },
    Races = {
        Human = {
            "Lordaeron. This was all Lordaeron.",
            "The best wheat in the kingdom came from here. That's how he killed us.",
            "Uther was buried near here. I'd like to stop a moment.",
        },
        Scourge = {
            "The Scourge made me. Now I hunt them.",
            "I can hear the mindless ones muttering. I used to be one of the voices.",
            "They want me back. They can go on wanting.",
        },
    },
    Subzones = {
        ["Chillwind Camp"] = {
            Idle = {
                "Chillwind Camp. The Alliance holds on here.",
                "Tents, fires, and the smell of the plague.",
                "The Argent Dawn and the Alliance share a fire here.",
                "The gryphon won't land if the wind's from Andorhal.",
                "The guards check your eyes before they let you in.",
                "There's a wagon packed and ready. There's always one ready.",
            },
        },
        ["Andorhal"] = {
            Idle = {
                "Andorhal. The plague started here.",
                "The granaries of Andorhal spread death to everyone.",
                "The clock stopped. So did everybody else.",
                "There's a lich in the town square, walking about like the mayor.",
                "Kel'Thuzad sent out the grain from here, and bakers did the rest.",
                "You can hear them shuffling about in the houses.",
            },
        },
        ["The Bulwark"] = {
            Idle = {
                "The Bulwark. The Forsaken's wall against the Scourge.",
                "Every day the dead come. Every day they're turned back.",
                "Carts, crates and old gravestones. It holds because it has to.",
                "Argent Dawn and Forsaken at the same gate. That's how bad it is.",
                "One side of this wall's grey. The other side's orange.",
                "The guards here don't get tired. That helps.",
            },
        },
        ["Caer Darrow"] = {
            Idle = {
                "Caer Darrow. Scholomance is inside.",
                "The Barovs sold this place to the Scourge.",
                "The island's ghosts still go about their day. They don't know.",
                "Students walk in at night. What walks out isn't a student.",
                "Darkmaster Gandling runs the school now. Strict, I hear.",
                "The Barov family's still squabbling over the deeds to this rock.",
            },
        },
        ["Hearthglen"] = {
            Idle = {
                "Hearthglen. The Scarlets' stronghold.",
                "Taelan Fordring commands here.",
                "They hold this valley by burning whoever walks into it.",
                "It's the one green place left out here, and they've ruined that too.",
                "Arthas held this town against the dead once. Before.",
                "The towers are manned day and night. They've already seen us.",
            },
        },
    },
}

P["Eastern Plaguelands"] = {
    Idle = {
        "The Eastern Plaguelands. Worse than the west.",
        "Stratholme burned. The dead walk it still.",
        "Naxxramas floats over the land. Kel'Thuzad's fortress.",
        "The Argent Dawn holds Light's Hope.",
        "Dead trees, dead earth, dead everything.",
        "Even the air here is sick.",
        "The sky's the wrong colour. It's been the wrong colour for years.",
        "There's a fortress hanging in the air up there, and people just get used to it.",
        "Everything glows a little. Don't touch what glows.",
        "Plaguehounds. You smell them before you hear them.",
        "Somebody's nailed a prayer to a dead tree.",
        "Darrowshire had children in it. Keep walking.",
    },
    Greet = {
        "Hello. Light's Hope is that way.",
        "Well met. Stay close.",
        "Hello. A living face. Rare out here.",
        "Hail. Which way's the chapel?",
        "Hello there. Are you hurt?",
        "You're breathing. Good. Walk with me.",
    },
    Races = {
        Human = {
            "Stratholme. The prince did that. Arthas.",
            "I had an uncle in Corin's Crossing. I've stopped asking about him.",
            "Arthas marched into that city and killed everyone in it. His own people.",
        },
        Scourge = {
            "Kel'Thuzad's shadow lies on everything here.",
            "I dreamed in his voice for years. Now I've come to shut it up.",
            "The mushrooms are doing well, at least.",
        },
        NightElf = {
            "The trees here died screaming.",
            "I called to the forest, and nothing at all answered.",
            "Some wounds even a thousand years won't close. I fear this is one.",
        },
    },
    Classes = {
        PALADIN = {
            "The Light is needed here more than anywhere.",
            "The Silver Hand broke on this ground. I mean to carry a piece of it home.",
            "I say the prayers louder out here. I want them to hear.",
        },
        PRIEST = {
            "So much suffering. So little I can heal.",
            "I've run out of words for the dead. I keep starting over.",
            "Every grave I bless stays shut. That's worth doing.",
        },
    },
    Subzones = {
        ["Light's Hope Chapel"] = {
            Idle = {
                "Light's Hope Chapel. Holy ground. The dead can't take it.",
                "The Argent Dawn gathers here.",
                "Every faction fights the Scourge side by side here.",
                "It's a small chapel. I expected something grander.",
                "Something's buried under this place that the Scourge can't abide.",
                "They ring the bell when a patrol comes back. I like that bell.",
            },
            Greet = {
                "Hello. The Light holds here.",
                "Hail. Come in, you're safe enough here.",
                "Hello there. Did your patrol make it back?",
            },
        },
        ["Stratholme"] = {
            Idle = {
                "Stratholme. The burned city.",
                "Baron Rivendare holds it now.",
                "It's still on fire. After all these years, it's still on fire.",
                "The Scarlets hold one half and the dead hold the other.",
                "The gates were barred from the outside. Think about that.",
                "I can hear a city's worth of footsteps in there.",
            },
        },
        ["Tyr's Hand"] = {
            Idle = {
                "Tyr's Hand. The Scarlets hold it tight.",
                "Scarlet zealots in every tower.",
                "They've got a cathedral, an army, and not a drop of mercy.",
                "They'd sooner burn a healthy man than miss a sick one.",
                "It's named for a keeper who gave his hand. These people give nothing.",
                "Red banners, red tabards, and somebody shouting scripture.",
            },
        },
    },
}

---------------------------------------------------------------------------
-- Eastern Kingdoms: the south
---------------------------------------------------------------------------
P["Badlands"] = {
    Idle = {
        "The Badlands. Dust and dragons.",
        "Uldaman's just to the north. Old titan work.",
        "Ogres, troggs and Dark Irons.",
        "Nothing grows here.",
        "Bones in the rocks. Dragon bones.",
        "Hot, dry and empty.",
        "My water's gone and the map says there's nothing ahead.",
        "A black dragon named Nyxondra broods down in the south. Go round.",
        "Coyotes follow you out here. They're waiting for you to sit down.",
        "The ogres at Angor fight each other when there's nobody else.",
        "Walking stones out by the dig. I wish I was joking.",
        "The sunset's good, I'll give it that.",
    },
    Greet = {
        "Hello. Dry, isn't it?",
        "Well met. Watch out for the dragons.",
        "Hello. Water? I'll share.",
        "Hail. Which way's water?",
        "Afternoon. You've got dust on your everything.",
        "Hello there. Going up to the dig?",
    },
    Subzones = {
        ["Kargath"] = {
            Idle = {
                "Kargath. The Horde's stronghold in the Badlands.",
                "Warlord Goretooth watches Blackrock from here.",
                "The wyverns leave for Blackrock with full saddles and come back with empty ones.",
                "Everybody here's gearing up for the mountain.",
                "One tower, one inn and a fence. It feels like a city after that desert.",
                "Somebody here's always looking for one more.",
            },
        },
        ["Uldaman"] = {
            Idle = {
                "Uldaman. A titan vault in the mountains.",
                "The Explorers' League digs here.",
                "The Dark Irons got in through the back. They always do.",
                "Something in there made the first dwarves. Out of stone.",
                "The troggs were locked in for a reason, I think.",
                "They dug for pots and found doors. Big doors.",
            },
        },
    },
}

P["Searing Gorge"] = {
    Idle = {
        "Searing Gorge. Fire and slag.",
        "The Dark Irons dig everywhere here.",
        "Fire elementals in the pits.",
        "Thorium Point's the only safe place.",
        "The heat's unbearable.",
        "Blackrock Mountain looms over everything.",
        "They call it the Cauldron. I'm not going down there to find out why.",
        "My shield's too hot to hold.",
        "The Dark Irons work their slaves until they drop, down in the slag pit.",
        "War golems walking the ridge. Somebody left them switched on.",
        "There's a locked gate on the road to Loch Modan. Dwarves and their keys.",
        "I spat on the ground, and it hissed.",
    },
    Greet = {
        "Hello. Hot enough?",
        "Well met. Off to Thorium Point?",
        "Hello. Don't touch the rocks.",
        "Hail. Found any shade?",
        "Afternoon. Your boots are smoking.",
        "Hello there. Did you come over from the Badlands?",
    },
    Races = { Dwarf = {
        "The Dark Irons. They dug too deep and too greedy.",
        "Thaurissan's folk were family once. There's no feud like a family one.",
        "Good ore in this rock. Shame about who's sitting on it.",
    } },
    Subzones = {
        ["Thorium Point"] = {
            Idle = {
                "Thorium Point. The Thorium Brotherhood works here.",
                "Smiths who left the Dark Irons behind.",
                "They'll forge you something fine if you bring them dark iron. Lots of it.",
                "Up on the ridge, out of the smoke. Smart dwarves.",
                "They sell to anyone. That's why they're still alive.",
                "The gryphons and the wyverns share a cliff here. Nobody's told them about the war.",
            },
        },
    },
}

P["Burning Steppes"] = {
    Idle = {
        "The Burning Steppes. Ash and smoke.",
        "Blackrock orcs and black dragons.",
        "Blackrock Mountain is right there.",
        "The ground cracks with heat.",
        "Everything here is burnt.",
        "Morgan's Vigil and Flame Crest. Two camps, two sides.",
        "There are dragon eggs in the ash. Warm ones.",
        "The ogres at Dreadmaul Rock don't care who you are.",
        "Draco'dar's over there. Don't wake anything.",
        "I had a drink of water and tasted soot.",
        "Nothing throws a shadow here. Too much smoke.",
        "The Ruins of Thaurissan. A whole city, and he blew it to ash himself.",
    },
    Greet = {
        "Hello. Smoky out here.",
        "Well met. Off to the mountain?",
        "Hello. Ash in your hair too?",
        "Hail. Are you on your way in, or out?",
        "Afternoon. I can barely see you through this.",
        "Hello there. Seen any dragonkin on the road?",
    },
    Races = { Orc = {
        "The Blackrock clan serves the black dragons now. Slaves again, and proud of it.",
        "Rend Blackhand calls himself Warchief up there. I'd like a word with him.",
        "My father's old axe has the Blackrock mark on it. I keep it covered here.",
    } },
    Subzones = {
        ["Morgan's Vigil"] = {
            Idle = {
                "Morgan's Vigil. The Alliance watches the mountain from here.",
                "The soldiers here watch that mountain like it's going to move.",
                "Helendis Riverhorn has a list of dragons he wants gone.",
                "They named it for a man who didn't come back.",
                "The sentries cough all night. It's the ash.",
                "Last clean water before Blackrock. Fill up.",
            },
        },
        ["Flame Crest"] = {
            Idle = {
                "Flame Crest. The Horde's camp in the Steppes.",
                "A few tents behind a rock. It's the best shelter going.",
                "Tinkee Steamboil's got a use for dragon eggs. Don't ask.",
                "You can see the mountain's glow from your bedroll.",
                "They keep one eye on the ogres and one on the sky.",
                "Whoever put a camp here had run out of good ideas.",
            },
        },
        ["Blackrock Mountain"] = {
            Idle = {
                "Blackrock Mountain. Dark Irons below, dragons above.",
                "Lava falls from the mountain's heart.",
                "That great chain's holding something up, and I'd rather not think about it.",
                "Every guild in the world's been through that door.",
                "Two armies live in here, and they hate each other more than us.",
                "Franclorn Forgewright built half of this, and his ghost's still proud of it.",
            },
        },
    },
}

P["Swamp of Sorrows"] = {
    Idle = {
        "The Swamp of Sorrows. Fitting name.",
        "The Sunken Temple lies in the swamp.",
        "Crocolisks and murlocs and worse.",
        "Mud and misery.",
        "Green dragons guard the temple.",
        "Even the trees look sad.",
        "I can't tell where the road stops and the swamp starts.",
        "The Lost Ones have a camp out here. They came through the Portal and never got home.",
        "Something big just slid off that bank.",
        "Jaguars. In a swamp. Who decided that?",
        "The mist never lifts. It just moves.",
        "The green dragons don't sleep. They dream with their eyes open.",
    },
    Greet = {
        "Hello. Muddy, isn't it?",
        "Well met. Don't step in the water.",
        "Hello. Off to the temple?",
        "Hail. Is that solid ground you're on?",
        "Afternoon. Watch that puddle, it's deeper than it looks.",
        "Hello there. Heading for the Blasted Lands?",
    },
    Subzones = {
        ["Stonard"] = {
            Idle = {
                "Stonard. The Horde's fortress in the swamp.",
                "Stonard's built on the mud. It holds.",
                "The old Horde raised this fort when they first came through the Portal.",
                "The gate's sunk a hand's width since last year.",
                "The warlocks here like the quiet.",
                "It's wolves, mud and mosquitoes, in that order.",
            },
        },
        ["The Temple of Atal'Hakkar"] = {
            Idle = {
                "The Sunken Temple. Atal'ai priests still worship below.",
                "Green dragons guard the entrance.",
                "Ysera's flight sank the whole temple. Broke it right into the swamp.",
                "The top's above water. It's the rest of it that worries me.",
                "The Atal'ai want their blood god back. Nobody else does.",
                "They say people fall asleep in there and don't wake up.",
            },
        },
    },
}

P["Blasted Lands"] = {
    Idle = {
        "The Blasted Lands. The Dark Portal's here.",
        "Demons still wander these wastes.",
        "Red sky, red earth.",
        "Nethergarde Keep watches the Portal.",
        "Nothing lives here but demons and scorpions.",
        "This is where the orcs first came through.",
        "It's like something took a bite out of the world here.",
        "The boars have too many tusks. I don't want to know why.",
        "There's a demon called Kazzak out there. He isn't shy.",
        "The ground's still warm. After all this time.",
        "Some old bones, some broken siege engines, and a lot of sky.",
        "The snakes out here glow. Lovely.",
    },
    Greet = {
        "Hello. Grim place, this.",
        "Well met. Seen the Portal?",
        "Hello. Watch out for demons.",
        "Hail. Did you come down through the keep?",
        "Afternoon. Stay clear of the crater.",
        "Hello there. Something's burning, and it isn't me.",
    },
    Races = {
        Orc = {
            "The Dark Portal. My people came through it. Long ago.",
            "My people drank demon blood, and then they marched through that hole. I've come to look at it.",
            "Draenor's on the other side of that gate. What's left of it.",
        },
        Human = {
            "The orcs came through that portal and burned everything.",
            "Khadgar closed this from the other side so we could live.",
            "My grandfather held a pike at the end of that war. He never spoke of it.",
        },
    },
    Subzones = {
        ["Nethergarde Keep"] = {
            Idle = {
                "Nethergarde Keep. The mages watch the Portal.",
                "Nethergarde's always on guard.",
                "Dalaran's wizards built it high so they'd see trouble coming.",
                "The garrison hasn't had a good night's sleep in years.",
                "The walls are patched with whatever they could carry.",
                "They've got more wizards than cooks. You can taste it.",
            },
        },
        ["The Dark Portal"] = {
            Idle = {
                "The Dark Portal. Silent now.",
                "The gate the orcs came through. Dead and still.",
                "Two stone hoods on either side, and nothing in the middle.",
                "I keep expecting it to light up.",
                "Two worlds bled through that arch.",
                "A demon lord walks up and down in front of it, like he's waiting.",
            },
        },
    },
}

P["Deadwind Pass"] = {
    Idle = {
        "Deadwind Pass. Dead trees, dead wind.",
        "Karazhan's tower rises over the pass.",
        "Something wrong with this place.",
        "Medivh's home. He opened the Dark Portal from here.",
        "Ghosts in the pass, they say.",
        "Quiet. Too quiet.",
        "Vultures. At least something's eating well out here.",
        "The ogres here are in worse shape than the trees.",
        "There's an empty village under that tower. Tables still laid.",
        "The wind comes through this pass and it sounds like talking.",
        "I can feel the tower looking at me. Towers don't look.",
        "All the ley lines meet here, a mage told me. I wish they'd meet somewhere else.",
    },
    Greet = {
        "Hello. Spooky, isn't it?",
        "Well met. Don't go near the tower.",
        "Hello. Passing through?",
        "Hail. Don't stop here on my account.",
        "Evening. Did you hear that, or was it me?",
        "Hello there. Walk fast, talk later.",
    },
}

---------------------------------------------------------------------------
-- Kalimdor: the capitals
---------------------------------------------------------------------------
P["Orgrimmar"] = {
    Idle = {
        "Orgrimmar. Red stone and spiked walls.",
        "Thrall built this city for the Horde.",
        "Named for Orgrim Doomhammer. The old Warchief.",
        "Busy city. Everyone's armed.",
        "The Valley of Strength is always packed.",
        "Grunts on every corner.",
        "They cut the whole city out of these canyons.",
        "The zeppelins come and go over the front gate all day.",
        "Hot iron, roasting boar and wolf. That's the smell of Orgrimmar.",
        "Ragefire Chasm's right under our feet. You can feel it some days.",
        "Banners, bones and red dust on everything.",
        "They hang dragon heads over the gate here when there's one to hang.",
    },
    Greet = {
        "Hello. Welcome to Orgrimmar.",
        "Well met. Lok'tar.",
        "Hello. Strong city, isn't it?",
        "Hail. Come in by zeppelin?",
        "Good day. Is the Drag as crowded as it looks?",
        "Hello there. Hot one, even in the shade.",
    },
    Alliance = {
        "Orgrimmar. The orcs' capital. Hood up.",
        "Every orc I've ever had nightmares about lives down this street.",
        "Spikes on the gates, spikes on the roofs. They want us to get the idea.",
    },
    Horde = {
        "The heart of the Horde. Good to be back.",
        "Four peoples and one wall round all of us.",
        "Whatever's out there, there's always a fire and a fight waiting here.",
    },
    Races = {
        Orc = {
            "Home. Our own city, earned in blood.",
            "I was told we'd never have a city. I'm standing in it.",
            "Lok'tar ogar. It sounds better with walls to throw it back.",
        },
        Troll = {
            "The orcs gave us a home when we had none. I won't forget.",
            "Vol'jin has his place up in the Valley of Spirits. That's ours, mon.",
            "It's loud, it's hot, and nobody tries to sink it into the sea.",
        },
        Tauren = {
            "A city of stone. Not my plains, but the Horde's own.",
            "I must turn sideways in these alleys. The orcs find it funny.",
            "Thrall listens to Cairne. That is why I trust these walls.",
        },
        Scourge = {
            "The living Horde's capital. They mostly tolerate us.",
            "They hold their noses when I pass. I hold my jaw.",
            "Very lively, all this. I don't recall being so loud.",
        },
    },
    Subzones = {
        ["Valley of Strength"] = {
            Idle = {
                "The Valley of Strength. Bank, auction house, everything.",
                "Busy, busy. The valley never sleeps.",
                "Somebody's dancing on the mailbox again.",
                "Two orcs have been arguing over that axe since sunrise.",
                "The wyverns are up on that tower. Long climb for a short flight.",
                "The inn's always full, and the floor's taken too.",
            },
        },
        ["The Drag"] = {
            Idle = {
                "The Drag. Shops and smoke.",
                "Everything's for sale on the Drag.",
                "It twists so much I've lost the sky.",
                "Leather on the left, cloth on the right, and a cook shouting at both.",
                "Good place to get your purse lifted, if you walk slowly.",
                "It's the only street in Durotar with shade all day.",
            },
        },
        ["Cleft of Shadow"] = {
            Idle = {
                "The Cleft of Shadow. Warlocks and rogues.",
                "Dark and quiet. Neeru Fireblade watches.",
                "The chasm's mouth is down here. Warm air comes out of it.",
                "Not many people come down here to shop. Those who do don't chat.",
                "Somebody's summoning something behind that curtain.",
                "The cave keeps the heat off, and the questions.",
            },
        },
        ["Valley of Wisdom"] = {
            Idle = {
                "The Valley of Wisdom. Shamans and Grommash Hold.",
                "Thrall's hall is just up there.",
                "The Warchief's guards look at your hands before they look at your face.",
                "There's a demon's armor hung on that tree. Mannoroth's.",
                "People lower their voices when they get near that hall.",
                "Petitioners, messengers, generals. They all wait their turn here.",
            },
        },
        ["Valley of Honor"] = {
            Idle = {
                "The Valley of Honor. Warriors and hunters train here.",
                "Smiths and the Arena. Noise all day.",
                "There's a pond back there, and somebody's always fishing in it.",
                "Two recruits just knocked each other flat. Good form, too.",
                "The smiths here work for an army, and it shows.",
                "You'd think they'd stop hitting each other for supper. No.",
            },
        },
    },
}

P["Thunder Bluff"] = {
    Idle = {
        "Thunder Bluff. High mesas and long bridges.",
        "The tauren built their capital in the sky.",
        "Wind always blowing up here.",
        "Totems everywhere.",
        "The elevator's the only way up.",
        "Peaceful city. Peaceful people.",
        "I can see storm clouds over the Barrens from here. None of them coming our way.",
        "Somebody's drumming on one of the far rises.",
        "The bridges sway when a tauren crosses. I wait my turn.",
        "Eagles fly below us. That takes some getting used to.",
        "The smell of bread and sweetgrass, right up in the clouds.",
        "There are caves under Spirit Rise with pools that show you things.",
    },
    Greet = {
        "Hello. Peaceful up here.",
        "Well met. Long climb, isn't it?",
        "Hello. Mind the edge.",
        "Hail. Did you wait long for the lift?",
        "Good day. The wind's strong this morning.",
        "Hello there. Careful on that bridge.",
    },
    Alliance = {
        "Thunder Bluff. A long fall if they don't like you.",
        "So high up, and every one of them twice my weight.",
        "They don't shout here. They just watch you, and that's worse.",
    },
    Races = {
        Tauren = {
            "Home. The wind, the sky, the earth mother below.",
            "My mother carried me up here to see the sunrise. I still come for it.",
            "We wandered for so long. Now the wind knows where to find us.",
        },
        Orc = {
            "Cairne's people. Strong, wise and good allies.",
            "They taught us to hear the earth again. We owe them for that.",
            "I came up angry, and I can't remember what about.",
        },
        Scourge = {
            "They don't trust us up here. I don't blame them.",
            "Magatha speaks up for my people here. I've never asked what she gets for it.",
            "It's the clean air. It gives me a headache.",
        },
    },
    Subzones = {
        ["Elder Rise"] = {
            Idle = {
                "Elder Rise. The druids and the elders.",
                "Hamuul Runetotem teaches here.",
                "The druids were strangers to the tauren for an age. Hamuul changed that.",
                "That tent belongs to the Grimtotem crone. Be polite.",
                "You can learn a lot up here by sitting still.",
                "Herbs drying on every pole.",
            },
        },
        ["Spirit Rise"] = {
            Idle = {
                "Spirit Rise. Shamans and priests.",
                "The spirits are close up here.",
                "The Forsaken priests keep to the caves underneath.",
                "Painted hides on the walls, one for every story.",
                "I left an offering. It seemed polite.",
                "Smoke goes straight up here, even on a windy day.",
            },
        },
        ["Hunter Rise"] = {
            Idle = {
                "Hunter Rise. Hunters and warriors.",
                "Pets everywhere on Hunter Rise.",
                "They shoot at targets across the gap between the mesas. They don't miss.",
                "A bear sniffed my hand, then lost interest.",
                "There's a fletcher here whose arrows fly truer than mine ever will.",
                "The old hunters tell the best stories, and some of them are true.",
            },
        },
    },
}

P["Darnassus"] = {
    Idle = {
        "Darnassus. A city in a tree.",
        "The night elves' capital. Peaceful and old.",
        "The Temple of the Moon glows at night.",
        "Sentinels watch from every branch.",
        "Moonwells in every glade. Elune's light.",
        "Everything here grows rather than being built.",
        "The whole city sits in the branches, and you'd never feel it sway.",
        "That bank's shaped like a bear. They didn't explain.",
        "White marble, still water, purple leaves.",
        "No one raises their voice here. I've started whispering.",
        "It's younger than it looks. They planted this tree after the war.",
        "You step through a pink light and you're down at the docks.",
    },
    Greet = {
        "Ishnu-alah. Welcome to the world tree.",
        "Well met. Lovely city, isn't it?",
        "Hello. Peace of Elune be with you.",
        "Good evening. Have you been to the temple yet?",
        "Hail. Did you come up from Rut'theran?",
        "Hello there. Quiet night.",
    },
    Horde = {
        "The night elves' capital. Quietly now.",
        "There's an owl watching me, and I'd swear it's going to tell someone.",
        "Too quiet. My own boots are going to give me away.",
    },
    Races = {
        NightElf = {
            "Home. Teldrassil's branches, the moon above.",
            "We gave up forever to win that war. This is what we have left, and it's enough.",
            "I missed the sound of water on marble.",
        },
        Dwarf = {
            "Not a stone in sight. How do they live like this?",
            "I asked for an ale and got something with petals in it.",
            "I've been looking for the ceiling. There isn't one.",
        },
        Gnome = {
            "No gears, no steam. I'm lost.",
            "A whole city and not one lever. What do they do all day?",
            "I asked who maintains the tree. They just smiled at me.",
        },
        Human = {
            "Beautiful. Strange, but beautiful.",
            "The woman at the inn remembers things from before my kingdom existed.",
            "I feel like I should wipe my feet before I walk on anything.",
        },
    },
    Subzones = {
        ["Temple of the Moon"] = {
            Idle = {
                "The Temple of the Moon. Tyrande's home.",
                "Priestesses of Elune in every hall.",
                "There's a statue of the first priestess, holding up a bowl of moonlight.",
                "You can hear the water from every corner of this hall.",
                "I came to look around, and I've stayed an hour.",
                "They leave the doors open to the night. There's nothing to keep out.",
            },
        },
        ["Craftsmen's Terrace"] = {
            Idle = {
                "Craftsmen's Terrace. Night elf crafting.",
                "Leather and herbs and wood. No forge smoke here.",
                "They won't cut a living tree. They wait for it to offer.",
                "Someone's spent a week on one sleeve.",
                "The inn's along here, and the beds are softer than I deserve.",
                "Every pot and blade here looks too pretty to use.",
            },
        },
        ["Cenarion Enclave"] = {
            Idle = {
                "The Cenarion Enclave. Druids everywhere.",
                "Fandral Staghelm leads the druids from here.",
                "The Arch Druid doesn't smile much.",
                "I nodded to a bear, and it nodded back.",
                "They argue about this tree when they think no one's listening.",
                "There's moss on everything, and I think it's on purpose.",
            },
        },
    },
}

---------------------------------------------------------------------------
-- Kalimdor: the Horde's lands
---------------------------------------------------------------------------
P["Durotar"] = {
    Idle = {
        "Durotar. Red earth and hard sun.",
        "Named for Thrall's father, Durotan.",
        "Scorpions and boars. A hard land.",
        "The Burning Blade still hides in the caves.",
        "Kul Tiras ships on the coast. Tiragarde Keep.",
        "Hot and dry. The orcs like it that way.",
        "The river's the only soft thing in this whole land.",
        "Crocolisks in the Southfury, in case you were thinking of a swim.",
        "You can see the zeppelins from miles off. Nothing in the way.",
        "That's Thunder Ridge. Lightning lizards, and no shelter.",
        "Harpies in the canyons. Cover your head.",
        "They could have settled somewhere green. They chose this.",
    },
    Greet = {
        "Hello. Hot one today.",
        "Well met. Durotar treating you well?",
        "Hello. Off to Orgrimmar?",
        "Hail. Did you pass any water on the way?",
        "Good day. Mind the scorpids.",
        "Hello there. Walking from Razor Hill?",
    },
    Alliance = {
        "Durotar. Orc country. Every rock is theirs.",
        "There's nothing here to hide behind but cactus.",
        "They picked the hardest ground on the map and dug in. That worries me.",
    },
    Races = {
        Orc = {
            "Durotar. Hard land for a hard people.",
            "We don't ask for a soft land. We ask for our own.",
            "Red dust on my boots again. It never quite washes off.",
        },
        Troll = {
            "Sen'jin is ours. The Echo Isles will be, again.",
            "We lost our island and our chief, and the orcs made room on their beach.",
            "That's the sea my grandfather fished. I can see his island from here.",
        },
    },
    Subzones = {
        ["Razor Hill"] = {
            Idle = {
                "Razor Hill. Orcs, a tower and a lot of spikes.",
                "Razor Hill's the first stop on the road.",
                "A Kul Tiran cannonball's still stuck in that wall.",
                "The barracks has more recruits than beds.",
                "Gar'Thok runs the place and sounds like he's gargling stones.",
                "Get your water here. There's nothing between this and the city.",
            },
            Greet = {
                "Hello. Razor Hill's a good town.",
                "Hail. Did you come up from the valley?",
                "Good day. Is there room in the barracks?",
            },
        },
        ["Sen'jin Village"] = {
            Idle = {
                "Sen'jin Village. The Darkspear's home now.",
                "Named for Vol'jin's father.",
                "Master Gadrin's looking for someone brave. That's never good.",
                "Masks on the huts, and every one's got an opinion of you.",
                "Nets, drums and the smell of fried fish.",
                "The raptors here are tame. That's what they told me.",
            },
        },
        ["Valley of Trials"] = {
            Idle = {
                "The Valley of Trials. Where young orcs learn.",
                "Boars, scorpions and imps. Good practice.",
                "There's a cave at the back with a bad green light in it.",
                "Everybody starts out chasing boars. Everybody.",
                "Hana'zua's lying by the road with a sting. Somebody should help.",
                "One gate in, one gate out, and a lot of sore young orcs in between.",
            },
        },
        ["Echo Isles"] = {
            Idle = {
                "The Echo Isles. Zalazane's madness holds them.",
                "The Darkspear's old home, out on the water.",
                "Hexed trolls. They used to be somebody's cousins.",
                "Tigers on the beach. I wasn't ready for that.",
                "Zalazane was a pupil of the man who leads them now.",
                "The water's shallow enough to wade. That's how they'll come at us.",
            },
        },
    },
}

P["Mulgore"] = {
    Idle = {
        "Mulgore. Endless grass and big skies.",
        "The tauren's home. Quiet and green.",
        "Plainstriders and kodo everywhere.",
        "Wind through the grass. Peaceful.",
        "Thunder Bluff rises over the plains.",
        "The Venture Company's drilling here. The tauren aren't happy.",
        "The prairie wolves keep their distance if you keep yours.",
        "I can see a storm a day before it gets here.",
        "There are tents down by the lake, and someone's singing.",
        "The Palemane gnolls have gone and ruined a perfectly good hill.",
        "Wells all over the plain, and the goblins have fouled half of them.",
        "Kodo on the move. I can feel it through my boots.",
    },
    Greet = {
        "Hello. Lovely plains.",
        "Well met. Earth mother keep you.",
        "Hello. Peaceful day.",
        "Hail. Are you walking up to the Bluff?",
        "Good day. Wide open sky today.",
        "Hello there. Have you seen the herds?",
    },
    Alliance = {
        "Tauren country. Big folk, big hooves.",
        "It's so peaceful I nearly forgot I'm not supposed to be here.",
        "You can be seen from miles away on this grass. So can they, at least.",
    },
    Races = {
        Tauren = {
            "Mulgore. The earth mother's gift to our people.",
            "Cairne led us here, and the centaur never followed. I give thanks for that.",
            "I know this wind. It smells of rain on warm earth.",
        },
        Gnome = {
            "So much grass. So few machines.",
            "I've been walking for an hour, and the same hill's still over there.",
            "The grass is over my head. I'm navigating by kodo.",
        },
    },
    Subzones = {
        ["Bloodhoof Village"] = {
            Idle = {
                "Bloodhoof Village. Cairne's own people.",
                "Tents and totems.",
                "Baine Bloodhoof looks out for the village. His father's shadow is long.",
                "Stonebull Lake's right there, and the fish practically jump out.",
                "There's a totem by the road older than any of the tents.",
                "The children here are taller than me.",
            },
            Greet = {
                "Hello. Welcome to Bloodhoof.",
                "Hail. Did you come down from the Bluff?",
                "Good day. Is that fish I smell?",
            },
        },
        ["Camp Narache"] = {
            Idle = {
                "Camp Narache. Young tauren start their hunts here.",
                "Quilboar in the hills.",
                "Chief Hawkwind's mother fetches her own water. Nobody can stop her.",
                "Red Cloud Mesa's all round us. It's like a bowl with the sky for a lid.",
                "They send the young ones out with a spear and a blessing.",
                "The Bristlebacks dug into the ravine, and they're not leaving politely.",
            },
        },
    },
}

P["The Barrens"] = {
    Idle = {
        "The Barrens. Grass and dust forever.",
        "The Crossroads is the heart of the Barrens.",
        "Quilboar, centaur, raptors. Busy place.",
        "The Barrens go on and on and on.",
        "Zhevras. They're everywhere.",
        "Someone's always asking about Mankrik's wife.",
        "There's an oasis up ahead. It might even be real.",
        "The lions sleep all day and I envy them.",
        "Giraffes. They don't care about the war at all.",
        "You could walk for a day and not change the view.",
        "The Gold Road's got no gold on it. Just dust and bandits.",
        "Something's wrong with those oases. Everything that drinks there grows too big.",
    },
    Greet = {
        "Hello. Long road, this.",
        "Well met. Seen Mankrik's wife?",
        "Hello. Hot, dry, and wide.",
        "Hail. Heading for the Crossroads?",
        "Good day. Watch for raptors in the long grass.",
        "Hello there. How far have you walked?",
    },
    Races = {
        Tauren = {
            "The Barrens. My people roamed here before the centaur.",
            "The centaur drove us across this grass for generations. I walk slowly here now, because I can.",
            "The bones in this dust are my people's. I step with care.",
        },
        Orc = {
            "Good open land. Room to breathe.",
            "A wolf, a clear road and nothing in front of me. That's a good day.",
            "Mankrik's axe has been sharp for a long time.",
        },
    },
    Subzones = {
        ["The Crossroads"] = {
            Idle = {
                "The Crossroads. Every road in the Barrens meets here.",
                "The Crossroads is always busy.",
                "Raiders hit the Crossroads every week.",
                "Thork's shouting again. Somebody must be coming.",
                "It's got an inn, a wyvern and a wall you could step over.",
                "Three messengers came in while I was filling my waterskin.",
            },
            Greet = {
                "Hello. Busy at the Crossroads.",
                "Hail. Which road did you come in on?",
                "Good day. Is it quiet so far?",
            },
        },
        ["Ratchet"] = {
            Idle = {
                "Ratchet. Goblins, boats and gold.",
                "The boat to Booty Bay leaves from here.",
                "They'll sell you a map, and then sell you the corrections.",
                "Southsea pirates are camped just down the beach. Terrible neighbours.",
                "The sea breeze is the only free thing in this town.",
                "Gazlowe's got a job for you, and a contract. Read the contract.",
            },
            Greet = {
                "Hello. Waiting for the boat?",
                "Hail. Has the boat been in yet?",
                "Good day. What are they charging for water?",
            },
        },
        ["Camp Taurajo"] = {
            Idle = {
                "Camp Taurajo. The tauren's outpost in the south Barrens.",
                "Smoked kodo and quiet talk. That's an evening here.",
                "The hunters here know where every herd is.",
                "Just a few tents by the road, and everyone stops for them.",
                "It's the last good fire before the Needles.",
                "They have tanned hides stretched out on every frame.",
            },
        },
        ["The Mor'shan Rampart"] = {
            Idle = {
                "Mor'shan. The Horde's line against Ashenvale.",
                "Dust on this side of the gate, and leaves on the other.",
                "There's lumber coming through that gate by the cartload.",
                "The grunts at the top haven't taken their eyes off the trees.",
                "I can smell rain from up there. I'd forgotten what rain smells like.",
                "The wall's full of elven arrows. They're using them as coat pegs.",
            },
        },
        ["Wailing Caverns"] = {
            Idle = {
                "The Wailing Caverns. The druids went mad down there.",
                "Strange noises from the caves.",
                "There's steam coming out of the rock, and it's moaning.",
                "They wanted to heal the Barrens, and it drove them mad.",
                "Something green's dripping down the walls.",
                "Naralex is asleep in there, and his nightmare's wide awake.",
            },
        },
    },
}

P["Stonetalon Mountains"] = {
    Idle = {
        "Stonetalon. High peaks and torn forests.",
        "The Venture Company cuts the trees here.",
        "Harpies on the cliffs.",
        "The Charred Vale. Burnt earth.",
        "Stonetalon Peak's way up there.",
        "Sawblades and sawdust. The goblins don't stop.",
        "That's Windshear Crag. It used to have trees on it.",
        "I don't know which is louder, the saws or the harpies.",
        "Cold mornings, steep paths, and a wyvern nest round every bend.",
        "There's a lake up by the peak. Clear as glass.",
        "Grimtotem on the bridge. Keep your hands where they can see them.",
        "They're clearing the whole valley, one stump at a time.",
    },
    Greet = {
        "Hello. Long climb.",
        "Well met. Watch for harpies.",
        "Hello. Off to Sun Rock?",
        "Hail. Are those saws still going?",
        "Good day. Is the path clear up ahead?",
        "Hello there. Come up from the Barrens?",
    },
    Races = {
        NightElf = {
            "The goblins tear down the forests. I want to tear them down.",
            "I counted the stumps until I couldn't bear to count.",
            "This mountain was singing when I was young. Now it grinds.",
        },
        Tauren = {
            "The earth bleeds where the goblins cut.",
            "These are old holy heights. Goblins do not ask whose.",
            "The Grimtotem bring shame here. They wear our faces.",
        },
    },
    Subzones = {
        ["Sun Rock Retreat"] = {
            Idle = {
                "Sun Rock Retreat. The Horde's camp in Stonetalon.",
                "A spring, a few tents, and a view that goes on forever.",
                "The healers here ask after the Charred Vale every morning.",
                "You have to climb for it, but the water's sweet.",
                "They named it for the red rock. It catches the evening light.",
                "Wyverns nest just above the huts. Everyone's used to the noise.",
            },
        },
        ["Stonetalon Peak"] = {
            Idle = {
                "Stonetalon Peak. The druids are up here.",
                "The climb up here nearly finished me.",
                "There's a forest on top of this mountain that nobody's touched.",
                "They watch the goblins from up here, and keep a list.",
                "It's so still up here. You'd never know about the saws below.",
                "Somebody planted new saplings by the path. Good for them.",
            },
        },
    },
}

P["Thousand Needles"] = {
    Idle = {
        "Thousand Needles. Stone spires everywhere.",
        "The Shimmering Flats. Racing goblins and gnomes.",
        "Centaur in the canyon.",
        "Freewind Post sits up on the mesas.",
        "Long fall off these needles.",
        "Quiet country, apart from the racers.",
        "All this was under the sea once. You can find shells.",
        "The Great Lift creaks. I try not to listen.",
        "Galak centaur down below, harpies up above.",
        "Every spire's got a shadow as long as a road.",
        "There are wind serpents riding the warm air between the rocks.",
        "I dropped a stone off the edge and never heard it land.",
    },
    Greet = {
        "Hello. Long way down from here, isn't it?",
        "Well met. Seen the races?",
        "Hello. High up, aren't we?",
        "Hail. Did you come down on the lift?",
        "Good day. Hold on to your hat up here.",
        "Hello there. Going out to the Flats?",
    },
    Subzones = {
        ["Freewind Post"] = {
            Idle = {
                "Freewind Post. Tauren on the mesas.",
                "Rope bridges between the spires.",
                "The bridges creak and nobody here even blinks.",
                "You could pitch a tent, roll over, and never be seen again.",
                "The wyverns just step off the edge and go.",
                "I can see the salt flats shining from here.",
            },
        },
        ["Mirage Raceway"] = {
            Idle = {
                "Mirage Raceway. Goblins and gnomes and engines.",
                "Gnomes against goblins. Fast and loud.",
                "Somebody's engine just flew past without the rest of the car.",
                "It's two camps, one track and a hundred lawsuits.",
                "Kravel's taking bets. He's always taking bets.",
                "The salt's so white it hurts to look at.",
            },
        },
    },
}

P["Desolace"] = {
    Idle = {
        "Desolace. Grey and empty.",
        "Centaur clans fight over every rock.",
        "Maraudon's somewhere out there.",
        "Kodo graveyard to the east. Bones everywhere.",
        "Nothing grows in Desolace.",
        "The naga are on the coast.",
        "The Burning Legion has people out here. Nobody else would want it.",
        "The dust's the same colour as the sky. I've lost the horizon.",
        "Magram, Gelkis, Maraudine, Kolkar. The centaur can't agree on anything.",
        "There's nothing on this road but vultures and me.",
        "Mannoroc Coven's over that way. Warlocks and doomguards. Go round.",
        "I found a tree. It was dead, but it was a tree.",
    },
    Greet = {
        "Hello. Bleak, isn't it?",
        "Well met. Long road.",
        "Hello. Seen any centaur?",
        "Hail. Are you lost as well?",
        "Good day. Any centaur behind you?",
        "Hello there. First voice I've heard in hours.",
    },
    Races = {
        Tauren = {
            "The kodo come here to die. A sacred place.",
            "The centaur killed this land. It was green in the oldest songs.",
            "I walked with an old kodo a little way. It knew where it was going.",
        },
        NightElf = {
            "Even the earth here is tired.",
            "Zaetar's shame lies under this dust. The centaur came of it.",
            "No seed would take here. I have tried.",
        },
    },
    Subzones = {
        ["Shadowprey Village"] = {
            Idle = {
                "Shadowprey Village. Horde camp on the coast.",
                "Trolls with fishing nets and no interest in the war.",
                "The dock's the only place here that isn't grey.",
                "They fish for things I've no name for. Good in a stew, though.",
                "There are naga just up the shore. The nets come back cut.",
                "The salt wind's a mercy after all that dust.",
            },
        },
        ["Nijel's Point"] = {
            Idle = {
                "Nijel's Point. The Alliance's camp up in the hills.",
                "There's grass up here. Real grass.",
                "One narrow path up. It's easy to hold.",
                "They've got shade, water and a view of nothing.",
                "You can watch the centaur fight each other from up here.",
                "It's like somebody forgot to kill this one corner of Desolace.",
            },
        },
        ["Kodo Graveyard"] = {
            Idle = {
                "The Kodo Graveyard. Bones as big as houses.",
                "The old kodo come here at the end.",
                "The ribs are big enough to camp in. I wouldn't.",
                "A goblin's out here selling kodo whistles. Smeed's got no shame.",
                "The vultures wait. They're patient, and so are the kodo.",
                "It's quieter than any graveyard I've been in.",
            },
        },
    },
}

P["Feralas"] = {
    Idle = {
        "Feralas. Giant trees and giant beasts.",
        "Dire Maul's ruins are here.",
        "Gnolls, ogres, and yetis.",
        "The forest is ancient. Older than anything.",
        "Feralas. Wet and wild.",
        "The Twin Colossals are to the west.",
        "It rained, and then it rained harder.",
        "There's a waterfall behind every third tree.",
        "The Gordunni ogres have taken over half the old ruins.",
        "Hippogryphs on the cliffs. Keep back from the nests.",
        "Some of these trees were here before there were kingdoms.",
        "Something up in the Dream Bough's making the dragons sick.",
    },
    Greet = {
        "Hello. Big trees, huh?",
        "Well met. Watch out for the ogres.",
        "Hello. Off to Dire Maul?",
        "Hail. Is the ferry running to the island?",
        "Good day. Did you hear that roar?",
        "Hello there. Dry spot over here, if you want it.",
    },
    Races = {
        NightElf = {
            "Eldre'Thalas. The old city of the Highborne. Dire Maul now.",
            "I knew someone who lived in that city, before it shut itself away.",
            "The Highborne here kept a demon in a cage to stay young. We don't speak of it.",
        },
    },
    Subzones = {
        ["Camp Mojache"] = {
            Idle = {
                "Camp Mojache. Tauren in the forest.",
                "There's a wolf pack just outside, and nobody seems bothered.",
                "The leatherworkers here know their trade.",
                "The waterfall sends you to sleep. I nearly missed my wyvern.",
                "They've strung their tents right along the cliff.",
                "Yeti hides, wolf hides, and somebody swearing at a needle.",
            },
        },
        ["Feathermoon Stronghold"] = {
            Idle = {
                "Feathermoon Stronghold. The night elves' island fort.",
                "The naga sing at night from the other island. It's not a nice song.",
                "You need a boat to get here. That's the idea.",
                "It's named for Shandris, and she's as sharp as the stories say.",
                "Archers on every balcony, looking out at the water.",
                "The sea's warm here. I don't trust what's in it.",
            },
        },
        ["Dire Maul"] = {
            Idle = {
                "Dire Maul. The Highborne's ruined city.",
                "Ogres in the halls. Ghosts in the gardens.",
                "They called it Eldre'Thalas once. The ogres call it home.",
                "There's an arena in the middle. Ogres do love a fight.",
                "The library's still standing, and it's still got a librarian.",
                "Three wings, and something nasty in every one.",
            },
        },
    },
}

P["Dustwallow Marsh"] = {
    Idle = {
        "Dustwallow Marsh. Mud and dragons.",
        "Onyxia's lair is in the Wyrmbog.",
        "Theramore sits on the coast.",
        "Black dragonkin in the south.",
        "The marsh smells of rot.",
        "Crocolisks everywhere.",
        "There's a burnt-out inn by the road. Nobody agrees on who did it.",
        "The spiders out here string webs right across the path.",
        "Alcaz Island's out there. They say nobody comes back from it.",
        "The fog's got a taste to it.",
        "Something splashed. Something large.",
        "Turtles, raptors and one very bad-tempered hydra.",
    },
    Greet = {
        "Hello. Muddy out here.",
        "Well met. Watch for dragonkin.",
        "Hello. Off to Theramore?",
        "Hail. Is the road flooded up ahead?",
        "Good day. Did you pass the burnt inn?",
        "Hello there. Stay out of the reeds.",
    },
    Alliance = {
        "Theramore. Jaina's city. Our foothold on Kalimdor.",
        "We founded that city with the people who got away from Lordaeron.",
        "Jaina believes in peace. Some days I think she's the only one.",
    },
    Horde = {
        "Brackenwall Village. Our camp in the marsh.",
        "The ogres here were burned out by black dragons and came to us for shelter.",
        "Jaina Proudmoore keeps her word. I can't say that about her neighbours.",
    },
    Subzones = {
        ["Theramore Isle"] = {
            Idle = {
                "Theramore. Lady Jaina's city.",
                "Ships in and out of Theramore all day.",
                "Theramore's walls are strong.",
                "The harbor boat goes to Menethil, if you've had enough of mud.",
                "There's a mage's tower in the middle, and the light's always on.",
                "Soldiers drilling in the square. Somebody's nervous.",
            },
        },
        ["Brackenwall Village"] = {
            Idle = {
                "Brackenwall Village. Orcs in the marsh.",
                "The black dragonkin raid this place.",
                "Ogres at the gate, and the orcs let them stand there.",
                "The mud here's been walked on so much it's nearly a road.",
                "Nazeer Bloodpike wants proof about that burnt inn.",
                "The mosquitoes carry off the smaller children, I'm told.",
            },
        },
        ["Wyrmbog"] = {
            Idle = {
                "The Wyrmbog. Onyxia's whelps everywhere.",
                "Dragons nest here. Walk softly.",
                "The ground's hot in places. That's not the sun.",
                "The bones here are from dragons. Something killed them, and I'd like to know what.",
                "Keep your voice down. Every egg's got a mother.",
                "That cave mouth's shaped like a dragon's jaw. Subtle.",
            },
        },
    },
}

P["Tanaris"] = {
    Idle = {
        "Tanaris. Sand forever.",
        "Gadgetzan's the only town for miles.",
        "The Caverns of Time are somewhere out here.",
        "Zul'Farrak in the west. Trolls in the sand.",
        "Pirates on the coast. Wastewander bandits in the dunes.",
        "Sand in everything.",
        "The heat comes off the ground like an oven door.",
        "Silithid tunnels in the south. They're getting closer to town.",
        "Water's worth more than gold past those walls.",
        "I saw a lake. It was sand.",
        "That big sandy hill just moved.",
        "The bronze dragons wander about here looking like people.",
    },
    Greet = {
        "Hello. Sand in your boots yet?",
        "Well met. Water?",
        "Hello. Off to Gadgetzan?",
        "Hail. Do you have any water left?",
        "Good day. Did you come round by the port?",
        "Hello there. Cover your face, the wind's up.",
    },
    Races = {
        Troll = {
            "Zul'Farrak. The Sandfury tribe. Not friends of mine.",
            "The Sandfury have a god with a hundred heads. That's too many heads.",
            "My people love the sun, but not this much of it.",
        },
        Gnome = {
            "Goblin country. I keep my tools close.",
            "My goggles are full of sand, and they're sealed.",
            "The goblins charge you to ask the price. I've checked.",
        },
    },
    Subzones = {
        ["Gadgetzan"] = {
            Idle = {
                "Gadgetzan. Goblins, guards and gold.",
                "The Steamwheedle Cartel runs this town.",
                "Gadgetzan. The water tower's the most precious thing here.",
                "The bruisers don't take sides. They just hit whoever started it.",
                "There's a cage in the square for fighting. People pay to watch.",
                "The auctioneer here hasn't stopped for breath since noon.",
            },
            Greet = {
                "Hello. Welcome to Gadgetzan.",
                "Hail. Come in out of the sun.",
                "Good day. Is the water any cheaper today?",
            },
        },
        ["Steamwheedle Port"] = {
            Idle = {
                "Steamwheedle Port. Goblin ships.",
                "The pirates are just down the beach. The goblins sell them rope.",
                "There's a stand here where you can buy anything that fell off a ship.",
                "It's the one cool breeze in Tanaris, and it smells of fish.",
                "The crates here don't match the labels. I'm not asking.",
                "Yeh'kinya's wandering about, asking after trolls and eggs.",
            },
        },
        ["Caverns of Time"] = {
            Idle = {
                "The Caverns of Time. The bronze dragons watch here.",
                "There's a dragon curled round the entrance. He's not asleep.",
                "I walked up to it, and my shadow got there first.",
                "The sand here runs uphill. I watched it.",
                "You feel like you've been here before. Maybe you have.",
                "There's a house sticking out of the rock that hasn't been built yet.",
            },
        },
    },
}

P["Un'Goro Crater"] = {
    Idle = {
        "Un'Goro. Hot, steamy and full of dinosaurs.",
        "Devilsaurs. Stay out of their way.",
        "The crater's like another world.",
        "Strange crystals everywhere.",
        "Fire Plume Ridge is still smoking.",
        "The silithid are moving in from the south.",
        "There's a goblin lost in the tar somewhere. Or there was.",
        "I followed a footprint for a while, then saw the size of it.",
        "The tar pits bubble like stew. Don't stand near them.",
        "The flowers here try to eat you. Even the flowers.",
        "Walls all round and steam over the top. Like a pot with the lid on.",
        "Gorishi hive's dug in to the south, and they're digging faster.",
    },
    Greet = {
        "Hello. Watch for devilsaurs.",
        "Well met. Strange place, isn't it?",
        "Hello. Crystal hunting?",
        "Hail. Did it see you? Did it follow you?",
        "Good day. Keep your voice down, they've got good ears.",
        "Hello there. Are you with Marshal's people?",
    },
    Races = { Gnome = {
        "Everything in this crater could eat me in one bite.",
        "I measured one of its teeth. It was my height.",
        "I'd love to study it all. From a very high tower.",
    } },
    Subzones = {
        ["Marshal's Refuge"] = {
            Idle = {
                "Marshal's Refuge. Safe, mostly.",
                "Camps and caves. The only shelter in the crater.",
                "Marshal's lost half his people out here and written it all down.",
                "There's a fellow here called Linken. He's hit his head, I think.",
                "The crates say they came by air. They landed a bit hard.",
                "They sleep up on the ledges. Devilsaurs can't climb. I've asked twice.",
            },
        },
        ["Fire Plume Ridge"] = {
            Idle = {
                "Fire Plume Ridge. The volcano's still awake.",
                "It's hotter than the rest of the crater, and that's saying something.",
                "Living fire walks about up there like it's out for the air.",
                "Every few minutes the whole hill grumbles.",
                "You can see every corner of the crater from the top, if your boots last.",
                "That path's fresh stone. It was lava yesterday.",
            },
        },
    },
}

P["Silithus"] = {
    Idle = {
        "Silithus. Sand and bugs.",
        "The silithid are everywhere.",
        "Ahn'Qiraj is to the south.",
        "Cenarion Hold watches the hive.",
        "Twilight's Hammer cultists in the hills.",
        "Nothing good lives here.",
        "The ground's humming. That's them, underneath.",
        "I shook out my bedroll, and it ran off.",
        "There's a sword hilt sticking out of that dune, and it's old.",
        "The cultists wear those robes even in this heat. That's faith for you.",
        "Three hives, and they all go down further than anybody's been.",
        "Sandstorm coming. Cover your mouth, or you'll be chewing it for a week.",
    },
    Greet = {
        "Hello. Itchy place, isn't it?",
        "Well met. Watch out for bugs.",
        "Hello. Off to Cenarion Hold?",
        "Hail. Anything crawling on you? Check.",
        "Good day. Did the wind take your tent as well?",
        "Hello there. How are they holding at the Hold?",
    },
    Races = {
        NightElf = {
            "The War of the Shifting Sands. My people fought here.",
            "I lost friends in this sand. The wind uncovers them now and then.",
            "Fandral broke the scepter here in his grief. I was angry once. I'm not now.",
        },
    },
    Subzones = {
        ["Cenarion Hold"] = {
            Idle = {
                "Cenarion Hold. The druids watch the hive.",
                "Druids, soldiers, and a lot of sand.",
                "Commander Mar'alith writes letters to someone who won't be answering.",
                "They've got a well, and it's guarded better than the gold.",
                "Every side sends people here. The bugs don't care which.",
                "There's a list of the missing by the inn. It's a long list.",
            },
        },
        ["The Scarab Wall"] = {
            Idle = {
                "The Scarab Wall. Ahn'Qiraj is behind it.",
                "It's taller than any city wall, and it was built to keep something in.",
                "There's a gong out front. Don't touch the gong.",
                "Put your ear to the stone. No, don't.",
                "The carvings were cut by both dragons and elves. They don't often agree.",
                "It was sealed a thousand years ago, and something's scratching on the far side.",
            },
        },
    },
}

---------------------------------------------------------------------------
-- Kalimdor: the north
---------------------------------------------------------------------------
P["Teldrassil"] = {
    Idle = {
        "Teldrassil. The world tree.",
        "So green. So quiet.",
        "Nightsabers in the forest.",
        "The furbolgs have gone mad here.",
        "Darnassus is just west.",
        "The forest is alive. You can feel it.",
        "The light comes down purple through the leaves.",
        "It's hard to believe there's an ocean under all this.",
        "The timberlings have gone bad. Somebody ought to ask why.",
        "An owl's been following me since the lake.",
        "Ban'ethil's a barrow for sleeping druids. Something else moved in.",
        "The roots go down to the sea floor, they say.",
    },
    Greet = {
        "Ishnu-alah. Hello.",
        "Well met. Lovely forest.",
        "Hello. Peace be with you.",
        "Good evening. Are you walking to Darnassus?",
        "Hail. Did the spiders trouble you?",
        "Hello there. The road's quiet tonight.",
    },
    Races = {
        NightElf = {
            "Teldrassil. Our new home, grown from the old.",
            "The dragons never gave this tree their blessing. I try not to think about it.",
            "I walk here at night, when the leaves give their own light.",
        },
    },
    Subzones = {
        ["Dolanaar"] = {
            Idle = {
                "Dolanaar. Quiet little village.",
                "Dolanaar's inn is in a tree.",
                "There's a moonwell just down the path. Good for the nerves.",
                "The road splits here, and every fork is lovely.",
                "The herbalist has sent someone out for spider legs again.",
                "They hang lanterns here that burn without any heat.",
            },
        },
        ["Shadowglen"] = {
            Idle = {
                "Shadowglen. Young night elves start here.",
                "Spiders and furbolgs. Peaceful, otherwise.",
                "Aldrassil's that great tree with the ramp going round it.",
                "The webwood cave's full of eggs. Tread lightly.",
                "Nothing in here's in a hurry, not even the nightsabers.",
                "The grellkin have been stealing again. Look at them run.",
            },
        },
        ["Rut'theran Village"] = {
            Idle = {
                "Rut'theran. The boat to Auberdine leaves from here.",
                "It's one dock, one roost and the whole sea.",
                "The hippogryphs don't like the wind off the water.",
                "You can see the trunk from down here. It goes up and up.",
                "That portal takes you right up into the city. It tickles.",
                "Fishing's good off the end, if you don't fall in.",
            },
        },
    },
}

P["Darkshore"] = {
    Idle = {
        "Darkshore. Grey sea and old ruins.",
        "Highborne ruins along the coast.",
        "Bears and furbolgs in the woods.",
        "The sea's cold and grey.",
        "Auberdine's the only town.",
        "Darkshore. The name fits.",
        "There's a dead sea monster on the beach, and it's bigger than the town.",
        "Moonkin in the ruins. Don't wake them up.",
        "Every cave along here's got murlocs or worse.",
        "There's a sword the size of a tower stuck in the ground down south.",
        "The mist comes in and takes the road with it.",
        "Ameth'Aran's full of people who died ten thousand years ago.",
    },
    Greet = {
        "Hello. Grey day.",
        "Well met. Off to Auberdine?",
        "Hello. Cold wind.",
        "Hail. Did you come in on the boat?",
        "Good day. If you can call it a day.",
        "Hello there. Is the bridge still up?",
    },
    Races = { NightElf = {
        "Our old cities lie broken along this shore.",
        "The Sundering broke Bashal'Aran in one night. We still walk round it.",
        "I remember this coast with lights along it.",
    } },
    Subzones = {
        ["Auberdine"] = {
            Idle = {
                "Auberdine. Boats to Teldrassil and Menethil.",
                "Night elves and dwarves. Strange company.",
                "The dock boards are green, and so are the passengers.",
                "They keep lamps lit on the pier all day. It's that dark.",
                "Half the town's waiting for a boat, and the other half just got off one.",
                "There's a sick sea creature for every fisherman here.",
            },
        },
    },
}

P["Ashenvale"] = {
    Idle = {
        "Ashenvale. Ancient forest.",
        "The orcs cut the trees. The night elves fight back.",
        "Satyrs in the woods.",
        "Ashenvale's trees are older than any city.",
        "Furbolgs and wolves.",
        "The war never stops here.",
        "You can smell sawdust in the east. In the west it's all flowers.",
        "Something in the Raynewood's talking to the trees.",
        "There's a shrine by the lake where deer still come to drink.",
        "The Thistlefur have turned on everyone.",
        "Blackfathom's along the coast. The cultists like the damp.",
        "I keep hearing axes, and then I keep hearing arrows.",
    },
    Greet = {
        "Hello. Lovely forest.",
        "Well met. Watch for satyrs.",
        "Hello. Off to Astranaar?",
        "Hail. Did you hear horns just now?",
        "Good day. Which way's the lake?",
        "Hello there. Stay on the path, there are traps.",
    },
    Alliance = {
        "The Horde cuts down these trees. We stop them.",
        "They send a hundred axes, and we send ten archers. So far it's enough.",
        "Somebody has to stand between those saws and the lake. That's us.",
    },
    Horde = {
        "The night elves defend every tree. We need the wood.",
        "Orgrimmar won't build itself out of cactus.",
        "There's an arrow behind every leaf, and a grunt's grave under every tree.",
    },
    Races = {
        NightElf = {
            "Ashenvale. Cenarius walked here once.",
            "Every stump on this road was somebody's shade for a thousand years.",
            "We slept too long, and woke up to the sound of axes.",
        },
        Orc = {
            "Grom Hellscream killed Cenarius here. A great victory, or a great mistake.",
            "We came for timber and found a demigod. Nobody warned us.",
            "The Warsong clan cut first and asked later. We're still paying for it.",
        },
    },
    Subzones = {
        ["Astranaar"] = {
            Idle = {
                "Astranaar. Night elves on the lake.",
                "Sentinels guard the bridges.",
                "It's got one road in, one road out, and water all round.",
                "Raene Wolfrunner never puts down that bow.",
                "They light the bridge at night, and the moths come.",
                "There are scorch marks on the inn. That's new.",
            },
        },
        ["Splintertree Post"] = {
            Idle = {
                "Splintertree Post. The Horde's outpost in the forest.",
                "The night elves raid this place often.",
                "There's a mountain of logs, and they want another one.",
                "The grunts here count arrows in the walls for fun.",
                "There's a demon's camp just down the road. Nobody mentions that at the gate.",
                "Everything here's built out of the thing they're fighting over.",
            },
        },
        ["Demon Fall Canyon"] = {
            Idle = {
                "Demon Fall Canyon. Where Mannoroth fell.",
                "Grom freed the orcs from the blood curse here.",
                "Grom's monument is up at the end. People leave weapons there.",
                "The rock's burned black where the demon went up.",
                "There are still demons walking this canyon. They didn't get the news.",
                "One axe blow and a whole people woke up. It happened right here.",
            },
        },
    },
}

P["Azshara"] = {
    Idle = {
        "Azshara. Ruins and naga.",
        "The Highborne lived here once.",
        "Satyrs in the ruins.",
        "The sea is close. The naga closer.",
        "Autumn colours everywhere.",
        "Queen Azshara's city lies under the sea.",
        "The leaves never stop falling, and the trees are never bare.",
        "Nobody lives out here. Look at it. Nobody.",
        "There's a blue dragon up on those cliffs, and he hates all of us.",
        "The beach is all naga and giants. It's a pity, it's a lovely beach.",
        "Those pillars were a palace road once.",
        "The cliffs drop straight into the sea. Don't step back to admire them.",
    },
    Greet = {
        "Hello. Beautiful ruins.",
        "Well met. Watch for naga.",
        "Hello. Quiet place.",
        "Hail. I didn't expect to meet anybody here.",
        "Good day. Is that giant still down on the beach?",
        "Hello there. Did you climb up from the shore?",
    },
    Races = { NightElf = {
        "Azshara's name is a curse to my people.",
        "She was the loveliest thing any of us had seen, and she let them in.",
        "I can still read the names carved on these stones.",
    } },
    Subzones = {
        ["Valormok"] = {
            Idle = {
                "Valormok. The Horde's camp in Azshara.",
                "It's one tower, two tents and a very bored grunt.",
                "The wyvern's the only one here who likes the view.",
                "You could hear a leaf land in this camp. I just did.",
                "Supplies come late out here, when they come.",
                "They're keeping an eye on the elves, who are keeping an eye on them.",
            },
        },
        ["Talrendis Point"] = {
            Idle = {
                "Talrendis Point. Night elves hold it.",
                "A few sentinels, a hippogryph and a lot of wind.",
                "It's the last friendly bow before the ruins, if they like you.",
                "They've been posted here so long that the squirrels know them.",
                "From here they see everyone who comes up from Ashenvale.",
                "The moonlight's good up here. They picked it for that.",
            },
        },
    },
}

P["Felwood"] = {
    Idle = {
        "Felwood. The forest is poisoned.",
        "Demons tainted everything here.",
        "Satyrs and corrupted furbolgs.",
        "Fel ooze in every pool.",
        "The trees are dying.",
        "The Emerald Circle tries to heal this place.",
        "The water's green, and it's smoking.",
        "The Timbermaw are the only furbolgs here who kept their heads.",
        "Jaedenar's down that path. Turn round.",
        "My eyes sting just standing here.",
        "There's a hole in those woods where a demon lord stood. Tichondrius, they say.",
        "Some plants still grow clean. The druids prize them.",
    },
    Greet = {
        "Hello. Sick forest.",
        "Well met. Don't touch the water.",
        "Hello. Stay safe.",
        "Hail. Did anything drip on you?",
        "Good day. Are the Timbermaw letting people through?",
        "Hello there. Breathe through your sleeve.",
    },
    Races = {
        NightElf = {
            "Felwood. Demons poisoned our forest. I'll never forgive them.",
            "The demons left, and the poison stayed.",
            "I came here as a girl. There was a brook just there.",
        },
        Tauren = {
            "The earth here is in pain.",
            "I put my hand to the ground, and it flinched.",
            "The trees here are crying, and it runs down green.",
        },
    },
    Classes = { DRUID = {
        "Felwood needs healing. So much healing.",
        "I healed one sapling today. One. I'll be back tomorrow.",
        "The bears here look at me and don't know what I am. I grieve for them.",
    } },
    Subzones = {
        ["Bloodvenom Post"] = {
            Idle = {
                "Bloodvenom Post. The Horde's camp in Felwood.",
                "There's a green waterfall out back. Nobody drinks here.",
                "The wind rider won't eat anything that grew nearby.",
                "They boil the water, then they boil it again.",
                "It's wedged into the hillside, like it's trying not to touch the ground.",
                "The guards here sneeze green. They say it passes.",
            },
        },
        ["Talonbranch Glade"] = {
            Idle = {
                "Talonbranch Glade. The night elves' outpost.",
                "The trees are still green in here. You can see exactly where it stops.",
                "They hold this one clearing and won't give up a leaf of it.",
                "Hippogryphs grooming their wings. They hate the smell, too.",
                "Somebody here sings to the saplings. It seems to help.",
                "It's the cleanest air in Felwood. Take a big breath.",
            },
        },
    },
}

P["Winterspring"] = {
    Idle = {
        "Winterspring. Snow and peace.",
        "Frostsabers in the snow.",
        "Everlook's the only town.",
        "Cold, but beautiful.",
        "The furbolgs here are friendly. Some of them.",
        "Blue dragons in the east.",
        "My eyelashes have frozen together.",
        "There are owlbeasts in the drifts. Look for the eyes.",
        "The hot springs are wonderful, if you can face getting out again.",
        "Darkwhisper Gorge is down south. Nobody comes back with good stories.",
        "There's a ghost elf out by the frozen lake, still going about her day.",
        "The snow squeaks. That's how you know it's properly cold.",
    },
    Greet = {
        "Hello. Cold out here.",
        "Well met. Off to Everlook?",
        "Hello. Beautiful snow.",
        "Hail. Did the Timbermaw let you through the tunnel?",
        "Good evening. There's frost on your eyebrows.",
        "Hello there. Have you seen the white cats?",
    },
    Races = { NightElf = {
        "Winterspring. Peaceful. My people love it here.",
        "Kel'Theril's ice holds people I might have known.",
        "The Wintersaber trainers will let you help, if you've a year to spare.",
    } },
    Subzones = {
        ["Everlook"] = {
            Idle = {
                "Everlook. Goblins in the snow.",
                "Everlook's inn is warm. Thank the stars.",
                "They've got heated pipes under the street. They charge you for walking on it.",
                "You can see your breath, and a goblin trying to sell you a scarf.",
                "It's the last shop in the world. They price it that way.",
                "Umi's got a mechanical yeti, and she's far too proud of it.",
            },
            Greet = {
                "Hello. Warm up at the inn.",
                "Hail. Shut the gate, you're letting the cold in.",
                "Good day. Did you walk here? All the way?",
            },
        },
    },
}

P["Moonglade"] = {
    Idle = {
        "Moonglade. Sacred ground.",
        "The druids gather here.",
        "Peaceful. The most peaceful place in the world.",
        "Malfurion sleeps nearby. In the Dream.",
        "The lake glows under the moon.",
        "Nothing fights in Moonglade.",
        "I put my sword down by the lake, and I didn't miss it.",
        "There's a stag watching me, and he isn't afraid.",
        "Cenarius's own shrine is up on that hill.",
        "They hold a festival here when the moon's right. Lanterns everywhere.",
        "Keeper Remulos walks these woods. Half stag, and all of him patient.",
        "Even the wind's careful here.",
    },
    Greet = {
        "Hello. Peaceful, isn't it?",
        "Well met. Peace be with you.",
        "Hello. Druids everywhere.",
        "Hail. Did you come in through the tunnel?",
        "Good evening. Have you sat by the lake yet?",
        "Hello there. You can lower your voice. Everybody does.",
    },
    Classes = { DRUID = {
        "Moonglade. Every druid's home.",
        "I learned to walk as a bear on that shore. I fell in twice.",
        "The Circle argues, but we do it quietly when we're here.",
    } },
    Subzones = {
        ["Nighthaven"] = {
            Idle = {
                "Nighthaven. The druids' village.",
                "Night elves and tauren at the same table. It can be done.",
                "They don't lock their doors here. I don't think they have locks.",
                "There's one lamp lit and a whole library open.",
                "The flight masters here talk only to druids. I did try.",
                "Somebody left a bowl of fruit out for anyone who's passing.",
            },
        },
    },
}
