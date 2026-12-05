--[[
    Monologue Data Module: Dungeon conversations
    PURE DATA TABLE.

    When a Monologue user in your group says a dungeon line, another Monologue user may answer
    it (the same rotating pick as party banter, so only one answers), and the first may have
    the last word (Data.BanterLines.Close.Dungeon). {target} is the one who spoke first.

    Data.DungeonAnswers[kind]: answers that fit any line of that kind:
        Enter     zoning in            Inside   anything said inside
        BossKill  a named boss down    Done     the last boss down

    Data.DungeonTalk["Dungeon"][kind] = { { "Opener.", "Answer.", "Answer.", ... }, ... }
        Written exchanges: the opener joins the dungeon's own lines of that kind, and an
        answer to it comes from its own answers. Kinds: Enter, Inside, Done.
    A dungeon may also have its own Answers = { Inside = {...} } (in Classic.lua / Forever.lua).
    A character sheet's Buddies[name].Answer.Dungeon answers that friend's dungeon lines.

    Plain English: the race accent is added on top. Follow docs/VOICE_GUIDE.md.
--]]

local Data = MonologueEngine.Data

Data.DungeonAnswers = {
    Enter = {
        "Stay close and we'll be fine.",
        "I've heard worse about better places.",
        "Lead on. I'm right behind you.",
        "Let's be quick about it.",
        "In and out. That's the plan.",
        "Heard. Watch your footing.",
        "Somebody has to clear it out. Might as well be us.",
        "I've packed bandages. Plenty.",
        "Cheerful start, {target}.",
        "Don't make me regret coming.",
        "Agreed. Weapons out.",
        "Lovely. Can't wait.",
    },
    Inside = {
        "Keep your voice down.",
        "Noticed that too.",
        "Eyes front, {target}.",
        "I'd rather not think about it.",
        "Don't jinx it.",
        "Just keep moving.",
        "Aye. I don't like it either.",
        "Less looking, more walking.",
        "You say that every room.",
        "It's worse further in. Trust me.",
        "Mm. Watch the corners.",
        "Hush. Something's listening.",
        "Sure. Now mind your step.",
        "Can we talk about it outside?",
        "Fair point. Grim, but fair.",
        "We're nearly through. Probably.",
    },
    BossKill = {
        "Good work, everyone.",
        "That one took some doing.",
        "Check the body. Then keep moving.",
        "One down. Don't get comfortable.",
        "Nicely done, {target}.",
        "Catch your breath while you can.",
        "Not so tough at the end.",
        "I felt that one in my arms.",
        "Somebody patch me up before the next.",
        "Ha. Fell like a sack of stones.",
        "Heavier than it looked.",
        "Good. Who's still standing?",
    },
    Done = {
        "We did it. All of us.",
        "Good run. Same again tomorrow?",
        "I need a drink. Several.",
        "Let's get out before anything else wakes up.",
        "Well fought, everyone.",
        "Somebody tell the quest giver. I'm sitting down.",
        "I'll remember this one.",
        "And nobody stayed dead. Good.",
        "That's a story for the inn.",
        "Done. Finally.",
        "The whole place is quiet now.",
        "Let's leave before the next lot moves in.",
    },
}

Data.DungeonTalk = Data.DungeonTalk or {}
local T = Data.DungeonTalk

---------------------------------------------------------------------------
-- Classic dungeons
---------------------------------------------------------------------------

T["Ragefire Chasm"] = {
    Enter = {
        { "Under Orgrimmar. Somebody's been busy down here.",
            "Cultists, they say. Right under the Warchief's feet.",
            "Hot as a forge. Already.",
            "Better here than up in the streets." },
    },
    Inside = {
        { "Watch the lava.",
            "I'm watching it. It's watching me back.",
            "Wasn't planning a swim.",
            "Step where I step." },
        { "The cultists are chanting again.",
            "Let them. Means they're busy.",
            "Same words over and over. Makes my head ache.",
            "Burning Blade. Shadows and fire. Charming." },
        { "Troggs everywhere. Where do they keep coming from?",
            "Further down. There's always further down.",
            "They breed in the dark. Don't ask how.",
            "Don't know. Don't care. Keep swinging." },
        { "Who'd hide a cult in a lava cave?",
            "Someone who likes warm feet.",
            "Nobody looks down here. That's the point.",
            "The same sort who'd worship a demon." },
    },
}

