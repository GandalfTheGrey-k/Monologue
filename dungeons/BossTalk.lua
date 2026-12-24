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
        Greet = { "Taragaman. Neeru Fireblade wants your heart.", "So you're the hungry one under Orgrimmar.", "Greetings, demon. You're a long way from the Nether." },
        Say = { Any = { "A demon living under the Warchief's city. Nobody noticed?", "The Burning Blade feeds this thing. Look at the size of it.", "That's what all the cultists were serving." },
            Races = { Orc = { "Our people drank demon blood once. Never again." } } },
    },
    ["Jergosh the Invoker"] = {
        Greet = { "Jergosh. You invoke, I take it.", "Evening, cultist. Busy summoning?", "So you're the Burning Blade's invoker." },
        Say = { "A Burning Blade warlock, hiding in the fire under Orgrimmar.", "He's been calling demons up here for weeks.", "Watch his hands. Warlocks always start with the hands." },
    },
    ["Oggleflint"] = {
        Greet = { "Oggleflint. You've been digging under Orgrimmar.", "Hello, trogg. Can you even talk?", "So you're in charge of this lot." },
        Say = { "The troggs crawled up from below. Oggleflint leads them.", "A trogg chieftain. Biggest of a dim bunch.", "He smells worse than the lava." },
    },
    ["Bazzalan"] = {
        Greet = { "Bazzalan. Thrall wants the Searing Blade gone.", "Bazzalan. You teach orcs to love demons again.", "So you're Bazzalan. The goat with a plan." },
        Say = { Any = { "A satyr helping the Burning Blade. Demons stick together.", "Bazzalan's been whispering to the cultists for a while.", "Look at those hooves. A satyr, down here." },
            Races = { NightElf = { "Satyrs were night elves once. This one chose the Legion." } } },
    },
}

T["Wailing Caverns"] = {
    ["Lady Anacondra"] = {
        Greet = { "Anacondra. Nara Wildmane wants your gem.", "Anacondra. You were Naralex's student.", "Greetings, druid. Your dreams have turned sour." },
        Say = { Any = { "She came here to heal the Barrens. The Nightmare had other plans.", "One of Naralex's druids. The dream twisted her.", "The serpents follow her like pets." },
            Classes = { DRUID = { "A druid lost in a bad dream. It could happen to any of us." } } },
    },
    ["Lord Cobrahn"] = {
        Greet = { "Cobrahn. You followed Naralex down here and left him to his nightmare.", "Lord Cobrahn. I hear the serpent shape comes easier every day.", "Cobrahn. You took the serpent's shape and forgot your own." },
        Say = { "Cobrahn calls himself a lord. Lord of a damp cave.", "Another of Naralex's druids, lost to the dream.", "He takes the serpent's shape when he fights." },
    },
    ["Lord Pythas"] = {
        Greet = { "Pythas. You call storms in a cave.", "Pythas. Your storms don't reach down here.", "Greetings, druid. You've lost your way." },
        Say = { "Pythas calls lightning in a cave. Bold.", "He was a healer once, like the rest of them.", "The Druids of the Fang turned the caverns into a nightmare." },
    },
    ["Lord Serpentis"] = {
        Greet = { "Serpentis. You're the last of the Fang lords.", "Serpentis. You've kept the snakes well fed.", "Greetings, druid. It ends here." },
        Say = { "Serpentis holds the deepest part of the caverns.", "Four Fang lords, all mad from the same dream.", "His snakes have more sense than he does." },
    },
    ["Kresh"] = {
        Greet = { "Kresh. You never hurt anyone who stayed out of your water.", "Kresh. You've been in the water a long time.", "Easy, Kresh. We're only passing through your river." },
        Say = { "A turtle the size of a cart.", "Kresh just swims about. Not even angry, really.", "That shell would make a fine shield." },
    },
    ["Skum"] = {
        Greet = { "Skum. You live up to your name.", "Skum. The Nightmare's poison made you this.", "Skum. The caverns grew you big." },
        Say = { "The water's made the lizards huge down here.", "Skum's the biggest of them. And the ugliest.", "The dream reaches the beasts too. Look at it." },
    },
    ["Verdan the Everliving"] = {
        Greet = { "Verdan. Whatever the Nightmare promised you, it lied.", "Greetings, ancient. The dream has you too.", "Verdan. You've grown wild down here." },
        Say = { Any = { "A plant given life by the Nightmare.", "Verdan grows where the dream leaks into the world.", "Everliving, it calls itself. We'll see." },
            Classes = { DRUID = { "The Barrens' green comes from the dream. So does this thing." } } },
    },
    ["Mutanus the Devourer"] = {
        Greet = { "Mutanus. The disciple's ritual drew you out.", "So you're what's been keeping him asleep.", "Greetings, Devourer. Your feast is over." },
        Say = { Any = { "The Nightmare made itself a body. A murloc body.", "Naralex has been trapped in a dream with that thing.", "Wake Naralex, and this one shows up." },
            Classes = { DRUID = { "The Emerald Dream should never have shapes like that." } } },
    },
}

T["The Deadmines"] = {
    ["Rhahk'Zor"] = {
        Greet = { "Rhahk'Zor. VanCleef pays you in what, exactly?", "Hello, ogre. You work for VanCleef?", "So you're the one guarding the mine." },
        Say = { "VanCleef hired an ogre to watch his door.", "Rhahk'Zor only knows one word. 'Smash.'", "The Defias pay well. Even ogres." },
    },
    ["Sneed"] = {
        Greet = { "Sneed. Your mill cut the timber for VanCleef's ship.", "Sneed. You look smaller outside that shredder.", "Greetings, goblin. Selling your timber to pirates?" },
        Say = { "A goblin running the lumber for the Defias.", "Sneed builds the ship's timbers. VanCleef pays in gold.", "Goblins work for anyone with coin." },
    },
    ["Sneed's Shredder"] = {
        Greet = { "Hello, Shredder. Sneed's inside, I take it.", "Nice saws. Who's driving?", "Sneed. Come out of the shredder." },
        Say = { "That's Sneed's shredder. He's in there somewhere.", "Goblin machines. All teeth and no brakes.", "Break the machine, and the goblin falls out." },
    },
    ["Gilnid"] = {
        Greet = { "Gilnid. Your foundry built the Defias their ship.", "Gilnid. Your goblin workers look tired.", "Greetings, goblin. How's the foundry?" },
        Say = { "Gilnid melts the ore for the Defias cannons.", "A goblin foundry under Westfall. Of course.", "His slag will kill the Westfall fields for years." },
    },
    ["Mr. Smite"] = {
        Greet = { "Mr. Smite. Your captain left you to hold the deck.", "Smite. Mulgore's a long way from this ship.", "Greetings, tauren. A pirate's life, is it?" },
        Say = { Any = { "A tauren first mate on a Defias ship.", "Mr. Smite gets angrier the more you hit him.", "He changes weapons when he's losing. Watch for it." },
            Races = { Tauren = { "A tauren far from the Earth Mother. Gone to the sea." } } },
    },
    ["Captain Greenskin"] = {
        Greet = { "Greenskin. VanCleef hired you to sail a ship in a cave.", "Captain. Your ship's never touched the sea.", "Greenskin. Your crew's thin tonight." },
        Say = { "A goblin captain on a Defias ship, in a cave.", "Greenskin sails for VanCleef now. Whoever pays.", "That ship's never going anywhere. Look at it." },
    },
    ["Edwin VanCleef"] = {
        Greet = { "Edwin VanCleef. We meet at last.", "VanCleef. Gryan Stoutmantle got your letter.", "Hello, Edwin. Your Brotherhood sends its regards." },
        Say = { Any = { "So this is the man behind the Defias.", "He rebuilt Stormwind and the nobles wouldn't pay him.", "He's built a warship under Westfall. Mad, but clever." },
            Alliance = { "Stormwind's nobles cheated him. That doesn't excuse Westfall." },
            Races = { Human = { "He built Stormwind's walls with his own hands. Now he wants it to burn." } },
            Classes = { ROGUE = { "A stonemason who became a master thief. Respect, almost." } } },
    },
    ["Cookie"] = {
        Greet = { "Cookie. VanCleef hired a murloc for his galley.", "Hello, Cookie. What's for dinner?", "Cookie. Put the ladle down." },
        Say = { "A murloc cooking for pirates. I've seen everything now.", "Cookie throws food when he's angry.", "I'm not eating anything that murloc made." },
    },
}

T["Shadowfang Keep"] = {
    ["Rethilgore"] = {
        Greet = { "Rethilgore. Adamant and Ashcrombe are waiting for their keys.", "Hello, Rethilgore. Who's in the cells?", "Greetings, beast. I've come for the prisoners." },
        Say = { "Rethilgore keeps the prisoners locked below the keep.", "Arugal's wolves guard the dungeon too.", "The cells are full of people Arugal didn't finish." },
    },
    ["Razorclaw the Butcher"] = {
        Greet = { "Razorclaw. Your kitchen's fed Arugal's wolves long enough.", "Hello, Razorclaw. Busy in the kitchen?", "Razorclaw. Put the cleaver down and we'll talk." },
        Say = { "Razorclaw cuts up whatever Arugal brings in.", "I don't want to know what's on that table.", "The keep's kitchen. Smells like a slaughterhouse." },
    },
    ["Baron Silverlaine"] = {
        Greet = { "Baron Silverlaine. Arugal took your keep from you.", "Greetings, Baron. You've had guests.", "Lord Silverlaine. I'm sorry about your home." },
        Say = { Any = { "The baron's ghost still walks his own halls.", "Silverlaine held this keep before Arugal took it.", "He's dead, but he doesn't know how to leave." },
            Races = { Human = { "Silverlaine was a lord of Gilneas, once." } } },
    },
    ["Commander Springvale"] = {
        Greet = { "Springvale. You swore oaths to the Silver Hand once.", "Springvale. Your oath went the wrong way.", "Springvale. Still holding the keep for a dead lord?" },
        Say = { Any = { "He was a paladin of the Silver Hand before he died.", "Springvale's still giving orders to the dead.", "The Light left him when he went into the dark." },
            Classes = { PALADIN = { "A fallen brother. I'll make it quick for him." } } },
    },
    ["Odo the Blindwatcher"] = {
        Greet = { "Odo. You watch the courtyard with no eyes.", "Hello, Odo. Can you see me?", "Odo. Your howl gives you away." },
        Say = { "Odo can't see. He can smell, though.", "A blind beast on the walls. Arugal's idea of a guard.", "Keep quiet near Odo. Very quiet." },
    },
    ["Fenrus the Devourer"] = {
        Greet = { "Fenrus. When you fall, your master comes down.", "Hello, Fenrus. Hungry?", "Fenrus. Arugal calls you his son." },
        Say = { "Fenrus is the biggest wolf Arugal ever made.", "Kill Fenrus and Arugal comes looking.", "Look at the size of that wolf." },
    },
    ["Wolf Master Nandos"] = {
        Greet = { "Nandos. You keep a kennel in a nobleman's house.", "Hello, Nandos. Your pack's restless.", "Nandos. Your pack's smaller than it was this morning." },
        Say = { Any = { "Nandos runs Arugal's wolves.", "He trains them to hunt anything that moves.", "The pack listens to him. Mostly." },
            Classes = { HUNTER = { "He's no hunter. A hunter loves his beasts." } } },
    },
    ["Archmage Arugal"] = {
        Greet = { "Arugal. The Kirin Tor sent you to fight the Scourge. Look what you called instead.", "Arugal. We've met your children.", "Greetings, Archmage. Your keep is a mess." },
        Say = { Any = { "Arugal summoned these wolfmen to fight the Scourge.", "He calls them his children. He's quite mad.", "He was Kirin Tor once. Look at him now." },
            Classes = { MAGE = { "Dalaran trained him. This is what bad spells do to a mind." } } },
    },
}

