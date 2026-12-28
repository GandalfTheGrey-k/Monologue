--[[
    Monologue Data Module: Boss Lore (taunting a boss in its scene)
    PURE DATA TABLE. Used by the Taunt button, keybind and /mono taunt in dungeons and raids:
    while a boss talks before its fight (its scene), or when you target one before the pull,
    the taunt comes from here, picked for the boss and for who you are, in the fight too.
    Each boss's Any lines are insults aimed at it: its lore, its deeds, its master, its fight.

    Data.BossLore["Instance Name"] = {
        aliases = { other names the client may report },   -- the dungeon's own aliases are added
        Bosses = {
            ["Boss Name"] = {
                speakers = { "NPC who talks for it" },      -- Lord Victor Nefarius for Nefarian
                Any = { anyone },
                Alliance = {...}, Horde = {...},
                Races = { Dwarf = {...} },                   -- race file names
                Classes = { PALADIN = {...} },               -- class file names
            },
        },
    }
    Every boss of every dungeon and raid has its own lines, each tied to its lore or its fight.
    Data.BossLoreShared.Races / .Classes: your own taunts
    for any boss, with {boss}, mixed in with the boss's own.

    Tokens: {boss}, {dungeon}. Plain English: the race accent is added on top.
    WoW Forever canon only: Classic Azeroth and Forever's own places. No Outland or Northrend.
    Thrall, Cairne, Magni, Tyrande, Sylvanas, Vol'jin and Mekkatorque lead; Bolvar is regent;
    Dalaran lies in ruins; Malfurion sleeps in the Dream.
--]]

local Data = MonologueEngine.Data
Data.BossLore = Data.BossLore or {}
local B = Data.BossLore

---------------------------------------------------------------------------
-- Classic dungeons
---------------------------------------------------------------------------

B["Blackfathom Deeps"] = {
    Bosses = {
        ["Aku'mai"] = {
            Any = {
                "Three heads and not one brain between them.",
                "The cult worships you, Aku'mai. That says everything about the cult.",
                "You're a pet in a flooded basement, and your owners are dead.",
                "All that hissing for a lizard who lives in a puddle.",
                "Lie in your pool and wait to be fed. Some god of the deep.",
                "The Twilight's Hammer fed you their own. Even they won't miss you.",
            },
            Races = {
                NightElf = { "Elune's light reached this place once. It will again." },
            },
        },
        ["Baron Aquanis"] = {
            Any = {
                "A baron of water, bound to a cult's altar like a dog on a chain.",
                "You're a puddle with a title, Aquanis.",
                "Someone rang the Fathom Stone and you came running. Good boy.",
                "The sea threw you out, so you came here to sulk.",
                "Splash all you like. I've been wetter in a Wetlands drizzle.",
                "The cult uses you like a bucket.",
            },
            Classes = {
                SHAMAN = { "Water, you don't belong to them." },
            },
        },
        ["Gelihast"] = {
            Any = {
                "A murloc king of a drowned basement. Lovely crown, Gelihast.",
                "Your tribe smells worse than the Deeps, and the Deeps smell awful.",
                "You bow to the cult so they let you keep your little shrine.",
                "Gurgle all you like. Nobody here speaks idiot.",
                "The cult holds your leash, fish-face, and you thank them for it.",
                "Every murloc on every shore is a pest. You're just the deepest one.",
            },
        },
        ["Ghamoo-ra"] = {
            Any = {
                "You're a turtle. A slow, fat, stupid turtle.",
                "The cult keeps you around because you eat the leftovers.",
                "Hide in your shell, Ghamoo-ra. It's the only thing you're good at.",
                "I've seen boulders with more fight in them.",
                "Soup. That's what you'll be when I'm done.",
                "All that shell and nothing worth protecting inside it.",
            },
        },
        ["Lady Sarevess"] = {
            Any = {
                "Your queen drowned her own people, and you still call her queen.",
                "A naga with a bow and terrible aim. Azshara must be so proud.",
                "You were Highborne once. Now you're a snake guarding a cellar.",
                "Lady? You're a fishwife with scales.",
                "Azshara sent her worst to a flooded temple. That's you.",
                "Every arrow you miss, I take another step. Keep missing.",
            },
            Races = {
                NightElf = { "The naga were Highborne once. You've fallen a long way." },
            },
        },
        ["Lorgus Jett"] = {
            Any = {
                "A shaman the elements won't talk to. That has to sting.",
                "Your cult preaches the end of the world from a wet cave.",
                "You pray to things that would eat you first, Jett.",
                "Every real shaman in Kalimdor laughs at your totems.",
                "Twilight's Hammer. All hammer, no brains.",
                "You sold your soul for a flooded temple and a funny robe.",
            },
        },
        ["Old Serra'kis"] = {
            Any = {
                "Old, slow and toothless. Your name says it all.",
                "You're a shark in a temple. Even you know that's wrong.",
                "Circle me all you like. I've had scarier fish for supper.",
                "The cult's divers kept you fed. Look how fat you got.",
                "All teeth and no sense, Serra'kis.",
                "I'll be standing on dry land while you thrash. Enjoy that.",
            },
        },
        ["Twilight Lord Kelris"] = {
            Any = {
                "A lord who sleeps on the job while his cult does the work.",
                "Wake up, Kelris. Your end of the world is running late.",
                "You put your enemies to sleep because you can't beat them awake.",
                "The Twilight's Hammer's finest, napping in a puddle.",
                "Lord of what, exactly? Wet stone and dead cultists?",
                "You pray to the deep. The deep doesn't even know your name.",
            },
            Races = {
                NightElf = { "This was a temple to Elune. You'll leave it." },
            },
            Classes = {
                PRIEST = { "Whatever you pray to down here, it isn't listening." },
            },
        },
    },
}

B["Blackrock Depths"] = {
    Bosses = {
        ["Ambassador Flamelash"] = {
            Any = {
                "An ambassador. Ragnaros's errand boy with a fancy title.",
                "The Firelord sent you to babysit dwarves. That's how much he values you.",
                "You stand by a gate all day and call it diplomacy.",
                "A fire spirit in a robe. Very official.",
                "Your runes go dark one by one, and so does your career.",
                "Even the Dark Irons only bow to you because they fear your master.",
            },
            Classes = {
                SHAMAN = { "The fire speaks through you. I'll silence it." },
            },
        },
        ["Bael'Gar"] = {
            Any = {
                "They walled you in a pit, Bael'Gar. Even your own summoners didn't want you.",
                "A giant of fire, kept in a hole like a mad dog.",
                "Two hundred years in the dark and you never once got out.",
                "You're the furnace the Dark Irons forgot to light.",
                "Big, slow and stuck. Some elemental lord.",
                "Rumble all you like. Nobody's coming to dig you out.",
            },
            Races = {
                Dwarf = { "The Dark Irons chained you here. I'll unchain you the hard way." },
            },
        },
        ["Emperor Dagran Thaurissan"] = {
            speakers = { "Princess Moira Bronzebeard" },
            Any = {
                "Emperor? Your ancestor called up Ragnaros and your family's been his doormat ever since.",
                "You stole a princess because no dwarf would marry you willingly.",
                "Emperor of slaves, on a throne over a fire god's head.",
                "Your whole kingdom answers to the Firelord, and you call yourself emperor.",
                "The Dark Irons lost the War of the Three Hammers, and your family never stopped losing.",
                "Moira's right behind you, Thaurissan. Bet she's not cheering.",
            },
            Alliance = { "Magni wants his daughter home. I'm the escort." },
            Horde = { "The Horde has no love for fire-worshipping dwarves." },
            Races = {
                Dwarf = { "Three Hammers, Thaurissan. The war never really ended.", "Moira is Magni's daughter. She comes home with us." },
                Gnome = { "Your ambassador was down in Gnomeregan trading with Thermaplugg. I saw him." },
            },
            Classes = {
                PALADIN = { "No Light reaches this deep. I brought some." },
                SHAMAN = { "Your fire answers a master who hates you." },
            },
        },
        ["Fineous Darkvire"] = {
            Any = {
                "Chief architect of a city with no windows. Brilliant work.",
                "You built a capital for an emperor who still treats you like a mason.",
                "Your hammer's stolen, Fineous. Like everything else down here.",
                "Every wall in this place has a crack. I checked.",
                "An architect who hides behind his own masonry.",
                "Build yourself a coffin. You've got a few minutes.",
            },
        },
        ["General Angerforge"] = {
            Any = {
                "General of an army that runs whenever someone swings back.",
                "You shout for reinforcements the moment you start losing. Start shouting.",
                "All those battle plans, Angerforge, and you've never won a war.",
                "The Anvilrage legion, led by a general who hides at the back.",
                "You plan to march on Ironforge? You can't hold your own war room.",
                "Angerforge. Big name for a small dwarf.",
            },
            Races = {
                Dwarf = { "Our clans fought yours for centuries. This is one more battle." },
            },
        },
        ["Golem Lord Argelmach"] = {
            Any = {
                "You had to build your friends out of metal, Argelmach. That's sad.",
                "Golem lord. Lord of the scrap pile.",
                "Your golems don't even like you. They just follow orders.",
                "The Shadowforge's best engineer, and a gnome could outbuild you blind.",
                "Hide behind your iron dolls. They'll be scrap soon enough.",
                "Wake your golems. I'll put them back to sleep in pieces.",
            },
            Races = {
                Gnome = { "Your golems are clumsy. I'd have done better." },
            },
        },
        ["High Interrogator Gerstahn"] = {
            Any = {
                "You torture chained prisoners because you'd lose a fair fight.",
                "High Interrogator. A coward with a whip and a title.",
                "The shadow gave you power, and you use it on dwarves in chains.",
                "Ask me a question, Gerstahn. I'll answer with my fist.",
                "Your prisoners are about to watch you lose. Finally, a show worth seeing.",
                "Brave woman, aren't you? Brave with anyone tied down.",
            },
            Races = {
                Dwarf = { "Your questions broke good dwarves. Here's mine." },
            },
        },
        ["High Justice Grimstone"] = {
            Any = {
                "High Justice of a pit where the crowd picks the verdict.",
                "You judge fights you'd never dare to step into yourself.",
                "Dark Iron law. Throw strangers to beasts and call it a trial.",
                "You hide in your booth while the beasts do your work, Grimstone.",
                "Send in your animals. Then come down and face me like a dwarf.",
                "Justice? You wouldn't know justice if it hit you. It's about to.",
            },
        },
        ["Houndmaster Grebmar"] = {
            Any = {
                "Your hounds are smarter than you, Grebmar, and they're dogs.",
                "A drunk with a whip, hiding behind his pets.",
                "Call your dogs. They'll be the only ones who miss you.",
                "You hunt prisoners in chains. Real brave.",
                "When your hounds are gone, you're just a man who smells of dog.",
                "Houndmaster? Your hounds look like they run you.",
            },
        },
        ["Hurley Blackbreath"] = {
            Any = {
                "You stole your best recipe from Thunderbrew. You couldn't even brew your own ale.",
                "Blackbreath. Your name's the only honest thing about you.",
                "A thief and a drunk, guarding someone else's beer.",
                "Even your stolen lager tastes like feet, Hurley.",
                "You'd fight to the death over a cask. Good, because you will.",
                "The Grim Guzzler's toughest drunk. That's a low bar.",
            },
            Races = {
                Dwarf = { "Stealing Thunderbrew's secrets? That's a crime in Ironforge." },
            },
        },
        ["Lord Incendius"] = {
            Any = {
                "A lord of fire stuck guarding an anvil. Ragnaros must hate you.",
                "Lord Incendius. Blacksmith's assistant to a fire god.",
                "All that flame, and you're just a bellows with a temper.",
                "You keep the forge hot for your master. Nice job, servant.",
                "The Black Anvil is yours. So is the shame of losing it.",
                "Burn bright, Incendius. You'll be ash soon.",
            },
            Races = {
                Dwarf = { "Dark Iron weapons are forged on your anvil. Not anymore." },
            },
            Classes = {
                SHAMAN = { "Fire spirit, your master is a tyrant." },
            },
        },
        ["Lord Roccor"] = {
            Any = {
                "A lord made of rock, and just as clever.",
                "Roccor. You're a pile of stones with ideas above your station.",
                "Ragnaros's lowest lord, guarding a tunnel. Proud?",
                "Rocks don't scare me. I kick them out of my boots every day.",
                "You're the first thing they put in our way. That's what you're worth.",
                "Crumble quietly, Roccor.",
            },
        },
        ["Magmus"] = {
            Any = {
                "Magmus. The emperor's doorman, made of hot rock.",
                "You guard Thaurissan's door because he's scared to guard it himself.",
                "A giant built to stand still. You're very good at it.",
                "Spit fire at me all you like. I'm still walking through that door.",
                "The last guard of a coward emperor. He won't even watch you fall.",
                "You'll make a lovely doorstop, Magmus.",
            },
        },
        ["Phalanx"] = {
            Any = {
                "A big iron guard for a bar full of drunks. Important work.",
                "Phalanx. All armor, no brains.",
                "They built you to throw drunks out of the Guzzler. That's your purpose.",
                "Clank all you like. Rust is coming for you either way.",
                "A golem bouncer. The Dark Irons really do think small.",
                "I've broken locks tougher than you.",
            },
        },
        ["Plugger Spazzring"] = {
            Any = {
                "You water the ale, Plugger. That's the real crime here.",
                "A barkeep who can't keep his own bar safe.",
                "Your stout tastes like puddle water, and so do you.",
                "You'll fight over a stolen keg. Of course you will.",
                "Plugger Spazzring. Even your name sounds watered down.",
                "Last orders, Plugger. For you.",
            },
        },
    },
}

B["Blackrock Spire"] = {
    Bosses = {
        ["General Drakkisath"] = {
            Any = {
                "Nefarian's guard dog, sitting at the top of the stairs.",
                "A general who hides behind his guards and lets them die first.",
                "You were hatched to obey, Drakkisath. And you obey so well.",
                "All that fire and you still need two guards to hold your hand.",
                "The black flight's best general. Their standards must be awful.",
                "The top of the spire, and you never once left it. Afraid of the view?",
            },
            Alliance = { "Marshal Windsor got this far. I'll get further." },
            Horde = { "Rexxar told us what's above you." },
        },
        ["Gizrul the Slavener"] = {
            Any = {
                "A worg with a fancy name. Here, boy.",
                "Gizrul. The Spire's biggest flea bag.",
                "You slaver all over the floor. Disgusting.",
                "Halycon was the tough one. You're just the leftovers.",
                "Sit, Gizrul. Stay. Die.",
                "All teeth and no brains, like every worg I've ever met.",
            },
        },
        ["Gyth"] = {
            Any = {
                "You're Rend's ride, Gyth. A pack mule with wings.",
                "A dragon who lets an orc sit on his back. How proud.",
                "Nefarian built you from scraps of every flight, and it shows.",
                "Carry your master into battle, Gyth. Then carry him out dead.",
                "Chromatic, they call you. I call you a mess.",
                "Breathe all your colours at me. None of them work.",
            },
            Classes = {
                HUNTER = { "A chromatic drake. I'd love to have the scales." },
            },
        },
        ["Halycon"] = {
            Any = {
                "The worg mother of Blackrock. Ugly and proud of it.",
                "You let ogres feed you scraps, Halycon. Some wolf.",
                "Your pups are as mangy as you.",
                "Howl all you want. Nobody up here cares.",
                "A worg in a cave, fattened on orc leftovers.",
                "I've skinned wolves with better manners.",
            },
            Races = {
                Orc = { "Orc wolves deserve better masters than Rend." },
            },
        },
        ["Highlord Omokk"] = {
            Any = {
                "Highlord of a cave full of ogres. Not much of a kingdom.",
                "Omokk, you've got two heads' worth of ugly in one.",
                "Rend lets you call yourself highlord so you'll stay out of his way.",
                "You took the ogres from their own chief and gave them to an orc. Brilliant.",
                "Big, dumb and in charge. The ogre dream.",
                "Your ogres follow you because they can't count higher than one.",
            },
        },
        ["Mother Smolderweb"] = {
            Any = {
                "A spider mother in a damp tunnel. Lovely family home.",
                "Your children are every bit as ugly as you.",
                "Smolderweb, you spin webs in a place nobody wanted to visit.",
                "All those legs and you still can't run from me.",
                "Every one of your brood will die after you.",
                "Big, hairy and hiding in the dark. Typical spider.",
            },
        },
        ["Overlord Wyrmthalak"] = {
            Any = {
                "Overlord of the lower halls. Rend didn't trust you with the top.",
                "You call for help the moment it gets hard. Go on, call.",
                "Wyrmthalak. A big title for the bottom of the spire.",
                "Rend's left you down here with the ogres and the spiders. Think about that.",
                "You guard the stairs for a man who'll never thank you.",
                "Every orc above you laughs at the overlord of the basement.",
            },
        },
        ["Pyroguard Emberseer"] = {
            Any = {
                "The orcs chained you up like a pet, Emberseer. A pet that glows.",
                "A fire elemental in shackles. Embarrassing.",
                "You need seven orcs to keep you calm. Pathetic.",
                "All that power and you're the Spire's lamp.",
                "Burn as bright as you like. You're still chained to a floor.",
                "Break free, Emberseer. Then fall, free.",
            },
            Classes = {
                SHAMAN = { "They bound you, Emberseer. I'll free you." },
            },
        },
        ["Quartermaster Zigris"] = {
            Any = {
                "You count Rend's boxes, Zigris. That's your whole life.",
                "Quartermaster. A clerk with a crossbow.",
                "The Dark Horde's supplies are a mess. Your fault, I'd guess.",
                "You hide behind crates and shoot. Brave.",
                "Write this down: Zigris fell in the storehouse.",
                "Even Rend forgets you exist.",
            },
        },
        ["Shadow Hunter Vosh'gajin"] = {
            Any = {
                "A troll who sold out to Rend for a few hexes.",
                "Your loa must be ashamed of you, Vosh'gajin.",
                "Hex me all you like. I've been cursed by better witches.",
                "The Smolderthorn sold themselves to an orc. You led the sale.",
                "A shadow hunter hiding in a corner of somebody else's mountain.",
                "Shrink me, curse me. You'll still be the one who dies.",
            },
            Races = {
                Troll = { "Real shadow hunters serve Vol'jin." },
            },
        },
        ["Solakar Flamewreath"] = {
            Any = {
                "Solakar. You guard eggs. That's your job.",
                "The black flight left you to babysit the rookery.",
                "A dragonkin nanny with a fiery temper.",
                "Wreath of flame? You look like a lit candle.",
                "Ring the bell, Solakar. Your whelps won't save you.",
                "The eggs will hatch without you.",
            },
        },
        ["The Beast"] = {
            Any = {
                "The orcs feed you prisoners because you're too dumb to hunt.",
                "Big, hungry and dumb. You're everything they say.",
                "You eat whatever they throw in, Beast. I'm not food.",
                "Roar all you like. You're a pet with bad breath.",
                "Fireballs and teeth. That's all you are.",
                "They don't even give you a name. Just The Beast.",
            },
            Classes = {
                HUNTER = { "I've tamed worse. Well, almost." },
            },
        },
        ["War Master Voone"] = {
            Any = {
                "War master of a troll gang hiding in an orc's mountain.",
                "You throw axes and cower behind your trolls, Voone.",
                "The Smolderthorn chose you to lead them. That's why they're losing.",
                "War master? You've never won a war in your life.",
                "Stop throwing things, Voone. Come and fight.",
                "Rend's hired help, and badly hired.",
            },
            Races = {
                Troll = { "Smolderthorn. You sold your tribe to Nefarian." },
            },
        },
        ["Warchief Rend Blackhand"] = {
            speakers = { "Lord Victor Nefarius" },
            Any = {
                "Warchief? You're a dragon's errand boy with a borrowed title.",
                "Your father Blackhand was a warchief. You're a dragon's doorman.",
                "You sold the Horde's name to Nefarian for a seat on a drake.",
                "Get off your dragon and fight. Or are you scared to walk?",
                "You're no Warchief. Real ones lead. You hide in an arena.",
                "The Dark Horde. A traitor's club with a traitor in charge.",
            },
            Alliance = { "Rend, the Alliance has a long memory and a short temper." },
            Horde = { "There is one warchief. His name is Thrall.", "You betrayed the Horde for a dragon's favor." },
            Races = {
                Human = { "Your father burned Stormwind. You won't get the chance." },
                Orc = { "My clan broke the demon's chains. You put yours back on for Nefarius.", "Doomhammer would spit at your name." },
                Troll = { "The Darkspear follow Thrall. Nobody follows you but fools." },
            },
            Classes = {
                HUNTER = { "Nice drake. I'll have it after you." },
                SHAMAN = { "Thrall taught us what the Horde is. You never learned." },
                WARRIOR = { "A warchief who won't come down to fight." },
            },
        },
    },
}

