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
        Own = {
            "Gryan. How's the Militia holding up?",
            "Mister Stoutmantle. Sentinel Hill still stands, I see.",
            "Gryan. Any word on the Defias?",
            "Good to see you, Gryan. Westfall needs you.",
            "I've come up from the road, Gryan. Where do you need me?",
            "You look tired, Gryan. When did you last sit down?",
        },
        Other = {
            "Stoutmantle. Your farmers' militia doesn't scare me.",
            "Gryan. Westfall's a long way from help.",
            "So you're the one they all rally to. I expected a bigger hill.",
            "I'm only passing through, Stoutmantle. Keep your farmers calm.",
        },
        Races = { Human = {
            "Gryan. My family had a farm out here once. Thank you for holding on.",
            "I'm Stormwind born, Gryan, and I'm ashamed they left you to this.",
            "My folks still talk about you, Gryan. All good things.",
        } },
    },
    Say = {
        Own = {
            "Gryan was a stonemason once, like VanCleef. He chose differently.",
            "The People's Militia is farmers with pitchforks. Brave ones.",
            "Stormwind left Westfall to rot. Gryan didn't.",
            "He built Sentinel Hill's tower with his own hands, they say.",
            "Captain Danuvin drills them, and Gryan gives them a reason to turn up.",
            "He could have left with everybody else. Nobody would have blamed him.",
        },
        Other = {
            "So this is the man holding Westfall together. Barely.",
            "A stonemason playing soldier.",
            "His own king's men won't help him. I almost feel sorry for him.",
            "He's got a tower, a few farmers and a great deal of nerve.",
        },
    },
    Taunt = {
        Own = {
            "Gryan, your militia's armor is mostly farm tools.",
            "With respect, Gryan, that tower leans.",
            "Your scouts sleep on watch, Gryan. I've seen them.",
            "One more speech, Gryan, and the scarecrows will sign up.",
            "I've seen your battle plan, Gryan. It's a drawing of a hill.",
            "You've got flour in your beard and a sword on your belt, Gryan. Pick one.",
        },
        Other = {
            "Your militia's a joke, Stoutmantle.",
            "Stoutmantle, your hill's the only safe spot left in Westfall.",
            "Your crown forgot you, and you're still saluting it.",
            "VanCleef built an army down the road, and you built a soup kitchen.",
        },
    },
}

N["Marshal Dughan"] = { faction = "Alliance",
    Greet = {
        Own = {
            "Marshal. Anything that needs doing in Elwynn?",
            "Marshal Dughan. Goldshire looks peaceful today.",
            "Good day, Marshal. Any new bounties?",
            "Marshal. Kobolds still giving you trouble?",
            "You sent for hands, Marshal. I've got two.",
            "Any word from the eastern farms, Marshal?",
        },
        Other = {
            "Dughan. Your little town's not much of a fortress.",
            "Marshal. Elwynn's softer than I thought.",
            "Don't get up, Marshal. I'm not here for your town.",
            "They left you one inn to guard. I hope the ale's good.",
        },
    },
    Say = {
        Own = {
            "Dughan keeps Elwynn safe with half the men he needs.",
            "There's a price on Hogger's head. Dughan put it there.",
            "The marshal never seems to sleep. Elwynn keeps him busy.",
            "Kobolds in the mines, gnolls in the hills, Defias on the roads. Poor man.",
            "He's written to Stormwind for more men. He's still waiting.",
            "I've never seen him sit down, and there's an inn right there.",
        },
        Other = {
            "So this is Stormwind's first line. One tired marshal.",
            "Elwynn's guarded by one man and his notice board.",
            "He's watching me and counting his guards. It doesn't take him long.",
            "That man's got a whole forest to look after and about six helmets.",
        },
    },
    Taunt = {
        Own = {
            "Marshal, Hogger's still out there. Just saying.",
            "Your bounty board's longer than your guard roster, Marshal.",
            "Marshal, the kobolds are winning.",
            "Did you order those kobolds, Marshal, or do they just like you?",
            "You've sent five of us after the same gnoll this week, Marshal.",
            "I've found your missing guards, Marshal. They're in the Lion's Pride.",
        },
        Other = {
            "Dughan, Hogger's done more damage than your whole garrison.",
            "Your town would fall to a gnoll with a stick, Marshal.",
            "You've got kobolds, gnolls and bandits, Marshal. Do any of them pay tax?",
            "I walked in from the border, Dughan. Nobody stopped me.",
        },
    },
}