T["The Stockade"] = {
    ["Targorr the Dread"] = {
        Greet = { "Targorr. The Dread, is it?", "Hello, Targorr. Out of your cell?", "Targorr. Redridge has buried a lot of people because of you." },
        Say = { "Targorr was locked up for killing. Now he's loose.", "An orc in Stormwind's prison. He's angry about it.", "The guards ran when the riot started." },
    },
    ["Kam Deepfury"] = {
        Greet = { "Deepfury. Motley Garmason sent us.", "Hello, Kam. Escaping?", "Kam. Thaurissan's forgotten you're down here." },
        Say = { Any = { "A Dark Iron dwarf, caught spying.", "Kam's been in here a long time.", "The Dark Irons hate everyone. Even other dwarves." },
            Races = { Dwarf = { "Dark Iron. His clan burned half of Khaz Modan." } } },
    },
    ["Hamhock"] = {
        Greet = { "Hamhock. You eat better in here than most in Westfall.", "Hello, Hamhock. Hungry?", "Greetings, ogre. Cell too small?" },
        Say = { "An ogre in the Stockade. How did they get him in here?", "Hamhock just wants out. And lunch.", "The riot let all the big ones loose." },
    },
    ["Bazil Thredd"] = {
        Greet = { "Thredd. Warden Thelwater wants his keys back.", "Thredd. VanCleef sent you in here to start this.", "Greetings, Bazil. Your riot's over." },
        Say = { Any = { "Thredd's the one who started the riot.", "He's Defias. He takes orders from VanCleef.", "The Stockade riot was his plan." },
            Alliance = { "The Stockade guards owe us one after this." } },
    },
    ["Dextren Ward"] = {
        Greet = { "Ward. Councilman Millstipe sent us from Darkshire.", "Dextren. Duskwood remembers the people you buried.", "Greetings, Ward. Back to your cell." },
        Say = { "Dextren Ward. Locked up for murder.", "He's not Defias. Just a killer.", "Of all the prisoners, he's the worst." },
    },
    ["Bruegal Ironknuckle"] = {
        Greet = { "Bruegal. The riot let you out of the back cell.", "Ironknuckle. You've been waiting for someone to come by.", "Bruegal. Stormwind locked you up for a reason." },
        Say = { "Bruegal's the one the guards whisper about.", "He's hard to find. Like he wants it that way.", "Big hands. Ironknuckle fits." },
    },
}

T["Blackfathom Deeps"] = {
    ["Ghamoo-ra"] = {
        Greet = { "Ghamoo-ra. The cultists must feed you well.", "Easy, Ghamoo-ra. We only need you out of the way.", "Ghamoo-ra. The Twilight's Hammer keep you fat and angry." },
        Say = { "The Twilight's Hammer keep a giant turtle.", "Ghamoo-ra's shell is thicker than a castle wall.", "Just a turtle. A very big, very angry turtle." },
    },
    ["Lady Sarevess"] = {
        Greet = { "Lady Sarevess. What brings Azshara's children this far from the sea?", "Greetings, naga. You're far from the sea.", "Sarevess. Your people's queen sends you here?" },
        Say = { Any = { "The naga came up into the deeps. Wonder why.", "Sarevess shoots arrows. Odd, for a naga.", "The naga were night elves, ten thousand years ago." },
            Races = { NightElf = { "Highborne, once. The sea twisted them into this." } } },
    },
    ["Gelihast"] = {
        Greet = { "Gelihast. Murloc king?", "Gelihast. Your shrine's full of things your people stole from the drowned.", "Hello, Gelihast. Your tribe swims in water Elune's priestesses once blessed." },
        Say = { "The murlocs here worship whatever's down below.", "Gelihast's shrine is full of offerings.", "A murloc chief in a temple. Strange place." },
    },
    ["Lorgus Jett"] = {
        Greet = { "Lorgus Jett. Your cult's prayers carry a long way in this water.", "Jett. You were a shaman once. What did the deep whisper to you?", "Greetings, Jett. Praying to the deep?" },
        Say = { "The Twilight's Hammer cult has taken over the temple.", "Jett's one of their priests. A shaman gone wrong.", "They worship something in the dark water." },
    },
    ["Baron Aquanis"] = {
        Greet = { "Baron Aquanis. Whoever lit the Fathom Core owes you an apology.", "Greetings, Baron. Who called you?", "Aquanis. The cult bound you to their altar. We're here to end it." },
        Say = { Any = { "A water elemental, bound to the temple.", "The cult summoned it with the Fathom Core.", "Aquanis is only here because someone called him." },
            Classes = { SHAMAN = { "The water here is angry. Bound against its will." } } },
    },
    ["Twilight Lord Kelris"] = {
        Greet = { "Twilight Lord Kelris. You sleep very soundly for a man waiting for the world to end.", "Kelris. Your cultists bled out on the steps to bring us here.", "Wake up, Kelris. The braziers are lit." },
        Say = { "Kelris leads the Twilight's Hammer here.", "He sleeps beside the altar. Waiting for the end of the world.", "The Twilight's Hammer want the world to end. Kelris most of all." },
    },
    ["Old Serra'kis"] = {
        Greet = { "Old Serra'kis. You've circled these halls since they flooded.", "Easy, Serra'kis. We're not here to swim with you.", "Serra'kis. I'd rather meet you on dry land." },
        Say = { "Serra'kis is old. Very old.", "Something big in the dark water.", "It hunts in the flooded halls." },
    },
    ["Aku'mai"] = {
        Greet = { "Aku'mai. The cultists left you alone down here with us.", "So the Twilight's Hammer prays to you, Aku'mai. I expected more.", "Three heads, Aku'mai, and every one of them looking at me." },
        Say = { "The Twilight's Hammer feeds Aku'mai.", "Aku'mai is a servant of the old gods, they say.", "Three heads. All of them hungry." },
    },
}

T["Gnomeregan"] = {
    ["Grubbis"] = {
        Greet = { "Grubbis. The troggs came up from the deep when the city fell.", "Grubbis. You've been living in a gnome's house.", "Grubbis. Chomper doesn't look happy to see us." },
        Say = { Any = { "The troggs came up from below and took the city.", "Grubbis leads the troggs in the outer halls.", "Troggs everywhere, and Grubbis is the biggest." },
            Races = { Gnome = { "Troggs in our city. It still hurts to see." } } },
    },
    ["Viscous Fallout"] = {
        Greet = { "Easy, Fallout. You're what's left of the radiation.", "Viscous Fallout. You glow.", "Viscous Fallout. Gnomeregan's poison made you." },
        Say = { Any = { "The radiation made this ooze.", "It's what Gnomeregan's poison leaves behind.", "Don't touch it. Really, don't." },
            Races = { Gnome = { "Our own fallout. We did this to ourselves." } } },
    },
    ["Electrocutioner 6000"] = {
        Greet = { "Electrocutioner. You were built to guard Gnomeregan, not Thermaplugg.", "Six thousand. Thermaplugg turned your guns on the people who built you.", "Electrocutioner. Your lightning's still running on gnome power." },
        Say = { Any = { "A gnome machine, built to keep intruders out.", "Thermaplugg turned the city's machines against us.", "It hums like it's about to explode." },
            Races = { Gnome = { "We built that. It's not ours anymore." } } },
    },
    ["Crowd Pummeler 9-60"] = {
        Greet = { "Pummeler. The gnomes built you to break up crowds. We're a small one.", "Nine-sixty. Thermaplugg's had you guarding the halls since the city fell.", "Pummeler. Your gears are rusted with radiation." },
        Say = { "A machine built to keep crowds back.", "Thermaplugg uses it on gnomes now.", "Big fists, no mind." },
    },
    ["Dark Iron Ambassador"] = {
        Greet = { "Dark Iron Ambassador. Visiting?", "Ambassador. What did Thaurissan promise Thermaplugg?", "Ambassador. The Dark Irons always turn up where there's a traitor." },
        Say = { Any = { "The Dark Irons are making deals with Thermaplugg.", "An ambassador, down here. Something's being traded.", "Thermaplugg's friends are no friends of ours." },
            Races = { Dwarf = { "Dark Iron in Gnomeregan. They want something." }, Gnome = { "Thermaplugg sold us to the Dark Irons." } } },
    },
    ["Mekgineer Thermaplugg"] = {
        Greet = { "Thermaplugg. Mekkatorque trusted you.", "Greetings, Thermaplugg. Traitor.", "Mekgineer. You poisoned your own city to keep the throne." },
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
        Greet = { "Ramtusk. Charlga sent you to stop us.", "Ramtusk. Your warriors fall one by one.", "Well met, Overlord. Your guards weren't much." },
        Say = { "Ramtusk leads the quilboar warriors of the kraul.", "He's got more scars than sense.", "The overlord. Hits like a falling tree." },
    },
    ["Agathelos the Raging"] = {
        Greet = { "Agathelos. Agamaggan's blood runs hot in you.", "Agathelos. The quilboar say Agamaggan's spirit lives in you.", "Agathelos. The quilboar call you holy." },
        Say = { Any = { "A huge boar, blessed by Agamaggan's blood.", "The quilboar worship that thing.", "When it charges, get out of the way." },
            Races = { Tauren = { "Agamaggan died fighting the Legion. His blood made all these thorns." } } },
    },
    ["Blind Hunter"] = {
        Greet = { "Blind Hunter. I know you can hear me.", "Hello, bat. Don't bother looking.", "Blind Hunter. You hang from the ceiling and listen." },
        Say = { "It can't see. It hunts by sound alone.", "A blind bat the size of a raptor.", "Keep quiet and it might miss you. It won't." },
    },
    ["Charlga Razorflank"] = {
        Greet = { "Charlga. You made a pact with the Scourge to keep your tribe safe.", "Hello, Charlga. Your Death's Head send their regards.", "Razorflank. We need to talk about your new friends." },
        Say = { Any = { "Charlga leads the Death's Head quilboar.", "She's been making deals with the Scourge.", "Kill her and the kraul falls apart." },
            Races = { Tauren = { "The quilboar have hated my people since Mulgore. She's the worst of them." } } },
    },
    ["Earthcaller Halmgar"] = {
        Greet = { "Halmgar. The earth spirits you bind want to go home.", "Halmgar. You call stone spirits to fight for the Razorfen.", "Earthcaller. The earth isn't yours to command." },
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
        Greet = { "Thalnos. The Crusade buried you out back and you came up anyway.", "Hello, Thalnos. Still dead?", "Thalnos. Your blood magic is cold now." },
        Say = { Any = { "Thalnos was a Crusade mage. Now he's undead.", "The graveyard has its own ghosts.", "A bloodmage, risen in the Crusade's own graveyard." },
            Classes = { MAGE = { "Blood magic. A dark path for a mage." } } },
    },
    ["Houndmaster Loksey"] = {
        Greet = { "Loksey. Your hounds have run down too many refugees.", "Hello, Loksey. Hold the hounds back.", "Loksey. Your dogs are hungry." },
        Say = { "Loksey keeps the Crusade's hounds.", "The dogs are fed on prisoners, I'd guess.", "He shouts 'Release the hounds' a lot." },
    },
    ["Arcanist Doan"] = {
        Greet = { "Doan. The Crusade burns mages, and here you are reading in their library.", "Hello, Doan. Reading?", "Doan. Those books aren't yours." },
        Say = { Any = { "Doan keeps the Crusade's library.", "He's stolen half the books from Dalaran's ruins.", "An arcanist hoarding knowledge for the Crusade." },
            Classes = { MAGE = { "Those books belong to the Kirin Tor." } } },
    },
    ["Herod"] = {
        Greet = { "Herod. You said you wanted a real challenge.", "Herod. Your recruits are watching from the doorway.", "Herod. Your armory's ours." },
        Say = { "Herod is the Crusade's champion.", "He spins with that axe. Stay back.", "Herod shouts. A lot." },
    },
    ["High Inquisitor Fairbanks"] = {
        Greet = { "High Inquisitor Fairbanks. They've hidden you away.", "Hello, Fairbanks. Still awake?", "Fairbanks. What did Whitemane do to you?" },
        Say = { Any = { "Fairbanks was the High Inquisitor, once.", "He's hidden away in the cathedral.", "They keep him locked away. Somebody wants him quiet." },
            Classes = { PALADIN = { "He was Silver Hand once. Before the Crusade." } } },
    },
    ["Scarlet Commander Mograine"] = {
        Greet = { "Mograine. Your father carried the Ashbringer. What do you carry?", "Hello, Mograine. Your cathedral is very red.", "Mograine. Your Crusade has lost its mind." },
        Say = { Any = { "Mograine leads the Crusade in the cathedral.", "His father carried the Ashbringer.", "He betrayed his own father for the Crusade." },
            Classes = { PALADIN = { "The Ashbringer's son, leading madmen." } } },
    },
    ["High Inquisitor Whitemane"] = {
        Greet = { "Whitemane. Mograine's down. Are you going to raise him again?", "Hello, Whitemane. Raising anyone today?", "Whitemane. Your Light has gone sour." },
        Say = { Any = { "Whitemane can raise Mograine from the dead.", "The High Inquisitor of the Crusade.", "She's devoted. Mad, but devoted." },
            Classes = { PRIEST = { "She uses the Light to raise the dead. That's wrong." } } },
    },
}

