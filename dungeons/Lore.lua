--[[
    Monologue Data Module: dungeon lore on the way in
    PURE DATA TABLE. Loaded after dungeons/Classic.lua and dungeons/Forever.lua.

    The people and history behind each place, said when you zone in for a new run
    (Engine:DungeonLorePool): about half the time on your first two runs, then less often.
      Lore           anyone
      LoreAlliance   what the Alliance knows of it (its quest givers, its grudges)
      LoreHorde      the same for the Horde
    A character sheet can add its own with DungeonLines["The Deadmines"].Lore.

    Only what a character could know walking in: what the quest givers, the guards and the
    tavern talk say. WoW Forever canon only, nothing from later expansions (no Arthas as the
    Lich King, no Defias coming back). The WoW Forever dungeons are left to their own Enter
    lines until their stories are known for certain.
    Plain English: the race accent is added on top. Follow docs/VOICE_GUIDE.md.
--]]

local Data = MonologueEngine.Data
local D = Data.Dungeons or {}

local function Lore(name, pools)
    local data = D[name]
    if type(data) ~= "table" then return end
    for field, lines in pairs(pools) do data[field] = lines end
end

Lore("Ragefire Chasm", {
    Lore = {
        "The Searing Blade, right under Orgrimmar. Bold.",
        "Taragaman's down here. A demon, under the Warchief's own city.",
        "Troggs and cultists in the same cave. Odd neighbours.",
        "Jergosh and Bazzalan run the cult down here.",
        "Fire under the city, and the cult's been feeding on it.",
        "Oggleflint's troggs were here first. Not for long.",
    },
    LoreHorde = {
        "Thrall wants this nest found and burned out.",
        "Neeru Fireblade wants Taragaman dead. So do I.",
        "Cultists under the Warchief's feet. Not for long.",
    },
})

Lore("Wailing Caverns", {
    Lore = {
        "Naralex is down here somewhere, dreaming a nightmare.",
        "The Druids of the Fang came to heal this place. It turned them.",
        "Anacondra, Cobrahn, Pythas, Serpentis. Fang druids, all of them.",
        "That wailing is the wind in the fissures, they say. I'm not so sure.",
        "Naralex meant to green the Barrens. Look what came of it.",
        "Mutanus waits at the bottom of the dream. So I've heard.",
    },
    LoreHorde = {
        "Nara Wildmane wants the Fang leaders stopped.",
        "Thunder Bluff's druids are ashamed of what happened here.",
    },
})

Lore("The Deadmines", {
    Lore = {
        "So this is where VanCleef's been hiding.",
        "VanCleef built Stormwind's walls. Now he builds ships.",
        "The Stonemasons were never paid. This is what came of it.",
        "Mr. Smite, Gilnid, Sneed. VanCleef keeps good help.",
        "A whole ship, under Moonbrook. The Defias think big.",
        "Every red mask in Westfall answers to someone down here.",
    },
    LoreAlliance = {
        "Gryan Stoutmantle will want proof VanCleef's dead.",
        "The nobles cheated him. Doesn't excuse a burnt farm.",
        "The People's Militia has waited a long time for this.",
    },
    LoreHorde = {
        "Human bandits under a human town. Not my quarrel.",
        "VanCleef's grudge is with Stormwind. His gold spends anywhere.",
    },
})

Lore("Shadowfang Keep", {
    Lore = {
        "Arugal's keep. He called up the worgen, and now they call him master.",
        "Arugal summoned the worgen to fight the Scourge. It didn't go to plan.",
        "Baron Silverlaine's old home. Not his any more.",
        "Fenrus, Nandos, Odo. Arugal keeps a hungry pack.",
        "Gilneas is just past that wall. Nobody's heard from them in years.",
        "A Dalaran mage did all this. Think about that.",
    },
    LoreAlliance = {
        "Sorcerer Ashcrombe's locked up in there, they say.",
        "Arugal was one of Dalaran's own. The shame of it.",
    },
    LoreHorde = {
        "Dalar Dawnweaver wants Arugal dead. The Dark Lady too.",
        "Deathstalker Adamant's a prisoner in there, they say.",
    },
})

Lore("Blackfathom Deeps", {
    Lore = {
        "An old temple to Elune, drowned since the Sundering.",
        "The Twilight's Hammer worship something in the deep water.",
        "Aku'mai. Something old and hungry, below.",
        "Naga in a night elf temple. Lady Sarevess leads them, they say.",
        "Twilight Lord Kelris leads the cult. He's the one we want.",
        "Moonshrine ruins. Still beautiful, under the slime.",
    },
    LoreAlliance = {
        "Argent Guard Thaelrid wants this cult dealt with.",
        "Darnassus wants this temple back. Or at least clean.",
    },
    LoreHorde = {
        "The Earthen Ring at Zoram'gar want the cult stopped.",
        "The night elves let this rot. We'll clear it.",
    },
})