N["Lord Grayson Shadowbreaker"] = { faction = "Alliance",
    Greet = {
        Own = {
            "Lord Shadowbreaker. The Light be with you.",
            "My lord. The Cathedral is quiet today.",
            "Lord Grayson. Good to see you.",
            "My lord. I hoped I'd find you here.",
            "Forgive the boots, my lord. I came straight from the road.",
            "Lord Shadowbreaker. Have you a moment to talk?",
        },
        Other = {
            "Shadowbreaker. Your Light doesn't impress me.",
            "I can feel your sermon coming from here, paladin.",
            "Lower your hammer, Shadowbreaker. I'm not here to pray.",
            "That's a lot of silver for a man of humble faith.",
        },
        Classes = { PALADIN = {
            "My lord. I've kept to the oaths you taught me.",
            "Lord Shadowbreaker. The Silver Hand stands ready.",
            "I've come to ask for your counsel, Lord Grayson.",
        } },
    },
    Say = {
        Own = {
            "Grayson Shadowbreaker trains the paladins of the Cathedral.",
            "He's seen more battles than most of the Cathedral's stone.",
            "They say his faith never wavers. I believe it.",
            "If anyone holds the Silver Hand together in this city, it's him.",
            "He'd give you his own cloak and then lecture you about it.",
            "You feel a bit guilty just walking past him. I think it's the eyebrows.",
        },
        Other = {
            "A paladin lord. They think the Light answers to them.",
            "He's teaching children to swing hammers and calls it holy.",
            "I don't share his faith, but I wouldn't like to meet it in a fight.",
            "Look at him. He's never once doubted he's on the right side.",
        },
        Classes = { PALADIN = {
            "Every paladin in Stormwind passes through his hall sooner or later.",
            "He broke my guard in three blows, then showed me how to fix it.",
            "I still hear his voice whenever my shield drops.",
        } },
    },
    Taunt = {
        Own = {
            "My lord, your armor's shinier than the Cathedral windows.",
            "Lord Grayson, the novices say your sermons run long.",
            "With respect, my lord, you could use a day off.",
            "Do you sleep in that armor, my lord? I've got a wager on it.",
            "I asked one question, my lord, and it's nearly dusk.",
            "You could bless the soup, my lord. It needs the help.",
        },
        Other = {
            "Shadowbreaker, your Light won't save your city.",
            "All that shine, Shadowbreaker. Easy to spot in a fight.",
            "How many candles does it take to light a head that size?",
            "I've met real holy men, Shadowbreaker. They talked less.",
        },
    },
}