T["Razorfen Downs"] = {
    ["Tuten'kash"] = {
        Greet = { "Tuten'kash. You come when the gong rings.", "Tuten'kash. Someone rang the gong.", "Tuten'kash. The Scourge brought you all this way." },
        Say = { "Ring the gong and the spiders come. Then this one.", "A Scourge spider, deep in quilboar land.", "Tuten'kash. Eight legs, all of them bad news." },
    },
    ["Mordresh Fire Eye"] = {
        Greet = { "Mordresh Fire Eye. Your eyes are burning.", "Hello, Mordresh. Dead suits you.", "Fire Eye. The Scourge got to you too." },
        Say = { "Mordresh was a quilboar once. The Scourge raised him.", "He casts fire with dead hands.", "The Downs are full of quilboar who sold out to the dead." },
    },
    ["Glutton"] = {
        Greet = { "Glutton. You look full.", "Hello, Glutton. Dinner's over.", "Glutton. The Scourge stitched you from everything the quilboar couldn't eat." },
        Say = { "An undead quilboar who never stops eating.", "He's fat for a dead thing.", "Glutton gets stronger the more he eats." },
    },
    ["Ragglesnout"] = {
        Greet = { "Ragglesnout. You hide in the far corner of the barrow.", "Hello, Ragglesnout. Hiding?", "Ragglesnout. Found you." },
        Say = { "Ragglesnout serves the Scourge like the rest.", "A quilboar priest who turned to the dead.", "Not many see Ragglesnout. Lucky us." },
    },
    ["Amnennar the Coldbringer"] = {
        Greet = { "Amnennar. The quilboar sold you their dead.", "Hello, lich. You're a long way from Lordaeron.", "Coldbringer. The quilboar bowed to you, did they?" },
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
        Greet = { "Baelog. Your crew's still here, I see.", "Baelog. Prospector Stormpike wants your journal.", "Baelog. Ironforge's been wondering where you went." },
        Say = { Any = { "Baelog's expedition came down and never went back up.", "He and his crew are dead or worse.", "His chest is still full of supplies." },
            Races = { Dwarf = { "A brother of the stone, lost to Uldaman." } } },
    },
    ["Ironaya"] = {
        Greet = { "Ironaya. We've come for the secrets of the makers.", "Hello, Ironaya. We mean no harm to the vault.", "Ironaya. The titans built you well." },
        Say = { Any = { "Ironaya has guarded this door since before history.", "The titans made her from stone and iron.", "She doesn't care who we are. Only what we're near." },
            Races = { Dwarf = { "The old stories say the titans made us from stone. She's proof." } } },
    },
    ["Obsidian Sentinel"] = {
        Greet = { "Sentinel. You guard an empty hall for makers who forgot you.", "Hello, sentinel. Your post's an old one.", "Sentinel. I'm only passing through." },
        Say = { "A titan guard of black glass.", "It breaks into shards when you hit it.", "It never sleeps. It never needed to." },
    },
    ["Ancient Stone Keeper"] = {
        Greet = { "Keeper. The titans aren't coming back for you.", "Hello, Keeper. The halls are still yours.", "Stone Keeper. We've come to see the vaults." },
        Say = { "The Stone Keeper guards the old halls.", "It was here before any dwarf city.", "Titan work. It just waits." },
    },
    ["Galgann Firehammer"] = {
        Greet = { "Firehammer. Thaurissan sent you digging for titan secrets.", "Hello, Galgann. Looting?", "Firehammer. Thaurissan sent you for the relics?" },
        Say = { Any = { "A Dark Iron digging for titan relics.", "Galgann's after the same things we are.", "The Dark Irons want Uldaman's secrets." },
            Races = { Dwarf = { "Dark Iron. Firehammer's no friend of Ironforge." } } },
    },
    ["Grimlok"] = {
        Greet = { "Grimlok. Your troggs broke into a titan vault with clubs.", "Grimlok. The troggs worship you. They shouldn't.", "Grimlok. Your troggs are everywhere." },
        Say = { "Grimlok is the biggest trogg in Uldaman.", "The troggs see him as a god.", "He's guarding the way down." },
    },
    ["Archaedas"] = {
        Greet = { "Archaedas. We've come for the Discs of Norgannon.", "Hello, Archaedas. Sorry to wake you.", "Archaedas. Your makers left long ago." },
        Say = { Any = { "Archaedas guards the titans' discs.", "The keeper of the whole vault.", "Wake him and the stone guardians wake too." },
            Races = { Dwarf = { "The titans' own watcher. Our history is written here." } } },
    },
}

T["Zul'Farrak"] = {
    ["Antu'sul"] = {
        Greet = { "Antu'sul. You feed travelers to your basilisks.", "Hello, Antu'sul. Your pets are restless.", "Antu'sul. You keep a nasty zoo." },
        Say = { Any = { "Antu'sul breeds basilisks for the Sandfury.", "His pets will turn you to stone.", "He calls them his children. They bite." },
            Races = { Troll = { "Sandfury. Cousins, once. Not anymore." } } },
    },
    ["Theka the Martyr"] = {
        Greet = { "Theka. The Sandfury made a martyr of you.", "Hello, Theka. The scarabs love you.", "Martyr. What did you give yourself to?" },
        Say = { "Theka gave himself to the scarabs. Now he turns into one.", "The Martyr, they call him.", "His tomb crawls with beetles." },
    },
    ["Witch Doctor Zum'rah"] = {
        Greet = { "Witch Doctor Zum'rah. Your graveyard's busy.", "Hello, Zum'rah. Raise many today?", "Zum'rah. Your dead are restless." },
        Say = { Any = { "Zum'rah raises the Sandfury dead in the graveyard.", "His zombies come up out of the sand.", "A witch doctor who fights with corpses." },
            Races = { Troll = { "Voodoo, used on the dead like this. Shameful." } } },
    },
    ["Nekrum Gutchewer"] = {
        Greet = { "Nekrum. You eat the dead of your own tribe.", "Hello, Nekrum. Hungry?", "Gutchewer. Stay back." },
        Say = { "Nekrum chews guts. The name says it all.", "A dead Sandfury, and still hungry.", "He comes with the stair fight. Watch for him." },
    },
    ["Shadowpriest Sezz'ziz"] = {
        Greet = { "Sezz'ziz. Your loa stopped listening a long time ago.", "Sezz'ziz. Your shadows are thin in this sun.", "Shadowpriest. Your shadows don't scare me." },
        Say = { Any = { "A shadow priest of the Sandfury.", "Sezz'ziz serves the dark loa.", "He fights with Nekrum on the stairs." },
            Classes = { PRIEST = { "Shadow priest. The dark side of what I do." } } },
    },
    ["Sergeant Bly"] = {
        Greet = { "Sergeant Bly. You look like you need a hand.", "Hello, Bly. Caged?", "Sergeant. Your crew still with you?" },
        Say = { "Bly and his crew came for the treasure and got caught.", "Free them and they'll help. For a while.", "Bly wants the Divino-matic Rod. So does everyone." },
    },
    ["Hydromancer Velratha"] = {
        Greet = { "Velratha. Tabetha wants her tiara back.", "Velratha. Your sacred pool's going dry.", "Hydromancer. Your water's very still." },
        Say = { "Velratha guards the sacred pool.", "A water mage of the Sandfury.", "She keeps Gahz'rilla's pool." },
    },
    ["Ruuzlu"] = {
        Greet = { "Ruuzlu. Ukorz is hiding behind you.", "Ruuzlu. An executioner with nobody left to execute.", "Ruuzlu. Step aside or fall." },
        Say = { "Ruuzlu stands guard for Ukorz.", "Ruuzlu guards the chief. Kill him first and Ukorz comes down.", "He's the last thing between us and the chief." },
    },
    ["Gahz'rilla"] = {
        Greet = { "Gahz'rilla. Wizzle Brassbolts wants one of your scales.", "Hello, Gahz'rilla. All heads accounted for?", "Gahz'rilla. You rise when the gong rings." },
        Say = { Any = { "Gahz'rilla. The Sandfury's sacred hydra.", "Ring the gong and up it comes.", "Its scales are worth a fortune to the goblins." },
            Races = { Troll = { "A sacred beast, kept in a pool like a pet." } } },
    },
    ["Chief Ukorz Sandscalp"] = {
        Greet = { "Ukorz. Your warriors charged down the stairs. They didn't come back.", "Ukorz. You watch your temple steps from the top. Come down.", "Chief. Your city's falling." },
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
        Greet = { "Razorlash. Theradras's poison made your thorns.", "Razorlash. You've overgrown the whole cavern.", "Razorlash. Keep your vines to yourself." },
        Say = { "Razorlash. A plant that hates everything.", "It lashes. Hence the name.", "Plants should not be this angry." },
    },
    ["Lord Vyletongue"] = {
        Greet = { "Vyletongue. You've been poisoning Zaetar's tomb.", "Hello, Vyletongue. Your satyrs are rude.", "Vyletongue. A satyr calling himself a lord." },
        Say = { Any = { "Vyletongue leads the satyrs here.", "A satyr lord in a sacred cave.", "His tongue is as vile as his name." },
            Races = { NightElf = { "A satyr. Once one of my people." } } },
    },
    ["Celebras the Cursed"] = {
        Greet = { "Celebras. Your father's spirit wants you free.", "Hello, Celebras. I'm sorry about your father.", "Celebras. We can lift your curse." },
        Say = { Any = { "Celebras is Zaetar's son. Cursed, not wicked.", "He wants to be free of this place.", "Beat him and he'll help us." },
            Classes = { DRUID = { "Son of Zaetar. Grandson of Cenarius himself." } } },
    },
    ["Landslide"] = {
        Greet = { "Landslide. Theradras made you from her own stone.", "Landslide. Your princess has gone bad. You don't have to.", "Landslide. Don't fall on me." },
        Say = { "Landslide. A giant made of rock.", "It moves like an earthquake.", "Theradras sent her biggest child." },
    },
    ["Tinkerer Gizlock"] = {
        Greet = { "Tinkerer Gizlock. Lost?", "Hello, Gizlock. Treasure hunting?", "Gizlock. You came down here for the treasure. So did we." },
        Say = { "Gizlock is a goblin who came for the treasure.", "Goblins go anywhere there's money.", "His bombs work. Unlike most goblin things." },
    },
    ["Rotgrip"] = {
        Greet = { "Rotgrip. The poisoned water agrees with you.", "Easy, Rotgrip. We're only passing through.", "Rotgrip. You live in the water, then." },
        Say = { "Rotgrip lurks in the poisoned falls.", "A huge lizard, rotting where it stands.", "Don't let it grab you." },
    },
    ["Princess Theradras"] = {
        Greet = { "Theradras. Zaetar loved you. Look what's left.", "Hello, Theradras. Your children are a menace.", "Theradras. Zaetar's spirit still calls for you." },
        Say = { Any = { "Zaetar was killed by their own children. The centaur.", "The princess of the earth, daughter of Therazane.", "Her children are the centaur." },
            Races = { Tauren = { "The centaur are her children. That explains a lot." } } },
    },
}


