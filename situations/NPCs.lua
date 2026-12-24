--[[
    Monologue Data Module: The People You Meet
    PURE DATA TABLE. Target a friendly NPC and press Greet, Say something or Taunt: a notable
    one by name (NotableNPCs), any other by its role (NPCRoles), read from the title under its
    name (<Innkeeper>, <Gryphon Master>...). The world's leaders are in Leaders.lua.

    Data.NotableNPCs["Name"] = {
        faction = "Alliance" | "Horde" | nil,      -- nil for neutral figures
        Greet = { Own = {...}, Other = {...}, Any = {...}, Races = {...}, Classes = {...} },
        Say = {...}, Taunt = {...},                 -- same layout
    }
    Own: said by the NPC's own faction. Other: by the other side. Any: anyone.
    Data.NPCRoles[role] = { Greet = { Any = {...}, ... }, Say = {...}, Taunt = {...} }
      roles: Innkeeper, FlightMaster, Trainer, Vendor, Guard, Banker, Auctioneer,
             StableMaster, Battlemaster, QuestGiver (someone who gave you a quest)
    Taunt on a friendly NPC is ribbing, never a threat.
    Data.NPCGuardNames: name patterns that mark a guard.

    WoW Forever canon only: Classic Azeroth. Plain English: the race accent is added on top.
--]]

local Data = MonologueEngine.Data
Data.NotableNPCs = Data.NotableNPCs or {}
local N = Data.NotableNPCs

Data.NPCGuardNames = { " Guard$", " Grunt$", "^Deathguard ", "Bluffwatcher$", " Sentinel$", " Mountaineer$",
    " Guardian$", " Watchman$", " Guardsman$" }

---------------------------------------------------------------------------
-- Alliance
---------------------------------------------------------------------------

N["Gryan Stoutmantle"] = { faction = "Alliance",
    Greet = {
        Own = { "Gryan. How's the Militia holding up?", "Mister Stoutmantle. Sentinel Hill still stands, I see.",
            "Gryan. Any word on the Defias?", "Good to see you, Gryan. Westfall needs you." },
        Other = { "Stoutmantle. Your farmers' militia doesn't scare me.", "Gryan. Westfall's a long way from help." },
        Races = { Human = { "Gryan. My family had a farm out here once. Thank you for holding on." } },
    },
    Say = {
        Own = { "Gryan was a stonemason once, like VanCleef. He chose differently.",
            "The People's Militia is farmers with pitchforks. Brave ones.",
            "Stormwind left Westfall to rot. Gryan didn't.",
            "He built Sentinel Hill's tower with his own hands, they say." },
        Other = { "So this is the man holding Westfall together. Barely.", "A stonemason playing soldier." },
    },
    Taunt = {
        Own = { "Gryan, your militia's armor is mostly farm tools.", "With respect, Gryan, that tower leans.",
            "Your scouts sleep on watch, Gryan. I've seen them." },
        Other = { "Your militia's a joke, Stoutmantle.", "Stoutmantle, your hill's the only safe spot left in Westfall." },
    },
}

N["Marshal Dughan"] = { faction = "Alliance",
    Greet = {
        Own = { "Marshal. Anything that needs doing in Elwynn?", "Marshal Dughan. Goldshire looks peaceful today.",
            "Good day, Marshal. Any new bounties?", "Marshal. Kobolds still giving you trouble?" },
        Other = { "Dughan. Your little town's not much of a fortress.", "Marshal. Elwynn's softer than I thought." },
    },
    Say = {
        Own = { "Dughan keeps Elwynn safe with half the men he needs.",
            "There's a price on Hogger's head. Dughan put it there.",
            "The marshal never seems to sleep. Elwynn keeps him busy.",
            "Kobolds in the mines, gnolls in the hills, Defias on the roads. Poor man." },
        Other = { "So this is Stormwind's first line. One tired marshal.", "Elwynn's guarded by one man and his notice board." },
    },
    Taunt = {
        Own = { "Marshal, Hogger's still out there. Just saying.", "Your bounty board's longer than your guard roster, Marshal.",
            "Marshal, the kobolds are winning." },
        Other = { "Dughan, Hogger's done more damage than your whole garrison.", "Your town would fall to a gnoll with a stick, Marshal." },
    },
}