T["Wailing Caverns"] = {
    Enter = {
        { "Hear that wailing? That's the caves breathing.",
            "That's not breathing. That's crying.",
            "Wonderful. A cave with feelings.",
            "It's Naralex. Dreaming the wrong dream." },
    },
    Inside = {
        { "That wail again. Makes my teeth itch.",
            "It's the dreamer. He doesn't sleep well.",
            "Mine too. Keep walking.",
            "Hum over it. That's what I do." },
        { "Mind the water. Something lives in it.",
            "Something big. I saw the ripples.",
            "I'm staying on the rocks, thanks.",
            "Crocolisks. And worse, further in." },
        { "I swear we've passed this rock twice.",
            "Three times. I counted.",
            "All rocks look the same down here.",
            "Follow the roots. They grow toward the middle." },
        { "Why would druids want to live down here?",
            "They came to heal the land. The land had other ideas.",
            "They didn't. They came to fix something and stayed too long.",
            "Ask the Fanglords. Before you hit them." },
    },
}

T["The Deadmines"] = {
    Enter = {
        { "Moonbrook. The Defias are under our feet.",
            "Under the whole of Westfall, I'd say.",
            "Watch the shacks. Lookouts in every one.",
            "Let's go and spoil their day." },
    },
    Inside = {
        { "Watch the powder kegs.",
            "I'm watching. From a long way off.",
            "One spark and we're all going up.",
            "Somebody keep the mage away from them." },
        { "These tunnels go on forever.",
            "Then they open on a ship. You'll see.",
            "Kobolds dug half. Defias dug the rest.",
            "Forever's shorter if you walk faster." },
        { "I smell salt water. Deep under a mine.",
            "There's a cove at the end. And a ship in it.",
            "A pirate ship, in a cave. Only in Westfall.",
            "That's the sea. And it smells of fish and gunpowder." },
        { "Who's paying for all this? The ship, the machines?",
            "Stormwind's nobles, in a way. They never paid the masons.",
            "Stolen gold. Westfall's gold.",
            "VanCleef. With everyone else's money." },
    },
}

T["Shadowfang Keep"] = {
    Enter = {
        { "Arugal's keep. Mind the wolves.",
            "And the ghosts. And the worgen.",
            "Pyrewood's still under his curse, they say.",
            "Swords out. They'll know we're here." },
    },
    Inside = {
        { "Something howling upstairs.",
            "Probably dinner. Ours.",
            "Worgen. Arugal keeps them like hounds.",
            "Let it howl. We'll get there." },
        { "Ghost servants still laying the table.",
            "Nobody told them the lord's gone.",
            "Don't sit down. Don't eat anything.",
            "Polite of them. Creepy, but polite." },
        { "Every door creaks in this place.",
            "Good. We'll hear them coming.",
            "So much for sneaking.",
            "Nobody's oiled a hinge in years." },
        { "Who'd let a wizard keep a castle full of wolves?",
            "Dalaran sent him to help. That went well.",
            "Silverlaine's family. They lost it to him.",
            "Nobody let him. Nobody stopped him either." },
    },
}

T["Blackfathom Deeps"] = {
    Enter = {
        { "Ashenvale's old temple. Half underwater now.",
            "Night elf stone. Naga squatters.",
            "Hope everyone can swim.",
            "Mind the steps. They're slick." },
    },
    Inside = {
        { "Don't trust the deep water.",
            "Something with too many teeth lives in it.",
            "I don't trust any water.",
            "Keep to the ledges." },
        { "Cultists praying to the water.",
            "Twilight's Hammer. Praying to something under it.",
            "The water doesn't answer. Something else does.",
            "Let them pray. We'll interrupt." },
        { "The fires keep going out down here.",
            "There's braziers to light. Old elven trick.",
            "Damp gets into everything.",
            "Then stay near me. I'm warm." },
        { "Murlocs. Why is it always murlocs?",
            "Water, caves, shiny things. They love it.",
            "Because they can smell fear.",
            "Ask them. Actually, don't." },
    },
}