T["Blackrock Depths"] = {
    ["High Interrogator Gerstahn"] = {
        Greet = { "High Interrogator Gerstahn. Busy day in the cells?", "Gerstahn. Kharan Mighthammer sends his regards from his cell.", "Gerstahn. Your questions are over." },
        Say = { "Gerstahn runs the Dark Iron prison.", "A shadow priestess who tortures for the emperor.", "Half the cells down here are full of her work." },
    },
    ["Lord Roccor"] = {
        Greet = { "Lord Roccor. Ragnaros left you to watch the tunnels. We got past anyway.", "Hello, Roccor. Hot, isn't it?", "Roccor. Ragnaros sends you to watch the Dark Irons?" },
        Say = { "Roccor is a fire elemental, one of Ragnaros's.", "The Firelord's servants walk freely down here.", "He guards the ring of law." },
    },
    ["Houndmaster Grebmar"] = {
        Greet = { "Grebmar. Your hounds smell us. So do you, I'd guess.", "Hello, Grebmar. Your hounds look hungry.", "Houndmaster. Call off the dogs and we'll talk." },
        Say = { "Grebmar keeps the Dark Iron's core hounds.", "His dogs breathe fire. Literally.", "He drinks with the guards in the Shadowforge City." },
    },
    ["High Justice Grimstone"] = {
        Greet = { "High Justice Grimstone. Is this a trial?", "Hello, Grimstone. Your ring of law is busy.", "Grimstone. We'll take whatever you throw at us." },
        Say = { "Grimstone runs the Ring of Law. Fights to the death.", "The Dark Irons call this justice.", "He picks the beasts. We pick the outcome." },
    },
    ["Fineous Darkvire"] = {
        Greet = { "Fineous Darkvire. Your halls are well built. I'm sorry about what happens next.", "Hello, Fineous. Lost something?", "Darkvire. I hear you lost a hammer." },
        Say = { "Fineous is the Dark Irons' chief architect.", "He has Ironfel, the hammer. Somebody wants it back.", "Look at his halls. He's good at what he does." },
    },
    ["Lord Incendius"] = {
        Greet = { "Lord Incendius. The Black Anvil's still warm from your hammer.", "Incendius. The Thorium Brotherhood would love to see your anvil.", "Incendius. Ragnaros keeps you at the anvil day and night." },
        Say = { Any = { "Incendius works the Black Anvil.", "A fire lord in a dwarf's forge.", "He'll forge your bones if you let him." },
            Classes = { SHAMAN = { "Fire, bent to forge weapons for the wrong side." } } },
    },
    ["Bael'Gar"] = {
        Greet = { "Bael'Gar. The Dark Irons called you up and then sealed the pit. Doesn't that bother you?", "Hello, Bael'Gar. Big, aren't you?", "Bael'Gar. The Dark Irons woke you, didn't they?" },
        Say = { Any = { "Bael'Gar is a giant fire elemental.", "Ragnaros's power runs through him.", "The Dark Irons summoned something they can't control." },
            Races = { Dwarf = { "The Dark Irons' fire came from the War of the Three Hammers. Look what it grew into." } } },
    },
    ["General Angerforge"] = {
        Greet = { "General Angerforge. Your sentries didn't see us coming.", "Hello, General. Your army's small today.", "Angerforge. Call your reserves now. You'll want them." },
        Say = { Any = { "Angerforge commands the Dark Iron army.", "He calls reinforcements when he's losing.", "The emperor's best soldier." },
            Races = { Dwarf = { "Dark Iron general. His clan nearly burned Ironforge once." } } },
    },
    ["Golem Lord Argelmach"] = {
        Greet = { "Argelmach. Your golems are still warm from the forge.", "Argelmach. Gnomes would pay a fortune for your notes.", "Argelmach. Your machines are loud." },
        Say = { "Argelmach builds the Dark Irons' golems.", "He wakes his golems when he's hurt.", "A Dark Iron engineer. Clever and mad." },
    },
    ["Hurley Blackbreath"] = {
        Greet = { "Hurley Blackbreath. Drinking again?", "Hello, Hurley. Good ale?", "Hurley. That recipe isn't yours." },
        Say = { Any = { "Hurley stole the Thunderbrew recipe.", "The Grim Guzzler's toughest drunk.", "He'll fight for his ale. To the death, probably." },
            Races = { Dwarf = { "He stole the Thunderbrew recipe. That's a crime in Ironforge." } } },
    },
    ["Plugger Spazzring"] = {
        Greet = { "Plugger. Your regulars are a little rough tonight.", "Hello, Plugger. A round for my friends.", "Plugger. Pour me a Dark Iron ale and I'll keep my hands where you can see them." },
        Say = { "Plugger runs the Grim Guzzler.", "Don't steal his ale. He'll throw mugs.", "The best tavern in the Shadowforge City. The only one." },
    },
    ["Phalanx"] = {
        Greet = { "Phalanx. We're not here to start a brawl in the Guzzler.", "Hello, Phalanx. We're just here for a drink.", "Phalanx. The bar's that way. Let us through." },
        Say = { "Phalanx guards the Grim Guzzler.", "A huge golem built to keep order.", "He wakes up when the bar fight starts." },
    },
    ["Ambassador Flamelash"] = {
        Greet = { "Ambassador Flamelash. Tell your master the Dark Irons have visitors.", "Hello, Flamelash. Visiting the Dark Irons?", "Flamelash. The Dark Irons roll out the carpet for you." },
        Say = { Any = { "Flamelash speaks for Ragnaros down here.", "The Firelord's envoy to the Dark Irons.", "He summons fire spirits from the runes." },
            Classes = { SHAMAN = { "An envoy of the Firelord. The fire hates him too." } } },
    },
    ["Magmus"] = {
        Greet = { "Magmus. We've come to see the emperor. Step aside.", "Hello, Magmus. Hot work, guarding a throne.", "Magmus. You're between us and Thaurissan." },
        Say = { "Magmus guards the throne room.", "A golem of molten rock.", "Past him is the emperor." },
    },
    ["Emperor Dagran Thaurissan"] = {
        Greet = { "Emperor Thaurissan. Princess Moira's father is waiting for an answer.", "Hello, Dagran. Where's Moira?", "Thaurissan. Your empire ends here." },
        Say = { Any = { "Thaurissan leads the Dark Iron dwarves.", "He took Princess Moira. Some say she went willingly.", "His ancestor started the War of the Three Hammers." },
            Races = { Dwarf = { "That's the man who took our princess." } } },
    },
}

T["Blackrock Spire"] = {
    ["Highlord Omokk"] = {
        Greet = { "Omokk. You've got a gem we need for a key.", "Highlord. Your ogres sold out to Rend. Did you?", "Omokk. You sit on that rock like it's a throne." },
        Say = { "Omokk leads the ogres of Blackrock Spire.", "The ogres serve the Blackrock orcs.", "He's huge, even for an ogre." },
    },
    ["Shadow Hunter Vosh'gajin"] = {
        Greet = { "Vosh'gajin. Your curses won't scare us off.", "Hello, Vosh'gajin. Your hexes are wasted on me.", "Vosh'gajin. You're a long way from the jungle." },
        Say = { Any = { "A troll shadow hunter, serving the Blackrock clan.", "Vosh'gajin hexes anyone who comes close.", "The Smolderthorn trolls work for Rend." },
            Races = { Troll = { "A shadow hunter serving Rend. Shame on her." } } },
    },
    ["War Master Voone"] = {
        Greet = { "Voone. The Smolderthorn sold themselves to Rend for a few axes.", "Hello, Voone. Your axes are dull.", "War Master. Your gem belongs to us now." },
        Say = { "Voone leads the Smolderthorn trolls.", "A troll war master. He throws axes.", "His tribe fights for Rend Blackhand." },
    },
    ["Mother Smolderweb"] = {
        Greet = { "Mother Smolderweb. Your webs cover half the lower Spire.", "Smolderweb. Your children have been biting us all the way here.", "Easy, mother. We only want to get past." },
        Say = { "Mother Smolderweb. Queen of the spiders.", "Her webs fill the lower Spire.", "Spiders everywhere. This is her nest." },
    },
    ["Quartermaster Zigris"] = {
        Greet = { "Zigris. Your storeroom's well stocked. Rend's been busy.", "Hello, Zigris. Counting supplies?", "Zigris. Rend's army runs on your supplies." },
        Say = { "Zigris keeps the Blackrock supplies.", "A Bloodaxe orc, keeping the stores.", "He's not much of a fighter. Just a clerk with a gun." },
    },
    ["Halycon"] = {
        Greet = { "Halycon. Your pack's dead and your mate's next.", "Easy, Halycon. Rend won't feed you tonight.", "Halycon. The Bloodaxe raised you to hunt people. Not us." },
        Say = { "Halycon is the Bloodaxe's prized worg.", "She guards Gizrul's den.", "Kill her and her mate comes." },
    },
    ["Gizrul the Slavener"] = {
        Greet = { "Gizrul the Slavener. Come for your mate?", "Hello, Gizrul. I'm sorry about Halycon.", "Gizrul. We met Halycon on the way in." },
        Say = { "Gizrul comes for revenge when Halycon falls.", "A huge worg, mad with grief.", "He's slavering. Disgusting." },
    },
    ["Overlord Wyrmthalak"] = {
        Greet = { "Wyrmthalak. Rend gave you the lower Spire. We're taking it back.", "Hello, Wyrmthalak. Your guards are down.", "Overlord. Your gem is the last piece of a key we need." },
        Say = { "Wyrmthalak commands the lower Spire.", "He serves Rend and Nefarian both.", "He'll call for help. Watch the doors." },
    },
    ["Pyroguard Emberseer"] = {
        Greet = { "Pyroguard Emberseer. Chained in your own fire.", "Hello, Emberseer. Comfortable?", "Emberseer. Your chains won't hold." },
        Say = { Any = { "The Blackhand cultists keep Emberseer chained.", "A fire elemental bound to the Spire.", "Free him and he'll burn everything." },
            Classes = { SHAMAN = { "Fire, chained against its will." } } },
    },
    ["Solakar Flamewreath"] = {
        Greet = { "Solakar. Your rookery's full of eggs. Not for long.", "Flamewreath. Nefarian's hatchery smells of sulfur and old smoke.", "Solakar. Your whelps keep coming. So do we." },
        Say = { "Solakar guards the dragon eggs.", "The Blackrock want more dragons for Nefarian.", "Touch the eggs and he comes." },
    },
    ["Warchief Rend Blackhand"] = {
        Greet = { "Rend Blackhand. Your father died in this mountain too.", "Hello, Rend. Warchief, is it?", "Rend. Your father would be ashamed." },
        Say = { Any = { "Rend calls himself Warchief of the Dark Horde.", "He's Nefarian's puppet.", "He and his brother Maim lead the Blackrock." },
            Horde = { "Rend thinks he's Warchief. Thrall would like a word." },
            Races = { Orc = { "Rend. A traitor to the true Horde." } } },
    },
    ["Gyth"] = {
        Greet = { "Gyth. Rend's waiting for you to bring him down to us.", "Hello, Gyth. Carrying the Warchief?", "Gyth. Nefarian built you for Rend." },
        Say = { "Gyth is Rend's dragon mount.", "A chromatic dragon. Nefarian's work.", "Kill the dragon and Rend falls off." },
    },
    ["The Beast"] = {
        Greet = { "Beast. Rend keeps you by the gate so nobody reaches him.", "Easy, Beast. Your fire breath won't stop all of us.", "Beast. You're bigger than they said." },
        Say = { "The Beast guards the upper Spire.", "A huge core hound. It breathes fire.", "Even Rend's orcs keep clear of it." },
    },
    ["General Drakkisath"] = {
        Greet = { "General Drakkisath. Nefarian's brand is behind you. We've come for it.", "Hello, Drakkisath. Your master's upstairs, I take it.", "Drakkisath. We've come for the brand on your altar." },
        Say = { "Drakkisath guards the way to Nefarian.", "His brand opens the door to Blackwing Lair.", "A black dragonspawn general, and the Spire's real master." },
    },
}

T["Dire Maul"] = {
    ["Zevrim Thornhoof"] = {
        Greet = { "Zevrim. Your altar's sticky with blood.", "Hello, Zevrim. Who's on your altar today?", "Thornhoof. Eldre'Thalas deserves better guests." },
        Say = { Any = { "Zevrim sacrifices captives on that altar.", "A satyr lord squatting in the old Highborne city.", "He's cruel even for a satyr." },
            Races = { NightElf = { "A satyr. He was one of us, ten thousand years ago." } } },
    },
    ["Hydrospawn"] = {
        Greet = { "Hydrospawn. The Highborne's fountains made you. Now you guard them.", "Hello, water spirit. You're far from the sea.", "Hydrospawn. The satyrs keep you here." },
        Say = { Any = { "Hydrospawn haunts the pools of Eldre'Thalas.", "A water elemental, trapped in a ruined city.", "Watch the floor. It throws geysers." },
            Classes = { SHAMAN = { "The water here is bound, and it hates it." } } },
    },
    ["Lethtendris"] = {
        Greet = { "Lethtendris. Feeding on the city's magic?", "Hello, Lethtendris. Your imp's very small.", "Lethtendris. The old magic won't save you." },
        Say = { Any = { "Lethtendris drains magic from the Highborne's wards.", "She keeps an imp named Pimgib.", "She's hungry for magic, like an addict." },
            Races = { NightElf = { "One of my own people, gone back to the old hunger." } } },
    },
    ["Alzzin the Wildshaper"] = {
        Greet = { "Alzzin. The ancient trees remember what they were before you.", "Hello, Alzzin. Which shape today?", "Wildshaper. The satyrs bow to you, I hear." },
        Say = { Any = { "Alzzin rules the satyrs of Dire Maul's east wing.", "He changes shape when he's hurt.", "The satyrs here have rotted the old gardens." },
            Classes = { DRUID = { "Wildshaper. A druid's gift, twisted by a demon's." } } },
    },
    ["Tendris Warpwood"] = {
        Greet = { "Tendris. The satyrs poisoned you. We're sorry.", "Hello, Tendris. You've grown crooked.", "Warpwood. Your roots run through the whole wing." },
        Say = { Any = { "Tendris is an ancient, warped by Highborne magic.", "He guards the Warpwood Quarter.", "The whole wing is grown over by his roots." },
            Classes = { DRUID = { "An ancient, twisted. He should be free, not this." } } },
    },
    ["Illyanna Ravenoak"] = {
        Greet = { "Illyanna. Ferra's guarding you well.", "Ravenoak. Your bear looks angrier than you do.", "Ravenoak. Lower your bow." },
        Say = { Any = { "Illyanna hunts the Warpwood Quarter with her bear.", "She's an archer. Stay close or get shot.", "The Highborne's last hunters guard these halls." },
            Classes = { HUNTER = { "A good shot with a good bear. Shame about the company she keeps." } } },
    },
    ["Magister Kalendris"] = {
        Greet = { "Kalendris. The Shen'dralar still hide behind your books.", "Hello, Kalendris. You look pale.", "Kalendris. Your magic is fading." },
        Say = { Any = { "Kalendris is one of the last Shen'dralar.", "He casts shadow, not arcane. Something changed.", "The Highborne here live on borrowed magic." },
            Classes = { MAGE = { "The Highborne taught magic to the world, once." } } },
    },
    ["Immol'thar"] = {
        Greet = { "Immol'thar. The pylons are down. You're loose.", "Hello, demon. Your prison's cracking.", "Immol'thar. Prince Tortheldrin's been drinking your power for ages." },
        Say = { Any = { "The Highborne bound Immol'thar to feed their magic.", "Break the pylons and the demon's free.", "They chained a demon to keep themselves alive." },
            Classes = { WARLOCK = { "A bound demon. Not bad work, for elves." } } },
    },
    ["Prince Tortheldrin"] = {
        Greet = { "Prince Tortheldrin. You chained a demon to keep your people alive.", "Hello, Prince. Your city's in ruins.", "Tortheldrin. We've dealt with your demon." },
        Say = { Any = { "Tortheldrin leads the last Highborne of Eldre'Thalas.", "He bound a demon to keep his people alive.", "A prince of a people who should be gone." },
            Races = { NightElf = { "The Highborne. Our ancestors' great shame." } } },
    },
    ["Guard Mol'dar"] = {
        Greet = { "Mol'dar. We're here to see the king.", "Mol'dar. You look bored. We'll fix that.", "Mol'dar. Let us by." },
        Say = { "Mol'dar guards the Gordok halls.", "Gordok ogres. They like gold and fighting.", "Leave him standing and the king gives you a gift." },
    },
    ["Stomper Kreeg"] = {
        Greet = { "Stomper Kreeg. Drunk again?", "Hello, Kreeg. What's brewing?", "Kreeg. Pour one for us. We just crowned your new king." },
        Say = { "Kreeg brews for the Gordok and drinks most of it.", "He's always drunk.", "Keep him alive and he'll sell you ale." },
    },
    ["Guard Fengus"] = {
        Greet = { "Fengus. Your king's asleep. Let us through.", "Fengus. You're bigger than the door you guard.", "Fengus. We're just visiting." },
        Say = { "Fengus guards the Gordok halls.", "An ogre with a club and no manners.", "Spare him and the new king remembers." },
    },
    ["Guard Slip'kik"] = {
        Greet = { "Guard Slip'kik. Cold today?", "Slip'kik. You sit on a frost trap like it's a chair.", "Slip'kik. Mind the trap." },
        Say = { "Slip'kik guards the north wing.", "Freeze him in a trap and sneak past.", "Not much going on upstairs, that one." },
    },
    ["Captain Kromcrush"] = {
        Greet = { "Kromcrush. Your king is weaker than he looks.", "Captain. The Gordok talk about you like you're the real king.", "Kromcrush. Your king is next." },
        Say = { "Kromcrush commands the Gordok guards.", "He calls his guards when he's in trouble.", "The king's right hand. And left." },
    },
    ["Cho'Rush the Observer"] = {
        Greet = { "Cho'Rush. You whisper in Gordok's ear. Who whispers in yours?", "Hello, Cho'Rush. Watching?", "Cho'Rush. You'll crown the winner, I hope." },
        Say = { "Cho'Rush advises King Gordok.", "An ogre mage. He watches everything.", "Win the fight and he'll crown you." },
    },
    ["King Gordok"] = {
        Greet = { "King Gordok. Your captain's been eyeing your crown.", "Gordok. We're here about your throne.", "Gordok. Your crown's up for grabs." },
        Say = { "Kill the king and you're the new king.", "Ogre law. Strongest wins.", "The Gordok will bow to whoever's left standing." },
    },
}

