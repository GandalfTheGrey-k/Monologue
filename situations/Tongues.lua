--[[
    Monologue Data Module: your race's own tongue
    PURE DATA TABLE. Loaded after situations/Roles.lua. Follow docs/VOICE_GUIDE.md.

    Dwarves know Dwarvish, Gnomes Gnomish, Night Elves Darnassian, the Forsaken Gutterspeak,
    Tauren Taurahe, Trolls Zandali. Humans and Orcs know only their faction's language, so
    they have no tongue of their own. Engine:MyTongue reads it from the game, so a race this
    file doesn't name still speaks its own; it uses the Any lines.

    Lines in your tongue are said only where your own race can read them: greeting someone of
    your race, idle asides with kin about, answering a stranger who spoke it. Everyone else
    sees the game's garble. My Voice > Your tongue (/mono tongue): Off, Kin only (default),
    or Sometimes (also the odd aside in public and the odd battle cry).

      Tongues[raceFile] = {
          Aside   idle chatter you'd only say in your own tongue: gossip about the other
                  races, home, family
          Greet   greeting one of your own ({target} = them)
          Reply   answering a stranger who spoke your tongue ({target} = them)
      }
      Tongues.Any       the same, for a race with a tongue and no lines of its own
      TongueHeard[language]   a remark on hearing a tongue you don't know, in your usual
                              speech. Any is for the rest ({language} = its name).

    No accent is put on a line in your tongue: the accent is how you sound in Common.
    WoW Forever canon only: Classic Azeroth, Thrall, Cairne, Magni, Tyrande, Sylvanas,
    Vol'jin and Mekkatorque lead. No Outland, no Northrend.
--]]

local Data = MonologueEngine.Data