B["Dire Maul"] = {
    Bosses = {
        ["Alzzin the Wildshaper"] = {
            Any = {
                "You poison a forest that was sacred before your kind crawled out of the Well.",
                "A satyr playing gardener. Every vine you touch rots.",
                "Shape all the wilds you like, Alzzin. You're still a goat with a demon's leash.",
                "Felvine. Your one crop, and it stinks.",
                "The Highborne who made your kind had more taste than you.",
                "Change shape again. Every one of them dies the same.",
            },
            Classes = {
                DRUID = { "You twist the wild. I tend it." },
            },
        },
        ["Captain Kromcrush"] = {
            Any = {
                "Captain of the king's guard, and the king's about to need a new one.",
                "You shout for help the second it hurts. Go on, shout.",
                "Kromcrush. You guard the throne because nobody trusts you near it.",
                "Ogre captain. Tallest, loudest, dumbest.",
                "Your king hides behind you. That's how much he values you.",
                "Crush something, Kromcrush. Not me, though. You'll miss.",
            },
        },
        ["Cho'Rush the Observer"] = {
            Any = {
                "The Observer. You watch the king's back and never once look at your own.",
                "The smartest ogre in Dire Maul. That's not saying much.",
                "You'll crown whoever kills the king, Cho'Rush. You've got no loyalty at all.",
                "Two heads and both of them advise a fool.",
                "Cast your little spells. Ogre magic always smells of wet dog.",
                "Watch closely, Cho'Rush. You'll want to remember how your king fell.",
            },
        },
        ["Guard Fengus"] = {
            Any = {
                "Fengus. You guard a hallway and you're bad at it.",
                "The king puts his worst guard first. Hello, Fengus.",
                "You'd let anyone past for a few coins. I'm not paying.",
                "All muscle, no brain, and not much muscle.",
                "Big club, small ogre.",
                "Stand aside or fall down. Your choice. Actually, it's mine.",
            },
        },
        ["Guard Mol'dar"] = {
            Any = {
                "Mol'dar. The guard who sleeps standing up.",
                "You'll fight for a king who doesn't know your name.",
                "Your armor's held together with string and hope.",
                "You smell worse than the rest of the Gordok, and that takes work.",
                "Wave that club, Mol'dar. I'll wait.",
                "Ogre guard. Two words, both of them a joke.",
            },
        },
        ["Guard Slip'kik"] = {
            Any = {
                "Slip'kik. You walked into a trap last time, didn't you?",
                "You couldn't guard a cupboard, let alone a king.",
                "One snare and you're helpless. I know your secret.",
                "Try not to trip over your own feet this time.",
                "You're the reason the king sleeps badly.",
                "A guard with a name like a sneeze.",
            },
        },
        ["Hydrospawn"] = {
            Any = {
                "The Highborne summoned you to clean their fountains. Some calling.",
                "You're a puddle with a temper.",
                "Splash me all you like. I've had worse baths.",
                "Bound to a dead city by elves who forgot you.",
                "A water spirit in a ruined garden. How sad.",
                "Evaporate quietly, Hydrospawn.",
            },
            Classes = {
                SHAMAN = { "Water, you've been twisted." },
            },
        },
        ["Illyanna Ravenoak"] = {
            Any = {
                "A hunter who never leaves her hall. What are you hunting, the walls?",
                "Your bear does all the work, Illyanna. I've seen it.",
                "You chose the satyrs over your own people. Pathetic.",
                "Call yourself Ravenoak. The ravens would be ashamed.",
                "I've tracked rabbits harder to catch than you.",
                "Your arrows are dull, and so are you.",
            },
            Races = {
                NightElf = { "A Highborne archer. You chose the wrong queen." },
            },
        },
        ["Immol'thar"] = {
            Any = {
                "A demon locked in a cage for a thousand years. Some terror you are.",
                "The Highborne kept you like a cow to be milked.",
                "All that power, and the elves drink it while you sit in chains.",
                "You've been a battery for ten thousand years of elves. Feeling proud?",
                "Roar all you like. Your cage is open and you still didn't run.",
                "Demon of the Legion, kept as a lamp. That's your legacy.",
            },
            Classes = {
                WARLOCK = { "I know a bound demon when I see one. You're no friend of mine." },
            },
        },
        ["King Gordok"] = {
            Any = {
                "King of the ogres in an elf city. You're squatting.",
                "Your crown is too small for your big head.",
                "Every ogre in Dire Maul wants your throne. I'm just here first.",
                "King Gordok. Long live the next one.",
                "You rule because you're the biggest. That's the only reason.",
                "Cho'Rush is already polishing the crown for me.",
            },
        },
        ["Lethtendris"] = {
            Any = {
                "Lethtendris. You drink fel magic like a drunk at closing time.",
                "Your imp is your only friend, and he hates you.",
                "You'd sell your own people for a taste of power. You already did.",
                "A Highborne addict hiding in a ruin.",
                "The night elves threw your kind out once. I'll finish the job.",
                "Your magic's borrowed, and the debt's due.",
            },
        },
        ["Magister Kalendris"] = {
            Any = {
                "A magister of a dead empire, still bowing to his prince.",
                "Your Shen'dralar have been rotting in here for ten thousand years.",
                "Shadow magic? From a Highborne? How the mighty fall.",
                "You serve a prince who feeds on demons. Charming company.",
                "Magister of what, Kalendris? Empty libraries?",
                "Your spells are as old and tired as you are.",
            },
            Classes = {
                MAGE = { "Your magic's old and hungry. Mine's not." },
            },
        },
        ["Prince Tortheldrin"] = {
            Any = {
                "A prince of nothing. Your empire sank ten thousand years ago.",
                "You feed on a chained demon to stay alive. Some royalty.",
                "Tortheldrin, the last prince of a kingdom of ghosts.",
                "You think you're still in Zin-Azshari. Look around. It's a ruin.",
                "Your people starve while you sip demon blood.",
                "Azshara drowned. You should have gone with her.",
            },
            Races = {
                NightElf = { "The Highborne nearly ended our people. You're what's left of them.", "Azshara's court lives on in you. Not for long." },
            },
            Classes = {
                MAGE = { "You'd chain a demon for a little more power. I wouldn't." },
            },
        },
        ["Stomper Kreeg"] = {
            Any = {
                "Kreeg. You're drunk on the job again.",
                "You sell watered booze to ogres. Even they know it's bad.",
                "Stomper, is it? You can barely stand.",
                "Put the keg down, Kreeg. You'll need both hands.",
                "The only ogre in Dire Maul with worse breath than the king.",
                "Sober up. You'll want to remember losing.",
            },
        },
        ["Tendris Warpwood"] = {
            Any = {
                "You were an ancient once, Tendris. Now you're firewood.",
                "Cenarius would weep to see what you've become.",
                "A tree that let satyrs poison it. Spineless. Barkless, soon.",
                "You guard rotten roots in a dead forest.",
                "Warpwood. Your name says it, you're warped.",
                "I'll split you for kindling.",
            },
            Races = {
                NightElf = { "The ancients fought for us. You've forgotten." },
            },
            Classes = {
                DRUID = { "You were a protector once, Tendris." },
            },
        },
        ["Zevrim Thornhoof"] = {
            Any = {
                "A satyr butcher with a sacrificial altar. How original.",
                "Your blood rites stink worse than your hooves.",
                "You sacrifice prisoners because nobody would follow you willingly.",
                "Zevrim. All horns and no sense.",
                "The Legion made your kind as servants. You've never been anything more.",
                "Thornhoof. Mind you don't trip over yourself.",
            },
            Races = {
                NightElf = { "A satyr in Eldre'Thalas. The Highborne made you." },
            },
        },
    },
}

B["Gnomeregan"] = {
    Bosses = {
        ["Crowd Pummeler 9-60"] = {
            Any = {
                "A crowd-control robot with no crowd left to control.",
                "Thermaplugg built you to beat gnomes. That's your whole purpose.",
                "Clank all you like, 9-60. You're a bin with arms.",
                "Your warranty ran out when the city flooded with poison.",
                "Built for crowds. I'm only one. Should be easy, right?",
                "You're a piece of scrap that hasn't noticed yet.",
            },
        },
        ["Dark Iron Ambassador"] = {
            Any = {
                "An ambassador to a traitor. Thaurissan really sends his best.",
                "You came to trade with Thermaplugg. Bad deal.",
                "Your emperor couldn't find a better errand boy?",
                "Ambassador. A spy with a fancy hat.",
                "The Dark Irons lose every war they start. You're no different.",
                "Go home and tell Thaurissan you lost. Oh, you can't.",
            },
            Races = {
                Dwarf = { "Dark Iron. You're a long way from your mountain." },
                Gnome = { "You helped ruin my home, ambassador." },
            },
        },
        ["Electrocutioner 6000"] = {
            Any = {
                "Six thousand of what, exactly? Mistakes?",
                "You spark like a broken lamp.",
                "Thermaplugg's guard dog with a battery.",
                "Zap me all you like. I've been hit by worse in a thunderstorm.",
                "You're one loose wire away from scrap.",
                "The six thousandth model and it still doesn't work.",
            },
            Races = {
                Gnome = { "I know who built you. They'd want you switched off." },
            },
        },
        ["Grubbis"] = {
            Any = {
                "Grubbis. You lead the troggs because you're the biggest one.",
                "Your pet does the real fighting, doesn't he?",
                "Troggs took a city they can't even understand.",
                "You live in the ruins of something far smarter than you.",
                "Grunt all you like. It's still all you can say.",
                "Back to your hole, trogg.",
            },
            Races = {
                Gnome = { "Get your filthy hands off our tunnels, Grubbis." },
            },
        },
        ["Mekgineer Thermaplugg"] = {
            Any = {
                "You flooded your own city with poison, Thermaplugg. Your own people.",
                "Traitor. Every gnome who died down here knows your name.",
                "You wanted Mekkatorque's job. Now you rule radioactive rubble.",
                "King of a poisoned city, alone with his robots. Congratulations.",
                "Every gnome in Ironforge spits when they hear your name.",
                "Hide in your suit. It won't save you.",
            },
            Alliance = { "Ironforge took in your people. You took nothing but their city.", "Gnomeregan is coming back. Without you." },
            Horde = { "Gnomes, troggs, poison. What a mess you've made.", "I'm not here for the gnomes. I'm here for your pockets." },
            Races = {
                Dwarf = { "Ironforge has fed your refugees for years. This is the bill." },
                Gnome = { "I had a home here, Thermaplugg. You gassed it.", "Mekkatorque trusted you. I never did.", "I lost friends in that poison. Every one of them is with me now." },
            },
            Classes = {
                MAGE = { "No spell of mine ever killed a city." },
                ROGUE = { "You're a traitor. I know the type." },
                WARLOCK = { "Even I think what you did was wicked." },
                WARRIOR = { "Your machines break. So will you." },
            },
        },
        ["Viscous Fallout"] = {
            Any = {
                "You're what's left of a city's poison. A walking mistake.",
                "Thermaplugg's leftovers, oozing on the floor.",
                "Slime with a glow. Very impressive.",
                "Ooze all you like. You're still a puddle.",
                "Gnomeregan's worst day, in jelly form.",
                "I'll mop you up and burn the mop.",
            },
            Races = {
                Gnome = { "My city's poison, crawling around on its own. Disgusting." },
            },
        },
    },
}

B["Maraudon"] = {
    Bosses = {
        ["Celebras the Cursed"] = {
            Any = {
                "Son of Zaetar, and you can't even guard your father's grave.",
                "Cursed and weak. Zaetar deserved a better son.",
                "Cenarius's grandson, crawling in the dark like a beetle.",
                "You let Theradras's curse take your mind. Pathetic.",
                "A demigod's son, chained to a cave.",
                "Your father's sceptre is wasted on you.",
            },
            Races = {
                NightElf = { "Cenarius's grandson, cursed in a cave. I'll end it." },
            },
            Classes = {
                DRUID = { "Zaetar's son. I'll set you free." },
            },
        },
        ["Landslide"] = {
            Any = {
                "A pile of rocks with a name.",
                "Landslide. Falling down is all you'll ever be good at.",
                "Throw rocks, Landslide. It's the only trick you've got.",
                "I'll leave you as gravel.",
                "Theradras's lapdog, made of dirt.",
                "You're the reason the miners don't come down here. Not for long.",
            },
            Classes = {
                SHAMAN = { "Earth, you've been bent to her will." },
            },
        },
        ["Lord Vyletongue"] = {
            Any = {
                "Vyletongue. Your name suits you, and so does your breath.",
                "A satyr lord in a cave. Not much of a kingdom.",
                "You bow to Theradras like a good little goat.",
                "Your kind betrayed the night elves. I'm not that easy.",
                "Blink all you like. You can't hide from me.",
                "Lord of the dirt, Vyletongue.",
            },
            Races = {
                NightElf = { "Satyrs were our people once. You shame the memory." },
            },
        },
        ["Noxxion"] = {
            Any = {
                "Noxxion, you're a walking stomach ache.",
                "A poison blob, born from rot. Lovely.",
                "You make the whole cave stink.",
                "Spit your poison. I've had worse at a tavern.",
                "Born in a swamp, dying in a cave.",
                "Your spawn are as ugly as you are.",
            },
            Classes = {
                DRUID = { "This poison is your doing, Noxxion." },
            },
        },
        ["Princess Theradras"] = {
            Any = {
                "You murdered Zaetar because he loved you. Some princess.",
                "Your children, the centaur, are every bit as brutal as you.",
                "Theradras. Daughter of the earth, and you've poisoned it.",
                "Your own children worship your husband's corpse. Think about that.",
                "A princess of mud, sulking in her cave.",
                "You fill Desolace with your rot. I'll fill your cave with silence.",
            },
            Races = {
                NightElf = { "Cenarius lost a son to your family." },
                Tauren = { "Your centaur have hunted my people for generations.", "Every tauren clan has a story about the Kolkar. This one ends with you." },
            },
            Classes = {
                DRUID = { "Zaetar was Cenarius's son. I'm here for him." },
                SHAMAN = { "Even the earth turns on you, princess." },
            },
        },
        ["Razorlash"] = {
            Any = {
                "A plant with a temper. I've pulled bigger weeds.",
                "Razorlash. You're a hedge with ideas.",
                "Lash all you like. I'll prune you.",
                "Theradras's garden, and you're the ugliest thing in it.",
                "You grew big on rot. You'll die the same way.",
                "Your thorns scratch. That's the worst you can do.",
            },
        },
        ["Rotgrip"] = {
            Any = {
                "A crocolisk with a rotten grip. Fitting name.",
                "You lurk in the water like every other lazy lizard.",
                "Rotgrip. I'll turn you into boots.",
                "Snap your jaws all you like.",
                "The cave's biggest lizard is still a lizard.",
                "I've seen bigger crocolisks in the Wetlands.",
            },
        },
        ["Tinkerer Gizlock"] = {
            Any = {
                "A goblin, hunting for treasure in a sacred cave. Of course.",
                "Gizlock, your bombs are rubbish.",
                "You'd sell the princess's bones if you could carry them.",
                "Your contraptions explode more often on you than on me.",
                "Goblin greed, as reliable as ever.",
                "Tinker with this, Gizlock.",
            },
            Races = {
                Gnome = { "Goblin engineering. Loud and badly made." },
            },
        },
    },
}