T["Scholomance"] = {
    ["Kirtonos the Herald"] = {
        Greet = { "Kirtonos the Herald. You came when I called.", "Hello, Kirtonos. Hungry?", "Herald. Who do you announce?" },
        Say = { "Kirtonos comes when the blood burns in the brazier.", "Part bat, part man, all Scourge.", "He's the herald at the school's gate." },
    },
    ["Jandice Barov"] = {
        Greet = { "Jandice Barov. Which one of you is real?", "Jandice. Which of you am I talking to?", "Jandice. The Barovs sold Caer Darrow." },
        Say = { Any = { "Jandice is one of the Barov family.", "She splits into copies of herself.", "The Barovs sold their land to the Cult of the Damned." },
            Races = { Human = { "The Barovs were nobles of Lordaeron. And traitors." } } },
    },
    ["Rattlegore"] = {
        Greet = { "Rattlegore. The Cult built you from failed students.", "Hello, Rattlegore. Loud, aren't you?", "Rattlegore. The students made you." },
        Say = { "Rattlegore is a bone golem, sewn from many dead.", "The Scourge practise on corpses down here.", "He guards the lower halls of the school." },
    },
    ["Marduk Blackpool"] = {
        Greet = { "Marduk. You watch the Cult's experiments from up here.", "Hello, Marduk. Teaching today?", "Blackpool. Your students are scared." },
        Say = { "Marduk is a death knight of the Scourge.", "He and Vectus watch the young necromancers.", "Two of the Scourge's best, standing guard." },
    },
    ["Vectus"] = {
        Greet = { "Vectus. Your plagued hatchlings are cracking out of their shells.", "Hello, Vectus. Busy class?", "Vectus. The students won't save you." },
        Say = { "Vectus keeps the students in line.", "He fights beside Marduk.", "The young necromancers rush to help him." },
    },
    ["Ras Frostwhisper"] = {
        Greet = { "Frostwhisper. Magistrate Marduke told us about your soul vessel.", "Ras. You gave your heart away for this cold.", "Frostwhisper. Your phylactery's ours." },
        Say = { Any = { "Ras is a lich, teaching death to the Scourge.", "He brings winter into every room.", "His soul's locked away in a phylactery." },
            Classes = { MAGE = { "A frost mage who chose to be a lich. Bad end." } } },
    },
    ["Instructor Malicia"] = {
        Greet = { "Malicia. Your students ran when they saw us.", "Instructor. You teach the Cult's children to kill.", "Malicia. Your lessons are over." },
        Say = { "Malicia teaches necromancy here.", "Her students are as bad as she is.", "A teacher of the dark arts. Bad teacher." },
    },
    ["Doctor Theolen Krastinov"] = {
        Greet = { "Krastinov. Eva Sarkhoff remembers your face.", "Hello, Doctor. Busy?", "Doctor. Your surgery smells of old blood." },
        Say = { Any = { "Krastinov cuts up bodies for the Scourge.", "They call him the Butcher.", "Eva Sarkhoff wants him dead. So do I." },
            Classes = { PRIEST = { "He experiments on the living. The Light won't forgive that." } } },
    },
    ["Lorekeeper Polkelt"] = {
        Greet = { "Polkelt. Every book you keep is a recipe for plague.", "Hello, Polkelt. Reading?", "Polkelt. Your books are full of plague." },
        Say = { "Polkelt keeps the Scholomance's records.", "He's full of poison and plague.", "Knowledge of the worst kind." },
    },
    ["The Ravenian"] = {
        Greet = { "The Ravenian. Hungry?", "Ravenian. The Cult keeps you in a pit and feeds you its mistakes.", "Ravenian. You're big for a student." },
        Say = { "The Ravenian is a monster of the school.", "It eats everything that falls into its pit.", "Big, hungry, and not very bright." },
    },
    ["Lord Alexei Barov"] = {
        Greet = { "Lord Barov. Your sons want the deed to your estate.", "Hello, Alexei. Your sons send their regards.", "Barov. You sold your island to the dead." },
        Say = { Any = { "Alexei sold Caer Darrow to the Scourge.", "The head of the Barov family, now undead.", "His sons fight over his inheritance." },
            Races = { Human = { "He sold his own people for power. Disgraceful." } } },
    },
    ["Lady Illucia Barov"] = {
        Greet = { "Lady Barov. Your house is a school for necromancers now.", "Illucia. Your heirs fight over a deed you sold away.", "Illucia. You traded Caer Darrow for a seat in Gandling's halls." },
        Say = { "Illucia is Alexei's wife.", "She made her own deal with the Scourge.", "The Barovs. Traitors, every one." },
    },
    ["Darkmaster Gandling"] = {
        Greet = { "Gandling. You scattered us through your rooms. We found our way back.", "Headmaster. The Barov heirs want their island back.", "Gandling. Your students are dead." },
        Say = { Any = { "Gandling runs the Scholomance.", "He teleports you into his locked classrooms.", "The headmaster of necromancy." },
            Classes = { MAGE = { "He teaches the worst magic in the world." } } },
    },
}

T["Stratholme"] = {
    ["Hearthsinger Forresten"] = {
        Greet = { "Hearthsinger Forresten. Still singing?", "Hello, Forresten. Sing me something.", "Forresten. You sang in Stratholme's taverns once." },
        Say = { "Forresten sang in Stratholme before it fell.", "A ghost bard, still singing in the ruins.", "His song is sad. It should be." },
    },
    ["The Unforgiven"] = {
        Greet = { "Unforgiven. You can't rest.", "Hello, spirit. I'm sorry.", "Unforgiven. Who couldn't forgive you?" },
        Say = { "The Unforgiven died in the culling.", "A spirit that can't let go.", "Arthas killed them all. Their ghosts remain." },
    },
    ["Timmy the Cruel"] = {
        Greet = { "Timmy. You crawled out of the market square when the ghouls fell.", "Timmy. The ghouls in the square answer to you, do they?", "Timmy. You're big for a Timmy." },
        Say = { "Timmy is a huge ghoul in the market square.", "Kill all the Scourge here and Timmy comes.", "He's not cruel. Just hungry." },
    },
    ["Malor the Zealous"] = {
        Greet = { "Malor. Aurius wants the Medallion of Faith back.", "Hello, Malor. Still crusading?", "Malor. Your zeal won't save you." },
        Say = { "Malor guards the Crusade's part of the city.", "A zealot of the Scarlet Crusade.", "He's mad, like all of them." },
    },
    ["Cannon Master Willey"] = {
        Greet = { "Willey. Your cannon's aimed at the wrong side of the street.", "Willey. Your riflemen are lining up. So are we.", "Willey. Point that elsewhere." },
        Say = { "Willey fires cannons at the Scourge.", "A Scarlet who loves his cannon.", "He'll fire at us too." },
    },
    ["Archivist Galford"] = {
        Greet = { "Galford. Duke Zverenhoff wants your archive burned.", "Galford. You keep the Crusade's lies on neat shelves.", "Galford. Your books are going to burn." },
        Say = { "Galford keeps the Crusade's records.", "The Argent Dawn wants his archives burned.", "An archivist with a temper." },
    },
    ["Balnazzar"] = {
        Greet = { "Balnazzar. No more disguise?", "Hello, dreadlord. Or should I say Dathrohan?", "Balnazzar. You fooled the whole Crusade." },
        Say = { Any = { "Balnazzar wore Dathrohan's face for years.", "The Grand Crusader himself, a dreadlord in disguise.", "Balnazzar's brother serves the Forsaken now. Funny family." },
            Classes = { PALADIN = { "A dreadlord leading paladins. The irony." } } },
    },
    ["Magistrate Barthilas"] = {
        Greet = { "Barthilas. You ran for the Baron's gate the moment you saw us.", "Hello, Magistrate. Court's closed.", "Magistrate. The Scourge kept you in office." },
        Say = { "Barthilas ran Stratholme before it fell.", "Now he serves the Scourge.", "A magistrate of the dead." },
    },
    ["Nerub'enkan"] = {
        Greet = { "Nerub'enkan. The Scourge made your people march for it.", "Nerub'enkan. Your ziggurat's coming down.", "Nerub'enkan. You serve the Scourge." },
        Say = { "Nerub'enkan guards one of the ziggurats.", "A nerubian, bound to the Scourge.", "Spiders everywhere around him." },
    },
    ["Baroness Anastari"] = {
        Greet = { "Baroness. You were a lady of Stratholme before the plague.", "Anastari. Stay out of my head.", "Anastari. The Baron keeps you in his house like a pet ghost." },
        Say = { "Anastari is a banshee of the Scourge.", "She can take over your mind.", "She guards one of the ziggurats." },
    },
    ["Maleki the Pallid"] = {
        Greet = { "Maleki. Your ziggurat feeds the Baron's power.", "Hello, Maleki. You look pale.", "Maleki. Cold, aren't you?" },
        Say = { "Maleki guards one of the ziggurats.", "A frost caster of the Scourge.", "Ice everywhere around him." },
    },
    ["Ramstein the Gorger"] = {
        Greet = { "Ramstein. You're the last door before the Baron.", "Hello, Ramstein. Hungry?", "Ramstein. The Baron's guards come when you fall." },
        Say = { "Ramstein guards the Baron's door.", "Ramstein kicks people across the room. Stay close to the wall.", "He eats everything." },
    },
    ["Baron Rivendare"] = {
        Greet = { "Rivendare. Ysida Harmon's in your cage. We're here for her.", "Hello, Baron. Let the hostages go.", "Rivendare. Kel'Thuzad gave you a horse and took your soul." },
        Say = { Any = { "Rivendare rules Stratholme for the Scourge.", "He made a deal with Kel'Thuzad.", "He's holding hostages. We need to be quick." },
            Races = { Human = { "A noble of Lordaeron. Sold his soul." }, Scourge = { "A death knight of the Scourge. I was a slave like him once." } } },
    },
}