N["Lord Grayson Shadowbreaker"] = { faction = "Alliance",
    Greet = {
        Own = { "Lord Shadowbreaker. The Light be with you.", "My lord. The Cathedral is quiet today.",
            "Lord Grayson. Good to see you." },
        Other = { "Shadowbreaker. Your Light doesn't impress me." },
        Classes = { PALADIN = { "My lord. I've kept to the oaths you taught me.", "Lord Shadowbreaker. The Silver Hand stands ready." } },
    },
    Say = {
        Own = { "Grayson Shadowbreaker trains the paladins of the Cathedral.",
            "He's seen more battles than most of the Cathedral's stone.",
            "They say his faith never wavers. I believe it.",
            "If anyone holds the Silver Hand together in this city, it's him." },
        Other = { "A paladin lord. They think the Light answers to them." },
        Classes = { PALADIN = { "Every paladin in Stormwind passes through his hall sooner or later." } },
    },
    Taunt = {
        Own = { "My lord, your armor's shinier than the Cathedral windows.", "Lord Grayson, the novices say your sermons run long.",
            "With respect, my lord, you could use a day off." },
        Other = { "Shadowbreaker, your Light won't save your city.", "All that shine, Shadowbreaker. Easy to spot in a fight." },
    },
}

N["Master Mathias Shaw"] = { faction = "Alliance", names = { "Mathias Shaw" },
    Greet = {
        Own = { "Master Shaw. I'll keep my voice down.", "Shaw. I didn't see you there. I suppose that's the point.",
            "Master Shaw. Any work for SI:7?" },
        Other = { "Shaw. Stormwind's spymaster. Nice coat." },
        Classes = { ROGUE = { "Master Shaw. Reporting in, quietly.", "Shaw. I've kept my blades sharp." } },
    },
    Say = {
        Own = { "Mathias Shaw runs SI:7 out of Old Town. Quietly.",
            "If something happens in this city, Shaw already knows.",
            "Nobody hears Shaw coming. Nobody.",
            "SI:7's spies are everywhere. Probably here too." },
        Other = { "So this is the spymaster. Smaller than I imagined." },
    },
    Taunt = {
        Own = { "Master Shaw, I saw you first this time.", "Your spies are terrible at hiding, Shaw. I counted three.",
            "Shaw, you could try smiling." },
        Other = { "Shaw, your spies are all over our cities. We know.", "A spymaster in plain sight. Careless." },
    },
}

N["Field Marshal Afrasiabi"] = { faction = "Alliance",
    Greet = {
        Own = { "Field Marshal. Reporting for duty.", "Field Marshal Afrasiabi. Stormwind's army looks sharp.",
            "Sir. Any orders?" },
        Other = { "Afrasiabi. Stormwind's top soldier." },
    },
    Say = {
        Own = { "Afrasiabi leads the city's armies. A real soldier, not a noble playing at it.",
            "He's fought the Horde, the Defias, the Dark Irons. Still standing.",
            "Stormwind's walls are strong. The Field Marshal's stronger.",
            "When the Alliance marches, men like him lead it." },
        Other = { "Their field marshal. Standing in a square while his war goes on elsewhere." },
    },
    Taunt = {
        Own = { "Field Marshal, your guards could use more drills.", "Sir, with respect, the Valley of Heroes needs more heroes.",
            "Field Marshal, your boots are too clean for a soldier." },
        Other = { "Afrasiabi, your army's spread thin.", "Your marshals talk big, Afrasiabi." },
    },
}

N["Commander Ashlam Valorfist"] = { faction = "Alliance",
    Greet = {
        Own = { "Commander. Chillwind Camp still holds.", "Commander Valorfist. Any word from Andorhal?",
            "Commander. The Plaguelands look worse every day." },
        Other = { "Valorfist. Your camp's in the wrong part of the world." },
    },
    Say = {
        Own = { "Valorfist holds Chillwind against the whole Scourge.",
            "Scholomance is right across the water. He watches it every day.",
            "The commander's been out here longer than anyone should be.",
            "Andorhal fell and he stayed. That's courage." },
        Other = { "The Alliance's last camp in these lands. Not much of one." },
    },
    Taunt = {
        Own = { "Commander, your tents smell like plague.", "Commander, I think one of your guards is undead. Just a feeling.",
            "With respect, Commander, this camp needs a wall." },
        Other = { "Valorfist, the Scourge will finish your camp before we do.", "Your camp is two tents and a fire, Valorfist." },
    },
}

---------------------------------------------------------------------------
-- Horde
---------------------------------------------------------------------------

