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
        },
        Horde = {
            "Horde country. The Warchief's peace holds here.",
            "No Alliance scouts this deep. Not alive, anyway.",
        },
        Races = {
            Human = { "Farms, fields, a road home. This is what we fight for." },
            Dwarf = { "Not as good as a mountain under me, but it'll do." },
            NightElf = { "The trees here know us. That's a comfort." },
            Gnome = { "Friendly ground. Nobody's trying to irradiate it, which is nice." },
            Orc = { "Land we earned. Nobody gave it to us." },
            Tauren = { "The earth mother is at peace here." },
            Troll = { "Plenty of room to stretch. Nobody chasing us off this time." },
            Scourge = { "Our own lands. The living keep their distance, which suits me." },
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
        },
        Horde = {
            "Alliance land. Their guards are everywhere.",
            "Blue tabards on every road. Keep your head down.",
        },
        Races = {
            Human = { "I'd rather be in Elwynn. Anywhere in Elwynn." },
            Dwarf = { "Not a friendly forge for miles. I miss Ironforge already." },
            NightElf = { "These woods don't know me. I don't like it." },
            Gnome = { "I'm small enough to hide. That's my plan if it goes wrong." },
            Orc = { "Behind enemy lines. Like the old days." },
            Tauren = { "This ground does not know my hooves. Let us be careful." },
            Troll = { "Stay low. Move fast. The old jungle ways." },
            Scourge = { "They'd love another excuse to burn me. Let's not give them one." },
        },
        Classes = {
            ROGUE = { "Their lands, my shadows. I'll manage." },
            HUNTER = { "I'll keep my pet close. Their guards hate them." },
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
        },
        Horde = {
            "The Alliance holds a few towns round here. Not for long.",
            "Our camps out here need every blade they can get.",
        },
        Races = {
            Human = { "Lordaeron's old roads run through land like this. Too many graves." },
            Dwarf = { "Disputed ground. My grandfather would've dug a trench by now." },
            Orc = { "Land worth fighting for is land worth holding." },
            Tauren = { "When the fighting ends, the grass will grow back." },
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
            Gnome = { "Goblins. They'd sell their own mothers. With interest." },
            Dwarf = { "Goblin prices. I've seen fairer deals from a troll." },
        },
        Classes = {
            ROGUE = { "Plenty of pockets in a town like this. Not that I'd look." },
        },
    },
}