B["Ragefire Chasm"] = {
    Bosses = {
        ["Bazzalan"] = {
            Any = {
                "A satyr hiding under Orgrimmar. Thrall walks right over your head.",
                "Bazzalan. The Searing Blade's chief, and nobody's heard of you.",
                "Your cult meets in a sewer. Says it all.",
                "Hide your horns, goat. You're in the Warchief's cellar.",
                "The Burning Blade's leftovers, whispering in the dark.",
                "You poison orcs who couldn't fight back. Try me.",
            },
            Races = {
                Orc = { "My people know satyrs. We know how to put them down." },
            },
        },
        ["Jergosh the Invoker"] = {
            Any = {
                "Jergosh. You invoke demons because no orc would stand with you.",
                "A warlock in a hole under the city he hates.",
                "Your curses are weak, and so is your cult.",
                "The Searing Blade, hiding like rats. You're the biggest rat.",
                "Invoke whatever you like, Jergosh. It dies with you.",
                "The Horde threw off demon magic. You crawled back to it.",
            },
        },
        ["Oggleflint"] = {
            Any = {
                "Oggleflint. Chief of the troggs who live in the city's basement.",
                "You're a trogg. Even other troggs think you're dumb.",
                "Grunt and wave your club. That's your whole speech.",
                "Back to your hole, Oggleflint.",
                "Squatting under Orgrimmar. Brave or stupid.",
                "Your troggs would follow a rock if it grunted louder than you.",
            },
        },
        ["Taragaman the Hungerer"] = {
            Any = {
                "Taragaman. A demon, stuck in a sewer.",
                "Always hungry, never fed. That's you.",
                "The Legion left you behind. Now you eat cultists' scraps.",
                "You hunger, Taragaman? I've got something for you.",
                "A demon too small for the Legion to want back.",
                "Your cult worships you. Look at the cult.",
            },
            Alliance = { "A demon under the orc capital. Not my city, still my problem." },
            Horde = { "Thrall gave us this city. No demon takes it.", "Orgrimmar sleeps over your head. Not tonight." },
            Races = {
                Orc = { "Mannoroth's blood cursed my people once. Never again.", "We broke the demons' chains. We won't wear them for you." },
                Troll = { "The Darkspear didn't cross the sea to share a city with demons." },
            },
            Classes = {
                SHAMAN = { "The fire down here is sick with fel." },
                WARLOCK = { "I bargain with demons. I don't kneel to them." },
            },
        },
    },
}

B["Razorfen Downs"] = {
    Bosses = {
        ["Amnennar the Coldbringer"] = {
            Any = {
                "Amnennar. A lich who rules a pile of quilboar bones.",
                "Kel'Thuzad sent you to the Barrens. He must hate you.",
                "Kel'Thuzad's leftovers, sulking in a thorn pile.",
                "Cold, are you? I'll warm you up.",
                "Your master's in Naxxramas. You're in a pig pen.",
                "A lich who turned pigs into his army. How grand.",
            },
            Alliance = { "Archbishop Benedictus asked for your end, Coldbringer. He'll have it." },
            Horde = { "Andrew Brownell in the Undercity wants you finished. The Forsaken don't forgive the Scourge." },
            Races = {
                Scourge = { "The Scourge lost its grip on me. Watch what I do with mine." },
                Tauren = { "The Scourge has no place on Mulgore's border." },
            },
            Classes = {
                PALADIN = { "The Light burns your kind clean." },
                PRIEST = { "I've put better liches than you to rest." },
            },
        },
        ["Glutton"] = {
            Any = {
                "Glutton. You eat everything and you're still ugly.",
                "You'll eat until you burst, and today's the day.",
                "A pig made of plague and appetite.",
                "Waddle over, Glutton.",
                "You're the only thing here fatter than the flies.",
                "Mind your belly. It's about to be in two pieces.",
            },
        },
        ["Mordresh Fire Eye"] = {
            Any = {
                "Mordresh. A quilboar with one good eye and no brains.",
                "Fire Eye. Fire's all you've got.",
                "You threw your tribe at the Scourge and called it wisdom.",
                "A skeleton in a thorn wall.",
                "Your eye's burning, Mordresh. It's going out soon.",
                "The Scourge got you cheap.",
            },
            Classes = {
                PRIEST = { "Lie down, Mordresh. Your death's long overdue." },
            },
        },
        ["Ragglesnout"] = {
            Any = {
                "Ragglesnout. A boar with a stupid name and a stupider face.",
                "Even the Scourge doesn't want you.",
                "You hide in a corner of a corner of the Barrens.",
                "Snort all you like.",
                "The Downs' rarest pig, and the ugliest.",
                "Rotten bacon. That's you.",
            },
        },
        ["Tuten'kash"] = {
            Any = {
                "Tuten'kash. A spider who comes when a gong rings. Like a dog.",
                "Ring the gong, call the spider. You're a pet.",
                "You crawl out of the ground at the first noise.",
                "All those legs and still nobody's scared.",
                "Nerubian leftovers, playing dead in a pig pen.",
                "Come out, spider. Supper's ready, and you're it.",
            },
        },
    },
}

B["Razorfen Kraul"] = {
    Bosses = {
        ["Agathelos the Raging"] = {
            Any = {
                "Agathelos. You rage because nobody listens to you.",
                "A boar spirit, angry at everything. Calm down.",
                "Agamaggan died a hero. You're a tantrum with tusks.",
                "Raging, are you? I'm just getting started.",
                "Snort and stamp. That's all you've got.",
                "Agamaggan's blood made your thorns. You've wasted it.",
            },
            Races = {
                Tauren = { "The quilboar worship you. My people won't." },
            },
            Classes = {
                DRUID = { "I know the Wild Gods better than you do, Agathelos. Agamaggan would never act like this." },
            },
        },
        ["Aggem Thorncurse"] = {
            Any = {
                "Aggem. Your thorns don't scare anyone.",
                "Your curses fail more often than they work.",
                "A quilboar mystic who can't even keep his tribe fed.",
                "Thorncurse. Your whole name's a threat you can't keep.",
                "You pray to a demigod who would be ashamed of you.",
                "Your boars are bigger than you are.",
            },
            Horde = { "The Crossroads sent word about you, Thorncurse." },
        },
        ["Blind Hunter"] = {
            Any = {
                "A blind bat. You're hunting by luck.",
                "You can't see me. Not that it'll help.",
                "The kraul's best hunter, and you can't see your own nose.",
                "Flap all you like. You'll still miss.",
                "Even the quilboar don't want you. That's why you're in the corner.",
                "Squeak all you like. I can see you just fine.",
            },
            Classes = {
                HUNTER = { "I hunt with my eyes open." },
            },
        },
        ["Charlga Razorflank"] = {
            Any = {
                "The Crone of the Kraul. They named you right.",
                "Charlga, your boars run your temple better than you do.",
                "You plot against the Horde from a pile of thorns.",
                "Old sow, older magic. Neither works.",
                "Your tribe follows you because you're too old to argue with.",
                "Agamaggan wouldn't let you lick his hooves.",
            },
            Alliance = { "I came a long way past the Barrens for you." },
            Horde = { "The Crossroads remembers every caravan your raiders burned.", "Auld Stonespire sent me, crone. He's been waiting for this." },
            Races = {
                Tauren = { "The Earth Mother wept when Agamaggan fell. She won't weep for you.", "Mulgore's herds are safe after today." },
            },
            Classes = {
                DRUID = { "Agamaggan was a demigod. You're a pig in his shadow." },
                HUNTER = { "I've hunted boar all my life." },
                SHAMAN = { "The spirits here hate you, Charlga." },
            },
        },
        ["Death Speaker Jargba"] = {
            Any = {
                "Death Speaker. You talk to the dead because the living won't listen.",
                "Jargba, your death magic smells of rotten pork.",
                "You speak for the dead? Speak for yourself next.",
                "A quilboar dabbling in necromancy. Disgusting.",
                "The Scourge is using you, Jargba.",
                "Speak to the dead. You'll be joining them.",
            },
        },
        ["Earthcaller Halmgar"] = {
            Any = {
                "Earthcaller. The earth doesn't answer you.",
                "Halmgar, your totems are sticks with feathers.",
                "Call the earth, Halmgar. It's got better things to do.",
                "A quilboar shaman. The spirits laugh at you.",
                "Your earth spirits ran when they saw you.",
                "You call; nobody comes.",
            },
            Classes = {
                SHAMAN = { "The earth spirits hate being caged, Halmgar. They'll be glad I came." },
            },
        },
        ["Overlord Ramtusk"] = {
            Any = {
                "Overlord of a thorn pile. Very grand.",
                "Ramtusk. Big tusks, small brain.",
                "You order your boars to fight while you hide.",
                "Overlord, they call you. Over what?",
                "Your tusks are cracked. So's your skull, soon.",
                "The kraul's biggest pig. That's it.",
            },
        },
        ["Roogug"] = {
            Any = {
                "Roogug. Even your name sounds like a grunt.",
                "You're too dumb to be scared. That's your only advantage.",
                "A quilboar geomancer, throwing pebbles.",
                "Your spirits must be embarrassed.",
                "Roogug. I'll remember you. For about a minute.",
                "Back in your thorns, little pig.",
            },
        },
    },
}

B["Scarlet Monastery"] = {
    Bosses = {
        ["Arcanist Doan"] = {
            Any = {
                "A librarian with a fireball. The Crusade really scrapes the barrel.",
                "You burn books and people with the same smile, Doan.",
                "Hide behind your shield, arcanist. It's the only spell you're good at.",
                "The Kirin Tor would have thrown you out in your first week.",
                "All that reading and you still believe the Crusade's lies.",
                "Your library's full of books you never understood.",
            },
        },
        ["Bloodmage Thalnos"] = {
            Any = {
                "You died a Crusader and came back a monster. The Crusade would burn you on sight.",
                "Thalnos. Even your own graveyard wants nothing to do with you.",
                "The thing you hunted is what you became.",
                "A bloodmage in a Scarlet graveyard. The irony isn't lost on anyone.",
                "Your brothers buried you once. I'll make it stick this time.",
                "Your blood's gone cold, Thalnos. So has your magic.",
            },
            Classes = {
                MAGE = { "Blood magic. You gave up everything Dalaran taught." },
            },
        },
        ["Herod"] = {
            Any = {
                "Herod. Biggest mouth in the Crusade, and that's a real contest.",
                "Spin all you like. Blades of Light won't save you.",
                "The Scarlet Champion. Champion of shouting.",
                "You train recruits to kill farmers and call it a crusade.",
                "You hide in your armory with all the weapons you can't use properly.",
                "Your recruits will be next. Then you'll have nobody to boss around.",
            },
            Classes = {
                WARRIOR = { "A champion who only fights in his own hall. Come outside sometime." },
            },
        },
        ["High Inquisitor Fairbanks"] = {
            Any = {
                "The real High Inquisitor, chained up like a rumour they'd rather forget.",
                "They hid you in the cathedral, Fairbanks. Even the Crusade's ashamed of you.",
                "You found the rot in the Crusade and it ate you whole.",
                "The truth came out of you once. It'll come out again.",
                "A high inquisitor with nobody left to question.",
                "The Crusade buried its secrets in you. I'm here to dig.",
            },
        },
        ["High Inquisitor Whitemane"] = {
            Any = {
                "You raise the dead and call the Forsaken abominations. Hypocrite.",
                "Whitemane. Mograine's pet priestess.",
                "Every time you resurrect him, he dies again. You enjoy it, don't you?",
                "Your Light is borrowed, and the debt's gone bad.",
                "The Crusade's holiest woman, raising corpses in a chapel.",
                "Pray, Whitemane. Your Light's not listening.",
            },
            Races = {
                Human = { "Lordaeron's survivors deserved better than your crusade." },
                Scourge = { "You burn my people as they come home. Let's see you burn me.", "I was Lordaeron's too, once. You forgot that." },
            },
            Classes = {
                PALADIN = { "You twist the Light into a torch for burning villages." },
                PRIEST = { "Your healing is a sin wearing white." },
            },
        },
        ["Houndmaster Loksey"] = {
            Any = {
                "Loksey. You set dogs on peasants for the Crusade.",
                "Your hounds are the only things in the Monastery with honest hearts.",
                "Release the dogs, Loksey. I'll be waiting.",
                "A dog handler with a title. The Crusade gives those out like bread.",
                "You fight like a dog. Your dogs fight better.",
                "When you fall, the dogs will be the only ones who whine.",
            },
            Races = {
                Scourge = { "Your hounds have chased my kind for years. No more." },
            },
        },
        ["Interrogator Vishas"] = {
            Any = {
                "Vishas. You torture prisoners in chains because you're too scared to face anyone free.",
                "Interrogator. A thug with a bag of knives.",
                "You call it questioning. Everyone else calls it murder.",
                "Every prisoner down here would cheer to see you fall.",
                "Ask me a question, Vishas. I'll answer it with steel.",
                "Even the Crusade can't stand the smell of your cell.",
            },
            Races = {
                Scourge = { "You cut my kin open and called it questioning." },
            },
        },
        ["Scarlet Commander Mograine"] = {
            Any = {
                "You murdered your own father, Renault. The Ashbringer, and his son stabbed him in the back.",
                "Mograine. The family name's wasted on you.",
                "Your father's ghost knows what you did. So does everyone else.",
                "A traitor's son leading a crusade of fanatics. Perfect fit.",
                "Whitemane's going to have to bring you back again. And again.",
                "You'll never be half the man your father was.",
            },
            Races = {
                Human = { "I knew people who joined your crusade. They lost their minds in it." },
            },
            Classes = {
                PALADIN = { "A paladin who betrayed his own father. The Light remembers." },
            },
        },
    },
}

B["Scholomance"] = {
    Bosses = {
        ["Darkmaster Gandling"] = {
            Any = {
                "Headmaster of a school for murderers. What a career.",
                "You teach necromancy to children and call it education.",
                "Gandling, every student you have would kill you for your chair.",
                "You run a school, but you've never learned anything worth knowing.",
                "Teleport me all you like. I'll find my way back to you.",
                "Kel'Thuzad's teacher's pet, running his old school.",
            },
            Races = {
                Human = { "Caer Darrow was Lordaeron's. We'll have it back." },
                Scourge = { "Your students came for my kind first. The Forsaken remember." },
            },
            Classes = {
                MAGE = { "You took Dalaran's learning and taught it to rot." },
                PRIEST = { "I've come to lay your students to rest. You first." },
                WARLOCK = { "I walk close to the dark. You moved in." },
            },
        },
        ["Doctor Theolen Krastinov"] = {
            Any = {
                "The Butcher of Caer Darrow. A doctor who never saved anyone.",
                "Your scalpel's dirtier than your hands, and that's saying something.",
                "Krastinov. You cut people up because you can't stand them whole.",
                "Eva and Lucien Sarkhoff haven't forgotten what you did to them, doctor.",
                "Your patients would kill you if they had the limbs.",
                "Your surgery's closed, doctor. Permanently.",
            },
        },
        ["Instructor Malicia"] = {
            Any = {
                "Instructor Malicia. Your lessons are as dull as you are.",
                "You teach necromancy to cultists. Quite a vocation.",
                "Class is over, instructor.",
                "Your students are better than you, and they're terrible.",
                "You're a teacher nobody remembers, in a school nobody wants.",
                "Malicia. Your name's the only thing about you anyone recalls.",
            },
            Classes = {
                PRIEST = { "You taught death to children." },
            },
        },
        ["Jandice Barov"] = {
            Any = {
                "Illusions. You make copies of yourself because one Jandice wasn't enough nuisance.",
                "The Barovs sold Caer Darrow to the Scourge, and you smiled while they did it.",
                "Jandice, there's only one real you. And I see her.",
                "Your family traded its people for its own skins.",
                "You hide behind copies of yourself. Coward.",
                "Which one's the real you? Doesn't matter. They all fall.",
            },
            Races = {
                Human = { "The Barovs betrayed Lordaeron for a little power." },
            },
        },
        ["Kirtonos the Herald"] = {
            Any = {
                "You come when someone lights a brazier. Like a dog called to dinner.",
                "The Herald. A bat with a job title.",
                "Kirtonos, you're nothing but Gandling's doorbell.",
                "Fly in, Kirtonos. You'll be walking out.",
                "A gargoyle that answers summons. How proud.",
                "You herald nothing, Kirtonos. Nobody's coming after you.",
            },
        },
        ["Lady Illucia Barov"] = {
            Any = {
                "Lady Illucia. Your family sold everyone they ruled to the Scourge.",
                "Your nobility died with your people.",
                "A Barov's word is worth nothing. Ask Caer Darrow.",
                "You wear your title like a corpse wears a shroud.",
                "The Barovs are a family of rats, Illucia, and you're the queen rat.",
                "Your sons fight over your fortune. Neither of them misses you.",
            },
        },
        ["Lord Alexei Barov"] = {
            Any = {
                "Lord Barov. You sold your land and your people for your own skin.",
                "Your family name is a curse in every village that remembers.",
                "Alexei, you made a deal with the Scourge. Look how it paid off.",
                "You traded a town for a title. The title died with you.",
                "Your heirs fight over your deed. Neither cares about you.",
                "Every soul in Caer Darrow is in this room, Barov. Waiting.",
            },
            Races = {
                Scourge = { "You sold your people's lives, Barov. I'm one of them." },
            },
        },
        ["Lorekeeper Polkelt"] = {
            Any = {
                "A lorekeeper of plague recipes. Very scholarly.",
                "Polkelt, your books are full of poison and lies.",
                "You keep knowledge nobody should have. You won't keep it long.",
                "Your lore is rot. Like you.",
                "A librarian for the Cult of the Damned. What a job.",
                "Your library closes today, Polkelt.",
            },
            Classes = {
                MAGE = { "Some books should never be read. Yours are first." },
            },
        },
        ["Marduk Blackpool"] = {
            Any = {
                "Marduk. A death knight who guards a school's hallway.",
                "The Scourge's best knights fight on the front. You stand in a corridor.",
                "Your blade's as cold as your heart.",
                "They gave you a fine horse, Marduk. Shame about the rider.",
                "You died for the Scourge, and they gave you hall duty.",
                "Your horse is the only thing about you worth remembering.",
            },
        },
        ["Ras Frostwhisper"] = {
            Any = {
                "Ras Frostwhisper. A lich who hides in a schoolroom.",
                "You were a mage of Lordaeron once. Now you're a frozen corpse.",
                "Your phylactery's cracked, Ras. I can tell.",
                "Kel'Thuzad left you to guard a school. He must think little of you.",
                "Frostwhisper. Your whispers are as cold as your breath.",
                "A lich who never got past the classroom.",
            },
            Classes = {
                MAGE = { "You studied ice until it ate you." },
            },
        },
        ["Rattlegore"] = {
            Any = {
                "Rattlegore. A heap of bones stitched together by fools.",
                "You're a pile of skeletons glued with spite.",
                "Rattle all you like. You'll be dust.",
                "Gandling's pet. Too dumb to know it.",
                "You're made of the bones of better men.",
                "Every bone you've got belonged to someone worth more than you.",
            },
            Classes = {
                PRIEST = { "Bones belong in the earth." },
            },
        },
        ["The Ravenian"] = {
            Any = {
                "The Ravenian. A brute kept in a cupboard.",
                "Gandling's guard dog, and he still doesn't trust you with the keys.",
                "You swing hard and think slow.",
                "A monster in a schoolroom. Detention for you.",
                "The Ravenian. Sounds grand. You're not.",
                "You're the reason the students won't come back.",
            },
        },
        ["Vectus"] = {
            Any = {
                "Vectus. A student who never graduated.",
                "Gandling trusts you with the whelps and nothing else.",
                "Your fire's as weak as your spirit.",
                "A necromancer who can't even raise his own grades.",
                "You run the hatchery. Of course you do.",
                "Vectus, the dragonkin are smarter than you.",
            },
        },
    },
}