N["Master Mathias Shaw"] = { faction = "Alliance", names = { "Mathias Shaw" },
    Greet = {
        Own = {
            "Master Shaw. I'll keep my voice down.",
            "Shaw. I didn't see you there. I suppose that's the point.",
            "Master Shaw. Any work for SI:7?",
            "I came by the back way, Shaw, like you asked.",
            "You already know why I'm here, don't you?",
            "I'd say I wasn't followed, but you'd know better.",
        },
        Other = {
            "Shaw. Stormwind's spymaster. Nice coat.",
            "Is that you, Shaw, or the one you want us to shoot at?",
            "Don't trouble yourself writing this down, spymaster.",
            "I hear you've a file on me. I hope it's flattering.",
        },
        Classes = { ROGUE = {
            "Master Shaw. Reporting in, quietly.",
            "Shaw. I've kept my blades sharp.",
            "It's done, Master Shaw, and nobody saw it happen.",
        } },
    },
    Say = {
        Own = {
            "Mathias Shaw runs SI:7 out of Old Town. Quietly.",
            "If something happens in this city, Shaw already knows.",
            "Nobody hears Shaw coming. Nobody.",
            "SI:7's spies are everywhere. Probably here too.",
            "His grandmother trained assassins. That explains the dinners, I expect.",
            "I've never heard him raise his voice. I hope I never do.",
        },
        Other = {
            "So this is the spymaster. Smaller than I imagined.",
            "He smiled at me. I'm going to check my drink.",
            "He knows my name, and I never gave it.",
            "That's the man who buys our secrets. He looks like a clerk.",
        },
    },
    Taunt = {
        Own = {
            "Master Shaw, I saw you first this time.",
            "Your spies are terrible at hiding, Shaw. I counted three.",
            "Shaw, you could try smiling.",
            "I left you a note, Shaw. Did you read it before or after I wrote it?",
            "You've got ink on your nose, Shaw. Put that in the report.",
            "Is the moustache real, Shaw, or part of the disguise?",
        },
        Other = {
            "Shaw, your spies are all over our cities. We know.",
            "A spymaster in plain sight. Careless.",
            "We let your spies hear whatever we like, Shaw. Think about that.",
            "I counted your people on the way in. You're two short.",
        },
    },
}

N["Field Marshal Afrasiabi"] = { faction = "Alliance",
    Greet = {
        Own = {
            "Field Marshal. Reporting for duty.",
            "Field Marshal Afrasiabi. Stormwind's army looks sharp.",
            "Sir. Any orders?",
            "At your service, Field Marshal. Where's the line thinnest?",
            "I've come from the front, sir. They're asking for boots.",
            "Good day, sir. Any news from the other fronts?",
        },
        Other = {
            "Afrasiabi. Stormwind's top soldier.",
            "So you're the one signing all those marching orders.",
            "Field Marshal. We've met your soldiers. We kept their helmets.",
            "You're a long way behind your own lines, Afrasiabi.",
        },
    },
    Say = {
        Own = {
            "Afrasiabi leads the city's armies. A real soldier, not a noble playing at it.",
            "He's fought the Horde, the Defias, the Dark Irons. Still standing.",
            "Stormwind's walls are strong. The Field Marshal's stronger.",
            "When the Alliance marches, men like him lead it.",
            "I heard he read out every name after the last battle. It took all night.",
            "They cheer when he hangs a dragon's head up. So do I.",
        },
        Other = {
            "Their field marshal. Standing in a square while his war goes on elsewhere.",
            "He's got a chest full of medals and a square full of pigeons.",
            "I'd rather face him than his clerks. He'd be quicker.",
            "They look up to him. I'll give him that much.",
        },
    },
    Taunt = {
        Own = {
            "Field Marshal, your guards could use more drills.",
            "Sir, with respect, the Valley of Heroes needs more heroes.",
            "Field Marshal, your boots are too clean for a soldier.",
            "I saluted twice, sir, and you were asleep the first time.",
            "Sir, the new recruits think you're one of the statues.",
            "Did you win that medal, sir, or did it come with the coat?",
        },
        Other = {
            "Afrasiabi, your army's spread thin.",
            "Your marshals talk big, Afrasiabi.",
            "Come and lead from the front, Afrasiabi. It's lovely out there.",
            "You move flags on a map, and your men do the dying.",
        },
    },
}

