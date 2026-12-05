--[[
    Monologue Data Module: Detail lines (live game details swapped into the line)
    PURE DATA TABLE. Mixed into pull, kill, low-health and idle lines by the variety mixer
    (the "detail" layer). A line is only used when every detail token in it can be filled
    right now: no {weapon} lines while unarmed, no {party} lines while solo.

    Detail tokens (see Engine.DetailTokens in Monologue_Core.lua; /mono tokens shows them):
      {mobtype} {amobtype}  "undead" / "an undead" (humanoids don't count)
      {family}              beast family: "spider", "wolf"
      {targetclass}         an enemy player's class: "rogue"
      {levelgap}            "far above my level", "a few levels above me", "well below my level"
      {weapon} {offhand}    your main-hand / off-hand item name
      {spell}               the signature move being used: "Charge"
      {resource}            "mana", "rage" or "energy"
      {myhp}                "barely standing", "bleeding", "a bit scratched" (only when hurt)
      {party}               a party member's name (only when grouped)
      {groupsize}           "the three of us", "all twelve of us"
    Plus the usual {target} and {mob}. Follow docs/VOICE_GUIDE.md: specific, mostly calm.
--]]

MonologueEngine.Data.DetailLines = {
    Combat = {
        "Meet {weapon}.",
        "{weapon} hasn't failed me yet.",
        "{spell} first. Questions never.",
        "Here comes the {spell}.",
        "Another {mobtype}. They never learn.",
        "Something about {amobtype} sets my teeth on edge.",
        "That's a big {family}. Fine.",
        "Of course it's a {targetclass}.",
        "You're {levelgap}. Doesn't matter.",
        "{weapon} and {offhand}. That's all I need.",
        "{party}, watch my back.",
        "Stay close, {party}. This one's mine.",
        "There's {groupsize}. You've got no chance.",
        "Low on {resource}. Still enough for you.",
    },
    Kill = {
        "{weapon} did its job.",
        "That {spell} did the talking.",
        "One less {mobtype}.",
        "Nice work, {party}.",
        "Clean {weapon}. Mostly.",
        "{groupsize} and not a scratch. Well, almost.",
        "That {family} won't bother anyone now.",
        "{offhand} took a dent for that one.",
        "Good old {weapon}.",
        "{spell}, then quiet.",
        "Thanks for the help, {party}.",
        "{amobtype}, sorted.",
    },
    LowHP = {
        "I'm {myhp} here.",
        "{party}, I need help. Now.",
        "{myhp}, and still swinging {weapon}.",
        "Out of {resource}, nearly out of blood.",
        "Hold on. I'm {myhp}.",
        "That {mobtype} hits harder than it looks.",
        "Keep that {targetclass} off me.",
        "{offhand} up. Breathe.",
        "{myhp}. No stopping now.",
        "{weapon}'s still in my hand. That's something.",
        "That {family} nearly had me.",
        "Low on {resource}, lower on blood.",
    },
    Idle = {
        "Need to sharpen {weapon}.",
        "{weapon} could use a polish.",
        "{offhand}'s seen better days.",
        "Good to have you along, {party}.",
        "Where to next, {party}?",
        "{groupsize}. Good company.",
        "Plenty of {resource} left. Let's find a fight.",
        "{weapon}, a full belly, and a road. Good day.",
        "Somebody remind me to oil {weapon}.",
        "{groupsize}, one road. Fine by me.",
        "Keep close, {party}. Strange country.",
        "{offhand} needs a new strap.",
    },
}

-- A few detail lines for the broad situation pools (situations/Situations.lua)
local S = MonologueEngine.Data.Situations
local function Add(key, lines)
    if type(S[key]) ~= "table" then return end
    for _, line in ipairs(lines) do S[key][#S[key] + 1] = line end
end
Add("Beast", { "Easy, {family}. Nothing personal.", "Nice coat on that {family}." })
Add("Undead", { "{weapon} has buried your kind before.", "Back to the grave, {mob}." })
Add("Rare", { "{mob}. I've heard the stories.", "{weapon} wants a trophy." })
Add("Elite", { "Big one. {party}, stay sharp.", "Tough one. Good thing I brought {weapon}." })
Add("Outlevelled", { "You're {levelgap}. I've had worse odds.", "{levelgap}, and I'm still here." })
Add("Hurt", { "I'm {myhp}. Make this quick.", "{myhp}. Doesn't matter." })
Add("LowMana", { "Barely any {resource} left.", "Running dry on {resource}." })

---------------------------------------------------------------------------
-- Spell context lines: when a signature move is used on a rare, an elite, an enemy player,
-- while you're hurt, or in a group, the line usually comes from a matching pool. A class
-- can write its own per spell (SpellLines["Charge"].Elite = {...}, see classes/Warrior.lua);
-- these shared ones cover every other spell and class. {spell} = the move being used.
---------------------------------------------------------------------------

MonologueEngine.Data.SpellContextLines = {
    Player = {
        "{spell}, {target}. Nothing personal.",
        "Wrong road, {target}.",
        "{target}. Let's see what you've got.",
        "Should've stayed in town, {target}.",
        "{spell} first. Talk later, {target}.",
        "I know your kind, {target}.",
        "Easy now, {target}. This'll be quick.",
        "You're a long way from home, {target}.",
    },
    Rare = {
        "{mob}. I've heard about you.",
        "Not every day you meet {mob}.",
        "{mob}. You're worth the trouble.",
        "So you're the {mob} they talk about.",
        "{spell}, and a trophy after.",
        "Don't you vanish on me, {mob}.",
        "Found you at last, {mob}.",
        "Rare as they come. Don't let it run.",
    },
    Elite = {
        "Big one. {spell} and hope.",
        "{mob} is tough. Hit it hard.",
        "Careful. This {mob} hits back.",
        "Stay sharp. That {mob} is no pushover.",
        "Steady now. This one's a brute.",
        "{spell} won't be enough alone. Keep at it.",
        "That {mob}'s no ordinary beast.",
        "All together on the big one.",
    },
    Hurt = {
        "{spell} on fumes. Fine.",
        "I'm {myhp}, and still coming.",
        "One more {spell}. Then bandages.",
        "Bad time for this, {mob}.",
        "Hurt or not, here I come.",
        "Bleeding. Doesn't matter.",
        "Patching up later. Fighting now.",
        "Not much left. Enough.",
    },
    Party = {
        "With me, {party}.",
        "{party}, I'll take the front.",
        "Follow my lead, everyone.",
        "Eyes on me, {party}. Going in.",
        "I've got this one, {party}.",
        "Pull's mine. Stay close, {party}.",
        "Stay together, {party}.",
        "On my mark, everyone.",
    },
}
