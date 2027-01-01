--[[
    Monologue Data Module: Greeting Someone You Don't Know Yet
    PURE DATA TABLE. The Greet button (and Say Something, which greets first) on a friendly
    player you have no friend note, guild, stance or character-sheet greeting for. Without
    these, Greet on a stranger had nothing to say.

    Data.StrangerGreetings = {
        Any   = { anyone, to anyone },
        Kin   = { to someone of your own race },
        Races = { [their raceFile] = { to someone of that race, said by anyone on their side } },
    }
    Tokens: {target} (their name). Plain English: your race accent is added on top.
    WoW Forever canon only: Classic Azeroth and Forever's own places.
--]]

MonologueEngine.Data.StrangerGreetings = {
    Any = {
        "Well met, {target}.",
        "Hail, {target}. Safe roads to you.",
        "{target}. Good to see a friendly face out here.",
        "Hello there, {target}. Keeping well?",
        "Greetings, {target}. Where are you headed?",
        "{target}, isn't it? Good to meet you.",
        "Hail and well met, stranger. I'm glad of the company.",
        "Any news from the road, {target}?",
        "Good to see you, {target}. The roads have been quiet.",
        "I don't think we've met. Pleasure, {target}.",
        "Stay sharp out there, {target}.",
        "Greetings, traveller. Don't mind me, just passing through.",
        "Fair roads, {target}.",
        "Nice to meet you, {target}.",
        "Fighting the good fight, {target}?",
        "I don't know your face yet, {target}, but I'm glad to see it.",
        "If you ever need a hand, {target}, just ask.",
        "A new face. Hello, {target}.",
    },
    Kin = {
        "Good to see one of our own, {target}.",
        "Our people need to stick together out here. Well met, {target}.",
        "A familiar face, or near enough. Hello, {target}.",
        "It's good to hear a voice from home, {target}.",
        "Stay safe, kin. You too, {target}.",
        "Kin on the road. Well met, {target}.",
    },
    Races = {
        Human = {
            "How fares Stormwind, {target}?",
            "Elwynn's still green, I hope, {target}?",
            "Well met, {target}. Stormwind folk always seem to be in a hurry.",
            "Good to see you, {target}. The roads need more of your kind on them.",
        },
        Dwarf = {
            "How's the ale in Ironforge these days, {target}?",
            "Well met, {target}. The forges still burning under the mountain?",
            "Good to meet you, {target}. Magni's folk are always welcome.",
            "{target}. I'd trust a dwarf to watch my back any day.",
        },
        NightElf = {
            "Ishnu-alah, {target}.",
            "Teldrassil must feel a long way off out here, {target}.",
            "Well met, {target}. May Elune light your road.",
            "Your sentinels keep Ashenvale safe for all of us, {target}. Thank you.",
        },
        Gnome = {
            "Hello, {target}! Tinkering on anything good?",
            "I'm sorry about Gnomeregan, {target}. It'll be yours again.",
            "Well met, {target}. Is Tinker Town ever quiet?",
            "Good to see you, {target}. Small folk, big ideas, as they say.",
        },
        Orc = {
            "Throm-ka, {target}.",
            "Lok'tar, {target}. Good hunting?",
            "Strength and honor, {target}.",
            "Orgrimmar's walls stand strong, I hope, {target}?",
        },
        Scourge = {
            "Greetings, {target}. The Undercity keeps you busy, I'd wager.",
            "I won't ask how you've been, {target}. Well met all the same.",
            "Well met, {target}. Good to see one of the Dark Lady's people.",
            "{target}. You've walked a harder road than most. Hello.",
        },
        Tauren = {
            "Walk with the Earth Mother, {target}.",
            "How are the plains of Mulgore, {target}?",
            "Well met, {target}. Cairne's people are always welcome.",
            "{target}. You make the road look small.",
        },
        Troll = {
            "How fare the Darkspear, {target}?",
            "Well met, {target}. Vol'jin's people are welcome with me.",
            "The Echo Isles must feel far away, {target}.",
            "May the loa smile on you, {target}.",
        },
        Skyborne = {
            "Fair winds, {target}. What brings you down from the sky?",
            "Well met, {target}. Blown in on the wind?",
            "I've heard of Zephras Isle, {target}. Never met anyone from it until now.",
            "Good to see you, {target}. The ground must feel strange after the isle.",
        },
    },
}