B["Shadowfang Keep"] = {
    Bosses = {
        ["Archmage Arugal"] = {
            Any = {
                "You called the wolf-men to fight the Scourge, and they ate Silverpine instead.",
                "Arugal. You lost your mind, and you lost Dalaran's respect long before that.",
                "You call those beasts your children. They'd tear you apart if you let them.",
                "Dalaran sent you to help, Arugal. Silverpine's still burying the bodies.",
                "You're mad, Arugal, and you're the reason Silverpine bleeds.",
                "Blink all you want. You've got nowhere left to run.",
            },
            Alliance = { "Gilneas shut its gates on you. Smart people, the Gilneans." },
            Horde = { "The Dark Lady wants this keep back. I'm here to fetch it.", "Deathstalker Adamant came for you. So did I." },
            Races = {
                Human = { "Lordaeron's last nobles lived here. You turned it into a kennel." },
                Scourge = { "I walked out of the Scourge's grip. Your wolves won't hold me." },
            },
            Classes = {
                DRUID = { "Your worgen aren't wolves. They're a curse with teeth." },
                HUNTER = { "My pet is a real wolf. Yours are a mistake." },
                MAGE = { "You give every mage a bad name, Arugal." },
            },
        },
        ["Baron Silverlaine"] = {
            Any = {
                "Silverlaine. A baron haunting his own keep. You couldn't even protect it.",
                "Arugal's taken your house and you just let him.",
                "Your keep's full of wolves, and you do nothing.",
                "A lord who failed his people, doomed to watch.",
                "Silverlaine. A proud name for a failure.",
                "Lie down, baron. Your house is gone.",
            },
            Races = {
                Human = { "You were a lord of Lordaeron. You deserved a better end." },
            },
        },
        ["Commander Springvale"] = {
            Any = {
                "Springvale. A paladin who turned his back on the Light.",
                "Your Light's gone out. You let it.",
                "You held this keep once. Now you're a ghoul in a nice suit.",
                "The Light abandoned you because you abandoned it.",
                "Springvale. The worst commander this keep ever had.",
                "You're a paladin with no faith and no reason.",
            },
            Classes = {
                PALADIN = { "You swore the same oaths I did, Springvale. Remember them." },
            },
        },
        ["Fenrus the Devourer"] = {
            Any = {
                "You're Arugal's dog, Fenrus. Nothing more.",
                "A wolf that devours. Wolves do that. You're not special.",
                "The biggest wolf in the keep, and Arugal still keeps you in the cellar.",
                "You devour prisoners in chains. Brave.",
                "Here, boy. Sit. Die.",
                "Even the wolf-men upstairs think you're dim.",
            },
        },
        ["Odo the Blindwatcher"] = {
            Any = {
                "Odo. A blind watcher. Your job title's a joke.",
                "You can't see me. That's going to be a problem for you.",
                "A blind guard, in a keep of wolves. Very sensible.",
                "Howl all you like, Odo. I'll walk right past.",
                "You watch nothing, Blindwatcher.",
                "Arugal must have run out of better guards.",
            },
        },
        ["Razorclaw the Butcher"] = {
            Any = {
                "Razorclaw. A cook who serves prisoners for supper.",
                "Your kitchen stinks of blood and wolf.",
                "Butcher of a dead keep.",
                "You chop meat, Razorclaw. Today you are the meat.",
                "Put down the cleaver. Or don't. It won't matter.",
                "Even the wolf-men won't eat your cooking.",
            },
        },
        ["Rethilgore"] = {
            Any = {
                "Rethilgore. A jailer for a keep with no law.",
                "You guard the dungeon like a dog guards a bone.",
                "You torture prisoners in the dark because the wolves upstairs won't have you.",
                "Your prisoners are about to go free.",
                "A wolf-man jailer. Arugal's worst idea.",
                "Rattle your keys, jailer. You're the one who won't be leaving.",
            },
            Horde = { "The Forsaken in your cells are going home." },
        },
        ["Wolf Master Nandos"] = {
            Any = {
                "Wolf Master. A dog walker with ideas.",
                "Your wolves run off when you need them most.",
                "Nandos. Arugal's kennel keeper.",
                "Call your pack. I'll put them down first.",
                "You think you're the alpha. You're not even the beta.",
                "Your wolves will be glad to see the back of you.",
            },
            Classes = {
                HUNTER = { "A hunter who leashes curses. Shameful." },
            },
        },
    },
}

B["Stratholme"] = {
    Bosses = {
        ["Archivist Galford"] = {
            Any = {
                "An archivist. You burn every book that tells the truth about the Crusade.",
                "Galford. Your library's a bonfire.",
                "You keep records of the Crusade's glory. There isn't any.",
                "Burn the archives all you like. I'll remember.",
                "A clerk who thinks he's a warrior.",
                "Even your torch is better at its job than you are.",
            },
            Classes = {
                MAGE = { "Burning a library? You're beneath contempt." },
            },
        },
        ["Balnazzar"] = {
            speakers = { "Grand Crusader Dathrohan" },
            Any = {
                "Balnazzar. You wore Dathrohan's face and the Crusade never noticed.",
                "A dreadlord pretending to be a priest. The Light must be laughing.",
                "You lead the Crusade into slaughter, and they thank you for it.",
                "Your mask slipped, demon. Everyone knows what you are.",
                "Grand Crusader. The grandest lie in Lordaeron.",
                "The Legion left you to babysit fanatics. Some prize.",
            },
            Races = {
                Human = { "You hid among us. Never again." },
            },
            Classes = {
                PALADIN = { "You led paladins with a demon's tongue." },
                WARLOCK = { "Dreadlord. I've read about your kind. I'm not impressed." },
            },
        },
        ["Baron Rivendare"] = {
            Any = {
                "Rivendare. You sold your soul for a title, and the Scourge kept the change.",
                "Lord of a city of corpses. You must be so proud.",
                "Kel'Thuzad gave you a horse and a ruin. That's what you're worth.",
                "You traded your people for power. Here's what that buys you.",
                "A baron who betrayed his king and his city.",
                "Your skeletons can't save you, Baron.",
            },
            Alliance = { "Lordaeron's dead deserve better than you as their lord." },
            Horde = { "The Dark Lady wants Stratholme cleansed. Starting with you." },
            Races = {
                Human = { "Stratholme was a human city. You traded it away.", "My grandparents fled this city. I came back for you." },
                Scourge = { "I know what it is to serve the Scourge. You chose it.", "I broke free, Rivendare. You never wanted to." },
            },
            Classes = {
                PALADIN = { "No paladin forgets Stratholme." },
                PRIEST = { "Every soul here deserves a rest you never gave them." },
            },
        },
        ["Baroness Anastari"] = {
            Any = {
                "Anastari. A banshee who wails because she knows she lost.",
                "You possess people because you can't stand being yourself.",
                "Scream, Baroness. It's all you've got.",
                "You were a noblewoman once. Now you're noise.",
                "The plague ate your beauty and left the shrieking.",
                "Wail all you like. I won't listen.",
            },
            Races = {
                Scourge = { "The Dark Lady would be ashamed of you, banshee." },
            },
        },
        ["Cannon Master Willey"] = {
            Any = {
                "Willey, you fire cannons in a city full of corpses. You can't miss, and you still do.",
                "Cannon Master. A man with one trick.",
                "Load your cannon. I'll be in front of you by the time it fires.",
                "The Crusade's best gunner, firing at walls.",
                "You hide behind your cannon. It won't hide you for long.",
                "Your cannon's louder than your courage, Willey.",
            },
            Races = {
                Dwarf = { "I know cannons, Willey. Yours is poorly kept." },
            },
        },
        ["Hearthsinger Forresten"] = {
            Any = {
                "A singer who sings to a dead city. Nobody's listening.",
                "Forresten, your songs are as stale as the air in here.",
                "Sing your dirge, Hearthsinger. It's for you.",
                "You sing like a ghost. Because you are one.",
                "Your last song's ending.",
                "A bard who couldn't even save his audience.",
            },
            Races = {
                Human = { "You sang for Stratholme once. Rest now." },
            },
        },
        ["Magistrate Barthilas"] = {
            Any = {
                "Magistrate. You judged Stratholme, and look what happened.",
                "Barthilas, your city's gone and your gavel's broken.",
                "You turned into a beast the moment the plague touched you.",
                "Law and order in a city of corpses.",
                "Your court's closed. Permanently.",
                "Run, Barthilas. You always do.",
            },
            Races = {
                Human = { "You judged this city once. Now I judge you." },
            },
        },
        ["Maleki the Pallid"] = {
            Any = {
                "Maleki. Pale, cold, and dull.",
                "A lich guarding a ziggurat. The Scourge's worst job.",
                "Your frost is weak, Maleki.",
                "You look like a corpse because you are one.",
                "Pallid. Even your name's tired.",
                "Rivendare's errand boy, frozen in place.",
            },
            Classes = {
                MAGE = { "Frost magic in a dead man's hands. Wasted." },
            },
        },
        ["Malor the Zealous"] = {
            Any = {
                "Malor. A zealot who guards a supply room. Very holy.",
                "Your zeal burns brighter than your sense.",
                "You'd kill a whole village to prove you're righteous.",
                "The Light doesn't care how loud you shout, Malor.",
                "A fanatic with a cudgel.",
                "Your faith's a cage you built yourself.",
            },
            Races = {
                Scourge = { "You'd burn me twice if you could, Malor." },
            },
        },
        ["Nerub'enkan"] = {
            Any = {
                "Nerub'enkan. A spider serving the Scourge that conquered your people.",
                "You bow to the thing that destroyed your kingdom.",
                "The Scourge crushed your kingdom, and you serve it anyway. Pathetic.",
                "Your kin would spit on you.",
                "You guard a ziggurat for the masters who enslaved you.",
                "A beetle in a dead city.",
            },
        },
        ["Ramstein the Gorger"] = {
            Any = {
                "Ramstein. A pile of corpses sewn together, too stupid to know it.",
                "You eat whatever they throw at you. Even each other.",
                "Gorger. That's not a title, it's a description.",
                "Waddle over here, Ramstein.",
                "Your stitches are coming loose.",
                "Rivendare's dog, with too many arms.",
            },
            Classes = {
                PALADIN = { "Every piece of you was a person once." },
            },
        },
        ["The Unforgiven"] = {
            Any = {
                "The Unforgiven. And you won't be.",
                "You didn't save Stratholme. Now you can't leave it.",
                "Ghost of a coward, haunting a square.",
                "The city remembers your shame.",
                "Forgiveness? No. Not from me.",
                "Your sins are why you're stuck here.",
            },
            Classes = {
                PALADIN = { "The Light can forgive you even if Stratholme can't." },
            },
        },
        ["Timmy the Cruel"] = {
            Any = {
                "Timmy. Even the Scourge thought that name was funny.",
                "A ghoul named Timmy. The terror of Stratholme.",
                "You're cruel because you're stupid.",
                "Even ghouls laugh when they hear your name, Timmy.",
                "Your friends are all dead. Twice.",
                "The cruelest ghoul in the city, and nobody's afraid of you.",
            },
        },
    },
}

B["Sunken Temple"] = {
    Bosses = {
        ["Atal'alarion"] = {
            Any = {
                "The Atal'ai carved you to guard their idol. They didn't carve you a brain.",
                "A stone beast in a drowned temple. Nobody's been afraid of you in centuries.",
                "Wake up, Atal'alarion. You've slept through your own temple sinking.",
                "Your makers are drowned or mad. Same as you.",
                "Big, old and made of rock. I've dug through worse.",
                "You guard an empty pedestal, Atal'alarion.",
            },
        },
        ["Avatar of Hakkar"] = {
            Any = {
                "A sliver of Hakkar, squeezed into a puppet. The Soulflayer's thinner than I'd heard.",
                "Ysera sank this whole temple to keep you out. You weren't worth the trouble.",
                "You're a shadow of a god, Avatar. A small one.",
                "The trolls tore themselves apart over you once. Now it's my turn.",
                "Hakkar's hungry. Send him my regards, and nothing else.",
                "Blood god? You can't even find your way out of a sunken temple.",
            },
            Races = {
                Troll = { "The Gurubashi broke under you. The Darkspear won't." },
            },
        },
        ["Dreamscythe"] = {
            Any = {
                "Ysera sent your flight to watch the trolls. You went mad instead.",
                "A green dragon in a swamp, rotting from the inside out.",
                "You were meant to guard the Dream. Look at you now.",
                "Dreamscythe. You cut nothing but your own Aspect's heart.",
                "Your Aspect would be ashamed of you.",
                "Even the trolls you watch are saner than you.",
            },
            Classes = {
                DRUID = { "The Dream is sick, and you're part of the sickness." },
            },
        },
        ["Hazzas"] = {
            Any = {
                "Hazzas. A dragon who forgot his duty.",
                "Ysera's guardians, sleeping on the job and dreaming of murder.",
                "You breathe nightmares now. The Dream rejected you.",
                "A green dragon, lost in a troll temple.",
                "You'd shame any dragon flying in Ysera's name.",
                "Rot in this swamp, Hazzas. Ysera won't come for you.",
            },
        },
        ["Jammal'an the Prophet"] = {
            Any = {
                "A prophet for a god who'd eat him first.",
                "Jammal'an, your people drowned for your faith. You're the last fool standing.",
                "You preach Hakkar's return. Hakkar doesn't even know your name.",
                "The Atal'ai were exiled for your kind of madness.",
                "Prophesy this, Jammal'an. You lose.",
                "Your sacrifices bought you a sunken temple and a lot of drowned friends.",
            },
            Races = {
                Troll = { "The Atal'ai shamed every troll who remembers the old ways.", "The loa turned their backs on Hakkar's priests. So do I." },
            },
            Classes = {
                SHAMAN = { "The spirits don't answer blood magic." },
            },
        },
        ["Morphaz"] = {
            Any = {
                "Morphaz. A guardian dragon who couldn't guard his own mind.",
                "Your wings are rotting, and so is your sense.",
                "The green flight's shame, rotting in a swamp.",
                "You let the madness in. I'll let it out.",
                "Ysera's flight, choking on its own breath.",
                "Morphaz. You were made for better than this.",
            },
        },
        ["Ogom the Wretched"] = {
            Any = {
                "Ogom. Wretched by name, wretched by face.",
                "Jammal'an's servant. You'd lick his feet if he asked.",
                "A troll whose only loyalty is fear.",
                "You hide in your master's shadow.",
                "The Atal'ai's least-loved priest.",
                "They named you Wretched, Ogom. They were being kind.",
            },
            Races = {
                Troll = { "Hakkar's priests don't speak for the trolls." },
            },
        },
        ["Shade of Eranikus"] = {
            Any = {
                "Eranikus. Ysera's consort, chained in a troll temple. How the mighty have fallen.",
                "You were her chosen. Now you're a bad dream with wings.",
                "The green flight's greatest, and you let madness take you.",
                "Ysera weeps for you, Eranikus. I won't.",
                "You were meant to watch over the Dream. You became its nightmare.",
                "Your Aspect gave you everything. You threw it away.",
            },
            Races = {
                NightElf = { "Malfurion sleeps in the Dream too. I'll carry him your story.", "Our druids trusted your flight with the Dream." },
            },
            Classes = {
                DRUID = { "The Nightmare has you, Eranikus. I'll cut it loose." },
            },
        },
        ["Weaver"] = {
            Any = {
                "Weaver. A dragon who weaves nothing but nightmares.",
                "Ysera's guardians, gone soft and mad.",
                "You spin dreams for trolls. Low work for a dragon.",
                "Your dreams are threadbare, Weaver.",
                "A green dragon in a drowned temple, forgetting what you were.",
                "Even the swamp is tired of your breath.",
            },
            Races = {
                NightElf = { "Ysera's flight guarded our dreams. Now look at you." },
            },
        },
    },
}