N["Mankrik"] = { faction = "Horde",
    Greet = {
        Own = { "Mankrik. I'm sorry about your wife.", "Mankrik. Still looking?", "Mankrik. Stay strong." },
        Other = { "Mankrik. An orc with a long face." },
    },
    Say = {
        Own = { "Mankrik's wife went missing in a quilboar raid. He's never stopped looking.",
            "Everyone in the Barrens has been asked to look for her.",
            "He doesn't say much. He doesn't need to.",
            "The quilboar took her. Mankrik won't rest until he knows." },
        Other = { "That's the orc who keeps asking everyone about his wife." },
    },
    Taunt = {
        Own = { "Mankrik, have you thought of looking yourself?", "Mankrik, you've asked every traveller in the Barrens. Twice.",
            "I'll look again, Mankrik. Don't give me that face." },
        Other = { "Mankrik, she's not coming back.", "Shouldn't you be out looking, Mankrik?" },
    },
}

N["Neeru Fireblade"] = { faction = "Horde",
    Greet = {
        Own = { "Neeru. The Cleft's quiet tonight.", "Neeru Fireblade. Any word on the Burning Blade?",
            "Neeru. I keep my eyes open, as you asked." },
        Other = { "Fireblade. Your cult's worse than ours." },
        Classes = { WARLOCK = { "Neeru. My demons behave themselves.", "Neeru Fireblade. I'm keeping the leash tight." } },
    },
    Say = {
        Own = { "Neeru hunts the Burning Blade from inside the Cleft of Shadow.",
            "The Burning Blade's still in the city. Ragefire Chasm's full of them.",
            "He knows more about the Shadow Council than anyone alive.",
            "Neeru keeps the city's warlocks honest. Mostly." },
        Other = { "So the Horde lets warlocks walk free in its capital. Interesting." },
        Classes = { WARLOCK = { "Every warlock in Orgrimmar answers to Neeru sooner or later." } },
    },
    Taunt = {
        Own = { "Neeru, the Cleft's so dark I can't tell if you're smiling.", "Your robes are scorched again, Neeru.",
            "Neeru, the Burning Blade could hide in your sleeves." },
        Other = { "Fireblade, your city is full of cultists.", "Demons in your capital, Neeru. Bold choice." },
    },
}

N["Rexxar"] = { faction = "Horde", names = { "Rexxar" },
    Greet = {
        Own = { "Rexxar. Good to see you, and Misha too.", "Champion of the Horde. Hello, Rexxar.",
            "Rexxar. The wilds treating you well?" },
        Other = { "Rexxar. I've heard the stories." },
        Classes = { HUNTER = { "Rexxar. My pet and I are honoured.", "Rexxar. Misha looks well." } },
    },
    Say = {
        Own = { "Rexxar fought for Thrall in Durotar's early days. Half ogre, half orc, all trouble.",
            "Misha goes everywhere with him. I wouldn't argue with that bear.",
            "He wanders Desolace now. Never stays in one place long.",
            "Rexxar keeps clear of cities. Can't say I blame him." },
        Other = { "Rexxar. Bigger than the stories said." },
    },
    Taunt = {
        Own = { "Rexxar, Misha's smarter than you.", "Rexxar, you could try a bath once a year.",
            "Rexxar, your bear's prettier than you are." },
        Other = { "Rexxar, your bear does all the work.", "All that muscle, and you live in a tent." },
    },
}

N["High Executor Derrington"] = { faction = "Horde",
    Greet = {
        Own = { "High Executor. The Bulwark holds.", "Derrington. The Scourge keep pushing.",
            "High Executor. Reporting in." },
        Other = { "Derrington. A dead man guarding a wall." },
        Races = { Scourge = { "High Executor. The Dark Lady's will is done." } },
    },
    Say = {
        Own = { "Derrington holds the Bulwark between the Forsaken and the Scourge.",
            "The Bulwark's all that stops the plague from rolling into Tirisfal.",
            "He doesn't sleep. Forsaken rarely do.",
            "Every day the dead come. Every day he turns them back." },
        Other = { "The Forsaken's wall against the Scourge. It looks thin." },
    },
    Taunt = {
        Own = { "High Executor, your jaw's hanging loose again.", "Derrington, your wall's held together with rope.",
            "With respect, High Executor, you smell like the enemy." },
        Other = { "Derrington, the Scourge will be through your wall by winter.", "Your Bulwark's all rot, Derrington." },
    },
}