T["The Stockade"] = {
    Enter = {
        { "Stormwind's own prison, and the prisoners have the keys.",
            "Guards ran off. Typical.",
            "Riot's still going. Hear it?",
            "Let's put them back where they belong." },
    },
    Inside = {
        { "Every one of them claims he's innocent.",
            "Funny how they all had a knife, then.",
            "They're all innocent until they swing at you.",
            "Tell it to the warden." },
        { "No room to swing a sword in here.",
            "Short swings. Lots of them.",
            "Then stab. Stabbing's tidy.",
            "Mind my head, at least." },
        { "The guards ran. Cowards.",
            "Can you blame them? Look at this lot.",
            "They're paid for the hours, not the riots.",
            "Then we're doing their job for free." },
        { "Somebody's been sleeping in their own mess.",
            "Smells like they've been at it a month.",
            "Breathe through your mouth.",
            "Prison food, prison smells." },
    },
}

T["Gnomeregan"] = {
    Enter = {
        { "Gnomeregan. What's left of it.",
            "Poor gnomes. They flooded their own home.",
            "Mind the green glow. It's not friendly.",
            "Somewhere in here is the one who did it." },
    },
    Inside = {
        { "Mind the green stuff.",
            "I'd mind it more if it stopped glowing.",
            "Radiation, the gnomes call it. Bad, they say.",
            "It's on my boots. Is that bad?" },
        { "Don't touch any buttons.",
            "Too late.",
            "Not even the big red one?",
            "Especially not the big red one." },
        { "That machine just looked at me.",
            "They do that. Then they explode.",
            "It's got no eyes.",
            "Look back. Show it who's in charge." },
        { "Leper gnomes. Poor things.",
            "Their own home did that to them.",
            "Still swinging spanners at us, though.",
            "We'll make it quick for them." },
    },
}

T["Razorfen Kraul"] = {
    Enter = {
        { "The quilboar built this out of thorns. On purpose.",
            "Who builds a house you can't lean on?",
            "Charlga's in here somewhere. Mind the spines.",
            "Thick armour. That's my advice." },
    },
    Inside = {
        { "Spines in my boot. Again.",
            "Keep walking. They'll work their way out.",
            "Mine are in places I won't mention.",
            "Thorns are cheaper than walls, I suppose." },
        { "Their geomancers are trouble.",
            "Kill them first. Before the stones start flying.",
            "They talk to the earth. The earth listens.",
            "Then let's get them talking to us." },
        { "Who builds a home out of brambles?",
            "Folk who don't want visitors.",
            "It works, mind. We're bleeding.",
            "Pigs with a plan. That's the worst kind." },
        { "Hear those grunts? A pack's coming.",
            "Let them come. Back to the wall.",
            "Sounds like six. Maybe seven.",
            "Boars first. The riders fall off." },
    },
}

T["Scarlet Monastery"] = {
    Enter = {
        { "The Scarlet Crusade's own house. They'll not be pleased.",
            "They're never pleased. Not with anyone.",
            "Red tabards everywhere. Watch the healers.",
            "Graveyard, library, armory or cathedral?" },
    },
    Inside = {
        { "Kill the healers first.",
            "Every time. They never learn.",
            "I'll go for the priest. Cover me.",
            "And the ones that raise the others." },
        { "So many books, so few doubts.",
            "They read and read, and still get it wrong.",
            "Burn the lot, they'd say. About us.",
            "Don't touch anything with a red binding." },
        { "They call everything they fear undead.",
            "Including us, in a minute.",
            "They're half right sometimes. Not today.",
            "Fear does that. And then it picks up a sword." },
        { "These walls have heard a lot of screaming.",
            "And they'll hear more before we're done.",
            "Don't open the cellar doors.",
            "Interrogators. Put them down first." },
    },
}

T["Razorfen Downs"] = {
    Enter = {
        { "The quilboar's holy place. The Scourge got here first.",
            "They made a deal with the lich. Bad deal.",
            "Cold in here. And it's not the weather.",
            "Bring holy water. Lots." },
    },
    Inside = {
        { "Skeletal boars. Lovely.",
            "They still grunt. That's the worst part.",
            "Dead pig, dead tusks. Same danger.",
            "Bones break. Smash them." },
        { "Hear that gong? Trouble's coming.",
            "Someone keeps ringing it. Let's find them.",
            "That's how they call the waves.",
            "Hold this corridor. They'll come to us." },
        { "These quilboar sold their souls.",
            "Amnennar's got the receipts.",
            "Nothing good ever buys a soul.",
            "Then we'll take them back the hard way." },
        { "Thorns and frost. Worst of both.",
            "Cold scratches. Never knew they were worse.",
            "At least the cold numbs the thorns.",
            "Keep moving. Standing still is worse." },
    },
}