T["Sunken Temple"] = {
    ["Atal'alarion"] = {
        Greet = { "Atal'alarion. We solved the statues. Here you are.", "Atal'alarion. The Atal'ai left you down here alone.", "Atal'alarion. The Atal'ai made you." },
        Say = { Any = { "Atal'alarion guards the temple's lower level.", "Light the statues and he wakes.", "A giant made by the Atal'ai." },
            Races = { Troll = { "The Atal'ai made this to guard their sins." } } },
    },
    ["Dreamscythe"] = {
        Greet = { "Dreamscythe. Ysera sent you to watch the Atal'ai, not to guard them.", "Hello, Dreamscythe. Ysera sends no word?", "Dreamscythe. The Dream has turned on you." },
        Say = { Any = { "Dreamscythe follows Eranikus into madness. Ysera's flight is breaking.", "A green dragon of the Dream.", "The Nightmare got into these dragons." },
            Races = { NightElf = { "A green dragon, lost. The Dream is sick." } } },
    },
    ["Weaver"] = {
        Greet = { "Weaver. The Nightmare got to you first.", "Weaver. Your dreams are torn.", "Weaver. Your dreams are bad ones." },
        Say = { Any = { "Weaver's another of Ysera's dragons, lost to the same sickness.", "One of Ysera's flight, gone wrong.", "The dragons here were sent to guard the temple." },
            Classes = { DRUID = { "A green dragon, lost. Ysera would weep." } } },
    },
    ["Jammal'an the Prophet"] = {
        Greet = { "Jammal'an. The Gurubashi exiled your people for this.", "Hello, Jammal'an. Seen the future?", "Jammal'an. Hakkar won't come." },
        Say = { Any = { "Jammal'an wants to bring Hakkar back.", "A prophet of the Atal'ai.", "He'll hex us if he can." },
            Races = { Troll = { "The Atal'ai brought Hakkar into the world once. Never again." } } },
    },
    ["Ogom the Wretched"] = {
        Greet = { "Ogom. Even the Atal'ai call you wretched.", "Ogom. Your prayers to Hakkar fall on dead ears.", "Ogom. You bled the swamp's trolls for a god who isn't coming." },
        Say = { "Ogom serves beside Jammal'an.", "An Atal'ai priest, risen from the dead.", "He's wretched. The name says it." },
    },
    ["Morphaz"] = {
        Greet = { "Morphaz. You came to keep the Atal'ai asleep.", "Morphaz. Wake up. This isn't your fight.", "Morphaz. The Nightmare twisted Eranikus first. You followed." },
        Say = { "Morphaz guards Eranikus's chamber. He has a shard we need.", "Ysera's child, lost in the swamp.", "His shard opens Eranikus's prison." },
    },
    ["Hazzas"] = {
        Greet = { "Hazzas. Ysera trusted you with this temple.", "Hazzas. Eranikus's madness got into you too.", "Hazzas. Your scales have gone grey." },
        Say = { "Hazzas guards Eranikus with Morphaz.", "Ysera's flight, turned by the Nightmare.", "His scales have gone dull and grey." },
    },
    ["Avatar of Hakkar"] = {
        Greet = { "Avatar. The Atal'ai sank a city to bring you this far.", "Soulflayer. Your body's still in Zul'Gurub. This shadow's all you get.", "Hakkar. Your Atal'ai failed." },
        Say = { Any = { "The Atal'ai want Hakkar back in the world.", "His avatar, here in the temple.", "Stop him before he's fully here." },
            Races = { Troll = { "Hakkar. The blood god. Enemy of all trolls." } } },
    },
    ["Shade of Eranikus"] = {
        Greet = { "Eranikus. Itharius waits in the swamp for you.", "Eranikus. Fight it. You're stronger than this.", "Eranikus. Ysera hasn't given up on you." },
        Say = { Any = { "Eranikus was Ysera's consort.", "Ysera sent her dragons here to keep Hakkar out.", "The Nightmare has him." },
            Races = { NightElf = { "Eranikus. Our people's guardian, lost." } } },
    },
}

---------------------------------------------------------------------------
-- Forever dungeons
---------------------------------------------------------------------------

T["Hall of Thanes"] = {
    ["Durgen Dirgehammer"] = {
        Greet = { "Durgen. The thanes' rest is broken. Who broke it?", "Hello, Durgen. The hall's very loud today.", "Dirgehammer. We've come to quiet the halls." },
        Say = { Any = { "Durgen guards the Hall of Thanes.", "A hall for Ironforge's honored dead, and he's turned it into a fight.", "The dirges here are older than the city." },
            Races = { Dwarf = { "Our thanes lie in this hall. Tread softly." } } },
    },
    ["Faldrim Anvilmar"] = {
        Greet = { "Faldrim. The thanes would be ashamed to see you here.", "Hello, Faldrim. The Anvilmar clan sends no word.", "Anvilmar. You carry a proud name." },
        Say = { Any = { "Faldrim carries the Anvilmar name. Not well.", "Anvilmar was where Ironforge's dwarves first trained.", "He's fallen far from his clan." },
            Races = { Dwarf = { "Anvilmar. Every young dwarf of Dun Morogh knows the name." } } },
    },
    ["Plunder"] = {
        Greet = { "Plunder. You've been busy.", "Hello, Plunder. Heavy pockets?", "Plunder. Put it all back." },
        Say = { "Plunder robs the dead in the thanes' tombs.", "A grave robber, deep in the Hall of Thanes.", "His pockets are full of dead men's things." },
    },
    ["Infurnus"] = {
        Greet = { "Infurnus. You're far from your fire.", "Infurnus. The dwarves carved these halls for their dead, not for you.", "Infurnus. This hall isn't yours." },
        Say = { Any = { "Infurnus is a fire spirit loose in the halls.", "Fire, in a hall made for stone.", "Someone let the forge fires get out of hand." },
            Classes = { SHAMAN = { "A fire spirit, lost and angry." } } },
    },
    ["Magmatus"] = {
        Greet = { "Magmatus. You came up through the floor of a burial hall.", "Magmatus. The thanes' tombs are cracking from your heat.", "Magmatus. You belong in the deep forges." },
        Say = { Any = { "Magmatus is molten stone, given a body.", "He came up from somewhere deep and hot.", "The halls are melting where he walks." },
            Races = { Dwarf = { "Molten stone in a hall of the dead. Something's wrong below." } } },
    },
}

T["Ruins of Lordaeron"] = {
    ["Viktor the Vile"] = {
        Greet = { "Viktor. You've been picking over Lordaeron's bones.", "Hello, Viktor. Picking over the ruins?", "Viktor. Lordaeron's dead deserve better." },
        Say = { Any = { "Viktor loots the ruins of Lordaeron.", "Vile by name and by nature.", "He picks over the bones of a dead kingdom." },
            Races = { Scourge = { "This was our city. He's a pest in it." } } },
    },
    ["Lordaeron Captain"] = {
        Greet = { "Captain. Your king fell in the throne room upstairs.", "Hello, Captain. Still on duty?", "Captain. Your king is gone." },
        Say = { Any = { "A captain of Lordaeron's guard, still at his post.", "He doesn't know his city fell.", "He's still guarding the walls. Loyal past death." },
            Races = { Human = { "He wore Lordaeron's colors. I'm sorry, Captain." }, Scourge = { "I wore the same colors, once. Before." } } },
    },
    ["The Abandoned"] = {
        Greet = { "Hello, Abandoned. Nobody came for you.", "Abandoned. I'm sorry.", "Hello there. Left behind?" },
        Say = { Any = { "The Abandoned were left behind when the city fell.", "Nobody came back for them.", "There's a lot of sorrow in these ruins." },
            Races = { Scourge = { "Left behind. Lordaeron did that to a lot of us." } } },
    },
    ["The Baron"] = {
        Greet = { "Baron. Terenas gave out titles. Terenas is dead.", "Baron. You rule over rubble and call it a court.", "Baron. Your title died with your city." },
        Say = { Any = { "The Baron thinks he still rules here.", "A noble of Lordaeron, still giving orders.", "His land is ash and rubble." },
            Races = { Human = { "Lordaeron's nobles had better heirs than him." } } },
    },
    ["Rath'mael"] = {
        Greet = { "Rath'mael. Whatever you are, the ruins don't want you.", "Rath'mael. You crawled out from under the capital's ashes.", "Rath'mael. You don't belong here." },
        Say = { "Rath'mael. Something old in Lordaeron's ruins.", "Shadows cling to it.", "Something old woke up when the city died." },
    },
    ["Bjork"] = {
        Greet = { "Bjork. You've moved into the old capital like it's yours.", "Bjork. Kings walked these halls before you.", "Bjork. Out of my way." },
        Say = { "Bjork is big and loud.", "He's claimed a piece of the ruins.", "He's in the way." },
    },
    ["The Butcher"] = {
        Greet = { "Butcher. Busy?", "Hello, Butcher. Put the cleaver down.", "Butcher. Your shop's closed." },
        Say = { "The Butcher has hooks and knives.", "Lordaeron had enough butchers.", "Don't look at what's on the hooks." },
    },
    ["Witherfang"] = {
        Greet = { "Witherfang. You've been gnawing on the old city's bones.", "Easy, Witherfang. There's nothing left here worth guarding.", "Witherfang. Your teeth are worn." },
        Say = { "Witherfang feeds on what's left in the ruins.", "A beast in a dead city.", "It's old and hungry." },
    },
}

T["Excavation Site: Wetlands"] = {
    ["Relic Guardian"] = {
        Greet = { "Relic Guardian. Still guarding?", "Guardian. The Explorers' League dug you up by mistake.", "Guardian. The dig has moved on." },
        Say = { Any = { "The Explorers' League dug this guardian up.", "It guards whatever's buried here.", "Old stone, still doing its job." },
            Races = { Dwarf = { "The League's dug up something they shouldn't have." } } },
    },
    ["Highland Horror"] = {
        Greet = { "Easy, Horror. The diggers ran off when you came.", "Horror. You've scared the whole dig away.", "Horror. You're ugly." },
        Say = { "The Highland Horror crawled out of the dig.", "Big teeth, small brain.", "The Wetlands grow them ugly." },
    },
    ["Saltspine"] = {
        Greet = { "Saltspine. You've been lurking in the dig's flooded trench.", "Easy, Saltspine. Your spines are pointed at me.", "Saltspine. Back to the bog." },
        Say = { "Saltspine came out of the marsh water.", "Mind its spines. It's been sitting in that brine for years.", "The bog's full of things like that." },
    },
    ["Shadetooth"] = {
        Greet = { "Shadetooth. You've been hunting the diggers in the dark.", "Shadetooth. Come out where I can see you.", "Shadetooth. Out of the dark." },
        Say = { "Shadetooth lurks in the dig's dark corners.", "Teeth in the shadows.", "Watch the corners. It hunts from the dark." },
    },
}

T["City of Dalaran"] = {
    ["Shade of the Archmage"] = {
        Greet = { "Archmage. Or what's left of you.", "Hello, shade. The Kirin Tor remember you.", "Archmage. You're still guarding your study after all this time." },
        Say = { Any = { "A shade of the Kirin Tor, still in the ruined city.", "The dome holds him in.", "Dalaran's magic is still here. Twisted." },
            Races = { Human = { "Antonidas died defending this city. Now look at it." } },
            Classes = { MAGE = { "One of the great archmages. I'd have studied under him." } } },
    },
    ["Atrexis the Grave Knight"] = {
        Greet = { "Atrexis. You guard a city that burned years ago.", "Grave knight. The Kirin Tor's halls are empty now.", "Atrexis. Archimonde's armies broke these walls. Why are you still here?" },
        Say = { Any = { "Atrexis guards the ruins of Dalaran.", "A grave knight of the Scourge.", "He's been here since the city fell." },
            Races = { Scourge = { "His master's knights don't scare a Forsaken." } } },
    },
}

