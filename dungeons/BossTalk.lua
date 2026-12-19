--[[
    Monologue Data Module: Boss Talk (Greet and Say something to a boss)
    PURE DATA TABLE. Adds Greet and Say pools to every boss in dungeons/BossLore.lua: target
    a boss (or press while its scene plays) and press Greet or Say something. Greet speaks to
    the boss; Say something is a remark about it, for the room. Taunt keeps BossLore's lines.

    T["Instance Name"] = {
        ["Boss Name"] = {
            Greet = { "line", ... },                    -- a plain list is Any
            Say = { Any = {...}, Races = {...}, Classes = {...}, Alliance = {...}, Horde = {...} },
        },
    }
    Data.BossLoreShared.Greet / .Say: lines with {boss}, used if a boss has none.

    Tokens: {boss}, {dungeon}. Plain English: the race accent is added on top.
    WoW Forever canon only: Classic Azeroth and Forever's own places.
--]]

local Data = MonologueEngine.Data
local T = {}

T["Ragefire Chasm"] = {
    ["Taragaman the Hungerer"] = {
        Greet = { "Taragaman. The Burning Blade's pet demon.", "So you're the hungry one under Orgrimmar.", "Greetings, demon. You're a long way from the Nether." },
        Say = { Any = { "A demon living under the Warchief's city. Nobody noticed?", "The Burning Blade feeds this thing. Look at the size of it.", "That's what all the cultists were serving." },
            Races = { Orc = { "Our people drank demon blood once. Never again." } } },
    },
    ["Jergosh the Invoker"] = {
        Greet = { "Jergosh. You invoke, I take it.", "Evening, cultist. Busy summoning?", "So you're the Burning Blade's invoker." },
        Say = { "A Burning Blade warlock, hiding in the fire under Orgrimmar.", "He's been calling demons up here for weeks.", "Watch his hands. Warlocks always start with the hands." },
    },
    ["Oggleflint"] = {
        Greet = { "Oggleflint. Chief of the troggs down here.", "Hello, trogg. Can you even talk?", "So you're in charge of this lot." },
        Say = { "The troggs crawled up from below. Oggleflint leads them.", "A trogg chieftain. Biggest of a dim bunch.", "He smells worse than the lava." },
    },
    ["Bazzalan"] = {
        Greet = { "Bazzalan. A satyr in the Warchief's cellar.", "Greetings, satyr. The Burning Blade's friend.", "So you're Bazzalan. The goat with a plan." },
        Say = { Any = { "A satyr helping the Burning Blade. Demons stick together.", "Bazzalan's been whispering to the cultists for a while.", "Look at those hooves. A satyr, down here." },
            Races = { NightElf = { "Satyrs were night elves once. This one chose the Legion." } } },
    },
}

T["Wailing Caverns"] = {
    ["Lady Anacondra"] = {
        Greet = { "Lady Anacondra. Druid of the Fang.", "Anacondra. You were Naralex's student.", "Greetings, druid. Your dreams have turned sour." },
        Say = { Any = { "She came here to heal the Barrens. The Nightmare had other plans.", "One of Naralex's druids. The dream twisted her.", "The serpents follow her like pets." },
            Classes = { DRUID = { "A druid lost in a bad dream. It could happen to any of us." } } },
    },
    ["Lord Cobrahn"] = {
        Greet = { "Lord Cobrahn. Another Fang druid.", "Cobrahn. You turn into a snake, I hear.", "Greetings, Lord Cobrahn." },
        Say = { "Cobrahn calls himself a lord. Lord of a damp cave.", "Another of Naralex's druids, lost to the dream.", "He takes the serpent's shape when he fights." },
    },
    ["Lord Pythas"] = {
        Greet = { "Lord Pythas. The Fang's thunder caller.", "Pythas. Your storms don't reach down here.", "Greetings, druid. You've lost your way." },
        Say = { "Pythas calls lightning in a cave. Bold.", "He was a healer once, like the rest of them.", "The Druids of the Fang turned the caverns into a nightmare." },
    },
    ["Lord Serpentis"] = {
        Greet = { "Lord Serpentis. Last of the Fang lords.", "Serpentis. You've kept the snakes well fed.", "Greetings, druid. It ends here." },
        Say = { "Serpentis holds the deepest part of the caverns.", "Four Fang lords, all mad from the same dream.", "His snakes have more sense than he does." },
    },
    ["Kresh"] = {
        Greet = { "Hello, Kresh. Big turtle.", "Kresh. You've been in the water a long time.", "Greetings, old shell." },
        Say = { "A turtle the size of a cart.", "Kresh just swims about. Not even angry, really.", "That shell would make a fine shield." },
    },
    ["Skum"] = {
        Greet = { "Skum. You live up to your name.", "Hello, thunder lizard.", "Skum. The caverns grew you big." },
        Say = { "The water's made the lizards huge down here.", "Skum's the biggest of them. And the ugliest.", "The dream reaches the beasts too. Look at it." },
    },
    ["Verdan the Everliving"] = {
        Greet = { "Verdan. The everliving one.", "Greetings, ancient. The dream has you too.", "Verdan. You've grown wild down here." },
        Say = { Any = { "A plant given life by the Nightmare.", "Verdan grows where the dream leaks into the world.", "Everliving, it calls itself. We'll see." },
            Classes = { DRUID = { "The Barrens' green comes from the dream. So does this thing." } } },
    },
    ["Mutanus the Devourer"] = {
        Greet = { "Mutanus. The thing in Naralex's dream.", "So you're what's been keeping him asleep.", "Greetings, Devourer. Your feast is over." },
        Say = { Any = { "The Nightmare made itself a body. A murloc body.", "Naralex has been trapped in a dream with that thing.", "Wake Naralex, and this one shows up." },
            Classes = { DRUID = { "The Emerald Dream should never have shapes like that." } } },
    },
}

T["The Deadmines"] = {
    ["Rhahk'Zor"] = {
        Greet = { "Rhahk'Zor. The Defias foreman.", "Hello, ogre. You work for VanCleef?", "So you're the one guarding the mine." },
        Say = { "VanCleef hired an ogre to watch his door.", "Rhahk'Zor only knows one word. 'Smash.'", "The Defias pay well. Even ogres." },
    },
    ["Sneed"] = {
        Greet = { "Sneed. The Defias lumber boss.", "Hello, Sneed. Nice machine.", "Greetings, goblin. Selling your timber to pirates?" },
        Say = { "A goblin running the lumber for the Defias.", "Sneed builds the ship's timbers. VanCleef pays in gold.", "Goblins work for anyone with coin." },
    },
    ["Sneed's Shredder"] = {
        Greet = { "Hello, Shredder. Sneed's inside, I take it.", "Nice saws. Who's driving?", "Sneed's Shredder. A goblin in a can." },
        Say = { "That's Sneed's shredder. He's in there somewhere.", "Goblin machines. All teeth and no brakes.", "Break the machine, and the goblin falls out." },
    },
    ["Gilnid"] = {
        Greet = { "Gilnid. The smelter.", "Hello, Gilnid. Hot work down here.", "Greetings, goblin. How's the foundry?" },
        Say = { "Gilnid melts the ore for the Defias cannons.", "A goblin foundry under Westfall. Of course.", "His slag will kill the Westfall fields for years." },
    },
    ["Mr. Smite"] = {
        Greet = { "Mr. Smite. First mate.", "Hello, Mr. Smite. Big hammer.", "Greetings, tauren. A pirate's life, is it?" },
        Say = { Any = { "A tauren first mate on a Defias ship.", "Mr. Smite gets angrier the more you hit him.", "He changes weapons when he's losing. Watch for it." },
            Races = { Tauren = { "A tauren far from the Earth Mother. Gone to the sea." } } },
    },
    ["Captain Greenskin"] = {
        Greet = { "Captain Greenskin. A goblin captain.", "Ahoy, Captain.", "Greetings, Greenskin. Fine ship." },
        Say = { "A goblin captain on a Defias ship, in a cave.", "Greenskin sails for VanCleef now. Whoever pays.", "That ship's never going anywhere. Look at it." },
    },
    ["Edwin VanCleef"] = {
        Greet = { "Edwin VanCleef. We meet at last.", "VanCleef. The Stonemasons' guildmaster.", "Hello, Edwin. Your Brotherhood sends its regards." },
        Say = { Any = { "So this is the man behind the Defias.", "He rebuilt Stormwind and the nobles wouldn't pay him.", "He's built a warship under Westfall. Mad, but clever." },
            Alliance = { "Stormwind's nobles cheated him. That doesn't excuse Westfall." },
            Races = { Human = { "He built Stormwind's walls with his own hands. Now he wants it to burn." } },
            Classes = { ROGUE = { "A stonemason who became a master thief. Respect, almost." } } },
    },
    ["Cookie"] = {
        Greet = { "Cookie. The ship's cook.", "Hello, Cookie. What's for dinner?", "Greetings, murloc. Nice hat." },
        Say = { "A murloc cooking for pirates. I've seen everything now.", "Cookie throws food when he's angry.", "I'm not eating anything that murloc made." },
    },
}

T["Shadowfang Keep"] = {
    ["Rethilgore"] = {
        Greet = { "Rethilgore. The jailor.", "Hello, Rethilgore. Who's in the cells?", "Greetings, beast. I've come for the prisoners." },
        Say = { "Rethilgore keeps the prisoners locked below the keep.", "Arugal's wolves guard the dungeon too.", "The cells are full of people Arugal didn't finish." },
    },
    ["Razorclaw the Butcher"] = {
        Greet = { "Razorclaw. The keep's butcher.", "Hello, Razorclaw. Busy in the kitchen?", "Greetings, Butcher." },
        Say = { "Razorclaw cuts up whatever Arugal brings in.", "I don't want to know what's on that table.", "The keep's kitchen. Smells like a slaughterhouse." },
    },
    ["Baron Silverlaine"] = {
        Greet = { "Baron Silverlaine. Lord of this keep.", "Greetings, Baron. You've had guests.", "Lord Silverlaine. I'm sorry about your home." },
        Say = { Any = { "The baron's ghost still walks his own halls.", "Silverlaine held this keep before Arugal took it.", "He's dead, but he doesn't know how to leave." },
            Races = { Human = { "Silverlaine was a lord of Gilneas, once." } } },
    },
    ["Commander Springvale"] = {
        Greet = { "Commander Springvale. A paladin, once.", "Springvale. Your oath went the wrong way.", "Springvale. Still holding the keep for a dead lord?" },
        Say = { Any = { "He was a paladin of the Silver Hand before he died.", "Springvale's still giving orders to the dead.", "The Light left him when he went into the dark." },
            Classes = { PALADIN = { "A fallen brother. I'll make it quick for him." } } },
    },
    ["Odo the Blindwatcher"] = {
        Greet = { "Odo. The blind watcher.", "Hello, Odo. Can you see me?", "Greetings, watcher." },
        Say = { "Odo can't see. He can smell, though.", "A blind beast on the walls. Arugal's idea of a guard.", "Keep quiet near Odo. Very quiet." },
    },
    ["Fenrus the Devourer"] = {
        Greet = { "Fenrus. The devourer.", "Hello, Fenrus. Hungry?", "Greetings, beast." },
        Say = { "Fenrus is the biggest wolf Arugal ever made.", "Kill Fenrus and Arugal comes looking.", "Look at the size of that wolf." },
    },
    ["Wolf Master Nandos"] = {
        Greet = { "Nandos. The wolf master.", "Hello, Nandos. Your pack's restless.", "Greetings, Wolf Master." },
        Say = { Any = { "Nandos runs Arugal's wolves.", "He trains them to hunt anything that moves.", "The pack listens to him. Mostly." },
            Classes = { HUNTER = { "He's no hunter. A hunter loves his beasts." } } },
    },
    ["Archmage Arugal"] = {
        Greet = { "Archmage Arugal. Dalaran's lost son.", "Arugal. We've met your children.", "Greetings, Archmage. Your keep is a mess." },
        Say = { Any = { "Arugal summoned these wolfmen to fight the Scourge.", "He calls them his children. He's quite mad.", "He was Kirin Tor once. Look at him now." },
            Classes = { MAGE = { "Dalaran trained him. This is what bad spells do to a mind." } } },
    },
}