B["The Deadmines"] = {
    Bosses = {
        ["Captain Greenskin"] = {
            Any = {
                "A goblin pirate captain in a cave. What happened to your sea?",
                "Greenskin, your crew's half murlocs and half idiots.",
                "VanCleef lets you play captain because you're cheap.",
                "Your ship never leaves the harbour.",
                "Captain of a boat in a cave. Grand.",
                "A pirate who's never once seen open water.",
            },
        },
        ["Cookie"] = {
            Any = {
                "A murloc cook. The crew must be desperate.",
                "Cookie, your stew could kill a gnoll.",
                "Put down the ladle, Cookie. Nobody's hungry for what you're serving.",
                "The Defias eat your food? No wonder they're angry all the time.",
                "You smell like fish. Probably because you are one.",
                "The Defias would sooner eat their boots than your cooking.",
            },
        },
        ["Edwin VanCleef"] = {
            Any = {
                "VanCleef. You built Stormwind's walls and now you hide in a hole.",
                "Your grudge drowned Westfall in blood. The farmers never cheated you.",
                "A stonemason playing king of thieves.",
                "You wanted revenge on the nobles. You hurt the poor instead.",
                "The Brotherhood's a gang of bandits with a sad story.",
                "Your ship's a hideout for cowards, Edwin.",
                "Your men wear red masks because they can't face what they've done.",
                "You call it a brotherhood. It's a gang that robs farmers in their beds.",
                "The Stonemasons' Guild wanted its wages. You wanted a crown.",
                "All that stone you laid, and you built yourself a tomb under Moonbrook.",
            },
            Alliance = { "The nobles cheated you. You still had no right to burn Westfall.", "Westfall is ours again after today." },
            Horde = { "Stormwind's grudge isn't mine. Your gold is.", "Robbing your own kingdom. Even goblins have more pride." },
            Races = {
                Dwarf = { "A mason who turns on his own city? Ironforge would run you out." },
                Gnome = { "We lost our city too. We didn't turn to robbery over it." },
                Human = { "My uncle laid stone beside men like you. He went home when the money stopped." },
                Orc = { "You think Stormwind wronged you? Ask my people about the camps." },
            },
            Classes = {
                PALADIN = { "The Light forgives the wronged. Not what you did with it." },
                ROGUE = { "A real thief doesn't need a ship to hide behind." },
                WARRIOR = { "Masons swing hammers. Let's see you swing a sword." },
            },
        },
        ["Gilnid"] = {
            Any = {
                "Gilnid. The goblin who melts down what the Defias steal.",
                "A smelter, sweating in a cave for thieves. That's your career.",
                "Your forge stinks and so does your work.",
                "You'd melt your own mother down if VanCleef paid by the pound.",
                "Every Defias blade you've made breaks on the first swing.",
                "Turn off your furnace, Gilnid. It's over.",
            },
        },
        ["Mr. Smite"] = {
            Any = {
                "Mr. Smite. A tauren who serves a human thief. Your ancestors must be weeping.",
                "VanCleef's first mate. Second best at everything.",
                "You swap weapons when you start losing. Swap all you like.",
                "Smite. Big name, slow hands.",
                "The Brotherhood's muscle, and you're not very muscular.",
                "Your captain sends you in first. He knows what you're worth.",
            },
        },
        ["Rhahk'Zor"] = {
            Any = {
                "Rhahk'Zor. An ogre foreman for a gang of thieves.",
                "You work for a human who doesn't even pay you.",
                "VanCleef bought you with a pile of bread.",
                "You swing that hammer like you're still learning which end to hold.",
                "A big lump guarding a door.",
                "You're the first thing in the mine. That's how much they trust you.",
            },
        },
        ["Sneed"] = {
            Any = {
                "Sneed. A goblin lumberjack with a stolen shredder.",
                "Get out of your machine and fight, Sneed.",
                "You hide in a pile of metal and call it courage.",
                "VanCleef's lumber boss. Not much of a boss.",
                "A shredder can't save a coward.",
                "When your machine breaks, you're just a small, scared goblin.",
            },
        },
        ["Sneed's Shredder"] = {
            Any = {
                "A shredder with a coward inside it.",
                "Bang that saw, machine. Sneed's still the weak part.",
                "Stolen metal, driven by a thief.",
                "You'll break, and he'll fall out.",
                "A noisy box with a goblin in it.",
                "I'll scrap you and the goblin will run.",
            },
        },
    },
}

B["The Stockade"] = {
    Bosses = {
        ["Bazil Thredd"] = {
            Any = {
                "Thredd. You run the Defias from a prison cell. Says a lot about the Defias.",
                "You started a riot because you couldn't plan a breakout.",
                "Bazil, your plan's falling apart.",
                "A thief in a cage. Exactly where you belong.",
                "Your Brotherhood's leaderless without you. Good.",
                "VanCleef's messenger boy, stuck behind bars.",
            },
            Alliance = { "Stormwind's cells were too kind to you." },
        },
        ["Bruegal Ironknuckle"] = {
            Any = {
                "Bruegal. A dwarf so mean Stormwind locked him up for good.",
                "Your knuckles are iron, but your head's mush.",
                "A brute in a cell.",
                "The guards forgot about you. I didn't.",
                "Ironknuckle. All fist, no sense.",
                "Stormwind locked you up and forgot you. I'll make it permanent.",
            },
            Races = {
                Dwarf = { "A dwarf behind Stormwind's bars. Shameful." },
            },
        },
        ["Dextren Ward"] = {
            Any = {
                "Dextren Ward. A murderer, caught and caged.",
                "You killed people who couldn't fight back. Try someone who can.",
                "The Stockade's worst. That's hard to manage.",
                "Your victims' families want justice. So do I.",
                "You scream when you fight. It doesn't help.",
                "The guards will throw away the key this time, Ward.",
            },
        },
        ["Hamhock"] = {
            Any = {
                "Hamhock. An ogre in a human jail.",
                "Your name's about the cleverest thing about you.",
                "You started a riot? You can't even start a sentence.",
                "Bigger than the cell, dumber than the bars.",
                "You lead a riot of thieves. They'll be stealing your boots next.",
                "Even the rats are smarter than you.",
            },
        },
        ["Kam Deepfury"] = {
            Any = {
                "A Dark Iron, caught in Stormwind. Thaurissan didn't come to save you.",
                "Kam, your emperor forgot you long ago.",
                "You rot in a cell while your people burn in theirs.",
                "Deepfury. All fury, no sense.",
                "Your clan lost every war it ever fought.",
                "Your forge is cold and your emperor's busy. Nobody's coming.",
            },
            Races = {
                Dwarf = { "You murdered dwarves at Dun Modr. Ironforge hasn't forgotten." },
            },
        },
        ["Targorr the Dread"] = {
            Any = {
                "Targorr. An orc so brutal even the Horde threw him out.",
                "The Dread. Nobody's afraid of you in here.",
                "You killed for fun and got caught. Not very dreadful.",
                "Your Horde moved on without you, Targorr.",
                "A brute with a chain.",
                "Even Orgrimmar wouldn't take you back, Targorr.",
            },
        },
    },
}

B["Uldaman"] = {
    Bosses = {
        ["Ancient Stone Keeper"] = {
            Any = {
                "The titans made you to keep a vault. You've kept dust.",
                "A stone keeper. Old, slow, and in my way.",
                "Your makers left this world ages ago. You're all that's left.",
                "Wake up, keeper. The vault's being robbed.",
                "You're a rock that thinks it's important.",
                "I'll leave you in pieces for the League to catalogue.",
            },
        },
        ["Archaedas"] = {
            Any = {
                "Archaedas. A titan watcher, guarding a dusty room.",
                "You wake your sentries because you're too old to fight alone.",
                "The titans left you here and never came back.",
                "Your vault's open. You've already failed.",
                "Old stone king of a hidden hall.",
                "The dwarves came from your kind's work. We've outgrown you.",
            },
            Alliance = { "The Explorers' League wants what's in your vault." },
            Horde = { "The Horde has questions for your vault too." },
            Races = {
                Dwarf = { "The Discs of Norgannon say we came from stone like you. Doesn't make us kin.", "Magni wants answers. You're standing in front of them." },
                Gnome = { "Titan machines. I'd love a closer look once you're scrap." },
            },
            Classes = {
                SHAMAN = { "The earth itself doesn't want you awake." },
            },
        },
        ["Baelog"] = {
            Any = {
                "Baelog. You and your crew couldn't even rob a dig.",
                "Your friends are dead, Baelog, and you're next.",
                "A treasure hunter who never found anything.",
                "You hid behind your shield and let your friends die.",
                "Baelog. Not much of a raider, and less of a dwarf.",
                "The Explorers' League is laughing at you, Baelog.",
            },
            Races = {
                Dwarf = { "A League man, gone wrong in the dark." },
            },
        },
        ["Galgann Firehammer"] = {
            Any = {
                "Galgann. Dark Iron digging in someone else's ruins.",
                "Your clan lost the war, and you're still trying to win.",
                "You set the floor on fire because you can't fight.",
                "Firehammer. All smoke, no flame.",
                "Thaurissan sent you to dig. You're a mole with a hammer.",
                "Your hammer's as cracked as your skull will be.",
            },
            Races = {
                Dwarf = { "The Dark Irons will never learn where we came from. Not from these halls." },
            },
        },
        ["Grimlok"] = {
            Any = {
                "Grimlok. A trogg chief in a titan vault.",
                "Your troggs worship you because they can't count.",
                "You took the deepest chamber and you still can't spell your name.",
                "A big trogg is still a trogg, Grimlok. Just a slower one.",
                "Grimlok, your followers are fleeing. They're the clever ones.",
                "Crawl back into the mud, trogg.",
            },
        },
        ["Ironaya"] = {
            Any = {
                "Ironaya. The titans built you to guard a door.",
                "You stomp around like a forge on legs.",
                "A guardian of nothing, in an empty hall.",
                "Your makers left you alone with troggs. Must be hard.",
                "Stamp all you like, Ironaya. The floor's taken worse.",
                "You're older than Ironforge and twice as dull.",
            },
        },
        ["Obsidian Sentinel"] = {
            Any = {
                "A pile of black rock, guarding a door.",
                "You shed pieces of yourself when you fight. Keep doing that.",
                "Shiny on the outside, brittle all the way through.",
                "Your makers forgot you exist.",
                "A sentinel nobody remembers posting.",
                "You'll be gravel on the floor of this vault soon.",
            },
        },
        ["Revelosh"] = {
            Any = {
                "Revelosh. A trogg with a fancy name.",
                "You stole a titan's toy and think you're special.",
                "A trogg shaman. The spirits must be embarrassed.",
                "Your magic's from the dirt. Like you.",
                "Revelosh, you're the cleverest trogg here. Low bar.",
                "Your troggs follow you because you're the only one with a stick.",
            },
            Races = {
                Dwarf = { "The League wants those tablets back, Revelosh." },
            },
        },
    },
}

B["Wailing Caverns"] = {
    Bosses = {
        ["Kresh"] = {
            Any = {
                "Kresh. A turtle who swims in circles.",
                "Your shell's the toughest thing about you, and it's cracked.",
                "A big turtle, in a cave of madmen.",
                "Hide in your shell, Kresh. It's the only thing you're good at.",
                "You're the only one in here who didn't go mad. You were too dull.",
                "Turtle soup, Kresh. That's your future.",
            },
        },
        ["Lady Anacondra"] = {
            Any = {
                "Anacondra. Naralex trusted you, and you turned on him.",
                "A Druid of the Fang, dreaming nightmares for fun.",
                "You call the wild your friend, and it hates you.",
                "Your snakes are sicker than you are.",
                "Lady of what? A cave full of mad snakes?",
                "Naralex is dreaming of a way out. You're dreaming of nothing.",
            },
            Races = {
                Tauren = { "Nara Wildmane sent me for your head, Anacondra." },
            },
            Classes = {
                DRUID = { "You put travelers to sleep and call it a gift of the Dream. The Circle calls it a crime." },
            },
        },
        ["Lord Cobrahn"] = {
            Any = {
                "Cobrahn. A druid who turned into a snake and liked it.",
                "Naralex's student, and his worst mistake.",
                "You tried to heal the Barrens. You poisoned it.",
                "Lord of a cave full of snakes, and none of them listen to you.",
                "Your venom's weaker than your will.",
                "Cobrahn, your master is ashamed of you.",
            },
            Races = {
                Tauren = { "Nara Wildmane sent me for Cobrahn's gem. Thunder Bluff wants the Fang broken." },
            },
            Classes = {
                DRUID = { "Your serpent form mocks everything the Circle stands for." },
            },
        },
        ["Lord Pythas"] = {
            Any = {
                "Pythas. The Fang's worst, and that's a crowded list.",
                "You chose the nightmare over your friends.",
                "A druid who forgot what druids are.",
                "Naralex trusted you with his dream, and you poisoned it.",
                "Lord of mad snakes and rotting water.",
                "Pythas, the Barrens would be greener without you.",
            },
            Races = {
                Tauren = { "The Barrens are my people's home. You turned its oases sick." },
            },
            Classes = {
                DRUID = { "You call storms like a druid and use them like a bandit." },
            },
        },
        ["Lord Serpentis"] = {
            Any = {
                "Serpentis. The snake druid who couldn't save his master.",
                "You call yourself lord. You're a gardener who went mad.",
                "Your nightmares are dull, Serpentis. I've had worse after bad ale.",
                "Naralex's oldest student and biggest letdown.",
                "You hiss like a snake because you are one.",
                "Your fangs are broken, Serpentis, and so is your mind.",
            },
            Races = {
                Tauren = { "Mulgore's herds drink from the Barrens. You poisoned their water." },
            },
            Classes = {
                DRUID = { "Malfurion taught the first druids to heal. You learned to wound." },
            },
        },
        ["Mutanus the Devourer"] = {
            speakers = { "Disciple of Naralex", "Naralex" },
            Any = {
                "Mutanus. You eat Naralex's dreams and you're still hungry.",
                "A murloc-shaped nightmare.",
                "You crawl out when the druid wakes. You're scared of him.",
                "Devourer of dreams, and you look like a fish.",
                "The Nightmare made you. It made you ugly.",
                "Naralex wakes, and you die. Simple.",
            },
            Races = {
                NightElf = { "Naralex is one of ours. Let him go." },
                Tauren = { "The land is sick because of you. I'm here to fix that." },
            },
            Classes = {
                DRUID = { "The Dream isn't yours, Mutanus. Give it back." },
            },
        },
        ["Skum"] = {
            Any = {
                "Skum. A thunder lizard with a filthy name.",
                "You lurk in the water like a coward.",
                "Skum. Your mother knew exactly what she was hatching.",
                "A lizard in a cave full of mad druids. You fit right in.",
                "Skum, nobody in the Barrens will miss you.",
                "Back to the bottom of the pool, Skum.",
            },
        },
        ["Verdan the Everliving"] = {
            Any = {
                "Verdan. Everliving? I'll test that.",
                "A plant, made big and mad by a sick dream.",
                "You grew too big for the cave.",
                "Your roots are rotting, Verdan. I can smell it from here.",
                "Everliving, they call you. Let's find out how long that lasts.",
                "I've pulled bigger weeds out of a farmyard.",
            },
            Classes = {
                DRUID = { "You were green and good once, Verdan." },
            },
        },
    },
}

