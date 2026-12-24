--[[
    Monologue Data Module: The World's Leaders
    PURE DATA TABLE. Target one of these figures and press Greet, Say something or Taunt:
    the line comes from here, picked for the figure and for who you are.

    Data.Leaders["Name"] = {
        faction = "Alliance" | "Horde" | nil,      -- nil for neutral figures
        names = { other names the client may show },
        Greet = { Own = {...}, Other = {...}, Any = {...}, Alliance = {...}, Horde = {...},
                  Races = { Dwarf = {...} }, Classes = { PALADIN = {...} } },
        Say = {...}, Taunt = {...},                 -- same layout
    }
    Own: said by the leader's own faction. Other: said by the other side. Any: anyone (the
    neutral figures use it). Races / Classes: race and class file names. Taunt on your own
    leader is loyal ribbing, never treason.

    WoW Forever canon only: Classic Azeroth. Bolvar rules as regent for the boy king Anduin
    while the true king is missing; Malfurion sleeps in the Dream; Dalaran lies in ruins.
    Plain English: the race accent is added on top.
--]]

local Data = MonologueEngine.Data
Data.Leaders = Data.Leaders or {}
local L = Data.Leaders

---------------------------------------------------------------------------
-- Alliance
---------------------------------------------------------------------------

L["Highlord Bolvar Fordragon"] = { faction = "Alliance", names = { "Bolvar Fordragon", "Bolvar" },
    Greet = {
        Own = { "Highlord Fordragon. Stormwind is in good hands.", "My lord regent. At your service.",
            "Highlord. The city holds, thanks to you.", "Lord Fordragon. Any orders for me?" },
        Other = { "Fordragon. You hold the throne for a child.", "Regent Bolvar. We meet at last.",
            "The Highlord himself. I expected a bigger guard.", "Bolvar. Your king's seat is still empty." },
        Races = {
            Human = { "My lord. Stormwind's people thank you for holding things together." },
            Dwarf = { "Highlord. Ironforge stands with Stormwind, as ever." },
            Gnome = { "Highlord. Gnomeregan's people haven't forgotten Stormwind's help." },
            NightElf = { "Highlord Fordragon. Darnassus sends its regards." },
            Orc = { "Fordragon. My people burned this city once." },
        },
        Classes = { PALADIN = { "Highlord. The Light keeps you, brother of the Silver Hand." } },
    },
    Say = {
        Own = { "The regent looks like he hasn't slept in a month.", "Bolvar keeps the kingdom running while the king is missing.",
            "Lady Prestor is always at his side. I don't like it.", "He carries a crown that isn't his. Carries it well." },
        Other = { "So this is who runs Stormwind. A regent and a boy.", "The Alliance's great defender, standing in a throne room.",
            "Their king vanished and they made a paladin mind the shop.", "Fordragon's a hard man. I'll give him that." },
        Races = {
            Human = { "Stormwind owes that man more than it knows." },
            Orc = { "The Horde razed this city in the First War. They rebuilt it bigger." },
        },
        Classes = { PALADIN = { "A paladin on the throne. The Light picked a steady hand." } },
    },
    Taunt = {
        Own = { "With respect, my lord, that advisor of yours could use a leash.", "Begging your pardon, Highlord. You look tired.",
            "Your guards are half asleep, my lord. Just saying.", "Highlord, the Stockade's full again. Shall I find you more cells?" },
        Other = { "Fordragon, a regent is just a caretaker with a sword.", "Your king ran off, Bolvar. You should've followed him.",
            "Stormwind's walls are high. Your guard is thin.", "Bolvar, you sit on a throne that isn't yours." },
        Races = {
            Orc = { "Orcs burned Stormwind once, Fordragon. We remember the way in." },
            Troll = { "Your city has walls, human. Trolls are patient." },
            Scourge = { "Your Light didn't save Lordaeron, Fordragon. It won't save you." },
            Tauren = { "You guard a stone city, Fordragon. The land itself guards mine." },
        },
    },
}

L["Anduin Wrynn"] = { faction = "Alliance", names = { "King Anduin Wrynn", "Prince Anduin Wrynn", "Anduin" },
    Greet = {
        Own = { "Your Majesty. It's an honor.", "Young king. Stormwind is proud of you.",
            "Your Highness. Are they treating you well?", "Good day, Your Majesty. I serve the crown." },
        Other = { "So you're the boy king.", "Little king. Your guards are nervous.",
            "A child on Stormwind's throne. Hello, little one.", "Prince Anduin. I bring no harm to a child." },
        Races = { Human = { "Your Majesty. Your father would be proud of you." } },
    },
    Say = {
        Own = { "He's young for a crown. He'll grow into it.", "The boy king, and all of Stormwind on his shoulders.",
            "The regent rules for him until the king comes home.", "He listens more than he speaks. Good sign in a king." },
        Other = { "The Alliance's king is a child. Says a lot.", "A little boy in a big throne room.",
            "Even the Horde doesn't fight children.", "Fordragon does the ruling. The boy just sits there." },
        Classes = { PRIEST = { "The lad has a gentle way about him. He'd make a fine priest." } },
    },
    Taunt = {
        Own = { "Your Majesty, you'll need a bigger crown in a few years.", "Sit up straight, Your Majesty. The nobles are watching.",
            "No sneaking out of the keep tonight, Your Majesty.", "Your Majesty, the regent says eat your greens." },
        Other = { "Run along, little king. The grown-ups are talking.", "Your crown's too big for you, boy.",
            "Go find your father, little prince. Oh, that's right.", "A child king for a child kingdom." },
    },
}

L["Lady Katrana Prestor"] = { faction = "Alliance", names = { "Katrana Prestor", "Lady Prestor" },
    Greet = {
        Own = { "Lady Prestor. My lady.", "Always at court, my lady. Do you never rest?",
            "My lady. The nobles speak highly of you.", "A pleasure, I'm sure, Lady Prestor." },
        Other = { "Lady Prestor. The power behind the throne, they say.", "My lady. I hear you whisper in the regent's ear.",
            "Prestor. Your eyes are cold for a courtier.", "Lady Prestor. I don't trust you either." },
    },
    Say = {
        Own = { "Nobody knows where Lady Prestor came from. Strange, that.", "She has the whole court wrapped around her finger.",
            "Something about her isn't right. I can't put my finger on it.", "She smiles, but her eyes never do." },
        Other = { "That woman runs Stormwind more than the regent does.", "Prestor wants something. Courtiers always do.",
            "A noblewoman from nowhere, advising the throne.", "I'd watch my back around that one." },
        Races = {
            Dwarf = { "Something about her smells of smoke and old caves." },
            NightElf = { "There is a wrongness in her that no dress can hide." },
        },
        Classes = {
            PRIEST = { "The Light pulls away from that woman. I can feel it." },
            PALADIN = { "The Light recoils near her. Something is hidden there." },
        },
    },
    Taunt = {
        Own = { "My lady, the Stormwind nobles are getting very rich under you.", "Lady Prestor, who exactly are your family?",
            "Your advice to the regent is very convenient for you, my lady.", "My lady, I've never once seen you eat." },
        Other = { "Prestor, your smile is full of teeth.", "Whisper in my ear and I'll bite back, Prestor.",
            "The Alliance's real ruler, in a nice dress.", "One day the mask slips, Prestor." },
    },
}