T["The Stockade"] = {
    ["Targorr the Dread"] = {
        Greet = { "Targorr. The Dread, is it?", "Hello, Targorr. Out of your cell?", "Greetings, prisoner." },
        Say = { "Targorr was locked up for killing. Now he's loose.", "An orc in Stormwind's prison. He's angry about it.", "The guards ran when the riot started." },
    },
    ["Kam Deepfury"] = {
        Greet = { "Kam Deepfury. A Dark Iron in Stormwind.", "Hello, Kam. Escaping?", "Greetings, Dark Iron." },
        Say = { Any = { "A Dark Iron dwarf, caught spying.", "Kam's been in here a long time.", "The Dark Irons hate everyone. Even other dwarves." },
            Races = { Dwarf = { "Dark Iron. His clan burned half of Khaz Modan." } } },
    },
    ["Hamhock"] = {
        Greet = { "Hamhock. Big fellow.", "Hello, Hamhock. Hungry?", "Greetings, ogre. Cell too small?" },
        Say = { "An ogre in the Stockade. How did they get him in here?", "Hamhock just wants out. And lunch.", "The riot let all the big ones loose." },
    },
    ["Bazil Thredd"] = {
        Greet = { "Bazil Thredd. Riot leader.", "Hello, Thredd. VanCleef's friend.", "Greetings, Bazil. Your riot's over." },
        Say = { Any = { "Thredd's the one who started the riot.", "He's Defias. He takes orders from VanCleef.", "The Stockade riot was his plan." },
            Alliance = { "The Stockade guards owe us one after this." } },
    },
    ["Dextren Ward"] = {
        Greet = { "Dextren Ward. The killer.", "Hello, Dextren.", "Greetings, Ward. Back to your cell." },
        Say = { "Dextren Ward. Locked up for murder.", "He's not Defias. Just a killer.", "Of all the prisoners, he's the worst." },
    },
    ["Bruegal Ironknuckle"] = {
        Greet = { "Bruegal Ironknuckle.", "Hello, Bruegal. Rarely seen.", "Greetings, Ironknuckle." },
        Say = { "Bruegal's the one the guards whisper about.", "He's hard to find. Like he wants it that way.", "Big hands. Ironknuckle fits." },
    },
}

T["Blackfathom Deeps"] = {
    ["Ghamoo-ra"] = {
        Greet = { "Ghamoo-ra. Big turtle.", "Hello, Ghamoo-ra.", "Ghamoo-ra. The cult's favorite pet." },
        Say = { "The Twilight's Hammer keep a giant turtle.", "Ghamoo-ra's shell is thicker than a castle wall.", "Just a turtle. A very big, very angry turtle." },
    },
    ["Lady Sarevess"] = {
        Greet = { "Lady Sarevess. Naga.", "Greetings, naga. You're far from the sea.", "Sarevess. Your people's queen sends you here?" },
        Say = { Any = { "The naga came up into the deeps. Wonder why.", "Sarevess shoots arrows. Odd, for a naga.", "The naga were night elves, ten thousand years ago." },
            Races = { NightElf = { "Highborne, once. The sea twisted them into this." } } },
    },
    ["Gelihast"] = {
        Greet = { "Gelihast. Murloc king?", "Hello, Gelihast.", "Greetings, murloc." },
        Say = { "The murlocs here worship whatever's down below.", "Gelihast's shrine is full of offerings.", "A murloc chief in a temple. Strange place." },
    },
    ["Lorgus Jett"] = {
        Greet = { "Lorgus Jett. Twilight's Hammer.", "Hello, cultist.", "Greetings, Jett. Praying to the deep?" },
        Say = { "The Twilight's Hammer cult has taken over the temple.", "Jett's one of their priests. A shaman gone wrong.", "They worship something in the dark water." },
    },
    ["Baron Aquanis"] = {
        Greet = { "Baron Aquanis. A water spirit.", "Greetings, Baron. Who called you?", "Aquanis. Lord of the pool." },
        Say = { Any = { "A water elemental, bound to the temple.", "The cult summoned it with the Fathom Core.", "Aquanis is only here because someone called him." },
            Classes = { SHAMAN = { "The water here is angry. Bound against its will." } } },
    },
    ["Twilight Lord Kelris"] = {
        Greet = { "Twilight Lord Kelris.", "Greetings, Kelris. The cult's leader.", "Kelris. Lord of the deeps." },
        Say = { "Kelris leads the Twilight's Hammer here.", "He sleeps beside the altar. Waiting for the end of the world.", "The Twilight's Hammer want the world to end. Kelris most of all." },
    },
    ["Old Serra'kis"] = {
        Greet = { "Old Serra'kis.", "Hello, old one.", "Greetings, Serra'kis." },
        Say = { "Serra'kis is old. Very old.", "Something big in the dark water.", "It hunts in the flooded halls." },
    },
    ["Aku'mai"] = {
        Greet = { "Aku'mai. The cult's beast.", "Greetings, Aku'mai. Pet of something worse.", "Hello, hydra." },
        Say = { "The Twilight's Hammer feeds Aku'mai.", "Aku'mai is a servant of the old gods, they say.", "Three heads. All of them hungry." },
    },
}

T["Gnomeregan"] = {
    ["Grubbis"] = {
        Greet = { "Grubbis. Trogg chief.", "Hello, Grubbis.", "Greetings, trogg." },
        Say = { Any = { "The troggs came up from below and took the city.", "Grubbis leads the troggs in the outer halls.", "Troggs everywhere, and Grubbis is the biggest." },
            Races = { Gnome = { "Troggs in our city. It still hurts to see." } } },
    },
    ["Viscous Fallout"] = {
        Greet = { "Hello, ooze.", "Viscous Fallout. You glow.", "Greetings, slime." },
        Say = { Any = { "The radiation made this ooze.", "It's what Gnomeregan's poison leaves behind.", "Don't touch it. Really, don't." },
            Races = { Gnome = { "Our own fallout. We did this to ourselves." } } },
    },
    ["Electrocutioner 6000"] = {
        Greet = { "Electrocutioner 6000.", "Hello, machine.", "Greetings, Electrocutioner." },
        Say = { Any = { "A gnome machine, built to keep intruders out.", "Thermaplugg turned the city's machines against us.", "It hums like it's about to explode." },
            Races = { Gnome = { "We built that. It's not ours anymore." } } },
    },
    ["Crowd Pummeler 9-60"] = {
        Greet = { "Crowd Pummeler 9-60.", "Hello, Pummeler.", "Greetings, machine." },
        Say = { "A machine built to keep crowds back.", "Thermaplugg uses it on gnomes now.", "Big fists, no mind." },
    },
    ["Dark Iron Ambassador"] = {
        Greet = { "Dark Iron Ambassador. Visiting?", "Greetings, Ambassador.", "Hello, Dark Iron." },
        Say = { Any = { "The Dark Irons are making deals with Thermaplugg.", "An ambassador, down here. Something's being traded.", "Thermaplugg's friends are no friends of ours." },
            Races = { Dwarf = { "Dark Iron in Gnomeregan. They want something." }, Gnome = { "Thermaplugg sold us to the Dark Irons." } } },
    },
    ["Mekgineer Thermaplugg"] = {
        Greet = { "Mekgineer Thermaplugg.", "Greetings, Thermaplugg. Traitor.", "Hello, Mekgineer. Big chair." },
        Say = { Any = { "He sold out Gnomeregan to the troggs.", "Thermaplugg sits on his throne while the city rots.", "He wants to be king. Of a poisoned hole." },
            Races = { Gnome = { "There he is. The gnome who sold out Gnomeregan." } } },
    },
}

T["Razorfen Kraul"] = {
    ["Roogug"] = {
        Greet = { "Roogug. You keep the gate of the kraul.", "Hello, Roogug. Your thorns are sharp today.", "Well met, quilboar. I'm coming through." },
        Say = { "Roogug calls up the earth to guard the way in.", "The quilboar built their whole home out of thorns.", "He's a geomancer. Mind the ground under you." },
    },
    ["Aggem Thorncurse"] = {
        Greet = { "Aggem Thorncurse. The thorns answer you, I hear.", "Hello, Aggem. Busy cursing?", "Thorncurse. I've come a long way through your brambles." },
        Say = { "Aggem prays to Agamaggan and the thorns listen.", "A quilboar mystic, leading the Death's Head.", "Every bramble in here is his doing." },
    },
    ["Death Speaker Jargba"] = {
        Greet = { "Death Speaker Jargba. Who are you talking to today?", "Hello, Jargba. The dead are quiet.", "Death Speaker. I'm still breathing, thanks." },
        Say = { "Jargba talks to the dead. They seem to listen.", "The quilboar have their own dark priests.", "Death Speaker. A quilboar with a necromancer's ways." },
    },
    ["Overlord Ramtusk"] = {
        Greet = { "Overlord Ramtusk. Master of the kraul's warriors.", "Hello, Ramtusk. Big tusks.", "Well met, Overlord. Your guards weren't much." },
        Say = { "Ramtusk leads the quilboar warriors of the kraul.", "He's got more scars than sense.", "The overlord. Hits like a falling tree." },
    },
    ["Agathelos the Raging"] = {
        Greet = { "Agathelos. Agamaggan's blood runs hot in you.", "Hello, beast. Calm down.", "Agathelos. The quilboar call you holy." },
        Say = { Any = { "A huge boar, blessed by Agamaggan's blood.", "The quilboar worship that thing.", "When it charges, get out of the way." },
            Races = { Tauren = { "Agamaggan died fighting the Legion. His blood made all these thorns." } } },
    },
    ["Blind Hunter"] = {
        Greet = { "Blind Hunter. I know you can hear me.", "Hello, bat. Don't bother looking.", "Evening, hunter in the dark." },
        Say = { "It can't see. It hunts by sound alone.", "A blind bat the size of a raptor.", "Keep quiet and it might miss you. It won't." },
    },
    ["Charlga Razorflank"] = {
        Greet = { "Charlga Razorflank. Crone of the kraul.", "Hello, Charlga. Your Death's Head send their regards.", "Razorflank. We need to talk about your new friends." },
        Say = { Any = { "Charlga leads the Death's Head quilboar.", "She's been making deals with the Scourge.", "Kill her and the kraul falls apart." },
            Races = { Tauren = { "The quilboar have hated my people since Mulgore. She's the worst of them." } } },
    },
    ["Earthcaller Halmgar"] = {
        Greet = { "Earthcaller Halmgar. The stones are restless.", "Hello, Halmgar.", "Earthcaller. The earth isn't yours to command." },
        Say = { Any = { "Halmgar calls the earth to fight for the quilboar.", "He hides deep in the kraul.", "An earthcaller. Mind the rocks." },
            Classes = { SHAMAN = { "The earth spirits answer him out of fear, not respect." } } },
    },
}

T["Scarlet Monastery"] = {
    ["Interrogator Vishas"] = {
        Greet = { "Interrogator Vishas. Your cells are full.", "Hello, Vishas. Busy?", "Vishas. I'll answer no questions." },
        Say = { "Vishas tortures prisoners for the Crusade.", "The Scarlet Crusade kills anyone they think is tainted.", "His questions don't need answers." },
    },
    ["Bloodmage Thalnos"] = {
        Greet = { "Bloodmage Thalnos. The graveyard's keeper.", "Hello, Thalnos. Still dead?", "Thalnos. Your blood magic is cold now." },
        Say = { Any = { "Thalnos was a Crusade mage. Now he's undead.", "The graveyard has its own ghosts.", "A bloodmage, risen in the Crusade's own graveyard." },
            Classes = { MAGE = { "Blood magic. A dark path for a mage." } } },
    },
    ["Houndmaster Loksey"] = {
        Greet = { "Houndmaster Loksey. Keeper of the Crusade's dogs.", "Hello, Loksey. Hold the hounds back.", "Loksey. Your dogs are hungry." },
        Say = { "Loksey keeps the Crusade's hounds.", "The dogs are fed on prisoners, I'd guess.", "He shouts 'Release the hounds' a lot." },
    },
    ["Arcanist Doan"] = {
        Greet = { "Arcanist Doan. Keeper of the library.", "Hello, Doan. Reading?", "Doan. Those books aren't yours." },
        Say = { Any = { "Doan keeps the Crusade's library.", "He's stolen half the books from Dalaran's ruins.", "An arcanist hoarding knowledge for the Crusade." },
            Classes = { MAGE = { "Those books belong to the Kirin Tor." } } },
    },
    ["Herod"] = {
        Greet = { "Herod. The Scarlet Champion.", "Hello, Herod. Big axe.", "Herod. Your armory's ours." },
        Say = { "Herod is the Crusade's champion.", "He spins with that axe. Stay back.", "Herod shouts. A lot." },
    },
    ["High Inquisitor Fairbanks"] = {
        Greet = { "High Inquisitor Fairbanks. They've hidden you away.", "Hello, Fairbanks. Still awake?", "Fairbanks. What did Whitemane do to you?" },
        Say = { Any = { "Fairbanks was the High Inquisitor, once.", "He's hidden away in the cathedral.", "They keep him locked away. Somebody wants him quiet." },
            Classes = { PALADIN = { "He was Silver Hand once. Before the Crusade." } } },
    },
    ["Scarlet Commander Mograine"] = {
        Greet = { "Scarlet Commander Mograine. Son of the Ashbringer.", "Hello, Mograine. Your cathedral is very red.", "Mograine. Your Crusade has lost its mind." },
        Say = { Any = { "Mograine leads the Crusade in the cathedral.", "His father carried the Ashbringer.", "He betrayed his own father for the Crusade." },
            Classes = { PALADIN = { "The Ashbringer's son, leading madmen." } } },
    },
    ["High Inquisitor Whitemane"] = {
        Greet = { "High Inquisitor Whitemane. Mistress of the cathedral.", "Hello, Whitemane. Raising anyone today?", "Whitemane. Your Light has gone sour." },
        Say = { Any = { "Whitemane can raise Mograine from the dead.", "The High Inquisitor of the Crusade.", "She's devoted. Mad, but devoted." },
            Classes = { PRIEST = { "She uses the Light to raise the dead. That's wrong." } } },
    },
}