N["Commander Ashlam Valorfist"] = { faction = "Alliance",
    Greet = {
        Own = {
            "Commander. Chillwind Camp still holds.",
            "Commander Valorfist. Any word from Andorhal?",
            "Commander. The Plaguelands look worse every day.",
            "I've come to lend a hand, Commander. Where's the worst of it?",
            "We saw your fires from the road, Commander. Good sight, that.",
            "Commander. Is there anything left to eat?",
        },
        Other = {
            "Valorfist. Your camp's in the wrong part of the world.",
            "I'm here for the dead, Valorfist, same as you.",
            "Keep your swords pointed at Andorhal, Commander, and we'll get along.",
            "You've picked cold ground to be stubborn on.",
        },
    },
    Say = {
        Own = {
            "Valorfist holds Chillwind against the whole Scourge.",
            "Scholomance is right across the water. He watches it every day.",
            "The commander's been out here longer than anyone should be.",
            "Andorhal fell and he stayed. That's courage.",
            "He buries his own soldiers deep, and he burns them first. He's learned.",
            "There's a letter from home in his coat. He hasn't opened it.",
        },
        Other = {
            "The Alliance's last camp in these lands. Not much of one.",
            "He's frightened, and he's still here. I can respect that.",
            "The Scourge don't care which flag he flies. Somebody should tell him.",
            "They've sent him a dozen men to fight a kingdom of the dead.",
        },
    },
    Taunt = {
        Own = {
            "Commander, your tents smell like plague.",
            "Commander, I think one of your guards is undead. Just a feeling.",
            "With respect, Commander, this camp needs a wall.",
            "The ghouls sent a complaint about your cooking, Commander.",
            "You've named every cauldron, Commander. That isn't healthy.",
            "I've seen cheerier faces in Andorhal, Commander.",
        },
        Other = {
            "Valorfist, the Scourge will finish your camp before we do.",
            "Your camp is two tents and a fire, Valorfist.",
            "I've walked past your sentries twice now, Valorfist. Shall I do it again?",
            "Your king doesn't know you're out here, does he?",
        },
    },
}

---------------------------------------------------------------------------
-- Horde
---------------------------------------------------------------------------

N["Mankrik"] = { faction = "Horde",
    Greet = {
        Own = {
            "Mankrik. I'm sorry about your wife.",
            "Mankrik. Still looking?",
            "Mankrik. Stay strong.",
            "I've come to see how you're holding up, Mankrik.",
            "I asked at Camp Taurajo, Mankrik. Nobody's seen her.",
            "Walk with me a bit, Mankrik. You've stood there all day.",
        },
        Other = {
            "Mankrik. An orc with a long face.",
            "I've heard about your wife, orc. I'm sorry, for what that's worth.",
            "I'm not here to fight you. You've had enough of that.",
            "You're the one they talk about. I thought you'd be older.",
        },
    },
    Say = {
        Own = {
            "Mankrik's wife went missing in a quilboar raid. He's never stopped looking.",
            "Everyone in the Barrens has been asked to look for her.",
            "He doesn't say much. He doesn't need to.",
            "The quilboar took her. Mankrik won't rest until he knows.",
            "He fought until they thought he was dead. He sounds like he wishes they'd been right.",
            "I don't laugh about it anymore. I've seen his face when somebody rides in.",
        },
        Other = {
            "That's the orc who keeps asking everyone about his wife.",
            "I've lost people too. He and I might have that in common.",
            "They make jokes about him. I didn't hear him laughing.",
            "He hates the quilboar more than he'll ever hate me.",
        },
    },
    Taunt = {
        Own = {
            "Mankrik, have you thought of looking yourself?",
            "Mankrik, you've asked every traveller in the Barrens. Twice.",
            "I'll look again, Mankrik. Don't give me that face.",
            "I've named a path after you, Mankrik. It goes round in circles.",
            "You owe me a pair of boots for all this searching, Mankrik.",
            "If you asked me once more, Mankrik, I'd have to start charging.",
        },
        Other = {
            "Mankrik, she's not coming back.",
            "Shouldn't you be out looking, Mankrik?",
            "You lost a fight to pigs, orc.",
            "I've crossed the whole Barrens. All I ever hear about is you.",
        },
    },
}