Data.Tongues = {
    Dwarf = {
        Aside = {
            "Don't tell the elves, but their wine tastes like grape juice.",
            "Between us, the gnomes still owe me for that last repair.",
            "Humans build in wood. Wood. Then they wonder why it burns.",
            "My uncle would have words about this ale.",
            "I miss the forges. Proper heat, proper noise.",
            "Keep your voice down. The tall folk think we're plotting.",
            "That one's beard is a disgrace. Don't look.",
            "Mother's still waiting on a letter from me. She'll keep waiting.",
            "I'd give a gold piece for a mug of Ironforge stout right now.",
            "The Dark Irons are still down in Blackrock. We never forget it.",
            "Nobody else here knows good stone from bad.",
            "Magni's halls would never be this quiet.",
        },
        Greet = {
            "Well met, {target}. Good to hear the old tongue.",
            "{target}! A proper beard at last.",
            "Stone and steel, {target}. How's the clan?",
            "Ah, kin. Sit, {target}. The tall folk can wait.",
            "Good to see a dwarven face out here, {target}.",
            "How are the mines treating your family, {target}?",
            "Khaz Modan's own. Well met, {target}.",
            "Finally, someone who speaks properly. Hail, {target}.",
        },
        Reply = {
            "You speak it well, {target}. Where's your clan from?",
            "That's the old tongue. Good to hear it.",
            "Aye, I heard you. Ironforge, is it?",
            "Not many out here speak it. Well met.",
            "You'll get no argument from me on that.",
            "Spoken like true kin.",
            "Couldn't have said it better myself.",
            "Say that again, slower. My ears are full of road dust.",
        },
    },

    Gnome = {
        Aside = {
            "Between us, dwarven plumbing is very old-fashioned.",
            "I could fix that, but nobody asked.",
            "Gnomeregan had better lighting than this whole city.",
            "The humans keep calling my tools toys. Fine. Toys that work.",
            "I've got three blueprints in my pack. Don't tell anyone.",
            "Mekkatorque would have this sorted in an afternoon.",
            "I still dream about the old workshop. Then I wake up in a tent.",
            "Tall people never look down. It's very useful.",
            "That gear on their door is upside down. It's driving me mad.",
            "Someone has to say it. Troggs ruin everything.",
            "If the dwarves ask, the explosion was an accident.",
            "I calculated the odds. We're fine. Mostly.",
        },
        Greet = {
            "Hello, {target}. A sensible height, finally.",
            "Ah, a fellow tinkerer. How are things, {target}?",
            "Good to hear proper Gnomish, {target}.",
            "{target}! Any news from the workshops?",
            "Greetings, {target}. Still building things?",
            "Well met. Short folk stick together, {target}.",
            "Oh, kin. Have you eaten, {target}? Tinkering on an empty stomach is dangerous.",
            "Gnomeregan sends its best, {target}. What's left of it, anyway.",
        },
        Reply = {
            "Oh, you speak Gnomish. Lovely.",
            "Yes, I followed that. Mostly.",
            "Nobody else here caught that.",
            "Exactly what I was thinking.",
            "Agreed, though I'd add a second gear.",
            "Nice to hear it spoken out here.",
            "Quite right. Keep it between us.",
            "Say it again. I want to remember that one.",
        },
    },

    NightElf = {
        Aside = {
            "These short-lived races rush everything.",
            "I miss the quiet of Teldrassil.",
            "The humans cut trees as if they'll grow back by morning.",
            "Elune watches, even here. Remember that.",
            "The dwarves dig too deep. They always have.",
            "Our Sentinels would never keep watch this loosely.",
            "The forest remembers. People don't.",
            "I've seen cities like this rise and fall before.",
            "Tyrande would not approve of this company.",
            "Keep your bow close. The young races are restless.",
            "The druids still sleep in the Dream. I wonder what they see.",
            "Ten thousand years, and the world still hasn't learned.",
        },
        Greet = {
            "Ishnu-alah, {target}. Elune's light on you.",
            "Well met, {target}. The forest misses you.",
            "Ishnu-alah. It's good to hear our tongue, {target}.",
            "Elune be with you, {target}.",
            "{target}. Far from Darnassus, but still kin.",
            "Peace, {target}. Rest a while.",
            "Good to see you, {target}. These lands are loud.",
            "Well met, kin. How fares Teldrassil, {target}?",
        },
        Reply = {
            "You speak it well. Elune keeps you.",
            "Yes. I heard you, and I agree.",
            "Our tongue sounds strange out here.",
            "Ishnu-alah. Few speak it so far from home.",
            "Spoken like a Sentinel.",
            "Wise words. The others wouldn't understand.",
            "I'd hoped someone here would say it.",
            "Patience. They'll learn, eventually.",
        },
    },

    Scourge = {
        Aside = {
            "The living smell worse than we do. Don't tell them.",
            "The orcs still flinch when I walk past. I enjoy it.",
            "The Dark Lady has plans. Trust in that.",
            "I don't miss the Lich King's voice in my head.",
            "I had a family once, in Lordaeron. I don't remember their faces.",
            "The tauren keep offering me soup. I can't taste it.",
            "Between us, the apothecaries scare me too.",
            "The living waste so much time sleeping.",
            "I still reach for a pulse that isn't there.",
            "The Scarlet zealots would burn us all. Let them try.",
            "Undercity's sewers feel like home now. That's the sad part.",
            "Free will. Never take it for granted.",
        },
        Greet = {
            "Ah, another of the free. Hello, {target}.",
            "Still in one piece, {target}? Mostly?",
            "Hail, {target}. The Dark Lady watches over us.",
            "{target}. Good to talk with someone who understands.",
            "Walking still, {target}. Good.",
            "Victory for Sylvanas, {target}.",
            "Hello, {target}. The living stare at me less when you're around.",
            "Welcome, kin. Lost any fingers lately, {target}?",
        },
        Reply = {
            "Gutterspeak. Music to rotting ears.",
            "I hear you. They don't, and that's the point.",
            "Agreed. The living wouldn't understand.",
            "Well said. Quietly, though.",
            "Yes. The Dark Lady would approve.",
            "You've a good voice, for a corpse.",
            "Free will shows in how you talk.",
            "Exactly. Keep it between the dead.",
        },
    },

    Tauren = {
        Aside = {
            "The orcs are good friends, but they eat too fast.",
            "I miss the wind across Mulgore.",
            "The Earth Mother hears us, even this far away.",
            "The trolls dance well. I'd never tell them.",
            "The Forsaken worry me. Cairne trusts them. I try to.",
            "My mother would scold me for sleeping on stone.",
            "These cities have no sky.",
            "The centaur still raid the plains. One day we'll stop them.",
            "Thunder Bluff's lifts are the only machines I trust.",
            "The kodo here look thin. Someone isn't feeding them right.",
            "The young ones in my village would love to see this.",
            "Patience. The land teaches it, if you listen.",
        },
        Greet = {
            "Earth Mother guide you, {target}.",
            "Well met, {target}. Good to hear our tongue.",
            "Peace, {target}. The plains miss you.",
            "Ah, kin. Sit with me, {target}.",
            "How is your tribe, {target}?",
            "Walk with the Earth Mother, {target}.",
            "{target}. A tauren face out here is a gift.",
            "Greetings, {target}. Mulgore sends its strength.",
        },
        Reply = {
            "Our tongue. It sounds like home.",
            "I hear you, friend. The others don't.",
            "Wise. The elders would agree.",
            "Yes. Spoken like the plains.",
            "Few speak Taurahe so far from Mulgore.",
            "Well said. I'll remember it.",
            "The Earth Mother heard that too.",
            "Patient words. Good.",
        },
    },

    Troll = {
        Aside = {
            "The orcs think they run everything. Let them.",
            "I miss the Echo Isles. The sand, the sea.",
            "Vol'jin keeps us together. Don't forget it.",
            "The loa are watching. They always are.",
            "Zalazane's still out there. I haven't forgotten.",
            "Tauren are good people. Slow, but good.",
            "The Forsaken smell like old graves. Don't say I said it.",
            "Our people had empires once. Big ones.",
            "Gurubashi, Amani, Darkspear. Only one of them is any good.",
            "The voodoo keeps me sharp. Don't tell the shaman.",
            "Thrall gave us a home. We owe him.",
            "The spirits are close here. I can feel them.",
        },
        Greet = {
            "Darkspear, {target}. Stay sharp.",
            "Hey, {target}. The loa sent you my way.",
            "Good to see a Darkspear face, {target}.",
            "{target}. How's the family on the islands?",
            "Ah, kin. Sit down, {target}. Rest your feet.",
            "Peace, {target}. The spirits are kind today.",
            "Greetings, {target}. Vol'jin's people are everywhere now.",
            "Strong blood, {target}. Good to see you.",
        },
        Reply = {
            "Ha. You speak it like a Darkspear.",
            "Yes. The others didn't catch that.",
            "True words. The loa agree.",
            "Good to hear it out here.",
            "I heard. Don't worry, I'll keep it quiet.",
            "Exactly right.",
            "The old tongue never gets old.",
            "Smart. Keep talking like that.",
        },
    },

    Skyborne = {
        Aside = {
            "The ground folk never look up. It's a shame.",
            "I miss the wind off Zephras Isle.",
            "These cities are so low. I feel buried.",
            "The winds here are heavy. Nothing like home.",
            "Don't tell anyone, but I still don't trust stairs.",
            "Our elders warned us about the ground. They weren't wrong.",
            "I keep listening for the wind. It's too quiet down here.",
            "Sometimes I forget I can't just step off a cliff.",
            "The others think we're aloof. We're just listening.",
            "Home is a long way up.",
            "Fair skies are rare down here.",
            "I'll never get used to the smell of the ground.",
        },
        Greet = {
            "Fair winds, {target}.",
            "Skies be kind, {target}. Good to hear our tongue.",
            "Ah, kin from the isle. Well met, {target}.",
            "{target}. The wind brought you, I think.",
            "Hello, {target}. The ground hasn't worn you down, I see.",
            "Kindred. It's been too long, {target}.",
            "Well met on the wind, {target}.",
            "Good to see you, {target}. Zephras Isle feels closer now.",
        },
        Reply = {
            "Our tongue. Like a breeze from home.",
            "I heard you. The ground folk didn't.",
            "Well said, kindred.",
            "Yes. The winds agree.",
            "Few down here speak it. Thank you.",
            "Spoken like someone from the isle.",
            "Wise. I'll carry that with me.",
            "Quietly, though. Not everyone needs to know.",
        },
    },

    Any = {
        Aside = {
            "Between us, I don't trust half the people here.",
            "It's nice to talk without being overheard.",
            "I miss home more than I say.",
            "They can't understand a word of this. Good.",
            "Keep it quiet. Not everyone needs to know.",
            "Our people would laugh at this place.",
            "I still think in our tongue.",
            "Some things only sound right in our own words.",
        },
        Greet = {
            "Good to hear our tongue, {target}.",
            "Well met, kin.",
            "Ah, {target}. One of ours.",
            "Hello, {target}. It's been too long.",
            "Kin, out here? Good to see you.",
            "Greetings, {target}. How's home?",
        },
        Reply = {
            "I heard you. Well said.",
            "Our tongue, out here. Good.",
            "Yes. Agreed.",
            "Few speak it here.",
            "Quietly. They don't need to know.",
            "Spoken like kin.",
        },
    },
}