T["Alcaz Prison"] = {
    ["Blazeroar"] = {
        Greet = { "Blazeroar. Out of your cell?", "Hello, Blazeroar. Hot, isn't it?", "Blazeroar. Lady Proudmoore's jailers sent us to check on you." },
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
        Greet = { "Lucifron. We came down through the Core to find you.", "Hello, Lucifron. Your curse is waiting for us?", "Lucifron. We've come for your master." },
        Say = { "Lucifron is the first of Ragnaros's lieutenants.", "His curses slow you down. Watch for them.", "He guards the way into the Core." },
    },
    ["Magmadar"] = {
        Greet = { "Magmadar. Your master lets you roam the whole Core, doesn't he?", "Easy, Magmadar. Your master's not watching.", "Magmadar. Your panic won't scare us off." },
        Say = { Any = { "Magmadar is Ragnaros's core hound.", "His howl makes you run in fear.", "He sets the floor on fire." },
            Classes = { HUNTER = { "A beast of fire. It can be calmed. Maybe." } } },
    },
    ["Gehennas"] = {
        Greet = { "Gehennas. Your curse won't stop us healing.", "Hello, Gehennas. Your curse is ready, I suppose.", "Gehennas. Your rain of fire won't stop us." },
        Say = { "Gehennas curses us so healing does less. Dispel it fast.", "He rains fire on anyone close.", "His curse stops healing." },
    },
    ["Garr"] = {
        Greet = { "Garr. Half of Thunderaan's soul is chained to you.", "Garr. Your firesworn will burst when they die. We've planned for it.", "Garr. Your firesworn won't save you." },
        Say = { Any = { "Garr surrounds himself with firesworn.", "The firesworn explode when they die.", "The firesworn grow his strength as they fall." },
            Classes = { SHAMAN = { "Earth and fire, both bent to Ragnaros." } } },
    },
    ["Shazzrah"] = {
        Greet = { "Shazzrah. Your blinks won't save you.", "Hello, Shazzrah. Blinking about?", "Shazzrah. You blink around like a mage who's lost his nerve." },
        Say = { Any = { "Shazzrah blinks around the room.", "He curses anyone close.", "A mage of the Core." },
            Classes = { MAGE = { "He blinks like a mage. Bad technique, though." } } },
    },
    ["Baron Geddon"] = {
        Greet = { "Baron Geddon. Thunderaan's essence burns inside you.", "Hello, Baron. We'll keep our distance.", "Geddon. Duke Hydraxis sent us to put you out." },
        Say = { Any = { "Baron Geddon turns people into living bombs.", "Run from the group when it happens.", "A baron of fire." },
            Classes = { SHAMAN = { "Geddon fled the Elemental Plane with Ragnaros. Fire with no home." } } },
    },
    ["Sulfuron Harbinger"] = {
        Greet = { "Sulfuron. Your priests are healing you. Not for long.", "Hello, Harbinger. Announce us.", "Sulfuron. Your priests won't save you." },
        Say = { "Sulfuron keeps flamewaker priests around him.", "His hand of Ragnaros knocks you off your feet.", "The herald of Ragnaros, and last before Executus." },
    },
    ["Golemagg the Incinerator"] = {
        Greet = { "Golemagg. Your core ragers won't let you go alone.", "Hello, Golemagg. Where are your dogs?", "Golemagg. Your hounds are restless." },
        Say = { "Golemagg has two core hounds with him.", "The hounds can't die while he lives.", "Stand close to him and the ground shakes." },
    },
    ["Majordomo Executus"] = {
        Greet = { "Majordomo. Your master wants guests. We're here.", "Hello, Executus. We're here to see your master.", "Executus. Ragnaros keeps you on a short chain." },
        Say = { "Executus speaks for Ragnaros.", "Beat him and he calls his master.", "His guards protect him." },
    },
    ["Ragnaros"] = {
        Greet = { "Ragnaros. The Dark Irons called you up. We're sending you back.", "Greetings, Firelord. You were called too soon, I hear.", "Ragnaros. We have come." },
        Say = { Any = { "Ragnaros. Lord of fire.", "The Dark Irons summoned him by mistake.", "He's been under Blackrock for centuries." },
            Races = { Dwarf = { "The Dark Irons summoned him in the War of the Three Hammers." } },
            Classes = { SHAMAN = { "The Firelord himself. Fire bows to him." } } },
    },
}

T["Onyxia's Lair"] = {
    ["Onyxia"] = {
        Greet = { "Onyxia. Stormwind's court knows who you really are.", "Hello, Onyxia. Or should I say Lady Prestor?", "Onyxia. We've come for you." },
        Say = { Any = { "Onyxia is a daughter of the black dragonflight's master.", "She whispers in Stormwind's ear as Lady Prestor.", "Her brood fill the cave." },
            Alliance = { "She has Stormwind's court fooled." } },
    },
}


T["Blackwing Lair"] = {
    ["Razorgore the Untamed"] = {
        Greet = { "Razorgore. Nefarian's orb has you on a leash.", "Razorgore. Every egg in this room is about to break.", "Razorgore. Nefarian left you to do the dirty work." },
        Say = { "Razorgore guards Nefarian's eggs.", "Smash every egg and he breaks free.", "Nefarian's using him. He doesn't care if he dies." },
    },
    ["Vaelastrasz the Corrupt"] = {
        Greet = { "Vaelastrasz. I'm sorry for what he did to you.", "Hello, Vael. We'll set you free.", "Vaelastrasz. Alexstrasza's flight hasn't forgotten you." },
        Say = { Any = { "Vaelastrasz is a red dragon Nefarian corrupted.", "He gives us his fire before the fight. Even now he's fighting it.", "He wants to die free, not as Nefarian's slave." },
            Classes = { PRIEST = { "There's still something good in him. You can feel it." } } },
    },
    ["Broodlord Lashlayer"] = {
        Greet = { "Broodlord. Nefarian sent you to the gate because the rest were busy.", "Hello, Broodlord. Guarding the hall?", "Lashlayer. Your suppression rooms didn't slow us down." },
        Say = { "Lashlayer commands Nefarian's dragonspawn.", "He guards the suppression room.", "A drakonid broodlord. Strong, and loyal to his master." },
    },
    ["Firemaw"] = {
        Greet = { "Firemaw. Nefarian's put you first in line.", "Firemaw. Your flame buffets will wear us down. Not fast enough.", "Firemaw. Your wings make a lot of wind." },
        Say = { "Firemaw's flames stack up on you. Don't stay in them long.", "One of three black drakes guarding the halls.", "Hide behind the pillar when he flaps his wings." },
    },
    ["Ebonroc"] = {
        Greet = { "Ebonroc. Firemaw went down before you. Remember that.", "Hello, Ebonroc. Shadow suits you.", "Ebonroc. Your shadows heal you. We'll keep them off." },
        Say = { "Ebonroc heals himself from your shadow.", "One of three drakes standing between us and Nefarian.", "His shadow marks you. Watch for it." },
    },
    ["Flamegor"] = {
        Greet = { "Flamegor. Firemaw and Ebonroc are dead. You're the last.", "Hello, Flamegor. Angry already?", "Flamegor. Your frenzy won't help you." },
        Say = { "Flamegor goes into a frenzy. Calm him fast.", "The last drake before Chromaggus.", "Fire and fury, nothing else." },
    },
    ["Chromaggus"] = {
        Greet = { "Chromaggus. Nefarian bred you from every flight he could steal.", "Chromaggus. Your breath changes every time. So will we.", "Chromaggus. You poor thing." },
        Say = { "Chromaggus breathes five kinds of death.", "Nefarian made him from every dragonflight's blood.", "A failed attempt at the chromatic flight." },
    },
    ["Nefarian"] = {
        Greet = { "Nefarian. Your father's son, and just as fond of speeches.", "Hello, Nefarian. Or is it Lord Victor Nefarius?", "Nefarian. We've come to end your experiments." },
        Say = { Any = { "Nefarian wants to make a chromatic dragonflight.", "He's been pulling Rend's strings from above.", "His sister Onyxia does the same in Stormwind." },
            Races = { Human = { "He's been pretending to be Lord Victor Nefarius." } } },
    },
}

T["Zul'Gurub"] = {
    ["High Priestess Jeklik"] = {
        Greet = { "Jeklik. Hir'eek wants you gone.", "Hello, Jeklik. Your bats are restless.", "Jeklik. Hakkar won't save you." },
        Say = { Any = { "Jeklik is a priestess of the bat loa, Hir'eek.", "She turns into a giant bat.", "Hakkar's hold over her is total." },
            Races = { Troll = { "Hir'eek's priestess, bowing to Hakkar. Shameful." } } },
    },
    ["High Priest Venoxis"] = {
        Greet = { "Venoxis. Hethiss turned from you.", "Venoxis. Your poison clouds fill the temple.", "Venoxis. Hethiss weeps for you." },
        Say = { Any = { "Venoxis is a priest of Hethiss, the snake loa.", "He becomes a giant snake when he's hurt.", "Hakkar's poisoned every priest here." },
            Races = { Troll = { "Hethiss's high priest. Another one lost to the blood god." } } },
    },
    ["High Priestess Mar'li"] = {
        Greet = { "Mar'li. Shadra is ashamed of you.", "Mar'li. Your spider eggs are hatching.", "Mar'li. Shadra deserves better." },
        Say = { Any = { "Mar'li serves Shadra, the spider loa.", "She becomes a spider when she fights.", "Her eggs hatch fast. Watch them." },
            Races = { Troll = { "Shadra's priestess, a slave to Hakkar." } } },
    },
    ["High Priest Thekal"] = {
        Greet = { "Thekal. Shirvallah is waiting to have you back.", "Thekal. You and your zealots fall together.", "Thekal. Hakkar gave you the tiger's shape. We'll take it back." },
        Say = { Any = { "Thekal serves Shirvallah, the tiger loa.", "Kill his guards at the same time or they rise again.", "He becomes a tiger when he's hurt." },
            Races = { Troll = { "Shirvallah's high priest. Hakkar's slave." } } },
    },
    ["High Priestess Arlokk"] = {
        Greet = { "Arlokk. Bethekk wants her freedom.", "Arlokk. Your panthers are circling us.", "Arlokk. Bethekk weeps for you." },
        Say = { Any = { "Arlokk serves Bethekk, the panther loa.", "She vanishes into shadow.", "Her panthers come from everywhere." },
            Races = { Troll = { "Bethekk's priestess. Another one lost." } } },
    },
    ["Bloodlord Mandokir"] = {
        Greet = { "Mandokir. You'll be keeping your eye on us, I suppose.", "Mandokir. Ohgan looks hungry.", "Mandokir. Every kill makes you stronger. We're not giving you one." },
        Say = { Any = { "Mandokir rides his raptor, Ohgan.", "He watches you. Don't move when he does.", "The spirits of the dead help us here." },
            Races = { Troll = { "The Gurubashi's champion, serving the blood god." } } },
    },
    ["Jin'do the Hexxer"] = {
        Greet = { "Jin'do. You brought Hakkar back.", "Hello, Jin'do. Hex anyone today?", "Jin'do. Your hexes won't take on us." },
        Say = { Any = { "Jin'do brainwashes people with his hexes.", "He brought Hakkar back.", "His totems control the minds of the weak." },
            Races = { Troll = { "Jin'do. He betrayed the Gurubashi to Hakkar." } } },
    },
    ["Gahz'ranka"] = {
        Greet = { "Gahz'ranka. Out of the water?", "Gahz'ranka. You bit a mudskunk lure.", "Gahz'ranka. We have the mudskunk lure." },
        Say = { "Gahz'ranka comes up when you fish him out.", "A sacred beast of the Gurubashi.", "He swims in the pool by the city." },
    },
    ["Gri'lek"] = {
        Greet = { "Gri'lek. The Gurubashi's mojo called you to the Edge of Madness.", "Gri'lek. You're stuck in this world until we send you back.", "Gri'lek. The Edge of Madness has you." },
        Say = { "Gri'lek is one of the madness spirits of Zul'Gurub.", "He chases one target at a time.", "Run and he follows." },
    },
    ["Hazza'rah"] = {
        Greet = { "Hazza'rah. Your illusions don't fool us.", "Hello, Hazza'rah. Bad dreams?", "Hazza'rah. Keep your nightmares." },
        Say = { "Hazza'rah weaves dreams and nightmares.", "The Edge of Madness calls him up from the dark.", "Kill the illusions he summons." },
    },
    ["Renataki"] = {
        Greet = { "Renataki. A thousand blades, and you vanish before using any.", "Hello, Renataki. I can see you.", "Renataki. Come out of the shadows." },
        Say = { "Renataki vanishes and strikes from behind.", "The Edge of Madness wakes him for a fight.", "A thousand blades. I count two." },
    },
    ["Wushoolay"] = {
        Greet = { "Wushoolay. The Gurubashi's mojo blew you in.", "Wushoolay. Your lightning jumps between us. We'll spread out.", "Wushoolay. Lightning won't save you." },
        Say = { "Wushoolay calls down the lightning.", "Brew the right offering and the Edge of Madness brings her.", "Spread out or the storm hits us all." },
    },
    ["Hakkar"] = {
        Greet = { "Hakkar. The Zandalar called for heroes. Here we are.", "Hello, Hakkar. Back from the dead?", "Hakkar. Your high priests are dead. Their loa are free." },
        Say = { Any = { "Hakkar wants to drink the world's blood.", "Jin'do and the priests brought him back.", "Kill the priests first. They give him strength." },
            Races = { Troll = { "Hakkar nearly destroyed the Gurubashi once. Not again." } } },
    },
}