L["King Magni Bronzebeard"] = { faction = "Alliance", names = { "Magni Bronzebeard", "Magni" },
    Greet = {
        Own = { "King Magni. Ironforge stands strong.", "Your Majesty. The forges burn bright today.",
            "King Bronzebeard. An honor to stand in your hall.", "Hail, King Magni. The Alliance is grateful." },
        Other = { "Bronzebeard. Your mountain is very loud.", "The dwarf king. Smaller than I expected.",
            "Magni Bronzebeard. Your hall smells of ale and iron.", "King of Ironforge. We meet on your stone." },
        Races = {
            Dwarf = { "My king. Ironforge stands, and so do I.", "My king. Khaz Modan is yours, and I'm yours." },
            Gnome = { "Your Majesty. My people owe you our homes, since Gnomeregan." },
            Orc = { "Bronzebeard. My grandfather fought yours in the Second War." },
        },
        Classes = { PALADIN = { "My king. The Light keeps the mountain and its king." } },
    },
    Say = {
        Own = { "The king hasn't been the same since Moira ran off with Thaurissan.", "Magni keeps the Great Forge burning day and night.",
            "Three Bronzebeard brothers, and he's the one who stayed home.", "That's a king who'd fight beside you, not behind you." },
        Other = { "The dwarf king, sitting on a throne next to a forge.", "Bronzebeard's people dig too deep. Everyone says so.",
            "His daughter married into the Dark Iron clan. Must sting.", "He runs his kingdom like a tavern. Loud and warm." },
        Races = {
            Dwarf = { "The Dark Irons took Moira. One day we'll bring her home." },
            Gnome = { "Without Magni, my people would be living in tents." },
        },
    },
    Taunt = {
        Own = { "My king, your beard has more grey in it than last year.", "Your Majesty, the brewers say you owe them money.",
            "King Magni, you could stand to come out of the hall now and then.", "Your Majesty, Brann sends his regards. From wherever he is." },
        Other = { "Bronzebeard, your daughter left you for a Dark Iron.", "Your mountain will fall like Gnomeregan did, Magni.",
            "Drink up, Magni. You'll need it.", "King of a hole in the ground, Bronzebeard." },
        Races = {
            Orc = { "We held Grim Batol once, Bronzebeard. We could again." },
            Troll = { "The Amani hunted your cousins in the hills, dwarf king." },
            Scourge = { "Your mountain is just a big tomb waiting for its dead, Magni." },
        },
    },
}

L["High Tinker Mekkatorque"] = { faction = "Alliance", names = { "Gelbin Mekkatorque", "Mekkatorque" },
    Greet = {
        Own = { "High Tinker. A pleasure.", "How goes the work, Mekkatorque?",
            "Greetings, High Tinker. The Alliance is lucky to have you.", "Any new inventions today, High Tinker?" },
        Other = { "The gnome king. In a dwarf's city.", "Mekkatorque. King of a lost city.",
            "Greetings, little king. Where's your crown?", "The High Tinker. I've heard about your machines." },
        Races = {
            Gnome = { "High Tinker. One day we'll walk Gnomeregan's halls again.", "High Tinker. Your people stand ready." },
            Dwarf = { "High Tinker. Ironforge is glad to have the gnomes as guests." },
        },
    },
    Say = {
        Own = { "He trusted Thermaplugg, and Thermaplugg sold out Gnomeregan.", "The High Tinker lost his whole city to troggs and fallout.",
            "He's drawing up plans to take Gnomeregan back. I'd like to see that.", "Brilliant mind. Even if his city glows green now." },
        Other = { "The gnomes flooded their own city with poison. Clever people.", "A king with no kingdom, living on the dwarves' charity.",
            "He's busy tinkering while his home rots.", "Tiny king, big plans. That's gnomes for you." },
        Races = {
            Gnome = { "Thermaplugg will answer for what he did. The High Tinker will see to it." },
        },
    },
    Taunt = {
        Own = { "High Tinker, maybe don't let the next adviser near the controls.", "Gnomeregan's still glowing, High Tinker. Any day now?",
            "With respect, High Tinker, I'd sleep better if you labelled the buttons.", "Your workshop just made a noise, High Tinker. A bad one." },
        Other = { "Mekkatorque, your city glows in the dark.", "You poisoned your own home, little king.",
            "Thermaplugg played you like a fiddle, Mekkatorque.", "King of the troggs now, are we?" },
        Races = {
            Troll = { "Little gnome king. You'd fit in a cooking pot." },
            Orc = { "Even goblins don't blow up their own cities, gnome." },
        },
    },
}

L["Tyrande Whisperwind"] = { faction = "Alliance", names = { "High Priestess Tyrande Whisperwind", "Tyrande" },
    Greet = {
        Own = { "High Priestess. Elune's light on you.", "Lady Whisperwind. It's an honor.",
            "High Priestess. The Sentinels keep the forest well.", "Ishnu-alah, High Priestess." },
        Other = { "Whisperwind. The moon priestess herself.", "High Priestess. Your Sentinels shoot first.",
            "Tyrande. Ten thousand years and still fighting.", "Lady Whisperwind. Ashenvale says hello." },
        Races = {
            NightElf = { "Mother Moon guide you, High Priestess.", "High Priestess. The Sentinels stand ready." },
            Human = { "High Priestess. Your people's help at Hyjal won't be forgotten." },
            Orc = { "Whisperwind. We fought side by side at Hyjal, once." },
            Tauren = { "High Priestess. The Earth Mother and the Moon walk together." },
        },
        Classes = {
            PRIEST = { "High Priestess. Elune and the Light shine on the same night." },
            DRUID = { "High Priestess. The Arch Druid sleeps, but the druids still serve." },
        },
    },
    Say = {
        Own = { "She's waited ten thousand years. Malfurion's still asleep in the Dream.", "She led the Sentinels when the world was young.",
            "Tyrande fought the Legion at Hyjal and won.", "She rules Darnassus while Malfurion dreams." },
        Other = { "The night elves have lived longer than my whole people's history.", "Her Sentinels have been bleeding us in Ashenvale for years.",
            "That's the woman who sends archers after our loggers.", "She's beautiful and terrible. Like the moon." },
        Races = {
            NightElf = { "Our High Priestess carries all of us. Elune watches over her." },
            Orc = { "Grom killed their demigod. They've never forgiven us." },
        },
        Classes = { DRUID = { "Malfurion sleeps, so she carries the whole people herself." } },
    },
    Taunt = {
        Own = { "High Priestess, Malfurion's been napping a while now.", "With respect, Lady Whisperwind, the tree's very tall. The stairs are worse.",
            "High Priestess, Darnassus could use a few more inns.", "Ten thousand years and you still look young. Share the secret." },
        Other = { "Whisperwind, your husband's been asleep for years. Wake him up.", "Ashenvale's trees are ours now, priestess.",
            "Your moon goddess won't save your forests, Tyrande.", "Ten thousand years old and still losing ground." },
        Races = {
            Orc = { "Grom Hellscream cut down your Cenarius, priestess.", "We'll log every tree in Ashenvale, Whisperwind." },
            Tauren = { "Your people forget the land belongs to all of us, priestess." },
            Scourge = { "Immortal, are you? Not anymore, elf." },
        },
    },
}