B["Zul'Farrak"] = {
    Bosses = {
        ["Antu'sul"] = {
            Any = {
                "Antu'sul. You keep basilisks as pets because nobody else will stay.",
                "Your basilisks turn me to stone? Try it.",
                "An old troll in a sand pit.",
                "The Sandfury's beast master. They give out titles cheap.",
                "Your pets are tougher than you.",
                "Your basilisks can't stare me down, Antu'sul.",
            },
        },
        ["Chief Ukorz Sandscalp"] = {
            Any = {
                "Ukorz. Chief of a tribe of desert scavengers.",
                "The Sandfury drink blood and eat their dead. You're their finest.",
                "A chief who hides behind his bodyguard.",
                "Sandscalp. You'll be scalped by sand soon.",
                "Your tribe's been cursed for centuries. You're the curse.",
                "King of a dusty city full of cannibals.",
            },
            Alliance = { "Gadgetzan wants the desert safe. You're in the way." },
            Horde = { "The Horde doesn't need allies like you." },
            Races = {
                Troll = { "We're both trolls, Ukorz. Only one of us chose the right side.", "Vol'jin's people walk in the sun. Yours rot in it." },
            },
        },
        ["Gahz'rilla"] = {
            Any = {
                "Gahz'rilla. The trolls call you up with a mallet. Like a dog with a whistle.",
                "A big hydra in a pond. Not much of a god.",
                "The Sandfury worship you. Look at the Sandfury.",
                "Your heads all look equally stupid.",
                "Come out of the water, Gahz'rilla.",
                "You're a lizard with a fan club, Gahz'rilla.",
            },
            Classes = {
                HUNTER = { "A hydra this size would make a fine trophy." },
            },
        },
        ["Hydromancer Velratha"] = {
            Any = {
                "Velratha. You guard a pond for a lizard.",
                "Your water magic's as shallow as your pool.",
                "A troll priestess who serves a hydra.",
                "You'd sell your soul for a drink of water.",
                "The Sandfury's wettest priest, guarding a pond.",
                "Splash me all you like, Velratha. I'm not thirsty.",
            },
            Classes = {
                SHAMAN = { "Water answers me too, Velratha." },
            },
        },
        ["Nekrum Gutchewer"] = {
            Any = {
                "Nekrum. Gutchewer. Your name's disgusting, and so are you.",
                "You eat the dead. The Sandfury's lowest.",
                "A ghoul troll in a sandy tomb.",
                "Your breath could knock out a camel.",
                "Even the Sandfury hold their noses when you walk past.",
                "Crawl back into your grave, Nekrum.",
            },
            Races = {
                Troll = { "No troll should sink as low as you." },
            },
        },
        ["Ruuzlu"] = {
            Any = {
                "Ruuzlu. Ukorz's bodyguard. He's hiding behind you right now.",
                "A guard who's never won a fight he started.",
                "Your chief sends you in first. He knows what you're worth.",
                "Big axe, small heart, smaller brain.",
                "Ruuzlu. Second in line to nothing at all.",
                "Ukorz will need a new bodyguard by the end of the day.",
            },
        },
        ["Sergeant Bly"] = {
            Any = {
                "Bly. You came to rob the trolls and got caught. Now you're robbing us.",
                "Your crew's as greedy as you are.",
                "Sergeant of a gang of thieves who can't even rob a pyramid.",
                "We freed you, and you turn on us. Typical.",
                "Your loyalty's for sale, Bly, and it's cheap.",
                "You should have stayed in your cage.",
            },
        },
        ["Shadowpriest Sezz'ziz"] = {
            Any = {
                "Sezz'ziz. A shadowpriest in the sun. Ironic.",
                "Your shadows are thin in the desert sun, priest.",
                "You preach to the dead and the mad.",
                "A troll priest who can't save his own tribe.",
                "Your prayers have failed, Sezz'ziz. Look around.",
                "Shadow magic. Very fancy, for a sand rat.",
            },
            Classes = {
                PRIEST = { "Your prayers go to the wrong gods, Sezz'ziz." },
            },
        },
        ["Theka the Martyr"] = {
            Any = {
                "Theka. You call yourself a martyr. Let's make it true.",
                "A troll who turns into a beetle when he's losing.",
                "Martyr for what? A sandy city of cannibals?",
                "Your sacrifice was for nothing.",
                "Theka, the gods didn't want you either.",
                "Your scarabs won't save you, Theka.",
            },
        },
        ["Witch Doctor Zum'rah"] = {
            Any = {
                "Zum'rah. A witch doctor who raises the dead because he's got no living friends.",
                "Your graveyard's emptying, and you're next in it.",
                "You talk to the dead. They don't like you either.",
                "A troll necromancer in a sandy tomb.",
                "Your zombies are slower than you, Zum'rah.",
                "Raise them all, Zum'rah. I'll put every one back.",
            },
            Races = {
                Troll = { "Real witch doctors heal their people, Zum'rah." },
            },
        },
    },
}

---------------------------------------------------------------------------
-- WoW Forever dungeons
---------------------------------------------------------------------------

B["Alcaz Prison"] = {
    Bosses = {
        ["Blazeroar"] = {
            Any = {
                "Big, loud and locked in a box. Some fire spirit you turned out to be.",
                "You've been pacing that cell so long you've worn a groove in it.",
                "All that roaring, Blazeroar, and nobody ever came to let you out. Think about why.",
                "I've seen campfires with more bite than you.",
                "They didn't even bother guarding you. That's how scared they were.",
                "Burn as hot as you like. You're still a prisoner, and I'm the one with the key.",
            },
            Alliance = { "Theramore's jailers want their cell back." },
            Horde = { "Theramore couldn't hold you. I can." },
            Classes = {
                SHAMAN = { "I speak to fire, Blazeroar. You're not listening." },
            },
        },
    },
}

B["City of Dalaran"] = {
    Bosses = {
        ["Atrexis the Grave Knight"] = {
            Any = {
                "Archimonde razed this city and the Scourge left you to guard the rubble.",
                "A knight of Lordaeron, keeping watch over a city that burned.",
                "Your oath died with Lordaeron. You just haven't noticed.",
                "The Kirin Tor will rebuild this place. They won't need a grave knight at the gate.",
                "You stand guard over ashes and call it duty.",
                "Lay down that blade, Atrexis. There's nothing left here to defend.",
            },
            Races = {
                Scourge = { "Your master's knights don't scare a Forsaken." },
            },
        },
        ["Shade of the Archmage"] = {
            Any = {
                "Dalaran is rubble and you're still haunting it.",
                "The dome holds you in. It won't hold me back.",
                "Antonidas died on these streets. You stayed behind to make it worse.",
                "The Kirin Tor's knowledge is still here. Twisted, like you.",
                "Even a shade of the Kirin Tor can fall.",
                "You were one of the greatest minds in Lordaeron. Look what's left.",
            },
            Races = {
                Human = { "Antonidas wouldn't want this for his city." },
            },
            Classes = {
                MAGE = { "I'd have studied under you once, archmage. Not like this." },
            },
        },
    },
}

B["Excavation Site: Wetlands"] = {
    Bosses = {
        ["Highland Horror"] = {
            Any = {
                "The diggers ran when you came out of the hole. I'm not a digger.",
                "Whatever the League woke up down here, it's ugly.",
                "You smell like the bottom of the dig.",
                "Big teeth and a small brain. I've fought plenty of those.",
                "The Wetlands made you ugly. I'll make you gone.",
                "The dig crews want their tools back. And their tunnel.",
            },
        },
        ["Relic Guardian"] = {
            Any = {
                "Whatever you're guarding, the League's taking it home.",
                "The dig moved on without you, guardian.",
                "Stone, set to guard a hole in the ground, forever.",
                "Your makers are dust. You're about to be gravel.",
                "Somebody built you to keep the relics safe. They didn't plan for me.",
                "You're a doorstop with ambitions.",
            },
            Races = {
                Dwarf = { "The Explorers' League dug you up. I'll lay you back down." },
            },
        },
        ["Saltspine"] = {
            Any = {
                "Something crawled out of the marsh and into the dig. Bad trade.",
                "Spines and salt. Neither one scares me.",
                "You're ugly even for the Wetlands, and that's saying something.",
                "The diggers can't work with you in the tunnels.",
                "Crawl back to the marsh, Saltspine.",
                "You've been stinging diggers for days. My turn.",
            },
        },
        ["Shadetooth"] = {
            Any = {
                "You hide in the dark corners of the dig. I brought a torch.",
                "Out of the shadows, Shadetooth.",
                "Your teeth are the only sharp thing about you.",
                "The diggers won't go into the far tunnels because of you. That ends now.",
                "You hide well. Not well enough.",
                "Teeth in the shadows. Not as frightening in the light.",
            },
        },
    },
}

B["Hall of Thanes"] = {
    Bosses = {
        ["Durgen Dirgehammer"] = {
            Any = {
                "Ironforge's dead deserve their quiet, Durgen.",
                "A thane's hall, and you've filled it with noise.",
                "Your dirge is off-key. The dead can hear it.",
                "The dead want silence. I'll give them yours.",
                "A hammer for funerals. Yours is next.",
                "The thanes deserve better guardians than you.",
            },
            Races = {
                Dwarf = { "My ancestors sleep beneath this mountain. Leave them be." },
            },
        },
        ["Faldrim Anvilmar"] = {
            Any = {
                "You carry a proud name, Anvilmar. Put it down before I take it.",
                "A thane's name doesn't make you a thane.",
                "The Anvilmar clan would strike your name from the stones.",
                "Your forefathers are buried in this hall. They're ashamed of you.",
                "A thane's blood, and a traitor's hands.",
                "Ironforge would weep to see what you've become.",
            },
            Races = {
                Dwarf = { "The Anvilmar clan would turn you out for this." },
            },
        },
        ["Infurnus"] = {
            Any = {
                "You burn in halls the dwarves carved for their dead thanes.",
                "There's no fuel for you here, Infurnus. Burn out.",
                "A tomb is no place for a bonfire.",
                "Somebody let the forge fires get loose, and they made you.",
                "The thanes were laid to rest in cool stone. You're spoiling it.",
                "I've seen hotter candles.",
            },
            Classes = {
                SHAMAN = { "Fire spirit, you've lost your way." },
            },
        },
        ["Magmatus"] = {
            Any = {
                "Molten rock walking the halls of the dead.",
                "You came up from somewhere deep and hot. Go back.",
                "You'll set hard and stay that way.",
                "A hall of the dead is no place for you.",
                "The floor smokes where you walk. The thanes deserve better.",
                "You're a puddle of lava in waiting.",
            },
            Races = {
                Dwarf = { "The forge belongs to us, not to you." },
            },
        },
        ["Plunder"] = {
            Any = {
                "A grave robber in a thane's hall.",
                "Put back what you took, Plunder.",
                "Your pockets are full of dead men's things.",
                "Fill your pockets all you like. I'll empty them.",
                "Thief of the dead. You'll lie with them.",
                "Every thane in this hall would rise to kick you out if they could.",
            },
            Races = {
                Dwarf = { "You rob my ancestors' graves. I'll bury you with them." },
            },
        },
    },
}

B["Ruins of Lordaeron"] = {
    Bosses = {
        ["Bjork"] = {
            Any = {
                "You've moved into the old capital like it's yours. It isn't.",
                "Kings walked these halls before you, Bjork.",
                "You shout loud enough to wake the dead in this city. They won't help you.",
                "The capital fell to Arthas. It won't fall to you.",
                "You took a ruin as a prize. I'll take it back.",
                "Every brute who squats in these ruins ends up buried in them.",
            },
        },
        ["Lordaeron Captain"] = {
            Any = {
                "Your king is long gone, captain. Stand down.",
                "You still guard a city that fell years ago.",
                "Arthas murdered your king in that throne room. Your watch ended with him.",
                "A soldier with no orders left.",
                "Lordaeron's banners burned. You're the last one still holding a spear.",
                "You held the walls against the Scourge, then became what you fought.",
            },
            Races = {
                Human = { "I'd have served beside you, once. I'm sorry, captain." },
                Scourge = { "I wore the same colors as you, captain. Before." },
            },
        },
        ["Rath'mael"] = {
            Any = {
                "Whatever you are, the ruins don't want you.",
                "Lordaeron's ruins are full of horrors. You're one more.",
                "Your shadows creep around the old city walls. I'll put an end to it.",
                "Whatever woke you, I'll put you back to sleep.",
                "You crawled out from under the capital's ashes.",
                "The dead city's had enough horrors without you.",
            },
        },
        ["The Abandoned"] = {
            Any = {
                "Nobody came for you when the city fell. I'm sorry.",
                "Rest now. Lordaeron's gone.",
                "Let go. The city's gone, and you can go too.",
                "I'll give you the rest nobody else would.",
                "You stayed when everyone ran. That's over now.",
                "The bells stopped ringing years ago. You can stop too.",
            },
            Races = {
                Scourge = { "I know what it is to be left behind." },
            },
        },
        ["The Baron"] = {
            Any = {
                "Your title died with your city.",
                "Get off your ruined throne, Baron.",
                "Your lands are ash. So is your claim to them.",
                "Terenas gave out titles. Terenas is dead.",
                "You rule over rubble and call it a court.",
                "Lordaeron's nobles ran or died. You did neither and it made you worse.",
            },
            Races = {
                Human = { "Lordaeron's nobles had better heirs than you." },
            },
        },
        ["The Butcher"] = {
            Any = {
                "Lordaeron had enough butchers when Arthas came through.",
                "Your hooks and knives end here.",
                "Hang up your apron. Your shop's closed.",
                "You've been cutting up whatever wandered into the ruins.",
                "Your hooks are rusted and so is your arm.",
                "The city's had enough men like you.",
            },
        },
        ["Viktor the Vile"] = {
            Any = {
                "You picked over Lordaeron's bones, Viktor.",
                "The dead city is no place for a looter.",
                "Put down the loot, Viktor.",
                "Picking bones, Viktor? Yours are next.",
                "You rob the dead of a kingdom.",
                "Every grave you dug up in this city wants you to join it.",
            },
            Races = {
                Scourge = { "This was my city. You're a pest in it." },
            },
        },
        ["Witherfang"] = {
            Any = {
                "You've fed on Lordaeron's leftovers too long.",
                "A beast loose in a dead king's city.",
                "Your fangs are worn down to stumps.",
                "Old beast, old bones. Lie down.",
                "You hunt the rats in these ruins. I hunt you.",
                "The plague didn't take you. I will.",
            },
        },
    },
}

---------------------------------------------------------------------------
-- Raids
---------------------------------------------------------------------------

B["Molten Core"] = {
    Bosses = {
        ["Baron Geddon"] = {
            Any = {
                "Geddon. Ragnaros's walking bomb. He keeps you around to blow up.",
                "You set yourself off and call it power.",
                "A baron of fire, and the Firelord still won't let you near his throne.",
                "Throw your bombs, Geddon. Then go out like a spent fuse.",
                "Ragnaros has lieutenants he respects. You're not one of them.",
                "You'll explode one last time and nobody will notice.",
            },
            Classes = {
                SHAMAN = { "Fire and air, twisted together. I'll pull you apart." },
            },
        },
        ["Garr"] = {
            Any = {
                "Garr. A rock with a gang of smaller rocks.",
                "Your little friends do all the work, Garr.",
                "Ragnaros's least loved lieutenant.",
                "You lean on your firesworn because you can't stand alone.",
                "Lord of a pile of lava rock.",
                "I'll break your friends first, then you.",
            },
            Classes = {
                SHAMAN = { "You were rock once, Garr. Ragnaros burned it out of you." },
            },
        },
        ["Gehennas"] = {
            Any = {
                "Gehennas. A lord of flame who curses people because he can't hit them.",
                "Your curses are like you: weak and annoying.",
                "Ragnaros keeps you in the back, and he's right to.",
                "Rain fire on me, Gehennas. It's a warm day either way.",
                "Your hounds die first. Then you.",
                "A demon of flame, hiding behind his dogs.",
            },
        },
        ["Golemagg the Incinerator"] = {
            Any = {
                "Golemagg. A lump of rock with two dogs and no brain.",
                "Your hounds love you. That's the only thing anyone does.",
                "Incinerator. Burn all you like; you'll still crack.",
                "Ragnaros built you for size, not sense.",
                "Lava's your blood and stupidity's your soul.",
                "You'll fall, and your dogs will howl for days.",
            },
        },
        ["Lucifron"] = {
            Any = {
                "Lucifron. First of Ragnaros's lieutenants, and the first to fall.",
                "You curse people because you're scared they'll reach you.",
                "Your guards are braver than you.",
                "Doom, you cast. You're the one doomed here.",
                "The Firelord's first wall, made of paper.",
                "A demon of fire who can't stand a fair fight.",
            },
        },
        ["Magmadar"] = {
            Any = {
                "Magmadar. The Firelord's lapdog.",
                "A core hound the size of a house and the brains of a mouse.",
                "Fear me? I'm the one scaring you, dog.",
                "Spit lava, Magmadar. It's what dogs do.",
                "Ragnaros pats your head and sends you to die.",
                "Ragnaros feeds you scraps from his lava lake, and you wag your tail.",
            },
            Classes = {
                HUNTER = { "I've calmed angrier beasts than you." },
            },
        },
        ["Majordomo Executus"] = {
            Any = {
                "Executus. The Firelord's butler.",
                "You fetch your master like a servant fetching a cup.",
                "You'll beg Ragnaros to save you. He won't.",
                "Majordomo of a lava pit. Polish the floor.",
                "Ring the bell, Executus. Your master's guests have arrived.",
                "Ragnaros will burn you for failing. That's how much he loves you.",
            },
        },
        ["Ragnaros"] = {
            Any = {
                "Ragnaros. A god of fire, chained to a lake of lava by a dwarf.",
                "Thaurissan called you up. Now you're stuck under his mountain.",
                "Too soon? No, Firelord. Right on time.",
                "The titans banished you, and you never got over it.",
                "You've got a hammer and a temper. Neither's enough.",
                "Burn the mountain all you like. You'll be back in the pit by sunset.",
            },
            Alliance = { "Ironforge has wanted you gone since the day you woke." },
            Horde = { "Thrall's shamans say the fire weeps under you." },
            Races = {
                Dwarf = { "My kin died when you woke. I'm here to collect.", "The Dark Irons begged you into this world. I'll see you out of it." },
                Gnome = { "Every gnome alive has blown something up. Never anything this big." },
                Tauren = { "The Earth Mother's fire is warm. Yours only burns." },
            },
            Classes = {
                MAGE = { "My fire, your fire. Let's see whose burns hotter." },
                PRIEST = { "Even fire burns out." },
                SHAMAN = { "The elements answer to no tyrant. Not even you.", "Fire is a spirit, not a slave. You've forgotten that." },
                WARRIOR = { "Swing the hammer at me. I'll stay standing." },
            },
        },
        ["Shazzrah"] = {
            Any = {
                "Shazzrah. A fire spirit that blinks around like a nervous rabbit.",
                "You steal magic because you can't make your own.",
                "Teleport all you like. I'm faster.",
                "Ragnaros's cheapest trick.",
                "Shazzrah, stand still. You'll lose either way.",
                "Your curses are as quick as you are, and twice as useless.",
            },
            Classes = {
                MAGE = { "Your arcane magic is sloppy, Shazzrah." },
            },
        },
        ["Sulfuron Harbinger"] = {
            Any = {
                "Sulfuron. Ragnaros's herald, without a word worth hearing.",
                "You announce the Firelord because he won't speak to you.",
                "Herald of a god, and you can't even guard a door.",
                "Your priests heal you because you'd die without them.",
                "A herald of fire, out of breath.",
                "Shout your master's name, Sulfuron. It won't help.",
            },
        },
    },
}

