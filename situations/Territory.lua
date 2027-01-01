--[[
    Monologue Data Module: Whose Land This Is
    PURE DATA TABLE. Out in the world (not in a capital, an inn or an instance), lines for
    whose ground you're standing on join the moment pool used by idle lines, Say something
    and greetings.

    Data.TerritoryLines[kind] = { Idle = {...}, Greet = {...}, Alliance = {...}, Horde = {...},
        Races = { Orc = {...} }, Classes = { ROGUE = {...} } }
      kind: Friendly (your side's land), Hostile (the other side's), Contested (both claim it),
            Sanctuary (a neutral town: Booty Bay, Gadgetzan, Ratchet, Everlook...)
      Alliance / Horde / Races / Classes are Idle lines for who you are.

    The game says whose land it is (GetZonePVPInfo). When it doesn't, Data.ZoneFaction
    below is used. Data.NeutralTowns are always Sanctuary.
    MomentWords.safehere: a line saying you're safe ("safe here", "home ground") is held
    back on hostile or contested ground.
--]]

local Data = MonologueEngine.Data

Data.MomentWords = Data.MomentWords or {}
Data.MomentWords.safehere = { "safe here", "home ground", "safe for once", "our own lands", "among our own" }

Data.NeutralTowns = {}
for _, name in ipairs({ "Booty Bay", "Gadgetzan", "Ratchet", "Everlook", "Steamwheedle Port", "Mudsprocket" }) do
    Data.NeutralTowns[name] = true
end

Data.ZoneFaction = {}
for owner, zones in pairs({
    Alliance = { "Elwynn Forest", "Stormwind City", "Dun Morogh", "Ironforge", "Teldrassil", "Darnassus",
        "Westfall", "Loch Modan", "Darkshore" },
    Horde = { "Durotar", "Orgrimmar", "Mulgore", "Thunder Bluff", "Tirisfal Glades", "Undercity",
        "The Barrens", "Silverpine Forest" },
    Contested = { "Stranglethorn Vale", "Hillsbrad Foothills", "Ashenvale", "Arathi Highlands",
        "Alterac Mountains", "Stonetalon Mountains", "Thousand Needles", "Desolace", "Tanaris", "Feralas",
        "Dustwallow Marsh", "Badlands", "Swamp of Sorrows", "Searing Gorge", "Burning Steppes",
        "Blasted Lands", "Un'Goro Crater", "Felwood", "Winterspring", "Azshara", "Silithus",
        "Western Plaguelands", "Eastern Plaguelands", "The Hinterlands" },
}) do
    for _, zone in ipairs(zones) do Data.ZoneFaction[zone] = owner end
end