L["Arch Druid Fandral Staghelm"] = { faction = "Alliance", names = { "Fandral Staghelm", "Fandral" },
    Greet = {
        Own = { "Arch Druid. The forest thanks you.", "Peace of the wild to you, Staghelm.",
            "Teldrassil grows strong under you, Arch Druid.", "Greetings, Arch Druid. Any word from the Dream?" },
        Other = { "Staghelm. The night elves' grumpy druid.", "Arch Druid. Your tree is very big.",
            "Fandral Staghelm. I hear you don't like strangers.", "Greetings, Arch Druid. Your Cenarion friends send nothing." },
        Races = {
            NightElf = { "Arch Druid. Teldrassil shelters us all." },
            Tauren = { "Arch Druid. Hamuul sends his regards from Thunder Bluff." },
        },
        Classes = { DRUID = { "Arch Druid. The Cenarion Circle stands with you.", "Arch Druid. The wild answers when you call." } },
    },
    Say = {
        Own = { "He grew Teldrassil without the dragons' blessing. Some say it shows.", "His son Valstann died at Silithus fighting the qiraji.",
            "The Arch Druid speaks for the druids while Malfurion sleeps.", "Staghelm's a proud one. Proud and stubborn." },
        Other = { "That's the druid who planted a giant tree on the ocean.", "He hates the Horde more than most elves. And that's saying something.",
            "The night elf druid in charge while their real leader dreams.", "He's got a cold look. Like a winter forest." },
        Races = {
            NightElf = { "Teldrassil's roots grow sick in places. Don't say so to him." },
            Tauren = { "He doesn't like tauren druids. Hamuul has told me." },
        },
        Classes = { DRUID = { "The Arch Druid lost his son at Ahn'Qiraj. It hardened him." } },
    },
    Taunt = {
        Own = { "Arch Druid, the tree's leaning a bit to the left.", "With respect, Arch Druid, you could smile sometimes.",
            "The furbolgs down below are getting worse, Staghelm.", "The Dragon Aspects are still waiting for your apology, Arch Druid." },
        Other = { "Staghelm, your tree is sick and everyone knows it.", "No blessing from the dragons, Fandral? Shame.",
            "You hide in a tree, druid. We'll find a big axe.", "Fandral, your son died in Silithus for nothing." },
        Races = {
            Tauren = { "Your druids learned from us, now you look down on us, Staghelm." },
            Orc = { "Plant a thousand trees, druid. We'll cut them all." },
        },
    },
}

L["Lady Jaina Proudmoore"] = { faction = "Alliance", names = { "Jaina Proudmoore", "Jaina", "Lady Proudmoore" },
    Greet = {
        Own = { "Lady Proudmoore. Theramore is lucky to have you.", "Lady Jaina. An honor.",
            "Lady Proudmoore. The marsh treats you well, I hope.", "Greetings, my lady. Theramore stands." },
        Other = { "Lady Proudmoore. The Warchief speaks well of you.", "Jaina Proudmoore. The human who keeps the peace.",
            "Lady Jaina. Theramore and Durotar are still friends, I hope.", "Proudmoore. Your peace still holds." },
        Races = {
            Human = { "Lady Proudmoore. Lordaeron's survivors owe you their lives." },
            Orc = { "Lady Jaina. Thrall trusts you. That's enough for me." },
        },
        Classes = { MAGE = { "Lady Proudmoore. Antonidas taught you well.", "Archmage. The Kirin Tor live on in you." } },
    },
    Say = {
        Own = { "She brought the refugees across the sea to Kalimdor.", "She made peace with the orcs. Not everyone likes that.",
            "Her father attacked Durotar, and she let him fall. Hard choice.", "She studied in Dalaran before it fell." },
        Other = { "The only human the Warchief trusts.", "She fought beside us at Hyjal against the Legion.",
            "Her father came to kill us. She chose peace instead.", "A mage who keeps her word. Rare thing." },
        Races = {
            Human = { "Theramore is the only human city on Kalimdor. She built it from the marsh up." },
            Orc = { "Thrall and Proudmoore stopped a war with a handshake." },
        },
        Classes = { MAGE = { "Dalaran lies in ruins, and she's one of the few archmages left." } },
    },
    Taunt = {
        Own = { "My lady, you could pick a drier spot than a swamp next time.", "Lady Proudmoore, the mosquitos here are the size of gryphons.",
            "My lady, Stormwind's nobles think you're too friendly with the orcs.", "Lady Jaina, the walls are lovely. Shame about the bog." },
        Other = { "Proudmoore, your father knew how to treat orcs.", "Your peace is a paper wall, Jaina.",
            "Run back to your swamp, little mage.", "Your Kirin Tor are dust, Proudmoore." },
        Races = {
            Scourge = { "You fled Lordaeron, Proudmoore. We didn't get to." },
            Troll = { "Theramore's walls wouldn't stop a raptor, mage." },
        },
    },
}

---------------------------------------------------------------------------
-- Horde
---------------------------------------------------------------------------

L["Thrall"] = { faction = "Horde", names = { "Warchief Thrall" },
    Greet = {
        Own = { "Warchief. Lok'tar.", "Warchief Thrall. Strength and honor.",
            "Hail, Warchief. The Horde stands with you.", "Warchief. I'm ready for whatever you need." },
        Other = { "Thrall. The Warchief himself.", "So you're Thrall. Your Horde keeps us busy.",
            "Warchief. Your people built a fine city.", "Thrall. Jaina speaks well of you." },
        Races = {
            Orc = { "Lok'tar ogar, Warchief. Durotar is strong." },
            Troll = { "Warchief. The Darkspear remember who saved us." },
            Tauren = { "Warchief. The Earth Mother walks with you." },
            Scourge = { "Warchief. The Forsaken serve the Horde." },
            Human = { "Thrall. I hear you were raised at Durnholde." },
        },
        Classes = { SHAMAN = { "Warchief. The spirits speak well of you.", "Warchief. The elements answer you." } },
    },
    Say = {
        Own = { "He freed the orcs from the camps. All of them.", "The Warchief carries the Doomhammer. He earned it.",
            "Son of Durotan. Raised a slave, now he leads us all.", "He brought us across the sea to a new home." },
        Other = { "That's the orc who broke out of Durnholde.", "The orcs' Warchief. Quieter than I thought.",
            "He made peace with Jaina. The only orc who would.", "He led the Horde away from the demons. I'll grant him that." },
        Races = {
            Orc = { "We were lost in the camps until the Warchief came." },
            Human = { "Blackmoore raised him as a slave. Blackmoore made a mistake." },
            Troll = { "He came for the Darkspear when the sea witch had us. We don't forget." },
        },
        Classes = { SHAMAN = { "The Warchief brought the old ways of the shaman back to the orcs." } },
    },
    Taunt = {
        Own = { "Warchief, your armor's getting a bit tight around the middle.", "Warchief, the grunts say you work too hard.",
            "Warchief, Orgrimmar's walls could use another coat of red.", "With respect, Warchief, the hammer's bigger than your temper." },
        Other = { "Thrall, you were a slave once. Remember that.", "A gladiator for Blackmoore. That's all you'll ever be.",
            "Your Horde is a pack of beasts, Thrall.", "Your peace won't last, Warchief." },
        Races = {
            Human = { "Durnholde should have kept you, Thrall.", "Back to the camps, Thrall. We kept them warm for you." },
            Dwarf = { "My clan fought your Horde in the Second War, Thrall. We'll do it again." },
            NightElf = { "Your Horde cuts down our forests, Warchief." },
        },
    },
}

L["Vol'jin"] = { faction = "Horde", names = { "Vol'jin" },
    Greet = {
        Own = { "Vol'jin. The Darkspear honor you.", "Shadow Hunter. Good to see you.",
            "Chieftain Vol'jin. The Horde is lucky to have you.", "Vol'jin. The spirits are with you." },
        Other = { "Vol'jin. The troll chief himself.", "Shadow Hunter. I don't trust trolls.",
            "Greetings, troll. Your Echo Isles are still lost.", "Vol'jin. Your voodoo doesn't scare me." },
        Races = {
            Troll = { "Chieftain. The Darkspear stand with you.", "Vol'jin. Sen'jin's son leads us well." },
            Orc = { "Vol'jin. The Darkspear honor the Horde." },
            Tauren = { "Vol'jin. The Earth Mother welcomes the Darkspear." },
        },
        Classes = {
            SHAMAN = { "Shadow Hunter. The loa watch you." },
            PRIEST = { "Shadow Hunter. The loa favor you." },
        },
    },
    Say = {
        Own = { "His father Sen'jin died so the Darkspear could reach Kalimdor.", "Zalazane took the Echo Isles. Vol'jin hasn't forgotten.",
            "He swore the Darkspear to Thrall. The Horde got stronger for it.", "A shadow hunter. He sees more than he says." },
        Other = { "That's the troll who keeps the Darkspear loyal to Thrall.", "They say he walks with the loa.",
            "The trolls lost their islands to a mad witch doctor.", "Quiet one. The quiet ones are the worst." },
        Races = {
            Troll = { "The Echo Isles will be ours again. Vol'jin promised." },
        },
    },
    Taunt = {
        Own = { "Vol'jin, the Echo Isles won't take themselves back, mon.", "Chieftain, you could smile once in a while.",
            "Vol'jin, those tusks need a polish.", "Shadow Hunter, your mask scares the grunts." },
        Other = { "Vol'jin, you lost your islands to a witch doctor.", "Your father died in a murloc cave, troll.",
            "The Darkspear are just Thrall's servants.", "Run back to Sen'jin Village, troll." },
        Races = {
            NightElf = { "Your ancestors were savages, troll. You still are." },
            Dwarf = { "Wildhammers fought trolls for a thousand years, Vol'jin." },
        },
    },
}