T["Razorfen Downs"] = {
    ["Tuten'kash"] = {
        Greet = { "Tuten'kash. You come when the gong rings.", "Hello, spider. Big one.", "Tuten'kash. The Scourge brought you all this way." },
        Say = { "Ring the gong and the spiders come. Then this one.", "A Scourge spider, deep in quilboar land.", "Tuten'kash. Eight legs, all of them bad news." },
    },
    ["Mordresh Fire Eye"] = {
        Greet = { "Mordresh Fire Eye. Your eyes are burning.", "Hello, Mordresh. Dead suits you.", "Fire Eye. The Scourge got to you too." },
        Say = { "Mordresh was a quilboar once. The Scourge raised him.", "He casts fire with dead hands.", "The Downs are full of quilboar who sold out to the dead." },
    },
    ["Glutton"] = {
        Greet = { "Glutton. You look full.", "Hello, Glutton. Dinner's over.", "Glutton. The name fits." },
        Say = { "An undead quilboar who never stops eating.", "He's fat for a dead thing.", "Glutton gets stronger the more he eats." },
    },
    ["Ragglesnout"] = {
        Greet = { "Ragglesnout. Rarely seen.", "Hello, Ragglesnout. Hiding?", "Ragglesnout. Found you." },
        Say = { "Ragglesnout serves the Scourge like the rest.", "A quilboar priest who turned to the dead.", "Not many see Ragglesnout. Lucky us." },
    },
    ["Amnennar the Coldbringer"] = {
        Greet = { "Amnennar the Coldbringer. A lich in the Barrens.", "Hello, lich. You're a long way from Lordaeron.", "Coldbringer. The quilboar bowed to you, did they?" },
        Say = { Any = { "A lich, sent by the Scourge to rule the quilboar.", "Amnennar brought the cold to Razorfen.", "The Scourge reach Kalimdor through him." },
            Races = { Tauren = { "A Scourge lich, next door to Mulgore. Unwelcome." }, Scourge = { "One of the Scourge's own. I used to serve masters like him." } } },
    },
}

T["Uldaman"] = {
    ["Revelosh"] = {
        Greet = { "Revelosh. You've been digging too.", "Hello, Revelosh. Found anything?", "Revelosh. The troggs follow you." },
        Say = { "Revelosh leads the troggs at the dig.", "The troggs crawled up out of Uldaman's depths.", "He's sitting on the excavation's best finds." },
    },
    ["Baelog"] = {
        Greet = { "Baelog. Your crew's still here, I see.", "Hello, Baelog. Long expedition.", "Baelog. Ironforge's been wondering where you went." },
        Say = { Any = { "Baelog's expedition came down and never went back up.", "He and his crew are dead or worse.", "His chest is still full of supplies." },
            Races = { Dwarf = { "A brother of the stone, lost to Uldaman." } } },
    },
    ["Ironaya"] = {
        Greet = { "Ironaya. Guardian of the titans' vault.", "Hello, Ironaya. We mean no harm to the vault.", "Ironaya. The titans built you well." },
        Say = { Any = { "Ironaya has guarded this door since before history.", "The titans made her from stone and iron.", "She doesn't care who we are. Only what we're near." },
            Races = { Dwarf = { "The old stories say the titans made us from stone. She's proof." } } },
    },
    ["Obsidian Sentinel"] = {
        Greet = { "Obsidian Sentinel. Still on watch.", "Hello, sentinel. Your post's an old one.", "Sentinel. I'm only passing through." },
        Say = { "A titan guard of black glass.", "It breaks into shards when you hit it.", "It never sleeps. It never needed to." },
    },
    ["Ancient Stone Keeper"] = {
        Greet = { "Ancient Stone Keeper. Older than Ironforge.", "Hello, Keeper. The halls are still yours.", "Stone Keeper. We've come to see the vaults." },
        Say = { "The Stone Keeper guards the old halls.", "It was here before any dwarf city.", "Titan work. It just waits." },
    },
    ["Galgann Firehammer"] = {
        Greet = { "Galgann Firehammer. Dark Iron, far from home.", "Hello, Galgann. Looting?", "Firehammer. Thaurissan sent you for the relics?" },
        Say = { Any = { "A Dark Iron digging for titan relics.", "Galgann's after the same things we are.", "The Dark Irons want Uldaman's secrets." },
            Races = { Dwarf = { "Dark Iron. Firehammer's no friend of Ironforge." } } },
    },
    ["Grimlok"] = {
        Greet = { "Grimlok. Chief of the Uldaman troggs.", "Hello, Grimlok. Big club.", "Grimlok. Your troggs are everywhere." },
        Say = { "Grimlok is the biggest trogg in Uldaman.", "The troggs see him as a god.", "He's guarding the way down." },
    },
    ["Archaedas"] = {
        Greet = { "Archaedas. Keeper of Uldaman.", "Hello, Archaedas. Sorry to wake you.", "Archaedas. The titans' watcher." },
        Say = { Any = { "Archaedas guards the titans' discs.", "The keeper of the whole vault.", "Wake him and the stone guardians wake too." },
            Races = { Dwarf = { "The titans' own watcher. Our history is written here." } } },
    },
}

T["Zul'Farrak"] = {
    ["Antu'sul"] = {
        Greet = { "Antu'sul. Overseer of the basilisks.", "Hello, Antu'sul. Your pets are restless.", "Antu'sul. You keep a nasty zoo." },
        Say = { Any = { "Antu'sul breeds basilisks for the Sandfury.", "His pets will turn you to stone.", "He calls them his children. They bite." },
            Races = { Troll = { "Sandfury. Cousins, once. Not anymore." } } },
    },
    ["Theka the Martyr"] = {
        Greet = { "Theka the Martyr.", "Hello, Theka. The scarabs love you.", "Martyr. What did you give yourself to?" },
        Say = { "Theka gave himself to the scarabs. Now he turns into one.", "The Martyr, they call him.", "His tomb crawls with beetles." },
    },
    ["Witch Doctor Zum'rah"] = {
        Greet = { "Witch Doctor Zum'rah. Your graveyard's busy.", "Hello, Zum'rah. Raise many today?", "Zum'rah. Your dead are restless." },
        Say = { Any = { "Zum'rah raises the Sandfury dead in the graveyard.", "His zombies come up out of the sand.", "A witch doctor who fights with corpses." },
            Races = { Troll = { "Voodoo, used on the dead like this. Shameful." } } },
    },
    ["Nekrum Gutchewer"] = {
        Greet = { "Nekrum Gutchewer. Charming name.", "Hello, Nekrum. Hungry?", "Gutchewer. Stay back." },
        Say = { "Nekrum chews guts. The name says it all.", "A dead Sandfury, and still hungry.", "He comes with the stair fight. Watch for him." },
    },
    ["Shadowpriest Sezz'ziz"] = {
        Greet = { "Shadowpriest Sezz'ziz.", "Hello, Sezz'ziz. Dark day.", "Shadowpriest. Your shadows don't scare me." },
        Say = { Any = { "A shadow priest of the Sandfury.", "Sezz'ziz serves the dark loa.", "He fights with Nekrum on the stairs." },
            Classes = { PRIEST = { "Shadow priest. The dark side of what I do." } } },
    },
    ["Sergeant Bly"] = {
        Greet = { "Sergeant Bly. You look like you need a hand.", "Hello, Bly. Caged?", "Sergeant. Your crew still with you?" },
        Say = { "Bly and his crew came for the treasure and got caught.", "Free them and they'll help. For a while.", "Bly wants the Divino-matic Rod. So does everyone." },
    },
    ["Hydromancer Velratha"] = {
        Greet = { "Hydromancer Velratha.", "Hello, Velratha. Lovely pool.", "Hydromancer. Your water's very still." },
        Say = { "Velratha guards the sacred pool.", "A water mage of the Sandfury.", "She keeps Gahz'rilla's pool." },
    },
    ["Ruuzlu"] = {
        Greet = { "Ruuzlu. The chief's guard.", "Hello, Ruuzlu. Big axe.", "Ruuzlu. Out of the way." },
        Say = { "Ruuzlu stands guard for Ukorz.", "A Sandfury executioner.", "He's the last thing between us and the chief." },
    },
    ["Gahz'rilla"] = {
        Greet = { "Gahz'rilla. Sacred hydra of the Sandfury.", "Hello, Gahz'rilla. All heads accounted for?", "Gahz'rilla. You rise when the gong rings." },
        Say = { Any = { "Gahz'rilla. The Sandfury's sacred hydra.", "Ring the gong and up it comes.", "Its scales are worth a fortune to the goblins." },
            Races = { Troll = { "A sacred beast, kept in a pool like a pet." } } },
    },
    ["Chief Ukorz Sandscalp"] = {
        Greet = { "Chief Ukorz Sandscalp.", "Hello, Ukorz. Nice view.", "Chief. Your city's falling." },
        Say = { Any = { "Ukorz leads the Sandfury.", "The chief of Zul'Farrak, at the top of his pyramid.", "He's hiding behind Ruuzlu." },
            Races = { Troll = { "A troll chief in the desert. Proud and cruel." } } },
    },
}

T["Maraudon"] = {
    ["Noxxion"] = {
        Greet = { "Noxxion. You poison the whole cave.", "Hello, Noxxion. You stink.", "Noxxion. I'm not getting any closer." },
        Say = { "Noxxion poisons the waters of Maraudon.", "A walking cloud of rot.", "The whole wing is green because of it." },
    },
    ["Razorlash"] = {
        Greet = { "Razorlash. All thorns and temper.", "Hello, Razorlash.", "Razorlash. Keep your vines to yourself." },
        Say = { "Razorlash. A plant that hates everything.", "It lashes. Hence the name.", "Plants should not be this angry." },
    },
    ["Lord Vyletongue"] = {
        Greet = { "Lord Vyletongue.", "Hello, Vyletongue. Your satyrs are rude.", "Vyletongue. A satyr calling himself a lord." },
        Say = { Any = { "Vyletongue leads the satyrs here.", "A satyr lord in a sacred cave.", "His tongue is as vile as his name." },
            Races = { NightElf = { "A satyr. Once one of my people." } } },
    },
    ["Celebras the Cursed"] = {
        Greet = { "Celebras. Son of Zaetar.", "Hello, Celebras. I'm sorry about your father.", "Celebras. We can lift your curse." },
        Say = { Any = { "Celebras is Zaetar's son. Cursed, not wicked.", "He wants to be free of this place.", "Beat him and he'll help us." },
            Classes = { DRUID = { "Son of Zaetar. Grandson of Cenarius himself." } } },
    },
    ["Landslide"] = {
        Greet = { "Landslide. A mountain on legs.", "Hello, Landslide.", "Landslide. Don't fall on me." },
        Say = { "Landslide. A giant made of rock.", "It moves like an earthquake.", "Theradras sent her biggest child." },
    },
    ["Tinkerer Gizlock"] = {
        Greet = { "Tinkerer Gizlock. Lost?", "Hello, Gizlock. Treasure hunting?", "Gizlock. Nice gadgets." },
        Say = { "Gizlock is a goblin who came for the treasure.", "Goblins go anywhere there's money.", "His bombs work. Unlike most goblin things." },
    },
    ["Rotgrip"] = {
        Greet = { "Rotgrip. Big lizard.", "Hello, Rotgrip.", "Rotgrip. You live in the water, then." },
        Say = { "Rotgrip lurks in the poisoned falls.", "A huge lizard, rotting where it stands.", "Don't let it grab you." },
    },
    ["Princess Theradras"] = {
        Greet = { "Princess Theradras. Lady of the earth.", "Hello, Theradras. Your children are a menace.", "Theradras. Zaetar's love." },
        Say = { Any = { "Zaetar was killed by their own children. The centaur.", "The princess of the earth, daughter of Therazane.", "Her children are the centaur." },
            Races = { Tauren = { "The centaur are her children. That explains a lot." } } },
    },
}