T["Uldaman"] = {
    Enter = {
        { "Uldaman. Titan stone. Older than any of us.",
            "The Explorers' League want everything catalogued.",
            "Mind the traps. The titans liked traps.",
            "Troggs first. Then the old guardians." },
    },
    Inside = {
        { "That statue's watching us.",
            "They all are. Some of them get up.",
            "Don't look at it. Maybe it won't notice.",
            "Stone keepers. They wake when you're rude." },
        { "Don't touch the carvings.",
            "Not even a little bit?",
            "The League would want a rubbing.",
            "Last time I touched one, it hit back." },
        { "Somebody dug too deep here.",
            "Dwarves. Always digging.",
            "And found something that didn't want finding.",
            "That's how the troggs got out." },
        { "Dust in my teeth.",
            "Dust in everything. Shake out your boots later.",
            "Old dust. Titan dust. Fancy.",
            "Keep your mouth shut, then." },
    },
}

T["Zul'Farrak"] = {
    Enter = {
        { "Zul'Farrak. Sandfury trolls and a lot of sun.",
            "Fill your waterskins. All of them.",
            "And there's something big in the pool.",
            "Hot already. Let's go." },
    },
    Inside = {
        { "Sand in my boots, my armour and my teeth.",
            "And your hair. Don't forget your hair.",
            "It never comes out. Never.",
            "You'll be finding it for a month." },
        { "Watch the graves. They don't stay shut.",
            "Zombies. In the heat. The smell...",
            "Their witch doctor wakes them.",
            "Then we kill the witch doctor first." },
        { "Basilisks. Don't look them in the eye.",
            "Where else am I meant to look?",
            "Look at their feet. Feet don't turn you to stone.",
            "Too late. I feel a bit stiff." },
        { "Who'd build a city out here?",
            "Trolls who like it hot. And quiet.",
            "Nobody comes to bother them. Except us.",
            "It was green once. Long ago." },
    },
}

T["Maraudon"] = {
    Enter = {
        { "Maraudon. The centaur's holy cave.",
            "Holy and rotten. Look at the water.",
            "Zaetar's grave, somewhere deep.",
            "Purple, orange or the inner way?" },
    },
    Inside = {
        { "Everything here's poisoned or rotten.",
            "So don't eat anything.",
            "Or both. Some things are both.",
            "Even the flowers bite." },
        { "Satyrs again.",
            "They get everywhere. Like fleas.",
            "Watch their tricks. They love a trick.",
            "Horns first. Then the rest." },
        { "These caves are huge.",
            "Big enough for a giant. That's the problem.",
            "Mind you don't get lost.",
            "Princess Theradras likes the space." },
        { "Something's watching from the crystals.",
            "The cave is alive. Sort of.",
            "Elementals. They sleep in the stone.",
            "Let it watch. We're not stopping." },
    },
}

T["Sunken Temple"] = {
    Enter = {
        { "The Temple of Atal'Hakkar. Swamp water and old blood.",
            "Built for Hakkar. Sunk for the same reason.",
            "Dragons inside too. Green ones.",
            "Round and round the balconies. Let's go." },
    },
    Inside = {
        { "Round and round we go.",
            "It's a circle. They built it that way.",
            "I'm dizzy. Is that the swamp air?",
            "We'll find the middle. Eventually." },
        { "Trolls and dragons. Busy temple.",
            "The dragons came to stop the trolls.",
            "Neither of them wants us here.",
            "Two kinds of trouble. Twice the loot." },
        { "These statues have teeth.",
            "So does everything in this swamp.",
            "Hakkar liked teeth. A lot.",
            "Don't put your hand in the mouth." },
        { "The air's thick with something.",
            "Old magic. Bad dreams. Swamp gas.",
            "Breathe shallow.",
            "It's the green dragons. They bring the dreams." },
    },
}