B["Onyxia's Lair"] = {
    Bosses = {
        ["Onyxia"] = {
            Any = {
                "Onyxia. You hid in Stormwind's court wearing a lady's face. Very brave.",
                "Lady Prestor. Your disguise is off.",
                "Your brother hides in a spire and you hide in a swamp. Your family's full of cowards.",
                "Take a deep breath, Onyxia. It'll be your last.",
                "You lured whole kingdoms into a trap. Today you're the one trapped.",
                "Your whelps are the only ones who'll mourn you.",
            },
            Alliance = { "Your head goes over Stormwind's gate. Bolvar will want to see it." },
            Horde = { "Your head will hang over Orgrimmar's gate.", "Rexxar told us everything about you." },
            Races = {
                Human = { "Marshal Windsor gave his life to show us what you were." },
            },
            Classes = {
                ROGUE = { "A noble who's really a dragon. I've met worse liars. Not many." },
            },
        },
    },
}

B["Blackwing Lair"] = {
    Bosses = {
        ["Broodlord Lashlayer"] = {
            Any = {
                "Lashlayer. Nefarian gave you a hallway and a title, and you think that makes you a lord.",
                "You whip whelps for a living. Very noble work for a dragon.",
                "Broodlord of a brood that would eat you the moment you turned your back.",
                "You knock people down because you can't keep them down.",
                "Nefarian keeps you by the suppression room because you're expendable.",
                "Your master won't even look up when you fall.",
            },
        },
        ["Chromaggus"] = {
            Any = {
                "Chromaggus. Nefarian stitched you out of every flight's leftovers, and it shows.",
                "Two heads and not one of them wanted.",
                "Your master locks you in a cage between experiments. That's your life.",
                "Five kinds of breath, because you couldn't get one of them right.",
                "Every dragonflight in Azeroth would disown you.",
                "You're a failed recipe with teeth.",
            },
        },
        ["Ebonroc"] = {
            Any = {
                "Ebonroc. You heal off other people's shadows because you can't stand up on your own.",
                "A black drake who'll never grow into a dragon.",
                "Nefarian lines you up with your brothers like soldiers. Disposable ones.",
                "You hide in the shadows of your betters.",
                "Your wings are the only big thing about you.",
                "Ebonroc, you're the second of three, and nobody remembers the second.",
            },
        },
        ["Firemaw"] = {
            Any = {
                "Firemaw. One trick, and you never stop doing it.",
                "You breathe fire like a drunk breathes ale. Constantly, and badly.",
                "Nefarian's guard dog, with wings and bad breath.",
                "Your flames burn everyone around you. That's why you're alone.",
                "I've stood closer to forges than to you.",
                "Choke on your own smoke, Firemaw.",
            },
        },
        ["Flamegor"] = {
            Any = {
                "Flamegor. You throw a tantrum every time you get hurt.",
                "The last of Nefarian's three drakes, and the least of them.",
                "Your rage won't save you. It never has.",
                "You're Firemaw with a different face and a worse temper.",
                "Go into your frenzy, Flamegor. I've calmed down angrier things.",
                "Nefarian lined you up to slow us down. You won't even manage that.",
            },
        },
        ["Nefarian"] = {
            speakers = { "Lord Victor Nefarius" },
            Any = {
                "Nefarian. You play lord in a cape and hide behind your servants.",
                "Your sister's head already hangs over a city gate. Yours is next.",
                "Your chromatic flight is a pile of failed experiments, and so are you.",
                "Your father would be ashamed. You've been hiding in a mountain for years.",
                "The Dark Horde follows you because they're frightened, not loyal.",
                "Lord Victor Nefarius. A dragon who has to dress up to be taken seriously.",
            },
            Alliance = { "Your head belongs beside your sister's in Stormwind." },
            Horde = { "Orgrimmar has room for your head beside your sister's." },
            Races = {
                Dwarf = { "The Dark Irons served you and got nothing for it." },
                Human = { "Your sister ruled our court in secret. Your family ends today." },
                Orc = { "You used my people as slaves for your war. The Dark Horde ends with you." },
                Troll = { "The Smolderthorn served you. Now they're dead too." },
            },
            Classes = {
                DRUID = { "Force me into a cat. I'll still bite." },
                HUNTER = { "Break my bow, then. I'll still find a way." },
                MAGE = { "Turn my spells against me. I'll make new ones." },
                PALADIN = { "Bless yourself with my power, then. The Light knows its own." },
                PRIEST = { "Twist my healing all you like. I'll find more." },
                ROGUE = { "Pull me to you, dragon. Saves me the walk." },
                SHAMAN = { "Corrupt my totems. I carry the spirits with me." },
                WARLOCK = { "Turn my demons loose. I'll call more." },
                WARRIOR = { "Call out my class, Nefarian. I'll still be swinging." },
            },
        },
        ["Razorgore the Untamed"] = {
            Any = {
                "Razorgore. Untamed, they call you, and we'll be steering you with an orb.",
                "You guard eggs. That's all Nefarian thinks you're good for.",
                "Nefarian's nanny with teeth.",
                "We'll smash every egg in the room, and you'll watch.",
                "A dragon so stupid a little orb can drive him like a cart.",
                "Your brood falls before it's even hatched.",
            },
        },
        ["Vaelastrasz the Corrupt"] = {
            Any = {
                "Vaelastrasz. Nefarian broke you and chained you to his front door.",
                "A red dragon, wearing black chains. Alexstrasza would weep.",
                "You were the Dragonqueen's consort once. Look at you now.",
                "The corruption burns, doesn't it? Fight it.",
                "You were great once, Vael. You're a sad shell now.",
                "Nefarian's prisoner, and his greatest insult to the reds.",
            },
        },
    },
}

B["Zul'Gurub"] = {
    Bosses = {
        ["Bloodlord Mandokir"] = {
            Any = {
                "Mandokir. You sit on a raptor because you'd lose on foot.",
                "Bloodlord. A title you gave yourself.",
                "Ohgan's braver than you, and he's a raptor.",
                "You execute people who look at you funny. Coward.",
                "Hakkar's executioner, and you can't even guard your own city.",
                "Get off your raptor and fight me, Mandokir.",
            },
            Races = {
                Troll = { "Raptor riding is a Darkspear skill too." },
            },
            Classes = {
                HUNTER = { "Nice raptor. Mine's tougher." },
            },
        },
        ["Gahz'ranka"] = {
            Any = {
                "Gahz'ranka. The Gurubashi's god of the deep, called up with fishing bait.",
                "You come up for a mudskunk lure. That's how hungry gods get.",
                "A big fish in a small pond, Gahz'ranka.",
                "Your scales will make a fine pair of boots.",
                "The trolls pray to you. I'll fry you.",
                "Swim back into the deep, if you can.",
            },
            Races = {
                Troll = { "The Gurubashi fed you. I'll feed you steel." },
            },
        },
        ["Gri'lek"] = {
            Any = {
                "Gri'lek. You swell up when you're angry, and you're still small.",
                "Of the Iron Blood? I'll see what colour it really is.",
                "You chase one victim at a time because you can't count higher.",
                "The Edge of Madness suits you.",
                "Grow all you like, Gri'lek. You won't grow a brain.",
                "Hakkar trusts you with the madness. He doesn't trust you with anything else.",
            },
            Races = {
                Troll = { "The Gurubashi summoned you. The Darkspear will send you back." },
            },
        },
        ["Hakkar"] = {
            Any = {
                "Hakkar. The Soulflayer, and you need a troll tribe to fetch you supper.",
                "The Gurubashi threw you out once, and they were a bunch of fools.",
                "Blood god? You're a big snake with a drinking problem.",
                "Your priests died to bring you back. They were cheated.",
                "Drink my blood, Hakkar. You'll find it disagrees with you.",
                "You were banished once. This time you won't come back.",
            },
            Races = {
                Troll = { "The loa you enslaved are free today, Hakkar.", "My people fled your empire. Now I walk into it.", "Vol'jin's trolls never bowed to you." },
            },
            Classes = {
                PRIEST = { "Your blood rites end with your blood." },
                SHAMAN = { "The spirits want you gone more than I do." },
                WARLOCK = { "Even I won't deal with something like you." },
            },
        },
        ["Hazza'rah"] = {
            Any = {
                "Hazza'rah. You put people to sleep because you'd lose to them awake.",
                "The Dreamweaver, spinning cheap illusions.",
                "Your illusions fall apart at the first touch, like you will.",
                "A troll mystic, mad in the corner of a mad city.",
                "Your dreams are dull, Hazza'rah.",
                "Wake up, troll. It's over.",
            },
        },
        ["High Priest Thekal"] = {
            Any = {
                "Thekal. A tiger priest who keeps getting back up to lose again.",
                "Your servants keep raising you. They must be tired.",
                "Shirvallah chose you, and you sold her to Hakkar.",
                "You turn into a tiger when you're losing. That's a lot of tiger.",
                "The Zandalar are coming for your loa, Thekal.",
                "Hakkar's tiger, with a leash round its neck.",
            },
        },
        ["High Priest Venoxis"] = {
            Any = {
                "Venoxis. You sold Hethiss's power to the Soulflayer for a seat at his table.",
                "You turn into a snake because it suits you.",
                "Your loa is ashamed of you.",
                "Your poison's as weak as your faith, Venoxis.",
                "A priest who betrayed his own god.",
                "Hakkar's first servant will be his first loss.",
            },
        },
        ["High Priestess Arlokk"] = {
            Any = {
                "Arlokk. You hide in the shadows like a frightened cat.",
                "Bethekk chose you, and you sold her to the blood god.",
                "Your panthers fight better than you do.",
                "Come out of the dark, Arlokk. I can hear your purring.",
                "A priestess who prays to a god who'd eat her.",
                "Your shadows won't keep you safe. Nothing will.",
            },
        },
        ["High Priestess Jeklik"] = {
            Any = {
                "Jeklik. You hang from the ceiling like a bat, because you are one.",
                "Hir'eek's priestess, serving the Soulflayer. Some betrayal.",
                "You screech to frighten people. I'm not frightened.",
                "Your bats are as blind as your faith.",
                "Come down, Jeklik. The ground's waiting for you.",
                "A bat priestess, kneeling to a snake.",
            },
        },
        ["High Priestess Mar'li"] = {
            Any = {
                "Mar'li. A spider priestess spinning lies for Hakkar.",
                "Shadra gave you her strength, and you sold it.",
                "Your spiderlings hatch to die. Fitting.",
                "You turn into a spider because it's who you are.",
                "Your web's torn, Mar'li.",
                "A priestess who traded her god for a taste of blood.",
            },
        },
        ["Jin'do the Hexxer"] = {
            Any = {
                "Jin'do. Hakkar's hexer, and his biggest fool.",
                "You curse people because you'd lose a fair fight.",
                "Your totems fall first, and then you.",
                "The Hexxer. A title for a coward.",
                "You brought the Soulflayer back. You'll answer for it.",
                "Your hexes are weaker than your chin, Jin'do.",
            },
            Races = {
                Troll = { "A witch doctor of the Gurubashi. My grandmother would laugh at your curses." },
            },
        },
        ["Renataki"] = {
            Any = {
                "Renataki. You vanish when you're scared, so you're always vanishing.",
                "You hide, then stab. A coward's way.",
                "Of the Thousand Blades. And not one of them sharp.",
                "Come out of hiding, Renataki.",
                "An assassin who can't kill.",
                "The Edge of Madness has a better fighter than you somewhere.",
            },
            Classes = {
                ROGUE = { "I know a disappearing trick or two myself." },
            },
        },
        ["Wushoolay"] = {
            Any = {
                "Wushoolay. A storm witch who thinks she's thunder.",
                "Your lightning's weak, Wushoolay.",
                "The Edge of Madness, and you're lost in it.",
                "Your storms are drizzle.",
                "You make noise, Wushoolay. That's all.",
                "A witch who betrayed the spirits she calls.",
            },
            Classes = {
                SHAMAN = { "The storm doesn't belong to you, Wushoolay." },
            },
        },
    },
}

B["Ruins of Ahn'Qiraj"] = {
    Bosses = {
        ["Ayamiss the Hunter"] = {
            Any = {
                "Ayamiss. A hunter who's never once had to fight anything that bites back.",
                "You fly above the fight because you're afraid to land.",
                "You feed your larva on prisoners. Lovely parenting.",
                "Come down from your perch, Ayamiss.",
                "The Qiraji's hunter, and now you're the hunted.",
                "Your wings are the only thing keeping you alive.",
            },
            Classes = {
                HUNTER = { "I've tracked game across all of Kalimdor. A big wasp isn't hard." },
            },
        },
        ["Buru the Gorger"] = {
            Any = {
                "Buru. A great bloated beetle with a bad appetite.",
                "Gorger isn't a title, Buru. It's a habit.",
                "You chase one person around a room because you can't think of anything else.",
                "Your shell's cracking, and your eggs will finish the job.",
                "The Qiraji keep you around for your stomach.",
                "You've eaten everything here except your own pride.",
            },
        },
        ["General Rajaxx"] = {
            speakers = { "Lieutenant General Andorov" },
            Any = {
                "Rajaxx. You killed Valstann Staghelm a thousand years ago. The druids haven't forgotten.",
                "General of an army of bugs.",
                "You send wave after wave, and they all die. What a general.",
                "The night elves have waited a thousand years for this.",
                "Andorov's here, Rajaxx. He's been looking forward to this.",
                "A general who hides behind his soldiers.",
            },
            Races = {
                NightElf = { "You killed Valstann Staghelm in front of my people. I've come to pay you back." },
            },
        },
        ["Kurinnaxx"] = {
            Any = {
                "Kurinnaxx. The first thing at the gate, because you're the easiest to lose.",
                "A great scorpion in the sand, guarding nothing.",
                "Your sand traps are pathetic.",
                "Ahn'Qiraj sends you out first. That tells me what they think of you.",
                "Crawl back under the sand, Kurinnaxx.",
                "The Qiraji's doormat.",
            },
        },
        ["Moam"] = {
            Any = {
                "Moam. You feed on magic because you can't fight with your own.",
                "You turn to stone when you're losing, and you're always losing.",
                "A giant of stone with a hungry belly.",
                "Your mana fiends fall first. Then you.",
                "Moam, you're slow and you're big. That's all.",
                "Wake up, Moam. You'll be asleep forever soon.",
            },
            Classes = {
                MAGE = { "Drink my mana, then. Choke on it." },
                PRIEST = { "My mana's tied to my faith. You can't digest that." },
            },
        },
        ["Ossirian the Unscarred"] = {
            Any = {
                "Ossirian. Unscarred? Not for long.",
                "You hide behind crystals because you know what they do to you.",
                "The Qiraji's champion, and their last hope in the Ruins.",
                "Your skin's tough. My blade's tougher.",
                "You've never lost a fight. Today's the day.",
                "A champion with no army left.",
            },
        },
    },
}