N["Thork"] = { faction = "Horde",
    Greet = {
        Own = { "Thork. The Crossroads still standing?", "Thork. Any trouble from the centaur?", "Good to see you, Thork." },
        Other = { "Thork. Your crossroads are wide open." },
    },
    Say = {
        Own = { "Thork keeps watch over the Crossroads. Busy job.",
            "Quilboar, centaur, raiders. The Crossroads gets them all.",
            "Every caravan in the Barrens passes under his eye.",
            "He's seen more raids on this camp than anyone alive." },
        Other = { "The Horde's whole road runs through this one camp." },
    },
    Taunt = {
        Own = { "Thork, the centaur laugh at your watchtower.", "Your walls have holes, Thork. I can see through them.",
            "Thork, even the raptors walk in and out of here." },
        Other = { "Thork, one good raid and your crossroads is ashes." },
    },
}

---------------------------------------------------------------------------
-- Neutral
---------------------------------------------------------------------------

N["Hemet Nesingwary Jr."] = { names = { "Hemet Nesingwary" },
    Greet = {
        Any = { "Hemet. Bagged anything big lately?", "Mister Nesingwary. Good hunting today?",
            "Hemet. The jungle's full of game.", "Hello, Hemet. Need any more pelts?" },
        Classes = { HUNTER = { "Hemet. One hunter to another, good hunting.", "Hemet. My pet would like a word." } },
    },
    Say = {
        Any = { "Nesingwary wants panthers, raptors and tigers. Lots of them.",
            "His father wrote The Green Hills of Stranglethorn. Half its pages are torn out all over the jungle.",
            "Hemet's camp has more trophies than tents.",
            "The man hunts for sport in the most dangerous jungle in the world." },
        Classes = { HUNTER = { "Every hunter in the south comes through his camp sooner or later." } },
    },
    Taunt = {
        Any = { "Hemet, you send others to do your hunting.", "Your trophy wall is mostly mine, Hemet.",
            "Hemet, the panthers are winning.", "Bet you couldn't hit a raptor at ten paces, Hemet." },
    },
}

N["Itharius"] = {
    Greet = {
        Any = { "Itharius. The Dream sent you here?", "Itharius. I've come about the temple.", "Great dragon. I'm at your service." },
        Classes = { DRUID = { "Itharius. The Dream watches over us both." } },
    },
    Say = {
        Any = { "Itharius serves Ysera. He watches over the Sunken Temple.",
            "The Atal'ai raised Hakkar's avatar in the temple below. The green dragons want it stopped.",
            "Eranikus is down in the temple, corrupted. Itharius grieves for him.",
            "A green dragon in a swamp, far from the Dream. Something's wrong." },
        Classes = { DRUID = { "The green dragonflight guards the Emerald Dream. Itharius is a long way from it." } },
    },
    Taunt = {
        Any = { "Itharius, couldn't you have picked a dryer swamp?", "With respect, great one, you could do this yourself.",
            "Itharius, this swamp is ruining your scales." },
    },
}

N["Duke Hydraxis"] = {
    Greet = {
        Any = { "Duke Hydraxis. I'm ready for the next task.", "Duke. The water lords have my sword.", "Hydraxis. Ragnaros still burns." },
        Classes = { SHAMAN = { "Duke Hydraxis. The waters are calm here." } },
    },
    Say = {
        Any = { "Hydraxis wants the Firelord drowned. So do I.",
            "The Hydraxian Waterlords hate Ragnaros's kind above all.",
            "His water douses the runes in the Molten Core.",
            "An elemental duke on a little island off Azshara. Odd place for a lord." },
        Classes = { SHAMAN = { "Water and fire. The oldest feud there is." } },
    },
    Taunt = {
        Any = { "Duke, you're mostly puddle.", "Hydraxis, you'd boil in a minute down there. That's why you send us.",
            "With respect, Duke, you drip." },
    },
}

N["Lord Maxwell Tyrosus"] = {
    Greet = {
        Any = { "Lord Tyrosus. The Argent Dawn stands strong.", "My lord. Light's Hope still holds.",
            "Lord Tyrosus. Any news from the front?" },
        Classes = { PALADIN = { "Lord Tyrosus. The Light is with us here.", "My lord. I'm ready to fight." } },
    },
    Say = {
        Any = { "Tyrosus leads the Argent Dawn from Light's Hope.",
            "The Argent Dawn takes anyone who'll fight the Scourge. Even rivals.",
            "Light's Hope is holy ground. The dead can't take it.",
            "He sends his best into Naxxramas's shadow every day." },
        Races = { Scourge = { "The Dawn lets Forsaken fight beside them. Tyrosus made sure of that." } },
    },
    Taunt = {
        Any = { "My lord, your chapel's smaller than I expected.", "Lord Tyrosus, your knights complain about the food.",
            "With respect, my lord, you look like you haven't slept since the plague." },
    },
}

