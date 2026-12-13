--[[
    Monologue Data Module: your role in a group (tank, healer, damage)
    PURE DATA TABLE. Loaded after situations/ContextClasses.lua. Follow docs/VOICE_GUIDE.md.

    Your role (Engine:PlayerRole, /mono role) comes from, in order: My Voice (Role), a tank
    stance or form right now (Defensive Stance, Bear Form, Righteous Fury), the role the group
    gave you, your character sheet's Role, your talents, else your class (Priests heal,
    everyone else deals damage).

      RoleWords   phrases that belong to one role. Any line, in any pool (character sheets
                  too), that uses one is held back when your role doesn't fit:
                    tank       "get behind me", "eyes on me"          tanks only
                    healer     "I'll heal", "I'll keep you alive"     healers only
                    callheal   "Heal {target}!", "Need a heal"        anyone but a healer
                  Lua patterns over the lowercased line. Stories are left alone.
      RoleLines   [TANK|HEALER|DAMAGE] = {
                    Rescue   someone in your group drops low ({target} = them)
                    LowHP    you're hurt, in a group
                    Combat   a pull, in a group
                    Kill     a kill, in a group
                  }
                  Rescue lines lead when someone drops low; the others are a layer mixed in
                  with your usual voice while you're in a group.
    Lines suit every race and class that can take the role (Paladins, Druids, Warriors tank;
    Priests, Paladins, Shamans, Druids heal).
--]]

local Data = MonologueEngine.Data

Data.RoleWords = {
    tank = { "get behind me", "stay behind me", "stand behind me", "keep behind me", "everyone behind me",
        "^behind me", "[%.!,] behind me", "behind my shield", "i'll take the front", "i'll take the hits",
        "eyes on me", "i'll hold them", "i'll tank", "keep it on me", "keep them on me" },
    healer = { "i'll heal you", "i'll heal them", "i'll heal everyone", "^heals coming", "[%.!] heals coming",
        "heals incoming", "i'll keep you standing", "i'll keep you alive", "i'll keep you up", "keep you alive",
        "i'll mend you", "i'll mend what", "stay in my range", "in range of my heals" },
    callheal = { "^heal {target}", "[%.!,] heal {target}", "^need a heal%f[%A]", "[%.!] need a heal%f[%A]",
        "^healer[,!%.]", "[%.!] healer[,!%.]", "somebody heal", "someone heal", "where's the healer",
        "^heal me", "[%.!] heal me" },
}

Data.RoleLines = {
    TANK = {
        Rescue = {
            "Get behind me, {target}.",
            "Back to me, {target}. I've got it.",
            "On me, {target}. Let it come.",
            "Step back, {target}. That one's mine.",
            "I see it, {target}. Pulling it off you.",
            "Hold, {target}. I'm turning it.",
            "Keep your head down, {target}. I'll take the hits.",
            "That's my job, {target}. Out of the way.",
            "Here! Over here, you brute. Leave {target} be.",
            "Run to me, {target}.",
        },
        LowHP = {
            "Healer, I'm slipping.",
            "Need heals on me. Now.",
            "Can't hold this much longer.",
            "Shield's taking a beating. So am I.",
            "Heal me or we all run.",
            "I'm still standing. Barely.",
            "Too many of them on me.",
            "Healer! The big one hits hard.",
        },
        Combat = {
            "On me.",
            "Pulling. Wait for it.",
            "Let them come to me.",
            "Give me a moment to get a hold of them.",
            "Mind the threat. Let me get started.",
            "Going in. Count to three before you swing.",
            "Eyes on me, all of you. Yes, you too.",
            "Front's mine.",
        },
        Kill = {
            "Next pull's mine.",
            "Down. Everyone still on their feet?",
            "That's one. Hold here.",
            "Good. Wait for my mark next time.",
            "Easy. Everyone ready? Onward.",
            "Done. Nobody pulls but me.",
        },
    },
    HEALER = {
        Rescue = {
            "Hold on, {target}. Healing.",
            "I've got you, {target}.",
            "Stay with me, {target}.",
            "Easy, {target}. I see you.",
            "Back out of it, {target}. I can't out-heal that.",
            "Breathe, {target}. Nearly there.",
            "Not on my watch, {target}.",
            "Come closer, {target}. I can't reach you there.",
            "Hang on. Mending you now, {target}.",
            "Don't you dare fall, {target}.",
        },
        LowHP = {
            "Get it off me. I can't heal you from the floor.",
            "Off me! Tank!",
            "Someone peel for me.",
            "I'm the healer. Protect the healer.",
            "Keep it off me and I'll keep you up.",
            "That's me on fire. Help.",
            "Shielding myself. Someone hit that thing.",
            "If I fall, you all fall. Think about it.",
        },
        Combat = {
            "Ready. Keep it off me.",
            "Watching health bars, not the fight.",
            "Mana's full. Go.",
            "Don't stand in anything.",
            "I'll keep you up. Just don't make it hard.",
            "Tank, I'm with you.",
            "Stay where I can see you.",
            "Pull when you're ready. I am.",
        },
        Kill = {
            "Down. Let me drink before the next one.",
            "Mana check. Give me a moment.",
            "Good. Nobody died. My favourite kind of fight.",
            "Everyone topped up? Good.",
            "Easy one. The next won't be.",
            "That went well. Don't get used to it.",
        },
    },
    DAMAGE = {
        Rescue = {
            "Hang on, {target}. Killing it as fast as I can.",
            "Healer, {target}'s low!",
            "Burn it down! {target}'s in trouble.",
            "I'll draw it off, {target}. Run.",
            "Hold on, {target}. Nearly dead. The monster, not you.",
            "Everyone on the one hitting {target}!",
            "Stay up, {target}. It's almost done.",
            "Get to the healer, {target}.",
            "On my way, {target}.",
            "Back off it, {target}. Let me hit it.",
        },
        LowHP = {
            "It's on me. Tank, help!",
            "Too much threat. My fault.",
            "Need a heal. Quick.",
            "Pulled it off the tank. Sorry.",
            "Running to the tank. Catch it.",
            "Healer, I'm low.",
            "Slow down, me. Slow down.",
            "That's what I get for hitting first.",
        },
        Combat = {
            "Wait for the tank. Then burn.",
            "Let the tank get a hold first.",
            "Marking the skull. That one first.",
            "Picking my target. Yours, tank.",
            "Patience. Then everything at once.",
            "Holding back. Mostly.",
            "Which one dies first?",
            "Go on, tank. I'm right behind.",
        },
        Kill = {
            "Dead. Next.",
            "That one went quick.",
            "Down. Who's next on the list?",
            "Clean. Mark the next one.",
            "Didn't even pull threat. Proud of me.",
            "Next skull, please.",
        },
    },
}