N["Neeru Fireblade"] = { faction = "Horde",
    Greet = {
        Own = {
            "Neeru. The Cleft's quiet tonight.",
            "Neeru Fireblade. Any word on the Burning Blade?",
            "Neeru. I keep my eyes open, as you asked.",
            "I came down alone, Neeru. I thought you'd prefer it.",
            "You wanted to see me, Neeru? I don't know whether to be pleased.",
            "Neeru. Is that smoke meant to be that colour?",
        },
        Other = {
            "Fireblade. Your cult's worse than ours.",
            "I can smell brimstone on you from here, Fireblade.",
            "Call your imp off, warlock. I only want to look.",
            "So you're the one who sits under the city and smiles.",
        },
        Classes = { WARLOCK = {
            "Neeru. My demons behave themselves.",
            "Neeru Fireblade. I'm keeping the leash tight.",
            "I've brought you a question, Neeru, and it isn't one for the daylight.",
        } },
    },
    Say = {
        Own = {
            "Neeru hunts the Burning Blade from inside the Cleft of Shadow.",
            "The Burning Blade's still in the city. Ragefire Chasm's full of them.",
            "He knows more about the Shadow Council than anyone alive.",
            "Neeru keeps the city's warlocks honest. Mostly.",
            "Thrall lets him stay because he's useful. I wonder who's using who.",
            "Ask him about the cult and he answers a different question.",
        },
        Other = {
            "So the Horde lets warlocks walk free in its capital. Interesting.",
            "That one's lying to his own Warchief. I'd put money on it.",
            "They hang a demon's armor outside and keep a warlock in the cellar.",
            "If he's the one watching the cultists, who's watching him?",
        },
        Classes = { WARLOCK = {
            "Every warlock in Orgrimmar answers to Neeru sooner or later.",
            "His voidwalkers never twitch, and never look away from him. That takes a will.",
            "He taught me that a demon listens for the moment you're tired.",
        } },
    },
    Taunt = {
        Own = {
            "Neeru, the Cleft's so dark I can't tell if you're smiling.",
            "Your robes are scorched again, Neeru.",
            "Neeru, the Burning Blade could hide in your sleeves.",
            "I could find your tent by the screaming, Neeru.",
            "Your imp just told me everything, Neeru. It wanted a biscuit.",
            "You always say you know nothing, Neeru, and you always look so pleased.",
        },
        Other = {
            "Fireblade, your city is full of cultists.",
            "Demons in your capital, Neeru. Bold choice.",
            "Does your Warchief know what you keep in that tent?",
            "I've met cultists who hid it better than you, Fireblade.",
        },
    },
}

N["Rexxar"] = { faction = "Horde", names = { "Rexxar" },
    Greet = {
        Own = {
            "Rexxar. Good to see you, and Misha too.",
            "Champion of the Horde. Hello, Rexxar.",
            "Rexxar. The wilds treating you well?",
            "I've been following your tracks for two days, Rexxar.",
            "Sit a while, Rexxar. I brought something for the bear.",
            "You're still walking this road, then? Good.",
        },
        Other = {
            "Rexxar. I've heard the stories.",
            "I've no quarrel with you, Rexxar. Or with her.",
            "Easy, big fellow. I'm only crossing the road.",
            "You stood against Admiral Proudmoore. We haven't forgotten it.",
        },
        Classes = { HUNTER = {
            "Rexxar. My pet and I are honoured.",
            "Rexxar. Misha looks well.",
            "I learned to listen by hearing stories about you, Rexxar.",
        } },
    },
    Say = {
        Own = {
            "Rexxar fought for Thrall in Durotar's early days. Half ogre, half orc, all trouble.",
            "Misha goes everywhere with him. I wouldn't argue with that bear.",
            "He wanders Desolace now. Never stays in one place long.",
            "Rexxar keeps clear of cities. Can't say I blame him.",
            "The last of the Mok'Nathal on this side of the Portal, as far as he knows.",
            "He walked away from the old Horde because of what it did to the forests.",
        },
        Other = {
            "Rexxar. Bigger than the stories said.",
            "He could have stayed and been a hero. He went for a walk instead.",
            "That bear has killed more soldiers than the plague.",
            "He hasn't even reached for his axes. I don't think he needs to.",
        },
    },
    Taunt = {
        Own = {
            "Rexxar, Misha's smarter than you.",
            "Rexxar, you could try a bath once a year.",
            "Rexxar, your bear's prettier than you are.",
            "Does Misha carry you when you get tired, Rexxar?",
            "I asked Misha for directions. She was more talkative.",
            "You've walked this road so much it's got your footprints worn in, Rexxar.",
        },
        Other = {
            "Rexxar, your bear does all the work.",
            "All that muscle, and you live in a tent.",
            "I've seen prettier faces on your ogre cousins.",
            "They call you a champion, and there's nobody out here but vultures.",
        },
    },
}

