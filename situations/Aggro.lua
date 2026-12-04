--[[
    Monologue Data Module: Aggro
    PURE DATA TABLE. Lines for when a groupmate takes a creature off you: they taunted it
    (their Monologue tells yours), or they got it back by hitting it (your threat drops and
    the creature that was on you is now on them).

      * Rescued: what you say to them, {target} = the one who took it off you
      * RescuedHealer: the same, for the classes that heal (priest, druid, shaman, paladin)
      * Pulled: you pulled something off the tank mid-fight, {target} = the tank
      * Lost: you're the tank and something went after a groupmate, {target} = them
      * Resisted: your taunt didn't take and it's still on your friend, {target} = them

    The tank's own line, as the taunt goes out, comes from FoeTauntContext.Protect in
    situations/FoeTaunts.lua ({ally} = the friend). A character sheet's Buddies can give a
    friend their own: Rescue (you taunt something off them) and Rescued (they took it off you).
    Plain English; the accent goes on top.
--]]

local Data = MonologueEngine.Data

Data.AggroLines = {
    Rescued = {
        "Thanks, {target}. It had my name on it.",
        "Off me. Finally.",
        "I owe you one, {target}.",
        "Good timing. I was about to run.",
        "Thank you. That thing was chewing on me.",
        "Much better. Keep it there.",
        "{target}, you're a lifesaver.",
        "Phew. Thanks.",
        "Hold it there, {target}. Please.",
        "That was getting rather personal.",
        "Right. Back to what I was doing.",
        "Keep that one away from me, {target}.",
        "Nice catch, {target}.",
        "I'll buy the first round.",
    },
    RescuedHealer = {
        "Good. Now I can get back to keeping you alive.",
        "Thanks. Healers aren't meant to be the target.",
        "Off me, onto you. That's how it's meant to work.",
        "Thank you, {target}. I'll make it worth your while.",
        "Hold it, {target}. Heals coming.",
        "Much better. I can't heal while I'm running.",
        "Thanks. I'll keep you standing for that.",
        "Finally. I was healing myself more than you.",
        "Keep it, {target}. It's yours now.",
        "There. Now I can do my job.",
    },
    Pulled = {
        "Sorry. Sorry. Get it off me.",
        "{target}, it wants me. Please take it back.",
        "That one's on me now. I didn't ask for it.",
        "Too much, too fast. My fault.",
        "Help. It likes me better than you.",
        "I hit it too hard. I'll ease off.",
        "Over here, {target}. Bring your shield.",
        "Easing off. Easing off.",
        "Well, it's looking at me now.",
        "My mistake. Can you grab it back?",
        "It's on me. I'm coming to you.",
        "I'll go quiet for a moment, {target}.",
    },
    Lost = {
        "Oi. That one's mine.",
        "Put it down, {target}.",
        "Let me hold it before you hit it.",
        "Give me a moment to get its attention.",
        "Easy, {target}. Wait for me.",
        "That's my job. Back off a bit.",
        "Who told it to go after you?",
        "Stop hitting it so hard. I'm coming.",
        "Back to me with it, {target}.",
        "Hold off till it's looking at me.",
        "Wrong way. It's meant to hit me.",
        "Fine. I'll fetch it.",
    },
    Resisted = {
        "Resisted. Course it was.",
        "It didn't take. Hold on, {target}.",
        "Stubborn thing won't look at me.",
        "Nothing. Keep it busy, {target}.",
        "It's ignoring me. Rude.",
        "Missed. Stay on your feet a moment longer.",
        "It won't let go of you. Working on it.",
        "That should have worked. Again.",
        "Hang on, {target}. Trying again.",
        "Didn't land. Run to me.",
    },
}
