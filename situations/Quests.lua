--[[
    Monologue Data Module: The Quests You're On
    PURE DATA TABLE. Lines about your quests: taking one, working on it, finishing a step,
    turning it in, and the creatures it sends you after. Turned off with "Talk about my
    quests" (Voice Lines tab) or with moment lines.

    Tokens: {quest} the quest's title, {giver} who gave it, {objective} what it wants
    ("Defias Thug", "Red Leather Bandana"), {count} how many are left, {where} the quest's
    zone, {mob} the creature you've targeted. Every token has a plain fallback.

    Data.QuestLines.Generic[kind] = { Any = {...}, Kill = {...}, Collect = {...},
        Explore = {...}, Use = {...}, Counted = {...} }
      kind: Accept (just took it), Idle (Say something), Progress (a step just finished),
            Done (turning it in). Kill / Collect / Explore / Use fit the quest's current
            objective; Counted lines need {count} (used only when it's known).
    Data.QuestLines.Generic.Target = { Taunt = {...}, Say = {...} }: a creature your quest
      wants dead.
    Data.QuestLines.Named["Quest Title"] = { faction = "Alliance" | "Horde" | nil,
        Accept = {...}, Idle = {...}, Done = {...}, Target = { ["Creature"] = {...} } }
      A quest's own lines, used most of the time when they fit; the exact quest title.

    WoW Forever canon only: Classic Azeroth. Plain English: the race accent is added on top.
--]]

local Data = MonologueEngine.Data
Data.QuestLines = Data.QuestLines or {}
local Q = Data.QuestLines

Q.Generic = {
    Accept = {
        Any = {
            "Right. {quest}. I'll see it done.",
            "Leave it with me.",
            "Another job. Good, I was getting bored.",
            "Consider it done. Well, soon.",
            "I'll get it sorted.",
            "All right, I'm on it.",
            "Sounds simple enough. They always do.",
            "Fine. Point me the right way.",
            "One more job for the list.",
            "Happy to help. Mostly.",
        },
        Kill = {
            "So something needs killing. I can do that.",
            "Hunting, then. Good.",
            "They'll never see me coming.",
            "I'll thin their numbers.",
        },
        Collect = {
            "Gathering work. My bags are going to hate this.",
            "I'll bring back what I can carry.",
            "Collecting again. Better make room.",
            "Fetch and carry. Someone has to.",
        },
        Explore = {
            "Scouting. I like scouting.",
            "I'll have a look and come back.",
            "Off to see what's out there.",
            "A walk and a look. Easy work.",
        },
        Use = {
            "Something to do with my hands. Fine.",
            "I'll take care of it.",
            "Seems easy. Watch me make it hard.",
        },
    },
    Idle = {
        Any = {
            "Still working on {quest}.",
            "Can't forget why I'm out here.",
            "This job's taking longer than I thought.",
            "Nearly there. I think.",
            "I'll be glad when this is done.",
            "Keep going. It won't finish itself.",
            "Somebody's counting on me for this.",
            "The sooner it's done, the sooner I can rest.",
            "Halfway done, maybe. Maybe less.",
            "I promised I'd see this through.",
        },
        Kill = {
            "Need another {objective}.",
            "Every {objective} I find is one step closer.",
            "Keep your eyes open. I still need another {objective}.",
            "Any {objective} round here? I need one.",
            "Where's a {objective} when you need one?",
        },
        Collect = {
            "Still collecting. {objective}, mostly.",
            "Watch for anything that looks like {objective}. I need it.",
            "Gathering again. Riveting work.",
            "My bags are filling up, and still not enough.",
            "Can't believe how hard this stuff is to find.",
        },
        Explore = {
            "Still looking for the right spot.",
            "Somewhere round here, I think.",
            "Got to find the place first.",
            "I'll know it when I see it. I hope.",
        },
        Use = {
            "Still got something to do with this.",
            "Haven't finished the job yet.",
            "One more thing to take care of.",
        },
        Counted = {
            "{count} more to go.",
            "Just {count} left.",
            "Only {count} more, then I'm done here.",
            "{count} more. I can do {count} more.",
            "Counting down. {count} left.",
        },
    },
    Progress = {
        Any = {
            "That's that part done.",
            "Good. One step closer.",
            "Done with that. Next.",
            "That part's finished.",
            "Finally. That's finished.",
            "Done. Now to head back.",
            "There. All of it.",
            "That's the lot.",
        },
        Kill = {
            "That's the last of them.",
            "Enough killing for one job.",
        },
        Collect = {
            "That's all I need. My bags thank me.",
            "Got the lot. Off we go.",
        },
    },
    Done = {
        Any = {
            "Here you go. All done.",
            "Done, as promised.",
            "That's taken care of.",
            "Finished. What's next?",
            "All done. I'll take my reward now.",
            "Job done. Easy. Mostly.",
            "Here. That's everything.",
            "Back, and done.",
            "I said I'd do it. Here it is.",
            "There. Don't say I never help.",
        },
    },
    Target = {
        Taunt = {
            "You're on my list, {mob}.",
            "Someone's paying me for your head.",
            "Nothing personal. It's a job.",
            "I've been looking for you, {mob}.",
            "You're worth something to {giver}.",
            "Hold still. I need you for {quest}.",
            "Your name came up. Bad luck for you.",
            "Sorry, {mob}. I've got orders.",
        },
        Say = {
            "That's one I need for {quest}.",
            "There's one. {giver} wants those gone.",
            "Look, there's one. That's my job right there.",
            "That one counts. Let's get it.",
            "Another for the list.",
            "That's what I came for.",
            "Good. That one counts too.",
            "Found one. Let's be quick.",
        },
    },
}

Q.Named = {}
local N = Q.Named

---------------------------------------------------------------------------
-- Alliance
---------------------------------------------------------------------------
N["Kobold Camp Cleanup"] = { faction = "Alliance",
    Accept = { "Kobolds in the woods. I'll clear them out.", "Kobold vermin. Right. On it, Marshal." },
    Idle = { "Kobolds everywhere. Little candle-headed pests.", "You no take candle, they say. I'll take the candle.",
        "These kobolds aren't much, but there's a lot of them." },
    Done = { "The camp's cleaner now. Smells about the same.", "Kobolds cleared, Marshal." },
    Target = { ["Kobold Vermin"] = { "Off you go, candle-head.", "You're making a mess of Northshire, little rat." } },
}
N["Wolves Across the Border"] = { faction = "Alliance",
    Accept = { "Wolves in Northshire. I'll handle it." },
    Idle = { "Wolves are getting bold round here.", "Wolf meat. Not my favourite thing to carry.", "The wolves keep coming down from the hills." },
    Done = { "Here's your meat. Fresh, mostly." },
}
N["The Fargodeep Mine"] = { faction = "Alliance",
    Accept = { "Fargodeep Mine. I'll have a look.", "Kobolds in the mine, Marshal? I'll go see." },
    Idle = { "Fargodeep's south of Goldshire. Full of kobolds now.", "The miners left Fargodeep in a hurry. I can see why.",
        "Something's been digging in that mine. Not miners." },
    Done = { "The mine's crawling with them, Marshal. Worse than you thought." },
}
N["Gold Dust Exchange"] = { faction = "Alliance",
    Accept = { "Gold dust from kobolds. Easy money." },
    Idle = { "Kobolds hoard gold dust. Wonder what they want it for.", "Remy wants gold dust. Remy always wants something.",
        "I've never trusted a man called Two Times." },
    Done = { "Here's your gold dust, Remy. Don't spend it all at once." },
}
N["The People's Militia"] = { faction = "Alliance",
    Accept = { "The People's Militia. Happy to help.", "Defias trappers and smugglers. I know where to look." },
    Idle = { "The Defias have taken half of Westfall.", "Gryan's farmers need every hand they can get.",
        "Smugglers on the coast, trappers in the fields. The Defias are everywhere." },
    Done = { "A few less Defias in Westfall. A start." },
    Target = { ["Defias Trapper"] = { "Westfall isn't yours, Defias.", "The Militia sends its regards." },
        ["Defias Smuggler"] = { "Smuggle this, Defias.", "The coast's closed for business." } },
}
N["Red Leather Bandanas"] = { faction = "Alliance",
    Accept = { "Red bandanas. I'll bring back plenty." },
    Idle = { "Every Defias wears one of those red bandanas.", "I've got a bag full of red bandanas. Smells awful.",
        "The bandanas give them away. Every time." },
    Done = { "Here, a pile of red bandanas. Burn them." },
}
N["Westfall Stew"] = { faction = "Alliance",
    Accept = { "Westfall Stew. Salma's making supper for the whole hill.", "Ingredients for a stew. I can do that." },
    Idle = { "Vulture meat, boar snouts and murloc eyes. Delicious.", "I hope Salma knows what she's doing with those murloc eyes.",
        "The Saldeans stayed when everyone else left. Brave folk." },
    Done = { "Here, Salma. Enough for an army.", "There you are. I'll take a bowl, too." },
}
N["The Defias Brotherhood"] = { faction = "Alliance",
    Accept = { "The Defias Brotherhood. Let's find out who's behind them.", "I'll get to the bottom of it, Gryan." },
    Idle = { "Gryan says the Defias were stonemasons once. Stormwind never paid them.",
        "Someone's leading the Defias. Someone clever.", "The trail goes to Moonbrook. And under it.",
        "VanCleef. That name keeps coming up." },
    Done = { "VanCleef's gone, Gryan. The Brotherhood's broken.", "It's done. Westfall can breathe." },
    Target = { ["Edwin VanCleef"] = { "Gryan sent me, VanCleef.", "Westfall's done paying for your grudge.",
        "Your Brotherhood ends here, VanCleef." } },
}
N["The Missing Diplomat"] = { faction = "Alliance",
    Accept = { "A missing diplomat. I'll look into it.", "Quietly. Of course." },
    Idle = { "Somebody doesn't want this diplomat found.", "Every lead goes cold just as I reach it.",
        "Someone in Stormwind wants this kept quiet." },
    Done = { "I've found what I could. It isn't good." },
}
N["Dwarven Outfitters"] = { faction = "Alliance",
    Accept = { "Wolf meat for the outfitters. Simple enough." },
    Idle = { "The wolves in Coldridge are tough as old boots.", "Tough wolf meat. They're not joking about the tough part.",
        "Cold valley, angry wolves. Welcome to Dun Morogh." },
    Done = { "There's your meat. Still a bit frozen." },
}
N["The Balance of Nature"] = { faction = "Alliance",
    Accept = { "The balance of nature. I'll do my part.", "Too many nightsabers and boars. I understand." },
    Idle = { "Shadowglen's out of balance. Too many young beasts.", "It feels wrong to hunt in Teldrassil, but it must be done.",
        "The conservator knows these woods better than anyone." },
    Done = { "The balance is restored, Conservator. For now." },
    Target = { ["Young Nightsaber"] = { "Forgive me, little one.", "The balance asks for this. I'm sorry." },
        ["Young Thistle Boar"] = { "Too many of you, boar.", "Nothing personal, boar. Balance." } },
}
N["Dragonkin Menace"] = { faction = "Alliance",
    Accept = { "Black dragonkin in the Steppes. I'll deal with them." },
    Idle = { "The black dragonflight has its claws in the Burning Steppes.", "Black drakes and their whelps everywhere.",
        "Somebody's commanding these dragonkin. I want to know who." },
    Done = { "The dragonkin are thinned out. But someone's behind them." },
}
N["The Great Masquerade"] = { faction = "Alliance",
    Accept = { "We'll unmask her in front of the whole court.", "Marshal Windsor knows the truth. Let's tell Stormwind." },
    Idle = { "Lady Prestor isn't who she says she is.", "The whole court's been fooled. The regent too.",
        "Windsor bled for this truth. We won't waste it." },
    Done = { "Onyxia's been unmasked. The court will never be the same." },
}
N["Drakefire Amulet"] = { faction = "Alliance",
    Accept = { "The amulet that lets us into her lair. Let's get it." },
    Idle = { "Once we have the amulet, Onyxia's lair is open to us.", "Long road to this amulet. Worth every step." },
    Done = { "The Drakefire Amulet. Onyxia, we're coming." },
}
N["Verigan's Fist"] = { faction = "Alliance",
    Accept = { "Verigan's Fist. A hammer worthy of the Light." },
    Idle = { "This hammer has a long history. Time it was carried again.",
        "The Light will guide me to it. Soon." },
    Done = { "Verigan's Fist. I'll carry it with honour." },
}

---------------------------------------------------------------------------
-- Horde
---------------------------------------------------------------------------
N["Your Place In The World"] = { faction = "Horde",
    Accept = { "My place in the world. Let's find it." },
    Idle = { "Every orc starts somewhere. The Valley of Trials is mine." },
    Done = { "I'm here, Gornek. Ready to work." },
}
N["Cutting Teeth"] = { faction = "Horde",
    Accept = { "Mottled boars. Good practice." },
    Idle = { "The boars of the valley aren't much of a fight.", "Every young orc hunts these boars. Tradition.",
        "Durotar's boars are bad-tempered. Like everything here." },
    Done = { "The boars are dealt with, Gornek." },
    Target = { ["Mottled Boar"] = { "Come on, boar. Show me your tusks.", "You'll do for a start, pig." } },
}
N["Vile Familiars"] = { faction = "Horde",
    Accept = { "Imps in the valley. Burning Blade work, I'd guess." },
    Idle = { "These familiars are leftovers from the demon days.", "Little demons crawling round the caves.",
        "Someone's still summoning things in the Valley of Trials." },
    Done = { "The familiars are gone. Their masters aren't." },
    Target = { ["Vile Familiar"] = { "Back to the Nether with you, imp.", "Go home, little demon." } },
}
N["Sarkoth"] = { faction = "Horde",
    Accept = { "Sarkoth. A big scorpion. Fine." },
    Idle = { "Sarkoth hides somewhere in the rocks round here.", "A scorpion with a name. Must be a big one." },
    Done = { "Here's Sarkoth's claw. He won't sting anyone again." },
    Target = { ["Sarkoth"] = { "So you're Sarkoth. Not as big as I heard.", "Hana'zua wants your claw, Sarkoth." } },
}
N["Hidden Enemies"] = { faction = "Horde",
    Accept = { "The Burning Blade in our own city. I'll find them, Warchief." },
    Idle = { "The Burning Blade's hiding in Ragefire Chasm, under the city itself.",
        "Thrall wants the cult found. Every last one.", "Traitors in Orgrimmar. It makes my blood boil." },
    Done = { "The cultists are dealt with, Warchief." },
    Target = { ["Bazzalan"] = { "The Warchief knows about you, Bazzalan.", "Your cult ends in this chasm." },
        ["Jergosh the Invoker"] = { "Invoke this, Jergosh.", "Orgrimmar's no place for your demons, Jergosh." } },
}
N["Plainstrider Menace"] = { faction = "Horde",
    Accept = { "Plainstriders. Big birds, small brains." },
    Idle = { "Plainstriders everywhere in the Barrens. Loud, stupid birds.", "Their beaks are sharper than they look." },
    Done = { "Here's your beaks. I won't miss those birds." },
}
N["Raptor Thieves"] = { faction = "Horde",
    Accept = { "Raptors causing trouble near the Crossroads. I'll deal with them." },
    Idle = { "The raptors here hunt in packs. Watch your back.", "Raptors are clever. Too clever." },
    Done = { "Raptor heads, as asked. They won't steal again." },
}
N["Kolkar Leaders"] = { faction = "Horde",
    Accept = { "The Kolkar leaders. Cut off the head and the body falls." },
    Idle = { "The Kolkar raid the Barrens whenever they like.", "Barak Kodobane leads the Kolkar. Not for long.",
        "Centaur everywhere. They think this land is theirs." },
    Done = { "The Kolkar have fewer leaders now." },
    Target = { ["Barak Kodobane"] = { "Your raids are over, Barak.", "The Horde sends its answer, Kodobane." } },
}
N["Lost in Battle"] = { faction = "Horde",
    Accept = { "I'll find her, Mankrik. One way or another." },
    Idle = { "She was last seen near Bael Modan. I'll look there.", "Mankrik's been waiting so long.",
        "I hope I find her alive. I don't think I will." },
    Done = { "I'm sorry, Mankrik. I found her." },
}
N["The Mindless Ones"] = { faction = "Horde",
    Accept = { "The mindless ones. I'll put them to rest." },
    Idle = { "These zombies were people once. Like me.", "Deathknell's full of the mindless. The lucky ones woke up.",
        "Some of us kept our minds. Some didn't." },
    Done = { "The mindless are at rest, Executor." },
    Target = { ["Mindless Zombie"] = { "Rest now. You're better off.", "You'll never wake up like I did. Sorry." } },
}
N["Rattling the Rattlecages"] = { faction = "Horde",
    Accept = { "Rattlecage skeletons. I'll quiet them down." },
    Idle = { "Skeletons rattling round Deathknell. Noisy things." },
    Done = { "No more rattling. Done." },
    Target = { ["Rattlecage Skeleton"] = { "Stop rattling, bones.", "I'll break you into a pile, skeleton." } },
}
N["The Hunt Begins"] = { faction = "Horde",
    Accept = { "The first hunt. The earth mother watches." },
    Idle = { "Plainstriders on the plains of Mulgore. Our people have hunted them forever.",
        "A good hunt honours the beast." },
    Done = { "The hunt is done. The earth mother provided." },
}
N["Warlord's Command"] = { faction = "Horde",
    Accept = { "Into Blackrock Spire. For the Warchief.", "Three of Rend's commanders. I'll find them." },
    Idle = { "Omokk, Vosh'gajin and Voone. The Warlord wants them all dead.",
        "Rend's documents could tell us everything.", "Blackrock Spire's full of Rend's traitors." },
    Done = { "The commanders are dead, Warlord. Here are the documents." },
    Target = { ["Highlord Omokk"] = { "The Warlord wants your head, Omokk." },
        ["Shadow Hunter Vosh'gajin"] = { "Your hexes won't save you, Vosh'gajin." },
        ["War Master Voone"] = { "Voone, the Horde has a message for you." } },
}
N["The Champion of the Horde"] = { faction = "Horde",
    Accept = { "Find the champion. Rexxar, out in Desolace." },
    Idle = { "Rexxar wanders Desolace. Hard to pin down.", "The champion of the Horde. I'd like to meet him." },
    Done = { "Rexxar. At last." },
}

---------------------------------------------------------------------------
-- Anyone
---------------------------------------------------------------------------
N["The Green Hills of Stranglethorn"] = {
    Accept = { "The torn pages of Nesingwary's book. I'll find them.", "Pages all over the jungle. Fun." },
    Idle = { "Someone tore Nesingwary's book apart and scattered it across Stranglethorn.",
        "Every troll in the jungle seems to carry a page.", "Chapter one, chapter two. Where's chapter three?" },
    Done = { "Here, Barnil. All the pages. I think." },
}
N["Attunement to the Core"] = {
    Accept = { "A core fragment from Molten Core. Let's go." },
    Idle = { "Lothos Riftwaker can send us straight into the Core, once we have the fragment.",
        "The fragment's right at the entrance. Past half of Blackrock Depths." },
    Done = { "Attuned. The Firelord awaits." },
}
N["Blackhand's Command"] = {
    Accept = { "Blackhand's Command. The way into Blackwing Lair." },
    Idle = { "Touch the orb, and Blackwing Lair opens to us.", "Nefarian's lair sits right at the top of the Spire." },
    Done = { "Blackwing Lair is open to us now." },
}
N["Seal of Ascension"] = {
    Accept = { "The Seal of Ascension. The key to the upper Spire." },
    Idle = { "Three gemstones from the lower Spire. Vaelan says that's only the start.",
        "The upper Spire belongs to Rend and the black dragons." },
    Done = { "The Seal of Ascension. The upper Spire is ours." },
}
N["The Scepter of the Shifting Sands"] = {
    Accept = { "The scepter that opens Ahn'Qiraj. This'll be a long road." },
    Idle = { "Anachronos says the gates of Ahn'Qiraj must open again.",
        "The bronze dragons have been waiting a thousand years for this.", "Every step of this quest is older than our cities." },
    Done = { "The scepter is whole. The gates of Ahn'Qiraj will open." },
}
N["Redemption"] = {
    Accept = { "Tirion Fordring wants to redeem his son. I'll help." },
    Idle = { "Tirion lost everything for an orc's sake. He still believes in honour.",
        "His son leads the Scarlet Crusade in Hearthglen." },
    Done = { "Tirion's task is done. For now." },
}
N["In Dreams"] = {
    Accept = { "Into Hearthglen. For Tirion's son." },
    Idle = { "Taelan Fordring commands the Scarlets at Hearthglen. Tirion's own blood.",
        "Isillien won't let Taelan go easily." },
    Done = { "Taelan is gone. Tirion has lost his son." },
    Target = { ["Grand Inquisitor Isillien"] = { "Tirion's son is avenged today, Isillien.", "Your Crusade ends here, Inquisitor." } },
}