Lore("The Stockade", {
    Lore = {
        "The Stockade. The prisoners have the keys now.",
        "Bazil Thredd's behind the riot. Defias, of course.",
        "Kam Deepfury's in here. The dwarves want him for Dun Modr.",
        "Targorr the Dread. An orc, in Stormwind's own jail.",
        "Hamhock, Dextren, Targorr. Stormwind's worst, all in one place.",
        "The guards sealed the doors and waited. For us, apparently.",
    },
    LoreAlliance = {
        "Warden Thelwater wants it quiet again.",
        "Thredd talks to someone on the outside. I'd like to know who.",
        "Councilman Millstipe wants Dextren Ward's head. Darkshire remembers.",
    },
})

Lore("Gnomeregan", {
    Lore = {
        "Thermaplugg's still in there. The traitor.",
        "They flooded it with radiation to drive the troggs out. It didn't work.",
        "Leper gnomes. They stayed behind when the rest fled.",
        "Mekkatorque's own city. Lost.",
        "Grubbis leads the troggs at the gate, they say.",
        "Somebody built the Crowd Pummeler 9-60 on purpose. Imagine.",
    },
    LoreAlliance = {
        "Mekkatorque would give anything to see this place back.",
        "Tinker Town's full of families who used to live here.",
    },
    LoreHorde = {
        "Nogg in Orgrimmar wants gnome secrets. We're the ones fetching them.",
        "The gnomes lost their city to their own mistake. Careful in there.",
    },
})

Lore("Razorfen Kraul", {
    Lore = {
        "Agamaggan died here. His blood grew these thorns.",
        "The quilboar call it sacred. They'd kill for it.",
        "Charlga Razorflank rules the Kraul. Clever old sow.",
        "Agathelos the Raging is chained somewhere deep. Mind your step.",
        "Overlord Ramtusk keeps the warriors in line.",
        "Willix the Importer's lost in there, they say. A goblin, of course.",
    },
    LoreHorde = {
        "The tauren and the quilboar have old blood between them.",
        "Every raid on the Crossroads started here.",
    },
})

Lore("Scarlet Monastery", {
    Lore = {
        "The Scarlet Crusade's holy ground. They don't welcome guests.",
        "Herod's in the armoury. Loud, they say.",
        "Whitemane and Mograine hold the cathedral.",
        "Arcanist Doan keeps a library full of things he shouldn't.",
        "They'll call anyone a Scourge spy here. Even the living.",
        "Brave once. Now they'll burn anyone who isn't them.",
    },
    LoreAlliance = {
        "Raleigh the Devout wants Whitemane and Mograine dead. Odd thing for a priest to ask.",
        "They fought the Scourge when nobody else would. Then they went too far.",
    },
    LoreHorde = {
        "Varimathras wants them gone from Tirisfal.",
        "They'll go for the Forsaken first. Stay close.",
    },
})

Lore("Razorfen Downs", {
    Lore = {
        "The quilboar sided with the Scourge. Amnennar's work.",
        "Amnennar the Coldbringer. A lich, among the quilboar.",
        "The Scourge, this far south. That's bad news.",
        "Ice on the thorns. That's not natural.",
        "Mordresh Fire Eye. A burning skull and a bad temper, they say.",
        "Tuten'kash comes when the gong rings. So don't ring it.",
    },
})

Lore("Uldaman", {
    Lore = {
        "Titan work. Older than any dwarf hall.",
        "The Explorers' League think the dwarves came from stone. This place might prove it.",
        "Archaedas guards the vault. Stone, and old.",
        "Ironaya. A titan keeper, still on watch.",
        "Troggs and Dark Irons, both digging for the same secrets.",
        "The Discs of Norgannon are down here, they say. The story of the world.",
    },
    LoreAlliance = {
        "Prospector Stormpike would give his beard to read those discs.",
        "Ironforge wants this place mapped before the Dark Irons loot it.",
    },
    LoreHorde = {
        "The dwarves call this their birthright. The stone doesn't care.",
        "Whatever the dwarves want from this place, we'd better find it first.",
    },
})

Lore("Zul'Farrak", {
    Lore = {
        "Sandfury trolls. Their city, their rules.",
        "Ukorz Sandscalp rules here. He'll be watching from the top.",
        "Gahz'rilla sleeps in the pool. It takes a sacred mallet to wake it.",
        "Sergeant Bly and his crew got caught by the trolls. Maybe they're still alive.",
        "Zum'rah raises the dead from the graveyard. Mind the graves.",
        "Theka the Martyr. They say he turns into a beetle. I'd rather not see.",
    },
})