B["Temple of Ahn'Qiraj"] = {
    aliases = { "Ahn'Qiraj Temple", "Ahn'Qiraj" },
    Bosses = {
        ["Battleguard Sartura"] = {
            Any = {
                "Sartura. You spin like a child's top because standing still scares you.",
                "Battleguard of a temple full of bugs. Must be a proud day.",
                "Your royal guards fall first, and you'll be dizzy by the end.",
                "Whirl all you like, Sartura. I've seen better dancers in Booty Bay.",
                "You guard the twins' road. Badly.",
                "A Qiraji warrior who can't make up her mind which way to face.",
            },
        },
        ["C'Thun"] = {
            speakers = { "Eye of C'Thun" },
            Any = {
                "C'Thun. A great eye in the sand, and the titans locked you in a cellar.",
                "You whisper to people because you're too weak to touch them.",
                "An Old God, chained beneath a hive of bugs. Still chained.",
                "Your Qiraji die for you, and you've never even thanked them.",
                "My friends won't abandon me. Yours are dead.",
                "The titans caged you once. We'll finish what they started.",
            },
            Races = {
                NightElf = { "Our people sealed you behind a wall. We should have finished you then." },
                Tauren = { "The Earth Mother didn't make you. You don't belong in her world." },
            },
            Classes = {
                MAGE = { "Every book I read said never come here. Here I am." },
                PRIEST = { "Your whispers are the ugliest prayers I've ever heard." },
            },
        },
        ["Emperor Vek'lor"] = {
            speakers = { "Emperor Vek'nilash" },
            Any = {
                "Vek'lor. Half an emperor, and the weaker half.",
                "You and your brother, ruling a hive like two kings of a sandcastle.",
                "You teleport because you can't stand your ground.",
                "Your brother does the hitting. You just cast and hide.",
                "Emperor of bugs, servant of an eye.",
                "You'll fall with your brother. Together, the way you like it.",
            },
            Races = {
                NightElf = { "The Scarab Wall held you for a thousand years. I'm finishing what it started." },
            },
        },
        ["Fankriss the Unyielding"] = {
            Any = {
                "Fankriss. A great worm who thinks being stubborn makes him strong.",
                "Your spawn hatch to die. That's all your hive is good for.",
                "Unyielding? You'll yield.",
                "A worm with a bite. That's all you are.",
                "You burrow in the dark because the light would show how ugly you are.",
                "C'Thun's tunnel digger, and not even a good one.",
            },
        },
        ["Lord Kri"] = {
            Any = {
                "Kri. A bug lord who squabbles with his siblings.",
                "You and your family, sharing one brain between three.",
                "Your poison smells worse than your breath.",
                "A lord of a bug court, about to lose his crown.",
                "Kri, you'll be the first of your family to fall.",
                "The weakest of the three, and you know it.",
            },
        },
        ["Ouro"] = {
            Any = {
                "Ouro. A sandworm who dives under the sand whenever it gets hard.",
                "You hide under the ground like a frightened mole.",
                "A big worm with a big mouth and nothing in it.",
                "Come out, Ouro. The sun's waiting.",
                "Your sand's thin, worm.",
                "Even your scarabs are braver than you.",
            },
        },
        ["Princess Huhuran"] = {
            Any = {
                "Huhuran. A wasp princess with a bad temper.",
                "Your sting's weak, princess.",
                "A princess with no kingdom but a hive.",
                "You'll go into a frenzy, and you'll still fall.",
                "Your venom stings, princess. So does a nettle.",
                "The prettiest wasp in the hive, and still a wasp.",
            },
            Races = {
                NightElf = { "The silithid killed our people at the Wall. You'll pay for that." },
            },
        },
        ["Princess Yauj"] = {
            Any = {
                "Yauj. A bug princess who heals her family because she's useless at anything else.",
                "Your heals are weak, princess.",
                "A princess in a hive, in charge of nothing.",
                "Yauj, your siblings won't save you.",
                "You fear us, princess. I can see it.",
                "A bug with a crown and nothing under it.",
            },
        },
        ["The Prophet Skeram"] = {
            Any = {
                "Skeram. You make copies of yourself because one Skeram wasn't enough fool.",
                "Your prophecies are lies, prophet.",
                "C'Thun's mouthpiece, and nothing he says is worth hearing.",
                "Which one's real, Skeram? It doesn't matter. They all fall.",
                "Your mind tricks won't work on me.",
                "A prophet who never once saw this coming.",
            },
        },
        ["Vem"] = {
            Any = {
                "Vem. The biggest of the three, and the dumbest.",
                "Your family's dying around you, Vem.",
                "You charge into things because you can't think around them.",
                "A bug lord with a thick skull.",
                "Vem, your sister's healing won't save you.",
                "The brawn of the bug court. That's not a compliment.",
            },
        },
        ["Viscidus"] = {
            Any = {
                "Viscidus. A great blob of poison, and we've brought the cold.",
                "You'll freeze, and then you'll shatter.",
                "A slime in a temple. Very grand.",
                "You're goo, Viscidus. Ugly goo.",
                "Your poison's nothing a priest can't cleanse.",
                "Split apart all you like. We'll mop up the pieces.",
            },
            Classes = {
                MAGE = { "Cold, then crack. Simple." },
            },
        },
    },
}

B["Naxxramas"] = {
    Bosses = {
        ["Anub'Rekhan"] = {
            Any = {
                "Anub'Rekhan. You were a king of the nerubians once. Now you're a doorman.",
                "The Scourge crushed your people, and you guard their necropolis.",
                "A spider king, kneeling to a lich.",
                "Your swarm dies first, Anub'Rekhan.",
                "You lost your kingdom and kept the crown. Pathetic.",
                "Kel'Thuzad put you at the front door because you're the most expendable.",
            },
        },
        ["Gluth"] = {
            Any = {
                "Gluth. A plague dog who eats zombies. Disgusting.",
                "You eat your own side. Even the Scourge can't stand you.",
                "A walking stomach with teeth.",
                "Kel'Thuzad's pet, fed on leftovers.",
                "You decimate your own allies. Good, it saves me the trouble.",
                "Here, boy. Your supper's run out.",
            },
        },
        ["Gothik the Harvester"] = {
            Any = {
                "Gothik. You raise the dead because the living never liked you.",
                "A harvester of corpses, hiding behind a gate.",
                "Your soldiers rise, and they fall again.",
                "You send the dead to do your work. Coward.",
                "Kel'Thuzad's gardener of graves.",
                "Come down off your balcony, Gothik.",
            },
        },
        ["Grand Widow Faerlina"] = {
            Any = {
                "Faerlina. A widow whose worshippers die for her and she smiles about it.",
                "You preach for the Cult of the Damned. Every word's a lie.",
                "Your followers sacrifice themselves to calm you down. Pathetic.",
                "A widow in a city of corpses. Nobody's surprised.",
                "Kel'Thuzad's priestess, poisoning her own congregation.",
                "Your faith's as dead as your followers.",
            },
            Classes = {
                PRIEST = { "Your faith is in a lich. Pathetic." },
            },
        },
        ["Grobbulus"] = {
            Any = {
                "Grobbulus. A walking plague in a bag of stitches.",
                "You spill your slime everywhere. Even the Scourge thinks you're filthy.",
                "Kel'Thuzad made you to poison villages. You couldn't poison a rat.",
                "Your mutating injections are nothing a priest can't fix.",
                "A sack of rotten meat and bad ideas.",
                "Your stitches are coming loose, Grobbulus.",
            },
        },
        ["Heigan the Unclean"] = {
            Any = {
                "Heigan. You make people dance because you can't touch them.",
                "The Unclean. You smell like your name.",
                "A plague-bringer who hides behind his own trap.",
                "Your eruptions are slow, Heigan.",
                "Kel'Thuzad's dance master. Some title.",
                "I'll dance on your grave, Heigan.",
            },
        },
        ["Highlord Mograine"] = {
            Any = {
                "Alexandros Mograine. The Ashbringer, raised to serve the thing he fought.",
                "Your own son murdered you, and the Scourge raised you to fight his battles.",
                "You were the Light's greatest champion. Look at you now.",
                "The Ashbringer is gone. You're just its ghost.",
                "Renault stabbed you in the back. Now you guard the house of the thing that rewarded him.",
                "Lay down your blade, Highlord. The Light remembers who you were.",
            },
            Classes = {
                PALADIN = { "You were the greatest paladin of your day. I'll set you free." },
            },
        },
        ["Instructor Razuvious"] = {
            Any = {
                "Razuvious. A drill sergeant teaching death knights to die.",
                "Your students are better than you, and they're mind-controlled.",
                "You shout at your understudies because nobody else listens.",
                "An instructor with nothing left to teach.",
                "Your class is over, Razuvious.",
                "Kel'Thuzad's teacher, and he's still bad at his job.",
            },
            Classes = {
                WARRIOR = { "Teach me, instructor. I'm listening." },
            },
        },
        ["Kel'Thuzad"] = {
            Any = {
                "Kel'Thuzad. You threw away the Kirin Tor for a cold voice in your head.",
                "You were a mage of Dalaran once. Now you're a bag of bones on a floating rock.",
                "Arthas killed you, and you thanked him for it.",
                "You founded the Cult of the Damned. Every one of them died for nothing.",
                "Your necropolis is falling, lich.",
                "Antonidas would spit on you, if he were still alive. You saw to that.",
            },
            Alliance = { "Lordaeron's survivors sent me with a message." },
            Horde = { "The Dark Lady wants you dead more than anyone." },
            Races = {
                Human = { "My family died of your plague. Every one of them." },
                Scourge = { "I served your plague once. Now I'm here to end it.", "You made me what I am. I'm here to show you what that is." },
            },
            Classes = {
                MAGE = { "You shamed every mage who ever studied in Dalaran." },
                PALADIN = { "The Light has waited a long time for you." },
                PRIEST = { "Lie down, lich. It's long past time." },
            },
        },
        ["Lady Blaumeux"] = {
            Any = {
                "Blaumeux. A lady of the Scourge, riding a dead horse.",
                "Your void zones are slow, lady.",
                "A horseman of the apocalypse who can't keep up with her horse.",
                "You serve Kel'Thuzad like a good little knight.",
                "Your shadow bolts are as weak as your heart.",
                "Lady of nothing, Blaumeux.",
            },
        },
        ["Loatheb"] = {
            Any = {
                "Loatheb. A great mushroom of plague. Lovely.",
                "You stop people healing because you know they'd beat you otherwise.",
                "A fungus with ideas above its station.",
                "Your spores make me stronger, Loatheb.",
                "Kel'Thuzad's mould, growing in a corner.",
                "Rot in your corner, Loatheb.",
            },
        },
        ["Maexxna"] = {
            Any = {
                "Maexxna. A giant spider, wrapping people because she can't fight them.",
                "Your webs are weak, Maexxna.",
                "A spider in a necropolis. Very grand.",
                "Your spiderlings die first.",
                "Kel'Thuzad's pet, spinning in the dark.",
                "Your poison's nothing a healer can't fix.",
            },
        },
        ["Noth the Plaguebringer"] = {
            Any = {
                "Noth. You were a mage once, and now you're a plague in a robe.",
                "You blink away when it gets hard. Coward.",
                "Your curses are weak, Noth.",
                "Kel'Thuzad's apprentice, still a disappointment.",
                "You bring plague, and I bring an end to it.",
                "Your skeletons fall first, then you.",
            },
            Races = {
                Human = { "Your plague killed Lordaeron's farms." },
            },
        },
        ["Patchwerk"] = {
            Any = {
                "Patchwerk. Kel'Thuzad's favourite toy, and he's sewn together from leftovers.",
                "You want to play? I'll play.",
                "A great pile of stitches and meat.",
                "You hit hard and think slow.",
                "Kel'Thuzad sewed you together for war, and you can't even dodge.",
                "Kel'Thuzad's avatar of war. He must not think much of war.",
            },
        },
        ["Sapphiron"] = {
            Any = {
                "Sapphiron. A dead dragon, raised to guard a floating tomb.",
                "Your ice is cold, and so are you.",
                "You were a great dragon once. Now you're bones.",
                "Kel'Thuzad's pet, chained to a necropolis.",
                "Your frost breath can't stop me.",
                "A dragon with no flight left to fly with.",
            },
        },
        ["Sir Zeliek"] = {
            Any = {
                "Zeliek. A paladin who fell and kept his armor.",
                "You still pray to the Light, Zeliek. It won't answer.",
                "A knight of the Light, riding for the Scourge.",
                "Your holy wrath is borrowed.",
                "Zeliek, you remember who you were. That's your curse.",
                "Lay down your hammer, Zeliek.",
            },
        },
        ["Thaddius"] = {
            speakers = { "Stalagg", "Feugen" },
            Any = {
                "Thaddius. Stitched together from corpses, powered by lightning.",
                "Your parts don't match, and neither does your strength.",
                "Feugen and Stalagg kept you alive. They're dead now.",
                "A walking spark with a borrowed heart, Thaddius.",
                "You were sewn from people who never asked to be part of you.",
                "Kel'Thuzad's experiment, and his worst one.",
            },
        },
        ["Thane Korth'azz"] = {
            Any = {
                "Korth'azz. A dwarf thane, riding for the Scourge.",
                "Your meteor hits hard. You don't.",
                "A dwarf who forgot his mountain.",
                "Your clan would spit on you.",
                "Korth'azz, the thanes of Ironforge are ashamed of you.",
                "Lay down your axe, thane.",
            },
            Races = {
                Dwarf = { "A thane of Ironforge in the Scourge's armor. Let me bring you home." },
            },
        },
    },
}
---------------------------------------------------------------------------
-- Your own taunts for any boss: by race and by class
---------------------------------------------------------------------------

Data.BossLoreShared = {
    Races = {
        Human = {
            "Stormwind didn't raise me to back down from the likes of you, {boss}.",
            "I've buried friends to get this far. You're the last name on the list.",
            "For Stormwind, and for everyone who didn't come home.",
            "The Light and good steel. That's all a human needs against you.",
            "Bolvar keeps the throne. I keep the roads clear. You're on the road.",
            "My grandfather fought orcs at the Dark Portal. I can manage you.",
        },
        Dwarf = {
            "I've dug through harder rock than you, {boss}.",
            "Magni's halls have heard worse threats than yours.",
            "Ironforge stands. You won't.",
            "My beard's older than your reputation.",
            "I'll drink to your memory tonight. Not much of one, mind.",
            "The mountain made me. It'll outlast you.",
        },
        NightElf = {
            "My people have watched ten thousand years of things like you come and go.",
            "Elune's light finds you even down here, {boss}.",
            "Ashenvale's sentinels have seen worse than you.",
            "You're young, {boss}. It shows.",
            "The forest remembers everyone who wronged it.",
            "Tyrande would want this done quietly. I'm not that patient.",
        },
        Gnome = {
            "I'm small, {boss}. So is the pebble that brings down a cave.",
            "I've run the numbers on this fight. You lose.",
            "Gnomeregan taught me never to trust a big talker.",
            "I've built things scarier than you. Some of them even worked.",
            "Mekkatorque told us to keep our heads. I'll keep mine and take yours.",
            "Height isn't everything. Ask the troggs.",
        },
        Orc = {
            "Lok'tar, {boss}. Come and die well.",
            "Thrall taught us honor. I'll show you some, then I'll kill you.",
            "My people broke the demons' chains. You're nothing.",
            "Blood and thunder, {boss}. Here it comes.",
            "Orgrimmar didn't send me to talk.",
            "I've fought in worse places than this, against worse things than you.",
        },
        Scourge = {
            "I've already died once, {boss}. It didn't take.",
            "The Dark Lady sends her greetings. Cold ones.",
            "I have no heartbeat for you to scare.",
            "Death and I know each other well. You'll meet soon.",
            "I walked out of the grave. I can walk out of here.",
            "The Forsaken don't forgive, and we don't forget.",
        },
        Tauren = {
            "The Earth Mother sees you, {boss}. She isn't pleased.",
            "I've stood against centaur, harpy and quilboar. You're next in line.",
            "Cairne taught me patience. Mine just ran out.",
            "My hooves have trampled bigger things than you.",
            "I've met kodo with more sense than you, {boss}.",
            "I'll tell this story by the fires of Thunder Bluff.",
        },
        Troll = {
            "The loa are watching, {boss}. They want a good show.",
            "The Darkspear never bowed to anyone. Not starting today.",
            "Vol'jin would laugh at you. So will I.",
            "I can hear the spirits laughing at you.",
            "The Echo Isles were harder than this place.",
            "My people have outlived empires bigger than yours.",
        },
        Skyborne = {
            "The winds carried me here to see you fall, {boss}.",
            "I came down from the sky for this. Don't waste my trip.",
            "The isle's storms were louder than you.",
            "Up high you learn that every big thing falls.",
            "The wind doesn't care how big you are.",
            "I've flown through worse weather than your temper.",
        },
    },
    Classes = {
        WARRIOR = {
            "Come close, {boss}. I'd rather not shout.",
            "I've got a shield, a sword and all day.",
            "Face me first. The others can wait their turn.",
            "Big swings, slow feet. I've seen your kind.",
            "I'll be the last thing standing between you and them.",
        },
        PALADIN = {
            "The Light sees you, {boss}, and it isn't impressed.",
            "I'll heal through anything you throw.",
            "My vows say mercy first. You're past that.",
            "Stand in the Light with me. It won't last long for you.",
            "Every blow you land, I'll answer with two.",
        },
        HUNTER = {
            "I've tracked you all the way down here.",
            "My pet's hungry, {boss}.",
            "I don't miss. Stand still anyway.",
            "I've hunted bigger. Not by much.",
            "Keep talking. I'm lining up the shot.",
        },
        ROGUE = {
            "You'll never see me coming. Except now, I suppose.",
            "I've been in your shadow for an hour, {boss}.",
            "Talk all you like. I'm already behind you.",
            "Your pockets look heavy.",
            "Every throne has a back door.",
        },
        PRIEST = {
            "I'll keep them standing longer than you can.",
            "Your voice doesn't scare anyone I'm healing.",
            "I'll say a prayer for you after. A short one.",
            "I've seen what's past death. You don't scare me.",
            "Pray, {boss}. It's your last chance.",
        },
        SHAMAN = {
            "The spirits told me you'd be loud.",
            "Earth, fire, water, air. All four against you, {boss}.",
            "The elements won't take your side today.",
            "I hear the storm coming. It's for you.",
            "My ancestors are watching. Better give them a show.",
        },
        MAGE = {
            "I've read about you, {boss}. The books were kinder.",
            "One more speech and I'll set it on fire.",
            "I can freeze that grin on your face.",
            "Years of study for this moment. Make it count.",
            "Stand there and talk. Every word buys me another spell.",
        },
        WARLOCK = {
            "My demons have met worse than you.",
            "I've made deals with darker things than you, {boss}.",
            "Your soul looks like it'd fit in a shard.",
            "Keep speaking. My curse needs a moment.",
            "There's nothing you can threaten me with that I haven't already signed.",
        },
        DRUID = {
            "The wild has outlived things like you before.",
            "I'll grow over your bones, {boss}.",
            "Bear, cat or tree. Pick the one that beats you.",
            "Nature's patient. I'm not.",
            "The Circle wouldn't let you keep this place. Neither will I.",
        },
    },
}

-- An instance's other names: the dungeon's own aliases (dungeons/Classic.lua, Forever.lua)
for key, entry in pairs(B) do
    local dungeon = Data.Dungeons and Data.Dungeons[key]
    if type(dungeon) == "table" and type(dungeon.aliases) == "table" then
        entry.aliases = entry.aliases or {}
        for _, alias in ipairs(dungeon.aliases) do entry.aliases[#entry.aliases + 1] = alias end
    end
end