T["Blackrock Depths"] = {
    ["High Interrogator Gerstahn"] = {
        Greet = { "High Interrogator Gerstahn. Busy day in the cells?", "Hello, Gerstahn. Let the prisoners go.", "Gerstahn. Your questions are over." },
        Say = { "Gerstahn runs the Dark Iron prison.", "A shadow priestess who tortures for the emperor.", "Half the cells down here are full of her work." },
    },
    ["Lord Roccor"] = {
        Greet = { "Lord Roccor. Fire and stone.", "Hello, Roccor. Hot, isn't it?", "Roccor. Ragnaros sends you to watch the Dark Irons?" },
        Say = { "Roccor is a fire elemental, one of Ragnaros's.", "The Firelord's servants walk freely down here.", "He guards the ring of law." },
    },
    ["Houndmaster Grebmar"] = {
        Greet = { "Houndmaster Grebmar. Keeper of the fire hounds.", "Hello, Grebmar. Your hounds look hungry.", "Grebmar. Call off the dogs." },
        Say = { "Grebmar keeps the Dark Iron's core hounds.", "His dogs breathe fire. Literally.", "He drinks with the guards in the Shadowforge City." },
    },
    ["High Justice Grimstone"] = {
        Greet = { "High Justice Grimstone. Is this a trial?", "Hello, Grimstone. Your ring of law is busy.", "Grimstone. We'll take whatever you throw at us." },
        Say = { "Grimstone runs the Ring of Law. Fights to the death.", "The Dark Irons call this justice.", "He picks the beasts. We pick the outcome." },
    },
    ["Fineous Darkvire"] = {
        Greet = { "Fineous Darkvire. Chief architect.", "Hello, Fineous. Lost something?", "Darkvire. I hear you lost a hammer." },
        Say = { "Fineous is the Dark Irons' chief architect.", "He has Ironfel, the hammer. Somebody wants it back.", "Look at his halls. He's good at what he does." },
    },
    ["Lord Incendius"] = {
        Greet = { "Lord Incendius. Lord of the black anvil.", "Hello, Incendius. Fine forge.", "Incendius. The Firelord's smith." },
        Say = { Any = { "Incendius works the Black Anvil.", "A fire lord in a dwarf's forge.", "He'll forge your bones if you let him." },
            Classes = { SHAMAN = { "Fire, bent to forge weapons for the wrong side." } } },
    },
    ["Bael'Gar"] = {
        Greet = { "Bael'Gar. A giant of stone and fire.", "Hello, Bael'Gar. Big, aren't you?", "Bael'Gar. The Dark Irons woke you, didn't they?" },
        Say = { Any = { "Bael'Gar is a giant fire elemental.", "Ragnaros's power runs through him.", "The Dark Irons summoned something they can't control." },
            Races = { Dwarf = { "The Dark Irons' fire came from the War of the Three Hammers. Look what it grew into." } } },
    },
    ["General Angerforge"] = {
        Greet = { "General Angerforge. Commander of the Dark Iron legions.", "Hello, General. Your army's small today.", "Angerforge. Thaurissan's general." },
        Say = { Any = { "Angerforge commands the Dark Iron army.", "He calls reinforcements when he's losing.", "The emperor's best soldier." },
            Races = { Dwarf = { "Dark Iron general. His clan nearly burned Ironforge once." } } },
    },
    ["Golem Lord Argelmach"] = {
        Greet = { "Golem Lord Argelmach. Master of the Manufactory.", "Hello, Argelmach. Nice golems.", "Argelmach. Your machines are loud." },
        Say = { "Argelmach builds the Dark Irons' golems.", "He wakes his golems when he's hurt.", "A Dark Iron engineer. Clever and mad." },
    },
    ["Hurley Blackbreath"] = {
        Greet = { "Hurley Blackbreath. Drinking again?", "Hello, Hurley. Good ale?", "Hurley. That recipe isn't yours." },
        Say = { Any = { "Hurley stole the Thunderbrew recipe.", "The Grim Guzzler's toughest drunk.", "He'll fight for his ale. To the death, probably." },
            Races = { Dwarf = { "He stole the Thunderbrew recipe. That's a crime in Ironforge." } } },
    },
    ["Plugger Spazzring"] = {
        Greet = { "Plugger Spazzring. Barkeep.", "Hello, Plugger. A round for my friends.", "Plugger. Lovely place." },
        Say = { "Plugger runs the Grim Guzzler.", "Don't steal his ale. He'll throw mugs.", "The best tavern in the Shadowforge City. The only one." },
    },
    ["Phalanx"] = {
        Greet = { "Phalanx. Keeper of the peace in the Guzzler.", "Hello, Phalanx. We're just here for a drink.", "Phalanx. Out of the way." },
        Say = { "Phalanx guards the Grim Guzzler.", "A huge golem built to keep order.", "He wakes up when the bar fight starts." },
    },
    ["Ambassador Flamelash"] = {
        Greet = { "Ambassador Flamelash. Envoy of the Firelord.", "Hello, Flamelash. Visiting the Dark Irons?", "Flamelash. The Dark Irons roll out the carpet for you." },
        Say = { Any = { "Flamelash speaks for Ragnaros down here.", "The Firelord's envoy to the Dark Irons.", "He summons fire spirits from the runes." },
            Classes = { SHAMAN = { "An envoy of the Firelord. The fire hates him too." } } },
    },
    ["Magmus"] = {
        Greet = { "Magmus. The emperor's guard.", "Hello, Magmus. Hot work, guarding a throne.", "Magmus. You're between us and Thaurissan." },
        Say = { "Magmus guards the throne room.", "A golem of molten rock.", "Past him is the emperor." },
    },
    ["Emperor Dagran Thaurissan"] = {
        Greet = { "Emperor Thaurissan. Master of the Shadowforge.", "Hello, Dagran. Where's Moira?", "Thaurissan. Your empire ends here." },
        Say = { Any = { "Thaurissan leads the Dark Iron dwarves.", "He took Princess Moira. Some say she went willingly.", "His ancestor started the War of the Three Hammers." },
            Races = { Dwarf = { "That's the man who took our princess." } } },
    },
}

T["Blackrock Spire"] = {
    ["Highlord Omokk"] = {
        Greet = { "Highlord Omokk. Lord of the Spire's ogres.", "Hello, Omokk. Big ogre.", "Omokk. The Spire's ogre chief." },
        Say = { "Omokk leads the ogres of Blackrock Spire.", "The ogres serve the Blackrock orcs.", "He's huge, even for an ogre." },
    },
    ["Shadow Hunter Vosh'gajin"] = {
        Greet = { "Shadow Hunter Vosh'gajin. The Smolderthorn's priestess.", "Hello, Vosh'gajin. Your hexes are wasted on me.", "Vosh'gajin. You're a long way from the jungle." },
        Say = { Any = { "A troll shadow hunter, serving the Blackrock clan.", "Vosh'gajin hexes anyone who comes close.", "The Smolderthorn trolls work for Rend." },
            Races = { Troll = { "A shadow hunter serving Rend. Shame on her." } } },
    },
    ["War Master Voone"] = {
        Greet = { "War Master Voone. The Smolderthorn's chief.", "Hello, Voone. Your axes are dull.", "Voone. The Smolderthorn's war master." },
        Say = { "Voone leads the Smolderthorn trolls.", "A troll war master. He throws axes.", "His tribe fights for Rend Blackhand." },
    },
    ["Mother Smolderweb"] = {
        Greet = { "Mother Smolderweb. Queen of the lower Spire.", "Hello, mother spider.", "Smolderweb. Lots of children." },
        Say = { "Mother Smolderweb. Queen of the spiders.", "Her webs fill the lower Spire.", "Spiders everywhere. This is her nest." },
    },
    ["Quartermaster Zigris"] = {
        Greet = { "Quartermaster Zigris. Keeper of the Blackrock stores.", "Hello, Zigris. Counting supplies?", "Zigris. The Horde's quartermaster." },
        Say = { "Zigris keeps the Blackrock supplies.", "A Bloodaxe orc, keeping the stores.", "He's not much of a fighter. Just a clerk with a gun." },
    },
    ["Halycon"] = {
        Greet = { "Halycon. The Bloodaxe pack mother.", "Hello, Halycon. Easy, girl.", "Halycon. The Bloodaxe's hound." },
        Say = { "Halycon is the Bloodaxe's prized worg.", "She guards Gizrul's den.", "Kill her and her mate comes." },
    },
    ["Gizrul the Slavener"] = {
        Greet = { "Gizrul the Slavener. Come for your mate?", "Hello, Gizrul. I'm sorry about Halycon.", "Gizrul. Halycon's mate." },
        Say = { "Gizrul comes for revenge when Halycon falls.", "A huge worg, mad with grief.", "He's slavering. Disgusting." },
    },
    ["Overlord Wyrmthalak"] = {
        Greet = { "Overlord Wyrmthalak. Master of the lower Spire.", "Hello, Wyrmthalak. Your guards are down.", "Wyrmthalak. Rend's lieutenant." },
        Say = { "Wyrmthalak commands the lower Spire.", "He serves Rend and Nefarian both.", "He'll call for help. Watch the doors." },
    },
    ["Pyroguard Emberseer"] = {
        Greet = { "Pyroguard Emberseer. Chained in your own fire.", "Hello, Emberseer. Comfortable?", "Emberseer. Your chains won't hold." },
        Say = { Any = { "The Blackhand cultists keep Emberseer chained.", "A fire elemental bound to the Spire.", "Free him and he'll burn everything." },
            Classes = { SHAMAN = { "Fire, chained against its will." } } },
    },
    ["Solakar Flamewreath"] = {
        Greet = { "Solakar Flamewreath. Keeper of the rookery.", "Hello, Solakar. Lovely eggs.", "Flamewreath. The hatchery keeper." },
        Say = { "Solakar guards the dragon eggs.", "The Blackrock want more dragons for Nefarian.", "Touch the eggs and he comes." },
    },
    ["Warchief Rend Blackhand"] = {
        Greet = { "Rend Blackhand. Son of Blackhand the Destroyer.", "Hello, Rend. Warchief, is it?", "Rend. Your father would be ashamed." },
        Say = { Any = { "Rend calls himself Warchief of the Dark Horde.", "He's Nefarian's puppet.", "He and his brother Maim lead the Blackrock." },
            Horde = { "Rend thinks he's Warchief. Thrall would like a word." },
            Races = { Orc = { "Rend. A traitor to the true Horde." } } },
    },
    ["Gyth"] = {
        Greet = { "Gyth. Rend's dragon.", "Hello, Gyth. Carrying the Warchief?", "Gyth. Nefarian built you for Rend." },
        Say = { "Gyth is Rend's dragon mount.", "A chromatic dragon. Nefarian's work.", "Kill the dragon and Rend falls off." },
    },
    ["The Beast"] = {
        Greet = { "The Beast. Rend's guard dog.", "Hello, Beast. Good boy.", "Beast. You're bigger than they said." },
        Say = { "The Beast guards the upper Spire.", "A huge core hound. It breathes fire.", "Even Rend's orcs keep clear of it." },
    },
    ["General Drakkisath"] = {
        Greet = { "General Drakkisath. Nefarian's right claw.", "Hello, Drakkisath. Your master's upstairs, I take it.", "Drakkisath. We've come for the brand on your altar." },
        Say = { "Drakkisath guards the way to Nefarian.", "His brand opens the door to Blackwing Lair.", "A black dragonspawn general, and the Spire's real master." },
    },
}