T["Blackrock Depths"] = {
    Enter = {
        { "Blackrock Depths. A whole city of Dark Irons.",
            "And the Emperor at the bottom of it.",
            "And Ragnaros under that.",
            "Long day ahead. Pack food." },
    },
    Inside = {
        { "Somebody's brewing in here. I can smell it.",
            "The Grim Guzzler. Best ale under the mountain.",
            "Dark Iron ale. Strong enough to strip paint.",
            "We'll stop for one. Just one." },
        { "Hear the hammers? A whole city.",
            "They're making weapons. For use on us.",
            "Never stops. Day and night.",
            "Good forges. Pity about the smiths." },
        { "The ground's warm through my boots.",
            "There's a fire lord under us. Literally.",
            "Lava under the stone. Don't think about it.",
            "Free foot warmers. Look on the bright side." },
        { "This place never ends.",
            "It does. The Emperor's at the end.",
            "Every door has three more behind it.",
            "We've been here a week. Feels like it." },
    },
}

T["Blackrock Spire"] = {
    Enter = {
        { "Blackrock Spire. Orcs, ogres and dragons.",
            "Rend's up top. With his dragon.",
            "Drakkisath is above him. Bigger dragon.",
            "Everything here wants to eat us." },
    },
    Inside = {
        { "Every room has an army in it.",
            "Then we take them one room at a time.",
            "Pull carefully. Please.",
            "The orcs are training up here. It shows." },
        { "Dragon whelps. Watch the eggs.",
            "Don't step on them. Or do. Quickly.",
            "Every egg is another whelp later.",
            "The mother's never far." },
        { "Hear that roar? Something big's up there.",
            "Gyth. Rend's ride.",
            "Or a dragon. Probably a dragon.",
            "Let it roar. We'll answer." },
        { "Orcs and ogres together.",
            "Strange friends. Strong ones.",
            "The Horde of old. Never learned.",
            "Ogres do the lifting. Orcs do the shouting." },
    },
}

T["Dire Maul"] = {
    Enter = {
        { "Eldre'Thalas. The Highborne's old city.",
            "Ogres in the courtyard now. Gordoks.",
            "Ghosts still at their books inside.",
            "East, west or north?" },
    },
    Inside = {
        { "The Highborne ghosts are still at their books.",
            "Studying for an exam that ended ten thousand years ago.",
            "Don't interrupt them. They hate that.",
            "Some of them are still casting." },
        { "Gordok ogres. Watch the clubs.",
            "Every club's the size of a tree.",
            "Duck. Then hit the knees.",
            "Kill the king, they say, and you're the king." },
        { "Mind the pylons.",
            "They hold something in. Something angry.",
            "Turn them off and it gets out.",
            "Immol'thar's in there. Big and cross." },
        { "These halls were beautiful once.",
            "Elves. Everything's beautiful till it rots.",
            "Still beautiful. Just with more ogres.",
            "The magic kept it. The magic also cursed it." },
    },
}

T["Stratholme"] = {
    Enter = {
        { "Stratholme. Arthas burned it, and it never stopped burning.",
            "The Scarlets are on one side. The Scourge on the other.",
            "Hold your breath near the carts.",
            "Front gate or the side?" },
    },
    Inside = {
        { "Every house is a grave.",
            "And they all have someone in.",
            "Don't look in the windows.",
            "Whole families. Whole streets." },
        { "Watch the plague.",
            "Don't drink the water. Or eat. Or breathe much.",
            "It's in the walls now.",
            "Cleanse it if you can. Then run." },
        { "Abominations. Stay out of reach.",
            "And out of the hook's reach.",
            "Stitched together from neighbours. Grim.",
            "Big target. Hard to miss, at least." },
        { "The streets still burn.",
            "Years now. Nothing puts it out.",
            "Arthas did this. To his own people.",
            "Mind your cloak. It catches." },
    },
}

T["Scholomance"] = {
    Enter = {
        { "Scholomance. A school for necromancers.",
            "The Barovs gave it to the Cult. Their own family crypt.",
            "Gandling teaches here. Don't get detention.",
            "Keep the key safe. We need it." },
    },
    Inside = {
        { "Somebody's teaching a class in the next room.",
            "Let's interrupt. Rudely.",
            "Death magic, today's lesson.",
            "Kill the teacher. Class dismissed." },
        { "Skulls on every shelf.",
            "Library books, round here.",
            "Somebody's been collecting.",
            "Don't open the drawers." },
        { "This place reeks of dark magic.",
            "And embalming salts. The smell gets in your throat.",
            "My hair's standing on end.",
            "Keep your wits. They'll try to take them." },
        { "Bone golems. Big ones.",
            "Student projects. Graded harshly.",
            "Bones break. Find the big one.",
            "More bone than golem." },
    },
}