L["Cairne Bloodhoof"] = { faction = "Horde", names = { "High Chieftain Cairne Bloodhoof", "Cairne" },
    Greet = {
        Own = { "High Chieftain. The Earth Mother keeps you.", "Cairne Bloodhoof. An honor.",
            "High Chieftain. Thunder Bluff stands tall.", "Greetings, Cairne. The plains are quiet today." },
        Other = { "Cairne Bloodhoof. The old bull himself.", "High Chieftain. I mean no harm on your bluffs.",
            "Bloodhoof. Your people are peaceful, they say.", "Greetings, Cairne. Your tauren fight well." },
        Races = {
            Tauren = { "High Chieftain. The Earth Mother walks with you.", "Father Bloodhoof. Mulgore is safe." },
            Orc = { "High Chieftain. The Horde owes you much." },
            Troll = { "Cairne. Your wisdom keeps the Horde steady." },
        },
        Classes = {
            DRUID = { "High Chieftain. The Cenarion Circle sends respect." },
            SHAMAN = { "High Chieftain. The spirits sing of you." },
        },
    },
    Say = {
        Own = { "Thrall helped him drive the centaur off the plains.", "He's old as the hills, and still the strongest tauren alive.",
            "Cairne keeps the Horde's heart honest.", "He brought the tauren together on these bluffs." },
        Other = { "The tauren were nomads until he gave them a city.", "That old bull could break a man in half.",
            "They say he's the wisest one in the Horde.", "Thunder Bluff's chieftain. Gentle, until he isn't." },
        Races = {
            Tauren = { "The Grimtotem say he's weak. They're wrong." },
        },
    },
    Taunt = {
        Own = { "High Chieftain, your mane's getting a little thin.", "Cairne, you could slow down a bit. You're not young.",
            "High Chieftain, the elevators make me seasick.", "With respect, Cairne, Magatha is plotting again." },
        Other = { "Cairne, you're an old cow on a hill.", "Your bluffs won't keep you safe, Bloodhoof.",
            "The centaur nearly finished you, Cairne. We might too.", "Old bull, they should put you out to pasture." },
        Races = {
            NightElf = { "You walk with the orcs who killed Cenarius, Bloodhoof." },
            Human = { "Your Horde friends burned our kingdoms, Cairne." },
        },
    },
}

L["Baine Bloodhoof"] = { faction = "Horde", names = { "Baine" },
    Greet = {
        Own = { "Baine Bloodhoof. Your father is proud of you.", "Greetings, Baine. Bloodhoof Village is safe.",
            "Baine. Mulgore is lucky to have you.", "Hail, Baine. Your father's strength is in you." },
        Other = { "Baine. Cairne's son.", "The young Bloodhoof. Watching the village, are you?",
            "Greetings, Baine. You look like your father.", "Baine Bloodhoof. Mulgore's quiet today." },
        Races = { Tauren = { "Baine. The village is safe while you watch it." } },
    },
    Say = {
        Own = { "One day he'll lead the tauren. Cairne trained him well.", "He keeps the village while his father keeps the bluffs.",
            "The son of a great chieftain. He carries it well.", "He's gentle. Like his father was, young." },
        Other = { "Cairne's son. Big, like the old bull.", "The tauren heir. Looks calm enough.",
            "He watches over a village of farmers and hunters.", "One day he'll lead them. If the Grimtotem let him." },
    },
    Taunt = {
        Own = { "Baine, your father says you need to eat more.", "Baine, the kodos are smarter than the guards here.",
            "Your father's horns were bigger at your age, Baine.", "Baine, Mulgore's grass needs cutting." },
        Other = { "Baine, your father's getting old. So will you.", "A chieftain's son with no war to fight.",
            "Your village has no walls, Baine.", "Go home, calf. Your father's calling." },
    },
}

L["Magatha Grimtotem"] = { faction = "Horde", names = { "Elder Crone Magatha Grimtotem", "Magatha" },
    Greet = {
        Own = { "Elder Crone. Greetings.", "Magatha. The Grimtotem are busy, I see.",
            "Elder Crone. The spirits are restless today.", "Magatha. I mean no harm." },
        Other = { "Magatha Grimtotem. Your clan hates outsiders.", "Elder Crone. I hear you're ambitious.",
            "Greetings, Magatha. Your Grimtotem attacked my friends.", "Magatha. Your eyes are always counting." },
        Races = {
            Tauren = { "Elder Crone. The Earth Mother sees what's in your heart." },
        },
        Classes = { SHAMAN = { "Elder Crone. The spirits are cold around you." } },
    },
    Say = {
        Own = { "She wants Cairne's seat. Everyone knows it.", "The Grimtotem don't like the Horde. She's no different.",
            "Magatha smiles at Cairne and plots behind his back.", "Watch her. She's patient, and she's waiting." },
        Other = { "The Grimtotem kill outsiders in Stonetalon.", "That old crone is trouble for the tauren.",
            "She's got her eye on Thunder Bluff's throne.", "A shaman with a long memory and short patience." },
        Races = { Tauren = { "The Grimtotem would drive us all off the bluffs if she could." } },
    },
    Taunt = {
        Own = { "Elder Crone, Cairne's not going anywhere. Sorry.", "Magatha, your plots are written all over your face.",
            "Your clan's killing people in Stonetalon, Elder Crone.", "Elder Crone, plotting again? It's very early." },
        Other = { "Magatha, your clan is a pack of thieves.", "Grimtotem, back to your mountain.",
            "You'll never sit on Cairne's throne, crone.", "Your spirits don't like you either, Magatha." },
    },
}

L["Arch Druid Hamuul Runetotem"] = { faction = "Horde", names = { "Hamuul Runetotem", "Hamuul" },
    Greet = {
        Own = { "Arch Druid. Peace on you.", "Hamuul Runetotem. The plains are green today.",
            "Arch Druid. Elder Rise is calm.", "Greetings, Arch Druid. The wild thanks you." },
        Other = { "Hamuul. The tauren druid.", "Arch Druid. Malfurion taught you, I hear.",
            "Greetings, Runetotem. The Cenarion Circle is busy.", "Hamuul. A druid who walks with the Horde." },
        Races = {
            Tauren = { "Arch Druid. The Earth Mother shines through you." },
            NightElf = { "Arch Druid. Malfurion chose his student well." },
        },
        Classes = { DRUID = { "Arch Druid. The Circle stands with you.", "Arch Druid. Moonglade misses you." } },
    },
    Say = {
        Own = { "He learned from Malfurion himself. The first tauren druid.", "He keeps the druids of Thunder Bluff together.",
            "Hamuul sees further than most of the elders.", "The Arch Druid and the night elves talk. It keeps the peace." },
        Other = { "He was taught by the night elves. Strange path for a tauren.", "The Horde's druid. Wise, they say.",
            "Fandral doesn't trust him. Malfurion did.", "An Arch Druid, sitting on a bluff with the Horde." },
        Classes = { DRUID = { "Malfurion trained him. The Dream still speaks to him, I'd guess." } },
    },
    Taunt = {
        Own = { "Arch Druid, you could tidy up the moonwells a bit.", "Hamuul, the elves are still grumpy about you.",
            "Arch Druid, your robes have grass stains.", "Hamuul, Fandral sends no regards. As usual." },
        Other = { "Hamuul, you learned from the elves and ran to the Horde.", "A druid for orcs. Malfurion would weep.",
            "Your Arch Druid title came from our people, Hamuul.", "Runetotem, your plains will burn." },
        Races = {
            NightElf = { "Malfurion taught you, tauren. And you walk with his killers' kin." },
        },
    },
}