T["Dire Maul"] = {
    ["Zevrim Thornhoof"] = {
        Greet = { "Zevrim Thornhoof. Lord of the satyrs' altar.", "Hello, Zevrim. Who's on your altar today?", "Thornhoof. Eldre'Thalas deserves better guests." },
        Say = { Any = { "Zevrim sacrifices captives on that altar.", "A satyr lord squatting in the old Highborne city.", "He's cruel even for a satyr." },
            Races = { NightElf = { "A satyr. He was one of us, ten thousand years ago." } } },
    },
    ["Hydrospawn"] = {
        Greet = { "Hydrospawn. Spirit of the old fountains.", "Hello, water spirit. You're far from the sea.", "Hydrospawn. The satyrs keep you here." },
        Say = { Any = { "Hydrospawn haunts the pools of Eldre'Thalas.", "A water elemental, trapped in a ruined city.", "Watch the floor. It throws geysers." },
            Classes = { SHAMAN = { "The water here is bound, and it hates it." } } },
    },
    ["Lethtendris"] = {
        Greet = { "Lethtendris. Feeding on the city's magic?", "Hello, Lethtendris. Your imp's very small.", "Lethtendris. The old magic won't save you." },
        Say = { Any = { "Lethtendris drains magic from the Highborne's wards.", "She keeps an imp named Pimgib.", "She's hungry for magic, like an addict." },
            Races = { NightElf = { "One of my own people, gone back to the old hunger." } } },
    },
    ["Alzzin the Wildshaper"] = {
        Greet = { "Alzzin the Wildshaper. Master of the east wing.", "Hello, Alzzin. Which shape today?", "Wildshaper. The satyrs bow to you, I hear." },
        Say = { Any = { "Alzzin rules the satyrs of Dire Maul's east wing.", "He changes shape when he's hurt.", "The satyrs here have rotted the old gardens." },
            Classes = { DRUID = { "Wildshaper. A druid's gift, twisted by a demon's." } } },
    },
    ["Tendris Warpwood"] = {
        Greet = { "Tendris Warpwood. Old ancient.", "Hello, Tendris. You've grown crooked.", "Warpwood. Your roots run through the whole wing." },
        Say = { Any = { "Tendris is an ancient, warped by Highborne magic.", "He guards the Warpwood Quarter.", "The whole wing is grown over by his roots." },
            Classes = { DRUID = { "An ancient, twisted. He should be free, not this." } } },
    },
    ["Illyanna Ravenoak"] = {
        Greet = { "Illyanna Ravenoak. Huntress of the city.", "Hello, Illyanna. Nice bear.", "Ravenoak. Lower your bow." },
        Say = { Any = { "Illyanna hunts the Warpwood Quarter with her bear.", "She's an archer. Stay close or get shot.", "The Highborne's last hunters guard these halls." },
            Classes = { HUNTER = { "A good shot with a good bear. Shame about the company she keeps." } } },
    },
    ["Magister Kalendris"] = {
        Greet = { "Magister Kalendris. A Highborne magister.", "Hello, Kalendris. You look pale.", "Kalendris. Your magic is fading." },
        Say = { Any = { "Kalendris is one of the last Shen'dralar.", "He casts shadow, not arcane. Something changed.", "The Highborne here live on borrowed magic." },
            Classes = { MAGE = { "The Highborne taught magic to the world, once." } } },
    },
    ["Immol'thar"] = {
        Greet = { "Immol'thar. The demon in the cage.", "Hello, demon. Your prison's cracking.", "Immol'thar. The Highborne's power source." },
        Say = { Any = { "The Highborne bound Immol'thar to feed their magic.", "Break the pylons and the demon's free.", "They chained a demon to keep themselves alive." },
            Classes = { WARLOCK = { "A bound demon. Not bad work, for elves." } } },
    },
    ["Prince Tortheldrin"] = {
        Greet = { "Prince Tortheldrin. Last prince of the Highborne.", "Hello, Prince. Your city's in ruins.", "Tortheldrin. We've dealt with your demon." },
        Say = { Any = { "Tortheldrin leads the last Highborne of Eldre'Thalas.", "He bound a demon to keep his people alive.", "A prince of a people who should be gone." },
            Races = { NightElf = { "The Highborne. Our ancestors' great shame." } } },
    },
    ["Guard Mol'dar"] = {
        Greet = { "Guard Mol'dar. Gordok guard.", "Hello, Mol'dar. Big club.", "Mol'dar. Let us by." },
        Say = { "Mol'dar guards the Gordok halls.", "Gordok ogres. They like gold and fighting.", "Leave him standing and the king gives you a gift." },
    },
    ["Stomper Kreeg"] = {
        Greet = { "Stomper Kreeg. Drunk again?", "Hello, Kreeg. What's brewing?", "Kreeg. The Gordok's brewer." },
        Say = { "Kreeg brews for the Gordok and drinks most of it.", "He's always drunk.", "Keep him alive and he'll sell you ale." },
    },
    ["Guard Fengus"] = {
        Greet = { "Guard Fengus. Another big one.", "Hello, Fengus.", "Fengus. We're just visiting." },
        Say = { "Fengus guards the Gordok halls.", "An ogre with a club and no manners.", "Spare him and the new king remembers." },
    },
    ["Guard Slip'kik"] = {
        Greet = { "Guard Slip'kik. Cold today?", "Hello, Slip'kik.", "Slip'kik. Mind the trap." },
        Say = { "Slip'kik guards the north wing.", "Freeze him in a trap and sneak past.", "Not much going on upstairs, that one." },
    },
    ["Captain Kromcrush"] = {
        Greet = { "Captain Kromcrush. The king's captain.", "Hello, Kromcrush.", "Kromcrush. Your king is next." },
        Say = { "Kromcrush commands the Gordok guards.", "He calls his guards when he's in trouble.", "The king's right hand. And left." },
    },
    ["Cho'Rush the Observer"] = {
        Greet = { "Cho'Rush the Observer. The king's mage.", "Hello, Cho'Rush. Watching?", "Cho'Rush. You'll crown the winner, I hope." },
        Say = { "Cho'Rush advises King Gordok.", "An ogre mage. He watches everything.", "Win the fight and he'll crown you." },
    },
    ["King Gordok"] = {
        Greet = { "King Gordok. Lord of the ogres.", "Hello, King. Nice crown.", "Gordok. Your crown's up for grabs." },
        Say = { "Kill the king and you're the new king.", "Ogre law. Strongest wins.", "The Gordok will bow to whoever's left standing." },
    },
}

T["Scholomance"] = {
    ["Kirtonos the Herald"] = {
        Greet = { "Kirtonos the Herald. You came when I called.", "Hello, Kirtonos. Hungry?", "Herald. Who do you announce?" },
        Say = { "Kirtonos comes when the blood burns in the brazier.", "Part bat, part man, all Scourge.", "He's the herald at the school's gate." },
    },
    ["Jandice Barov"] = {
        Greet = { "Jandice Barov. Which one of you is real?", "Hello, Jandice. Lovely house.", "Jandice. The Barovs sold Caer Darrow." },
        Say = { Any = { "Jandice is one of the Barov family.", "She splits into copies of herself.", "The Barovs sold their land to the Cult of the Damned." },
            Races = { Human = { "The Barovs were nobles of Lordaeron. And traitors." } } },
    },
    ["Rattlegore"] = {
        Greet = { "Rattlegore. A pile of bones that walks.", "Hello, Rattlegore. Loud, aren't you?", "Rattlegore. The students made you." },
        Say = { "Rattlegore is a bone golem, sewn from many dead.", "The Scourge practise on corpses down here.", "He guards the lower halls of the school." },
    },
    ["Marduk Blackpool"] = {
        Greet = { "Marduk Blackpool. A death knight in a school.", "Hello, Marduk. Teaching today?", "Blackpool. Your students are scared." },
        Say = { "Marduk is a death knight of the Scourge.", "He and Vectus watch the young necromancers.", "Two of the Scourge's best, standing guard." },
    },
    ["Vectus"] = {
        Greet = { "Vectus. Marduk's partner.", "Hello, Vectus. Busy class?", "Vectus. The students won't save you." },
        Say = { "Vectus keeps the students in line.", "He fights beside Marduk.", "The young necromancers rush to help him." },
    },
    ["Ras Frostwhisper"] = {
        Greet = { "Ras Frostwhisper. Lich of the Scholomance.", "Hello, Ras. Cold in here.", "Frostwhisper. Your phylactery's ours." },
        Say = { Any = { "Ras is a lich, teaching death to the Scourge.", "He brings winter into every room.", "His soul's locked away in a phylactery." },
            Classes = { MAGE = { "A frost mage who chose to be a lich. Bad end." } } },
    },
    ["Instructor Malicia"] = {
        Greet = { "Instructor Malicia.", "Hello, Malicia. Class dismissed.", "Malicia. Your lessons are over." },
        Say = { "Malicia teaches necromancy here.", "Her students are as bad as she is.", "A teacher of the dark arts. Bad teacher." },
    },
    ["Doctor Theolen Krastinov"] = {
        Greet = { "Doctor Theolen Krastinov.", "Hello, Doctor. Busy?", "Krastinov. The Butcher of the school." },
        Say = { Any = { "Krastinov cuts up bodies for the Scourge.", "They call him the Butcher.", "Eva Sarkhoff wants him dead. So do I." },
            Classes = { PRIEST = { "He experiments on the living. The Light won't forgive that." } } },
    },
    ["Lorekeeper Polkelt"] = {
        Greet = { "Lorekeeper Polkelt.", "Hello, Polkelt. Reading?", "Polkelt. Your books are full of plague." },
        Say = { "Polkelt keeps the Scholomance's records.", "He's full of poison and plague.", "Knowledge of the worst kind." },
    },
    ["The Ravenian"] = {
        Greet = { "The Ravenian. Hungry?", "Hello, Ravenian.", "Ravenian. You're big for a student." },
        Say = { "The Ravenian is a monster of the school.", "It eats everything that falls into its pit.", "Big, hungry, and not very bright." },
    },
    ["Lord Alexei Barov"] = {
        Greet = { "Lord Alexei Barov. Lord of Caer Darrow.", "Hello, Alexei. Your sons send their regards.", "Barov. You sold your island to the dead." },
        Say = { Any = { "Alexei sold Caer Darrow to the Scourge.", "The head of the Barov family, now undead.", "His sons fight over his inheritance." },
            Races = { Human = { "He sold his own people for power. Disgraceful." } } },
    },
    ["Lady Illucia Barov"] = {
        Greet = { "Lady Illucia Barov.", "Hello, Illucia. Lovely dress.", "Illucia. The Barov lady." },
        Say = { "Illucia is Alexei's wife.", "She made her own deal with the Scourge.", "The Barovs. Traitors, every one." },
    },
    ["Darkmaster Gandling"] = {
        Greet = { "Darkmaster Gandling. Headmaster.", "Hello, Gandling. Lovely school.", "Gandling. Your students are dead." },
        Say = { Any = { "Gandling runs the Scholomance.", "He teleports you into his locked classrooms.", "The headmaster of necromancy." },
            Classes = { MAGE = { "He teaches the worst magic in the world." } } },
    },
}

T["Stratholme"] = {
    ["Hearthsinger Forresten"] = {
        Greet = { "Hearthsinger Forresten. Still singing?", "Hello, Forresten. Sing me something.", "Forresten. The city's quiet now." },
        Say = { "Forresten sang in Stratholme before it fell.", "A ghost bard, still singing in the ruins.", "His song is sad. It should be." },
    },
    ["The Unforgiven"] = {
        Greet = { "Unforgiven. You can't rest.", "Hello, spirit. I'm sorry.", "Unforgiven. Who couldn't forgive you?" },
        Say = { "The Unforgiven died in the culling.", "A spirit that can't let go.", "Arthas killed them all. Their ghosts remain." },
    },
    ["Timmy the Cruel"] = {
        Greet = { "Timmy the Cruel.", "Hello, Timmy. Big lad.", "Timmy. You're big for a Timmy." },
        Say = { "Timmy is a huge ghoul in the market square.", "Kill all the Scourge here and Timmy comes.", "He's not cruel. Just hungry." },
    },
    ["Malor the Zealous"] = {
        Greet = { "Malor the Zealous.", "Hello, Malor. Still crusading?", "Malor. Your zeal won't save you." },
        Say = { "Malor guards the Crusade's part of the city.", "A zealot of the Scarlet Crusade.", "He's mad, like all of them." },
    },
    ["Cannon Master Willey"] = {
        Greet = { "Cannon Master Willey.", "Hello, Willey. Big gun.", "Willey. Point that elsewhere." },
        Say = { "Willey fires cannons at the Scourge.", "A Scarlet who loves his cannon.", "He'll fire at us too." },
    },
    ["Archivist Galford"] = {
        Greet = { "Archivist Galford. Keeper of the Scarlet archives.", "Hello, Galford.", "Galford. Your books are going to burn." },
        Say = { "Galford keeps the Crusade's records.", "The Argent Dawn wants his archives burned.", "An archivist with a temper." },
    },
    ["Balnazzar"] = {
        Greet = { "Balnazzar. No more disguise?", "Hello, dreadlord. Or should I say Dathrohan?", "Balnazzar. You fooled the whole Crusade." },
        Say = { Any = { "Balnazzar wore Dathrohan's face for years.", "The Grand Crusader himself, a dreadlord in disguise.", "Varimathras's brother." },
            Classes = { PALADIN = { "A dreadlord leading paladins. The irony." } } },
    },
    ["Magistrate Barthilas"] = {
        Greet = { "Magistrate Barthilas.", "Hello, Magistrate. Court's closed.", "Barthilas. The city's last magistrate." },
        Say = { "Barthilas ran Stratholme before it fell.", "Now he serves the Scourge.", "A magistrate of the dead." },
    },
    ["Nerub'enkan"] = {
        Greet = { "Nerub'enkan. A nerubian lord.", "Hello, spider.", "Nerub'enkan. You serve the Scourge." },
        Say = { "Nerub'enkan guards one of the ziggurats.", "A nerubian, bound to the Scourge.", "Spiders everywhere around him." },
    },
    ["Baroness Anastari"] = {
        Greet = { "Baroness Anastari.", "Hello, Baroness. Lovely voice.", "Anastari. Stay out of my head." },
        Say = { "Anastari is a banshee of the Scourge.", "She can take over your mind.", "She guards one of the ziggurats." },
    },
    ["Maleki the Pallid"] = {
        Greet = { "Maleki the Pallid.", "Hello, Maleki. You look pale.", "Maleki. Cold, aren't you?" },
        Say = { "Maleki guards one of the ziggurats.", "A frost caster of the Scourge.", "Ice everywhere around him." },
    },
    ["Ramstein the Gorger"] = {
        Greet = { "Ramstein the Gorger.", "Hello, Ramstein. Hungry?", "Ramstein. Big abomination." },
        Say = { "Ramstein guards the Baron's door.", "A huge abomination.", "He eats everything." },
    },
    ["Baron Rivendare"] = {
        Greet = { "Baron Rivendare. Lord of the dead city.", "Hello, Baron. Let the hostages go.", "Rivendare. Kel'Thuzad's man." },
        Say = { Any = { "Rivendare rules Stratholme for the Scourge.", "He made a deal with Kel'Thuzad.", "He's holding hostages. We need to be quick." },
            Races = { Human = { "A noble of Lordaeron. Sold his soul." }, Scourge = { "A death knight of the Scourge. I was a slave like him once." } } },
    },
}