---------------------------------------------------------------------------
-- WoW Forever dungeons
---------------------------------------------------------------------------

T["Hall of Thanes"] = {
    Enter = {
        { "The Hall of Thanes. Old Ironforge's honoured dead.",
            "Somebody's been robbing the tombs. Let's find them.",
            "Speak softly. They're our ancestors.",
            "And there's a fire below. Hear it?" },
    },
    Inside = {
        { "Keep your voice down. It carries.",
            "Sorry. Sorry.",
            "Echoes for a mile in this stone.",
            "Too late. Something heard us." },
        { "Somebody's been prying at the seals.",
            "Grave robbers. Of thanes. Shameful.",
            "With crowbars. You can see the marks.",
            "They'll answer for it." },
        { "Mind the carvings. They're older than the city.",
            "Older than some clans, aye.",
            "Every one a thane. Every one a story.",
            "Don't scratch them. I mean it." },
        { "Dust on everything but the blades.",
            "Somebody's polishing them. Who?",
            "Old dwarves kept their axes ready. Even dead.",
            "The blades remember. That's what they say." },
    },
}

T["Ruins of Lordaeron"] = {
    Enter = {
        { "Lordaeron's capital. What's left of it.",
            "The king died up in the throne room.",
            "The Forsaken live under it now.",
            "Ghosts and wolves. Mind both." },
    },
    Inside = {
        { "This was a palace. Now look.",
            "Ivy and bones. That's all a kingdom leaves.",
            "Arthas did this. His own home.",
            "Still grand. Even broken." },
        { "Cold wind through every broken window.",
            "Close your cloak. It won't help.",
            "It's always cold here. Since that day.",
            "The windows don't care anymore." },
        { "The dead don't stay down here.",
            "This place made a lot of dead.",
            "They're waiting for their king.",
            "Then we'll put them down again." },
        { "Old banners, rotted through.",
            "The lion of Lordaeron. Poor thing.",
            "Somebody should take one home. Remember them.",
            "Gold and blue, once. Grey now." },
    },
}

T["Excavation Site: Wetlands"] = {
    Enter = {
        { "The dig site. The League found something under the mud.",
            "And it found them first, by the look of it.",
            "Mind the trenches. They're deep.",
            "Mud to the knees. Wonderful." },
    },
    Inside = {
        { "Mud. Everywhere.",
            "It's the Wetlands. It's in the name.",
            "I'll never be clean again.",
            "Squelch on, then." },
        { "Somebody left their tools in a hurry.",
            "Whatever they dug up chased them off.",
            "Good tools too. Shame.",
            "They're not coming back for them." },
        { "Hear that? Something's digging back.",
            "Don't say that.",
            "Probably a mole. A very big mole.",
            "Then let's not be standing on it." },
        { "Relics everywhere. Don't touch.",
            "The League will count them. Every one.",
            "I'll touch with my eyes only.",
            "One won't be missed. No? Fine." },
    },
}

T["City of Dalaran"] = {
    Enter = {
        { "Dalaran. Or the ruins of it.",
            "The violet city. Archimonde flattened it.",
            "Old magic still in the stones.",
            "Mind the wards. They still work." },
    },
    Inside = {
        { "Arcane in the air. Tastes like copper.",
            "Don't lick anything.",
            "My fingers are tingling.",
            "That's the wards. Or the ghosts." },
        { "Books floating past. Leave them.",
            "One's following me.",
            "The mages left in a hurry.",
            "They're not ours to read." },
        { "Ghosts of old mages.",
            "Still teaching, some of them.",
            "Still casting, worse luck.",
            "They don't know the city fell." },
        { "That was a library once.",
            "Everything here was a library once.",
            "Mages and their books.",
            "Now it's a library of rubble." },
    },
}

