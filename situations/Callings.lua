--[[
    Monologue Data Module: your race and class together (a calling)
    PURE DATA TABLE. Loaded after situations/Tongues.lua. Follow docs/VOICE_GUIDE.md.

    The class files and situations/ContextClasses.lua must suit every race of a class, so
    they never name a homeland, people or faith. This file is where that lore lives: a Dwarf
    paladin of the Silver Hand, a Darkspear shaman and the loa, a Forsaken priest of the
    Shadow, an Orc warlock who keeps quiet about the Shadow Council.

      Callings [raceFile] [CLASS] = {
        Combat, Kill, LowHP, Idle   mixed into the class layer (Engine:PickLayeredPool)
        BattleCry                   about a third of manual battle cries (Engine:BattleCry)
        Home, Wilds, Town, City, Inn, Morning, Day, Evening, Night, Forest, ...
                                    a share of that place or time turn (Engine:ContextVoices);
                                    Home is said only in the race's homeland
        Alliance / Horde            for a faction-choice race (Skyborne): a subtable whose
                                    pools win over the pair's own
      }

    A pair that isn't listed keeps its class's shared lines, with nothing added. Write in
    plain English: the race accent is added by the translator. WoW Forever canon only:
    Classic Azeroth and Forever's own additions. Nothing from Outland, Northrend or later.
    Thrall, Cairne, Magni, Tyrande, Sylvanas, Vol'jin and Mekkatorque lead; Bolvar is regent
    in Stormwind; Dalaran lies in ruins under its dome; Malfurion sleeps in the Dream.
--]]

local Data = MonologueEngine.Data