T["Sunken Temple"] = {
    ["Atal'alarion"] = {
        Greet = { "Atal'alarion. Guardian of the temple.", "Hello, Atal'alarion.", "Atal'alarion. The Atal'ai made you." },
        Say = { Any = { "Atal'alarion guards the temple's lower level.", "Light the statues and he wakes.", "A giant made by the Atal'ai." },
            Races = { Troll = { "The Atal'ai made this to guard their sins." } } },
    },
    ["Dreamscythe"] = {
        Greet = { "Dreamscythe. A green dragon.", "Hello, Dreamscythe. Ysera sends no word?", "Dreamscythe. The Dream has turned on you." },
        Say = { Any = { "Dreamscythe serves Eranikus.", "A green dragon of the Dream.", "The Nightmare got into these dragons." },
            Races = { NightElf = { "A green dragon, lost. The Dream is sick." } } },
    },
    ["Weaver"] = {
        Greet = { "Weaver. A green dragon.", "Hello, Weaver.", "Weaver. Your dreams are bad ones." },
        Say = { Any = { "Weaver serves Eranikus.", "One of Ysera's flight, gone wrong.", "The dragons here were sent to guard the temple." },
            Classes = { DRUID = { "A green dragon, lost. Ysera would weep." } } },
    },
    ["Jammal'an the Prophet"] = {
        Greet = { "Jammal'an the Prophet.", "Hello, Jammal'an. Seen the future?", "Jammal'an. Hakkar won't come." },
        Say = { Any = { "Jammal'an wants to bring Hakkar back.", "A prophet of the Atal'ai.", "He'll hex us if he can." },
            Races = { Troll = { "The Atal'ai brought Hakkar into the world once. Never again." } } },
    },
    ["Ogom the Wretched"] = {
        Greet = { "Ogom the Wretched.", "Hello, Ogom.", "Ogom. Wretched indeed." },
        Say = { "Ogom serves beside Jammal'an.", "An Atal'ai priest, risen from the dead.", "He's wretched. The name says it." },
    },
    ["Morphaz"] = {
        Greet = { "Morphaz. A green dragon.", "Hello, Morphaz.", "Morphaz. Eranikus's guard." },
        Say = { "Morphaz guards Eranikus.", "Ysera's child, lost in the swamp.", "His shard opens Eranikus's prison." },
    },
    ["Hazzas"] = {
        Greet = { "Hazzas. Another green dragon.", "Hello, Hazzas.", "Hazzas. Eranikus's guard." },
        Say = { "Hazzas guards Eranikus with Morphaz.", "Ysera's flight, turned by the Nightmare.", "His scales have gone dull and grey." },
    },
    ["Avatar of Hakkar"] = {
        Greet = { "Avatar of Hakkar.", "Hello, Soulflayer.", "Hakkar. Your Atal'ai failed." },
        Say = { Any = { "The Atal'ai want Hakkar back in the world.", "His avatar, here in the temple.", "Stop him before he's fully here." },
            Races = { Troll = { "Hakkar. The blood god. Enemy of all trolls." } } },
    },
    ["Shade of Eranikus"] = {
        Greet = { "Shade of Eranikus.", "Hello, Eranikus.", "Eranikus. Ysera's consort." },
        Say = { Any = { "Eranikus was Ysera's consort.", "Ysera sent her dragons here to keep Hakkar out.", "The Nightmare has him." },
            Races = { NightElf = { "Eranikus. Our people's guardian, lost." } } },
    },
}

---------------------------------------------------------------------------
-- Forever dungeons
---------------------------------------------------------------------------

T["Hall of Thanes"] = {
    ["Durgen Dirgehammer"] = {
        Greet = { "Durgen Dirgehammer. Keeper of the thanes' rest.", "Hello, Durgen. The hall's very loud today.", "Dirgehammer. We've come to quiet the halls." },
        Say = { Any = { "Durgen guards the Hall of Thanes.", "A hall for Ironforge's honored dead, and he's turned it into a fight.", "The dirges here are older than the city." },
            Races = { Dwarf = { "Our thanes lie in this hall. Tread softly." } } },
    },
    ["Faldrim Anvilmar"] = {
        Greet = { "Faldrim Anvilmar. An old name.", "Hello, Faldrim. The Anvilmar clan sends no word.", "Anvilmar. You carry a proud name." },
        Say = { Any = { "Faldrim carries the Anvilmar name. Not well.", "Anvilmar was where Ironforge's dwarves first trained.", "He's fallen far from his clan." },
            Races = { Dwarf = { "Anvilmar. Every young dwarf of Dun Morogh knows the name." } } },
    },
    ["Plunder"] = {
        Greet = { "Plunder. You've been busy.", "Hello, Plunder. Heavy pockets?", "Plunder. Put it all back." },
        Say = { "Plunder robs the dead in the thanes' tombs.", "A grave robber, deep in the Hall of Thanes.", "His pockets are full of dead men's things." },
    },
    ["Infurnus"] = {
        Greet = { "Infurnus. You're far from your fire.", "Hello, Infurnus. Hot down here.", "Infurnus. This hall isn't yours." },
        Say = { Any = { "Infurnus is a fire spirit loose in the halls.", "Fire, in a hall made for stone.", "Someone let the forge fires get out of hand." },
            Classes = { SHAMAN = { "A fire spirit, lost and angry." } } },
    },
    ["Magmatus"] = {
        Greet = { "Magmatus. Molten rock that walks.", "Hello, Magmatus.", "Magmatus. You belong in the deep forges." },
        Say = { Any = { "Magmatus is molten stone, given a body.", "He came up from somewhere deep and hot.", "The halls are melting where he walks." },
            Races = { Dwarf = { "Molten stone in a hall of the dead. Something's wrong below." } } },
    },
}

T["Ruins of Lordaeron"] = {
    ["Viktor the Vile"] = {
        Greet = { "Viktor the Vile.", "Hello, Viktor. Picking over the ruins?", "Viktor. Lordaeron's dead deserve better." },
        Say = { Any = { "Viktor loots the ruins of Lordaeron.", "Vile by name and by nature.", "He picks over the bones of a dead kingdom." },
            Races = { Scourge = { "This was our city. He's a pest in it." } } },
    },
    ["Lordaeron Captain"] = {
        Greet = { "Captain. Lordaeron's guard.", "Hello, Captain. Still on duty?", "Captain. Your king is gone." },
        Say = { Any = { "A captain of Lordaeron's guard, still at his post.", "He doesn't know his city fell.", "Loyal past death." },
            Races = { Human = { "He wore Lordaeron's colors. I'm sorry, Captain." }, Scourge = { "I wore the same colors, once. Before." } } },
    },
    ["The Abandoned"] = {
        Greet = { "Hello, Abandoned. Nobody came for you.", "Abandoned. I'm sorry.", "Hello there. Left behind?" },
        Say = { Any = { "The Abandoned were left behind when the city fell.", "Nobody came back for them.", "There's a lot of sorrow in these ruins." },
            Races = { Scourge = { "Left behind. Lordaeron did that to a lot of us." } } },
    },
    ["The Baron"] = {
        Greet = { "Baron. Lord of nothing, now.", "Hello, Baron. Nice ruins.", "Baron. Your title died with your city." },
        Say = { Any = { "The Baron thinks he still rules here.", "A noble of Lordaeron, still giving orders.", "His land is ash and rubble." },
            Races = { Human = { "Lordaeron's nobles had better heirs than him." } } },
    },
    ["Rath'mael"] = {
        Greet = { "Rath'mael. Something old.", "Hello, Rath'mael.", "Rath'mael. You don't belong here." },
        Say = { "Rath'mael. Something old in Lordaeron's ruins.", "Shadows cling to it.", "Something old woke up when the city died." },
    },
    ["Bjork"] = {
        Greet = { "Bjork. Big fellow.", "Hello, Bjork.", "Bjork. Out of my way." },
        Say = { "Bjork is big and loud.", "He's claimed a piece of the ruins.", "He's in the way." },
    },
    ["The Butcher"] = {
        Greet = { "Butcher. Busy?", "Hello, Butcher. Put the cleaver down.", "Butcher. Your shop's closed." },
        Say = { "The Butcher has hooks and knives.", "Lordaeron had enough butchers.", "Don't look at what's on the hooks." },
    },
    ["Witherfang"] = {
        Greet = { "Witherfang.", "Hello, beast.", "Witherfang. Your teeth are worn." },
        Say = { "Witherfang feeds on what's left in the ruins.", "A beast in a dead city.", "It's old and hungry." },
    },
}

T["Excavation Site: Wetlands"] = {
    ["Relic Guardian"] = {
        Greet = { "Relic Guardian. Still guarding?", "Hello, guardian.", "Guardian. The dig has moved on." },
        Say = { Any = { "The Explorers' League dug this guardian up.", "It guards whatever's buried here.", "Old stone, still doing its job." },
            Races = { Dwarf = { "The League's dug up something they shouldn't have." } } },
    },
    ["Highland Horror"] = {
        Greet = { "Highland Horror.", "Hello, Horror.", "Horror. You're ugly." },
        Say = { "The Highland Horror crawled out of the dig.", "Big teeth, small brain.", "The Wetlands grow them ugly." },
    },
    ["Saltspine"] = {
        Greet = { "Saltspine.", "Hello, Saltspine.", "Saltspine. Back to the bog." },
        Say = { "Saltspine came out of the marsh water.", "Spines and salt.", "The bog's full of things like that." },
    },
    ["Shadetooth"] = {
        Greet = { "Shadetooth.", "Hello, Shadetooth.", "Shadetooth. Out of the dark." },
        Say = { "Shadetooth lurks in the dig's dark corners.", "Teeth in the shadows.", "Watch the corners." },
    },
}

T["City of Dalaran"] = {
    ["Shade of the Archmage"] = {
        Greet = { "Archmage. Or what's left of you.", "Hello, shade. The Kirin Tor remember you.", "Shade. Dalaran is ruins." },
        Say = { Any = { "A shade of the Kirin Tor, still in the ruined city.", "The dome holds him in.", "Dalaran's magic is still here. Twisted." },
            Races = { Human = { "Antonidas died defending this city. Now look at it." } },
            Classes = { MAGE = { "One of the great archmages. I'd have studied under him." } } },
    },
    ["Atrexis the Grave Knight"] = {
        Greet = { "Atrexis the Grave Knight.", "Hello, Atrexis.", "Atrexis. Guarding a dead city." },
        Say = { Any = { "Atrexis guards the ruins of Dalaran.", "A grave knight of the Scourge.", "He's been here since the city fell." },
            Races = { Scourge = { "His master's knights don't scare a Forsaken." } } },
    },
}

T["Alcaz Prison"] = {
    ["Blazeroar"] = {
        Greet = { "Blazeroar. Out of your cell?", "Hello, Blazeroar. Hot, isn't it?", "Blazeroar. Theramore's prisoner." },
        Say = { Any = { "A fire spirit, locked up in Theramore's prison.", "Blazeroar's too big for his cell.", "Somebody made a mistake putting him here." },
            Alliance = { "Theramore built that prison for bandits, not fire spirits." },
            Classes = { SHAMAN = { "A fire spirit, caged. It's not natural." } } },
    },
}

---------------------------------------------------------------------------
-- Raids
---------------------------------------------------------------------------