N["High Executor Derrington"] = { faction = "Horde",
    Greet = {
        Own = {
            "High Executor. The Bulwark holds.",
            "Derrington. The Scourge keep pushing.",
            "High Executor. Reporting in.",
            "I'm here to stand a watch, High Executor. Put me anywhere.",
            "What's that count up to today, Derrington?",
            "The road from Tirisfal's clear behind me.",
        },
        Other = {
            "Derrington. A dead man guarding a wall.",
            "I'm headed for Andorhal. I'd sooner not fight you on the way.",
            "At ease, corpse. We've got the same enemy today.",
            "So this is where the dead keep out the dead.",
        },
        Races = { Scourge = {
            "High Executor. The Dark Lady's will is done.",
            "We died once already, Derrington. What's another night on the wall?",
            "I'd know that stare anywhere. Glad you're one of the free ones.",
        } },
    },
    Say = {
        Own = {
            "Derrington holds the Bulwark between the Forsaken and the Scourge.",
            "The Bulwark's all that stops the plague from rolling into Tirisfal.",
            "He doesn't sleep. Forsaken rarely do.",
            "Every day the dead come. Every day he turns them back.",
            "He sends people out for Scourgestones, and he counts every one.",
            "I've seen him pick up his own arm and carry on giving orders.",
        },
        Other = {
            "The Forsaken's wall against the Scourge. It looks thin.",
            "He's been dead for years, and he still stands like a soldier.",
            "If that wall goes, we'll be next. I hate being grateful.",
            "I can't tell his guards from the things they're shooting at.",
        },
    },
    Taunt = {
        Own = {
            "High Executor, your jaw's hanging loose again.",
            "Derrington, your wall's held together with rope.",
            "With respect, High Executor, you smell like the enemy.",
            "You've got a crow nesting in your ribs, High Executor.",
            "I'd say you look well, Derrington, but one of us has to be honest.",
            "Is that a fence or a wall, High Executor? I keep tripping over it.",
        },
        Other = {
            "Derrington, the Scourge will be through your wall by winter.",
            "Your Bulwark's all rot, Derrington.",
            "You're holding the line with gravestones. Whose are they?",
            "You fell to the Scourge once already, Derrington. I'd bet on twice.",
        },
    },
}

N["Thork"] = { faction = "Horde",
    Greet = {
        Own = {
            "Thork. The Crossroads still standing?",
            "Thork. Any trouble from the centaur?",
            "Good to see you, Thork.",
            "I've come in off the Gold Road, Thork. It's clear.",
            "You sent word you needed fighters, Thork. Who's coming?",
            "Thork. Is that dust on the horizon, or somebody's army?",
        },
        Other = {
            "Thork. Your crossroads are wide open.",
            "I could see your tower from the hills, orc.",
            "I only came to see what all the shouting was about.",
            "You look like a man who's been raided this week.",
        },
    },
    Say = {
        Own = {
            "Thork keeps watch over the Crossroads. Busy job.",
            "Quilboar, centaur, raiders. The Crossroads gets them all.",
            "Every caravan in the Barrens passes under his eye.",
            "He's seen more raids on this camp than anyone alive.",
            "If you hear his voice from the inn, pick up your weapon.",
            "The supply carts, the couriers, the recruits. He remembers every one.",
        },
        Other = {
            "The Horde's whole road runs through this one camp.",
            "He's already shouting for the guards. He's good at that.",
            "Break this place, and half their Horde goes hungry. He knows it.",
            "There's more arrows in that wall than bricks.",
        },
    },
    Taunt = {
        Own = {
            "Thork, the centaur laugh at your watchtower.",
            "Your walls have holes, Thork. I can see through them.",
            "Thork, even the raptors walk in and out of here.",
            "I got past your guards with a cart of chickens, Thork.",
            "You've shouted so much that the zhevras answer to you, Thork.",
            "A raptor's in the supply tent again, Thork. It waved.",
        },
        Other = {
            "Thork, one good raid and your crossroads is ashes.",
            "I've seen sturdier fences round a pig.",
            "We come here to warm up before the real fighting, Thork.",
            "I've heard you shout, Thork. I thought you'd be taller.",
        },
    },
}