---------------------------------------------------------------------------
-- Anyone else, by their role
---------------------------------------------------------------------------

Data.NPCRoles = {
    Innkeeper = {
        Greet = { Any = {
            "Evening. Got a room?", "Hello. Something warm, if you've got it.", "Good to see you. Busy night?",
            "Hello there. I'll take a bed and a meal.", "Hello. How's business?", "Room for one more?",
        } },
        Say = { Any = {
            "Best bed in town, and probably the only one.", "Innkeepers hear everything. Everything.",
            "Hearthstones. Strange magic, tying us to an inn.", "I'd pay double for a quiet room.",
            "Food smells good. That's a start.", "An inn's the heart of any town.",
        } },
        Taunt = { Any = {
            "Your ale tastes like dishwater.", "Last time the bed had fleas.", "How much for the stew? Too much, I bet.",
            "Is this soup or gravy? I honestly can't tell.", "I've slept in caves warmer than your rooms.",
            "Your prices are criminal.",
        } },
    },
    FlightMaster = {
        Greet = { Any = {
            "Hello. Got a mount for me?", "Hello. Where can I fly from here?", "Good day. Your beasts look well fed.",
            "Hello there. Busy skies today?", "One ride, please. Gently.", "Hello. I'll need a ride.",
        } },
        Say = { Any = {
            "Flying beats walking. Most days.", "These beasts know every route by heart.",
            "Never look down. That's my rule.", "Fastest way to get anywhere in this world.",
            "I hope it's fed before it carries me.", "Long flight ahead. Better grab some food.",
        } },
        Taunt = { Any = {
            "Your mounts drop people, I hear.", "Last ride, it took the scenic route. Twice.",
            "Your beast tried to bite me.", "I could walk faster than that last flight.",
            "Do you ever clean these saddles?", "That one looks seasick. Or airsick.",
        } },
    },
    Trainer = {
        Greet = { Any = {
            "Hello. Got something new to teach me?", "Good to see you. I'm ready to learn.",
            "Hello, teacher.", "Hello. I've been practising.", "Hello there. Got time for a lesson?",
            "Good day. Anything new today?",
        } },
        Say = { Any = {
            "Every lesson costs gold. Every one's worth it.", "I've learned more here than anywhere else.",
            "Good teachers are hard to find.", "Practice is the only way.",
            "I remember my first lesson. I was terrible.", "One more lesson and I'll be ready.",
        } },
        Taunt = { Any = {
            "You charge too much for lessons.", "I learned that trick by myself, you know.",
            "Your teaching needs work.", "I could teach you a thing or two.",
            "Last lesson put me to sleep.", "I think you're making half of this up.",
        } },
    },
    Vendor = {
        Greet = { Any = {
            "Hello. What've you got today?", "Good day. Anything good in stock?", "Hello there. Just browsing.",
            "Hello. Fair prices today, I hope.", "Good day. I'm buying.", "Hello. Anything new?",
        } },
        Say = { Any = {
            "Merchants. The real power in this world.", "Everything here costs more than it should.",
            "I always end up buying something I don't need.", "A good merchant can tell what you'll pay at a glance.",
            "Bags full, purse empty. The usual.", "Haggling is an art. I'm a terrible artist.",
        } },
        Taunt = { Any = {
            "Your prices are a robbery.", "I could get this cheaper from a goblin.", "Is this stock older than me?",
            "Your scales are rigged.", "I've seen better wares in a gnoll camp.", "You'd sell your own boots, wouldn't you?",
        } },
    },
    Guard = {
        Greet = { Any = {
            "Hello. Quiet shift?", "Good day. Keeping the peace?", "Hello. Stay sharp out there.",
            "Hello, guard. Anything to report?", "Evening. Long watch tonight?", "Hello there. Keeping us safe?",
        } },
        Say = { Any = {
            "Guards everywhere. I feel safer already.", "Long shifts and bad pay. Poor guards.",
            "I wonder how many of them actually fight.", "They stand there all day. Every day.",
            "Good guards keep a town alive.", "A guard on every corner. Something happened here.",
        } },
        Taunt = { Any = {
            "Asleep on your feet, are you?", "That armor's two sizes too big.", "I could take your post and you'd never notice.",
            "Do you ever actually move?", "Your polearm's got rust on it.", "A rat got past you a minute ago.",
        } },
    },
    Banker = {
        Greet = { Any = {
            "Hello. I'd like to see my vault.", "Good day. My things still safe?", "Hello. A little deposit today.",
            "Hello there. How's my gold?", "Good day. Just checking in.", "Hello. One withdrawal, please.",
        } },
        Say = { Any = {
            "My vault's full of things I'll never use.", "Banks. Where gold goes to sleep.",
            "I trust a bank more than my own pockets.", "Half my vault is junk I can't bear to sell.",
            "Bankers never smile. Have you noticed?", "Safe as a vault. That's the saying.",
        } },
        Taunt = { Any = {
            "Your fees are criminal.", "I bet you count my gold when I'm gone.", "Do you ever smile?",
            "My vault's smaller than a goblin's purse.", "I've got more space in my bags than in your vault.",
            "You charge rent on dust.",
        } },
    },
    Auctioneer = {
        Greet = { Any = {
            "Hello. What's selling today?", "Good day. Any bargains?", "Hello. I've got something to sell.",
            "Hello there. Busy market?", "Good day. Prices high again?", "Hello. Let's do some business.",
        } },
        Say = { Any = {
            "The auction house. Where fortunes are made and lost.", "Everyone's selling. Nobody's buying.",
            "The goblins run this whole business. Somehow.", "Prices go up every time I look.",
            "Some fool will pay that. Not me.", "Buy low, sell high. That's the theory.",
        } },
        Taunt = { Any = {
            "Your cut's too big.", "These prices are a crime.", "I could sell this better myself.",
            "You and the goblins are robbing all of us.", "Is anything here worth what they ask?",
            "Your deposit fees took my last silver.",
        } },
    },
    StableMaster = {
        Greet = { Any = {
            "Hello. My pet needs a place.", "Good day. Room in the stables?", "Hello. How are the animals?",
            "Hello there. Busy stables?", "Good day. Taking good care of them?", "Hello. Got space?",
        } },
        Say = { Any = {
            "The stables smell like every animal in the world.", "Every pet in here has a story.",
            "Hard work, minding everyone's beasts.", "I hope the bears and the cats are kept apart.",
            "There's a wolf in here that's been waiting for months.", "Clean stables. That's rare.",
        } },
        Taunt = { Any = {
            "Your stables stink.", "Did you feed them, or just yourself?", "My pet came back thinner last time.",
            "I bet half these beasts bite you.", "You charge too much for straw and a bucket.",
            "There's a cat in there who hates you.",
        } },
    },
    Battlemaster = {
        Greet = { Any = {
            "Hello. Is there a battle on?", "Good day. Room in the next fight?", "Hello. I'm ready to fight.",
            "Hello there. What's the score?", "Good day. Who's winning?", "Hello. Sign me up.",
        } },
        Say = { Any = {
            "The battle's never really over.", "Every fight's a chance for glory.",
            "More fights, more honour. That's the idea.", "Somewhere out there the war goes on.",
            "Warsong, Arathi, Alterac. Pick your battle.", "The other side's queuing too. Count on it.",
        } },
        Taunt = { Any = {
            "Your battles take forever to start.", "You send us in and stay here. Nice job.",
            "Your teams are always short.", "I'd fight better if you picked better soldiers.",
            "Ever been in a battle yourself?", "All talk and no fight. Just like you.",
        } },
    },
    QuestGiver = {
        Greet = { Any = {
            "Hello again. I'm still on it.", "Hello. Any news?", "Good to see you. I'm working on it.",
            "Hello. I'll have it done soon.", "Hello there. Remember me?", "Back again. More work?",
        } },
        Say = { Any = {
            "Always another job. Always another errand.", "Some people never run out of work for others.",
            "I wonder what they did before I came along.", "One more job, then a rest. That's what I said last time.",
            "Everyone here needs something done.", "They do pay well. Usually.",
        } },
        Taunt = { Any = {
            "You could do your own errands, you know.", "I've done more work for you than your whole family.",
            "Do you ever leave this spot?", "Every job you give me is worse than the last.",
            "Next time, I'm charging double.", "You've been standing here since I was a recruit.",
        } },
    },
}