T["Molten Core"] = {
    ["Lucifron"] = {
        Greet = { "Lucifron. First of the Firelord's lieutenants.", "Hello, Lucifron. Your curse is waiting for us?", "Lucifron. We've come for your master." },
        Say = { "Lucifron is the first of Ragnaros's lieutenants.", "His curses slow you down. Watch for them.", "He guards the way into the Core." },
    },
    ["Magmadar"] = {
        Greet = { "Magmadar. The Firelord's hound.", "Hello, boy. Good dog.", "Magmadar. Down. Stay." },
        Say = { Any = { "Magmadar is Ragnaros's core hound.", "His howl makes you run in fear.", "He sets the floor on fire." },
            Classes = { HUNTER = { "A beast of fire. It can be calmed. Maybe." } } },
    },
    ["Gehennas"] = {
        Greet = { "Gehennas. Another of Ragnaros's flamewakers.", "Hello, Gehennas. Your curse is ready, I suppose.", "Gehennas. Your rain of fire won't stop us." },
        Say = { "Gehennas serves Ragnaros.", "He rains fire on anyone close.", "His curse stops healing." },
    },
    ["Garr"] = {
        Greet = { "Garr. Lord of the firesworn.", "Hello, Garr. Lots of friends.", "Garr. Your firesworn won't save you." },
        Say = { Any = { "Garr surrounds himself with firesworn.", "The firesworn explode when they die.", "The firesworn grow his strength as they fall." },
            Classes = { SHAMAN = { "Earth and fire, both bent to Ragnaros." } } },
    },
    ["Shazzrah"] = {
        Greet = { "Shazzrah. The Firelord's mage.", "Hello, Shazzrah. Blinking about?", "Shazzrah. Stay still for once." },
        Say = { Any = { "Shazzrah blinks around the room.", "He curses anyone close.", "A mage of the Core." },
            Classes = { MAGE = { "He blinks like a mage. Bad technique, though." } } },
    },
    ["Baron Geddon"] = {
        Greet = { "Baron Geddon. A baron of living fire.", "Hello, Baron. We'll keep our distance.", "Geddon. Ragnaros's firestorm." },
        Say = { Any = { "Baron Geddon turns people into living bombs.", "Run from the group when it happens.", "A baron of fire." },
            Classes = { SHAMAN = { "Geddon fled the Elemental Plane with Ragnaros. Fire with no home." } } },
    },
    ["Sulfuron Harbinger"] = {
        Greet = { "Sulfuron Harbinger. The Firelord's herald.", "Hello, Harbinger. Announce us.", "Sulfuron. Your priests won't save you." },
        Say = { "Sulfuron keeps flamewaker priests around him.", "His hand of Ragnaros knocks you off your feet.", "The herald of Ragnaros, and last before Executus." },
    },
    ["Golemagg the Incinerator"] = {
        Greet = { "Golemagg the Incinerator. Lord of the molten giants.", "Hello, Golemagg. Where are your dogs?", "Golemagg. Your hounds are restless." },
        Say = { "Golemagg has two core hounds with him.", "The hounds can't die while he lives.", "Stand close to him and the ground shakes." },
    },
    ["Majordomo Executus"] = {
        Greet = { "Majordomo Executus. Steward of the Firelord's house.", "Hello, Executus. We're here to see your master.", "Executus. Ragnaros keeps you on a short chain." },
        Say = { "Executus speaks for Ragnaros.", "Beat him and he calls his master.", "His guards protect him." },
    },
    ["Ragnaros"] = {
        Greet = { "Ragnaros. The Firelord.", "Greetings, Firelord. You were called too soon, I hear.", "Ragnaros. We have come." },
        Say = { Any = { "Ragnaros. Lord of fire.", "The Dark Irons summoned him by mistake.", "He's been under Blackrock for centuries." },
            Races = { Dwarf = { "The Dark Irons summoned him in the War of the Three Hammers." } },
            Classes = { SHAMAN = { "The Firelord himself. Fire bows to him." } } },
    },
}

T["Onyxia's Lair"] = {
    ["Onyxia"] = {
        Greet = { "Onyxia. Brood mother.", "Hello, Onyxia. Or should I say Lady Prestor?", "Onyxia. We've come for you." },
        Say = { Any = { "Onyxia is a daughter of the black dragonflight's master.", "She whispers in Stormwind's ear as Lady Prestor.", "Her brood fill the cave." },
            Alliance = { "She has Stormwind's court fooled." } },
    },
}


T["Blackwing Lair"] = {
    ["Razorgore the Untamed"] = {
        Greet = { "Razorgore the Untamed. Guardian of the brood.", "Hello, Razorgore. Lots of eggs.", "Razorgore. Nefarian left you to do the dirty work." },
        Say = { "Razorgore guards Nefarian's eggs.", "Smash every egg and he breaks free.", "Nefarian's using him. He doesn't care if he dies." },
    },
    ["Vaelastrasz the Corrupt"] = {
        Greet = { "Vaelastrasz. I'm sorry for what he did to you.", "Hello, Vael. We'll set you free.", "Vaelastrasz. Red dragon of Alexstrasza's flight." },
        Say = { Any = { "Vaelastrasz is a red dragon Nefarian corrupted.", "He gives us his fire before the fight. Even now he's fighting it.", "He wants to die free, not as Nefarian's slave." },
            Classes = { PRIEST = { "There's still something good in him. You can feel it." } } },
    },
    ["Broodlord Lashlayer"] = {
        Greet = { "Broodlord Lashlayer.", "Hello, Broodlord. Guarding the hall?", "Lashlayer. Commander of the brood." },
        Say = { "Lashlayer commands Nefarian's dragonspawn.", "He guards the suppression room.", "A drakonid broodlord. Strong, and loyal to his master." },
    },
    ["Firemaw"] = {
        Greet = { "Firemaw. First of the three drakes.", "Hello, Firemaw. Warm in here.", "Firemaw. Nefarian's fire-breather." },
        Say = { "Firemaw's flames stack up on you. Don't stay in them long.", "One of three black drakes guarding the halls.", "Hide behind the pillar when he flaps his wings." },
    },
    ["Ebonroc"] = {
        Greet = { "Ebonroc. Second of the drakes.", "Hello, Ebonroc. Shadow suits you.", "Ebonroc. Nefarian's shadow drake." },
        Say = { "Ebonroc heals himself from your shadow.", "One of three drakes standing between us and Nefarian.", "His shadow marks you. Watch for it." },
    },
    ["Flamegor"] = {
        Greet = { "Flamegor. Last of the three.", "Hello, Flamegor. Angry already?", "Flamegor. Nefarian's temper made flesh." },
        Say = { "Flamegor goes into a frenzy. Calm him fast.", "The last drake before Chromaggus.", "Fire and fury, nothing else." },
    },
    ["Chromaggus"] = {
        Greet = { "Chromaggus. Nefarian's masterwork.", "Hello, Chromaggus. Many heads, many breaths.", "Chromaggus. You poor thing." },
        Say = { "Chromaggus breathes five kinds of death.", "Nefarian made him from every dragonflight's blood.", "A failed attempt at the chromatic flight." },
    },
    ["Nefarian"] = {
        Greet = { "Nefarian. Lord of Blackrock.", "Hello, Nefarian. Or is it Lord Victor Nefarius?", "Nefarian. We've come to end your experiments." },
        Say = { Any = { "Nefarian wants to make a chromatic dragonflight.", "He's been pulling Rend's strings from above.", "His sister Onyxia does the same in Stormwind." },
            Races = { Human = { "He's been pretending to be Lord Victor Nefarius." } } },
    },
}

T["Zul'Gurub"] = {
    ["High Priestess Jeklik"] = {
        Greet = { "High Priestess Jeklik. Priestess of the bat loa.", "Hello, Jeklik. Your bats are restless.", "Jeklik. Hakkar won't save you." },
        Say = { Any = { "Jeklik is a priestess of the bat loa, Hir'eek.", "She turns into a giant bat.", "Hakkar's hold over her is total." },
            Races = { Troll = { "Hir'eek's priestess, bowing to Hakkar. Shameful." } } },
    },
    ["High Priest Venoxis"] = {
        Greet = { "High Priest Venoxis. Priest of the snake loa.", "Hello, Venoxis. Lovely snakes.", "Venoxis. Hethiss weeps for you." },
        Say = { Any = { "Venoxis is a priest of Hethiss, the snake loa.", "He becomes a giant snake when he's hurt.", "Hakkar's poisoned every priest here." },
            Races = { Troll = { "Hethiss's high priest. Another one lost to the blood god." } } },
    },
    ["High Priestess Mar'li"] = {
        Greet = { "High Priestess Mar'li. Priestess of the spider loa.", "Hello, Mar'li. Lots of eggs.", "Mar'li. Shadra deserves better." },
        Say = { Any = { "Mar'li serves Shadra, the spider loa.", "She becomes a spider when she fights.", "Her eggs hatch fast. Watch them." },
            Races = { Troll = { "Shadra's priestess, a slave to Hakkar." } } },
    },
    ["High Priest Thekal"] = {
        Greet = { "High Priest Thekal. Priest of the tiger loa.", "Hello, Thekal.", "Thekal. Shirvallah's chosen." },
        Say = { Any = { "Thekal serves Shirvallah, the tiger loa.", "Kill his guards at the same time or they rise again.", "He becomes a tiger when he's hurt." },
            Races = { Troll = { "Shirvallah's high priest. Hakkar's slave." } } },
    },
    ["High Priestess Arlokk"] = {
        Greet = { "High Priestess Arlokk. Priestess of the panther loa.", "Hello, Arlokk. Lovely cats.", "Arlokk. Bethekk weeps for you." },
        Say = { Any = { "Arlokk serves Bethekk, the panther loa.", "She vanishes into shadow.", "Her panthers come from everywhere." },
            Races = { Troll = { "Bethekk's priestess. Another one lost." } } },
    },
    ["Bloodlord Mandokir"] = {
        Greet = { "Bloodlord Mandokir. Hakkar's champion.", "Hello, Mandokir. Nice raptor.", "Mandokir. The Gurubashi's warlord." },
        Say = { Any = { "Mandokir rides his raptor, Ohgan.", "He watches you. Don't move when he does.", "The spirits of the dead help us here." },
            Races = { Troll = { "The Gurubashi's champion, serving the blood god." } } },
    },
    ["Jin'do the Hexxer"] = {
        Greet = { "Jin'do the Hexxer.", "Hello, Jin'do. Hex anyone today?", "Jin'do. Hakkar's high priest." },
        Say = { Any = { "Jin'do brainwashes people with his hexes.", "He brought Hakkar back.", "His totems control the minds of the weak." },
            Races = { Troll = { "Jin'do. He betrayed the Gurubashi to Hakkar." } } },
    },
    ["Gahz'ranka"] = {
        Greet = { "Gahz'ranka. Out of the water?", "Hello, Gahz'ranka. Big fish.", "Gahz'ranka. We have the mudskunk lure." },
        Say = { "Gahz'ranka comes up when you fish him out.", "A sacred beast of the Gurubashi.", "He swims in the pool by the city." },
    },
    ["Gri'lek"] = {
        Greet = { "Gri'lek. Of the Iron Blood.", "Hello, Gri'lek. Big axe.", "Gri'lek. The Edge of Madness has you." },
        Say = { "Gri'lek is one of the madness spirits of Zul'Gurub.", "He chases one target at a time.", "Run and he follows." },
    },
    ["Hazza'rah"] = {
        Greet = { "Hazza'rah. The dreamweaver.", "Hello, Hazza'rah. Bad dreams?", "Hazza'rah. Keep your nightmares." },
        Say = { "Hazza'rah weaves dreams and nightmares.", "The Edge of Madness calls him up from the dark.", "Kill the illusions he summons." },
    },
    ["Renataki"] = {
        Greet = { "Renataki. Of the thousand blades.", "Hello, Renataki. I can see you.", "Renataki. Come out of the shadows." },
        Say = { "Renataki vanishes and strikes from behind.", "The Edge of Madness wakes him for a fight.", "A thousand blades. I count two." },
    },
    ["Wushoolay"] = {
        Greet = { "Wushoolay. The storm witch.", "Hello, Wushoolay. Stormy day.", "Wushoolay. Lightning won't save you." },
        Say = { "Wushoolay calls down the lightning.", "Brew the right offering and the Edge of Madness brings her.", "Spread out or the storm hits us all." },
    },
    ["Hakkar"] = {
        Greet = { "Hakkar. The Soulflayer.", "Hello, Hakkar. Back from the dead?", "Hakkar. The blood god." },
        Say = { Any = { "Hakkar wants to drink the world's blood.", "Jin'do and the priests brought him back.", "Kill the priests first. They give him strength." },
            Races = { Troll = { "Hakkar nearly destroyed the Gurubashi once. Not again." } } },
    },
}

T["Ruins of Ahn'Qiraj"] = {
    ["Kurinnaxx"] = {
        Greet = { "Kurinnaxx. First guard of the ruins.", "Hello, Kurinnaxx. Lots of sand.", "Kurinnaxx. Out of the way." },
        Say = { "Kurinnaxx is a giant silithid.", "Mind the sand traps.", "The first of the qiraji guards." },
    },
    ["General Rajaxx"] = {
        Greet = { "General Rajaxx. Commander of the qiraji army.", "Hello, Rajaxx.", "Rajaxx. Andorov is coming for you." },
        Say = { Any = { "Rajaxx leads the qiraji army.", "Andorov and his Kaldorei fight with us.", "His waves come one after another." },
            Races = { NightElf = { "Rajaxx killed Valstann Staghelm. We've come to settle it." } } },
    },
    ["Moam"] = {
        Greet = { "Moam. Stone monster.", "Hello, Moam.", "Moam. Mana-hungry, aren't you?" },
        Say = { Any = { "Moam drains mana and turns to stone.", "Hit him fast before he wakes.", "An obsidian beast of the qiraji." },
            Classes = { MAGE = { "He eats mana. Mine especially." } } },
    },
    ["Buru the Gorger"] = {
        Greet = { "Buru the Gorger.", "Hello, Buru. Hungry?", "Buru. You're very fat." },
        Say = { "Buru chases one person at a time.", "Lead him to the eggs and break them.", "He's slow and very fat." },
    },
    ["Ayamiss the Hunter"] = {
        Greet = { "Ayamiss the Hunter.", "Hello, Ayamiss.", "Ayamiss. A wasp queen." },
        Say = { "Ayamiss flies above the room.", "She sacrifices people to her larvae.", "Shoot her down." },
    },
    ["Ossirian the Unscarred"] = {
        Greet = { "Ossirian the Unscarred.", "Hello, Ossirian. Unscarred? For now.", "Ossirian. The Ruins' master." },
        Say = { "Ossirian is weak to the crystals.", "Use the crystals to make him vulnerable.", "He's never been scarred. Yet." },
    },
}