Data.TerritoryLines = {
    Friendly = {
        Idle = {
            "Our own lands. I can breathe a bit easier.",
            "Friendly roads. Good to see our banners.",
            "Nothing out here but the usual beasts.",
            "The patrols keep these roads clear. Mostly.",
            "Home ground. Feels good under my boots.",
            "Our people built these roads. I like walking them.",
            "Quiet country. The worst thing here is the wolves.",
            "If trouble finds me here, the guards aren't far.",
        },
        Greet = {
            "Good day, friend. Fine country for it.",
            "Well met. Quiet roads today.",
            "Hello there. Keeping the roads safe?",
            "A friendly face on a friendly road. Hello.",
        },
        Alliance = {
            "The Alliance holds these lands. Long may it stay that way.",
            "Stormwind's reach runs this far, at least.",
            "I saw three patrols this morning, and every one of them waved.",
        },
        Horde = {
            "Horde country. The Warchief's peace holds here.",
            "No Alliance scouts this deep. Not alive, anyway.",
            "One Horde, and one good road through the middle of it.",
        },
        Races = {
            Human = {
                "Farms, fields, a road home. This is what we fight for.",
                "I know this kind of road. There'll be an inn at the end of it.",
                "Somebody's baking. You only smell that where people feel safe.",
            },
            Dwarf = {
                "Not as good as a mountain under me, but it'll do.",
                "No trouble, good company, and a flask that's half full.",
                "I could go a whole day out here and not load the rifle.",
            },
            NightElf = {
                "The trees here know us. That's a comfort.",
                "I can walk with my bow across my back today.",
                "Our allies build loudly, but they do keep a good watch.",
            },
            Gnome = {
                "Friendly ground. Nobody's trying to irradiate it, which is nice.",
                "People here look down and say hello. It's very civil.",
                "I've only been mistaken for a child once today. A good road.",
            },
            Orc = {
                "Land we earned. Nobody gave it to us.",
                "My father never walked a road without a guard behind him. I do.",
                "Nobody here flinches when I come over the hill.",
            },
            Tauren = {
                "The earth mother is at peace here.",
                "I can walk slowly here. Nothing is chasing me.",
                "The herds are calm, and so am I.",
            },
            Troll = {
                "Plenty of room to stretch. Nobody chasing us off this time.",
                "I could hang a hammock right here, and nobody'd bother me.",
                "The orcs kept their word about this land. So do we.",
            },
            Scourge = {
                "Our own lands. The living keep their distance, which suits me.",
                "Nobody's tried to bury me since breakfast.",
                "The guards nodded. I nodded back, and nothing fell off.",
            },
        },
    },
    Hostile = {
        Idle = {
            "Keep your voice down. This is their road.",
            "Enemy country. Every guard post is theirs.",
            "Their flags on every tower. Don't linger.",
            "If we're seen out here, it's a long run home.",
            "Their guards don't ask questions. Keep moving.",
            "Behind every hill could be one of their patrols.",
            "I don't like being this far from our own.",
            "Watch the tree line. They know this land better than we do.",
        },
        Greet = {
            "Hello. Quietly. We're a long way from friends.",
            "Glad to see you. It's lonely behind their lines.",
            "Well met. Watch your back out here.",
            "Good to meet one of ours on their roads.",
        },
        Alliance = {
            "Horde land. Their wolves are never far.",
            "One wrong turn and we're surrounded by grunts.",
            "That's a war drum. Tell me that isn't a war drum.",
        },
        Horde = {
            "Alliance land. Their guards are everywhere.",
            "Blue tabards on every road. Keep your head down.",
            "They ring a bell, and then the knights come. Listen for the bell.",
        },
        Races = {
            Human = {
                "I'd rather be in Elwynn. Anywhere in Elwynn.",
                "I know what they'd do to me here. I've seen us do it to them.",
                "Hood up, head down, and don't answer if they shout.",
            },
            Dwarf = {
                "Not a friendly forge for miles. I miss Ironforge already.",
                "I'm built for digging in, not for sneaking about.",
                "I've got enough powder for one good argument.",
            },
            NightElf = {
                "These woods don't know me. I don't like it.",
                "I will stay where the shade is, until we're past their towers.",
                "They have cut down everything I could have hidden behind.",
            },
            Gnome = {
                "I'm small enough to hide. That's my plan if it goes wrong.",
                "They'd have to notice me first. I'm counting on that.",
                "I've got a smoke bomb in each pocket, and I'm not sure which are which.",
            },
            Orc = {
                "Behind enemy lines. Like the old days.",
                "I'll go quietly. I've learned how. I just don't enjoy it.",
                "They hear an orc is coming and bar every door. Good.",
            },
            Tauren = {
                "This ground does not know my hooves. Let us be careful.",
                "I'm not made for hiding. Let us find a large tree.",
                "They fear what they see of me. I wish they would ask first.",
            },
            Troll = {
                "Stay low. Move fast. The old jungle ways.",
                "I can hear their boots before they've laced them.",
                "If they spot us, mon, don't run in a straight line.",
            },
            Scourge = {
                "They'd love another excuse to burn me. Let's not give them one.",
                "If anyone asks, I'm a very thin merchant.",
                "I could lie down and play dead. I'm good at it.",
            },
        },
        Classes = {
            ROGUE = {
                "Their lands, my shadows. I'll manage.",
                "That guard looks left, then right, then yawns. I go on the yawn.",
                "I've been behind him since the bridge, and he hasn't noticed.",
            },
            HUNTER = {
                "I'll keep my pet close. Their guards hate them.",
                "Broken twigs, fresh prints. Six of them, and they're ahead of us.",
                "I'll take the high ground. I want to see them before they see me.",
            },
        },
    },
    Contested = {
        Idle = {
            "Both sides claim these roads. Keep your eyes open.",
            "Contested land. Could be friend or foe over the next hill.",
            "No one owns this place for long.",
            "The fighting never quite stops round here.",
            "Watch the roads. Patrols from both sides use them.",
            "Every few weeks the lines shift.",
            "Plenty of graves out here. Most of them fresh.",
            "If you see a banner, check whose it is before you wave.",
        },
        Greet = {
            "Hello. Glad you're one of ours.",
            "Well met. Seen any of them about?",
            "Good to meet a friend on these roads.",
            "Hello there. Keeping an eye out?",
        },
        Alliance = {
            "The Horde wants this land as much as we do.",
            "Our outposts out here could use more swords.",
            "We lost a good camp out here last month. I want it back.",
        },
        Horde = {
            "The Alliance holds a few towns round here. Not for long.",
            "Our camps out here need every blade they can get.",
            "That's an Alliance cart track, and it's fresh.",
        },
        Races = {
            Human = {
                "Lordaeron's old roads run through land like this. Too many graves.",
                "My cousin's regiment marched out this way. We still set a place for him.",
                "I've fought over this hill before. It wasn't worth it then, either.",
            },
            Dwarf = {
                "Disputed ground. My grandfather would've dug a trench by now.",
                "I've got my back to a rock and my eye on the road.",
                "Nobody's built anything here that'll last. That tells you enough.",
            },
            Orc = {
                "Land worth fighting for is land worth holding.",
                "I see their scouts. They see me. Nobody's moved yet.",
                "A fair fight on open ground. I've asked for worse.",
            },
            Tauren = {
                "When the fighting ends, the grass will grow back.",
                "Two peoples bleed on this ground, and it drinks from both.",
                "I would rather share this land than win it. I'll still fight for it.",
            },
        },
    },
    Sanctuary = {
        Idle = {
            "Neutral town. Keep your weapons sheathed.",
            "Goblin guards. Start trouble and they'll end it.",
            "Everyone trades here. Even them.",
            "Money talks louder than flags round here.",
            "The goblins don't care whose side you're on. Just your coin.",
            "Mind your purse. Every merchant here bites.",
            "Peace, of a sort. Paid for in gold.",
            "Strange to see both sides in one market.",
        },
        Greet = {
            "Hello. Busy little town, isn't it?",
            "Well met. Buying or selling?",
            "Hello, friend. Watch the prices here.",
            "Good to see you. Mind the guards.",
        },
        Races = {
            Gnome = {
                "Goblins. They'd sell their own mothers. With interest.",
                "That contraption in the window's held together with glue. I can tell.",
                "Goblin engineering. Stand on this side of me, please.",
            },
            Dwarf = {
                "Goblin prices. I've seen fairer deals from a troll.",
                "They water the ale and call it a local recipe.",
                "I haggled for an hour, and I think I still lost.",
            },
        },
        Classes = {
            ROGUE = {
                "Plenty of pockets in a town like this. Not that I'd look.",
                "Goblins notice when a purse goes missing. Everybody else here is fair game.",
                "I've seen four people pretending not to work for somebody.",
            },
        },
    },
}