L["Lady Sylvanas Windrunner"] = { faction = "Horde", names = { "Sylvanas Windrunner", "Sylvanas", "Lady Sylvanas" },
    Greet = {
        Own = { "My Lady. The Forsaken are yours.", "Lady Sylvanas. Victory for the Forsaken.",
            "My Lady. Undercity is quiet tonight.", "Lady Windrunner. I'm at your service." },
        Other = { "Windrunner. The banshee queen.", "Sylvanas. You used to be a hero.",
            "Lady Sylvanas. Your throne is beneath a dead city.", "Windrunner. I've heard the stories." },
        Races = {
            Scourge = { "My Queen. You freed us. We won't forget.", "Dark Lady. The Forsaken stand ready." },
            NightElf = { "Windrunner. Our high elf cousins say you were their finest ranger." },
            Human = { "Ranger-General. Quel'Thalas remembers your courage." },
            Orc = { "Lady Sylvanas. The Horde welcomes the Forsaken." },
        },
        Classes = { HUNTER = { "Ranger-General. Your bow was a legend in Quel'Thalas." } },
    },
    Say = {
        Own = { "She broke free of the Scourge and brought us with her.", "She leads the Forsaken from beneath Lordaeron's ruins.",
            "Her apothecaries are working on something. Nobody knows what.", "She was Ranger-General of Quel'Thalas once." },
        Other = { "Arthas killed her and made her a banshee. Now she rules the dead.", "The Horde let the Forsaken in. Strange friends.",
            "Her apothecaries are brewing a plague. Count on it.", "She's colder than Lordaeron's winters." },
        Races = {
            Scourge = { "She gave us our will back. That's worth everything." },
            Human = { "Lordaeron's capital is a crypt, and she sits under it." },
        },
        Classes = { PRIEST = { "There's no Light left in her. Just will." } },
    },
    Taunt = {
        Own = { "My Lady, the sewer smell is very strong this week.", "The apothecaries keep blowing things up, my Lady.",
            "Varimathras is looking at you funny again, my Lady.", "With respect, my Lady, a little sunlight wouldn't hurt." },
        Other = { "Windrunner, you were a hero. Now you're a corpse with a crown.", "Your queendom is a sewer, Sylvanas.",
            "Arthas killed you once, banshee. Others can finish it.", "Hiding under Lordaeron, Sylvanas? Coward's throne." },
        Races = {
            Human = { "You rule the ruins of my people's capital, banshee.", "Lordaeron was ours, Sylvanas. You're squatting." },
            NightElf = { "The high elves were our cousins, banshee. You shame them." },
        },
        Classes = { PALADIN = { "The Light will put you to rest, banshee. Gently or not." } },
    },
}

L["Varimathras"] = { faction = "Horde", names = { "Varimathras" },
    Greet = {
        Own = { "Varimathras. The Lady's servant.", "Dreadlord. Keep your hands where I can see them.",
            "Varimathras. Still here, I see.", "Lord Varimathras. Greetings." },
        Other = { "A dreadlord in the Horde. Of course.", "Varimathras. The Legion's left you behind.",
            "Dreadlord. Sylvanas keeps you on a short leash.", "Varimathras. I know what you are." },
        Classes = {
            WARLOCK = { "Dreadlord. Your kind and mine know each other well." },
            PALADIN = { "Demon. The Light sees you plainly." },
        },
    },
    Say = {
        Own = { "A Nathrezim, serving the Dark Lady. I'd keep an eye on him.", "His brother Balnazzar haunts Stratholme.",
            "She spared him so he'd serve. Demons don't serve forever.", "He smiles a lot for a slave." },
        Other = { "The Forsaken keep a demon at court. Bold.", "Varimathras will betray her. Dreadlords always do.",
            "A dreadlord in Undercity. The Horde trusts that?", "The Legion's servants never truly change sides." },
        Races = { Scourge = { "He'll turn on her. And we'll be ready." } },
    },
    Taunt = {
        Own = { "Varimathras, the Lady's watching you. So am I.", "Bow lower, demon. She likes that.",
            "Varimathras, your brother's playing priest in Stratholme.", "Dreadlord, your wings need a dusting." },
        Other = { "Varimathras, you lost your brothers and your master.", "Back to the Twisting Nether, dreadlord.",
            "A demon on a leash. How sad.", "Your Legion abandoned you, Varimathras." },
    },
}

L["Eitrigg"] = { faction = "Horde", names = { "Eitrigg" },
    Greet = {
        Own = { "Eitrigg. Strength and honor, old warrior.", "Greetings, Eitrigg. The Warchief values you.",
            "Eitrigg. You've seen more battles than anyone here.", "Hail, Eitrigg." },
        Other = { "Eitrigg. The orc who was spared.", "Greetings, Eitrigg. You owe a paladin your life.",
            "Eitrigg. An old warrior in Thrall's hall.", "Hail, orc. Tirion told me about you." },
        Races = { Orc = { "Eitrigg. Your wisdom guides the Warchief." } },
        Classes = { PALADIN = { "Eitrigg. Tirion Fordring still speaks of you." } },
    },
    Say = {
        Own = { "A paladin spared him once. Lost everything for it.", "He's old, but he still speaks for the Warchief.",
            "Eitrigg left the Horde when it lost its way. Thrall brought him back.", "He's fought in every war since the Dark Portal." },
        Other = { "Tirion Fordring was exiled for saving that orc.", "Honor's a strange thing. A paladin and an orc, friends.",
            "Even the Horde has old warriors worth respecting.", "He knows what Tirion gave up for him." },
        Classes = { PALADIN = { "Tirion chose mercy for this orc and paid with his title." } },
    },
    Taunt = {
        Own = { "Eitrigg, you're getting slow, old one.", "Eitrigg, your war stories get longer every year.",
            "Old man, the Warchief's waiting.", "Eitrigg, you need a nap." },
        Other = { "Eitrigg, a paladin ruined his life for you. Worth it?", "You should've died in Lordaeron, old orc.",
            "Old Eitrigg, the war passed you by.", "Your best days are long gone, orc." },
    },
}

---------------------------------------------------------------------------
-- Neutral figures
---------------------------------------------------------------------------

L["Tirion Fordring"] = { names = { "Highlord Tirion Fordring" },
    Greet = {
        Any = { "Tirion Fordring. An honor to meet you.", "Greetings, Fordring. Your lake is the only quiet spot in the Plaguelands.",
            "Sir Tirion. They say you were a great paladin.", "Fordring. You keep to yourself out here." },
        Races = {
            Orc = { "Tirion Fordring. Eitrigg told me what you did for him." },
            Human = { "Lord Fordring. Lordaeron's last true paladin, some say." },
            Scourge = { "Fordring. You remember the Lordaeron I lived in." },
        },
        Classes = { PALADIN = { "Lord Fordring. The Light never left you, whatever they said." } },
    },
    Say = {
        Any = { "They stripped his title for sparing an orc.", "His son Taelan serves the Scarlet Crusade.",
            "He lives alone in a hut by a lake, in the middle of the Plaguelands.", "A paladin in exile, still holding to the Light." },
        Races = {
            Orc = { "He saved an orc's life and lost his own for it." },
            Human = { "Lordaeron threw away its best paladin over one act of mercy." },
        },
        Classes = { PALADIN = { "The Silver Hand cast him out. The Light didn't." } },
    },
    Taunt = {
        Any = { "Fordring, fishing's not much of a crusade.", "A lonely old paladin by a lake.",
            "Tirion, the Scarlet Crusade has your son.", "Your exile suits you, Fordring." },
    },
}