---------------------------------------------------------------------------
-- Neutral
---------------------------------------------------------------------------

N["Hemet Nesingwary Jr."] = { names = { "Hemet Nesingwary" },
    Greet = {
        Any = {
            "Hemet. Bagged anything big lately?",
            "Mister Nesingwary. Good hunting today?",
            "Hemet. The jungle's full of game.",
            "Hello, Hemet. Need any more pelts?",
            "I've got a tiger story for you, Hemet, and some of it's true.",
            "Is there coffee on that fire, Hemet?",
        },
        Classes = { HUNTER = {
            "Hemet. One hunter to another, good hunting.",
            "Hemet. My pet would like a word.",
            "I've been tracking something big since dawn, Hemet. Fancy a look?",
        } },
    },
    Say = {
        Any = {
            "Nesingwary wants panthers, raptors and tigers. Lots of them.",
            "His father wrote The Green Hills of Stranglethorn. Half its pages are torn out all over the jungle.",
            "Hemet's camp has more trophies than tents.",
            "The man hunts for sport in the most dangerous jungle in the world.",
            "He measures everything. The tooth, the paw, the tail, then the bar bill.",
            "There's a white tiger out there he talks about like an old friend.",
        },
        Classes = { HUNTER = {
            "Every hunter in the south comes through his camp sooner or later.",
            "He shoots well, but he walks like a wagon. I'd never say so.",
            "I wouldn't take that many trophies, but I do like his fire.",
        } },
    },
    Taunt = {
        Any = {
            "Hemet, you send others to do your hunting.",
            "Your trophy wall is mostly mine, Hemet.",
            "Hemet, the panthers are winning.",
            "Bet you couldn't hit a raptor at ten paces, Hemet.",
            "I've heard that story three times, Hemet, and the raptor keeps growing.",
            "Your father wrote a book, Hemet. You lost it.",
        },
    },
}

N["Itharius"] = {
    Greet = {
        Any = {
            "Itharius. The Dream sent you here?",
            "Itharius. I've come about the temple.",
            "Great dragon. I'm at your service.",
            "I'm listening, Itharius. What troubles the Dream?",
            "Your people told me I'd find you out in the mud.",
            "I didn't think I'd ever speak with one of Ysera's own.",
        },
        Classes = { DRUID = {
            "Itharius. The Dream watches over us both.",
            "I've walked a little of the Dream, Itharius. I saw your kin there.",
            "I bring you greetings from Moonglade, Itharius.",
        } },
    },
    Say = {
        Any = {
            "Itharius serves Ysera. He watches over the Sunken Temple.",
            "The Atal'ai raised Hakkar's avatar in the temple below. The green dragons want it stopped.",
            "Eranikus is down in the temple, corrupted. Itharius grieves for him.",
            "A green dragon in a swamp, far from the Dream. Something's wrong.",
            "He looks like an elf until you notice that he doesn't blink.",
            "He's been waiting for the right person to ask. I hope it isn't me.",
        },
        Classes = { DRUID = {
            "The green dragonflight guards the Emerald Dream. Itharius is a long way from it.",
            "I can smell the Dream on him, like rain in a forest.",
            "I've slept in the barrows, and he still makes me feel like a sapling.",
        } },
    },
    Taunt = {
        Any = {
            "Itharius, couldn't you have picked a dryer swamp?",
            "With respect, great one, you could do this yourself.",
            "Itharius, this swamp is ruining your scales.",
            "You're a dragon, Itharius. Why are we the ones going down there?",
            "I nearly walked past you. You could have tried glowing.",
            "Is that a wise silence, Itharius, or have you nodded off?",
        },
    },
}

