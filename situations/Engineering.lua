--[[
    Monologue Data Module: Engineering gadgets
    PURE DATA TABLE. Lines when you use an engineering item: grenades, bombs and dynamite, the
    Explosive Sheep, dragonlings and the battle chicken, the Net-o-Matic, death and shrink
    rays, rocket boots and cloaking devices, repair bots, target dummies and fireworks.
    The spell name decides the kind (Tune.ENGINEERING_SPELLS in Monologue_Core.lua).

    Kinds: Explosive, Sheep, Pet, Net, Gadget, Escape, Utility
    Each pool works like a signature move: it can open a fight, and speaks mid-fight now and
    then (midChance). ownVoice keeps the shared elite / rare / group lines out of it.
    A character sheet can bring its own: Profiles["Name"].EngineeringLines = { Explosive = {...} }.

    Plain English: the race accent is added on top. Calm, specific, no more than a third "!".
--]]

MonologueEngine.Data.EngineeringLines = {
    Explosive = {
        midChance = 0.4, ownVoice = true,
        "Fire in the hole!",
        "Cover your ears.",
        "Catch!",
        "Mind the blast.",
        "That one's going to leave a mark.",
        "Everybody back. Further.",
        "Hope I measured that fuse right.",
        "Boom. Hopefully.",
        "Duck!",
        "Count of three. Two. Never mind.",
        "You'll want to step back from that.",
        "Bit more powder than last time.",
    },
    Sheep = {
        midChance = 0.6, ownVoice = true,
        "Go on, little one. Make me proud.",
        "Baa. Then boom.",
        "Don't get attached to it.",
        "Off you trot.",
        "It's a sheep. It explodes. Don't ask.",
        "Run to the nice monster.",
        "Woolly and volatile.",
        "That sheep has one job.",
        "Goodbye, sheep. You were brave.",
        "Watch the sheep. No, really, watch it.",
    },
    Pet = {
        midChance = 0.6, ownVoice = true,
        "Up you get. Bite something.",
        "Go on. Make some noise.",
        "My little mechanical friend.",
        "Wound up and ready.",
        "Gears turning. Good.",
        "Fetch.",
        "Don't chew on the party.",
        "Fly, you clattering marvel.",
        "Guard me. Loudly.",
        "Built that one myself.",
    },
    Net = {
        midChance = 0.4, ownVoice = true,
        "Stay put.",
        "Caught you.",
        "Net's out.",
        "Tangled? Good.",
        "Squirm all you want.",
        "Hold still in there.",
        "Trapped, like a fish.",
        "That should slow you down.",
        "Netted.",
        "Not going anywhere now.",
    },
    Gadget = {
        midChance = 0.5, ownVoice = true,
        "Let's see if this works.",
        "Pointing the shiny end at you.",
        "It's experimental.",
        "Probably safe.",
        "Nobody blink.",
        "The gnome said it was fine.",
        "I read most of the instructions.",
        "Hold on, it's warming up.",
        "That was not what it did last time.",
        "Science!",
    },
    Escape = {
        midChance = 0.3, ownVoice = true,
        "And I'm off.",
        "Leaving now.",
        "Nobody saw that.",
        "Out of here.",
        "Boots, don't fail me now.",
        "Not today.",
        "Vanishing act.",
        "Engineering saves the day. Again.",
        "Running, but with style.",
        "Tactical retreat.",
    },
    Utility = {
        midChance = 0.5, ownVoice = true,
        "Patch me up, little bot.",
        "Repairs, on the go.",
        "Hit that instead.",
        "Look over there. No, at the dummy.",
        "Clear!",
        "Don't move. Let the machine work.",
        "Pretty lights.",
        "That's what it's for.",
        "Gadget out.",
        "Handy, isn't it?",
    },
}