L["Baron Revilgaz"] = { names = { "Revilgaz" },
    Greet = {
        Any = { "Baron Revilgaz. Business is good, I hope.", "Greetings, Baron. Booty Bay is lively.",
            "Baron. Any work for a capable sort?", "Revilgaz. The Cartel's man in Stranglethorn." },
    },
    Say = {
        Any = { "He runs Booty Bay for the Steamwheedle Cartel.", "The Blackwater Raiders keep him busy.",
            "Every coin in this town passes his desk.", "A goblin baron, counting gold and pirates." },
    },
    Taunt = {
        Any = { "Baron, your town smells of fish and money.", "Revilgaz, the pirates own half your docks.",
            "Your guards cost more than they're worth, Baron.", "Count your gold, Revilgaz. I'll wait." },
    },
}

L["Gazlowe"] = { names = { "Gazlowe" },
    Greet = {
        Any = { "Gazlowe. Ratchet looks busy.", "Greetings, Gazlowe. Got any work?",
            "Gazlowe. The goblin who built Orgrimmar.", "Hey, Gazlowe. Business good?" },
        Horde = { "Gazlowe. Thrall says hello." },
    },
    Say = {
        Any = { "He built Orgrimmar for Thrall. For a price, of course.", "Ratchet's run by the Steamwheedle Cartel. He's the boss.",
            "Gazlowe would sell you sand in the Barrens.", "A goblin who keeps his word. Mostly." },
        Horde = { "The Horde trusts Gazlowe. Mostly." },
    },
    Taunt = {
        Any = { "Gazlowe, your boats leak.", "Gazlowe, you'd sell your own mother.",
            "Your prices are a crime, Gazlowe.", "Ratchet's a dump, Gazlowe. A profitable one." },
    },
}

---------------------------------------------------------------------------
-- More lines, joined to the pools above (same layout: Greet / Say / Taunt, then Own / Other / Any)
---------------------------------------------------------------------------
local L = {}

L["Anduin Wrynn"] = {
    Greet = {
        Own = { "The Alliance stands behind you, Your Majesty.", "Good morning, young king. Stormwind's well guarded today.", "Your Majesty. Your father would be proud." },
        Other = { "Young prince. Nobody here means you harm.", "Hello, boy. Your guards are watching me very closely.", "Prince Anduin. You're braver than your guards." },
    },
    Say = {
        Own = { "He reads more than most scholars in the cathedral.", "The boy king asks good questions. That's a start.", "He misses his father. You can see it." },
        Other = { "Their whole kingdom waits on a boy to grow up.", "He's the only Wrynn left in the keep.", "Somebody should tell the boy the world is bigger than Stormwind." },
    },
    Taunt = {
        Own = { "Your crown slipped again, Your Majesty.", "Highness, Archbishop Benedictus says you've been skipping lessons.", "The cooks say you've been raiding the pantry, Your Majesty." },
        Other = { "Your regent fights your battles, boy.", "A crown and a nursemaid. Some king.", "Go back to your lessons, little prince." },
    },
}

L["Highlord Bolvar Fordragon"] = {
    Greet = {
        Own = { "Highlord. The guard is ready for your word.", "My lord regent. Stormwind's walls are sound.", "Lord Fordragon. The Light keep you." },
        Other = { "Highlord. Your guards look nervous.", "Regent. I'll keep my blade sheathed.", "Bolvar Fordragon. Your reputation reaches the Barrens." },
    },
    Say = {
        Own = { "He hasn't had a full night's sleep since the king went missing.", "He's a paladin of the Silver Hand. Holds the line like one.", "The whole kingdom leans on him. He hasn't buckled yet." },
        Other = { "A paladin holding a boy's throne. Tough job.", "He's honest. Too honest for that court of his.", "The Alliance's best soldier, stuck behind a desk." },
    },
    Taunt = {
        Own = { "Highlord, the nobles are asking for more taxes again.", "My lord, your armor's very shiny for a man who sits all day.", "Highlord, I'd check your advisor's references if I were you." },
        Other = { "Bolvar, your court is rotten and you can't smell it.", "Your nobles are fat and your guard is thin.", "Keep the seat warm, regent. It's all you're good for." },
    },
}

L["Lady Katrana Prestor"] = {
    Greet = {
        Own = { "My lady. You look very well rested.", "Lady Prestor. The regent's in good company, I see.", "Your court is always so well informed, my lady." },
        Other = { "Prestor. Your guards are very well fed.", "Lady. Your smile doesn't reach your eyes.", "You're never far from the throne, are you, Lady Prestor?" },
    },
    Say = {
        Own = { "She's from Alterac, she says. No one remembers her there.", "Funny how every decision goes her way.", "The Highlord listens to her too closely." },
        Other = { "She's got Bolvar's ear. That should worry them.", "I'd bet my last coin she's hiding something.", "She's too clever for that court." },
    },
    Taunt = {
        Own = { "Your teeth are very white, my lady. Very sharp too.", "Lady Prestor, the smell of sulfur follows you about.", "You never seem to blink, my lady." },
        Other = { "Lady Prestor, you look like you'd eat your own guests.", "Prestor, your court of snakes will turn on you.", "Your mask's slipping, my lady." },
    },
}

L["King Magni Bronzebeard"] = {
    Greet = {
        Own = { "King Magni. Your forge burns bright.", "Ironforge's hospitality is legendary, Your Majesty.", "King Bronzebeard. May your hall never go cold." },
        Other = { "Bronzebeard. I'll keep my hands where you can see them.", "Magni. Your guards are very short and very angry.", "King of the dwarves. Nice hall." },
    },
    Say = {
        Own = { "He sends Brann off digging and worries the whole time.", "His people dig for the truth of where they came from.", "The king's a warrior first. You can tell." },
        Other = { "The dwarf king, holding court in a mountain.", "They say he can drink a whole tavern dry.", "His daughter's with the Dark Irons now. That's got to hurt." },
    },
    Taunt = {
        Own = { "The Great Forge needs a good clean, my king.", "King Magni, the gnomes are rearranging Tinker Town again.", "My king, you've ale in your beard." },
        Other = { "Your daughter chose Thaurissan, Bronzebeard. Think about why.", "A king who hides in a mountain.", "Your forge is loud. Your army's small." },
    },
}

L["High Tinker Mekkatorque"] = {
    Greet = {
        Own = { "High Tinker. Gnomeregan will be ours again.", "Mekkatorque. Your people trust you still.", "Ironforge is lucky to have your gnomes, High Tinker." },
        Other = { "Your city's in poor shape, I hear, High Tinker.", "Mekkatorque. Small king, big hat.", "The High Tinker. Clever people, gnomes." },
    },
    Say = {
        Own = { "He spends every waking hour on plans to retake the city.", "He'll get Gnomeregan back. Gnomes don't give up.", "The gnomes still follow him, even after everything." },
        Other = { "A gnome king, living in a dwarf city.", "He listened to Thermaplugg. That's all you need to know.", "Clever people, gnomes. Not always wise." },
    },
    Taunt = {
        Own = { "High Tinker, your hat's on fire again.", "Mekkatorque, the explosions in Tinker Town are keeping the dwarves awake.", "Maybe test the next invention outside the city, High Tinker." },
        Other = { "Your city's a poisoned hole, little king.", "Mekkatorque, your gadgets are toys.", "You lost a whole city. To troggs." },
    },
}

