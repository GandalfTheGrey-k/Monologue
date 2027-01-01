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
            "How many of them? That many? All right.",
            "I'll sharpen something on the way.",
        },
        Collect = {
            "Gathering work. My bags are going to hate this.",
            "I'll bring back what I can carry.",
            "Collecting again. Better make room.",
            "Fetch and carry. Someone has to.",
            "How much of it do you need? That's a lot of walking.",
            "Write it down for me, or I'll bring back the wrong thing.",
        },
        Explore = {
            "Scouting. I like scouting.",
            "I'll have a look and come back.",
            "Off to see what's out there.",
            "A walk and a look. Easy work.",
            "Draw me a map and I'll try to follow it.",
            "If I'm not back by dark, I got lost.",
        },
        Use = {
            "Something to do with my hands. Fine.",
            "I'll take care of it.",
            "Seems easy. Watch me make it hard.",
            "And I just use it? That's all?",
            "Give it here. I'll be careful.",
            "What happens if I do it wrong? No, don't tell me.",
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
            "Listen out for a {objective}. They never come quietly.",
        },
        Collect = {
            "Still collecting. {objective}, mostly.",
            "Watch for anything that looks like {objective}. I need it.",
            "Gathering again. Riveting work.",
            "My bags are filling up, and still not enough.",
            "Can't believe how hard this stuff is to find.",
            "If you see any {objective}, it's mine.",
        },
        Explore = {
            "Still looking for the right spot.",
            "Somewhere round here, I think.",
            "Got to find the place first.",
            "I'll know it when I see it. I hope.",
            "This doesn't look like what they described.",
            "I think we've been past that rock before.",
        },
        Use = {
            "Still got something to do with this.",
            "Haven't finished the job yet.",
            "One more thing to take care of.",
            "It's in my pack somewhere. Don't let me forget to use it.",
            "They told me how this works. I should have listened.",
            "I've carried this thing far enough. Where does it go?",
        },
        Counted = {
            "{count} more to go.",
            "Just {count} left.",
            "Only {count} more, then I'm done here.",
            "{count} more. I can do {count} more.",
            "Counting down. {count} left.",
            "I've been keeping count. {count} still to go.",
        },
    },
    -- Nothing left to do but hand it in (Say something)
    Ready = {
        Any = {
            "{quest} is done. Just have to tell someone.",
            "That's everything. Time I headed back.",
            "Work's finished. Now for the part where I get paid.",
            "Somebody's waiting to hear this is done.",
            "All that's left is the walk back.",
            "Finished out here. Shame about the long road home.",
            "Good news to deliver, for once.",
            "I should hand this in before I forget what it was.",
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
            "Put the weapons away. That's enough of them.",
            "I make that the right number. Let's stop there.",
            "They'll think twice about coming back.",
            "That'll keep the rest of them quiet.",
        },
        Collect = {
            "That's all I need. My bags thank me.",
            "Got the lot. Off we go.",
            "I can't fit another one in anyway.",
            "Count it again. No, that's right. We're done.",
            "That's the last piece. Tie the bag shut.",
            "Every one they asked for, and I only dropped a few.",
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
    Accept = {
        "Kobolds in the woods. I'll clear them out.",
        "Kobold vermin. Right. On it, Marshal.",
        "The little rats with the candles? Leave them to me.",
        "I'll clear their camp before supper.",
    },
    Idle = {
        "Kobolds everywhere. Little candle-headed pests.",
        "You no take candle, they say. I'll take the candle.",
        "These kobolds aren't much, but there's a lot of them.",
        "There's wax all over the grass. They can't be far.",
        "I've never met anything so fond of a candle.",
        "They throw things, then they run. Then they throw things again.",
    },
    Done = {
        "The camp's cleaner now. Smells about the same.",
        "Kobolds cleared, Marshal.",
        "You can sleep with the abbey doors open tonight.",
        "That camp's empty. Somebody should collect the candles.",
    },
    Target = { ["Kobold Vermin"] = {
        "Off you go, candle-head.",
        "You're making a mess of Northshire, little rat.",
        "I'm taking the candle. All of them, actually.",
        "You picked a bad valley to dig in, whiskers.",
    } },
}
N["Wolves Across the Border"] = { faction = "Alliance",
    Accept = {
        "Wolves in Northshire. I'll handle it.",
        "How much meat are we talking about?",
        "Eagan wants wolf, he'll get wolf.",
        "They've come close enough to the abbey. I'll see to them.",
    },
    Idle = {
        "Wolves are getting bold round here.",
        "Wolf meat. Not my favourite thing to carry.",
        "The wolves keep coming down from the hills.",
        "Keep to the trees. They hunt along the edge.",
        "I can hear them, and I can't see them.",
        "This bag's started to drip.",
    },
    Done = {
        "Here's your meat. Fresh, mostly.",
        "It's all there. Mind the bones.",
        "Wolf for the pot, as ordered.",
        "You'll be eating this for a week, sorry to say.",
    },
}
N["The Fargodeep Mine"] = { faction = "Alliance",
    Accept = {
        "Fargodeep Mine. I'll have a look.",
        "Kobolds in the mine, Marshal? I'll go see.",
        "I'll count the candles and come back.",
        "You want eyes on it, not heroics. Understood.",
    },
    Idle = {
        "Fargodeep's south of Goldshire. Full of kobolds now.",
        "The miners left Fargodeep in a hurry. I can see why.",
        "Something's been digging in that mine. Not miners.",
        "I only have to look. I keep telling myself that.",
        "It goes a good deal deeper than I expected.",
        "If I hear \"candle\" one more time, I'm leaving.",
    },
    Done = {
        "The mine's crawling with them, Marshal. Worse than you thought.",
        "I got in, I looked, I ran. They've dug right through to the far side.",
        "You'll want more than one of us for that mine.",
        "There isn't a miner left down there, Marshal.",
    },
}
N["Gold Dust Exchange"] = { faction = "Alliance",
    Accept = {
        "Gold dust from kobolds. Easy money.",
        "You want it off the kobolds? They won't like that.",
        "And what do I get out of it, Remy?",
        "Two Times, is it? I'll count the payment twice, then.",
    },
    Idle = {
        "Kobolds hoard gold dust. Wonder what they want it for.",
        "Remy wants gold dust. Remy always wants something.",
        "I've never trusted a man called Two Times.",
        "It's sewn into their pockets. I've had to check.",
        "A pinch here, a pinch there. This is going to take all day.",
        "I've got gold dust under my fingernails, and none of it's mine.",
    },
    Done = {
        "Here's your gold dust, Remy. Don't spend it all at once.",
        "Weigh it if you like. I did.",
        "That's the lot, and I want it in coin.",
        "The kobolds want it back, by the way.",
    },
}
N["The People's Militia"] = { faction = "Alliance",
    Accept = {
        "The People's Militia. Happy to help.",
        "Defias trappers and smugglers. I know where to look.",
        "I'll wear the colours, Gryan. Where do you want me?",
        "Farmers shouldn't have to do this alone.",
    },
    Idle = {
        "The Defias have taken half of Westfall.",
        "Gryan's farmers need every hand they can get.",
        "Smugglers on the coast, trappers in the fields. The Defias are everywhere.",
        "There's a red mask behind that fence. Don't look straight at it.",
        "They dig traps in the same fields they used to plough.",
        "We hold the hill. I'd like to hold a bit more than the hill.",
    },
    Done = {
        "A few less Defias in Westfall. A start.",
        "Your farmers can bring the carts through now.",
        "I lost count of the red masks, but they won't be back.",
        "That's the road clear as far as the Saldeans'.",
    },
    Target = { ["Defias Trapper"] = {
        "Westfall isn't yours, Defias.",
        "The Militia sends its regards.",
        "You've caught yourself something too big this time.",
        "How many farmers' dogs have you trapped out here?",
    },
        ["Defias Smuggler"] = {
            "Smuggle this, Defias.",
            "The coast's closed for business.",
            "What's in the crate? Never mind. It's ours now.",
            "VanCleef won't be paying you this week.",
        } },
}
N["Red Leather Bandanas"] = { faction = "Alliance",
    Accept = {
        "Red bandanas. I'll bring back plenty.",
        "You want the masks off their faces? Gladly.",
        "Every one I bring you is one less on the road.",
        "I'll need a bag. And something to hold my nose.",
    },
    Idle = {
        "Every Defias wears one of those red bandanas.",
        "I've got a bag full of red bandanas. Smells awful.",
        "The bandanas give them away. Every time.",
        "They all buy from the same tanner, and I want a word with him.",
        "I've got them tied to my pack like trophies.",
        "It's a strange thing to count, but it does add up.",
    },
    Done = {
        "Here, a pile of red bandanas. Burn them.",
        "Count them. Every one used to be on somebody.",
        "I'd wash my hands after touching those.",
        "That's a whole gang's worth of laundry.",
    },
}
N["Westfall Stew"] = { faction = "Alliance",
    Accept = {
        "Westfall Stew. Salma's making supper for the whole hill.",
        "Ingredients for a stew. I can do that.",
        "Do I want to know what the okra's for?",
        "I'll bring you the worst shopping basket in Westfall.",
    },
    Idle = {
        "Vulture meat, boar snouts and murloc eyes. Delicious.",
        "I hope Salma knows what she's doing with those murloc eyes.",
        "The Saldeans stayed when everyone else left. Brave folk.",
        "There's an eye in my pack, and it's looking up at me.",
        "I've carried worse, but never for supper.",
        "The fields are bad, so the pot takes what it gets.",
    },
    Done = {
        "Here, Salma. Enough for an army.",
        "There you are. I'll take a bowl, too.",
        "It smells better than it did in my bag.",
        "It's all there, eyes included.",
    },
}
N["The Defias Brotherhood"] = { faction = "Alliance",
    Accept = {
        "The Defias Brotherhood. Let's find out who's behind them.",
        "I'll get to the bottom of it, Gryan.",
        "Somebody's feeding them orders. I'll find out who.",
        "I'll follow it as far as it goes.",
    },
    Idle = {
        "Gryan says the Defias were stonemasons once. Stormwind never paid them.",
        "Someone's leading the Defias. Someone clever.",
        "The trail goes to Moonbrook. And under it.",
        "VanCleef. That name keeps coming up.",
        "They don't talk when you ask. They don't talk much when you insist, either.",
        "How do you hide a whole army? You dig.",
    },
    Done = {
        "VanCleef's gone, Gryan. The Brotherhood's broken.",
        "It's done. Westfall can breathe.",
        "There was a ship down there, Gryan. A whole ship.",
        "He was wronged, and he made everybody else pay for it. It's over.",
    },
    Target = { ["Edwin VanCleef"] = {
        "Gryan sent me, VanCleef.",
        "Westfall's done paying for your grudge.",
        "Your Brotherhood ends here, VanCleef.",
        "You built half of Stormwind, and this is what you'll be remembered for.",
    } },
}
N["The Missing Diplomat"] = { faction = "Alliance",
    Accept = {
        "A missing diplomat. I'll look into it.",
        "Quietly. Of course.",
        "I never heard a word of it, and I was never here.",
        "So he was taken. Who knew he was travelling?",
    },
    Idle = {
        "Somebody doesn't want this diplomat found.",
        "Every lead goes cold just as I reach it.",
        "Someone in Stormwind wants this kept quiet.",
        "I've been lied to in every tavern from here to Theramore.",
        "It's the polite ones who worry me.",
        "Someone paid good gold to make a man disappear.",
    },
    Done = {
        "I've found what I could. It isn't good.",
        "You won't like where it leads. I don't.",
        "Everybody knows a little, and they're all frightened.",
        "I followed him as far as the trail went. Somebody's sweeping up after themselves.",
    },
}
N["Dwarven Outfitters"] = { faction = "Alliance",
    Accept = {
        "Wolf meat for the outfitters. Simple enough.",
        "I'll be back before my ears freeze.",
        "Do you want it with the fur on or off?",
        "Wolves it is. I was getting cold just standing here.",
    },
    Idle = {
        "The wolves in Coldridge are tough as old boots.",
        "Tough wolf meat. They're not joking about the tough part.",
        "Cold valley, angry wolves. Welcome to Dun Morogh.",
        "They're the same colour as the snow. That's cheating.",
        "I can't feel my hands, but I think I'm holding meat.",
        "There's a pack over by the ridge. I can see their breath.",
    },
    Done = {
        "There's your meat. Still a bit frozen.",
        "I had to fight the wolf and the weather for that.",
        "There you go. I'd cook it twice.",
        "That's supper for the outfitters, then. Any left for me?",
    },
}
N["The Balance of Nature"] = { faction = "Alliance",
    Accept = {
        "The balance of nature. I'll do my part.",
        "Too many nightsabers and boars. I understand.",
        "I'll be quick, and I'll be kind.",
        "The forest asked nicely. That's rare enough.",
    },
    Idle = {
        "Shadowglen's out of balance. Too many young beasts.",
        "It feels wrong to hunt in Teldrassil, but it must be done.",
        "The conservator knows these woods better than anyone.",
        "Take no more than we were asked to.",
        "The young ones don't even run. That makes it harder.",
        "The glade's too full, and everything in it's hungry.",
    },
    Done = {
        "The balance is restored, Conservator. For now.",
        "The glade's quieter now. I said a few words for them.",
        "I took what the forest could spare, and no more.",
        "Will it hold this time, do you think?",
    },
    Target = { ["Young Nightsaber"] = {
        "Forgive me, little one.",
        "The balance asks for this. I'm sorry.",
        "You should have had the whole forest to run in.",
        "Close your eyes. I'll be quick.",
    },
        ["Young Thistle Boar"] = {
            "Too many of you, boar.",
            "Nothing personal, boar. Balance.",
            "You've rooted up half the glade already.",
            "There's no room left for you here, small one.",
        } },
}
N["Dragonkin Menace"] = { faction = "Alliance",
    Accept = {
        "Black dragonkin in the Steppes. I'll deal with them.",
        "I'll bring you proof. Scales, probably.",
        "How many of them are out there? You've stopped counting?",
        "I'll hunt them, Helendis. Somebody has to slow them down.",
    },
    Idle = {
        "The black dragonflight has its claws in the Burning Steppes.",
        "Black drakes and their whelps everywhere.",
        "Somebody's commanding these dragonkin. I want to know who.",
        "They walk like men, and they fight like something worse.",
        "There's one by those rocks, and it's seen us.",
        "Watch the whelps. They fetch their elders.",
    },
    Done = {
        "The dragonkin are thinned out. But someone's behind them.",
        "They were drilling. Dragonkin, drilling like soldiers.",
        "I've still got ash in my lungs, but it's done.",
        "You were right to worry. They're taking orders from someone.",
    },
}
N["The Great Masquerade"] = { faction = "Alliance",
    Accept = {
        "We'll unmask her in front of the whole court.",
        "Marshal Windsor knows the truth. Let's tell Stormwind.",
        "I'll walk beside him all the way to the keep.",
        "Let her look us in the eye and lie one more time.",
    },
    Idle = {
        "Lady Prestor isn't who she says she is.",
        "The whole court's been fooled. The regent too.",
        "Windsor bled for this truth. We won't waste it.",
        "Just watch her face when he says the name.",
        "There'll be guards at that door who aren't guards.",
        "She's had years to get comfortable. That's what'll undo her.",
    },
    Done = {
        "Onyxia's been unmasked. The court will never be the same.",
        "She dropped the pretty face in front of everyone. I'll never forget it.",
        "Windsor's gone. He got to say it, though. They all heard.",
        "Half the court guard were her own kind. We were lucky to walk out.",
    },
}
N["Drakefire Amulet"] = { faction = "Alliance",
    Accept = {
        "The amulet that lets us into her lair. Let's get it.",
        "I've got to fetch it from a dragon? Of course I do.",
        "Haleh's waited a long time for somebody to ask.",
        "Drakkisath's blood and a blue dragon's spell. I'll get it.",
    },
    Idle = {
        "Once we have the amulet, Onyxia's lair is open to us.",
        "Long road to this amulet. Worth every step.",
        "The blood has to be his. Nobody else's will do.",
        "Everybody who's worn one of these has walked into that cave.",
        "General Drakkisath isn't going to hold still for this.",
        "It's a strange thing, needing one dragon's help to reach another.",
    },
    Done = {
        "The Drakefire Amulet. Onyxia, we're coming.",
        "It's warm. Should it be warm?",
        "That's her front door key, more or less.",
        "I can feel her through it. She knows we've got one.",
    },
}
N["Verigan's Fist"] = { faction = "Alliance",
    Accept = {
        "Verigan's Fist. A hammer worthy of the Light.",
        "I'll find every piece of it, wherever they've ended up.",
        "Jordan can forge it, if I can bring him the makings.",
        "It's a knight's weapon. I'd better deserve it.",
    },
    Idle = {
        "This hammer has a long history. Time it was carried again.",
        "The Light will guide me to it. Soon.",
        "Every piece is somewhere worse than the last.",
        "Deadmines, Shadowfang, Blackfathom. They don't hand these out.",
        "I keep testing my swing. I want to be ready for it.",
        "They tell this story to every squire. I never thought I'd be in it.",
    },
    Done = {
        "Verigan's Fist. I'll carry it with honour.",
        "It's heavier than I expected. That's probably the point.",
        "Thank you, Jordan. I'll take it where it's needed.",
        "I walked a long way to earn this. I'd do it again.",
    },
}

---------------------------------------------------------------------------
-- Horde
---------------------------------------------------------------------------
N["Your Place In The World"] = { faction = "Horde",
    Accept = {
        "My place in the world. Let's find it.",
        "I've had worse welcomes. Where do I report?",
        "Gornek, is it? I'll find him.",
        "I'm ready. I've been ready for years.",
    },
    Idle = {
        "Every orc starts somewhere. The Valley of Trials is mine.",
        "I'm meant to report to Gornek. He's not hard to hear.",
        "They don't say much here. They just point.",
        "It's only a short walk, and it feels like a long one.",
        "Somebody's been through this gate before every battle we ever won.",
        "I've got a blade, two boots and one order. That's plenty.",
    },
    Done = {
        "I'm here, Gornek. Ready to work.",
        "They said you'd give me something to hit.",
        "I've come to earn it, not to ask for it.",
        "You wanted another pair of hands. Here they are.",
    },
}
N["Cutting Teeth"] = { faction = "Horde",
    Accept = {
        "Mottled boars. Good practice.",
        "If I can't manage a pig, I should go home.",
        "Just boars? All right. Just boars.",
        "They've got tusks. I've got an axe. Fair enough.",
    },
    Idle = {
        "The boars of the valley aren't much of a fight.",
        "Every young orc hunts these boars. Tradition.",
        "Durotar's boars are bad-tempered. Like everything here.",
        "One of them got me in the shin. Don't tell Gornek.",
        "I've started hearing them in my sleep.",
        "The rocks are hot, and the pigs are worse.",
    },
    Done = {
        "The boars are dealt with, Gornek.",
        "They fought harder than I thought they would. So did I.",
        "Anyone hungry? There's plenty of pork out there.",
        "I've still got all my teeth, too.",
    },
    Target = { ["Mottled Boar"] = {
        "Come on, boar. Show me your tusks.",
        "You'll do for a start, pig.",
        "I've been told you're where it all begins.",
        "Get up, pig. I need the practice.",
    } },
}
N["Vile Familiars"] = { faction = "Horde",
    Accept = {
        "Imps in the valley. Burning Blade work, I'd guess.",
        "I've smelled that green smoke. I'll put it out.",
        "They're in the cave at the back, aren't they? I knew it.",
        "We didn't cross a sea to have demons in the yard.",
    },
    Idle = {
        "These familiars are leftovers from the demon days.",
        "Little demons crawling round the caves.",
        "Someone's still summoning things in the Valley of Trials.",
        "They throw fire and giggle about it.",
        "My people gave this up. Somebody in that cave didn't.",
        "There's a light in there that isn't a torch.",
    },
    Done = {
        "The familiars are gone. Their masters aren't.",
        "There were more of them than there should have been.",
        "I broke a good few. Something deeper in was calling them.",
        "The cave's quiet, but I'd keep a guard on it.",
    },
    Target = { ["Vile Familiar"] = {
        "Back to the Nether with you, imp.",
        "Go home, little demon.",
        "Whoever's holding your leash, I'll be seeing them next.",
        "Laugh again. I want to know which one you are.",
    } },
}
N["Sarkoth"] = { faction = "Horde",
    Accept = {
        "Sarkoth. A big scorpion. Fine.",
        "It stung you and it's still out there? Not for long.",
        "You rest. I'll bring you its claw.",
        "Which way did it go? Up there? It would be.",
    },
    Idle = {
        "Sarkoth hides somewhere in the rocks round here.",
        "A scorpion with a name. Must be a big one.",
        "There's a shelf of rock up there. That's where I'd wait.",
        "Hana'zua took a bad sting. I'd better hurry.",
        "Follow the scrape marks. It drags that tail.",
        "If it's as big as he says, I'll hear it first.",
    },
    Done = {
        "Here's Sarkoth's claw. He won't sting anyone again.",
        "Lie still. It's dead, and here's the proof.",
        "It had a lair full of bones. Yours aren't in it.",
        "You did most of the work. I just finished it.",
    },
    Target = { ["Sarkoth"] = {
        "So you're Sarkoth. Not as big as I heard.",
        "Hana'zua wants your claw, Sarkoth.",
        "You should have finished the job when you stung him.",
        "I want the claw. You can keep the rest.",
    } },
}
N["Hidden Enemies"] = { faction = "Horde",
    Accept = {
        "The Burning Blade in our own city. I'll find them, Warchief.",
        "I'll wear their sign if I have to. I won't like it.",
        "They were under our feet this whole time?",
        "You'll have their names, Warchief, and then you'll have their heads.",
    },
    Idle = {
        "The Burning Blade's hiding in Ragefire Chasm, under the city itself.",
        "Thrall wants the cult found. Every last one.",
        "Traitors in Orgrimmar. It makes my blood boil.",
        "They've got a seal to get in. I've got one now, too.",
        "We drank that blood once. They want another cup.",
        "It gets hotter the closer we are to them.",
        "Somebody in the Cleft knows more than they're saying.",
    },
    Done = {
        "The cultists are dealt with, Warchief.",
        "Jergosh and Bazzalan are both dead, and the chasm's still burning.",
        "They bowed to demons a stone's throw from your throne. It's finished.",
        "I've watched my own people do this. I'd hoped never to see it again.",
    },
    Target = { ["Bazzalan"] = {
        "The Warchief knows about you, Bazzalan.",
        "Your cult ends in this chasm.",
        "Hooves and horns, right under the Warchief's floor. You've got nerve.",
        "You've been whispering to the wrong orcs, satyr.",
    },
        ["Jergosh the Invoker"] = {
            "Invoke this, Jergosh.",
            "Orgrimmar's no place for your demons, Jergosh.",
            "You'd sell us all back to the demons for a handful of fire.",
            "We threw off those chains, and you went looking for them.",
        } },
}
N["Plainstrider Menace"] = { faction = "Horde",
    Accept = {
        "Plainstriders. Big birds, small brains.",
        "How much trouble can a bird be?",
        "You want beaks. I won't ask what for.",
        "Sergra's picking the easy ones for me. I can tell.",
    },
    Idle = {
        "Plainstriders everywhere in the Barrens. Loud, stupid birds.",
        "Their beaks are sharper than they look.",
        "It just outran me. A bird just outran me.",
        "There's always another one over the next rise.",
        "I've got feathers in places I didn't know I had.",
        "I keep hearing them laugh. Birds shouldn't laugh.",
    },
    Done = {
        "Here's your beaks. I won't miss those birds.",
        "They kick. Nobody warned me that they kick.",
        "Count them. I ran half the Barrens for those.",
        "Have you got anything for me that doesn't peck?",
    },
}
N["Raptor Thieves"] = { faction = "Horde",
    Accept = {
        "Raptors causing trouble near the Crossroads. I'll deal with them.",
        "They steal silver? What does a raptor want with silver?",
        "I'll bring you heads. They've got plenty to spare.",
        "Somebody finally wants them dealt with. Good.",
    },
    Idle = {
        "The raptors here hunt in packs. Watch your back.",
        "Raptors are clever. Too clever.",
        "They're carrying off anything that shines. Watch your buckles.",
        "Look at the tracks. Four of them, and they're circling.",
        "That one tilted its head at me. It was thinking.",
        "There's a nest somewhere, and it's full of our supplies.",
    },
    Done = {
        "Raptor heads, as asked. They won't steal again.",
        "I found a soldier's pay packet in one of the nests.",
        "They laid an ambush. Raptors. For me.",
        "That should keep your wagons in one piece.",
    },
}
N["Kolkar Leaders"] = { faction = "Horde",
    Accept = {
        "The Kolkar leaders. Cut off the head and the body falls.",
        "Just him? I'll start with him, then.",
        "They've had the run of these oases long enough.",
        "Regthar wants proof. I'll bring him something he can't argue with.",
    },
    Idle = {
        "The Kolkar raid the Barrens whenever they like.",
        "Barak Kodobane leads the Kolkar. Not for long.",
        "Centaur everywhere. They think this land is theirs.",
        "He'll be near water. They always camp near water.",
        "You can hear the hooves a long way off.",
        "They fight each other until we turn up. Then they fight us.",
    },
    Done = {
        "The Kolkar have fewer leaders now.",
        "He shouted a lot, and then he stopped.",
        "The rest of them scattered when he went down.",
        "You can mark that oasis as ours for the night.",
    },
    Target = { ["Barak Kodobane"] = {
        "Your raids are over, Barak.",
        "The Horde sends its answer, Kodobane.",
        "You run this oasis? You ran this oasis.",
        "The tauren remember what your kind did. So do I.",
    } },
}
N["Lost in Battle"] = { faction = "Horde",
    Accept = {
        "I'll find her, Mankrik. One way or another.",
        "Tell me where you saw her last.",
        "You don't have to say any more. I'll look.",
        "I'd want somebody to do it for me.",
    },
    Idle = {
        "She was last seen near Bael Modan. I'll look there.",
        "Mankrik's been waiting so long.",
        "I hope I find her alive. I don't think I will.",
        "South, past the Crossroads. Broken huts and quilboar tracks.",
        "He fought until he dropped, and when he woke up she wasn't there.",
        "Everybody laughs about this until they've met him.",
    },
    Done = {
        "I'm sorry, Mankrik. I found her.",
        "She had her weapon in her hand, Mankrik. She didn't go quietly.",
        "I brought back what I could. I'm sorry it isn't more.",
        "I buried her facing the sunrise. I thought you'd want to know.",
    },
}
N["The Mindless Ones"] = { faction = "Horde",
    Accept = {
        "The mindless ones. I'll put them to rest.",
        "Somebody should do them the kindness. I'll go.",
        "They had the same graves we did. Just worse luck.",
        "Shadow Priest Sarvis doesn't waste any time, does he?",
    },
    Idle = {
        "These zombies were people once. Like me.",
        "Deathknell's full of the mindless. The lucky ones woke up.",
        "Some of us kept our minds. Some didn't.",
        "They turn round when you speak, and there's nobody there.",
        "I looked for a face I knew. I don't know if I hope to find one.",
        "It was luck. That's all that separates us.",
    },
    Done = {
        "The mindless are at rest, Executor.",
        "None of them said a word. I suppose they couldn't.",
        "It's done. I'd like not to do that again.",
        "They fell like they'd been waiting for it.",
    },
    Target = { ["Mindless Zombie"] = {
        "Rest now. You're better off.",
        "You'll never wake up like I did. Sorry.",
        "There's nobody in there, is there? Let's stop this, then.",
        "You've walked long enough.",
    } },
}
N["Rattling the Rattlecages"] = { faction = "Horde",
    Accept = {
        "Rattlecage skeletons. I'll quiet them down.",
        "They kept me awake in my coffin. I owe them.",
        "Bones first, questions later. All right.",
        "I'll put them back in a box where they belong.",
    },
    Idle = {
        "Skeletons rattling round Deathknell. Noisy things.",
        "I can hear my own knees, and I can hear theirs.",
        "You hit them, and they come apart. It's almost tidy.",
        "The Scourge left these behind. They never clean up after themselves.",
        "They've still got scraps of uniform on. Lordaeron's.",
        "One of them waved at me. I think it was just loose.",
    },
    Done = {
        "No more rattling. Done.",
        "They're in pieces. Small ones, so they won't get ideas.",
        "You can hear yourself think out there now.",
        "I swept up, even. You're welcome.",
    },
    Target = { ["Rattlecage Skeleton"] = {
        "Stop rattling, bones.",
        "I'll break you into a pile, skeleton.",
        "I've got the same bones as you, and I use mine better.",
        "Your master's forgotten you. I'd take the hint.",
    } },
}
N["The Hunt Begins"] = { faction = "Horde",
    Accept = {
        "The first hunt. The earth mother watches.",
        "I will take only what the village needs.",
        "My father hunted this grass. I know how it is done.",
        "Feathers and meat. I'll bring back both.",
    },
    Idle = {
        "Plainstriders on the plains of Mulgore. Our people have hunted them forever.",
        "A good hunt honours the beast.",
        "Stay low and keep the wind on your face.",
        "They are faster than they look. I respect that.",
        "I give thanks for each one. It takes a little longer, and it should.",
        "The grass is tall enough to hide a hunter who is patient.",
    },
    Done = {
        "The hunt is done. The earth mother provided.",
        "Nothing was wasted, Grull.",
        "The first one got away. The ones after it did not.",
        "There is enough here for every fire in the camp.",
    },
}
N["Warlord's Command"] = { faction = "Horde",
    Accept = {
        "Into Blackrock Spire. For the Warchief.",
        "Three of Rend's commanders. I'll find them.",
        "Goretooth wants three heads, and he'll get three.",
        "I've read the order. It's short, and I like it.",
    },
    Idle = {
        "Omokk, Vosh'gajin and Voone. The Warlord wants them all dead.",
        "Rend's documents could tell us everything.",
        "Blackrock Spire's full of Rend's traitors.",
        "Two trolls and an ogre. Rend isn't picky about his officers.",
        "They've got whole cities stacked up in this mountain.",
        "The papers could be on any desk in this place. Do ogres have desks?",
    },
    Done = {
        "The commanders are dead, Warlord. Here are the documents.",
        "They're dead, and their own orders gave them away.",
        "Read those, Warlord. He's been planning this for a long time.",
        "The lower Spire's short of officers tonight.",
    },
    Target = { ["Highlord Omokk"] = {
        "The Warlord wants your head, Omokk.",
        "They put the biggest one in charge. That's ogres for you.",
        "I've come a long way up some bad stairs for your head.",
        "Rend won't notice you're gone until he's hungry.",
    },
        ["Shadow Hunter Vosh'gajin"] = {
            "Your hexes won't save you, Vosh'gajin.",
            "The Smolderthorn bow to an orc now? That's a long fall.",
            "Turn me into a frog and I'll still come for you.",
            "Warlord Goretooth wrote your name down. I can read it from here.",
        },
        ["War Master Voone"] = {
            "Voone, the Horde has a message for you.",
            "You've trained them well. It won't be enough.",
            "You used to fight for your tribe. Now you fight for Rend's scraps.",
            "There's a price on you in Kargath, and it's a good one.",
        } },
}
N["The Champion of the Horde"] = { faction = "Horde",
    Accept = {
        "Find the champion. Rexxar, out in Desolace.",
        "I've heard the stories. I'll see if they're true.",
        "Desolace is a big place to lose one man in.",
        "If Thrall trusts him, that's enough for me.",
    },
    Idle = {
        "Rexxar wanders Desolace. Hard to pin down.",
        "The champion of the Horde. I'd like to meet him.",
        "Look for a bear. He'll be next to it.",
        "He walks up and down the whole road and doesn't wait for anyone.",
        "That big footprint could be him, or it could be Misha.",
        "They say he'd rather talk to animals. I can wait my turn.",
    },
    Done = {
        "Rexxar. At last.",
        "The Warchief's people sent me. They still need you.",
        "You're a hard man to find, and I think you like it that way.",
        "I've walked all over this dust for you, champion.",
    },
}

---------------------------------------------------------------------------
-- Anyone
---------------------------------------------------------------------------
N["The Green Hills of Stranglethorn"] = {
    Accept = {
        "The torn pages of Nesingwary's book. I'll find them.",
        "Pages all over the jungle. Fun.",
        "Who tears up a book in the middle of a jungle?",
        "I'll get them back. I want to know how it ends.",
    },
    Idle = {
        "Someone tore Nesingwary's book apart and scattered it across Stranglethorn.",
        "Every troll in the jungle seems to carry a page.",
        "Chapter one, chapter two. Where's chapter three?",
        "This page has got a bite out of it.",
        "I've started reading them out of order. It's better that way.",
        "My bags are nothing but loose paper.",
    },
    Done = {
        "Here, Barnil. All the pages. I think.",
        "Some of those are a little damp. It's a jungle.",
        "I read it on the way back. The tiger had it coming.",
        "Get a better binding next time, Barnil.",
    },
}
N["Attunement to the Core"] = {
    Accept = {
        "A core fragment from Molten Core. Let's go.",
        "Lothos wants a shard of it, and it only grows at the door.",
        "So I walk through one fire to get to a worse one.",
        "I'll fetch it. Keep that window of yours open.",
    },
    Idle = {
        "Lothos Riftwaker can send us straight into the Core, once we have the fragment.",
        "The fragment's right at the entrance. Past half of Blackrock Depths.",
        "It's only a bit of rock. It's just where they keep it.",
        "The Dark Irons aren't going to let us stroll past.",
        "I can feel the heat through the wall already.",
        "After this, we can skip the whole walk. That's worth a lot.",
    },
    Done = {
        "Attuned. The Firelord awaits.",
        "It burned right through my glove, Lothos. Here.",
        "So now I just step through the window?",
        "I've seen the door. I can't say I liked it.",
    },
}
N["Blackhand's Command"] = {
    Accept = {
        "Blackhand's Command. The way into Blackwing Lair.",
        "The orders were on a dead man. Good place to find them.",
        "It wants Drakkisath's brand, so it wants Drakkisath dead.",
        "A letter with a way in. Somebody was careless.",
    },
    Idle = {
        "Touch the orb, and Blackwing Lair opens to us.",
        "Nefarian's lair sits right at the top of the Spire.",
        "There's an orb behind the general's chair. That's the one.",
        "It'll mark my hand. I've decided not to mind.",
        "They brand their own people to open that door. That's Blackrock for you.",
        "It won't work for anyone who hasn't done the climb.",
    },
    Done = {
        "Blackwing Lair is open to us now.",
        "My palm still stings, but the door knows me.",
        "He won't be able to keep us out now.",
        "That's the brand. Don't ask me how it felt.",
    },
}
N["Seal of Ascension"] = {
    Accept = {
        "The Seal of Ascension. The key to the upper Spire.",
        "I'll find Vaelan's stones, every one of them.",
        "So Rend's people each carry a piece of the key. Clever.",
        "Three gems, an unfinished ring, and a dragon's fire. Is that all?",
    },
    Idle = {
        "Three gemstones from the lower Spire. Vaelan says that's only the start.",
        "The upper Spire belongs to Rend and the black dragons.",
        "I've turned out more ogre pockets than I care to say.",
        "Nobody gets up those stairs without the ring.",
        "The Smolderthorn have one, the Spirestone have one, the Bloodaxe have one.",
        "It has to be finished in dragonfire. That's the bit I'm not looking forward to.",
    },
    Done = {
        "The Seal of Ascension. The upper Spire is ours.",
        "It fits. That's a relief, after all that.",
        "That door won't argue with us anymore.",
        "I had a dragon breathe on it, and I'd like to sit down now.",
    },
}
N["The Scepter of the Shifting Sands"] = {
    Accept = {
        "The scepter that opens Ahn'Qiraj. This'll be a long road.",
        "It was broken in grief, and we've got to mend it.",
        "Three shards, held by three dragons. Who else has to be told?",
        "I'll carry it as far as I can. Somebody will carry it after me.",
    },
    Idle = {
        "Anachronos says the gates of Ahn'Qiraj must open again.",
        "The bronze dragons have been waiting a thousand years for this.",
        "Every step of this quest is older than our cities.",
        "Fandral threw it at a dragon's feet and walked away. I've thought about that a lot.",
        "One shard's in Nefarian's keeping. He won't lend it.",
        "I'm running errands for dragons who remember the first war.",
        "There's a gong at the end of this, and a great many bugs.",
    },
    Done = {
        "The scepter is whole. The gates of Ahn'Qiraj will open.",
        "Every shard's back where it was. I'm almost afraid to hold it.",
        "A thousand years, and it still fits together.",
        "You'd better get your armies ready. I'm going to ring that gong.",
    },
}
N["Redemption"] = {
    Accept = {
        "Tirion Fordring wants to redeem his son. I'll help.",
        "I'll sit a while first. Tell me about him, Tirion.",
        "If the boy can still be reached, I'll reach him.",
        "You lost your name for doing right. I'd like to help you get something back.",
    },
    Idle = {
        "Tirion lost everything for an orc's sake. He still believes in honour.",
        "His son leads the Scarlet Crusade in Hearthglen.",
        "He lives in a hut by the river. He used to be a lord.",
        "There's a good man buried under that red tabard somewhere.",
        "The boy thinks his father's dead. Somebody lied to him.",
        "I've met knights with less honour than that old hermit.",
    },
    Done = {
        "Tirion's task is done. For now.",
        "I've done what you asked, old man. Don't give up on him.",
        "I think he'll remember you, if somebody gives him the chance.",
        "It isn't over. I'll come back when you're ready.",
    },
}
N["In Dreams"] = {
    Accept = {
        "Into Hearthglen. For Tirion's son.",
        "I'll need a red tabard and a straight face.",
        "I'll show him what you kept. He'll have to listen.",
        "I'll bring him back to you, Tirion. I'll try.",
    },
    Idle = {
        "Taelan Fordring commands the Scarlets at Hearthglen. Tirion's own blood.",
        "Isillien won't let Taelan go easily.",
        "If he knows his father's alive, he'll come. I'm sure of it.",
        "We have to get him out past his own men.",
        "He's Highlord of all this, and he can't walk out the gate.",
        "I've got a family's whole past in my pack.",
    },
    Done = {
        "Taelan is gone. Tirion has lost his son.",
        "He was coming home to you. He'd made up his mind.",
        "Isillien did it. He murdered him for wanting to leave.",
        "I'm sorry. He remembered you, at the end.",
    },
    Target = { ["Grand Inquisitor Isillien"] = {
        "Tirion's son is avenged today, Isillien.",
        "Your Crusade ends here, Inquisitor.",
        "He only wanted to go home, and you killed him for it.",
        "You call that faith? He had more of it than you ever did.",
    } },
}
