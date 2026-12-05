--[[
    Monologue Data Module: Guild Pack - Clan Battlehammer
    PURE DATA TABLE. An all-Dwarf guild; lines are written in a Dwarf's voice and the Dwarf
    accent still runs over them when spoken.

    Matching: the engine loads this pack when GetGuildInfo("player") reports a guild named
    "Clan Battlehammer" (case, spaces and punctuation are ignored). It is merged above the
    Growth Arc persona and below the character profile into ActiveProfile.Guild.

    Greetings: when you target a friendly guildmate, the engine greets them from
    rankGreetings, indexed by THEIR guild rank index (0 = Guild Leader), or occasionally
    from mottos. Ranks without an entry fall back to the active GuildGreetings.Standard.
    Lines may use {target} (the guildmate), {rank} (your own rank) and {zone}.
--]]

MonologueEngine.Data.Guilds["ClanBattlehammer"] = {
    guildName = "Clan Battlehammer",
    rankGreetings = {
        [0] = { -- Guild Leader
            "Hail, Clan Chief! Just point me at trouble!",
            "Chief on the field! Battlehammer stands taller fer it!",
            "Chief! The clan's ready when ye are.",
            "Lead on, Chief. We'll follow.",
            "Hammers up fer the Chief.",
            "Good ta see ye, Chief. Orders?",
        },
        [1] = { -- Officer
            "Salute, Captain! The clan's in good hands.",
            "Officer on deck! Keep the lads in line!",
            "Captain. Good ta have ye about.",
            "Ready fer orders, Captain.",
            "Captain! The lads have been askin' fer ye.",
            "Well met, Captain. Keep us honest.",
        },
        [2] = { -- Veteran
            "Hail, Hammerguard! Still swingin', eh?",
            "Well met, veteran. Ye've earned yer seat at the table.",
            "Hammerguard! Good ta see an old face.",
            "Ye still hit like a landslide, I hope.",
            "There's a seasoned hammer. Welcome.",
            "Stories ta tell, Hammerguard?",
        },
        [3] = { -- Member
            "Well met, clanmate! Hammer up!",
            "Aye, clanmate! Good ta see ye!",
            "Clanmate! Grab an ale.",
            "Good, another Battlehammer about.",
            "There's family. Well met.",
            "Hammer and heart, clanmate.",
        },
        [4] = { -- Initiate
            "Stand tall, lad! Ye'll make a fine hammer yet!",
            "Fresh from the forge, are ye? Welcome ta the clan!",
            "New blood! Keep yer head down and yer hammer up.",
            "Welcome, lad. Stick close.",
            "Ye'll learn fast with this lot.",
            "Fresh hammer. Good. We need ye.",
        },
    },
    mottos = {
        "Hammer down, hearts firm!",
        "Battlehammer stands!",
        "Strike true, stand tall!",
    },
}
