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
    },
    Greet = {
        "Hello. Welcome to Stormwind.",
        "Good day. Busy city, isn't it?",
        "Well met. Lost in the canals again?",
    },
    Alliance = { "The heart of the Alliance. It's good to be back." },
    Horde = { "The heart of the Alliance. Keep your hood up." },
    Races = {
        Human = { "Home. The Gilded Rose, a hot meal, the Cathedral bells." },
        Dwarf = { "Fine stonework. Not Ironforge fine, but fine." },
        NightElf = { "So much stone. Not a living tree in sight, except in the park." },
        Gnome = { "So many of our people live here now. Since Gnomeregan." },
    },
    Subzones = {
        ["Trade District"] = {
            Idle = { "The Trade District. Every merchant in the city, shouting at once.",
                "The auction house is packed again.", "Mind your purse. Busy streets, quick hands." },
            Greet = { "Hello. Buying or selling today?" },
        },
        ["Old Town"] = {
            Idle = { "Old Town. SI:7 keeps an eye on everyone down here.", "Rough end of the city, this.",
                "The Pig and Whistle's just round the corner." },
            Greet = { "Hello. Careful who you talk to in Old Town." },
        },
        ["Cathedral Square"] = {
            Idle = { "The Cathedral of Light. The bells carry across the whole city.",
                "Priests and paladins everywhere in the square.", "The orphans play round the fountain. Somebody should feed them." },
            Greet = { "The Light be with you. Hello." },
        },
        ["The Dwarven District"] = {
            Idle = { "The Dwarven District. Smells of the forge, like home for some.",
                "Smiths and miners. The deeprun tram's just there.", "Hammers ringing all day long down here." },
        },
        ["Stormwind Keep"] = {
            Idle = { "The keep. Bolvar holds court for the boy king here.", "Guards on every step of the keep.",
                "The throne's been empty for a long time." },
        },
        ["Valley of Heroes"] = {
            Idle = { "Lothar's statue watches the gate. He earned it.", "The Valley of Heroes. Good place to feel small.",
                "Plenty of heroes on that list. Not one farmer." },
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
    },
    Greet = {
        "Hello. Warm enough in here for you?",
        "Well met. Mind the forge, it bites.",
        "Good to see you. Fancy an ale?",
    },
    Horde = { "Inside a mountain full of dwarves. Quietly, now." },
    Races = {
        Dwarf = { "Home. The forge, the ale, the noise. All of it." },
        Gnome = { "We share their halls since Gnomeregan fell. They've been good to us." },
        Human = { "Never seen stonework like it. Not even in Stormwind." },
        NightElf = { "Under a mountain. I miss the sky." },
    },
    Subzones = {
        ["The Great Forge"] = {
            Idle = { "The Great Forge. The heart of Ironforge.", "Smiths and smelters as far as I can see.",
                "Molten metal pouring like water. Stand back." },
        },
        ["Tinker Town"] = {
            Idle = { "Tinker Town. The gnomes made a home of it.", "Something in here is always about to explode.",
                "Gears, springs and steam. Mekkatorque's people are busy." },
            Greet = { "Hello. Mind the clockwork." },
        },
        ["The Commons"] = {
            Idle = { "The Commons. Bank, auction house and every merchant.", "Busy, busy, busy.",
                "The Commons is the best place to watch people." },
        },
        ["The Mystic Ward"] = {
            Idle = { "The Mystic Ward. Priests and mages, all in robes.", "Quiet in here. Quieter than the rest of the city.",
                "Even the dwarves whisper in the Mystic Ward." },
        },
        ["Hall of Explorers"] = {
            Idle = { "The Hall of Explorers. History, in stone and bone.", "Old maps and older bones in here.",
                "The Explorers' League has found half the world's secrets." },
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
    },
    Greet = {
        "Hello. Mind the sludge.",
        "Well met. Find your way all right?",
        "Hello. Took the lift down, did you?",
    },
    Alliance = { "Lordaeron's capital, full of the dead. Stay close." },
    Races = {
        Scourge = { "Home. Such as it is." },
        Orc = { "The Forsaken are allies. I keep telling myself that." },
        Tauren = { "No earth beneath my hooves. Just stone and the dead." },
        Troll = { "Plenty of voodoo down here. Not the good kind." },
    },
    Subzones = {
        ["The Apothecarium"] = {
            Idle = { "The Royal Apothecary Society. Don't touch anything.", "Something's bubbling in every corner.",
                "I'd rather not know what they're brewing." },
        },
        ["The Trade Quarter"] = {
            Idle = { "The Trade Quarter. Merchants in the dark.", "Bank, auction house, and a lot of bones.",
                "Business goes on, even for the dead." },
        },
        ["Royal Quarter"] = {
            Idle = { "The Royal Quarter. The Dark Lady is near.", "Varimathras stands beside her. I don't like it.",
                "The banshee queen's court. Keep your voice low." },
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
    },
    Greet = {
        "Hello. Lovely day in Elwynn.",
        "Good day. Off to Stormwind?",
        "Well met. Watch out for the gnolls.",
    },
    Horde = { "So this is Elwynn. Soft country." },
    Races = {
        Human = { "Elwynn. Every human child knows these woods." },
        Orc = { "The Horde marched through these woods once. Long ago." },
    },
    Subzones = {
        ["Goldshire"] = {
            Idle = { "Goldshire. The Lion's Pride Inn is always full.", "Marshal Dughan keeps the peace here. Mostly.",
                "Every new recruit passes through Goldshire." },
            Greet = { "Hello. Fancy a drink at the Lion's Pride?" },
        },
        ["Northshire Valley"] = {
            Idle = { "Northshire. The abbey's bells carry all the way up here.",
                "Kobolds and wolves. The valley's first lessons.", "Brother Paxton's healing everyone again." },
        },
        ["Northshire Abbey"] = {
            Idle = { "Northshire Abbey. Where it all began for so many.", "The priests here have seen a thousand recruits." },
        },
        ["Fargodeep Mine"] = {
            Idle = { "Fargodeep Mine. Kobolds took it from the miners.", "Dark in here. Candles everywhere." },
        },
        ["Eastvale Logging Camp"] = {
            Idle = { "The logging camp. Busy saws and busy gnolls.", "Lumber for Stormwind comes from here." },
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
    },
    Greet = {
        "Hello. Rough country, this.",
        "Good to see you. Watch out for red bandanas.",
        "Well met. Westfall needs all the help it can get.",
    },
    Alliance = { "Westfall was Stormwind's breadbasket once. Look at it now." },
    Races = {
        Human = { "My family knew farmers out here. I hope they got out." },
        Dwarf = { "Flat country. No mountains to hide in." },
    },
    Subzones = {
        ["Sentinel Hill"] = {
            Idle = { "Sentinel Hill. The People's Militia holds it.", "Gryan Stoutmantle's tower stands over the fields.",
                "The only safe place in Westfall, and barely." },
            Greet = { "Hello. The Militia could use you." },
        },
        ["Moonbrook"] = {
            Idle = { "Moonbrook. The Defias own this town.", "The old town hall hides something underneath.",
                "Empty houses, red bandanas. Keep moving." },
        },
        ["The Dead Acre"] = {
            Idle = { "The Dead Acre. Nothing grows here anymore.", "Even the scarecrows look sad." },
        },
        ["Jangolode Mine"] = {
            Idle = { "Jangolode Mine. Defias work it now.", "Strange noises from the mine." },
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
    },
    Greet = {
        "Hello. Watch the hills for orcs.",
        "Good day. Pretty country, dangerous country.",
        "Well met. Off to Lakeshire?",
    },
    Horde = { "The Blackrock orcs here aren't ours. Not anymore." },
    Races = { Orc = { "The Blackrock clan. Traitors to the Horde, every one." } },
    Subzones = {
        ["Lakeshire"] = {
            Idle = { "Lakeshire. Fishing boats and guard towers.", "The Lakeshire Inn sits right on the water.",
                "Magistrate Solomon writes letters to Stormwind. Nobody answers." },
            Greet = { "Hello. Lovely lake, isn't it?" },
        },
        ["Stonewatch Keep"] = {
            Idle = { "Stonewatch Keep. Blackrock orcs hold it now.", "The keep was ours once." },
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
    },
    Greet = {
        "Hello. Don't wander off the road.",
        "Good to see a living face.",
        "Well met. Stay in the lamplight.",
    },
    Races = {
        Human = { "Brightwood was beautiful once. My grandmother told me." },
        NightElf = { "Something unnatural darkened these woods." },
        Scourge = { "The dead walk here, and not the free kind." },
    },
    Subzones = {
        ["Darkshire"] = {
            Idle = { "Darkshire. The Night Watch keeps the lamps lit.", "Lamplight, wary faces, closed shutters.",
                "Commander Althea Ebonlocke runs the Night Watch here." },
            Greet = { "Hello. Got your torch?" },
        },
        ["Raven Hill"] = {
            Idle = { "Raven Hill. The cemetery's restless.", "Every grave here's been dug up. Twice.",
                "Ravens on every fence post." },
        },
        ["Karazhan"] = {
            Idle = { "Karazhan. Medivh's tower.", "Nobody goes near that tower if they can help it." },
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
    },
    Greet = {
        "Hello. Watch out for the panthers.",
        "Good to see you. Hot enough?",
        "Well met. Lost a page of the Green Hills, have you?",
    },
    Races = {
        Troll = { "The Gurubashi ruled all of this once. Now look at them." },
        Gnome = { "So many things in this jungle are bigger than me. All of them, really." },
    },
    Subzones = {
        ["Booty Bay"] = {
            Idle = { "Booty Bay. Goblins, pirates and money.", "The Salty Sailor's always loud.",
                "The Bloodsail Buccaneers hate this town. The feeling's mutual." },
            Greet = { "Hello. Welcome to Booty Bay. Watch your gold." },
        },
        ["Grom'gol Base Camp"] = {
            Idle = { "Grom'gol. The Horde's foothold in the jungle.", "The zeppelin tower's the only way in and out.",
                "Trolls and orcs, holding the line against the jungle." },
        },
        ["Nesingwary's Expedition"] = {
            Idle = { "Nesingwary's camp. More trophies than tents.", "Hunters from all over come here.",
                "Panther pelts drying in the sun." },
            Greet = { "Hello. Here for the hunt?" },
        },
        ["Gurubashi Arena"] = {
            Idle = { "The Gurubashi Arena. Blood on the sand.", "Every few hours, someone fights for a chest of gold here." },
        },
        ["Zul'Gurub"] = {
            Idle = { "The walls of Zul'Gurub. Hakkar's city.", "Drums from behind the walls. The priests are busy." },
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
    },
    Greet = {
        "Hello. Cold enough for you?",
        "Well met. Off to Ironforge?",
        "Good day. Keep warm.",
    },
    Horde = { "Dwarf country. Cold and hostile, in every way." },
    Races = {
        Dwarf = { "The mountains of home. Nothing like them anywhere." },
        Gnome = { "Gnomeregan is just over there. I try not to look." },
        Troll = { "Frostmane trolls. Cousins, of a sort. Not friendly ones." },
    },
    Subzones = {
        ["Kharanos"] = {
            Idle = { "Kharanos. Thunderbrew Distillery's here.", "The best ale in Dun Morogh, they say.",
                "Warm hearths in Kharanos. Thank the Light." },
            Greet = { "Hello. Have a Thunderbrew on me." },
        },
        ["Coldridge Valley"] = {
            Idle = { "Coldridge Valley. Where dwarves and gnomes learn the ropes.", "Troggs in the caves. Wolves in the snow.",
                "Cold, but quiet. A good place to start." },
        },
        ["Gnomeregan"] = {
            Idle = { "Gnomeregan. The gnomes' lost city.", "Radiation and troggs. Don't go in without friends." },
        },
        ["Brewnall Village"] = {
            Idle = { "Brewnall Village. Even the frozen lake has a brewer." },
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
    },
    Greet = {
        "Hello. Lovely loch, isn't it?",
        "Well met. Watch out for troggs.",
        "Good day. Off to Thelsamar?",
    },
    Races = {
        Dwarf = { "The Stonewrought Dam. Dwarven work, holding back a whole lake." },
        Gnome = { "Engineers. We'd have built that dam better. And taller." },
    },
    Subzones = {
        ["Thelsamar"] = {
            Idle = { "Thelsamar. Quiet little town.", "The Stoutlager Inn's always got a seat.",
                "Mountaineers keep watch on the roads here." },
            Greet = { "Hello. Fancy a Stoutlager?" },
        },
        ["Stonewrought Dam"] = {
            Idle = { "The Stonewrought Dam. Don't look down.", "Dwarves built this. It'll last forever." },
        },
        ["Algaz Station"] = {
            Idle = { "Algaz Station. The road north to the Wetlands.", "The guards here watch the troggs come and go." },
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
    },
    Greet = {
        "Hello. Keep your boots dry.",
        "Well met. Wet enough for you?",
        "Good day. Mind the mud.",
    },
    Races = {
        Dwarf = { "Grim Batol was ours once. A curse lies on it now." },
        Orc = { "The Dragonmaw clan enslaved dragons here. Not our finest hour." },
    },
    Subzones = {
        ["Menethil Harbor"] = {
            Idle = { "Menethil Harbor. Ships to Theramore and Auberdine.", "The keep's half sunk into the marsh.",
                "Fish and salt and wet wood." },
            Greet = { "Hello. Waiting for a boat?" },
        },
        ["Dun Modr"] = {
            Idle = { "Dun Modr. The Dark Irons hold it now.", "Bridge to Arathi's just past here." },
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
    },
    Greet = {
        "Hello. Gloomy day. Every day is.",
        "Well met. Watch out for Scarlets.",
        "Hello. Heading for Brill?",
    },
    Alliance = { "Lordaeron's heartland. Its people are dead or Forsaken now." },
    Races = {
        Scourge = { "I woke up here. Most of us did." },
        Human = { "This was part of Lordaeron. Humans lived here, once." },
        Tauren = { "This land is sick. I can feel it in my hooves." },
    },
    Subzones = {
        ["Brill"] = {
            Idle = { "Brill. The Gallows' End Tavern never closes.", "Brill's full of Forsaken and the odd orc.",
                "Plague cauldrons bubbling at the edge of town." },
            Greet = { "Hello. Want a drink at the Gallows' End?" },
        },
        ["Deathknell"] = {
            Idle = { "Deathknell. Where the Forsaken wake.", "The grave-diggers are always busy here.",
                "Every Forsaken remembers waking up in Deathknell." },
        },
        ["Scarlet Monastery"] = {
            Idle = { "The Scarlet Monastery. Fanatics inside.", "Scarlet banners on every wall." },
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
    },
    Greet = {
        "Hello. Stay away from the keep.",
        "Well met. Heard the howling?",
        "Hello. Dark woods, aren't they?",
    },
    Races = {
        Scourge = { "These woods belong to the Forsaken. The wolf-men haven't heard." },
        Human = { "Gilneas shut its gates on the world. I don't blame them." },
    },
    Subzones = {
        ["The Sepulcher"] = {
            Idle = { "The Sepulcher. The Forsaken outpost in Silverpine.", "Graves and Forsaken. Fitting.",
                "Bats hang from the roof of the Sepulcher." },
        },
        ["Pyrewood Village"] = {
            Idle = { "Pyrewood. The villagers look normal by day.", "Something's wrong with this village at night." },
        },
        ["Shadowfang Keep"] = {
            Idle = { "Shadowfang Keep. Arugal's lair.", "Howls from inside the walls." },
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
    },
    Greet = {
        "Hello. Which side of the war are you on today?",
        "Well met. Stay off the road between the towns.",
        "Hello. Quiet day? Unlikely.",
    },
    Alliance = { "Southshore's ours. Tarren Mill's the enemy." },
    Horde = { "Tarren Mill holds the hills. Southshore's the enemy." },
    Races = {
        Orc = { "Durnholde. The internment camps. Thrall broke free from there." },
        Human = { "My people held the orcs in camps near here. Not our best idea." },
        Scourge = { "Tarren Mill. Some of us lived here, before." },
    },
    Subzones = {
        ["Southshore"] = {
            Idle = { "Southshore. Fish and guards and fear.", "Southshore's always braced for an attack.",
                "The Southshore inn has a view of the sea." },
            Greet = { "Hello. Keep an eye on the hills." },
        },
        ["Tarren Mill"] = {
            Idle = { "Tarren Mill. Forsaken and watchful.", "The apothecaries are busy in Tarren Mill.",
                "Every Forsaken here is waiting for the next raid." },
            Greet = { "Hello. Tarren Mill is ready." },
        },
        ["Durnholde Keep"] = {
            Idle = { "Durnholde Keep. The Syndicate holds it now.", "Thrall grew up in that keep. A slave." },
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
    },
    Greet = {
        "Hello. Cold up here.",
        "Well met. Watch for ogres.",
        "Hello. Seen Dalaran's ruins?",
    },
    Races = {
        Human = { "Perenolde sold out his own kingdom. Alterac paid for it." },
    },
    Subzones = {
        ["Ruins of Alterac"] = {
            Idle = { "The ruins of Alterac. The Syndicate's home.", "Once a capital. Now a hideout." },
        },
        ["Dalaran"] = {
            Idle = { "Dalaran. What's left of it.", "The violet city. In ruins, behind a dome." },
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
    },
    Greet = {
        "Hello. Fine country, if you ignore the ogres.",
        "Well met. Long road, this.",
        "Hello. Off to Refuge Pointe?",
    },
    Races = {
        Human = { "Arathor. The first human kingdom. It started here." },
        Troll = { "The Witherbark used to rule these hills." },
    },
    Subzones = {
        ["Refuge Pointe"] = {
            Idle = { "Refuge Pointe. The Alliance's foothold in Arathi.", "Soldiers of Stromgarde, without a city." },
        },
        ["Hammerfall"] = {
            Idle = { "Hammerfall. Where orcs once broke free.", "The Horde's outpost in Arathi." },
        },
        ["Stromgarde Keep"] = {
            Idle = { "Stromgarde Keep. A city in ruins.", "Ogres in the courtyards. Syndicate on the walls." },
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
    },
    Greet = {
        "Hello. Wild country, this.",
        "Well met. Watch the skies for gryphons.",
        "Hello. Here for the trolls?",
    },
    Races = {
        Dwarf = { "The Wildhammers. Our cousins, wild as their gryphons." },
        Troll = { "Revantusk trolls are friends. The Vilebranch are not." },
    },
    Subzones = {
        ["Aerie Peak"] = {
            Idle = { "Aerie Peak. Wildhammer gryphons everywhere.", "Falstad Wildhammer rules from up here." },
        },
        ["Revantusk Village"] = {
            Idle = { "Revantusk Village. Friendly trolls, for once.", "The Revantusk fight the Vilebranch." },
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
    },
    Greet = {
        "Hello. Stay alive out here.",
        "Well met. Good to see someone breathing.",
        "Hello. Watch out for the plague.",
    },
    Races = {
        Human = { "Lordaeron. This was all Lordaeron." },
        Scourge = { "The Scourge made me. Now I hunt them." },
    },
    Subzones = {
        ["Chillwind Camp"] = {
            Idle = { "Chillwind Camp. The Alliance holds on here.", "Tents, fires, and the smell of the plague." },
        },
        ["Andorhal"] = {
            Idle = { "Andorhal. The plague started here.", "The granaries of Andorhal spread death to everyone." },
        },
        ["The Bulwark"] = {
            Idle = { "The Bulwark. The Forsaken's wall against the Scourge.", "Every day the dead come. Every day they're turned back." },
        },
        ["Caer Darrow"] = {
            Idle = { "Caer Darrow. Scholomance is inside.", "The Barovs sold this place to the Scourge." },
        },
        ["Hearthglen"] = {
            Idle = { "Hearthglen. The Scarlets' stronghold.", "Taelan Fordring commands here." },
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
    },
    Greet = {
        "Hello. Light's Hope is that way.",
        "Well met. Stay close.",
        "Hello. A living face. Rare out here.",
    },
    Races = {
        Human = { "Stratholme. The prince did that. Arthas." },
        Scourge = { "Kel'Thuzad's shadow lies on everything here." },
        NightElf = { "The trees here died screaming." },
    },
    Classes = {
        PALADIN = { "The Light is needed here more than anywhere." },
        PRIEST = { "So much suffering. So little I can heal." },
    },
    Subzones = {
        ["Light's Hope Chapel"] = {
            Idle = { "Light's Hope Chapel. Holy ground. The dead can't take it.", "The Argent Dawn gathers here.",
                "Every faction fights the Scourge side by side here." },
            Greet = { "Hello. The Light holds here." },
        },
        ["Stratholme"] = {
            Idle = { "Stratholme. The burned city.", "Baron Rivendare holds it now." },
        },
        ["Tyr's Hand"] = {
            Idle = { "Tyr's Hand. The Scarlets hold it tight.", "Scarlet zealots in every tower." },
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
    },
    Greet = {
        "Hello. Dry, isn't it?",
        "Well met. Watch out for the dragons.",
        "Hello. Water? I'll share.",
    },
    Subzones = {
        ["Kargath"] = {
            Idle = { "Kargath. The Horde's stronghold in the Badlands.", "Warlord Goretooth watches Blackrock from here." },
        },
        ["Uldaman"] = {
            Idle = { "Uldaman. A titan vault in the mountains.", "The Explorers' League digs here." },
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
    },
    Greet = {
        "Hello. Hot enough?",
        "Well met. Off to Thorium Point?",
        "Hello. Don't touch the rocks.",
    },
    Races = { Dwarf = { "The Dark Irons. They dug too deep and too greedy." } },
    Subzones = {
        ["Thorium Point"] = {
            Idle = { "Thorium Point. The Thorium Brotherhood works here.", "Smiths who left the Dark Irons behind." },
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
    },
    Greet = {
        "Hello. Smoky out here.",
        "Well met. Off to the mountain?",
        "Hello. Ash in your hair too?",
    },
    Races = { Orc = { "The Blackrock clan serves the black dragons now. Slaves again, and proud of it." } },
    Subzones = {
        ["Morgan's Vigil"] = {
            Idle = { "Morgan's Vigil. The Alliance watches the mountain from here." },
        },
        ["Flame Crest"] = {
            Idle = { "Flame Crest. The Horde's camp in the Steppes." },
        },
        ["Blackrock Mountain"] = {
            Idle = { "Blackrock Mountain. Dark Irons below, dragons above.", "Lava falls from the mountain's heart." },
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
    },
    Greet = {
        "Hello. Muddy, isn't it?",
        "Well met. Don't step in the water.",
        "Hello. Off to the temple?",
    },
    Subzones = {
        ["Stonard"] = {
            Idle = { "Stonard. The Horde's fortress in the swamp.", "Stonard's built on the mud. It holds." },
        },
        ["The Temple of Atal'Hakkar"] = {
            Idle = { "The Sunken Temple. Atal'ai priests still worship below.", "Green dragons guard the entrance." },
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
    },
    Greet = {
        "Hello. Grim place, this.",
        "Well met. Seen the Portal?",
        "Hello. Watch out for demons.",
    },
    Races = {
        Orc = { "The Dark Portal. My people came through it. Long ago." },
        Human = { "The orcs came through that portal and burned everything." },
    },
    Subzones = {
        ["Nethergarde Keep"] = {
            Idle = { "Nethergarde Keep. The mages watch the Portal.", "Nethergarde's always on guard." },
        },
        ["The Dark Portal"] = {
            Idle = { "The Dark Portal. Silent now.", "The gate the orcs came through. Dead and still." },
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
    },
    Greet = {
        "Hello. Spooky, isn't it?",
        "Well met. Don't go near the tower.",
        "Hello. Passing through?",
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
    },
    Greet = {
        "Hello. Welcome to Orgrimmar.",
        "Well met. Lok'tar.",
        "Hello. Strong city, isn't it?",
    },
    Alliance = { "Orgrimmar. The orcs' capital. Hood up." },
    Horde = { "The heart of the Horde. Good to be back." },
    Races = {
        Orc = { "Home. Our own city, earned in blood." },
        Troll = { "The orcs gave us a home when we had none. I won't forget." },
        Tauren = { "A city of stone. Not my plains, but the Horde's own." },
        Scourge = { "The living Horde's capital. They mostly tolerate us." },
    },
    Subzones = {
        ["Valley of Strength"] = {
            Idle = { "The Valley of Strength. Bank, auction house, everything.", "Busy, busy. The valley never sleeps." },
        },
        ["The Drag"] = {
            Idle = { "The Drag. Shops and smoke.", "Everything's for sale on the Drag." },
        },
        ["Cleft of Shadow"] = {
            Idle = { "The Cleft of Shadow. Warlocks and rogues.", "Dark and quiet. Neeru Fireblade watches." },
        },
        ["Valley of Wisdom"] = {
            Idle = { "The Valley of Wisdom. Shamans and Grommash Hold.", "Thrall's hall is just up there." },
        },
        ["Valley of Honor"] = {
            Idle = { "The Valley of Honor. Warriors and hunters train here.", "Smiths and the Arena. Noise all day." },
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
    },
    Greet = {
        "Hello. Peaceful up here.",
        "Well met. Long climb, isn't it?",
        "Hello. Mind the edge.",
    },
    Alliance = { "Thunder Bluff. A long fall if they don't like you." },
    Races = {
        Tauren = { "Home. The wind, the sky, the earth mother below." },
        Orc = { "Cairne's people. Strong, wise and good allies." },
        Scourge = { "They don't trust us up here. I don't blame them." },
    },
    Subzones = {
        ["Elder Rise"] = {
            Idle = { "Elder Rise. The druids and the elders.", "Hamuul Runetotem teaches here." },
        },
        ["Spirit Rise"] = {
            Idle = { "Spirit Rise. Shamans and priests.", "The spirits are close up here." },
        },
        ["Hunter Rise"] = {
            Idle = { "Hunter Rise. Hunters and warriors.", "Pets everywhere on Hunter Rise." },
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
    },
    Greet = {
        "Ishnu-alah. Welcome to the world tree.",
        "Well met. Lovely city, isn't it?",
        "Hello. Peace of Elune be with you.",
    },
    Horde = { "The night elves' capital. Quietly now." },
    Races = {
        NightElf = { "Home. Teldrassil's branches, the moon above." },
        Dwarf = { "Not a stone in sight. How do they live like this?" },
        Gnome = { "No gears, no steam. I'm lost." },
        Human = { "Beautiful. Strange, but beautiful." },
    },
    Subzones = {
        ["Temple of the Moon"] = {
            Idle = { "The Temple of the Moon. Tyrande's home.", "Priestesses of Elune in every hall." },
        },
        ["Craftsmen's Terrace"] = {
            Idle = { "Craftsmen's Terrace. Night elf crafting.", "Leather and herbs and wood. No forge smoke here." },
        },
        ["Cenarion Enclave"] = {
            Idle = { "The Cenarion Enclave. Druids everywhere.", "Fandral Staghelm leads the druids from here." },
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
    },
    Greet = {
        "Hello. Hot one today.",
        "Well met. Durotar treating you well?",
        "Hello. Off to Orgrimmar?",
    },
    Alliance = { "Durotar. Orc country. Every rock is theirs." },
    Races = {
        Orc = { "Durotar. Hard land for a hard people." },
        Troll = { "Sen'jin is ours. The Echo Isles will be, again." },
    },
    Subzones = {
        ["Razor Hill"] = {
            Idle = { "Razor Hill. Orcs, a tower and a lot of spikes.", "Razor Hill's the first stop on the road." },
            Greet = { "Hello. Razor Hill's a good town." },
        },
        ["Sen'jin Village"] = {
            Idle = { "Sen'jin Village. The Darkspear's home now.", "Named for Vol'jin's father." },
        },
        ["Valley of Trials"] = {
            Idle = { "The Valley of Trials. Where young orcs learn.", "Boars, scorpions and imps. Good practice." },
        },
        ["Echo Isles"] = {
            Idle = { "The Echo Isles. Zalazane's madness holds them.", "The Darkspear's old home, out on the water." },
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
    },
    Greet = {
        "Hello. Lovely plains.",
        "Well met. Earth mother keep you.",
        "Hello. Peaceful day.",
    },
    Alliance = { "Tauren country. Big folk, big hooves." },
    Races = {
        Tauren = { "Mulgore. The earth mother's gift to our people." },
        Gnome = { "So much grass. So few machines." },
    },
    Subzones = {
        ["Bloodhoof Village"] = {
            Idle = { "Bloodhoof Village. Cairne's own people.", "Tents and totems." },
            Greet = { "Hello. Welcome to Bloodhoof." },
        },
        ["Camp Narache"] = {
            Idle = { "Camp Narache. Young tauren start their hunts here.", "Quilboar in the hills." },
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
    },
    Greet = {
        "Hello. Long road, this.",
        "Well met. Seen Mankrik's wife?",
        "Hello. Hot, dry, and wide.",
    },
    Races = {
        Tauren = { "The Barrens. My people roamed here before the centaur." },
        Orc = { "Good open land. Room to breathe." },
    },
    Subzones = {
        ["The Crossroads"] = {
            Idle = { "The Crossroads. Every road in the Barrens meets here.", "The Crossroads is always busy.",
                "Raiders hit the Crossroads every week." },
            Greet = { "Hello. Busy at the Crossroads." },
        },
        ["Ratchet"] = {
            Idle = { "Ratchet. Goblins, boats and gold.", "The boat to Booty Bay leaves from here." },
            Greet = { "Hello. Waiting for the boat?" },
        },
        ["Camp Taurajo"] = {
            Idle = { "Camp Taurajo. The tauren's outpost in the south Barrens." },
        },
        ["The Mor'shan Rampart"] = {
            Idle = { "Mor'shan. The Horde's line against Ashenvale." },
        },
        ["Wailing Caverns"] = {
            Idle = { "The Wailing Caverns. The druids went mad down there.", "Strange noises from the caves." },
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
    },
    Greet = {
        "Hello. Long climb.",
        "Well met. Watch for harpies.",
        "Hello. Off to Sun Rock?",
    },
    Races = {
        NightElf = { "The goblins tear down the forests. I want to tear them down." },
        Tauren = { "The earth bleeds where the goblins cut." },
    },
    Subzones = {
        ["Sun Rock Retreat"] = {
            Idle = { "Sun Rock Retreat. The Horde's camp in Stonetalon." },
        },
        ["Stonetalon Peak"] = {
            Idle = { "Stonetalon Peak. The druids are up here." },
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
    },
    Greet = {
        "Hello. Long way down from here, isn't it?",
        "Well met. Seen the races?",
        "Hello. High up, aren't we?",
    },
    Subzones = {
        ["Freewind Post"] = {
            Idle = { "Freewind Post. Tauren on the mesas.", "Rope bridges between the spires." },
        },
        ["Mirage Raceway"] = {
            Idle = { "Mirage Raceway. Goblins and gnomes and engines.", "Gnomes against goblins. Fast and loud." },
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
    },
    Greet = {
        "Hello. Bleak, isn't it?",
        "Well met. Long road.",
        "Hello. Seen any centaur?",
    },
    Races = {
        Tauren = { "The kodo come here to die. A sacred place." },
        NightElf = { "Even the earth here is tired." },
    },
    Subzones = {
        ["Shadowprey Village"] = {
            Idle = { "Shadowprey Village. Horde camp on the coast." },
        },
        ["Nijel's Point"] = {
            Idle = { "Nijel's Point. The Alliance's camp up in the hills." },
        },
        ["Kodo Graveyard"] = {
            Idle = { "The Kodo Graveyard. Bones as big as houses.", "The old kodo come here at the end." },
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
    },
    Greet = {
        "Hello. Big trees, huh?",
        "Well met. Watch out for the ogres.",
        "Hello. Off to Dire Maul?",
    },
    Races = {
        NightElf = { "Eldre'Thalas. The old city of the Highborne. Dire Maul now." },
    },
    Subzones = {
        ["Camp Mojache"] = {
            Idle = { "Camp Mojache. Tauren in the forest." },
        },
        ["Feathermoon Stronghold"] = {
            Idle = { "Feathermoon Stronghold. The night elves' island fort." },
        },
        ["Dire Maul"] = {
            Idle = { "Dire Maul. The Highborne's ruined city.", "Ogres in the halls. Ghosts in the gardens." },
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
    },
    Greet = {
        "Hello. Muddy out here.",
        "Well met. Watch for dragonkin.",
        "Hello. Off to Theramore?",
    },
    Alliance = { "Theramore. Jaina's city. Our foothold on Kalimdor." },
    Horde = { "Brackenwall Village. Our camp in the marsh." },
    Subzones = {
        ["Theramore Isle"] = {
            Idle = { "Theramore. Lady Jaina's city.", "Ships in and out of Theramore all day.",
                "Theramore's walls are strong." },
        },
        ["Brackenwall Village"] = {
            Idle = { "Brackenwall Village. Orcs in the marsh.", "The black dragonkin raid this place." },
        },
        ["Wyrmbog"] = {
            Idle = { "The Wyrmbog. Onyxia's whelps everywhere.", "Dragons nest here. Walk softly." },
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
    },
    Greet = {
        "Hello. Sand in your boots yet?",
        "Well met. Water?",
        "Hello. Off to Gadgetzan?",
    },
    Races = {
        Troll = { "Zul'Farrak. The Sandfury tribe. Not friends of mine." },
        Gnome = { "Goblin country. I keep my tools close." },
    },
    Subzones = {
        ["Gadgetzan"] = {
            Idle = { "Gadgetzan. Goblins, guards and gold.", "The Steamwheedle Cartel runs this town.",
                "Gadgetzan. The water tower's the most precious thing here." },
            Greet = { "Hello. Welcome to Gadgetzan." },
        },
        ["Steamwheedle Port"] = {
            Idle = { "Steamwheedle Port. Goblin ships." },
        },
        ["Caverns of Time"] = {
            Idle = { "The Caverns of Time. The bronze dragons watch here." },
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
    },
    Greet = {
        "Hello. Watch for devilsaurs.",
        "Well met. Strange place, isn't it?",
        "Hello. Crystal hunting?",
    },
    Races = { Gnome = { "Everything in this crater could eat me in one bite." } },
    Subzones = {
        ["Marshal's Refuge"] = {
            Idle = { "Marshal's Refuge. Safe, mostly.", "Camps and caves. The only shelter in the crater." },
        },
        ["Fire Plume Ridge"] = {
            Idle = { "Fire Plume Ridge. The volcano's still awake." },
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
    },
    Greet = {
        "Hello. Itchy place, isn't it?",
        "Well met. Watch out for bugs.",
        "Hello. Off to Cenarion Hold?",
    },
    Races = {
        NightElf = { "The War of the Shifting Sands. My people fought here." },
    },
    Subzones = {
        ["Cenarion Hold"] = {
            Idle = { "Cenarion Hold. The druids watch the hive.", "Druids, soldiers, and a lot of sand." },
        },
        ["The Scarab Wall"] = {
            Idle = { "The Scarab Wall. Ahn'Qiraj is behind it." },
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
    },
    Greet = {
        "Ishnu-alah. Hello.",
        "Well met. Lovely forest.",
        "Hello. Peace be with you.",
    },
    Races = {
        NightElf = { "Teldrassil. Our new home, grown from the old." },
    },
    Subzones = {
        ["Dolanaar"] = {
            Idle = { "Dolanaar. Quiet little village.", "Dolanaar's inn is in a tree." },
        },
        ["Shadowglen"] = {
            Idle = { "Shadowglen. Young night elves start here.", "Spiders and furbolgs. Peaceful, otherwise." },
        },
        ["Rut'theran Village"] = {
            Idle = { "Rut'theran. The boat to Auberdine leaves from here." },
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
    },
    Greet = {
        "Hello. Grey day.",
        "Well met. Off to Auberdine?",
        "Hello. Cold wind.",
    },
    Races = { NightElf = { "Our old cities lie broken along this shore." } },
    Subzones = {
        ["Auberdine"] = {
            Idle = { "Auberdine. Boats to Teldrassil and Menethil.", "Night elves and dwarves. Strange company." },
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
    },
    Greet = {
        "Hello. Lovely forest.",
        "Well met. Watch for satyrs.",
        "Hello. Off to Astranaar?",
    },
    Alliance = { "The Horde cuts down these trees. We stop them." },
    Horde = { "The night elves defend every tree. We need the wood." },
    Races = {
        NightElf = { "Ashenvale. Cenarius walked here once." },
        Orc = { "Grom Hellscream killed Cenarius here. A great victory, or a great mistake." },
    },
    Subzones = {
        ["Astranaar"] = {
            Idle = { "Astranaar. Night elves on the lake.", "Sentinels guard the bridges." },
        },
        ["Splintertree Post"] = {
            Idle = { "Splintertree Post. The Horde's outpost in the forest.", "The night elves raid this place often." },
        },
        ["Demon Fall Canyon"] = {
            Idle = { "Demon Fall Canyon. Where Mannoroth fell.", "Grom freed the orcs from the blood curse here." },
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
    },
    Greet = {
        "Hello. Beautiful ruins.",
        "Well met. Watch for naga.",
        "Hello. Quiet place.",
    },
    Races = { NightElf = { "Azshara's name is a curse to my people." } },
    Subzones = {
        ["Valormok"] = {
            Idle = { "Valormok. The Horde's camp in Azshara." },
        },
        ["Talrendis Point"] = {
            Idle = { "Talrendis Point. Night elves hold it." },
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
    },
    Greet = {
        "Hello. Sick forest.",
        "Well met. Don't touch the water.",
        "Hello. Stay safe.",
    },
    Races = {
        NightElf = { "Felwood. Demons poisoned our forest. I'll never forgive them." },
        Tauren = { "The earth here is in pain." },
    },
    Classes = { DRUID = { "Felwood needs healing. So much healing." } },
    Subzones = {
        ["Bloodvenom Post"] = {
            Idle = { "Bloodvenom Post. The Horde's camp in Felwood." },
        },
        ["Talonbranch Glade"] = {
            Idle = { "Talonbranch Glade. The night elves' outpost." },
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
    },
    Greet = {
        "Hello. Cold out here.",
        "Well met. Off to Everlook?",
        "Hello. Beautiful snow.",
    },
    Races = { NightElf = { "Winterspring. Peaceful. My people love it here." } },
    Subzones = {
        ["Everlook"] = {
            Idle = { "Everlook. Goblins in the snow.", "Everlook's inn is warm. Thank the stars." },
            Greet = { "Hello. Warm up at the inn." },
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
    },
    Greet = {
        "Hello. Peaceful, isn't it?",
        "Well met. Peace be with you.",
        "Hello. Druids everywhere.",
    },
    Classes = { DRUID = { "Moonglade. Every druid's home." } },
    Subzones = {
        ["Nighthaven"] = {
            Idle = { "Nighthaven. The druids' village." },
        },
    },
}