N["Duke Hydraxis"] = {
    Greet = {
        Any = {
            "Duke Hydraxis. I'm ready for the next task.",
            "Duke. The water lords have my sword.",
            "Hydraxis. Ragnaros still burns.",
            "The runes are out, Duke. You can stop scowling.",
            "It's a long swim for a short talk, Hydraxis.",
            "Duke. How angry is he down there today?",
        },
        Classes = { SHAMAN = {
            "Duke Hydraxis. The waters are calm here.",
            "I come with respect, Hydraxis, and with an empty flask.",
            "The water spoke of you before I got here.",
        } },
    },
    Say = {
        Any = {
            "Hydraxis wants the Firelord drowned. So do I.",
            "The Hydraxian Waterlords hate Ragnaros's kind above all.",
            "His water douses the runes in the Molten Core.",
            "An elemental duke on a little island off Azshara. Odd place for a lord.",
            "He doesn't thank you. He just gives you something worse to do.",
            "I asked whose side he's on. He said the sea's.",
        },
        Classes = { SHAMAN = {
            "Water and fire. The oldest feud there is.",
            "He's no friend of ours. He's just a better enemy to have.",
            "The spirits I know whisper. This one commands.",
        } },
    },
    Taunt = {
        Any = {
            "Duke, you're mostly puddle.",
            "Hydraxis, you'd boil in a minute down there. That's why you send us.",
            "With respect, Duke, you drip.",
            "Could you hold still, Duke? You're making me seasick.",
            "I've seen bigger waves in a bathtub, Hydraxis.",
            "You've been at war since the world was made, and you needed me?",
        },
    },
}

N["Lord Maxwell Tyrosus"] = {
    Greet = {
        Any = {
            "Lord Tyrosus. The Argent Dawn stands strong.",
            "My lord. Light's Hope still holds.",
            "Lord Tyrosus. Any news from the front?",
            "I've brought what supplies I could carry, my lord.",
            "You asked for volunteers, Lord Tyrosus. I've got a sword and a strong stomach.",
            "Is there a cot free, my lord? It's been a very long road.",
        },
        Classes = { PALADIN = {
            "Lord Tyrosus. The Light is with us here.",
            "My lord. I'm ready to fight.",
            "I've come to stand vigil with you, my lord.",
        } },
    },
    Say = {
        Any = {
            "Tyrosus leads the Argent Dawn from Light's Hope.",
            "The Argent Dawn takes anyone who'll fight the Scourge. Even rivals.",
            "Light's Hope is holy ground. The dead can't take it.",
            "He sends his best into Naxxramas's shadow every day.",
            "He's got a place at the fire for anybody who'll hold the line.",
            "Ask him about the old order and he goes quiet for a while.",
        },
        Races = { Scourge = {
            "The Dawn lets Forsaken fight beside them. Tyrosus made sure of that.",
            "He looked me in the eye and asked my name. Not many of them do.",
            "I thought he'd draw on me. He offered me a tabard.",
        } },
    },
    Taunt = {
        Any = {
            "My lord, your chapel's smaller than I expected.",
            "Lord Tyrosus, your knights complain about the food.",
            "With respect, my lord, you look like you haven't slept since the plague.",
            "There are rats in your pantry, my lord, and I think they're winning.",
            "I've counted your army, my lord. I had fingers left over.",
            "You could paint the chapel, my lord. Something other than grey.",
        },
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