T["The Drowned City"] = {
    Enter = {
        { "A city under the sea. Who lived here?",
            "Somebody who didn't mind the damp.",
            "Old Kalimdor, before the sea came in.",
            "Hold your breath. Then hold it longer." },
    },
    Inside = {
        { "Something's moving in the deep.",
            "Something big. Don't look.",
            "Everything down here is big.",
            "Keep to the streets." },
        { "Barnacles on everything.",
            "Even the statues. Even the doors.",
            "Even me, soon.",
            "Old stone loves a barnacle." },
        { "Mind your footing. It's all slime.",
            "I've fallen twice. Nobody saw.",
            "Slime and seaweed. Lovely.",
            "Hold on to something solid." },
        { "Old streets, under the sea.",
            "Shops, houses, a square. All drowned.",
            "Somebody's home, once.",
            "The fish live here now." },
    },
}

T["Krol'dok Stronghold"] = {
    Enter = {
        { "Krol'dok's walls. They knew we'd come.",
            "Walls this thick, they've been waiting.",
            "Find the one in charge. The rest will scatter.",
            "Shields up. Archers on the walls." },
    },
    Inside = {
        { "Hear that drum? They know we're here.",
            "They knew at the gate.",
            "Let them drum. We'll be quick.",
            "It's calling the garrison. Move." },
        { "Murder holes above. Heads down.",
            "And hold your shield high.",
            "I'll take the arrows. You take the stairs.",
            "Every keep has them. Every keep." },
        { "Thick walls. Thicker guards.",
            "Thick heads too, hopefully.",
            "They're well fed, I'll give them that.",
            "Then we hit harder." },
        { "Somebody's in charge here. Let's find them.",
            "Top of the keep. Always the top.",
            "The one with the biggest hat.",
            "And the most guards round him." },
    },
}

T["Alcaz Prison"] = {
    Enter = {
        { "Alcaz Island. The prison on the rock.",
            "Prisoners loose. Guards gone.",
            "And something burning in the tower.",
            "Mind the cells. Some aren't empty." },
    },
    Inside = {
        { "Hear that? Someone's rattling chains.",
            "Let them rattle. They're locked in.",
            "Hope so, anyway.",
            "Or they want us to think so." },
        { "Scratch marks on the walls. Counting days.",
            "Somebody counted a lot of days.",
            "Grim reading.",
            "Five hundred and something. I stopped counting." },
        { "Who's guarding the guards?",
            "Nobody. That's the trouble.",
            "We are, today.",
            "The fire elemental, by the look of it." },
        { "Keep moving. They'll lock us in.",
            "I've got the keys. Somewhere.",
            "Not the cell. Anything but the cell.",
            "Then don't touch any doors." },
    },
}

T["Blackmaw Hold"] = {
    Enter = {
        { "Blackmaw Hold. Something lives in the dark here.",
            "Lots of somethings.",
            "Old stone, older than I'd like.",
            "Torches up. All of them." },
    },
    Inside = {
        { "Hear that growling?",
            "That's my stomach. Mostly.",
            "Something big's hungry.",
            "Let it growl. We've got steel." },
        { "Claw marks on the stone.",
            "Big claws. Look at the gaps.",
            "Fresh ones, too.",
            "Whatever made them, it's further in." },
        { "Somebody's been living here a long time.",
            "Bones in the corners. Theirs, or their dinner's.",
            "Long enough to call it home.",
            "Then we're the rude guests." },
        { "Every corner has teeth.",
            "And every shadow has claws.",
            "Then we watch the corners.",
            "Light helps. A bit." },
    },
}

T["Shaper's Terrace"] = {
    Enter = {
        { "Shaper's Terrace. The titans shaped this crater.",
            "And left the dinosaurs to mind it.",
            "Hot already. It's the crater.",
            "Old stone steps, all the way down." },
    },
    Inside = {
        { "Dinosaurs. Of course.",
            "Un'Goro. They grow them big.",
            "Mind the tails.",
            "Biggest lizards I ever saw." },
        { "Mind the crystals.",
            "They hum. Did you hear?",
            "Pretty. Probably dangerous.",
            "Pylons. The titans liked their pylons." },
        { "Old titan carvings everywhere.",
            "Shapers. They made the world, the story goes.",
            "Wish they'd made it cooler.",
            "Don't touch. Last time something woke up." },
        { "The crater's breathing.",
            "Steam vents. I hope.",
            "Everything here's alive.",
            "Hot breath, at that." },
    },
}