L["Tyrande Whisperwind"] = {
    Greet = {
        Own = { "The moon is bright tonight, High Priestess.", "Lady Whisperwind. Elune keep you and Malfurion both.", "The Sentinels honor you, High Priestess." },
        Other = { "High Priestess. Call off your archers, please.", "Tyrande. You've lived longer than my whole bloodline.", "Whisperwind. I come in peace. Mostly." },
    },
    Say = {
        Own = { "She's led the Sisters of Elune since before the Sundering.", "She hasn't seen Malfurion awake in a long time.", "When she speaks, the Sentinels listen." },
        Other = { "She'd send every orc in Ashenvale back to Durotar if she could.", "She's older than most mountains.", "Her people fought demons long before ours were born." },
    },
    Taunt = {
        Own = { "The owls in Darnassus never shut up, High Priestess.", "Lady Whisperwind, the Sentinels shoot a little too often.", "With respect, High Priestess, your husband sleeps like a log." },
        Other = { "Your goddess has gone quiet, priestess.", "Ten thousand years and you still can't hold Ashenvale.", "Your Sentinels bleed as easily as anyone." },
    },
}

L["Arch Druid Fandral Staghelm"] = {
    Greet = {
        Own = { "Arch Druid. Teldrassil grows taller every season.", "Staghelm. The Cenarion Circle remembers your service.", "Peace of the grove to you, Staghelm." },
        Other = { "Staghelm. I hear you don't care for outsiders.", "Arch Druid. Your grove's very quiet.", "Fandral. Your tree is impressive. I'll give you that." },
    },
    Say = {
        Own = { "He's never forgiven the qiraji for his son.", "He leads the druids while Malfurion dreams. Not everyone's happy about it.", "He planted Teldrassil to bring back the night elves' immortality." },
        Other = { "That elf would burn Thunder Bluff if he could.", "He hates the Horde. Hates it.", "The night elves' most bitter druid." },
    },
    Taunt = {
        Own = { "Arch Druid, the furbolgs in Teldrassil keep going mad. Coincidence?", "Staghelm, the tree's got a cough.", "You could share the spotlight with Malfurion when he wakes, Arch Druid." },
        Other = { "Staghelm, Silithus took your son. We'll take your tree.", "Your tree's sick, druid. Everyone knows it.", "A druid who's lost his way." },
    },
}

L["Lady Jaina Proudmoore"] = {
    Greet = {
        Own = { "Lady Jaina. Theramore's walls look sound.", "The Alliance owes you a great deal, my lady.", "Jaina. The Kirin Tor would be proud." },
        Other = { "Lady Proudmoore. Thrall speaks of you warmly.", "Jaina. The Horde remembers Hyjal.", "Lady Jaina. Theramore and the Horde are at peace, still." },
    },
    Say = {
        Own = { "She studied under Antonidas in Dalaran.", "She keeps the peace with the orcs. Stormwind doesn't like it.", "Theramore's her city. Built from nothing on a swamp." },
        Other = { "She chose peace over her own father.", "The only human who treats the Horde fairly.", "Jaina and Thrall. Odd friends." },
    },
    Taunt = {
        Own = { "Theramore smells like a wet dog, my lady.", "Lady Jaina, the Stormwind nobles are calling you an orc-lover again.", "Lady Proudmoore, you've got bog on your hem." },
        Other = { "Daelin died hating us, Proudmoore. Maybe he knew something.", "Your peace is just a pause, Jaina.", "Theramore's guards would run from a kobold." },
    },
}

L["Thrall"] = {
    Greet = {
        Own = { "Warchief. Your Horde is strong.", "Thrall. Orgrimmar is proud today.", "Warchief. The spirits walk with you." },
        Other = { "Thrall. I'll keep the peace if you will.", "Warchief. Your grunts are staring at me.", "Thrall, son of Durotan. We meet." },
    },
    Say = {
        Own = { "He named Orgrimmar after Orgrim Doomhammer. The old Warchief.", "Thrall's a shaman. The elements listen to him.", "He listens to the Horde. All of it, even the trolls and the dead." },
        Other = { "Blackmoore raised him as a gladiator. Big mistake.", "He's calmer than any orc I've met.", "Thrall freed his people from the camps. I'll give him that." },
    },
    Taunt = {
        Own = { "Warchief, Orgrimmar's dust gets everywhere.", "Thrall, the grunts are betting on how long you'll keep that cloak clean.", "Warchief, Gazlowe wants paying for the city again." },
        Other = { "Blackmoore taught you everything you know, Thrall.", "Your camps are empty and your Horde's full of thugs.", "Durotar is a desert, Warchief. Fitting." },
    },
}

L["Vol'jin"] = {
    Greet = {
        Own = { "The Darkspear stand with you, Vol'jin.", "Shadow Hunter. The loa are kind today.", "Vol'jin. Sen'jin's son, and a fine chief." },
        Other = { "Vol'jin. I'll mind my manners.", "Shadow Hunter. You're watching me.", "Troll chief. We meet." },
    },
    Say = {
        Own = { "The Darkspear swore to Thrall when he saved them from the sea witch.", "He walks with the loa. The trolls follow him for it.", "Vol'jin speaks for the Darkspear in Orgrimmar." },
        Other = { "The Darkspear owe Thrall everything.", "He's a shadow hunter. They talk to spirits.", "The Echo Isles were theirs once." },
    },
    Taunt = {
        Own = { "Vol'jin, your trolls keep stealing the grunts' rations.", "Shadow Hunter, your mask's on crooked.", "Vol'jin, Zalazane's still sitting on your island." },
        Other = { "The Echo Isles fell to one witch doctor, Vol'jin. One.", "The Darkspear are Thrall's pets.", "Your loa don't scare me, Vol'jin." },
    },
}

L["Cairne Bloodhoof"] = {
    Greet = {
        Own = { "The winds are kind to Thunder Bluff today, High Chieftain.", "Cairne. Your people honor you.", "May the Earth Mother walk with you, Cairne." },
        Other = { "Cairne. I come in peace to your bluffs.", "High Chieftain. You're bigger than I'd heard.", "Bloodhoof. Your city's very high up." },
    },
    Say = {
        Own = { "He was old when Thrall came to Kalimdor. Still is.", "The Horde's conscience, some call him.", "He'd give his life for any tauren. Any of us." },
        Other = { "That's the tauren who took his people into the Horde.", "The old bull's still the strongest tauren alive.", "The Grimtotem would love to see him fall." },
    },
    Taunt = {
        Own = { "Magatha's smiling at you again, High Chieftain. That's never good.", "Cairne, you're older than the bluffs.", "The wind up here is very cold, High Chieftain." },
        Other = { "Old bull. Your best years are behind you.", "Cairne, the Grimtotem will finish what the centaur started.", "Your Horde of cows is slow, Bloodhoof." },
    },
}

L["Baine Bloodhoof"] = {
    Greet = {
        Own = { "Baine. The village is in good hands.", "Baine Bloodhoof. The hunters speak well of you.", "Baine. Your father sends his love, I'm sure." },
        Other = { "Baine. I'm only passing through your village.", "Young Bloodhoof. You've your father's eyes.", "Baine. Your plains are beautiful." },
    },
    Say = {
        Own = { "He'll be High Chieftain one day. He's ready.", "Baine knows every family in the village by name.", "He's strong like Cairne, and calmer." },
        Other = { "The tauren heir. Quiet and big.", "He keeps Bloodhoof Village safe from the quilboar.", "He'll lead them one day. Whether he wants to or not." },
    },
    Taunt = {
        Own = { "Baine, your village smells of kodo.", "Baine, the plainstriders are outrunning your hunters.", "Your father still calls you 'the little one', Baine." },
        Other = { "A prince of cows, guarding a village of tents.", "Baine, your village burns easy.", "Your father won't live forever, Baine." },
    },
}