Data.Callings = {
    ---------------------------------------------------------------------------
    Human = {
        WARRIOR = {
            Combat = {
                "Stormwind steel. Let's see what yours is made of.",
                "My grandfather held the line against the Horde. So can I.",
                "Shields up, like the old footmen.",
            },
            Kill = {
                "Westfall could use a few more like me.",
                "That's one less for the Stormwind Guard to worry about.",
            },
            LowHP = {
                "Lordaeron's veterans took worse. Keep going.",
                "Still on my feet. Stormwind breeds them stubborn.",
            },
            Idle = {
                "The Guard's spread thin since the king went missing.",
                "Redridge still needs swords. Everywhere does.",
                "My first blade came from the smith in Goldshire.",
            },
            BattleCry = {
                "For Stormwind and the Guard!",
                "Hold the line, for the kingdom!",
                "For Lordaeron and Stormwind both!",
            },
            Home = {
                "Elwynn. Worth every scar.",
                "The Valley of Heroes. I still look up every time.",
            },
        },
        PALADIN = {
            Combat = {
                "Uther would have offered you mercy. I'm offering it once.",
                "The Silver Hand still stands. Let me show you.",
                "Northshire taught me patience. Not much of it.",
            },
            Kill = {
                "Go to your rest. The Light will judge you.",
                "Uther's order is still standing. You aren't.",
            },
            LowHP = {
                "Uther took worse than this.",
                "The Light carried Lordaeron's knights. It'll carry me.",
            },
            Idle = {
                "I made my vows in the Cathedral of Light.",
                "Uther's tomb is still out in the Plaguelands. Someday I'll visit it.",
                "The Silver Hand is fewer than it was. Not done, though.",
            },
            BattleCry = {
                "For the Silver Hand!",
                "Uther, guide my hammer!",
                "By the Light, and for Stormwind!",
            },
            Home = {
                "The Cathedral bells. I'd know them anywhere.",
                "Northshire Abbey. Where it all started.",
            },
        },
        PRIEST = {
            Combat = {
                "The Archbishop prays for sinners. I'm less patient.",
                "Light of the Cathedral, stand with me.",
            },
            Kill = {
                "May the Light judge you kindly.",
                "Rest. I'll say a word for you in Stormwind.",
            },
            LowHP = {
                "Benedictus would scold me for this.",
                "The Light tested Lordaeron harder. Hold.",
            },
            Idle = {
                "Archbishop Benedictus gave a fine sermon last week.",
                "I lit a candle at the Cathedral before I left.",
                "Northshire's monks taught me to listen before I preach.",
            },
            BattleCry = {
                "The Light of Stormwind!",
                "Holy Light, hear me!",
            },
            Home = {
                "The Cathedral Square. Always busy, always peaceful.",
                "Home, and the Light feels closer here.",
            },
        },
        MAGE = {
            Combat = {
                "I didn't study in the Mage Quarter for nothing.",
                "Dalaran fell. I didn't.",
                "The Kirin Tor taught us to finish what we start.",
            },
            Kill = {
                "A lesson from the old Dalaran school.",
                "Antonidas would have done it faster. Still counts.",
            },
            LowHP = {
                "Dalaran survived worse. Barely.",
                "Steady. Ward first, then pride.",
            },
            Idle = {
                "Dalaran's still under that violet dome. I wonder what they're doing in there.",
                "The Mage Quarter smells of ink and burnt cloth. I miss it.",
                "Half my old classmates are in Stormwind now. The other half are gone.",
            },
            BattleCry = {
                "For the Kirin Tor!",
                "For Dalaran!",
            },
            Home = {
                "The Mage Quarter. Finally, somewhere quiet to read.",
                "Back in Stormwind. The tower in the Mage Quarter looks well.",
            },
        },
        ROGUE = {
            Combat = {
                "SI:7 doesn't knock.",
                "Old Town taught me where to put a knife.",
                "Nothing personal. The Crown pays well.",
            },
            Kill = {
                "Another file closed for SI:7.",
                "Shaw would call that tidy.",
            },
            LowHP = {
                "Should have checked the rooftops. Lesson learned.",
                "Bleeding, not caught. There's a difference.",
            },
            Idle = {
                "The Defias are still out in Westfall. Someone should do something.",
                "Ravenholdt sent a letter. I haven't opened it.",
                "Old Town's quiet tonight. Too quiet.",
            },
            BattleCry = {
                "For the Crown!",
                "Out of the shadows!",
            },
            Home = {
                "Old Town. Everyone here owes somebody something.",
                "Stormwind's alleys. I know every one.",
            },
        },
        WARLOCK = {
            Combat = {
                "The Slaughtered Lamb sends its regards.",
                "Don't tell the city guard about this part.",
            },
            Kill = {
                "Better you than me. That's the rule.",
                "The guard never asks where the bodies go.",
            },
            LowHP = {
                "A small price. I've paid worse in that cellar.",
                "My demon's slacking. We'll talk later.",
            },
            Idle = {
                "The Slaughtered Lamb's cellar is warmer than the Cathedral, I'll say that.",
                "Gul'dan's people did this to the orcs. I'm more careful.",
                "The priests give me looks. Let them.",
            },
            BattleCry = {
                "Shadow and flame!",
                "Burn, in the Lamb's name!",
            },
            Home = {
                "Stormwind. Smile at the guards, keep walking.",
                "Down the stairs at the Lamb. Home, in a way.",
            },
        },
    },

    ---------------------------------------------------------------------------
    Dwarf = {
        WARRIOR = {
            Combat = {
                "My clan held the gates against the Dark Irons. You're nothing.",
                "Ironforge steel. Come and test it.",
                "Shield up, beard out. Same as always.",
            },
            Kill = {
                "Down, like a Dark Iron at the gate.",
                "Another one for the songs at the Stonefire.",
            },
            LowHP = {
                "The mountain doesn't bend. Neither do I.",
                "A Bronzebeard bleeds and keeps swinging.",
            },
            Idle = {
                "My grandfather fought in the War of the Three Hammers. He never let us forget it.",
                "The Ironforge Guard could use a few more like me.",
                "Dark Irons in the Searing Gorge again. Mark them.",
            },
            BattleCry = {
                "For Ironforge!",
                "For Khaz Modan!",
                "Bronzebeard!",
            },
        },
        PALADIN = {
            Combat = {
                "The Light and a good hammer. Both work fine.",
                "The Silver Hand had dwarves in it. Still does.",
                "Forge-blessed and ready.",
            },
            Kill = {
                "The Light judged. My hammer just carried the news.",
                "Back to the stone with you.",
            },
            LowHP = {
                "Uther took worse than this. So can I.",
                "The Light's a slow smith, but a sure one.",
            },
            Idle = {
                "I took my vows in the Hall of Mysteries.",
                "The Light shines as bright underground. Brighter, maybe.",
                "Uther's knights trained beside dwarves, once. I'd like to have seen it.",
            },
            BattleCry = {
                "For the Silver Hand!",
                "Light and stone!",
                "Hammer and Light!",
            },
            Home = {
                "The Hall of Mysteries. Quiet, and the Light's warm here.",
                "Ironforge. The Light feels at home in the stone.",
            },
        },
        PRIEST = {
            Combat = {
                "The Light guided my clan out of the dark. It'll guide this.",
                "Back off. I've a prayer and a mace.",
            },
            Kill = {
                "Rest easy. Or don't. Not my concern now.",
                "The Light's verdict, delivered.",
            },
            LowHP = {
                "Steady, steady. The Light's here somewhere.",
                "The stone holds. So will I.",
            },
            Idle = {
                "The Explorers' League says we were made of stone once. Makes you think.",
                "The Hall of Mysteries had a full house last week.",
                "Magni says the titans shaped us. The Light keeps us.",
            },
            BattleCry = {
                "Light of the mountain!",
                "For Ironforge and the Light!",
            },
            Home = {
                "The Mystic Ward. Calm after the roads.",
                "Home, and a hymn in the Hall of Mysteries.",
            },
        },
        HUNTER = {
            Combat = {
                "Mountaineer rifle. It hasn't missed yet.",
                "Steady, aim, and let the powder do the talking.",
                "My ram's seen worse than you.",
            },
            Kill = {
                "One shot. The Mountaineers would be proud.",
                "Bagged it. That'll feed Thelsamar for a week.",
            },
            LowHP = {
                "Fall back and reload. That's the drill.",
                "Clipped me. Won't happen twice.",
            },
            Idle = {
                "The Loch Modan Mountaineers taught me to shoot.",
                "My rifle came from a Bronzebeard gunsmith. Best in the world.",
                "Wildhammer cousins ride gryphons. I'll keep my boots on the ground, thanks.",
            },
            BattleCry = {
                "Fire!",
                "For the Mountaineers!",
            },
            Home = {
                "Dun Morogh snow. Good tracking weather.",
                "Back in the mountains. Proper hunting country.",
            },
        },
        ROGUE = {
            Combat = {
                "The Forlorn Cavern teaches you to fight dirty.",
                "Quick, quiet, and short. That's me.",
            },
            Kill = {
                "Nobody in the Cavern will hear of it.",
                "Quiet work, well done.",
            },
            LowHP = {
                "I need a dark tunnel, quick.",
                "Bleeding. Back into the shadows.",
            },
            Idle = {
                "The Forlorn Cavern's not on the tour of Ironforge. For good reason.",
                "Dark Iron spies all over the Gorge. Takes one to catch one.",
                "Gold's heavy. My boots aren't.",
            },
            BattleCry = {
                "From the dark!",
                "For Ironforge, quietly!",
            },
        },
        SHAMAN = {
            Combat = {
                "The mountain has a voice. Hear it now.",
                "The spirits of the stone are with me.",
            },
            Kill = {
                "The stone takes you back.",
                "The earth settles. Good.",
            },
            LowHP = {
                "Stone, hold me up.",
                "The deep spirits are slow, but they come.",
            },
            Idle = {
                "Most dwarves think I'm odd, talking to rocks. The rocks talk back.",
                "There's old spirits under Khaz Modan. Older than the forges.",
                "The Wildhammers listen to the wind. I listen to the stone.",
            },
            BattleCry = {
                "Stone and storm!",
                "The mountain answers!",
            },
        },
    },

    ---------------------------------------------------------------------------
    Gnome = {
        WARRIOR = {
            Combat = {
                "I'm small. My axe isn't.",
                "For every gnome who didn't get out of Gnomeregan.",
            },
            Kill = {
                "Size isn't everything. Clearly.",
                "That's one for Gnomeregan.",
            },
            LowHP = {
                "Still standing. Lower to the ground anyway.",
                "Dented, not defeated.",
            },
            Idle = {
                "We'll take Gnomeregan back. I'll be at the front.",
                "Tinker Town has a training dummy. I've broken three.",
                "The dwarves taught me to swing. I taught them to aim lower.",
            },
            BattleCry = {
                "Gnomeregan will be ours again!",
                "Mekkatorque, for you!",
            },
            Home = {
                "Tinker Town. The noise means it's working.",
                "Ironforge was kind to take us in. Still not home.",
            },
        },
        MAGE = {
            Combat = {
                "Gnomeregan's arcanists don't miss.",
                "Calculated. Calibrated. Casting.",
                "Let me run the numbers. Done.",
            },
            Kill = {
                "Exactly as my sums said.",
                "That one's going in my notes.",
            },
            LowHP = {
                "Recalculating. Quickly.",
                "My ward needed one more rune. Noted.",
            },
            Idle = {
                "Half the Gnomeregan library is still down there. Under the trogg muck.",
                "High Tinker Mekkatorque says magic and engineering are cousins. He's right.",
                "I'm writing a paper on frost. No one will read it.",
            },
            BattleCry = {
                "For the arcanists of Gnomeregan!",
                "Arcane theory, applied!",
            },
            Home = {
                "Tinker Town. My workbench missed me.",
                "Back in Ironforge. My notes are where I left them. Mostly.",
            },
        },
        ROGUE = {
            Combat = {
                "You never look down. Big mistake.",
                "Small, sharp, and already behind you.",
            },
            Kill = {
                "Didn't even see me. Nobody does.",
                "Tidy work.",
            },
            LowHP = {
                "Small and fast. Getting out.",
                "Ouch. Retreating to a safer height.",
            },
            Idle = {
                "I can fit through Gnomeregan's vents. Useful skill.",
                "Locks are just puzzles. I love puzzles.",
                "Thermaplugg's still down there. One day I'll pay him a visit.",
            },
            BattleCry = {
                "Surprise!",
                "From below!",
            },
        },
        WARLOCK = {
            Combat = {
                "Demonology is just engineering with worse instructions.",
                "My imp's been waiting all day for this.",
            },
            Kill = {
                "Write that one down, imp.",
                "That went better than the last time.",
            },
            LowHP = {
                "Unexpected result. Adjusting.",
                "My demon's on a break, apparently.",
            },
            Idle = {
                "The Forlorn Cavern's not glamorous, but the rent is cheap.",
                "Thermaplugg ruined Gnomeregan with bad decisions. I make careful ones.",
                "My imp and I disagree on almost everything.",
            },
            BattleCry = {
                "Fel science!",
                "Shadow and sprockets!",
            },
        },
    },

    ---------------------------------------------------------------------------
    NightElf = {
        WARRIOR = {
            Combat = {
                "The Sentinels held Ashenvale for ten thousand years. I'll hold this.",
                "Elune guide my blade.",
                "You walk in our forests. You answer to us.",
            },
            Kill = {
                "The forest is quieter now.",
                "Shandris would call that clean.",
            },
            LowHP = {
                "I've stood watch longer than your kind has lived. I'll stand.",
                "Elune, steady me.",
            },
            Idle = {
                "The Horde cuts deeper into Ashenvale every season.",
                "Feathermoon Stronghold could always use more blades.",
                "I trained under the Sentinels. They don't take excuses.",
            },
            BattleCry = {
                "For Ashenvale!",
                "Elune, be with us!",
                "Sentinels, with me!",
            },
            Home = {
                "Teldrassil. The great tree breathes with me.",
                "Darnassus. The Sentinels walk the paths at night.",
            },
        },
        HUNTER = {
            Combat = {
                "My nightsaber's been hungry all day.",
                "Arrow on the string. Elune guide it.",
                "You're in our woods now.",
            },
            Kill = {
                "Clean. The forest won't miss you.",
                "Take only what you need. That's the old way.",
            },
            LowHP = {
                "Fall back into the trees.",
                "Wounded. My cat won't let it end here.",
            },
            Idle = {
                "Frostsabers in Winterspring. One day I'll ride one.",
                "The owls of Teldrassil saw me before you did.",
                "Ashenvale's deer are getting thin. Too many orcs with axes.",
            },
            BattleCry = {
                "For the wild!",
                "Elune guide my arrows!",
            },
            Home = {
                "Teldrassil's woods. My cat knows every path.",
                "Home. Even the moonlight smells different here.",
            },
        },
        DRUID = {
            Combat = {
                "The Cenarion Circle has a word for your kind. Unwelcome.",
                "Malfurion sleeps. I don't.",
                "Teeth, claws and the Dream behind them.",
            },
            Kill = {
                "Back to the earth. It's kinder than you were.",
                "The balance holds.",
            },
            LowHP = {
                "Root and leaf, mend.",
                "The Dream feels far away right now.",
            },
            Idle = {
                "Malfurion's been in the Dream a long time. I hope he's well.",
                "Moonglade calls me back every season.",
                "Staghelm grew Teldrassil without the dragons' blessing. That worries me.",
            },
            BattleCry = {
                "For Cenarius!",
                "The wild rises!",
                "Elune, and the Circle!",
            },
            Home = {
                "The Cenarion Enclave. Everything here grows on purpose.",
                "Teldrassil. Staghelm's tree. It hums at night.",
            },
        },
        PRIEST = {
            Combat = {
                "The Sisters of Elune guard this world. And me.",
                "Elune's light finds you even in shadow.",
                "In the Goddess's name.",
            },
            Kill = {
                "Go to the Goddess. She judges kindly.",
                "Elune keep you.",
            },
            LowHP = {
                "Elune, a little light.",
                "The moon is patient. I can be too.",
            },
            Idle = {
                "High Priestess Tyrande hasn't rested in ten thousand years.",
                "The Temple of the Moon is beautiful at night. Every night.",
                "I keep the old prayers. The Sisters taught me well.",
            },
            BattleCry = {
                "Elune, shine on us!",
                "Moonlight, rise!",
            },
            Home = {
                "The Temple of the Moon. The fountain still sings.",
                "Darnassus. Elune feels very close here.",
            },
        },
        ROGUE = {
            Combat = {
                "I've had ten thousand years to practise this.",
                "Shadow and moonlight. You'll see neither.",
            },
            Kill = {
                "Gone, like the satyr before you.",
                "The night keeps its secrets. You're one now.",
            },
            LowHP = {
                "Back into the shadows. They know me.",
                "Blood in the leaves. Mine. Move.",
            },
            Idle = {
                "Felwood's satyrs never hear me coming.",
                "The Sentinels pretend not to know what I do. It suits us both.",
                "Night is long in Darnassus. I use every hour.",
            },
            BattleCry = {
                "From the night!",
                "Elune hides me!",
            },
        },
    },

    ---------------------------------------------------------------------------
    Orc = {
        WARRIOR = {
            Combat = {
                "Grommash broke the blood curse for this. For freedom to fight.",
                "The Valley of Honor trained me. Now you learn.",
                "Step in close. I want to see your eyes.",
            },
            Kill = {
                "Hellscream would have smiled at that.",
                "Strength decides. It decided.",
            },
            LowHP = {
                "Grommash bled more than this. Keep swinging.",
                "Pain is honest. I listen, then I fight.",
            },
            Idle = {
                "Grommash Hold stands for a hero. I try to stand the same.",
                "The Warchief wants peace with honor. I want the honor part.",
                "My axe was forged in the Valley of Honor.",
            },
            BattleCry = {
                "Lok'tar! For the Valley of Honor!",
                "For Hellscream!",
                "For Grommash!",
            },
            Home = {
                "The Valley of Honor. Fires burning, steel ringing.",
                "Orgrimmar. Built by our hands. Defended by them.",
            },
        },
        HUNTER = {
            Combat = {
                "My wolf smells your fear.",
                "Durotar raised me. Durotar is harder than you.",
            },
            Kill = {
                "Meat for the wolves.",
                "The hunt ends. Well done, brother wolf.",
            },
            LowHP = {
                "Wounded beasts fight hardest. So do I.",
                "Back, wolf. Guard me a moment.",
            },
            Idle = {
                "Boar in Durotar, zhevra in the Barrens. Good country for a hunter.",
                "The Frostwolves rode wolves before we had a home. I honor that.",
                "My wolf's grandmother hunted with Thrall's pack.",
            },
            BattleCry = {
                "The hunt is on!",
                "Lok'tar! Run them down!",
            },
            Home = {
                "Durotar. Red dust and good hunting.",
                "Home. My wolf knows the way better than I do.",
            },
        },
        SHAMAN = {
            Combat = {
                "Thrall gave the spirits back to us. Let me use them.",
                "The elements remember the old days. I don't.",
                "Spirits of my fathers, rise.",
            },
            Kill = {
                "The ancestors take you. They are not gentle.",
                "Back to the spirits. Balance.",
            },
            LowHP = {
                "Ancestors, hold me up.",
                "The spirits forgave our people once. They'll carry me now.",
            },
            Idle = {
                "Drek'Thar taught the Frostwolves well. Thrall too.",
                "We lost the spirits once, to Gul'dan's lies. Never again.",
                "The Warchief listens to the wind before he speaks. A wise habit.",
            },
            BattleCry = {
                "For Thrall and the spirits!",
                "Spirits of Draenor, rise!",
                "Lok'tar! Storm, answer!",
            },
            Home = {
                "Orgrimmar. Thrall's city, and the spirits' too.",
                "The Valley of Wisdom. The air here is clear.",
            },
        },
        WARLOCK = {
            Combat = {
                "The Shadow Council cursed us with this. I use it anyway.",
                "Don't make that face. It works.",
            },
            Kill = {
                "Gul'dan's gift. Still poison. Still useful.",
                "Your soul will keep my fire lit.",
            },
            LowHP = {
                "The demons always want more. Not today.",
                "Pain feeds the fel. Careful.",
            },
            Idle = {
                "The Burning Blade went too far. I know where the line is.",
                "The Cleft of Shadow is the only place I can talk freely.",
                "Thrall tolerates us. That's more than most would.",
            },
            BattleCry = {
                "Burn!",
                "Fel fire, for the Horde!",
            },
            Home = {
                "The Cleft of Shadow. Nobody asks questions down here.",
                "Orgrimmar. They watch me. Let them watch.",
            },
        },
        ROGUE = {
            Combat = {
                "The Shattered Hand taught me patience. Then the blade.",
                "No honor in a fair fight. Just in winning.",
            },
            Kill = {
                "Quick. Quiet. Done.",
                "The Horde doesn't need to know how.",
            },
            LowHP = {
                "Into the shadows. Lick the wounds later.",
                "Bleeding. Still hidden. Still dangerous.",
            },
            Idle = {
                "The Cleft of Shadow. The best company in Orgrimmar.",
                "Some say a rogue has no honor. The Horde still uses us.",
                "The Shattered Hand keeps its own counsel.",
            },
            BattleCry = {
                "From the shadows!",
                "For the Horde, quietly!",
            },
        },
    },

    ---------------------------------------------------------------------------
    Troll = {
        WARRIOR = {
            Combat = {
                "Darkspear steel, mon. Taste it.",
                "The Echo Isles raised me hard. You'll see.",
                "I been fighting since I could walk.",
            },
            Kill = {
                "The Darkspear don't forget.",
                "Down you go. The loa saw it.",
            },
            LowHP = {
                "Trolls heal fast. Watch.",
                "Cut me, I grow back.",
            },
            Idle = {
                "Zalazane still holds the Echo Isles. Not for long.",
                "Vol'jin leads us good. I'd fight for him any day.",
                "Sen'jin saw this future for us. I'm living it.",
            },
            BattleCry = {
                "For the Darkspear!",
                "Vol'jin, this is for you!",
                "For Sen'jin!",
            },
            Home = {
                "Sen'jin Village. Sea air and good friends.",
                "Close to the Echo Isles. Close to home.",
            },
        },
        HUNTER = {
            Combat = {
                "My raptor's hungry, mon.",
                "Axe in one hand, beast at my side.",
            },
            Kill = {
                "Good hunt. Real good.",
                "My raptor gets the best part.",
            },
            LowHP = {
                "The jungle taught me to run, then come back.",
                "Hurt. Not dead. Big difference.",
            },
            Idle = {
                "Stranglethorn's got the best hunting on Azeroth. Ask any troll.",
                "Raptors are smart, you know. Smarter than some orcs.",
                "My grandfather hunted the big cats in the jungle.",
            },
            BattleCry = {
                "Hunt them down!",
                "Bring the beasts!",
            },
        },
        SHAMAN = {
            Combat = {
                "The loa are watching, mon.",
                "Spirits, show them what the Darkspear know.",
                "Storm and spirit, come down.",
            },
            Kill = {
                "Spirits take you. They're not gentle.",
                "Your mojo is done.",
            },
            LowHP = {
                "Loa, keep me standing.",
                "Spirits, not yet. Not yet.",
            },
            Idle = {
                "Sen'jin talked to the spirits every morning. I try to as well.",
                "Zalazane twisted the old ways. I keep them straight.",
                "The loa are fickle. Respect them anyway.",
            },
            BattleCry = {
                "Spirits of the Darkspear!",
                "Storm of the loa!",
            },
        },
        PRIEST = {
            Combat = {
                "The loa lend me their power. They'll want it back.",
                "Mojo and shadow. Pick one.",
            },
            Kill = {
                "Your spirit belongs to the loa now.",
                "Go on, the loa are waiting.",
            },
            LowHP = {
                "Loa, I'm calling. Answer soon.",
                "Bad mojo today. Hold.",
            },
            Idle = {
                "Hakkar's priests chose the blood god. Fools, all of them.",
                "Voodoo isn't evil. Zalazane was.",
                "I made an offering at Sen'jin this morning.",
            },
            BattleCry = {
                "The loa are with us!",
                "Mojo rise!",
            },
        },
        MAGE = {
            Combat = {
                "Troll magic is older than you, mon.",
                "Big mojo coming. Stand back.",
            },
            Kill = {
                "Frozen solid. Very nice.",
                "Burned up. Like old Zalazane will be.",
            },
            LowHP = {
                "Need a moment. Just a moment.",
                "Bad spell day. It happens.",
            },
            Idle = {
                "The Zandalari know magic like nobody else. I'm learning.",
                "Orc mages laugh at troll magic. Then they see it.",
                "Fire and ice. Both work on a raptor.",
            },
            BattleCry = {
                "Big mojo!",
                "For the Darkspear!",
            },
        },
        ROGUE = {
            Combat = {
                "Headhunters always find the head.",
                "Jungle taught me to wait. Now I'm done waiting.",
            },
            Kill = {
                "Another trophy.",
                "Quiet, like a jungle cat.",
            },
            LowHP = {
                "Fall back. Regenerate. Come again.",
                "Cut, but I'll grow back.",
            },
            Idle = {
                "My people were headhunters once. Some of us still are.",
                "Stranglethorn's full of Skullsplitters. I don't miss them.",
                "Throwing axes is a fine skill. I'm the best on the Echo Isles.",
            },
            BattleCry = {
                "From the trees!",
                "For the Darkspear!",
            },
        },
    },

    ---------------------------------------------------------------------------
    Tauren = {
        WARRIOR = {
            Combat = {
                "Cairne taught us patience. He didn't teach us to hold back.",
                "The Bloodhoof tribe will not yield.",
                "Stand aside, or be trampled.",
            },
            Kill = {
                "Return to the Earth Mother.",
                "The plains are quieter now.",
            },
            LowHP = {
                "The Earth Mother holds me up.",
                "Bloodied. Still standing like a mountain.",
            },
            Idle = {
                "The centaur raids have slowed. I like to think I helped.",
                "The Grimtotem shame us all. One day they'll answer for it.",
                "Cairne fought the centaur long before Thrall came. Now look at us.",
            },
            BattleCry = {
                "For Cairne!",
                "Earth Mother, give me strength!",
                "Bloodhoof, charge!",
            },
            Home = {
                "Thunder Bluff. The winds sing through the totems.",
                "Mulgore. Where the grass grows long and peaceful.",
            },
        },
        HUNTER = {
            Combat = {
                "The hunt honors the Earth Mother. So does this.",
                "My bow knows the plains. Now it knows you.",
            },
            Kill = {
                "Thank you for your life. The plains will remember it.",
                "Clean and quick. The way of the Hunter's Rise.",
            },
            LowHP = {
                "Wounded. The kodo get up. So do I.",
                "Stand fast. The plains taught me to.",
            },
            Idle = {
                "The Hunter's Rise always has a fire going.",
                "Plainstriders make good eating, if you're quick.",
                "The dwarves of Bael'dun dig too deep in Mulgore. Someone should stop them.",
            },
            BattleCry = {
                "The great hunt begins!",
                "For the Hunter's Rise!",
            },
            Home = {
                "Mulgore. Every hill here has a story.",
                "The Hunter's Rise. Smell that? Fresh meat.",
            },
        },
        SHAMAN = {
            Combat = {
                "The Earth Mother is watching.",
                "Earth, wind, fire, water. All here.",
                "The elements speak for Mulgore.",
            },
            Kill = {
                "The Earth Mother takes you back.",
                "The spirits keep the balance.",
            },
            LowHP = {
                "Earth Mother, steady my hands.",
                "The earth holds me. I'll stand.",
            },
            Idle = {
                "An'she watches by day, Mu'sha by night. I feel them both.",
                "The Spirit Rise is quiet in the evenings. I like it there.",
                "Thrall's shamans and ours speak the same tongue in spirit.",
            },
            BattleCry = {
                "Earth Mother, rise with me!",
                "Spirits of Mulgore!",
            },
            Home = {
                "The Spirit Rise. The ancestors are close here.",
                "Thunder Bluff. The totems hum with spirits.",
            },
        },
        DRUID = {
            Combat = {
                "Cenarius taught my people this. Learn it the hard way.",
                "The Earth Mother sharpened these claws.",
                "Paw and hoof, root and thorn.",
            },
            Kill = {
                "Hamuul would say a word for you. I will too.",
                "The Circle keeps the balance. So do I.",
            },
            LowHP = {
                "The Earth Mother mends what she can.",
                "Antlers and patience. I'll hold.",
            },
            Idle = {
                "Arch Druid Hamuul learned from Cenarius himself. I learned from Hamuul.",
                "The Cenarion Circle meets in Moonglade. Elves and tauren, side by side.",
                "The Emerald Dream is troubled lately. The dreamers feel it.",
            },
            BattleCry = {
                "For Cenarius!",
                "The wild answers!",
            },
            Home = {
                "Elder Rise. The druids here are old and kind.",
                "Thunder Bluff. Good grass for a cat or a bear.",
            },
        },
    },

    ---------------------------------------------------------------------------
    Scourge = {
        WARRIOR = {
            Combat = {
                "The Deathguard taught me to keep swinging. Even without a heartbeat.",
                "I was a soldier of Lordaeron. I still am. Sort of.",
            },
            Kill = {
                "Join me. Or don't. You'll stay down either way.",
                "Another one for the Dark Lady.",
            },
            LowHP = {
                "Pain is an old friend. I barely notice now.",
                "Missing a few bits. Still fighting.",
            },
            Idle = {
                "The Scarlet Crusade still burns our kind. I remember their faces.",
                "Brill's quiet this time of year. Too quiet.",
                "I served Lordaeron alive. Now I serve the Dark Lady.",
            },
            BattleCry = {
                "Sylvanas, we fight on!",
                "For Lordaeron!",
                "Death to the living!",
            },
            Home = {
                "Tirisfal. Grey, cold, and home.",
                "The Undercity. Under the ruins of a kingdom. Under everything.",
            },
        },
        PRIEST = {
            Combat = {
                "The Light abandoned us. The Shadow didn't.",
                "Forsaken faith. It works.",
            },
            Kill = {
                "Rest well. Or don't. Your choice now.",
                "Into the dark, like the rest of us.",
            },
            LowHP = {
                "The Shadow keeps me. It's patient.",
                "Death couldn't take me. This won't.",
            },
            Idle = {
                "The Forsaken have their own faith. Most of you wouldn't understand it.",
                "I prayed to the Light once. It didn't come for Lordaeron.",
                "The Undercity's priests keep their sermons short. The dead are busy.",
            },
            BattleCry = {
                "Shadow keep us!",
                "Shadow take you!",
            },
            Home = {
                "The Undercity. The Shadow is close here.",
                "Tirisfal. Every stone here remembers something.",
            },
        },
        MAGE = {
            Combat = {
                "I studied in Dalaran before I died. I kept my notes.",
                "Death interrupted my studies. You won't.",
            },
            Kill = {
                "Some things you remember, even after the grave.",
                "A lesson Dalaran never taught.",
            },
            LowHP = {
                "This body's fragile. My mind isn't.",
                "I can rebuild a ward. Can't rebuild a jaw.",
            },
            Idle = {
                "The Magic Quarter has fine books. Some of them were mine.",
                "Dalaran is behind that dome. Some of my old teachers are in there.",
                "I miss my old tower in Lordaeron. I miss my eyes too.",
            },
            BattleCry = {
                "For Sylvanas and the Forsaken!",
                "Frost and shadow!",
            },
            Home = {
                "The Magic Quarter. Quiet enough to think.",
                "The Undercity. The books down here are older than me. Barely.",
            },
        },
        ROGUE = {
            Combat = {
                "Deathstalkers don't stop for anything.",
                "I've been dead longer than you've been sneaking.",
            },
            Kill = {
                "Quiet. Like the grave.",
                "Another one for the Dark Lady's list.",
            },
            LowHP = {
                "Into the shadows. They're comfortable.",
                "Losing parts. Still moving.",
            },
            Idle = {
                "The Rogues' Quarter has the best gossip in the Undercity.",
                "The Deathstalkers in Silverpine owe me a favor.",
                "Gilneas built a wall to keep us out. Walls don't stop a rogue.",
            },
            BattleCry = {
                "From the grave!",
                "For the Rogues' Quarter!",
            },
            Home = {
                "The Rogues' Quarter. My kind of crowd.",
                "Under the ruins. The quiet suits me.",
            },
        },
        WARLOCK = {
            Combat = {
                "Death taught me what demons are worth.",
                "My soul's already damaged. Yours isn't. Yet.",
            },
            Kill = {
                "I'll keep that soul.",
                "The dead don't share. Neither do I.",
            },
            LowHP = {
                "I'm already dead. The pain is optional.",
                "My demon had better earn its keep.",
            },
            Idle = {
                "The Apothecaries and I don't get along. Too much competition.",
                "The Burning Legion made the Scourge. I make them pay.",
                "Demons don't scare the dead.",
            },
            BattleCry = {
                "The Dark Lady watches!",
                "Burn, living thing!",
            },
        },
        PALADIN = {
            Combat = {
                "The Light still answers me. Even now.",
                "Dead, and still sworn.",
            },
            Kill = {
                "The Light judged you. Not me.",
                "Rest. Properly. I can't.",
            },
            LowHP = {
                "The Light burns, and holds me together.",
                "I made my vows alive. I keep them dead.",
            },
            Idle = {
                "I was a knight of Lordaeron, once. The Light hasn't forgotten.",
                "The other Forsaken don't trust me. The Light doesn't care.",
                "Some say the Light can't touch the dead. They're wrong.",
            },
            BattleCry = {
                "By the Light, still!",
                "For Lordaeron!",
            },
        },
    },

    ---------------------------------------------------------------------------
    Skyborne = {
        MAGE = {
            Combat = {
                "A working of the High Order. Watch closely.",
                "The sky's arcane runs in me.",
            },
            Kill = {
                "Clean. The Order would approve.",
                "The working holds.",
            },
            LowHP = {
                "Steady. Ward, then strike.",
                "The wind's thin today. So is my patience.",
            },
            Idle = {
                "Zephras taught me magic is like air. It goes where it's let.",
                "The arcane feels heavier below the clouds.",
                "I still read the old Skyborne scrolls each night.",
            },
            BattleCry = {
                "For the sky isle!",
                "Arcane and wind!",
            },
            Alliance = {
                Idle = {
                    "The High Order exiled us. We still keep its lessons.",
                    "An Order adept never stops studying. Not even here.",
                    "Zephras taught me magic is like air. It goes where it's let.",
                },
                BattleCry = {
                    "For the High Order!",
                    "Arcane and wind!",
                },
            },
        },
        SHAMAN = {
            Combat = {
                "The wind is on my side.",
                "Gale, rise.",
            },
            Kill = {
                "The wind carries you away.",
                "Gone, like a breeze.",
            },
            LowHP = {
                "The wind lifts me. Hold.",
                "Breathe. The gale will come.",
            },
            Idle = {
                "Every wind has a spirit. I know a few by name.",
                "Zephras winds are cleaner than these.",
                "The sky remembers storms the ground has forgotten.",
            },
            BattleCry = {
                "Storm of Zephras!",
                "Ride the gale!",
            },
            Horde = {
                Idle = {
                    "The Windshapers taught me to listen before I shape.",
                    "Thrall's shamans hear the earth. I hear the sky.",
                    "Every wind has a spirit. I know a few by name.",
                },
                BattleCry = {
                    "For the Windshapers!",
                    "Ride the gale!",
                },
            },
        },
        DRUID = {
            Combat = {
                "Feathers and claws. Pick which.",
                "The wild of the sky comes down.",
            },
            Kill = {
                "Back to the earth. I'll stay up here.",
                "The balance holds, even down here.",
            },
            LowHP = {
                "The wind mends. Slowly.",
                "Wings clipped. Not broken.",
            },
            Idle = {
                "The birds of Zephras never touch the ground. I envy them.",
                "Nature looks different from below the clouds.",
                "I keep a feather from the isle. For luck.",
            },
            BattleCry = {
                "Wild winds!",
                "Winds of Zephras!",
            },
        },
    },
}
