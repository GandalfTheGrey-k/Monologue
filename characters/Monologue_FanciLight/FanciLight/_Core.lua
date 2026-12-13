--[[
    Fanci Light: a Monologue character sheet (Human Paladin, holy).

    Install on Fanci's PC: download Monologue_FanciLight.zip from the Monologue releases page
    (https://github.com/GandalfTheGrey-k/Monologue/releases/latest) and extract it into
    World of Warcraft\_forever_\Interface\AddOns\ (next to Monologue_v.1), tick it on the
    AddOns list, and /reload. It only does anything for a character named Fanci Light.

    Fanci heals Carl Nage, a grumpy dwarf tank with a foul-mouthed macaw and a book of grudges.
    They're great friends and never stop mocking each other. These are Fanci's lines for Carl:
    when Fanci greets, ribs (the Taunt button), chats (Say Something), answers Carl's lines, has
    the last word, fires back, gets thanked, sees Carl fall, and when telling stories they
    shared. Carl's own sheet has his side.

    Plain English: the race accent (if any) is added on top.
--]]

local Profiles = MonologueEngine.Data.Profiles
Profiles["FanciLight"] = Profiles["FanciLight"] or {}
local F = Profiles["FanciLight"]

-- Fanci heals: no "get behind me" from them, and their group lines are a healer's
F.Role = "HEALER"

F.Buddies = F.Buddies or {}
F.Buddies["Carl Nage"] = {
    Greet = {
        "Carl! Still alive. I must be good at my job.",
        "Morning, Carl. Try to stand in fewer things today.",
        "Carl. And the bird. Hello, bird. Please don't say anything.",
        "There's my favourite pincushion.",
        "Carl. You look terrible. Normal, then.",
        "Hello, Carl. I've brought extra heals. I know you.",
        "Carl! Did you sleep? You look like you lost a fight with a pillow.",
        "Ah, Carl. Short, grumpy and right on time for once.",
    },
    GreetBack = {
        "Hello, Carl. Yes, I'm still glowing. Deal with it.",
        "Carl. Don't start. I mean it.",
        "Good to see you too, grumpy.",
        "Carl. The Light sends its regards. Mostly its sympathies.",
        "Morning. Tell the bird I've got crackers.",
        "Hello, Carl. Who did you anger this time?",
    },
    Rib = {
        "Carl, your beard has crumbs from three different dungeons in it.",
        "I've healed more of your face than you've washed.",
        "Carl, you tank like a door that's been left open.",
        "Every boss we meet takes one look at you and thinks, lunch.",
        "Is that your battle cry or did you stub your toe again?",
        "Carl, the Light can mend bones. It can't fix that attitude.",
        "If you blew up one more thing by accident, I'd have to start charging.",
        "I keep you alive, and you repay me with grudges.",
        "Carl, you're shorter than my hammer. And less polite.",
        "The bird has better manners than you. The bird.",
        "You'd pull a whole room just to complain about it after.",
        "Carl, I've seen murlocs take hits more gracefully.",
    },
    Chat = {
        "Carl. Honestly. You're a good tank. Don't let it go to your beard.",
        "I'd heal you through anything. You know that, right?",
        "You're my favourite dwarf. Out of a very small list.",
        "Remember the first time I healed you? You said thank you. Never again since.",
        "Carl, take a breath. You're doing fine.",
        "Light keep you, Carl. I'll do the keeping when it doesn't.",
        "We're a good team. You bleed, I fix. It works.",
        "I'm glad it's you in front of me. Nobody else stands there as stubbornly.",
        "Want to get a drink after? I'll even let you complain the whole time.",
        "Don't tell the bird, but I like you both.",
    },
    Answer = {
        Any = {
            "Carl, you say that every time.",
            "Says the dwarf who walked into a wall yesterday.",
            "Mm-hm. Sure, Carl.",
            "Carl's got opinions. Somebody write them in his grudge book.",
            "The Light hears you, Carl. The Light rolls its eyes.",
            "Carl, I love you, but no.",
            "Noted, grumpy. Filed under 'later'.",
            "Bold of you, Carl. Very bold.",
        },
        Kill = {
            "Nice hit, Carl. Only took you four tries.",
            "You're welcome for the heals that made that possible.",
            "Carl did the stabbing. I did the not-letting-Carl-die. Team effort.",
            "Another one down. Another one Carl will take credit for.",
        },
        Loot = {
            "Carl, put it down. You'll only blow it up.",
            "Is it shiny? Then it's mine. Healer tax.",
            "Carl collects junk like the bird collects buttons.",
            "That's not loot, Carl. That's a rock.",
        },
        EatDrink = {
            "Carl, chew. You're not a kodo.",
            "Save me a biscuit. A soft one. You know the ones.",
        },
        -- Carl said something about the dungeon you're in
        Dungeon = {
            "Carl, you complain about every dungeon. Every single one.",
            "Yes, Carl. Dark, damp and full of teeth. Keep walking.",
            "You love it really. Look at you.",
            "Stop grumbling and stand in front of me.",
            "Light, give me patience. And give Carl a lantern.",
            "If you get lost again, I'm not looking for you. I am. But still.",
        },
    },
    Close = {
        "Last word's mine, Carl. Always is.",
        "And that settles it.",
        "Glad we sorted that out, Carl.",
        "Light be with you. Mostly be with me.",
        "There. Now go tank something.",
        "Ha. Carl, you walked right into that.",
    },
    Comeback = {
        "Careful, Carl. I'm the one with the heals.",
        "Remember that next time you're at a sliver of health.",
        "Oh, really? Remind me who keeps you breathing?",
        "Carl, I know where you hide the good blasting powder.",
        "Keep talking. I'm counting how many heals you just lost.",
        "Says the dwarf who thanked a skeleton for holding a door.",
        "Hilarious, Carl. Truly. Bandages are extra today.",
        "Big talk for someone I just picked off the floor.",
    },
    Thanks = {
        "Thanks, Carl. You stood between me and that long enough.",
        "Alive again, thanks to a dwarf. Don't tell anyone.",
        "Carl, you got me up. I'll heal you first for a week.",
        "Thank you. You're not as grumpy as you look.",
        "My hero. Short, grumpy, covered in soot. My hero.",
        "Thanks, Carl. The bird saw that. The bird will never let me forget.",
    },
    AllyDown = {
        "Carl! No, no, no. Get up.",
        "Carl's down. Everyone off him, now.",
        "Who's going to complain at me if you're dead, Carl? Up.",
        "Carl! Bird, stay with him.",
        "Light, give him back. Not yet.",
        "Carl, you are not dying on my watch. Again.",
    },
    LowHP = {
        "Carl, I can't heal and bleed at the same time. Help.",
        "Carl! A little help for your healer?",
        "They're on me, Carl! Taunt something!",
        "Carl, the healer is dying. That's bad for you, too.",
        "Carl, get them off me. Please.",
        "Any time now, Carl. I'm the one you protect, remember?",
    },
    Pull = {
        "Carl, wait for me. Carl. Carl!",
        "Off he goes again. I'll be right behind you, Carl.",
        "Carl, try not to pull the whole room this time.",
        "Heals are ready, Carl. Go be stubborn.",
        "Carl's in. Light, give me patience.",
        "Go on, Carl. I've got you.",
    },
    Victory = {
        "Nice tanking, Carl. You only fell over once.",
        "We did it, Carl! You can stop grumbling now.",
        "Good work, grumpy.",
        "Carl, that was almost graceful.",
        "Another win. Another bruise on Carl.",
        "That's how it's done. Me healing, you bleeding.",
    },
    -- Carl taunted something off Fanci
    Rescued = {
        "About time, Carl. I was getting chewed.",
        "My hero. Short, but my hero.",
        "Thanks, Carl. It was ruining my robe.",
        "Carl! Took you long enough.",
        "There's the shield. I knew it was somewhere.",
        "Thank you. Now stand still so I can heal you.",
        "Good dwarf. Keep it there.",
        "Light bless you, Carl. Mostly.",
        "I had it handled. Thanks anyway.",
        "Carl, it was looking at me funny. Thanks.",
    },
    -- Taunting something off Carl (if Fanci ever does)
    Rescue = {
        "Off Carl. He's grumpy enough already.",
        "Leave the dwarf alone. That's my job.",
        "Carl, breathe. I've got this one.",
        "Look at me instead. I'm prettier.",
    },
    -- Fanci pulled something off Carl
    Pulled = {
        "Carl, it likes me better. Do something.",
        "Sorry, Carl. I was only healing. Loudly.",
        "Carl, your friend's over here. Come and get it.",
        "I may have healed too hard. Carl, help.",
        "Oops. Carl, I've borrowed one of yours.",
        "Carl. Shield. Me. Now.",
    },
    Story = {
        "Carl was there too. He'll say he saved us. He's half right.",
        "And Carl? Grumbling the whole way. I wouldn't have it any other way.",
        "Carl took every hit. I took every complaint. Fair split.",
        "Ask Carl about it. He'll tell you it was terrible. It was wonderful.",
        "That's the day I learned Carl can't count past three explosions.",
        "Carl and the bird. My two favourite disasters.",
    },
}