L["Magatha Grimtotem"] = {
    Greet = {
        Own = { "The spirits speak to you, I hear, Elder Crone.", "Magatha. Your counsel's sought on the bluffs.", "Peace on you, Elder Crone." },
        Other = { "Magatha. Your Grimtotem guard you well.", "Elder Crone. I'll watch my back.", "Magatha Grimtotem. Plotting already?" },
    },
    Say = {
        Own = { "Her clan never wanted to join the Horde.", "She sits on Cairne's council and smiles too much.", "The Grimtotem take what they want from Stonetalon." },
        Other = { "The tauren's most dangerous shaman.", "She'd sell Cairne out in a heartbeat.", "Her eyes never stop moving." },
    },
    Taunt = {
        Own = { "Cairne's very healthy, Elder Crone. Sorry.", "Magatha, your Grimtotem keep scaring the tourists.", "That smile isn't fooling anyone, Magatha." },
        Other = { "Your clan hates everyone, Magatha. Including you.", "Crone, you'll die waiting for that throne.", "Your Grimtotem are bandits in feathers." },
    },
}

L["Arch Druid Hamuul Runetotem"] = {
    Greet = {
        Own = { "Moonglade remembers you, Hamuul.", "Hamuul. Malfurion would be proud.", "The plains thank you, Arch Druid Runetotem." },
        Other = { "Your Cenarion friends say hello, Hamuul.", "Hamuul. You're a druid of two worlds.", "Peace of the grove on you, Runetotem." },
    },
    Say = {
        Own = { "He trains the druids of Thunder Bluff himself.", "Hamuul brought the Cenarion Circle and the tauren together.", "He's never once raised his voice. Never needed to." },
        Other = { "Malfurion trusted him. That says a lot.", "The tauren's first Arch Druid.", "He sits with night elves in Moonglade. A tauren." },
    },
    Taunt = {
        Own = { "The young druids keep turning into bears in the bank, Arch Druid.", "Hamuul, the moonwell's got leaves in it.", "Your staff's covered in moss, Arch Druid." },
        Other = { "Hamuul, Malfurion's asleep. Nobody's listening to you now.", "A cow with an elf's title.", "Runetotem, your grove's on borrowed land." },
    },
}

L["Lady Sylvanas Windrunner"] = {
    Greet = {
        Own = { "The Royal Apothecary Society works hard for you, my Lady.", "Dark Lady. The Scourge will fall.", "Undercity's yours, my Lady, and so am I." },
        Other = { "Lady Sylvanas. Your eyes are very red.", "Windrunner. I'll keep my distance.", "Sylvanas. Quel'Thalas remembers you." },
    },
    Say = {
        Own = { "She tore the Forsaken free of Arthas's grip.", "The Dark Lady trusts no one. She's right not to.", "She took Lordaeron's throne room for the Forsaken." },
        Other = { "She hates the Scourge more than she loves the Horde.", "Her rangers were the best in Quel'Thalas.", "The Forsaken would die for her. Again." },
    },
    Taunt = {
        Own = { "My Lady, the bats in the Undercity keep stealing hats.", "Dark Lady, your banshees keep wailing during dinner.", "You could smile, my Lady. Once. For morale." },
        Other = { "Your elves wouldn't recognize you, Windrunner.", "Arthas made you. Remember that.", "A dead queen ruling dead people. What a kingdom." },
    },
}

L["Varimathras"] = {
    Greet = {
        Own = { "Varimathras. The Lady's still watching you.", "Dreadlord. Behave yourself in her hall.", "Varimathras. Your master's in a good mood today." },
        Other = { "Dreadlord. Your kind wrecked Lordaeron.", "The Legion left you behind, didn't it, Varimathras?", "That leash looks tight, dreadlord." },
    },
    Say = {
        Own = { "She broke his brothers and kept him. Smart.", "He smiles at her back. Not at her face.", "Don't ever turn your back on a dreadlord." },
        Other = { "The Forsaken keep a demon at court. Mad.", "Dreadlords spread the plague. And now one's a courtier.", "He'll turn on her. It's in his nature." },
    },
    Taunt = {
        Own = { "Varimathras, your wings are molting.", "Dreadlord, the Lady's very fond of her sword. Remember that.", "Varimathras, Balnazzar wears red now. Very fetching." },
        Other = { "Your Legion's gone, dreadlord. You're a pet.", "A demon on a short leash.", "Varimathras, your brothers are dead or hiding." },
    },
}

L["Eitrigg"] = {
    Greet = {
        Own = { "Eitrigg. Honor to you, old warrior.", "Eitrigg. Thrall listens to you.", "Old warrior. Good to see you on your feet." },
        Other = { "Eitrigg. I've heard about the paladin.", "Old orc. Tirion Fordring still speaks of you.", "Eitrigg. A warrior with a debt." },
    },
    Say = {
        Own = { "He left the Horde when it turned to demons. Came back when Thrall cleaned it up.", "He's fought in more wars than most orcs ever see.", "Eitrigg has the Warchief's ear." },
        Other = { "Tirion lost his title saving that orc.", "An old orc with a long memory.", "Honor runs deep in that one." },
    },
    Taunt = {
        Own = { "Eitrigg, your war stories get longer every time.", "Old one, you creak when you walk.", "Eitrigg, the young grunts can't keep up with your stories." },
        Other = { "Eitrigg, a human saved your life. How's that feel?", "You hid from the Horde once, old orc.", "Old orc, the war's moved on." },
    },
}

L["Tirion Fordring"] = {
    Greet = {
        Any = { "Tirion. The Light hasn't forgotten you.", "Fordring. The fish are biting, I hope.", "Sir Tirion. Your lake's peaceful." },
    },
    Say = {
        Any = { "He spared Eitrigg's life and lost his lands for it.", "The Silver Hand cast him out. They were wrong.", "He fishes by the lake and watches the Plaguelands rot. It must eat at him." },
    },
    Taunt = {
        Any = { "Fordring, the fish are smarter than the Scarlet Crusade.", "Tirion, the Plaguelands could use a paladin. Get up.", "Fishing, Fordring? The Scourge isn't." },
    },
}

L["Baron Revilgaz"] = {
    Greet = {
        Any = { "Baron. The bay's full of ships today.", "Revilgaz. Any word on the pirates?", "Baron. Your balcony's got a fine view." },
    },
    Say = {
        Any = { "Booty Bay's neutral. As long as the Baron's paid.", "The Blackwater Raiders cause him no end of trouble.", "He sits on his balcony and counts ships." },
    },
    Taunt = {
        Any = { "Baron, your guards take bribes from both sides.", "Revilgaz, the sharks get more business than you.", "Baron, the pirates are laughing at you." },
    },
}

L["Gazlowe"] = {
    Greet = {
        Any = { "Gazlowe. Ratchet's docks are busier every time I come.", "Gazlowe. Any work for honest folk?", "Gazlowe. Counting coins again?" },
    },
    Say = {
        Any = { "Ratchet's boats go to Booty Bay. For a fee.", "Gazlowe built half of Orgrimmar.", "He'll sell to anyone. Horde, Alliance, pirates." },
    },
    Taunt = {
        Any = { "Gazlowe, your boat to Booty Bay leaks like a sieve.", "Gazlowe, the Southsea pirates are robbing you blind.", "Gazlowe, Orgrimmar's walls are cracking. Refund?" },
    },
}

for name, more in pairs(L) do
    local entry = Data.Leaders[name]
    if type(entry) == "table" then
        for mode, sides in pairs(more) do
            entry[mode] = type(entry[mode]) == "table" and entry[mode] or {}
            for side, lines in pairs(sides) do
                local pool = type(entry[mode][side]) == "table" and entry[mode][side] or {}
                local seen = {}
                for _, line in ipairs(pool) do seen[line] = true end
                for _, line in ipairs(lines) do
                    if not seen[line] then pool[#pool + 1] = line; seen[line] = true end
                end
                entry[mode][side] = pool
            end
        end
    end
end