-- Said in your usual speech, on hearing a tongue you don't know
Data.TongueHeard = {
    Dwarvish = {
        "Dwarvish. Sounds like someone's arguing over ale.",
        "That's Dwarvish. I only know the swear words.",
        "Dwarves. Probably complaining about the beer.",
        "I'd love to know what that dwarf just said.",
        "All that Dwarvish sounds like rocks in a barrel.",
        "Someone's speaking Dwarvish. Loudly, of course.",
    },
    Gnomish = {
        "Gnomish. Fast and full of numbers.",
        "That's Gnomish. I caught one word. Maybe.",
        "Gnomes. Planning something with gears, I bet.",
        "I'd swear that gnome just insulted my boots.",
        "Someone's speaking Gnomish. It sounds like a clock.",
        "Was that Gnomish, or a teakettle?",
    },
    Darnassian = {
        "Darnassian. Lovely to hear, impossible to follow.",
        "That's Darnassian. Very old, very slow.",
        "Night elves, talking about us, I'm sure.",
        "I'd give a silver to know what that elf said.",
        "Someone's speaking Darnassian. Beautiful, if you like riddles.",
        "It always sounds like a song I don't know.",
    },
    Gutterspeak = {
        "Gutterspeak. That's the Forsaken.",
        "That's Gutterspeak. Sounds like a cough with words in it.",
        "The dead are gossiping again.",
        "I don't want to know what they just said.",
        "Someone's speaking Gutterspeak. Hold your nose.",
        "Gutterspeak always makes my skin crawl.",
    },
    Taurahe = {
        "Taurahe. Deep and slow, like thunder.",
        "That's Taurahe. Even the whispers are loud.",
        "Tauren talk. Calm, as always.",
        "I'd love to know what the tauren just said.",
        "Someone's speaking Taurahe. Like distant drums.",
        "Taurahe always sounds like a prayer.",
    },
    Troll = {
        "Troll tongue. Fast and sharp.",
        "That's Zandali. I wouldn't argue with whoever said it.",
        "Trolls. Laughing at something, or someone.",
        "I'd love to know what that troll found so funny.",
        "Someone's speaking Zandali. Keep a hand on your purse.",
        "Zandali always sounds like a curse.",
    },
    Orcish = {
        "Orcish. Close. Hands on weapons.",
        "That's Orcish. The Horde's nearby.",
        "Orcs. I'd know that growl anywhere.",
        "Someone's speaking Orcish. Stay sharp.",
        "Orcish, this close? Watch the road.",
        "I don't speak Orcish, but I know a threat when I hear one.",
    },
    Common = {
        "Common. The Alliance is close.",
        "That's Common. Humans, or their friends.",
        "Alliance talk. Watch yourself.",
        "Someone's speaking Common. Keep your eyes open.",
        "Common, this close? Keep your weapon ready.",
        "I don't speak Common, but I know a boast when I hear one.",
    },
    Any = {
        "That's {language}. I don't know a word of it.",
        "Haven't heard {language} in a while.",
        "Someone's speaking {language}. I wish I understood.",
        "I'd love to know what they just said in {language}.",
        "Strange how {language} sounds out here.",
        "No idea what that was. Something in {language}.",
    },
}
