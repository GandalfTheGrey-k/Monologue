--[[
    Monologue Data Module: Boss Lore (taunting a boss in its scene)
    PURE DATA TABLE. Used by the Taunt button, keybind and /mono taunt in dungeons and raids:
    while a boss talks before its fight (its scene), or when you target one before the pull,
    the taunt comes from here, picked for the boss and for who you are. In the fight itself
    these lines mix with the boss's plain taunts (situations/Foes.lua).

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
    Every boss of every dungeon and raid has its own lines (the ones without a scene of their
    own are near the end of this file). Data.BossLoreShared.Races / .Classes: your own taunts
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

B["Ragefire Chasm"] = { Bosses = {
    ["Taragaman the Hungerer"] = {
        Any = {
            "You've fed on Orgrimmar's shadow long enough.",
            "The Burning Blade's demon, hiding under our streets.",
            "Your cultists are ash. You're next.",
        },
        Horde = { "Thrall gave us this city. No demon takes it.", "Orgrimmar sleeps over your head. Not tonight." },
        Alliance = { "A demon under the orc capital. Not my city, still my problem." },
        Races = {
            Orc = { "Mannoroth's blood cursed my people once. Never again.", "We broke the demons' chains. We won't wear them for you." },
            Troll = { "The Darkspear didn't cross the sea to share a city with demons." },
        },
        Classes = {
            WARLOCK = { "I bargain with demons. I don't kneel to them." },
            SHAMAN = { "The fire down here is sick with fel." },
        },
    },
    ["Jergosh the Invoker"] = { Any = { "Your invocations end here, Jergosh.", "The Blade's caster. Close your book." } },
} }

B["Wailing Caverns"] = { Bosses = {
    ["Mutanus the Devourer"] = {
        speakers = { "Disciple of Naralex", "Naralex" },
        Any = {
            "You're Naralex's nightmare. I'm the one waking him.",
            "Out of the dream and into the dirt, Mutanus.",
            "Naralex has slept long enough. You're in the way.",
            "The Barrens deserve better than you.",
        },
        Races = {
            NightElf = { "Naralex is one of ours. Let him go." },
            Tauren = { "The land is sick because of you. I'm here to fix that." },
        },
        Classes = { DRUID = { "The Dream isn't yours, Mutanus. Give it back." } },
    },
    ["Lord Cobrahn"] = "FANG", ["Lady Anacondra"] = "FANG", ["Lord Pythas"] = "FANG", ["Lord Serpentis"] = "FANG",
} }
local FANG = {
    Any = {
        "The Druids of the Fang. Druids in name only.",
        "You were sent to heal the land. You drank from it instead.",
        "Naralex trusted you.",
    },
    Races = { Tauren = { "Nara Wildmane sent me for your head." } },
    Classes = { DRUID = { "Your serpent forms mock everything the Circle stands for." } },
}
for name, entry in pairs(B["Wailing Caverns"].Bosses) do
    if entry == "FANG" then B["Wailing Caverns"].Bosses[name] = FANG end
end

B["The Deadmines"] = { Bosses = {
    ["Edwin VanCleef"] = {
        Any = {
            "You were a stonemason once. You should have stayed one.",
            "Stormwind owed you money. Nobody owed you this.",
            "All this ship and not an honest plank in it.",
            "The Brotherhood ends in this cave, VanCleef.",
            "Westfall's farmers paid for your grudge. Now you pay.",
            "You built a city's walls. Now you hide under a hill.",
        },
        Alliance = {
            "The nobles cheated you. You still had no right to burn Westfall.",
            "Westfall is ours again after today.",
        },
        Horde = {
            "Stormwind's grudge isn't mine. Your gold is.",
            "Robbing your own kingdom. Even goblins have more pride.",
        },
        Races = {
            Human = { "My uncle laid stone beside men like you. He went home when the money stopped." },
            Dwarf = { "A mason who turns on his own city? Ironforge would run you out." },
            Gnome = { "We lost our city too. We didn't turn to robbery over it." },
            Orc = { "You think Stormwind wronged you? Ask my people about the camps." },
        },
        Classes = {
            ROGUE = { "A real thief doesn't need a ship to hide behind." },
            PALADIN = { "The Light forgives the wronged. Not what you did with it." },
            WARRIOR = { "Masons swing hammers. Let's see you swing a sword." },
        },
    },
    ["Mr. Smite"] = { Any = { "Put the axes down, Smite. You'll want both hands.", "First mate of a ship that never sails." } },
} }

B["Shadowfang Keep"] = { Bosses = {
    ["Archmage Arugal"] = {
        Any = {
            "You brought the worgen here, Arugal. You'll answer for every bite.",
            "Dalaran sent you to win a war. You broke a kingdom instead.",
            "Silverlaine's keep never belonged to you.",
            "Call your children, Arugal. I've met them already.",
            "A mage who can't control his own spells. Come down.",
        },
        Alliance = { "Gilneas shut its gates on you. Smart people, the Gilneans." },
        Horde = { "The Dark Lady wants this keep back. I'm here to fetch it.", "Deathstalker Adamant came for you. So did I." },
        Races = {
            Scourge = { "I walked out of the Scourge's grip. Your wolves won't hold me." },
            Human = { "Lordaeron's last nobles lived here. You turned it into a kennel." },
        },
        Classes = {
            MAGE = { "You give every mage a bad name, Arugal." },
            DRUID = { "Your worgen aren't wolves. They're a curse with teeth." },
            HUNTER = { "My pet is a real wolf. Yours are a mistake." },
        },
    },
} }

B["The Stockade"] = { Bosses = {
    ["Bazil Thredd"] = {
        Any = { "Your little riot is over, Thredd.", "VanCleef won't pay your bail.", "Warden Thelwater wants his keys back." },
        Alliance = { "Stormwind's cells were too kind to you." },
    },
    ["Kam Deepfury"] = {
        Any = { "Deepfury. The Wetlands haven't forgotten you." },
        Races = { Dwarf = { "You blew up the Thandol Span. Dun Modr still counts its dead." } },
    },
} }

B["Blackfathom Deeps"] = { Bosses = {
    ["Twilight Lord Kelris"] = {
        Any = {
            "The Twilight's Hammer has no business in an elven temple.",
            "Whatever you're dreaming of down there, it isn't coming.",
        },
        Races = { NightElf = { "This was a temple to Elune. You'll leave it." } },
        Classes = { PRIEST = { "Whatever you pray to down here, it isn't listening." } },
    },
    ["Aku'mai"] = {
        Any = { "The Twilight's Hammer fed you well. That's over.", "An old god's pet. Come out of the dark." },
        Races = { NightElf = { "Elune's light reached this place once. It will again." } },
    },
} }

B["Gnomeregan"] = { Bosses = {
    ["Mekgineer Thermaplugg"] = {
        Any = {
            "You sold Gnomeregan to the troggs, Thermaplugg.",
            "Everyone who trusted you is dead or gone.",
            "Get out of the suit and face me.",
            "High Tinker Mekkatorque sends his regards.",
            "You flooded the city with poison and called it a plan.",
        },
        Alliance = { "Ironforge took in your people. You took nothing but their city.", "Gnomeregan is coming back. Without you." },
        Horde = { "Gnomes, troggs, poison. What a mess you've made.", "I'm not here for the gnomes. I'm here for your pockets." },
        Races = {
            Gnome = {
                "I had a home here, Thermaplugg. You gassed it.",
                "Mekkatorque trusted you. I never did.",
                "I lost friends in that poison. Every one of them is with me now.",
            },
            Dwarf = { "Ironforge has fed your refugees for years. This is the bill." },
        },
        Classes = {
            MAGE = { "No spell of mine ever killed a city." },
            WARLOCK = { "Even I think what you did was wicked." },
            ROGUE = { "You're a traitor. I know the type." },
            WARRIOR = { "Your machines break. So will you." },
        },
    },
} }

B["Razorfen Kraul"] = { Bosses = {
    ["Charlga Razorflank"] = {
        Any = {
            "Agamaggan's blood made these thorns. You don't deserve them.",
            "Your warriors are boar meat now, Charlga.",
            "A crone with a crown of brambles.",
        },
        Horde = { "Your raiders have hit our caravans for the last time.", "The Crossroads remembers every raid." },
        Alliance = { "I came a long way past the Barrens for you." },
        Races = { Tauren = { "The Earth Mother wept when Agamaggan fell. She won't weep for you.", "Mulgore's herds are safe after today." } },
        Classes = {
            DRUID = { "Agamaggan was a demigod. You're a pig in his shadow." },
            SHAMAN = { "The spirits here hate you, Charlga." },
            HUNTER = { "I've hunted boar all my life." },
        },
    },
} }

B["Razorfen Downs"] = { Bosses = {
    ["Amnennar the Coldbringer"] = {
        Any = {
            "The quilboar sold themselves to the Scourge. You're the one who bought them.",
            "A lich in the Barrens. You're a long way from home.",
            "Kel'Thuzad's errand boy. Let's end it.",
            "Cold doesn't stop me, Coldbringer.",
        },
        Races = {
            Scourge = { "The Scourge lost its grip on me. Watch what I do with mine." },
            Tauren = { "The Scourge has no place on Mulgore's border." },
        },
        Classes = {
            PRIEST = { "I've put better liches than you to rest." },
            PALADIN = { "The Light burns your kind clean." },
        },
    },
} }

B["Scarlet Monastery"] = { Bosses = {
    ["High Inquisitor Whitemane"] = {
        Any = {
            "Your crusade burns the living to save them. Some salvation.",
            "Raise him as often as you like, Whitemane. I'll put him down every time.",
            "You call it the Light. I call it murder.",
        },
        Races = {
            Scourge = { "You burn my people as they come home. Let's see you burn me.", "I was Lordaeron's too, once. You forgot that." },
            Human = { "Lordaeron's survivors deserved better than your crusade." },
        },
        Classes = {
            PRIEST = { "Your healing is a sin wearing white." },
            PALADIN = { "You twist the Light into a torch for burning villages." },
        },
    },
    ["Scarlet Commander Mograine"] = {
        Any = {
            "Your father carried the Ashbringer. You carried a knife.",
            "Commander of a crusade that kills its own.",
            "Stand up, Mograine. One more time.",
        },
        Races = { Human = { "I knew people who joined your crusade. They lost their minds in it." } },
        Classes = { PALADIN = { "A paladin who betrayed his own father. The Light remembers." } },
    },
    ["Herod"] = {
        Any = {
            "The Scarlet Champion, waiting in his little armory.",
            "You've been waiting for a challenge, Herod. So have I.",
            "All that whirling and no sense in it.",
        },
        Classes = { WARRIOR = { "A champion who only fights in his own hall." } },
    },
    ["Interrogator Vishas"] = {
        Any = { "Your questions are over, Vishas." },
        Races = { Scourge = { "You cut my kin open and called it questioning." } },
    },
    ["Arcanist Doan"] = { Any = { "A wasted arcanist. Your books are going in the fire." } },
} }

B["Uldaman"] = { Bosses = {
    ["Archaedas"] = {
        Any = {
            "The titans left you to guard this place. Not from me.",
            "Old stone. Older than Ironforge.",
            "Your keepers sleep. You should have stayed asleep too.",
        },
        Alliance = { "The Explorers' League wants what's in your vault." },
        Horde = { "The Horde has questions for your vault too." },
        Races = {
            Dwarf = { "The Discs of Norgannon say we came from stone like you. Doesn't make us kin.", "Magni wants answers. You're standing in front of them." },
            Gnome = { "Titan machines. I'd love a closer look once you're scrap." },
        },
        Classes = { SHAMAN = { "The earth itself doesn't want you awake." } },
    },
    ["Ironaya"] = { Any = { "Ironaya. You've guarded this room long enough." } },
} }

B["Zul'Farrak"] = { Bosses = {
    ["Chief Ukorz Sandscalp"] = {
        Any = {
            "The Sandfury hid behind their walls. The walls didn't help.",
            "Your temple steps are covered in your own warriors.",
        },
        Horde = { "The Horde doesn't need allies like you." },
        Alliance = { "Gadgetzan wants the desert safe. You're in the way." },
        Races = { Troll = { "We're both trolls, Ukorz. Only one of us chose the right side.", "Vol'jin's people walk in the sun. Yours rot in it." } },
    },
    ["Sergeant Bly"] = {
        Any = { "Bly, we got you out of a cage. This is how you thank us?", "Your crew's thanks are worth less than your loot." },
    },
} }

B["Maraudon"] = { Bosses = {
    ["Princess Theradras"] = {
        Any = {
            "Your children, the centaur, plague the whole of Kalimdor.",
            "Zaetar loved you. Look where that got him.",
            "Therazane's daughter, buried in her own mountain.",
            "You poisoned the springs of Maraudon. They'll run clean again.",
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
} }

B["Sunken Temple"] = { Bosses = {
    ["Jammal'an the Prophet"] = {
        Any = { "Jammal'an, your god isn't coming.", "The Atal'ai were cast out once. I'll finish the job." },
        Races = { Troll = { "The Atal'ai shamed every troll who remembers the old ways.", "The loa turned their backs on Hakkar's priests. So do I." } },
        Classes = { SHAMAN = { "The spirits don't answer blood magic." } },
    },
    ["Shade of Eranikus"] = {
        Any = {
            "Ysera's consort, lost to a nightmare.",
            "Wake up, Eranikus. This isn't you.",
            "The Emerald Dream wants you back clean.",
        },
        Races = { NightElf = { "Malfurion sleeps in the Dream too. I'll carry him your story.", "Our druids trusted your flight with the Dream." } },
        Classes = { DRUID = { "The Nightmare has you, Eranikus. I'll cut it loose." } },
    },
    ["Avatar of Hakkar"] = {
        Any = { "A shadow of the blood god. Still too much of him." },
        Races = { Troll = { "The Gurubashi broke under you. The Darkspear won't." } },
    },
} }

B["Blackrock Depths"] = { Bosses = {
    ["Emperor Dagran Thaurissan"] = {
        speakers = { "Princess Moira Bronzebeard" },
        Any = {
            "Your line woke the Firelord. I'm here to end your line.",
            "You stole a princess and called it a marriage.",
            "An emperor of slaves, serving the fire below him.",
            "Get off that throne, Thaurissan.",
        },
        Alliance = { "Magni wants his daughter home. I'm the escort." },
        Horde = { "The Horde has no love for fire-worshipping dwarves." },
        Races = {
            Dwarf = { "Three Hammers, Thaurissan. The war never really ended.", "Moira is Magni's daughter. She comes home with us." },
            Gnome = { "Dark Iron bombs in Gnomeregan's tunnels. I remember." },
        },
        Classes = {
            SHAMAN = { "Your fire answers a master who hates you." },
            PALADIN = { "No Light reaches this deep. I brought some." },
        },
    },
    ["High Justice Grimstone"] = {
        Any = { "The Ring of Law. Some law.", "Your arena, your rules. My win.", "Grimstone, I didn't come down here to be your entertainment." },
    },
} }

B["Blackrock Spire"] = { Bosses = {
    ["Warchief Rend Blackhand"] = {
        speakers = { "Lord Victor Nefarius" },
        Any = {
            "You call yourself warchief from a dragon's back.",
            "Blackhand's son, hiding behind Nefarius.",
            "The Dark Horde is a pack of strays with a black dragon for a master.",
            "Come down off the drake, Rend.",
        },
        Horde = { "There is one warchief. His name is Thrall.", "You betrayed the Horde for a dragon's favor." },
        Alliance = { "Rend, the Alliance has a long memory and a short temper." },
        Races = {
            Orc = { "My clan broke the demon's chains. You put yours back on for Nefarius.", "Doomhammer would spit at your name." },
            Troll = { "The Darkspear follow Thrall. Nobody follows you but fools." },
            Human = { "Your father burned Stormwind. You won't get the chance." },
        },
        Classes = {
            WARRIOR = { "A warchief who won't come down to fight." },
            SHAMAN = { "Thrall taught us what the Horde is. You never learned." },
            HUNTER = { "Nice drake. I'll have it after you." },
        },
    },
    ["General Drakkisath"] = {
        Any = {
            "Nefarian's general, guarding his master's door.",
            "Your hall is the last thing between us and the lair above.",
            "The black dragonflight's soldier. Come out.",
        },
        Alliance = { "Marshal Windsor got this far. I'll get further." },
        Horde = { "Rexxar told us what's above you." },
    },
} }

B["Dire Maul"] = { Bosses = {
    ["King Gordok"] = {
        Any = {
            "Your crown is about to change hands, Gordok.",
            "The ogres here will cheer for whoever wins. That's me.",
            "King of a ruined elf city. Some kingdom.",
        },
    },
    ["Prince Tortheldrin"] = {
        Any = {
            "The Shen'dralar fed on a demon to keep their magic. Shameful.",
            "Eldre'Thalas fell long ago, prince. You just haven't noticed.",
        },
        Races = { NightElf = { "The Highborne nearly ended our people. You're what's left of them.", "Azshara's court lives on in you. Not for long." } },
        Classes = { MAGE = { "You'd chain a demon for a little more power. I wouldn't." } },
    },
    ["Immol'thar"] = {
        Any = { "A demon in a cage made of elves' greed." },
        Classes = { WARLOCK = { "I know a bound demon when I see one. You're no friend of mine." } },
    },
    ["Alzzin the Wildshaper"] = {
        Any = { "You rot the forest and call it shaping." },
        Classes = { DRUID = { "You twist the wild. I tend it." } },
    },
} }

B["Stratholme"] = { Bosses = {
    ["Baron Rivendare"] = {
        Any = {
            "Kel'Thuzad gave you a horse and took your soul.",
            "The baron of a dead city.",
            "You sold Stratholme to the Cult of the Damned before it ever burned.",
            "Your ziggurats are falling one by one.",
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
    ["Balnazzar"] = {
        speakers = { "Grand Crusader Dathrohan" },
        Any = {
            "Dathrohan was a good man before you wore him.",
            "A dreadlord in crusader's red.",
            "The Scarlet Crusade answered to a demon all along.",
        },
        Races = { Human = { "You hid among us. Never again." } },
        Classes = {
            PALADIN = { "You led paladins with a demon's tongue." },
            WARLOCK = { "Dreadlord. I've read about your kind. I'm not impressed." },
        },
    },
} }

B["Scholomance"] = { Bosses = {
    ["Darkmaster Gandling"] = {
        Any = {
            "Caer Darrow was a lovely place before your school.",
            "The Barovs sold their keep to you. Was it worth it?",
            "Kel'Thuzad hired you. Kel'Thuzad can bury you.",
            "Every necromancer in this school learned from you. That ends today.",
        },
        Races = {
            Scourge = { "Your students came for my kind first. The Forsaken remember." },
            Human = { "Caer Darrow was Lordaeron's. We'll have it back." },
        },
        Classes = {
            MAGE = { "You took Dalaran's learning and taught it to rot." },
            PRIEST = { "I've come to lay your students to rest. You first." },
            WARLOCK = { "I walk close to the dark. You moved in." },
        },
    },
} }

---------------------------------------------------------------------------
-- WoW Forever dungeons (confirmed bosses only)
---------------------------------------------------------------------------

B["Hall of Thanes"] = { Bosses = {
    ["Durgen Dirgehammer"] = {
        Any = { "Ironforge's dead deserve their quiet, Durgen.", "A thane's hall, and you've filled it with noise." },
        Races = { Dwarf = { "My ancestors sleep beneath this mountain. Leave them be." } },
    },
    ["Faldrim Anvilmar"] = {
        Any = { "You carry a proud name, Anvilmar. Put it down before I take it." },
        Races = { Dwarf = { "The Anvilmar clan would turn you out for this." } },
    },
} }

B["Ruins of Lordaeron"] = { Bosses = {
    ["Viktor the Vile"] = {
        Any = { "You picked over Lordaeron's bones, Viktor." },
        Races = { Scourge = { "This was my city. You're a pest in it." } },
    },
    ["Lordaeron Captain"] = {
        Any = { "Your king is long gone, captain. Stand down." },
        Races = {
            Human = { "I'd have served beside you, once. I'm sorry, captain." },
            Scourge = { "I wore the same colors as you, captain. Before." },
        },
    },
} }

B["Excavation Site: Wetlands"] = { Bosses = {
    ["Relic Guardian"] = {
        Any = { "Whatever you're guarding, the League's taking it home." },
        Races = { Dwarf = { "The Explorers' League dug you up. I'll lay you back down." } },
    },
    ["Highland Horror"] = { Any = { "Back into the hole you crawled from." } },
} }

B["City of Dalaran"] = { Bosses = {
    ["Shade of the Archmage"] = {
        Any = { "Dalaran is ruins and you're still haunting it.", "The dome holds you in. It won't hold me back." },
        Races = { Human = { "Antonidas wouldn't want this for his city." } },
        Classes = { MAGE = { "I'd have studied under you once, archmage. Not like this." } },
    },
    ["Atrexis the Grave Knight"] = {
        Any = { "A grave knight guarding a dead city.", "Back to the grave, Atrexis. The ruins don't need you." },
        Races = { Scourge = { "Your master's knights don't scare a Forsaken." } },
    },
} }

B["Alcaz Prison"] = { Bosses = {
    ["Blazeroar"] = {
        Any = { "A fire spirit in Theramore's prison. Someone made a mistake." },
        Horde = { "Theramore couldn't hold you. I can." },
        Alliance = { "Theramore's jailers want their cell back." },
        Classes = { SHAMAN = { "I speak to fire, Blazeroar. You're not listening." } },
    },
} }

---------------------------------------------------------------------------
-- Raids
---------------------------------------------------------------------------

B["Molten Core"] = { Bosses = {
    ["Majordomo Executus"] = {
        Any = {
            "Call your master, Majordomo. I'd like a word.",
            "A steward of fire with nothing left to serve.",
            "Your lieutenants are cold now. You're next.",
            "Ragnaros keeps you on a short chain.",
        },
    },
    ["Ragnaros"] = {
        Any = {
            "Thaurissan called you up. We're sending you back down.",
            "The Firelord, stuck under a mountain.",
            "Burn all you like, Ragnaros. You still go down.",
            "You've had Blackrock in flames for centuries. Today it cools.",
            "Sulfuras looks heavy. Put it down.",
        },
        Alliance = { "Ironforge has wanted you gone since the day you woke." },
        Horde = { "Thrall's shamans say the fire weeps under you." },
        Races = {
            Dwarf = { "My kin died when you woke. I'm here to collect.", "The Dark Irons begged you into this world. I'll see you out of it." },
            Gnome = { "Every gnome alive has blown something up. Never anything this big." },
            Tauren = { "The Earth Mother's fire is warm. Yours only burns." },
        },
        Classes = {
            SHAMAN = { "The elements answer to no tyrant. Not even you.", "Fire is a spirit, not a slave. You've forgotten that." },
            MAGE = { "My fire, your fire. Let's see whose burns hotter." },
            WARRIOR = { "Swing the hammer at me. I'll stay standing." },
            PRIEST = { "Even fire burns out." },
        },
    },
} }

B["Onyxia's Lair"] = { Bosses = {
    ["Onyxia"] = {
        Any = {
            "Lady Prestor. You look different without the gown.",
            "A black dragon queen, hiding in a swamp cave.",
            "You wormed your way into Stormwind's court. There's no court down here.",
            "Your whelps hatch faster than you can count them. Doesn't matter.",
        },
        Alliance = { "Your head goes over Stormwind's gate. Bolvar will want to see it." },
        Horde = { "Your head will hang over Orgrimmar's gate.", "Rexxar told us everything about you." },
        Races = { Human = { "Marshal Windsor gave his life to show us what you were." } },
        Classes = { ROGUE = { "A noble who's really a dragon. I've met worse liars. Not many." } },
    },
} }

B["Blackwing Lair"] = { Bosses = {
    ["Nefarian"] = {
        speakers = { "Lord Victor Nefarius" },
        Any = {
            "Lord Victor Nefarius. You've hidden behind that name too long.",
            "A black dragon lord, playing with eggs at the top of a mountain.",
            "Your chromatic children are failures. So are you.",
            "Rend died for you. Did you even notice?",
            "Come down from the balcony, Nefarius.",
        },
        Alliance = { "Your head belongs beside your sister's in Stormwind." },
        Horde = { "Orgrimmar has room for your head beside your sister's." },
        Races = {
            Orc = { "You used my people as slaves for your war. The Dark Horde ends with you." },
            Human = { "Your sister ruled our court in secret. Your family ends today." },
            Dwarf = { "The Dark Irons served you and got nothing for it." },
            Troll = { "The Smolderthorn served you. Now they're dead too." },
        },
        Classes = {
            WARRIOR = { "Call out my class, Nefarian. I'll still be swinging." },
            MAGE = { "Turn my spells against me. I'll make new ones." },
            HUNTER = { "Break my bow, then. I'll still find a way." },
            DRUID = { "Force me into a cat. I'll still bite." },
            PRIEST = { "Twist my healing all you like. I'll find more." },
            ROGUE = { "Pull me to you, dragon. Saves me the walk." },
            SHAMAN = { "Corrupt my totems. I carry the spirits with me." },
            WARLOCK = { "Turn my demons loose. I'll call more." },
            PALADIN = { "Bless yourself with my power, then. The Light knows its own." },
        },
    },
    ["Vaelastrasz the Corrupt"] = {
        Any = {
            "Vaelastrasz, Nefarius did this to you. We'll make him pay.",
            "We'll end it quickly, red one. You deserve that much.",
            "Alexstrasza's flight never deserved this.",
        },
    },
    ["Razorgore the Untamed"] = {
        Any = { "Every egg you guard dies tonight.", "Nefarius's broodkeeper. Your eggs are cracking." },
    },
    ["Chromaggus"] = { Any = { "Five flights in one ugly body.", "Nefarian's favorite pet. Come on." } },
} }

B["Zul'Gurub"] = { Bosses = {
    ["Hakkar"] = {
        Any = {
            "The Soulflayer. Your priests are dead. Your blood's next.",
            "The Zandalar called for heroes. Here I am.",
            "The Gurubashi empire died for your hunger.",
            "Your Atal'ai brought you back. We'll undo it.",
        },
        Races = {
            Troll = {
                "The loa you enslaved are free today, Hakkar.",
                "My people fled your empire. Now I walk into it.",
                "Vol'jin's trolls never bowed to you.",
            },
        },
        Classes = {
            SHAMAN = { "The spirits want you gone more than I do." },
            PRIEST = { "Your blood rites end with your blood." },
            WARLOCK = { "Even I won't deal with something like you." },
        },
    },
    ["Jin'do the Hexxer"] = {
        Any = { "Jin'do, your hexes won't work on me.", "Your shades scare children. I'm no child." },
        Races = { Troll = { "A witch doctor of the Gurubashi. My grandmother would laugh at your curses." } },
    },
    ["Bloodlord Mandokir"] = {
        Any = { "Ride your raptor at me, Mandokir." },
        Races = { Troll = { "Raptor riding is a Darkspear skill too." } },
        Classes = { HUNTER = { "Nice raptor. Mine's tougher." } },
    },
    ["High Priestess Jeklik"] = { Any = { "The bat loa wants you gone, Jeklik." } },
    ["High Priest Venoxis"] = { Any = { "The snake loa turned from you, Venoxis." } },
    ["High Priestess Mar'li"] = { Any = { "Spider loa or not, you're done, Mar'li." } },
    ["High Priest Thekal"] = { Any = { "The tiger loa is waiting to have you back, Thekal." } },
    ["High Priestess Arlokk"] = { Any = { "The panther loa wants its freedom, Arlokk." } },
} }

B["Ruins of Ahn'Qiraj"] = { Bosses = {
    ["General Rajaxx"] = {
        speakers = { "Lieutenant General Andorov" },
        Any = {
            "Andorov's held this line for years. Today we break you.",
            "Rajaxx, your waves aren't enough.",
            "The qiraji general, with his army dead behind him.",
        },
        Races = { NightElf = { "You killed Valstann Staghelm. I remember." } },
    },
    ["Ossirian the Unscarred"] = { Any = { "The Unscarred. Not for long.", "Stand near a crystal, Ossirian. Go on." } },
} }

B["Temple of Ahn'Qiraj"] = { aliases = { "Ahn'Qiraj Temple", "Ahn'Qiraj" }, Bosses = {
    ["The Prophet Skeram"] = {
        Any = { "Your prophecies all end the same way. With you on the floor.", "A prophet of a god that should stay asleep." },
    },
    ["Emperor Vek'lor"] = {
        speakers = { "Emperor Vek'nilash" },
        Any = {
            "Two emperors, one throne room, no way out.",
            "The old god's favorite pets.",
            "Talk to each other all you like. Neither of you leaves.",
        },
        Races = { NightElf = { "The Scarab Wall held you for a thousand years. I'm finishing what it started." } },
    },
    ["C'Thun"] = {
        speakers = { "Eye of C'Thun" },
        Any = {
            "Whisper all you like. I'm not listening.",
            "An old god with a single eye. I'll take that eye.",
            "Ahn'Qiraj was built to serve you. It's coming down.",
        },
        Races = {
            NightElf = { "Our people sealed you behind a wall. We should have finished you then." },
            Tauren = { "The Earth Mother didn't make you. You don't belong in her world." },
        },
        Classes = {
            PRIEST = { "Your whispers are the ugliest prayers I've ever heard." },
            MAGE = { "Every book I read said never come here. Here I am." },
        },
    },
} }

B["Naxxramas"] = { Bosses = {
    ["Kel'Thuzad"] = {
        Any = {
            "You founded a cult and buried a kingdom, Kel'Thuzad.",
            "You were a mage of Dalaran once. Look at you now.",
            "Your necropolis floats over the Plaguelands. Today it falls.",
            "All your cults, all your plague, and it comes down to us.",
        },
        Alliance = { "Lordaeron's survivors sent me with a message." },
        Horde = { "The Dark Lady wants you dead more than anyone." },
        Races = {
            Scourge = { "I served your plague once. Now I'm here to end it.", "You made me what I am. I'm here to show you what that is." },
            Human = { "My family died of your plague. Every one of them." },
        },
        Classes = {
            MAGE = { "You shamed every mage who ever studied in Dalaran." },
            PRIEST = { "Lie down, lich. It's long past time." },
            PALADIN = { "The Light has waited a long time for you." },
        },
    },
    ["Highlord Mograine"] = {
        Any = { "The Ashbringer's bearer, made a horseman.", "Your son betrayed you, Mograine. Now your master has." },
        Classes = { PALADIN = { "You were the greatest paladin of your day. I'll set you free." } },
    },
    ["Thane Korth'azz"] = {
        Any = { "Your hammer used to serve Ironforge, Korth'azz." },
        Races = { Dwarf = { "A thane of Ironforge in the Scourge's armor. Let me bring you home." } },
    },
    ["Sir Zeliek"] = { Any = { "Zeliek, you still pray. I can hear it." } },
} }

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
            "Mulgore is far away, but its spirits walk with me.",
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

---------------------------------------------------------------------------
-- Every other boss: its own lines
---------------------------------------------------------------------------

local MORE = {
    ["Ragefire Chasm"] = {
        ["Bazzalan"] = {
            Any = { "Bazzalan, the Blade's satyr. Back to whatever forest spat you out.", "A satyr under Orgrimmar. Someone left the door open.", "Your poisons won't help you now, satyr." },
            Races = { Orc = { "My people know satyrs. We know how to put them down." } },
        },
        ["Oggleflint"] = {
            Any = { "Oggleflint, chief of a cave full of troggs.", "Of all the cities to dig under, you chose Orgrimmar.", "Troggs don't belong this close to the warchief." },
        },
    },
    ["Wailing Caverns"] = {
        ["Verdan the Everliving"] = {
            Any = { "Verdan. A living tree, poisoned by the Fang.", "Everliving? We'll see about that.", "The caverns' sickness grew roots in you." },
            Classes = { DRUID = { "You were green and good once, Verdan." } },
        },
        ["Skum"] = { Any = { "Skum. The thunder lizard the Fang twisted.", "Big, slow and swimming in poison.", "Even your scales look sick, Skum." } },
        ["Kresh"] = { Any = { "Kresh. The old turtle of the caverns.", "Slow and steady won't save you, Kresh.", "Pull your head in or lose it, Kresh." } },
    },
    ["The Deadmines"] = {
        ["Rhahk'Zor"] = { Any = { "Rhahk'Zor, the Brotherhood's hired ogre.", "VanCleef pays you in what, exactly?", "You guard a tunnel for a man who'd sell you tomorrow." } },
        ["Sneed"] = { Any = { "Sneed, out of the shredder and into trouble.", "A goblin lumber boss working for thieves.", "Your shredder's scrap, Sneed. You're next." } },
        ["Sneed's Shredder"] = { Any = { "Get out of that shredder, Sneed.", "A goblin timber machine, cutting the wrong wood today.", "I'll take that saw arm as a trophy." } },
        ["Gilnid"] = { Any = { "Gilnid, the smelter in the dark.", "You melt down Westfall's iron for thieves.", "The foundry's going cold, Gilnid." } },
        ["Captain Greenskin"] = { Any = { "Greenskin. A goblin captain with a hired crew.", "Your ship's not sailing, captain.", "Every pirate dreams of a big score. Yours ends here." } },
        ["Cookie"] = { Any = { "Cookie, put down the ladle.", "The Brotherhood's cook. I hope dinner was good.", "You've been throwing food at us, murloc. That's enough." } },
    },
    ["Shadowfang Keep"] = {
        ["Baron Silverlaine"] = {
            Any = { "Silverlaine. Your keep was taken from you. I'm sorry for that.", "The baron of Shadowfang, still haunting his own hall.", "Rest, Silverlaine. This isn't your fight anymore." },
            Races = { Human = { "You were a lord of Lordaeron. You deserved a better end." } },
        },
        ["Commander Springvale"] = {
            Any = { "Springvale. A paladin who lost the Light.", "Your loyalty went to the wrong master, commander.", "You serve Arugal now? What a fall." },
            Classes = { PALADIN = { "You swore the same oaths I did, Springvale. Remember them." } },
        },
        ["Wolf Master Nandos"] = {
            Any = { "Nandos, call off your wolves.", "Arugal's kennel keeper.", "Your pack's thinner than it was." },
            Classes = { HUNTER = { "A hunter who leashes curses. Shameful." } },
        },
        ["Fenrus the Devourer"] = { Any = { "Fenrus. The biggest of Arugal's wolves.", "You'll go hungry tonight, Fenrus.", "Devourer? Not of me." } },
        ["Odo the Blindwatcher"] = { Any = { "Odo. A watchman who sees nothing.", "Blind and loyal to a madman.", "You can't see me coming, Odo. That's the point." } },
        ["Razorclaw the Butcher"] = { Any = { "Razorclaw. The keep's butcher, by trade and by habit.", "Drop the cleaver, butcher.", "You've cut your last cut of meat." } },
        ["Rethilgore"] = {
            Any = { "Rethilgore. Jailer of the keep's cells.", "Your prisoners are walking free today.", "Keys, Rethilgore. Hand them over." },
            Horde = { "The Forsaken in your cells are going home." },
        },
    },
    ["The Stockade"] = {
        ["Targorr the Dread"] = { Any = { "Targorr. They say you're the worst in here.", "Stormwind locked you up for good reason.", "Dread? I've seen scarier things in Westfall." } },
        ["Hamhock"] = { Any = { "Hamhock. You eat better in prison than most in Westfall.", "Riot leader? You're a bully with keys.", "Sit down, Hamhock." } },
        ["Dextren Ward"] = { Any = { "Dextren Ward. A killer in a nice cell.", "The courts let you live. I'm not the courts.", "Your riot was a mistake, Ward." } },
        ["Bruegal Ironknuckle"] = {
            Any = { "Bruegal. The quiet one in the back cell.", "Ironknuckle. Let's see how iron.", "You've been waiting for someone to come by. Here I am." },
            Races = { Dwarf = { "A dwarf behind Stormwind's bars. Shameful." } },
        },
    },
    ["Blackfathom Deeps"] = {
        ["Gelihast"] = { Any = { "Gelihast, king of the deep murlocs.", "Your tribe's gone quiet, Gelihast.", "The Twilight's Hammer used you. Now I'm done with you." } },
        ["Lady Sarevess"] = {
            Any = { "Lady Sarevess. Not a lady, by any measure.", "Your arrows are wasted on me, naga.", "Azshara's children, crawling through our ruins." },
            Races = { NightElf = { "The naga were Highborne once. You've fallen a long way." } },
        },
        ["Baron Aquanis"] = {
            Any = { "Aquanis. A water spirit bound by cultists.", "The Twilight's Hammer chained you here. I'll set you free.", "Back to the sea, Aquanis." },
            Classes = { SHAMAN = { "Water, you don't belong to them." } },
        },
        ["Ghamoo-ra"] = { Any = { "Ghamoo-ra. The biggest turtle I've ever seen.", "You've been chewing on travelers, Ghamoo-ra.", "That shell won't protect you forever." } },
        ["Old Serra'kis"] = { Any = { "Old Serra'kis. The deep's oldest shark.", "Circle all you like. I'm still here.", "You've eaten your last diver, Serra'kis." } },
        ["Lorgus Jett"] = { Any = { "Lorgus Jett, a cultist with a hammer to swing.", "The Twilight's Hammer sent its best? Really?", "Pray to your masters, Jett. They're not answering." } },
    },
    ["Gnomeregan"] = {
        ["Grubbis"] = {
            Any = { "Grubbis. A trogg in the city's halls.", "Your troggs crawled out of the deep. I'll push you back in.", "Grubbis, you're standing on gnome streets." },
            Races = { Gnome = { "Get your filthy hands off our tunnels, Grubbis." } },
        },
        ["Viscous Fallout"] = {
            Any = { "Viscous Fallout. That's what Thermaplugg's poison became.", "A living puddle of the city's ruin.", "Slither all you like. You're still just poison." },
            Races = { Gnome = { "My city's poison, crawling around on its own. Disgusting." } },
        },
        ["Electrocutioner 6000"] = {
            Any = { "Electrocutioner 6000. Gnome-built, and turned against gnomes.", "I'll pull your plug, machine.", "Sparks don't scare me." },
            Races = { Gnome = { "I know who built you. They'd want you switched off." } },
        },
        ["Crowd Pummeler 9-60"] = { Any = { "Crowd Pummeler. Built for riots, not for me.", "A machine for knocking heads.", "Nine-sixty. Let's count you down to zero." } },
        ["Dark Iron Ambassador"] = {
            Any = { "The Dark Iron Ambassador, here to sign a treaty with troggs.", "Thaurissan's man in Gnomeregan.", "Your embassy is closing, ambassador." },
            Races = { Dwarf = { "Dark Iron. You're a long way from your mountain." }, Gnome = { "You helped ruin my home, ambassador." } },
        },
    },
    ["Razorfen Kraul"] = {
        ["Agathelos the Raging"] = {
            Any = { "Agathelos. A boar spirit, raging in its thorns.", "Calm down, Agathelos. Or don't.", "Your rage won't last longer than me." },
            Races = { Tauren = { "The quilboar worship you. My people won't." } },
        },
        ["Overlord Ramtusk"] = { Any = { "Ramtusk, overlord of a thorn heap.", "Your guards are down, Ramtusk.", "All tusk and no sense, Ramtusk." } },
        ["Death Speaker Jargba"] = { Any = { "Jargba, the quilboar's death speaker.", "Speak for the dead all you like. You're joining them.", "Your dark magic came from somewhere. I'll find out where." } },
        ["Blind Hunter"] = {
            Any = { "A hunter that can't see. Fitting for a cave.", "Go on, sniff me out.", "Blind and hungry. A bad mix." },
            Classes = { HUNTER = { "I hunt with my eyes open." } },
        },
        ["Earthcaller Halmgar"] = {
            Any = { "Halmgar, the quilboar's earthcaller.", "Your stone spirits answer to the wrong master.", "Call the earth all you like, Halmgar." },
            Classes = { SHAMAN = { "The earth doesn't belong to you, Halmgar." } },
        },
        ["Aggem Thorncurse"] = {
            Any = { "Aggem Thorncurse, keeper of the Razorfen's curse.", "Your thorns end with you.", "Thorns and curses. That's all the quilboar have." },
            Horde = { "The Crossroads sent word about you, Thorncurse." },
        },
        ["Roogug"] = { Any = { "Roogug. A geomancer with nothing to say.", "Your stone magic stops here.", "Roogug, you'll make a fine warning to the rest." } },
    },
    ["Razorfen Downs"] = {
        ["Tuten'kash"] = { Any = { "Tuten'kash. The Scourge's spider, woken by a gong.", "Someone rang the gong. You came. Now go.", "Eight legs, one way out." } },
        ["Mordresh Fire Eye"] = {
            Any = { "Mordresh. A quilboar lich, burning cold.", "The Scourge gave you an eye of fire. I'll put it out.", "Your fire's the last thing left of you, Mordresh." },
            Classes = { PRIEST = { "Lie down, Mordresh. Your death's long overdue." } },
        },
        ["Glutton"] = { Any = { "Glutton. You earned the name.", "You've eaten enough for a lifetime.", "Big and sick. Let's end it." } },
        ["Ragglesnout"] = { Any = { "Ragglesnout, the Scourge's quilboar pet.", "You sold your tribe for a cold master.", "Come out of the barrow, Ragglesnout." } },
    },
    ["Scarlet Monastery"] = {
        ["Houndmaster Loksey"] = {
            Any = { "Loksey, call your dogs off.", "The Crusade's hounds are finished.", "A man who trains dogs to hunt people." },
            Races = { Scourge = { "Your hounds have chased my kind for years. No more." } },
        },
        ["Bloodmage Thalnos"] = {
            Any = { "Thalnos. A bloodmage the Crusade raised itself.", "Even the Scarlets couldn't keep you dead.", "Your blood magic smells of the grave, Thalnos." },
            Classes = { MAGE = { "Blood magic. You gave up everything Dalaran taught." } },
        },
        ["High Inquisitor Fairbanks"] = { Any = { "Fairbanks. The Crusade's own prisoner.", "Inquisitor, you've been left down here a long while.", "They buried you under the cathedral. I'll leave you there." } },
    },
    ["Uldaman"] = {
        ["Galgann Firehammer"] = {
            Any = { "Firehammer. A Dark Iron digging in the wrong vault.", "Thaurissan sent you looking for titan secrets.", "Your digging's done, Galgann." },
            Races = { Dwarf = { "The Dark Irons will never learn where we came from." } },
        },
        ["Grimlok"] = { Any = { "Grimlok, the troggs' stone king.", "Your troggs broke into a titan vault. Bad idea.", "Grimlok. Out of the dark and into my way." } },
        ["Obsidian Sentinel"] = { Any = { "A titan guardian of black stone.", "Your makers left you behind, Sentinel.", "Cracks in obsidian. I see them." } },
        ["Revelosh"] = {
            Any = { "Revelosh. A trogg shaman with titan treasures in his pockets.", "Hand over what you stole, Revelosh.", "Your stolen tablets come back with me." },
            Races = { Dwarf = { "The League wants those tablets back, Revelosh." } },
        },
        ["Ancient Stone Keeper"] = { Any = { "The stone keeper. Old as the vault.", "Keep your stones. I'm here for the door.", "You've waited a long time for someone to fight." } },
        ["Baelog"] = {
            Any = { "Baelog. The Explorers' League lost you a while ago.", "Your team's scattered, Baelog.", "You dug too deep, Baelog." },
            Races = { Dwarf = { "A League man, gone wrong in the dark." } },
        },
    },
    ["Zul'Farrak"] = {
        ["Gahz'rilla"] = {
            Any = { "Gahz'rilla. A hydra worth a sacred mallet.", "The gong called you, Gahz'rilla. It called me too.", "Ice breath doesn't scare me." },
            Classes = { HUNTER = { "A hydra this size would make a fine trophy." } },
        },
        ["Witch Doctor Zum'rah"] = {
            Any = { "Zum'rah. You raise the dead out of the sand.", "Your graveyard's empty now.", "Zum'rah, your zombies fall apart in the sun." },
            Races = { Troll = { "Real witch doctors heal their people, Zum'rah." } },
        },
        ["Hydromancer Velratha"] = {
            Any = { "Velratha, keeper of the sacred pool.", "Your water won't hide you.", "The pool's keeper, out of her depth." },
            Classes = { SHAMAN = { "Water answers me too, Velratha." } },
        },
        ["Antu'sul"] = { Any = { "Antu'sul. The Sandfury's basilisk master.", "Your pets are stone and dust.", "Come out of your pit, Antu'sul." } },
        ["Shadowpriest Sezz'ziz"] = {
            Any = { "Sezz'ziz. A shadow priest of the Sandfury.", "Your shadows won't save you.", "Sezz'ziz, the dark has no favorites." },
            Classes = { PRIEST = { "Your prayers go to the wrong gods, Sezz'ziz." } },
        },
        ["Nekrum Gutchewer"] = {
            Any = { "Nekrum. A troll who eats the dead.", "Gutchewer. You earned that name the wrong way.", "Your meals are over, Nekrum." },
            Races = { Troll = { "No troll should sink as low as you." } },
        },
        ["Theka the Martyr"] = { Any = { "Theka. Martyr of what, exactly?", "Your scarabs scatter like dust.", "You'll get your martyrdom today, Theka." } },
        ["Ruuzlu"] = { Any = { "Ruuzlu, the chief's bodyguard.", "Your chief's next, Ruuzlu.", "Step aside or fall, Ruuzlu." } },
    },
    ["Maraudon"] = {
        ["Celebras the Cursed"] = {
            Any = { "Celebras, son of Zaetar. You're cursed, not lost.", "Let me break the curse the hard way.", "Zaetar's son, chained to his father's tomb." },
            Races = { NightElf = { "Cenarius's grandson, cursed in a cave. I'll end it." } },
            Classes = { DRUID = { "Zaetar's son. I'll set you free." } },
        },
        ["Noxxion"] = {
            Any = { "Noxxion. Maraudon's poison, given a body.", "You're what's left when the springs go bad.", "Ooze all you like, Noxxion." },
            Classes = { DRUID = { "This poison is your doing, Noxxion." } },
        },
        ["Razorlash"] = { Any = { "Razorlash. A walking thorn bush.", "You've grown too big for these caves.", "Thorns and teeth. Come on, Razorlash." } },
        ["Lord Vyletongue"] = {
            Any = { "Vyletongue. A satyr lord in Zaetar's tomb.", "The satyr don't belong in Maraudon.", "Your tongue's the only thing vile here that talks." },
            Races = { NightElf = { "Satyrs were our people once. You shame the memory." } },
        },
        ["Tinkerer Gizlock"] = {
            Any = { "Gizlock. A goblin mining what isn't his.", "Put the gadgets down, tinkerer.", "Your bombs won't buy you an exit." },
            Races = { Gnome = { "Goblin engineering. Loud and badly made." } },
        },
        ["Rotgrip"] = { Any = { "Rotgrip. An old crocolisk in rotten water.", "Your jaws are bigger than your brain.", "The springs will be cleaner without you." } },
        ["Landslide"] = {
            Any = { "Landslide. A rock that doesn't know when to stop.", "Theradras made you. I'll unmake you.", "Roll at me, Landslide. Go on." },
            Classes = { SHAMAN = { "Earth, you've been bent to her will." } },
        },
    },
    ["Sunken Temple"] = {
        ["Atal'alarion"] = { Any = { "Atal'alarion. The temple's old guardian.", "The Atal'ai locked you down here for a reason.", "You've kept the statues long enough." } },
        ["Dreamscythe"] = {
            Any = { "Dreamscythe. A green dragon lost to the Nightmare.", "Eranikus's guard, twisted like him.", "Your dreams have turned to rot, Dreamscythe." },
            Classes = { DRUID = { "The Dream is sick, and you're part of the sickness." } },
        },
        ["Weaver"] = {
            Any = { "Weaver. Another of Ysera's dragons, gone wrong.", "The Nightmare got to you first.", "Weave all you like. It unravels today." },
            Races = { NightElf = { "Ysera's flight guarded our dreams. Now look at you." } },
        },
        ["Morphaz"] = { Any = { "Morphaz. The dragon guard of the temple.", "You serve a sleeping shade.", "Wake up from the Nightmare, Morphaz." } },
        ["Hazzas"] = { Any = { "Hazzas. One more green dragon gone dark.", "The Emerald Dream sent you once. It wants you back.", "Your watch is over, Hazzas." } },
        ["Ogom the Wretched"] = {
            Any = { "Ogom, one of Jammal'an's priests.", "The Atal'ai picked a wretched one.", "Your blood prayers stop here, Ogom." },
            Races = { Troll = { "Hakkar's priests don't speak for the trolls." } },
        },
    },
    ["Blackrock Depths"] = {
        ["Lord Incendius"] = {
            Any = { "Incendius, keeper of the Black Anvil.", "Ragnaros's smith. Your fire's cooling.", "The anvil goes quiet after you, Incendius." },
            Races = { Dwarf = { "Dark Iron weapons are forged on your anvil. Not anymore." } },
            Classes = { SHAMAN = { "Fire spirit, your master is a tyrant." } },
        },
        ["General Angerforge"] = {
            Any = { "General Angerforge, your army's half dead already.", "The Dark Iron army ends with its general.", "Call your reserves, general. They won't help." },
            Races = { Dwarf = { "Our clans fought yours for centuries. This is one more battle." } },
        },
        ["Golem Lord Argelmach"] = {
            Any = { "Argelmach. Your golems won't save you.", "A dwarf who'd rather build friends than make them.", "Your workshop's closing, Argelmach." },
            Races = { Gnome = { "Your golems are clumsy. I'd have done better." } },
        },
        ["Ambassador Flamelash"] = {
            Any = { "Flamelash. Ragnaros's ambassador.", "An ambassador of fire, with no one left to talk to.", "Your runes are going dark, Flamelash." },
            Classes = { SHAMAN = { "The fire speaks through you. I'll silence it." } },
        },
        ["Magmus"] = { Any = { "Magmus. The giant at the emperor's door.", "Your fists are molten. Mine are angry.", "Step aside, Magmus." } },
        ["Lord Roccor"] = { Any = { "Roccor. A rock lord at the bottom of the mountain.", "You've been guarding the depths long enough.", "Crumble, Roccor." } },
        ["Bael'Gar"] = {
            Any = { "Bael'Gar. The fire giant the Dark Irons keep in a pit.", "Your heat won't stop me.", "A giant in a hole. Stay there." },
            Races = { Dwarf = { "The Dark Irons chained you here. I'll unchain you the hard way." } },
        },
        ["Phalanx"] = { Any = { "Phalanx, the emperor's iron guard.", "A wall that walks. Let's see it fall.", "You guard a tavern. Some job." } },
        ["Hurley Blackbreath"] = {
            Any = { "Hurley, put down the stolen ale.", "Blackbreath. You smell like the brewery.", "A thief in a tavern. How original." },
            Races = { Dwarf = { "Stealing Thunderbrew's secrets? That's a crime in Ironforge." } },
        },
        ["Fineous Darkvire"] = { Any = { "Darkvire. Your foundry's closing today.", "The emperor's architect, building with slaves.", "Fineous, step back from the forge." } },
        ["High Interrogator Gerstahn"] = {
            Any = { "Gerstahn. The emperor's torturer.", "Every cell in this prison opens after you.", "Your questions are done, interrogator." },
            Races = { Dwarf = { "Your questions broke good dwarves. Here's mine." } },
        },
        ["Plugger Spazzring"] = { Any = { "Plugger, the Grim Guzzler's barkeep.", "Shut the tap, Plugger.", "Bad ale and worse company." } },
        ["Houndmaster Grebmar"] = { Any = { "Grebmar, call off the hounds.", "Your core hounds aren't hounds. They're fire with teeth.", "The emperor's kennel master. Not for long." } },
    },
    ["Blackrock Spire"] = {
        ["Pyroguard Emberseer"] = {
            Any = { "Emberseer. Fire bound by Blackhand's orcs.", "Break your chains. I'll break the rest.", "Your keepers are dead, Emberseer." },
            Classes = { SHAMAN = { "They bound you, Emberseer. I'll free you." } },
        },
        ["The Beast"] = {
            Any = { "The Beast. Nefarian's pet of the spire.", "Big, hot and hungry. Come on.", "You've been chained up here too long." },
            Classes = { HUNTER = { "I've tamed worse. Well, almost." } },
        },
        ["Overlord Wyrmthalak"] = { Any = { "Wyrmthalak, overlord of the lower spire.", "Your drakes won't come to help you.", "The spire's lower halls are ours now." } },
        ["Highlord Omokk"] = { Any = { "Omokk. An ogre lord on a pile of rocks.", "Come down from your throne, Omokk.", "The Spirestone ogres answer to you? Not for long." } },
        ["War Master Voone"] = {
            Any = { "Voone, war master of the Smolderthorn.", "Your trolls bowed to a black dragon.", "Your axes won't save you, Voone." },
            Races = { Troll = { "Smolderthorn. You sold your tribe to Nefarian." } },
        },
        ["Mother Smolderweb"] = { Any = { "Smolderweb. The spire's spider queen.", "Your brood's burning, mother.", "I've had enough of webs for one day." } },
        ["Halycon"] = {
            Any = { "Halycon. Rend's wolf mother.", "Your pups are gone, Halycon.", "A fine wolf with a bad master." },
            Races = { Orc = { "Orc wolves deserve better masters than Rend." } },
        },
        ["Gizrul the Slavener"] = { Any = { "Gizrul. Halycon's son, and twice as mean.", "Avenge your mother, then. Try.", "Your pack ends with you." } },
        ["Shadow Hunter Vosh'gajin"] = {
            Any = { "Vosh'gajin, a shadow hunter who serves dragons.", "Your loa won't help you here.", "Hex me if you can, Vosh'gajin." },
            Races = { Troll = { "Real shadow hunters serve Vol'jin." } },
        },
        ["Solakar Flamewreath"] = { Any = { "Solakar, keeper of the rookery.", "Your eggs won't hatch today.", "Flamewreath. Fire won't save the brood." } },
        ["Gyth"] = {
            Any = { "Gyth. Rend's drake, carrying a coward.", "Come down, Gyth. Bring your rider.", "A drake with a fool on its back." },
            Classes = { HUNTER = { "A chromatic drake. I'd love to have the scales." } },
        },
        ["Quartermaster Zigris"] = { Any = { "Zigris, the spire's quartermaster.", "Your stores are ours now.", "Keep count, Zigris. You're one short." } },
    },
    ["Dire Maul"] = {
        ["Cho'Rush the Observer"] = { Any = { "Cho'Rush, the king's watcher.", "Watch closely, Cho'Rush. This is how it ends.", "The ogre with a wizard's tricks." } },
        ["Captain Kromcrush"] = { Any = { "Kromcrush, captain of the gordok guard.", "Call your guards, captain. They won't help.", "Your king's next, captain." } },
        ["Tendris Warpwood"] = {
            Any = { "Tendris Warpwood. An ancient poisoned by the Highborne's greed.", "Your roots are rotten, ancient.", "The Warpwood ends with you, Tendris." },
            Races = { NightElf = { "The ancients fought for us. You've forgotten." } },
            Classes = { DRUID = { "You were a protector once, Tendris." } },
        },
        ["Illyanna Ravenoak"] = {
            Any = { "Ravenoak, a Highborne ghost with a bow.", "Your arrows can't touch me.", "Your bird won't save you, Illyanna." },
            Races = { NightElf = { "A Highborne archer. You chose the wrong queen." } },
        },
        ["Magister Kalendris"] = {
            Any = { "Kalendris. A magister of shadows.", "The Highborne's last sorcerers, rotting in their library.", "Your spells are older than they are useful." },
            Classes = { MAGE = { "Your magic's old and hungry. Mine's not." } },
        },
        ["Lethtendris"] = { Any = { "Lethtendris. The Highborne witch at the gate.", "Your shadow magic leaked into the courtyard.", "Out of the way, Lethtendris." } },
        ["Zevrim Thornhoof"] = {
            Any = { "Zevrim Thornhoof. A satyr at an altar of blood.", "Your sacrifices stop today.", "Thornhoof. Your hooves won't carry you out." },
            Races = { NightElf = { "A satyr in Eldre'Thalas. The Highborne made you." } },
        },
        ["Hydrospawn"] = {
            Any = { "Hydrospawn. Water with a temper.", "The fountain spits you out.", "Splash all you like." },
            Classes = { SHAMAN = { "Water, you've been twisted." } },
        },
        ["Guard Mol'dar"] = { Any = { "Mol'dar. A gordok guard with a tribute coming.", "Step aside, Mol'dar.", "Your king won't thank you for this." } },
        ["Guard Slip'kik"] = { Any = { "Slip'kik. Slippery name. Slow guard.", "Back to your post. Oh, too late.", "You guard the hall like a sleeping ox." } },
        ["Stomper Kreeg"] = { Any = { "Stomper Kreeg, the king's brewmaster.", "Pour me something, Kreeg. Then fall down.", "Kreeg, your ale's the best thing about this place." } },
        ["Guard Fengus"] = { Any = { "Fengus. Big club, small mind.", "The tribute's ours, Fengus.", "Fall over quietly, Fengus." } },
    },
    ["Stratholme"] = {
        ["Ramstein the Gorger"] = {
            Any = { "Ramstein. The Scourge's abomination at the gate.", "Stitched together from a city's dead.", "Your hooks won't hold me, Ramstein." },
            Classes = { PALADIN = { "Every piece of you was a person once." } },
        },
        ["Magistrate Barthilas"] = {
            Any = { "Barthilas. The magistrate of a dead city.", "The Scourge kept you in office. Strange choice.", "Your court's adjourned, magistrate." },
            Races = { Human = { "You judged this city once. Now I judge you." } },
        },
        ["Baroness Anastari"] = {
            Any = { "Anastari. A banshee in the baron's house.", "Your wail doesn't scare me.", "Out of my head, baroness." },
            Races = { Scourge = { "The Dark Lady would be ashamed of you, banshee." } },
        },
        ["Nerub'enkan"] = { Any = { "Nerub'enkan. A nerubian far from home.", "Your ziggurat falls next.", "Eight legs and no heart." } },
        ["Maleki the Pallid"] = {
            Any = { "Maleki. Pale and cold.", "Your frost won't hold me.", "Pallid's the word for you, Maleki." },
            Classes = { MAGE = { "Frost magic in a dead man's hands. Wasted." } },
        },
        ["Archivist Galford"] = {
            Any = { "Galford. You burn books for a crusade.", "The archives burn with you.", "Put down the torch, archivist." },
            Classes = { MAGE = { "Burning a library? You're beneath contempt." } },
        },
        ["Cannon Master Willey"] = {
            Any = { "Willey, stop firing that cannon.", "The Scarlet bastion's last gunner.", "Your cannon's empty, Willey." },
            Races = { Dwarf = { "I know cannons, Willey. Yours is poorly kept." } },
        },
        ["Timmy the Cruel"] = { Any = { "Timmy. Not a name I expected to fear.", "Timmy the Cruel. Let's see how cruel.", "You crawled out of the market, Timmy. Crawl back." } },
        ["Hearthsinger Forresten"] = {
            Any = { "Forresten. A singer with nothing left to sing.", "Your song stopped when the city fell.", "Sing your last, Forresten." },
            Races = { Human = { "You sang for Stratholme once. Rest now." } },
        },
        ["The Unforgiven"] = {
            Any = { "The Unforgiven. Stratholme's soldiers, still holding the line.", "Whatever you did, it's over.", "Your guilt has kept you here long enough." },
            Classes = { PALADIN = { "The Light can forgive you even if Stratholme can't." } },
        },
        ["Malor the Zealous"] = {
            Any = { "Malor. A Scarlet zealot, raving to the end.", "Your zeal burned out.", "The Crusade's last fanatic in this city." },
            Races = { Scourge = { "You'd burn me twice if you could, Malor." } },
        },
    },
    ["Scholomance"] = {
        ["Ras Frostwhisper"] = {
            Any = { "Frostwhisper. You made yourself a lich and lost your heart.", "The cold one in the tower. Come down.", "Your frost won't save your school, Ras." },
            Classes = { MAGE = { "You studied ice until it ate you." } },
        },
        ["Kirtonos the Herald"] = { Any = { "Kirtonos. The school's gargoyle herald.", "You came at the blood's call. Big mistake.", "Wings, claws and bad timing." } },
        ["Jandice Barov"] = {
            Any = { "Jandice Barov. Your family sold Caer Darrow.", "Illusions won't help you, Jandice.", "Which one's the real you? Doesn't matter." },
            Races = { Human = { "The Barovs betrayed Lordaeron for a little power." } },
        },
        ["Lord Alexei Barov"] = {
            Any = { "Alexei Barov. Lord of a house of necromancers.", "Your family's line ends in this room.", "Lord of nothing, Barov." },
            Races = { Scourge = { "You sold your people's lives, Barov. I'm one of them." } },
        },
        ["Lady Illucia Barov"] = { Any = { "Illucia. Lady of a ruined house.", "The Barov fortune is ash.", "Your family's buried. You're next." } },
        ["Instructor Malicia"] = {
            Any = { "Malicia. The school's harshest teacher.", "Teach me something, Malicia. You won't.", "Class is over, instructor." },
            Classes = { PRIEST = { "You taught death to children." } },
        },
        ["Doctor Theolen Krastinov"] = { Any = { "Krastinov. The butcher of Caer Darrow.", "Doctor, you're the patient today.", "Put down the knives, Krastinov." } },
        ["Lorekeeper Polkelt"] = {
            Any = { "Polkelt. Keeper of the school's foul books.", "Your lessons are over.", "Your library's going in the fire, Polkelt." },
            Classes = { MAGE = { "Some books should never be read. Yours are first." } },
        },
        ["The Ravenian"] = { Any = { "The Ravenian. Sewn together in a school basement.", "You were someone's homework.", "Come out of the pit." } },
        ["Rattlegore"] = {
            Any = { "Rattlegore. A pile of bones with a temper.", "Rattle all you want.", "Your bones come apart today." },
            Classes = { PRIEST = { "Bones belong in the earth." } },
        },
        ["Marduk Blackpool"] = { Any = { "Marduk. A death knight on guard.", "Your blade's cold, Marduk.", "Back to the dark, knight." } },
        ["Vectus"] = { Any = { "Vectus. You breed the plague in jars.", "Your hatchlings die with you.", "Your lab's closing, Vectus." } },
    },
    ["Hall of Thanes"] = {
        ["Plunder"] = {
            Any = { "A grave robber in a thane's hall.", "Put back what you took, Plunder.", "Your pockets are full of dead men's things." },
            Races = { Dwarf = { "You rob my ancestors' graves. I'll bury you with them." } },
        },
        ["Infurnus"] = {
            Any = { "Infurnus. Fire in a hall built for stone.", "Burn out, Infurnus.", "Too hot for a tomb." },
            Classes = { SHAMAN = { "Fire spirit, you've lost your way." } },
        },
        ["Magmatus"] = {
            Any = { "Magmatus. Molten rock walking the halls.", "Cool down, Magmatus.", "A hall of the dead is no place for you." },
            Races = { Dwarf = { "The forge belongs to us, not to you." } },
        },
    },
    ["Ruins of Lordaeron"] = {
        ["Witherfang"] = { Any = { "Witherfang. A beast in a dead city.", "You've fed on Lordaeron's leftovers.", "Your fangs are worn, Witherfang." } },
        ["The Abandoned"] = {
            Any = { "The Abandoned. Left behind when the city fell.", "Nobody came for you. I'm sorry.", "Rest now. The city's gone." },
            Races = { Scourge = { "I know what it is to be left behind." } },
        },
        ["Bjork"] = { Any = { "Bjork. Big, loud and in my way.", "Out of the ruins, Bjork.", "These ruins aren't yours, Bjork." } },
        ["Rath'mael"] = { Any = { "Rath'mael. Something old in Lordaeron's ruins.", "Whatever you are, the ruins don't want you.", "Your shadows don't scare me, Rath'mael." } },
        ["The Butcher"] = { Any = { "The Butcher. Lordaeron had enough of those.", "Your hooks and knives end here.", "Every city has a butcher. This one's done." } },
        ["The Baron"] = {
            Any = { "The Baron. A lord of nothing, in ruins.", "Your title died with your city.", "Get off your ruined throne, Baron." },
            Races = { Human = { "Lordaeron's nobles had better heirs than you." } },
        },
    },
    ["Excavation Site: Wetlands"] = {
        ["Saltspine"] = { Any = { "Saltspine. Something from the marsh water.", "Back to the bog, Saltspine.", "Spines and salt. Neither scares me." } },
        ["Shadetooth"] = { Any = { "Shadetooth. A creature of the dig's dark corners.", "Out of the shadows, Shadetooth.", "Your teeth are the only sharp thing about you." } },
    },
    ["Molten Core"] = {
        ["Lucifron"] = { Any = { "Lucifron. The first of Ragnaros's lieutenants.", "Your curses won't stop us.", "Your doom is coming, Lucifron." } },
        ["Magmadar"] = {
            Any = { "Magmadar. Ragnaros's core hound.", "Lava for blood and fear for breath.", "Howl all you like, Magmadar." },
            Classes = { HUNTER = { "I've calmed angrier beasts than you." } },
        },
        ["Gehennas"] = { Any = { "Gehennas. A flamewaker with a bad curse.", "Your rain of fire won't stop me.", "Ragnaros's servants all look the same." } },
        ["Garr"] = {
            Any = { "Garr. The Firelord's earth elemental, with a crowd of friends.", "Your firesworn won't save you.", "Rock and fire, Garr. Neither lasts." },
            Classes = { SHAMAN = { "You were rock once, Garr. Ragnaros burned it out of you." } },
        },
        ["Baron Geddon"] = {
            Any = { "Geddon. The living bomb.", "Burn as bright as you like. You still go out.", "Geddon, your storm's nearly spent." },
            Classes = { SHAMAN = { "Fire and air, twisted together. I'll pull you apart." } },
        },
        ["Shazzrah"] = {
            Any = { "Shazzrah. A flamewaker who thinks he's a mage.", "Teleport around all you like, Shazzrah.", "Your tricks won't save you, Shazzrah." },
            Classes = { MAGE = { "Your arcane magic is sloppy, Shazzrah." } },
        },
        ["Sulfuron Harbinger"] = { Any = { "Sulfuron. The harbinger of a fire god.", "Your priests are dead. Your god is next.", "Harbinger, your message doesn't need delivering." } },
        ["Golemagg the Incinerator"] = { Any = { "Golemagg. A giant with two hounds and no sense.", "Incinerator? You'll go out like a candle.", "Your core ragers won't save you." } },
    },
    ["Blackwing Lair"] = {
        ["Broodlord Lashlayer"] = { Any = { "Lashlayer. The broodlord at the gate.", "Your suppression room's quiet now.", "Nefarian's doorman." } },
        ["Firemaw"] = { Any = { "Firemaw. One of Nefarian's black drakes.", "Flap your wings all you like, Firemaw.", "Black drake. Same fate as the rest." } },
        ["Ebonroc"] = { Any = { "Ebonroc. Nefarian's second drake.", "Your shadow won't heal you today.", "Another drake for the pile." } },
        ["Flamegor"] = { Any = { "Flamegor. Last of the three drakes.", "Your frenzy changes nothing.", "Black scales, same weakness." } },
    },
    ["Zul'Gurub"] = {
        ["Gahz'ranka"] = {
            Any = { "Gahz'ranka. The fish the Zandalar warned us about.", "A mudskipper with a god complex.", "Out of the water, Gahz'ranka." },
            Races = { Troll = { "The Gurubashi fed you. I'll feed you steel." } },
        },
        ["Gri'lek"] = {
            Any = { "Gri'lek, of the iron blood.", "Your blood's not iron enough.", "Big feet, Gri'lek. Slow ones." },
            Races = { Troll = { "The Gurubashi summoned you. The Darkspear will send you back." } },
        },
        ["Hazza'rah"] = { Any = { "Hazza'rah, the dreamweaver.", "Your illusions don't fool me.", "Wake up, Hazza'rah. It's over." } },
        ["Renataki"] = {
            Any = { "Renataki, of the thousand blades.", "A thousand blades and one fool.", "Vanish all you like, Renataki." },
            Classes = { ROGUE = { "I know a disappearing trick or two myself." } },
        },
        ["Wushoolay"] = {
            Any = { "Wushoolay, the storm witch.", "Call your storm. I'll still be here.", "Your lightning's wasted on me." },
            Classes = { SHAMAN = { "The storm doesn't belong to you, Wushoolay." } },
        },
    },
    ["Ruins of Ahn'Qiraj"] = {
        ["Kurinnaxx"] = { Any = { "Kurinnaxx. A sandworm in the ruins.", "Your sand traps won't hold me.", "Back under the sand." } },
        ["Moam"] = {
            Any = { "Moam. Swollen on mana.", "You'll burst before I do.", "Turn to stone all you like, Moam." },
            Classes = { MAGE = { "Drink my mana, then. Choke on it." } },
        },
        ["Buru the Gorger"] = { Any = { "Buru. The gorger of eggs.", "Your eggs crack under me.", "You eat everything. Not me." } },
        ["Ayamiss the Hunter"] = {
            Any = { "Ayamiss. A wasp the size of a horse.", "Hunter? I'm the hunter here.", "Come down out of the air, Ayamiss." },
            Classes = { HUNTER = { "Wasps are easy targets." } },
        },
    },
    ["Temple of Ahn'Qiraj"] = {
        ["Battleguard Sartura"] = { Any = { "Sartura. The emperor's whirling guard.", "Your royal guards fall with you.", "Spin until you drop, Sartura." } },
        ["Fankriss the Unyielding"] = { Any = { "Fankriss. A worm that won't stop.", "Unyielding? Everything yields eventually.", "Your spawn won't save you." } },
        ["Viscidus"] = {
            Any = { "Viscidus. A poison slime in a sacred temple.", "I'll freeze you and break you.", "Split all you like, Viscidus." },
            Classes = { MAGE = { "Cold, then crack. Simple." } },
        },
        ["Princess Huhuran"] = {
            Any = { "Huhuran. The princess of the hive.", "A princess with a stinger. Come on.", "Your hive's next, Huhuran." },
            Races = { NightElf = { "The silithid killed our people at the Wall. You'll pay for that." } },
        },
        ["Ouro"] = { Any = { "Ouro. The sandworm under the temple.", "Dig all you like. You'll come up to me.", "Back under, Ouro. For good." } },
        ["Lord Kri"] = { Any = { "Lord Kri. One of the royal three.", "Your poison clouds don't scare me.", "Kri, your friends die with you." } },
        ["Princess Yauj"] = { Any = { "Yauj. The princess who heals her friends.", "Heal them all you like, Yauj.", "Your brood comes out when you fall. Let it." } },
        ["Vem"] = { Any = { "Vem. The biggest of the royal three.", "Charge me, Vem.", "Three bugs, one fate." } },
    },
    ["Naxxramas"] = {
        ["Lady Blaumeux"] = { Any = { "Blaumeux. A horseman with a cruel smile.", "Your void zones won't hold me.", "Lady, your ride ends here." } },
        ["Patchwerk"] = { Any = { "Patchwerk. Kel'Thuzad's pet abomination.", "Stitched together for one fight. This one.", "Hit me, Patchwerk. I'm still here." } },
        ["Grobbulus"] = { Any = { "Grobbulus. The plague, given a body.", "Your slime goes back in the vat.", "Grobbulus, you're the reason this city's sick." } },
        ["Gluth"] = { Any = { "Gluth. Kel'Thuzad's hungry dog.", "Eat your zombies all you like. You're next.", "A hound for a necropolis." } },
        ["Thaddius"] = {
            speakers = { "Stalagg", "Feugen" },
            Any = { "Thaddius. Built from the dead and lightning.", "Your charges won't save you.", "Stitched and shocked. Still coming." },
        },
        ["Anub'Rekhan"] = { Any = { "Anub'Rekhan. A crypt lord in the necropolis.", "Your swarm won't save you.", "Back into your crypt, Anub'Rekhan." } },
        ["Grand Widow Faerlina"] = {
            Any = { "Faerlina. The cult's grand widow.", "Your worshippers die first.", "Your frenzy won't help you, widow." },
            Classes = { PRIEST = { "Your faith is in a lich. Pathetic." } },
        },
        ["Maexxna"] = { Any = { "Maexxna. The queen spider of the necropolis.", "Your webs won't hold me.", "Eight eyes, and none of them see the end coming." } },
        ["Noth the Plaguebringer"] = {
            Any = { "Noth. The plague bringer, bringing nothing today.", "Your curses won't spread here.", "Blink away all you like, Noth." },
            Races = { Human = { "Your plague killed Lordaeron's farms." } },
        },
        ["Heigan the Unclean"] = { Any = { "Heigan. The unclean one.", "Your eruptions won't touch me.", "Dance, then. I'll lead." } },
        ["Loatheb"] = { Any = { "Loatheb. A walking rot.", "Your spores won't stop my healers.", "Even your spores smell of death." } },
        ["Instructor Razuvious"] = {
            Any = { "Razuvious. The death knights' teacher.", "Your students are mine now.", "Your lesson's over, Razuvious." },
            Classes = { WARRIOR = { "Teach me, instructor. I'm listening." } },
        },
        ["Gothik the Harvester"] = { Any = { "Gothik. The harvester of souls.", "Harvest season's over, Gothik.", "Send your dead. I'll send them back." } },
        ["Sapphiron"] = { Any = { "Sapphiron. A frost wyrm in a flying city.", "Your ice won't hold me.", "Frozen bones, still flying." } },
    },
}
for inst, bosses in pairs(MORE) do
    B[inst] = B[inst] or { Bosses = {} }
    for name, entry in pairs(bosses) do B[inst].Bosses[name] = entry end
end

-- More of their own lines for bosses with only one or two above
local MORE_ANY = {
    ["Ragefire Chasm"] = { ["Jergosh the Invoker"] = { "Your summoning circle's broken, Jergosh." } },
    ["The Deadmines"] = { ["Mr. Smite"] = { "Smite, your captain left you to hold the deck." } },
    ["The Stockade"] = { ["Kam Deepfury"] = { "Deepfury, the Dark Irons left you to rot here.", "A Dark Iron saboteur in a Stormwind cell." } },
    ["Blackfathom Deeps"] = {
        ["Twilight Lord Kelris"] = { "Kelris, the cult's last prayer is over." },
        ["Aku'mai"] = { "Aku'mai, your brood dies with you." },
    },
    ["Scarlet Monastery"] = {
        ["Interrogator Vishas"] = { "Vishas, your tools are going in the fire.", "The Crusade's torturer, hiding in its cellar." },
        ["Arcanist Doan"] = { "Doan, your library is going up in smoke.", "A Scarlet mage. The Crusade hates magic until it needs some." },
    },
    ["Uldaman"] = { ["Ironaya"] = { "A titan's watcher, still standing guard.", "Ironaya, the vault's door is opening whether you like it or not." } },
    ["Zul'Farrak"] = {
        ["Chief Ukorz Sandscalp"] = { "Ukorz, your warriors have fled." },
        ["Sergeant Bly"] = { "Bly, you'd sell your own crew for the right price." },
    },
    ["Sunken Temple"] = {
        ["Jammal'an the Prophet"] = { "Jammal'an, your prophecies were lies." },
        ["Avatar of Hakkar"] = { "The blood god's shadow fades when the flame goes out.", "Hakkar's avatar. Not the real thing, and still ugly." },
    },
    ["Dire Maul"] = {
        ["Prince Tortheldrin"] = { "Tortheldrin, your Highborne tricks won't save you." },
        ["Immol'thar"] = { "Immol'thar, the Highborne's pet demon.", "The pylons are down and your cage is open. Bad luck for you." },
        ["Alzzin the Wildshaper"] = { "Alzzin, a satyr warping the ancient trees.", "The Warpwood is rotten because of you." },
    },
    ["Hall of Thanes"] = {
        ["Durgen Dirgehammer"] = { "Durgen, the thanes deserve better guardians than you." },
        ["Faldrim Anvilmar"] = { "Anvilmar, a thane's name doesn't make you a thane.", "Faldrim, Ironforge would weep to see you now." },
    },
    ["Ruins of Lordaeron"] = {
        ["Viktor the Vile"] = { "Viktor, the dead city is no place for you.", "Vile by habit, Viktor. Done by tonight." },
        ["Lordaeron Captain"] = { "Your post is gone, captain. So is your city.", "A soldier with no orders left." },
    },
    ["Excavation Site: Wetlands"] = {
        ["Relic Guardian"] = { "Old guardian, the dig's moved on without you.", "Stone, set to guard a hole in the ground." },
        ["Highland Horror"] = { "The Wetlands made you ugly. I'll make you gone.", "Big teeth and a small brain, Horror." },
    },
    ["City of Dalaran"] = {
        ["Shade of the Archmage"] = { "Even a shade of the Kirin Tor can fall." },
        ["Atrexis the Grave Knight"] = { "Atrexis, your knighthood died with your city." },
    },
    ["Alcaz Prison"] = { ["Blazeroar"] = { "Blazeroar, your cell's too small for that temper.", "A prison fire spirit with no way out." } },
    ["Blackwing Lair"] = {
        ["Razorgore the Untamed"] = { "Razorgore, Nefarius doesn't care about you." },
        ["Chromaggus"] = { "Chromaggus, your breath can't stop all of us." },
    },
    ["Zul'Gurub"] = {
        ["Jin'do the Hexxer"] = { "Jin'do, the brainwashing ends with you." },
        ["Bloodlord Mandokir"] = { "Mandokir, your raptor won't save you.", "The Bloodlord, waiting at the top of the stairs." },
        ["High Priestess Jeklik"] = { "Jeklik, your bats won't save you.", "A high priestess who flies with the bats." },
        ["High Priest Venoxis"] = { "Venoxis, your snakes are scattered.", "The serpent priest of Hakkar." },
        ["High Priestess Mar'li"] = { "Mar'li, your spiders are dead.", "The spider priestess of the Gurubashi." },
        ["High Priest Thekal"] = { "Thekal, your tigers can't save you.", "The tiger priest, and his two zealots." },
        ["High Priestess Arlokk"] = { "Arlokk, call your panthers. They'll fall too.", "The panther priestess, hiding in the dark." },
    },
    ["Ruins of Ahn'Qiraj"] = { ["Ossirian the Unscarred"] = { "Ossirian, the crystals will be your end." } },
    ["Temple of Ahn'Qiraj"] = { ["The Prophet Skeram"] = { "Skeram, split yourself as often as you like. I'll find the real one." } },
    ["Naxxramas"] = {
        ["Highlord Mograine"] = { "Mograine, you were the Light's own champion." },
        ["Thane Korth'azz"] = { "Korth'azz, your meteor won't save you.", "A dwarven thane, riding for Kel'Thuzad." },
        ["Sir Zeliek"] = { "Zeliek, you deserved better than this.", "The pious horseman. Your prayers are wasted on a lich." },
    },
}
for inst, bosses in pairs(MORE_ANY) do
    for name, lines in pairs(bosses) do
        local entry = B[inst] and B[inst].Bosses[name]
        if type(entry) == "table" then
            entry.Any = entry.Any or {}
            for _, line in ipairs(lines) do entry.Any[#entry.Any + 1] = line end
        end
    end
end

-- An instance's other names: the dungeon's own aliases (dungeons/Classic.lua, Forever.lua)
for key, entry in pairs(B) do
    local dungeon = Data.Dungeons and Data.Dungeons[key]
    if type(dungeon) == "table" and type(dungeon.aliases) == "table" then
        entry.aliases = entry.aliases or {}
        for _, alias in ipairs(dungeon.aliases) do entry.aliases[#entry.aliases + 1] = alias end
    end
end