T["Ruins of Ahn'Qiraj"] = {
    ["Kurinnaxx"] = {
        Greet = { "Kurinnaxx. You guard the ruins' first gate.", "Kurinnaxx. Your sand traps slow us. They don't stop us.", "Kurinnaxx. Out of the way." },
        Say = { "Kurinnaxx is a giant silithid.", "Mind the sand traps.", "The first of the qiraji guards." },
    },
    ["General Rajaxx"] = {
        Greet = { "Rajaxx. Andorov's held this line for years.", "Rajaxx. You killed Valstann Staghelm. Fandral never forgot.", "Rajaxx. Andorov is coming for you." },
        Say = { Any = { "Rajaxx leads the qiraji army.", "Andorov and his Kaldorei fight with us.", "His waves come one after another." },
            Races = { NightElf = { "Rajaxx killed Valstann Staghelm. We've come to settle it." } } },
    },
    ["Moam"] = {
        Greet = { "Moam. You drain our mana and swell up with it.", "Moam. The Qiraji made you a battery.", "Moam. Mana-hungry, aren't you?" },
        Say = { Any = { "Moam drains mana and turns to stone.", "Hit him fast before he wakes.", "An obsidian beast of the qiraji." },
            Classes = { MAGE = { "He eats mana. Mine especially." } } },
    },
    ["Buru the Gorger"] = {
        Greet = { "Buru. Your own eggs crack your shell.", "Hello, Buru. Hungry?", "Buru. You're very fat." },
        Say = { "Buru chases one person at a time.", "Lead him to the eggs and break them.", "He's slow and very fat." },
    },
    ["Ayamiss the Hunter"] = {
        Greet = { "Ayamiss. You lay your larvae on a sacrificial altar.", "Ayamiss. Come down. We'll wait for you on the ground.", "Ayamiss. The Cenarion Circle has hunted your hive for months." },
        Say = { "Ayamiss flies above the room.", "She sacrifices people to her larvae.", "Shoot her down." },
    },
    ["Ossirian the Unscarred"] = {
        Greet = { "Ossirian. Stand near a crystal. We'll pick your weakness for you.", "Hello, Ossirian. Unscarred? For now.", "Ossirian. The Old God's power keeps you unscarred." },
        Say = { "Ossirian is weak to the crystals.", "Use the crystals to make him vulnerable.", "He's never been scarred. Yet." },
    },
}

T["Temple of Ahn'Qiraj"] = {
    ["The Prophet Skeram"] = {
        Greet = { "Skeram. You speak for a god who's about to go quiet.", "Hello, Skeram. Seen your own end yet?", "Skeram. Which one of you is real?" },
        Say = { Any = { "Skeram speaks for C'Thun at the temple gate.", "He splits into copies when he's hurt.", "He'll turn our own friends against us." },
            Classes = { PRIEST = { "Something speaks through him. Something very old." } } },
    },
    ["Lord Kri"] = {
        Greet = { "Lord Kri. Your poison lingers after you die. We know.", "Hello, Kri. Where are your siblings?", "Kri. When you fall, Vem and Yauj get angry." },
        Say = { "Kri is one of the three royal qiraji.", "He leaves a cloud of poison when he dies.", "Three royals, and none of them alone." },
    },
    ["Princess Yauj"] = {
        Greet = { "Yauj. Your healing keeps your family alive.", "Hello, Yauj. Busy healing?", "Yauj. Your brothers can't protect you." },
        Say = { "Yauj heals the other two. Stop her casting.", "A princess of the qiraji hive.", "When she falls, the hive spills out." },
    },
    ["Vem"] = {
        Greet = { "Vem. Charge if you like. We'll be standing.", "Hello, Vem. You hit hard, I hear.", "Vem. Your kin are watching." },
        Say = { "Vem charges and throws people about.", "Kill him and Kri and Yauj go mad with grief.", "He's the heaviest of the royal brood." },
    },
    ["Battleguard Sartura"] = {
        Greet = { "Sartura. The emperors trusted you with their door.", "Hello, Sartura. Spinning again?", "Sartura. Your guards spin too, I hear." },
        Say = { "Sartura guards the temple with her royal guards.", "She whirls like a storm of blades.", "Get between her and the guards and you'll be cut to ribbons." },
    },
    ["Fankriss the Unyielding"] = {
        Greet = { "Fankriss. Your spawn crawl out of the walls.", "Fankriss. Your worms burrow under us. We'll hold our ground.", "Fankriss. Unyielding? We'll see." },
        Say = { "Fankriss calls worms out of the tunnels.", "He dug half of these tunnels himself.", "He wounds deep. Keep the healers close." },
    },
    ["Viscidus"] = {
        Greet = { "Viscidus. We brought frost for you.", "Hello, Viscidus. You're very wet.", "Viscidus. We brought the cold." },
        Say = { Any = { "Viscidus is a giant ooze of pure poison.", "Freeze him, then shatter him to pieces.", "The little globs crawl back to make him whole." },
            Classes = { MAGE = { "He freezes. That's all I needed to know." } } },
    },
    ["Princess Huhuran"] = {
        Greet = { "Huhuran. Your wyvern sting won't put us all to sleep.", "Hello, Huhuran. Angry?", "Huhuran. Your sting won't stop us." },
        Say = { "Huhuran's poison spreads from one to the next.", "She goes into a frenzy. Calm her or we all die.", "A wasp princess of the hive." },
    },
    ["Emperor Vek'lor"] = {
        Greet = { "Vek'lor. Your brother hits hard. You cast from behind him.", "Hello, Vek'lor. Where's your brother?", "Vek'lor. You and your brother share one throne and one fate." },
        Say = { "Vek'lor casts. His brother Vek'nilash fights.", "The twins share their strength. Keep them apart.", "They swap places when you least want them to." },
    },
    ["Ouro"] = {
        Greet = { "Ouro. Every time you surface, we'll be waiting.", "Hello, Ouro. Under the sand again?", "Ouro. You're bigger than the others." },
        Say = { "Ouro burrows and comes up where you least expect.", "The ground shakes before he comes up.", "A great sandworm of the qiraji." },
    },
    ["C'Thun"] = {
        Greet = { "C'Thun. The titans locked you away. We've come to finish it.", "Hello, C'Thun. I can hear your whispers.", "C'Thun. The Kaldorei held you back for a thousand years." },
        Say = { Any = { "C'Thun is an old god, older than the titans' work.", "He's been whispering to everyone in Silithus.", "The Scarab Wall held him for a thousand years." },
            Races = { NightElf = { "The War of the Shifting Sands was fought to keep this thing down." } },
            Classes = { PRIEST = { "I hear him in my head. Stay close to me." } } },
    },
}

T["Naxxramas"] = {
    ["Anub'Rekhan"] = {
        Greet = { "Anub'Rekhan. The Scourge broke your kingdom and made you its doorman.", "Anub'Rekhan. Your locusts swarm. We'll keep moving.", "Anub'Rekhan. Your hive is lost." },
        Say = { "Anub'Rekhan calls a swarm of locusts. Run from it.", "A nerubian lord, bound to Kel'Thuzad.", "The spider wing belongs to him." },
    },
    ["Grand Widow Faerlina"] = {
        Greet = { "Faerlina. The Cult's worshippers die for you.", "Hello, Faerlina. Your worshippers are loyal.", "Faerlina. Your followers' sacrifice will slow you down." },
        Say = { "Faerlina leads the cultists of the spider wing.", "Her worshippers die to calm her fury.", "She's mad with devotion to Kel'Thuzad." },
    },
    ["Maexxna"] = {
        Greet = { "Maexxna. Your webs cover the whole wing.", "Maexxna. Your web spray won't hold us.", "Maexxna. Let my friends go." },
        Say = { "Maexxna wraps people in webs on the walls.", "Her venom turns you numb.", "She's the largest spider I've ever seen." },
    },
    ["Noth the Plaguebringer"] = {
        Greet = { "Noth. Your plague spread across the Plaguelands.", "Hello, Noth. Busy brewing?", "Noth. Your plague ends here." },
        Say = { Any = { "Noth is the Plaguebringer. The name says enough.", "He curses everyone close to him.", "He blinks away and sends his skeletons." },
            Races = { Scourge = { "Plaguebringer. I know too well what a plague can do." } } },
    },
    ["Heigan the Unclean"] = {
        Greet = { "Heigan. Your plague floor won't catch us.", "Hello, Heigan. You smell.", "Heigan. Dance with me." },
        Say = { "Heigan makes the floor erupt.", "Keep moving or the floor will finish you.", "A plague priest of the Cult." },
    },
    ["Loatheb"] = {
        Greet = { "Loatheb. Your spores will help us more than you.", "Loatheb. You stop our healing. We'll hit harder.", "Loatheb. Your spores won't save you." },
        Say = { Any = { "Loatheb stops our healing. Use the spores when they come up.", "His spores give strength to anyone who stands in them.", "A giant fungus grown on the dead." },
            Classes = { PRIEST = { "Loatheb shuts out the Light. I'll do what I can." } } },
    },
    ["Instructor Razuvious"] = {
        Greet = { "Razuvious. Your students are learning by watching us.", "Hello, Razuvious. Class is over.", "Razuvious. Your students are mine now." },
        Say = { "Razuvious trains the death knights of Naxxramas.", "Use his own students against him.", "He hits harder than anything in here." },
    },
    ["Gothik the Harvester"] = {
        Greet = { "Gothik. You harvest souls for Kel'Thuzad.", "Gothik. Your dead come through the gates in waves.", "Gothik. You trained in Scholomance. We've been there too." },
        Say = { "Gothik sends waves of dead at us.", "Split the room. The dead cross over.", "He waits till the end to show himself." },
    },
    ["Highlord Mograine"] = {
        Greet = { "Highlord Mograine. Your son betrayed you. Now you serve the Scourge.", "Hello, Mograine. Your sword was holy once.", "Mograine. The Ashbringer belonged to you once." },
        Say = { Any = { "Alexandros Mograine carried the Ashbringer.", "His son betrayed him, and now he rides for Kel'Thuzad.", "The greatest paladin of his day, turned." },
            Classes = { PALADIN = { "The Ashbringer himself. It's a sad sight." } } },
    },
    ["Thane Korth'azz"] = {
        Greet = { "Korth'azz. You were a dwarf once.", "Korth'azz. Your meteor hurts. We'll share the hit.", "Korth'azz. You ride for the Scourge now." },
        Say = { Any = { "Korth'azz throws a meteor. Stand together and share the hit.", "A dwarf thane, raised by the Scourge.", "One of the four horsemen of Naxxramas." },
            Races = { Dwarf = { "A thane of our people. Raised to serve the dead." } } },
    },
    ["Lady Blaumeux"] = {
        Greet = { "Lady Blaumeux. You ride for Kel'Thuzad now.", "Blaumeux. Your void zones don't scare us.", "Blaumeux. You and your three are about to be one less." },
        Say = { "Blaumeux leaves pools of void on the floor.", "She rides beside Mograine and Korth'azz.", "Keep her marks off you." },
    },
    ["Sir Zeliek"] = {
        Greet = { "Sir Zeliek. You still pray when you fight.", "Hello, Zeliek. You can stop this.", "Zeliek. You didn't choose this. We know." },
        Say = { Any = { "Zeliek was a paladin. He regrets what he's become.", "He begs us to run.", "The horseman who still has a conscience." },
            Classes = { PALADIN = { "Zeliek still prays to the Light. It just doesn't answer." } } },
    },
    ["Patchwerk"] = {
        Greet = { "Patchwerk. You want to play, don't you? We'll play.", "Hello, Patchwerk. Want to play?", "Patchwerk. You want to play? We'll play." },
        Say = { "Patchwerk is Kel'Thuzad's favorite abomination.", "He hits the toughest person in reach.", "Sewn together from too many bodies." },
    },
    ["Grobbulus"] = {
        Greet = { "Grobbulus. You're full of Kel'Thuzad's slime.", "Hello, Grobbulus. Full of slime?", "Grobbulus. You were stitched together to spread the plague." },
        Say = { "Grobbulus injects people with slime.", "Run from the group when you're injected.", "He fills the room with clouds of poison." },
    },
    ["Gluth"] = {
        Greet = { "Gluth. You eat the zombies the Scourge throws you.", "Easy, Gluth. Your decimate won't finish us.", "Gluth. Kel'Thuzad keeps you hungry." },
        Say = { "Gluth eats the zombies to heal.", "Keep the zombies away from him.", "A dog from a nightmare." },
    },
    ["Thaddius"] = {
        Greet = { "Thaddius. Your lightning will tear through us. We'll manage.", "Thaddius. Stalagg and Feugen kept you charged.", "Thaddius. Stalagg and Feugen are dead. You're alone." },
        Say = { "Thaddius is full of lightning. Positive and negative.", "Switch sides when your charge changes.", "Stalagg and Feugen powered him up." },
    },
    ["Sapphiron"] = {
        Greet = { "Sapphiron. Kel'Thuzad raised you from bone.", "Sapphiron. Your ice blocks won't hide us.", "Sapphiron. Your bones are cold." },
        Say = { "When Sapphiron takes to the air, hide behind the ice blocks.", "Hide behind the ice when he takes off.", "A blue dragon, raised as a frost wyrm." },
    },
    ["Kel'Thuzad"] = {
        Greet = { "Kel'Thuzad. Dalaran's traitor, still giving orders.", "Hello, Kel'Thuzad. We've come for you.", "Kel'Thuzad. Your plague killed half of Lordaeron." },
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