Lore("Maraudon", {
    Lore = {
        "The centaur began here. Zaetar and Theradras's children.",
        "Princess Theradras rules the depths. The centaur's own mother.",
        "Zaetar's spirit still haunts these caves, they say.",
        "Noxxion, Razorlash, Landslide. The princess keeps strange company.",
        "Celebras the Cursed is down here. Something holy gone wrong.",
        "The Maraudine centaur guard the way in. Fierce lot.",
    },
})

Lore("Sunken Temple", {
    Lore = {
        "The Atal'ai tried to bring Hakkar back here. The temple sank for it.",
        "Green dragons guard the depths. Eranikus's shade among them.",
        "Jammal'an the Prophet still preaches Hakkar.",
        "The Avatar of Hakkar. They want the Soulflayer in our world.",
        "A whole troll temple, under the swamp.",
        "Morphaz, Hazzas, Weaver. Green dragons, and none of them friendly.",
    },
})

Lore("Blackrock Depths", {
    Lore = {
        "Shadowforge City. The Dark Irons have been busy.",
        "Thaurissan's ancestor summoned Ragnaros. The whole mountain's paid for it since.",
        "Moira Bronzebeard's in there with the emperor. Married him, they say.",
        "The Grim Guzzler. Best ale under the mountain, I've heard.",
        "General Angerforge, Argelmach, Flamelash. The emperor keeps a strong court.",
        "The Ring of Law. Dark Iron justice means a fight.",
    },
    LoreAlliance = {
        "Magni wants his daughter home. Whether she wants to go is another matter.",
        "Kharan Mighthammer's locked in their cells, they say.",
    },
    LoreHorde = {
        "Commander Gor'shak's rotting in their cells, they say.",
        "The grunts at Kargath say the Dark Irons are massing. Let's see why.",
    },
})

Lore("Blackrock Spire", {
    Lore = {
        "Rend Blackhand calls himself Warchief up here.",
        "The Blackrock orcs never came to the new Horde. They serve a dragon now.",
        "Nefarian rules the top of the mountain. Everyone else works for him.",
        "General Drakkisath guards the upper halls. Onyxia's kin aren't far.",
        "Ogres, orcs and dragonkin, all on the same side. Bad sign.",
        "Ragnaros below, Nefarian above, and us in the middle.",
    },
    LoreAlliance = {
        "Marshal Maxwell's been planning this one for years.",
        "Rend Blackhand. Even the Horde wants him dead.",
    },
    LoreHorde = {
        "Thrall wants Rend's head. Let's oblige.",
        "Rend's a traitor to every orc who ever broke a chain.",
    },
})

Lore("Dire Maul", {
    Lore = {
        "Eldre'Thalas. A Highborne city that outlived the Sundering.",
        "The Shen'dralar are still in there, living off a chained demon.",
        "Immol'thar's held in the west wing by five pylons.",
        "The Gordok ogres hold the north. Kill their king and you're the king.",
        "Alzzin the Wildshaper is twisting the gardens in the east.",
        "Prince Tortheldrin rules what's left of the Highborne.",
    },
})

Lore("Stratholme", {
    Lore = {
        "Stratholme. Prince Arthas burned it to stop the plague.",
        "Baron Rivendare rules the dead half now.",
        "The Scarlet Crusade holds the other half. Dathrohan leads them.",
        "The ziggurats feed the Baron's power. They have to come down.",
        "The postmaster still does his rounds. Dead, but punctual.",
        "Every street here was somebody's home before the culling.",
    },
    LoreAlliance = {
        "The Argent Dawn would pay well for Rivendare's head.",
        "Lordaeron's finest city. Look at it.",
    },
    LoreHorde = {
        "Some of the Forsaken lived here once. Before.",
        "The Scourge and the Crusade, both in one city. We'll take them both.",
    },
})

Lore("Scholomance", {
    Lore = {
        "The Barovs gave Caer Darrow to the Scourge. Bought their place in death.",
        "Darkmaster Gandling runs the school. Necromancy, taught by the dead.",
        "Kirtonos guards the way in. It takes the blood of innocents to call him.",
        "Ras Frostwhisper. A lich, teaching the next ones.",
        "Kel'Thuzad's cult trained its necromancers here.",
        "Every lesson in this school teaches the same thing. Death.",
    },
    LoreAlliance = {
        "Weldon Barov wants the rest of his family dead. Charming man.",
        "Chillwind Camp's been watching this island for years.",
    },
    LoreHorde = {
        "Alexi Barov wants his brother dead. Lovely family.",
        "The Forsaken have their own reasons to want this school burned.",
    },
})