T["Temple of Ahn'Qiraj"] = {
    ["The Prophet Skeram"] = {
        Greet = { "Prophet Skeram. Voice of the old god.", "Hello, Skeram. Seen your own end yet?", "Skeram. Which one of you is real?" },
        Say = { Any = { "Skeram speaks for C'Thun at the temple gate.", "He splits into copies when he's hurt.", "He'll turn our own friends against us." },
            Classes = { PRIEST = { "Something speaks through him. Something very old." } } },
    },
    ["Lord Kri"] = {
        Greet = { "Lord Kri. One of the royal three.", "Hello, Kri. Where are your siblings?", "Kri. The royal brood's eldest." },
        Say = { "Kri is one of the three royal qiraji.", "He leaves a cloud of poison when he dies.", "Three royals, and none of them alone." },
    },
    ["Princess Yauj"] = {
        Greet = { "Princess Yauj. A royal of the hive.", "Hello, Yauj. Busy healing?", "Yauj. Your brothers can't protect you." },
        Say = { "Yauj heals the other two. Stop her casting.", "A princess of the qiraji hive.", "When she falls, the hive spills out." },
    },
    ["Vem"] = {
        Greet = { "Vem. The biggest of the royal three.", "Hello, Vem. You hit hard, I hear.", "Vem. Your kin are watching." },
        Say = { "Vem charges and throws people about.", "Kill him and Kri and Yauj go mad with grief.", "He's the heaviest of the royal brood." },
    },
    ["Battleguard Sartura"] = {
        Greet = { "Battleguard Sartura. Guardian of the temple.", "Hello, Sartura. Spinning again?", "Sartura. Your guards spin too, I hear." },
        Say = { "Sartura guards the temple with her royal guards.", "She whirls like a storm of blades.", "Get between her and the guards and you'll be cut to ribbons." },
    },
    ["Fankriss the Unyielding"] = {
        Greet = { "Fankriss the Unyielding.", "Hello, Fankriss. Big hole.", "Fankriss. The worm in the deep." },
        Say = { "Fankriss calls worms out of the tunnels.", "He dug half of these tunnels himself.", "He wounds deep. Keep the healers close." },
    },
    ["Viscidus"] = {
        Greet = { "Viscidus. Poison made flesh.", "Hello, Viscidus. You're very wet.", "Viscidus. We brought the cold." },
        Say = { Any = { "Viscidus is a giant ooze of pure poison.", "Freeze him, then shatter him to pieces.", "The little globs crawl back to make him whole." },
            Classes = { MAGE = { "He freezes. That's all I needed to know." } } },
    },
    ["Princess Huhuran"] = {
        Greet = { "Princess Huhuran. Queen of the wasps.", "Hello, Huhuran. Angry?", "Huhuran. Your sting won't stop us." },
        Say = { "Huhuran's poison spreads from one to the next.", "She goes into a frenzy. Calm her or we all die.", "A wasp princess of the hive." },
    },
    ["Emperor Vek'lor"] = {
        Greet = { "Emperor Vek'lor. One of the twin emperors.", "Hello, Vek'lor. Where's your brother?", "Vek'lor. Two emperors, one throne." },
        Say = { "Vek'lor casts. His brother Vek'nilash fights.", "The twins share their strength. Keep them apart.", "They swap places when you least want them to." },
    },
    ["Ouro"] = {
        Greet = { "Ouro. Lord of the sandworms.", "Hello, Ouro. Under the sand again?", "Ouro. You're bigger than the others." },
        Say = { "Ouro burrows and comes up where you least expect.", "The ground shakes before he comes up.", "A great sandworm of the qiraji." },
    },
    ["C'Thun"] = {
        Greet = { "C'Thun. Old god of Ahn'Qiraj.", "Hello, C'Thun. I can hear your whispers.", "C'Thun. The Kaldorei held you back for a thousand years." },
        Say = { Any = { "C'Thun is an old god, older than the titans' work.", "He's been whispering to everyone in Silithus.", "The Scarab Wall held him for a thousand years." },
            Races = { NightElf = { "The War of the Shifting Sands was fought to keep this thing down." } },
            Classes = { PRIEST = { "I hear him in my head. Stay close to me." } } },
    },
}

T["Naxxramas"] = {
    ["Anub'Rekhan"] = {
        Greet = { "Anub'Rekhan. Nerubian lord of the spider wing.", "Hello, Anub'Rekhan. Lots of legs.", "Anub'Rekhan. Your hive is lost." },
        Say = { "Anub'Rekhan calls a swarm of locusts. Run from it.", "A nerubian lord, bound to Kel'Thuzad.", "The spider wing belongs to him." },
    },
    ["Grand Widow Faerlina"] = {
        Greet = { "Grand Widow Faerlina.", "Hello, Faerlina. Your worshippers are loyal.", "Faerlina. The Cult of the Damned's priestess." },
        Say = { "Faerlina leads the cultists of the spider wing.", "Her worshippers die to calm her fury.", "She's mad with devotion to Kel'Thuzad." },
    },
    ["Maexxna"] = {
        Greet = { "Maexxna. Mother of the spider wing.", "Hello, Maexxna. Big web.", "Maexxna. Let my friends go." },
        Say = { "Maexxna wraps people in webs on the walls.", "Her venom turns you numb.", "She's the largest spider I've ever seen." },
    },
    ["Noth the Plaguebringer"] = {
        Greet = { "Noth the Plaguebringer.", "Hello, Noth. Busy brewing?", "Noth. Your plague ends here." },
        Say = { Any = { "Noth is the Plaguebringer. The name says enough.", "He curses everyone close to him.", "He blinks away and sends his skeletons." },
            Races = { Scourge = { "Plaguebringer. I know too well what a plague can do." } } },
    },
    ["Heigan the Unclean"] = {
        Greet = { "Heigan the Unclean.", "Hello, Heigan. You smell.", "Heigan. Dance with me." },
        Say = { "Heigan makes the floor erupt.", "Keep moving or the floor will finish you.", "A plague priest of the Cult." },
    },
    ["Loatheb"] = {
        Greet = { "Loatheb. Rot made flesh.", "Hello, Loatheb.", "Loatheb. Your spores won't save you." },
        Say = { Any = { "Loatheb stops healing.", "His spores give strength to anyone who stands in them.", "A giant fungus grown on the dead." },
            Classes = { PRIEST = { "Loatheb shuts out the Light. I'll do what I can." } } },
    },
    ["Instructor Razuvious"] = {
        Greet = { "Instructor Razuvious. Master of the death knight school.", "Hello, Razuvious. Class is over.", "Razuvious. Your students are mine now." },
        Say = { "Razuvious trains the death knights of Naxxramas.", "Use his own students against him.", "He hits harder than anything in here." },
    },
    ["Gothik the Harvester"] = {
        Greet = { "Gothik the Harvester.", "Hello, Gothik. Lots of dead.", "Gothik. Harvester of souls." },
        Say = { "Gothik sends waves of dead at us.", "Split the room. The dead cross over.", "He waits till the end to show himself." },
    },
    ["Highlord Mograine"] = {
        Greet = { "Highlord Mograine. The Ashbringer.", "Hello, Mograine. Your sword was holy once.", "Mograine. One of the four horsemen." },
        Say = { Any = { "Alexandros Mograine carried the Ashbringer.", "His son betrayed him, and now he rides for Kel'Thuzad.", "The greatest paladin of his day, turned." },
            Classes = { PALADIN = { "The Ashbringer himself. It's a sad sight." } } },
    },
    ["Thane Korth'azz"] = {
        Greet = { "Thane Korth'azz. A dwarf, risen.", "Hello, Korth'azz. Nice horse.", "Korth'azz. One of the four horsemen." },
        Say = { Any = { "Korth'azz throws meteors.", "A dwarf thane, raised by the Scourge.", "One of the four horsemen of Naxxramas." },
            Races = { Dwarf = { "A thane of our people. Raised to serve the dead." } } },
    },
    ["Lady Blaumeux"] = {
        Greet = { "Lady Blaumeux.", "Hello, Blaumeux. Nice dress.", "Blaumeux. One of the four horsemen." },
        Say = { "Blaumeux leaves pools of void on the floor.", "She rides beside Mograine and Korth'azz.", "Keep her marks off you." },
    },
    ["Sir Zeliek"] = {
        Greet = { "Sir Zeliek. A paladin, once.", "Hello, Zeliek. You can stop this.", "Zeliek. One of the four horsemen." },
        Say = { Any = { "Zeliek was a paladin. He regrets what he's become.", "He begs us to run.", "The horseman who still has a conscience." },
            Classes = { PALADIN = { "Zeliek still prays to the Light. It just doesn't answer." } } },
    },
    ["Patchwerk"] = {
        Greet = { "Patchwerk.", "Hello, Patchwerk. Want to play?", "Patchwerk. Kel'Thuzad's champion." },
        Say = { "Patchwerk is Kel'Thuzad's favorite abomination.", "He hits the toughest person in reach.", "Sewn together from too many bodies." },
    },
    ["Grobbulus"] = {
        Greet = { "Grobbulus.", "Hello, Grobbulus. Full of slime?", "Grobbulus. A plague experiment." },
        Say = { "Grobbulus injects people with slime.", "Run from the group when you're injected.", "He fills the room with clouds of poison." },
    },
    ["Gluth"] = {
        Greet = { "Gluth.", "Hello, Gluth. Good dog.", "Gluth. Kel'Thuzad's pet." },
        Say = { "Gluth eats the zombies to heal.", "Keep the zombies away from him.", "A dog from a nightmare." },
    },
    ["Thaddius"] = {
        Greet = { "Thaddius. An abomination of lightning.", "Hello, Thaddius.", "Thaddius. Stalagg and Feugen are gone." },
        Say = { "Thaddius is full of lightning. Positive and negative.", "Switch sides when your charge changes.", "Stalagg and Feugen powered him up." },
    },
    ["Sapphiron"] = {
        Greet = { "Sapphiron. A frost wyrm.", "Hello, Sapphiron.", "Sapphiron. Your bones are cold." },
        Say = { "Sapphiron breathes frost.", "Hide behind the ice when he takes off.", "A blue dragon, raised as a frost wyrm." },
    },
    ["Kel'Thuzad"] = {
        Greet = { "Kel'Thuzad. Master of Naxxramas.", "Hello, Kel'Thuzad. We've come for you.", "Kel'Thuzad. The lich of the Cult." },
        Say = { Any = { "Kel'Thuzad founded the Cult of the Damned.", "He was a Kirin Tor archmage, once.", "Naxxramas is his." },
            Classes = { MAGE = { "He was Kirin Tor. He threw it all away." } },
            Races = { Scourge = { "He made us what we are." } } },
    },
}

---------------------------------------------------------------------------
-- Shared, for any boss without its own (with {boss})
---------------------------------------------------------------------------
Data.BossLoreShared = Data.BossLoreShared or {}
Data.BossLoreShared.Greet = Data.BossLoreShared.Greet or {
    "{boss}. We've come a long way to see you.", "Greetings, {boss}. I'd hoped we'd meet.", "So you're {boss}.", "{boss}. Let's get this over with.",
}
Data.BossLoreShared.Say = Data.BossLoreShared.Say or {
    "So that's {boss}. Bigger than I thought.", "Careful. {boss} won't go down easy.", "{boss}. I've heard the stories.", "Stay together. {boss} is waiting.",
}

---------------------------------------------------------------------------
-- Merge into the boss lore (a plain list is the Any pool)
---------------------------------------------------------------------------
local function Pools(t)
    if type(t) ~= "table" then return nil end
    if t[1] ~= nil then return { Any = t } end
    return t
end
local lore = Data.BossLore or {}
for instance, bosses in pairs(T) do
    local data = lore[instance]
    if type(data) == "table" and type(data.Bosses) == "table" then
        for bossName, talk in pairs(bosses) do
            -- A copy, since some bosses share one table of taunts (the Fang lords)
            local entry = {}
            for k, v in pairs(type(data.Bosses[bossName]) == "table" and data.Bosses[bossName] or {}) do entry[k] = v end
            data.Bosses[bossName] = entry
            entry.Greet = Pools(talk.Greet)
            entry.Say = Pools(talk.Say)
        end
    end
end
