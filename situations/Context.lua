--[[
    Monologue Data Module: lines for where you are and when
    PURE DATA TABLE. Loaded after situations/Taunts.lua. Follow docs/VOICE_GUIDE.md.

    The moment (Engine:Context, /mono context) is read from the game: the time of day by the
    server clock (Morning 5-11, Day 11-17, Evening 17-21, Night 21-5), the place (Dungeon,
    Inn, City, Town, Indoors, Wilds), mounted, swimming, a campfire nearby.

      MomentWords   phrases that tie a line to a moment. Any line, in any pool (character
                    sheets too), that uses one is held back when the moment doesn't fit:
                      night     "quiet tonight", "this late"           Evening or Night
                      late      "till morning", "wake me at dawn"      Evening or Night
                      evening   "Evening, ..." at the start            Evening or Night
                      nightsky  "stars are out", "moon's bright"       Evening or Night, outdoors
                      morning   "Morning, ..." at the start            Morning
                      daytime   "Good day, ..." at the start           Morning or Day
                      sky       "smell the rain", "good weather"       outdoors
                      outhere   "out here"                             the wilds, a town, a cave
                      inhere    "in here"                              indoors or an inn
                      fire      "by the fire", "share the fire"        an inn or a campfire
                      innhere   "this innkeeper"                       an inn
                      innaway   "who's at the inn", "a warm inn"       anywhere but an inn
                    Patterns are Lua patterns over the lowercased line. Stories, dungeon,
                    boss and zone lines are left alone (they were written for where they're said).
                    Dialect variants and oaths are checked too: a Human's "hello" isn't
                    swapped to "good day" at night (Monologue_Translator.lua).
      TownSubzones  towns that aren't capitals: Booty Bay, Gadgetzan, Goldshire... Resting in
                    one counts as an inn only indoors or in a subzone named "... Inn"/"Tavern".
      InnSubzones   capital inns by subzone (also any subzone with "Inn" or "Tavern" in it)
      TimeLines     [Morning|Day|Evening|Night] = { Greet, Idle }
      PlaceLines    [Wilds|Indoors|Town|City|Inn|Dungeon|Raid|Mounted] = { Greet, Idle }
      GreetMemory   First (never met), Again (a few hours ago), Days (3+ days), Ages (30+ days)
      GreetFight    the Greet button pressed mid-fight
    Also adds Morning, Evening, Town, Wilds, Indoors and Mounted to Taunts.Friendly.Context
    (the Taunt button) and Taunts.Warm.Context (Say Something to a friend).
--]]

local Data = MonologueEngine.Data

Data.MomentWords = {
    night = { "quiet night", "quiet tonight", "lovely night", "night's peaceful", "night is quiet",
        "see you safe tonight", "far away tonight", "strange tonight", "%f[%a]this late%f[%A]", "at this hour", "night's when" },
    late = { "till morning", "until morning", "till dawn", "wake me at dawn", "wake me for breakfast" },
    evening = { "^evening", "^good evening", "^g'evening" },
    nightsky = { "stars are out", "stars out", "the stars look", "look at those stars", "moon's out",
        "moon is out", "moon's bright", "moon is bright", "moonlight's enough" },
    morning = { "^morning", "^good morning", "^mornin'", "morning dew", "morning's work" },
    daytime = { "^good day$", "^good day[,!%.]", "good day to you", "^g'day" },
    sky = { "smell the rain", "smells like rain", "rain's coming", "rain by dusk", "rain again",
        "good weather", "no walls out here", "just sky", "the sky's restless", "sky's turning", "sun's high", "morning dew" },
    outhere = { "%f[%a]out here%f[%A]" },
    inhere = { "%f[%a]in here%f[%A]" },
    fire = { "by the fire", "share the fire", "the fire is warm", "room at the fire", "welcome to the fire",
        "stoke the fire", "at a campfire", "the hearth's warm" },
    innhere = { "this innkeeper", "innkeeper's been warned", "find the innkeeper", "the inn's cook" },
    innaway = { "smell of a warm inn", "an inn close by", "the inn's waiting", "inn's lively",
        "who's at the inn", "race you to the inn", "find the inn%f[%A]" },
}

Data.TownSubzones = {}
for _, name in ipairs({
    -- Ports and neutral towns
    "Booty Bay", "Gadgetzan", "Ratchet", "Everlook", "Theramore Isle", "Light's Hope Chapel",
    "Cenarion Hold", "Thorium Point", "Steamwheedle Port", "Marshal's Refuge", "Mudsprocket",
    -- Alliance
    "Goldshire", "Lakeshire", "Darkshire", "Sentinel Hill", "Southshore", "Menethil Harbor",
    "Thelsamar", "Kharanos", "Aerie Peak", "Refuge Pointe", "Nethergarde Keep", "Morgan's Vigil",
    "Chillwind Camp", "Auberdine", "Astranaar", "Dolanaar", "Nijel's Point", "Feathermoon Stronghold",
    "Talonbranch Glade", "Stonetalon Peak", "Thalanaar",
    -- Horde
    "Razor Hill", "Bloodhoof Village", "The Crossroads", "Camp Taurajo", "Brill", "The Sepulcher",
    "Tarren Mill", "Hammerfall", "Kargath", "Stonard", "Grom'gol Base Camp", "Revantusk Village",
    "Splintertree Post", "Sun Rock Retreat", "Freewind Post", "Shadowprey Village", "Camp Mojache",
    "Bloodvenom Post", "Valormok", "Brackenwall Village", "Flame Crest",
}) do Data.TownSubzones[name] = true end

Data.InnSubzones = {
    ["The Gilded Rose"] = true, ["Pig and Whistle Tavern"] = true, ["The Stonefire Tavern"] = true,
    ["Stonefire Tavern"] = true, ["The Salty Sailor Tavern"] = true, ["Lion's Pride Inn"] = true,
}

Data.TimeLines = {
    Morning = {
        Greet = {
            "Morning, {target}. Sleep well?",
            "Up early, {target}? Me too.",
            "Good morning. The day's still clean.",
            "You're up with the birds, {target}.",
            "Morning. Don't talk to me till I've eaten.",
            "Early start. Good to see a face I know.",
            "Ah, {target}. Bright and early.",
            "Morning. Kettle's on, if you want some.",
        },
        Idle = {
            "Morning air. Best part of the day.",
            "Morning dew on everything. My boots are soaked.",
            "Still yawning. Give me a minute.",
            "Breakfast would be nice. Any kind.",
            "Early light makes everything look kinder.",
            "First job of the day. Let's make it a good one.",
            "My back always knows when it's morning.",
            "Fresh start. I'll take it.",
            "Nothing hurts yet. Give it an hour.",
            "Somebody's cooking bacon somewhere. Cruel.",
            "Whole day ahead. Plenty can go wrong.",
            "The birds are louder than I'd like.",
        },
    },
    Day = {
        Greet = {
            "Afternoon, {target}.",
            "A good day for it, {target}. Hello.",
            "Hot one today. Hello, {target}.",
            "Ah, {target}. Busy day?",
            "Hello. Halfway through the day already.",
            "There you are, {target}. Long day so far?",
            "Well met, {target}. Fine day for it.",
            "Hello, {target}. Eaten yet?",
        },
        Idle = {
            "Half the day gone already.",
            "Sun's high. Need a drink.",
            "Is it lunch yet? Feels like lunch.",
            "Long day. Longer still to go.",
            "Good light for walking. Let's use it.",
            "Midday. Everyone else is having a nap.",
            "Plenty of daylight left.",
            "Could do with some shade.",
            "Middle of the day and nothing's on fire. Promising.",
            "Somewhere, someone's having a quiet afternoon. Not me.",
            "My stomach says it's past noon.",
            "Warm enough to make you lazy.",
        },
    },
    Evening = {
        Greet = {
            "Evening, {target}. Long day?",
            "Good evening. You look like you earned your supper.",
            "Ah, {target}. Day's nearly done.",
            "Evening. Heading in for the night?",
            "Hello, {target}. Light's going fast.",
            "There's a friendly face at the end of the day.",
            "Evening, {target}. Busy one?",
            "Hello. Supper soon, I hope.",
        },
        Idle = {
            "Light's going. Best hurry.",
            "Evening already. Where did the day go?",
            "Supper soon. I can almost taste it.",
            "My feet are done for the day. The rest of me isn't.",
            "Long shadows. Watch your step.",
            "One more job, then a chair.",
            "Day's nearly over. Not bad, all told.",
            "The air's cooling off.",
            "Evenings are best for walking. Cooler.",
            "Lamps going on somewhere. Somewhere warm.",
            "Not long till dark.",
            "Sky's turning orange. Pretty, that.",
        },
    },
    Night = {
        Greet = {
            "Out late, {target}?",
            "Evening, {target}. Or is it morning by now?",
            "Can't sleep either?",
            "Quiet night. Good to see you, {target}.",
            "Hello. Careful on the roads this late.",
            "Ah, {target}. Night owl, are you?",
            "Late for a walk, {target}.",
            "Hello. Keep your voice down, folk are sleeping.",
        },
        Idle = {
            "Quiet night. I don't trust it.",
            "Stars are out. Lovely.",
            "Should be asleep. Aren't.",
            "Things move about at this hour. Stay sharp.",
            "Cold, this late.",
            "Everyone sensible is in bed.",
            "Dark enough to trip over your own feet.",
            "The moon's bright. Small mercies.",
            "Owls are busy tonight.",
            "Hard to tell a bush from a bandit in this light.",
            "I'll sleep when I'm dead. Or tomorrow.",
            "Night's long. Might as well be useful.",
        },
    },
}

Data.PlaceLines = {
    Wilds = {
        Greet = {
            "Didn't expect company out here, {target}.",
            "A friendly face. Rare out here.",
            "Hello, {target}. Lost, or on purpose?",
            "Well met. Watch yourself out here.",
            "Ah, {target}. Long way from anywhere.",
            "Hello. Anything nasty up ahead?",
            "Good to see someone who isn't trying to eat me.",
            "Hail, {target}. Safe travels.",
        },
        Idle = {
            "Nothing but wind and wildlife out here.",
            "Long walk. Nobody to talk to. Except you.",
            "Keep an eye on the treeline.",
            "Mind where you step. Things live in that grass.",
            "Fresh air. Too much of it, some days.",
            "Somewhere out there is a warm bed. Not here.",
            "Quiet out here. I like it, mostly.",
            "Tracks. Something big came through.",
            "Nobody's mapped half of this properly.",
            "Water, food, a fire later. That's the plan.",
            "Feels like the whole world's empty out here.",
            "Every bush is hiding something.",
        },
    },
    Indoors = {
        Greet = {
            "Hello, {target}. Mind your head in here.",
            "Didn't think I'd find anyone in here.",
            "Well met. Dark in here, isn't it?",
            "Ah, {target}. Exploring too?",
            "Hello. Watch your footing.",
            "Company. Good. This place gives me the creeps.",
            "Hello, {target}. Seen anything move in here?",
            "Hail. Stay close, the walls echo.",
        },
        Idle = {
            "Smells damp in here.",
            "Mind your head. Low ceiling.",
            "Every sound bounces round in here.",
            "I prefer a sky over my head.",
            "Something's dripping. Hope it's water.",
            "Can't see a thing past the next corner.",
            "Close walls. Short tempers.",
            "Who'd live in a place like this?",
            "My torch is the only friendly thing in here.",
            "Something moved in the corner. Probably nothing.",
            "Bit stuffy. Not complaining. Yet.",
            "We'll want the way out later. Remember it.",
        },
    },
    Town = {
        Greet = {
            "Hello, {target}. Nice to see a town again.",
            "Well met. Busy little place.",
            "Ah, {target}. Passing through?",
            "Hello. Found the inn yet?",
            "Hail, {target}. Good to be somewhere with walls.",
            "Always busy, this place. Hello, {target}.",
            "Hello, {target}. Anything worth buying?",
            "Good to see you. Need anything while we're here?",
        },
        Idle = {
            "Roof, walls, a merchant. Civilisation.",
            "Need to sell some of this junk.",
            "Smells like cooking. Good sign.",
            "Hear that? Somebody's haggling badly.",
            "Somebody here must have work going.",
            "Busy place. Mind your purse.",
            "Quick stop. Then back out.",
            "Every town has one drunk. Just one so far.",
            "Somebody here knows the road ahead. Worth asking.",
            "Good to hear voices that aren't growling.",
            "I'll fix my boots while we're here.",
            "Town guard looks bored. Good.",
        },
    },
    City = {
        Greet = {
            "Hello, {target}. Busy streets today.",
            "Well met. Nice to see someone I know in this crowd.",
            "Ah, {target}. Shopping?",
            "Hello. Mind the cart.",
            "Hail, {target}. City suits you.",
            "There you are. Lost you in the crowd for a moment.",
            "Hello, {target}. Bank, trainer or tavern?",
            "Good to see you. This place is a maze.",
        },
        Idle = {
            "So many people. So much noise.",
            "Mind your pockets in a crowd like this.",
            "Somebody just stepped on my foot. Again.",
            "Smells of bread, smoke and horse.",
            "Big walls. I sleep easier behind them.",
            "Need the bank. Then the trainer. Then a drink.",
            "Everyone's in a hurry here.",
            "The guards look at me like I'm trouble. Fair.",
            "Market's loud today.",
            "Too many stairs in this city.",
            "I always get lost in this place.",
            "Nice to walk without looking over my shoulder.",
        },
    },
    Inn = {
        Greet = {
            "Pull up a chair, {target}.",
            "Hello. The stew's decent. Mostly.",
            "Ah, {target}. Drink?",
            "Well met. Warm in here, isn't it?",
            "Hello, {target}. Rest your feet a while.",
            "There's a seat by me, {target}.",
            "Hello. Don't trust the fish.",
            "Good to see you. Sit down before you fall down.",
        },
        Idle = {
            "Warm fire, cold drink. That'll do.",
            "Somebody's singing. Badly.",
            "My boots are coming off. Sorry, everyone.",
            "One drink. Then sleep. Maybe two drinks.",
            "Benches are hard, but the roof doesn't leak.",
            "Quiet in here, for once.",
            "Somebody's telling the same story again.",
            "The cook's outdone themself. Or given up.",
        },
    },
    Dungeon = {
        Greet = {
            "Glad you're here, {target}. We'll need you.",
            "Hello, {target}. Ready for this?",
            "Good. Another pair of hands.",
            "Well met. Stay close in there.",
            "Ah, {target}. Bring plenty of bandages?",
            "Hello. Mind the traps.",
            "Hail, {target}. Let's get everyone out in one piece.",
            "There you are. We were about to start.",
        },
    },
    Raid = {
        Greet = {
            "Glad you made it, {target}. We need every one of us tonight.",
            "Hello, {target}. Got your potions?",
            "Good, {target}. That's one more we can count on.",
            "Well met. Listen for the calls and you'll be fine.",
            "There you are, {target}. Find your group and settle in.",
            "Evening, {target}. It's going to be a long one.",
            "Hail. Mind the fire, whatever happens.",
            "Hello, {target}. Hope you ate before you came.",
        },
        Idle = {
            "All of us together, and it still doesn't feel like enough.",
            "Check your repairs. We won't get a second walk back.",
            "Wait for the call. Nobody pulls early.",
            "Everyone remember the plan? Good. Remember it again.",
            "This place has killed better raids than ours.",
            "Buffs are fading. Somebody give us another round.",
            "I've counted the healers twice. We'll be fine.",
            "Long night ahead. Pace yourselves.",
            "Whoever's leading, I hope they've done this before.",
            "Quiet, everyone. Let them explain the next part.",
        },
    },
    Mounted = {
        Idle = {
            "Steady. Easy now.",
            "Good pace. Keep it up.",
            "My legs thank you, mount.",
            "Riding beats walking. Every time.",
            "Watch the potholes.",
            "Saddle's rubbing again.",
            "Ground's going by nicely.",
            "Easy. We're not racing anyone.",
            "Wind in my face. That's the stuff.",
            "Somewhere to be. Getting there.",
            "Duck. Branch.",
            "Few more miles. Then a rest for both of us.",
        },
    },
}

Data.GreetMemory = {
    First = {
        "Don't think we've met. Hello.",
        "New face. Well met, {target}.",
        "Hello, stranger. Or not for long, I hope.",
        "I don't know you yet. Hello all the same.",
        "Well met. I'm sure we'll cross paths again.",
        "Hello. Haven't seen you before, have I?",
        "First time we've met, I think. Hello, {target}.",
        "A new face. Pleased to meet you.",
        "Hail, {target}. Have we met? Doesn't matter.",
        "Hello there. Name's not important. Well, it is, but later.",
    },
    Again = {
        "Back so soon, {target}?",
        "You again. I'm glad.",
        "Didn't we just say goodbye?",
        "Hello again, {target}.",
        "Twice in one day. Lucky me.",
        "Miss me already, {target}?",
        "There you are again.",
        "Following me, {target}?",
        "We keep running into each other.",
        "Again? People will start to talk.",
    },
    Days = {
        "It's been a few days, {target}.",
        "There you are. Where've you been?",
        "Haven't seen you in days, {target}.",
        "Thought you'd wandered off for good.",
        "Ah, {target}. Been a while.",
        "Good to see you again. It's been days.",
        "Back from wherever you were, {target}?",
        "Was starting to wonder about you.",
        "Hello again. Keeping well?",
        "Days, {target}. Days. Where were you?",
    },
    Ages = {
        "It's been an age, {target}.",
        "Is that really you, {target}? It's been weeks.",
        "Look who it is. I'd nearly forgotten your face.",
        "Long time, {target}. Too long.",
        "Where have you been all this time?",
        "Weeks, {target}. Weeks. Good to see you.",
        "You've been gone so long I'd stopped looking.",
        "Back from the dead, {target}?",
        "Ha. Thought I'd never see you again.",
        "Good to see you. We've a lot to catch up on.",
    },
}

Data.GreetFight = {
    "Hello. Busy.",
    "Can't talk. Fighting.",
    "Hi, {target}. Bit occupied.",
    "Later, {target}. Kind of busy.",
    "Hello. Mind the swinging bits.",
    "Wave later. Fight now.",
    "Nice timing, {target}. Help?",
    "Hold that thought.",
}

-- New Friendly.Context (Taunt button) and Warm.Context (Say Something) keys
local taunts = Data.Taunts
if type(taunts) == "table" then
    local function add(group, key, lines)
        if type(taunts[group]) ~= "table" then return end
        local context = taunts[group].Context
        if type(context) ~= "table" then context = {}; taunts[group].Context = context end
        context[key] = context[key] or {}
        for _, line in ipairs(lines) do table.insert(context[key], line) end
    end
    add("Friendly", "Morning", {
        "You look like you slept in a hedge.",
        "Morning. Your hair's fighting the day already.",
        "Up early to be this slow? Impressive.",
        "Someone needs breakfast before they talk.",
        "You snore, you know. I heard it from my bedroll.",
        "Bright and early, and you're still the last one ready.",
        "Did you sleep in your armour again?",
        "Yawn once more and I'll leave you here.",
    })
    add("Friendly", "Evening", {
        "Long day? You look it.",
        "Keep up. I want supper before midnight.",
        "You've been grumpy since noon.",
        "You've earned a drink. Barely.",
        "Is that dirt or a tan?",
        "Still on your feet? I'm amazed.",
        "Tired already? It's not even dark.",
        "You eat more at supper than the rest of us put together.",
    })
    add("Friendly", "Town", {
        "Try not to start a fight with the guards.",
        "Don't buy anything shiny. You always do.",
        "Every merchant here sees you coming.",
        "Mind your manners. People can see us.",
        "Spending all your coin on junk again?",
        "Last time we came to a town, you got us thrown out.",
        "Walk like you belong here. No, not like that.",
        "Ask for directions. I dare you.",
    })
    add("Friendly", "Wilds", {
        "Lost again? Don't worry, I've got the map.",
        "Stop picking things up. Half of it bites.",
        "Is that you or a boar making that noise?",
        "You walk like you want every wolf to find us.",
        "That's not a path. That's a ditch.",
        "If you get eaten out here, I'm keeping your boots.",
        "Stop feeding the wildlife.",
        "We passed that rock already. Twice.",
    })
    add("Friendly", "Indoors", {
        "Duck. Too late.",
        "You're too loud for in here.",
        "Stop touching the walls. Who knows what's on them.",
        "If you sneeze in here, the roof comes down.",
        "Point that torch somewhere else.",
        "You'd get lost in a cupboard.",
        "Quiet. Something's listening.",
        "Mind the drip. Oh, you found it.",
    })
    add("Friendly", "Mounted", {
        "You ride like a sack of turnips.",
        "Your mount looks happier than you.",
        "Hold the reins. Both hands.",
        "Race you. Oh wait, you'd lose.",
        "Is that a mount or a very tired dog?",
        "Sit up straight. It's not a hammock.",
        "Your saddle squeaks. All the time.",
        "Try to stay in the saddle this time.",
    })
    add("Warm", "Morning", {
        "Good morning. Did you sleep at all?",
        "Fresh day. Let's do something good with it.",
        "You look rested. Good.",
        "Breakfast together? I'll share.",
        "Glad to start the day with you.",
        "Bright morning. Bright company.",
        "We've got the whole day ahead. Lovely.",
        "Here, have the first sip. You need it more.",
    })
    add("Warm", "Evening", {
        "Good day's work. Thank you for it.",
        "Supper's on me tonight.",
        "Glad we got through today together.",
        "Sit a while. The day's done.",
        "Long day, good company. Can't ask for more.",
        "The sky's lovely this evening.",
        "Let's find somewhere warm.",
        "Rest your feet. You've earned it.",
    })
    add("Warm", "Town", {
        "Let's find something warm to eat.",
        "Want to look round the market together?",
        "Need anything? I'll carry it.",
        "Nice to stop for a while with you.",
        "First round's mine. Don't argue.",
        "Good place to rest. Good company to rest with.",
        "Let's get your boots mended while we're here.",
        "Walls and a roof. And you. Perfect.",
    })
    add("Warm", "Wilds", {
        "Long road. Glad it's not just me on it.",
        "Stay close. I'll watch the left.",
        "Beautiful country, this. Better shared.",
        "We'll make camp soon. I'll do the fire.",
        "I'd get lost without you. Truly.",
        "Watch your step. I've got your back.",
        "Lovely and quiet. Just us and the birds.",
        "Have some water. You've been walking hours.",
    })
    add("Warm", "Indoors", {
        "Stay close. It's dark in here.",
        "Hold my arm if you like. Floor's uneven.",
        "I'll light the way.",
        "Nothing in here scares me with you around.",
        "Mind your head. I'd hate to see you hurt.",
        "We'll be back in the open soon.",
        "Follow me. I've got the torch.",
        "Glad I'm not doing this alone.",
    })
    add("Warm", "Mounted", {
        "Nice day for a ride.",
        "Ride beside me. It's better company.",
        "Your mount's lovely. Well looked after.",
        "Slow down. Let's enjoy it.",
        "Good to be off our feet together.",
        "Race you to the next hill? Gently.",
        "You ride well. Better than me.",
        "Wind in our faces. Just right.",
    })
end

---------------------------------------------------------------------------
-- More for the pools you hear most (the wilds, the time of day, greetings)
---------------------------------------------------------------------------
local function More(pool, lines)
    if type(pool) ~= "table" then return end
    for _, line in ipairs(lines) do table.insert(pool, line) end
end
local T, P, G = Data.TimeLines, Data.PlaceLines, Data.GreetMemory

More(T.Morning.Greet, {
    "Good morning. Did you eat?",
    "Rise and shine, {target}. Or just rise.",
    "Fresh as a daisy, you. Unlike me.",
    "Hail. Early bird, are we?",
})
More(T.Morning.Idle, {
    "Could murder a cup of something hot.",
    "Stiff as a board. Every morning, the same.",
    "Mist hasn't burned off yet.",
    "Woke up with a stone in my back.",
    "Day's barely started and I'm hungry.",
    "Best to get the hard work done early.",
    "Sun's barely up. Neither am I.",
    "Slept badly. Dreamt of kobolds.",
})
More(T.Day.Greet, {
    "Well met, {target}. Busy as ever?",
    "Ah, there you are. Lovely day for it.",
    "Good to see you. Keeping cool?",
    "Hail. Getting much done today?",
})
More(T.Day.Idle, {
    "Already sweating through my shirt.",
    "Could do with a cold drink and a long sit.",
    "Halfway through and nothing to show for it yet.",
    "The heat makes everyone slow.",
    "Long afternoon ahead.",
    "Bright enough to make your eyes water.",
    "Somebody's doing the washing. Lucky them.",
    "Should've packed more water.",
})
More(T.Evening.Greet, {
    "Ah, {target}. Done for the day?",
    "Good to see you before dark.",
    "Hail. Have you eaten yet?",
    "There you are. Long one, was it?",
})
More(T.Evening.Idle, {
    "Feet hurt. Belly's empty. Good day, then.",
    "Getting cold. Time for a fire. Soon.",
    "One more hour of light, maybe.",
    "The birds are settling down.",
    "Tired in the good way.",
    "Somewhere a stew's on. I can feel it.",
    "Best part of the day, the end of it.",
    "Shadows are getting long.",
})
More(T.Night.Greet, {
    "Up late too, {target}?",
    "Hail. Mind the dark.",
    "Ah, a friendly face. Rare at this hour.",
    "Couldn't sleep, {target}?",
})
More(T.Night.Idle, {
    "Every snapped twig sounds like an ambush.",
    "Lantern's running low.",
    "Should've found a bed hours ago.",
    "Yawning. Ignore me.",
    "Wolves howling somewhere. Far off, I hope.",
    "Too dark to read a map.",
    "The night's cold gets into your bones.",
    "Keep your voice down. Things are listening.",
})

More(P.Wilds.Greet, {
    "Ah, company. Thought I was the only fool out here.",
    "Well met, traveller. Road treating you kindly?",
    "Good to see a face that isn't snarling.",
    "Hail, {target}. Mind the wildlife.",
})
More(P.Wilds.Idle, {
    "My map says there's a path here. My map lies.",
    "Smells like wet earth and something dead.",
    "Need to refill my waterskin.",
    "Long way to the next town.",
    "Bootprints. Not ours.",
    "Plenty of game about. Supper won't be a problem.",
    "Mind the burrs. They get everywhere.",
    "Wind's picking up.",
})
More(P.Indoors.Greet, {
    "Ah, {target}. Didn't hear you come in.",
    "Careful. The floor's rotten in places.",
    "Well met. Brought a light?",
    "Good, company. It's too quiet in here.",
})
More(P.Indoors.Idle, {
    "Cobwebs. Lots of cobwebs.",
    "Air's stale. Nobody's been through in a while.",
    "Footsteps. Ours, I think.",
    "Can't tell if it's day or night in here.",
})
More(P.Town.Greet, {
    "Ah, {target}. Stopping for supplies?",
    "Well met. Staying the night?",
    "Good to see you somewhere safe for once.",
    "Hail. Heard any news in town?",
})
More(P.Town.Idle, {
    "Prices here are robbery. Polite robbery.",
    "The smith's busy. Good sign.",
    "Somebody's selling fish. I can smell it from here.",
    "Nice to sleep with a guard outside, for once.",
    "Mail to send. Coin to spend. Not much coin.",
    "Everyone here knows everyone. Except us.",
    "Quiet little place. Let's not change that.",
    "Need a new pack. This one's held together with string.",
})
More(P.City.Greet, {
    "Ah, {target}. Come to spend your coin?",
    "Well met. The crowds are mad today.",
    "Hail, {target}. Mind the pickpockets.",
    "Good to see you. Fancy a drink once we're done?",
})
More(P.City.Idle, {
    "A dozen shops and none sell what I need.",
    "The bells are ringing again.",
    "Bankers. Always smiling. Never trust it.",
    "Somebody's shouting about a lost purse.",
    "Fresh bread somewhere. My stomach noticed.",
    "So much stone. I miss grass.",
    "Every street looks the same in this place.",
    "Trainers, bankers, merchants. Then out. Quickly.",
})
More(P.Inn.Greet, {
    "Come in, {target}. Shut the door, there's a draught.",
    "Well met. They've still got rooms, I think.",
    "Ah, {target}. Grab a stool.",
    "Hail. The ale's cold, at least.",
})
More(P.Inn.Idle, {
    "Bed upstairs, ale downstairs. Perfect arrangement.",
    "Somebody's lost at cards again. Loudly.",
    "Warm at last.",
    "The bard knows one song. One.",
})
More(P.Dungeon.Greet, {
    "Good, you're here. We'll need every blade.",
    "Ah, {target}. Ready when you are.",
    "Well met. Watch for the patrols.",
    "Stick together and we'll be fine.",
})
More(P.Mounted.Idle, {
    "Feet up, for once.",
    "Good beast. Keep going.",
    "Bit bumpy. Nothing a saddle sore won't fix.",
    "Could ride all day like this.",
})

More(G.First, {
    "A new face. Where are you from?",
    "Hello. New round here?",
    "Well met. I don't think I know you.",
    "Haven't had the pleasure. Hello.",
})
More(G.Again, {
    "Ha. Can't get rid of me, can you?",
    "Back for more company?",
    "Couldn't stay away?",
    "Oh, it's you. Still here?",
})
More(G.Days, {
    "Been a few days. Keeping out of trouble?",
    "Where'd you get to? Haven't seen you around.",
    "Ah, there's a face I've missed.",
    "Not seen you since, when, last week?",
})
More(Data.GreetFight, {
    "Talk after. Busy.",
    "Not now, {target}. Swinging.",
})

---------------------------------------------------------------------------
-- The land you're in: out in the wilds, the zone's terrain gets some of the place's turn
---------------------------------------------------------------------------
Data.ZoneTerrain = {}
for terrain, zones in pairs({
    Forest = { "Elwynn Forest", "Ashenvale", "Teldrassil", "Darkshore", "Duskwood", "Feralas",
        "The Hinterlands", "Felwood", "Moonglade" },
    Desert = { "Tanaris", "Silithus", "Durotar", "Desolace" },
    Snow = { "Dun Morogh", "Winterspring", "Alterac Mountains" },
    Swamp = { "Wetlands", "Dustwallow Marsh", "Swamp of Sorrows" },
    Jungle = { "Stranglethorn Vale", "Un'Goro Crater" },
    Plains = { "The Barrens", "Mulgore", "Westfall", "Arathi Highlands" },
    Mountains = { "Redridge Mountains", "Loch Modan", "Stonetalon Mountains", "Thousand Needles",
        "Hillsbrad Foothills", "Azshara" },
    Scorched = { "Badlands", "Searing Gorge", "Burning Steppes", "Blasted Lands" },
    Blighted = { "Tirisfal Glades", "Silverpine Forest", "Western Plaguelands", "Eastern Plaguelands" },
}) do
    for _, zone in ipairs(zones) do Data.ZoneTerrain[zone] = terrain end
end

Data.TerrainLines = {
    Forest = { Idle = {
        "Something's watching from the trees.",
        "Pine needles in everything I own.",
        "Lovely woods. Full of things with teeth.",
        "Every branch that snaps, I turn round.",
        "Mushrooms. Don't eat those. Probably.",
        "Hard to see far with all these trees.",
        "Smells green. Wet and green.",
        "A deer. No, it's gone.",
        "Roots across the path. Mind your ankles.",
        "Birdsong everywhere. That's a good sign.",
        "Moss on everything. Even me, nearly.",
        "Old trees, these. Older than any city.",
    } },
    Desert = { Idle = {
        "Sand in my boots again.",
        "Water. I'd kill for water.",
        "The heat comes off the ground in waves.",
        "Everything here bites, stings or both.",
        "Nothing for miles but dust.",
        "My lips are cracking.",
        "Mind the scorpions. They hide in the shade.",
        "Even the cactus looks thirsty.",
        "Sand gets in places sand shouldn't be.",
        "Bones by the trail. Not a good sign.",
        "Dust devil on the ridge. Keep clear.",
        "I'd trade my boots for a bit of shade.",
    } },
    Snow = { Idle = {
        "Can't feel my fingers.",
        "My breath's freezing on my beard. Or my scarf.",
        "Snow's up to my knees.",
        "Cold enough to crack stone.",
        "Every step crunches. So much for sneaking.",
        "Need a fire. Need it now.",
        "Ice on the path. Careful.",
        "My nose is going to fall off.",
        "White in every direction. Easy to get lost.",
        "Wolf tracks in the fresh snow.",
        "My boots are soaked through and frozen.",
        "Brr. Keep moving or freeze.",
    } },
    Swamp = { Idle = {
        "Mud up to my shins.",
        "Bugs. Everywhere. In my ears.",
        "Smells like something drowned here.",
        "Don't step there. It's deeper than it looks.",
        "My boots are never getting dry.",
        "Something just moved in the water.",
        "Every log could be a crocolisk.",
        "The air's thick enough to drink.",
        "Leeches. Wonderful.",
        "Fog's rolling in off the water.",
        "Can't tell the path from the bog.",
        "I'll be scraping mud off for a week.",
    } },
    Jungle = { Idle = {
        "Too hot. Too wet. Too many teeth.",
        "Vines everywhere. Cut, don't pull.",
        "Something big's breathing in the bushes.",
        "Sweating through everything I own.",
        "Raptor tracks. Fresh ones.",
        "The noise never stops in this place.",
        "Mind the snakes. They're the same colour as the leaves.",
        "Fruit up there. Probably poison.",
        "My shirt's stuck to my back.",
        "Can't see ten paces in this green.",
        "Drums in the distance. Trolls, maybe.",
        "Everything grows twice as big here. Bugs included.",
    } },
    Plains = { Idle = {
        "Grass as far as the eye can see.",
        "Nowhere to hide out here. For them or us.",
        "Wind never stops on these plains.",
        "Long walk. Flat all the way.",
        "Kodo tracks. Or a very large something.",
        "Dry grass. Watch where the fire goes.",
        "You can see trouble coming for miles.",
        "Big sky out here.",
        "A farm, way off. Smoke from the chimney.",
        "Nothing but grass and the odd bone.",
        "Hot sun, no shade. Lovely.",
        "Quiet, but you can feel eyes on you.",
    } },
    Mountains = { Idle = {
        "Uphill. Always uphill.",
        "Loose scree. One slip and down you go.",
        "Air's thinner up here.",
        "Lovely view. Don't look down.",
        "My legs are done climbing.",
        "Rockslide waiting to happen, that slope.",
        "Goats get about easier than I do.",
        "Echoes carry. Keep it quiet.",
        "Cold wind off the peaks.",
        "Narrow path. One at a time.",
        "Whole valley down there. Pretty.",
        "Every pass has something waiting in it.",
    } },
    Scorched = { Idle = {
        "The air tastes of ash.",
        "Ground's hot through my boots.",
        "Everything here is burnt or burning.",
        "Black rock as far as you can see.",
        "My eyes sting from the smoke.",
        "Nothing grows here. Nothing good.",
        "Lava over there. Don't get close.",
        "Smells like a forge that's never cleaned.",
        "Cinders in my hair.",
        "Dark Irons dug half these hills hollow.",
        "Dry as old bones. Hot as a kiln.",
        "Even the stones look angry.",
    } },
    Blighted = { Idle = {
        "Even the trees look sick.",
        "Don't drink the water here. Don't even touch it.",
        "Smells of rot. Always rot.",
        "Grey sky, grey grass, grey everything.",
        "Plague's in the soil. Watch your step.",
        "Nothing sings here. Not even birds.",
        "Bones in the grass. Old ones.",
        "Every farmhouse is empty.",
        "The wind carries the stink of the dead.",
        "Feels like the land itself is tired.",
        "I keep hearing bells. There aren't any.",
        "Keep moving. This place gets into your head.",
    } },
}
