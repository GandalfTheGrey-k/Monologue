--[[
    Monologue Data Module: Foes
    PURE DATA TABLE. What you're fighting, in more detail:
      * Situation pools for the newer kinds of foe (pull lines), beside situations/Situations.lua
      * FoeLines[kind] = { Kill = {...}, Taunt = {...} }: a line after you kill one, and taunts for
        the Taunt button, keybind and /mono taunt when your target is a creature
      * Boss taunts: DungeonShared.BossTaunt ({boss}) and Taunt lists on the headline bosses

    Kinds come from the creature's name (Defias, Murloc, Twilight...), its beast family (Spider,
    Boar...) or its type (Undead, Demon...): see SITUATION_NAME_KEYS in Monologue_Core.lua.
    A character sheet adds its own with Profiles["Name"].FoeLines = { Murloc = { Kill = {...} } }.

    Tokens: {mob} the creature's name, {boss} the boss. Plain English; the accent goes on top.
    Loaded after dungeons/*.lua (the boss taunts attach to Data.Dungeons).
--]]

local Data = MonologueEngine.Data
local S = Data.Situations

---------------------------------------------------------------------------
-- Pull lines for the newer kinds of foe
---------------------------------------------------------------------------

S.Troll = {
    "Trolls. Watch the axes, they throw them.",
    "Mind the witch doctor. Kill the healer first.",
    "Tusks and war paint. Here they come.",
    "They regenerate. Hit hard, hit often.",
    "Another tribe that thinks this ground is theirs.",
    "Keep an eye on the shadow hunter.",
    "Trolls never come alone.",
    "Their voodoo won't save them.",
}
S.Furbolg = {
    "Furbolgs. Something's driven them mad.",
    "They used to be peaceful, these bears.",
    "Mind the shamans. They heal.",
    "Big, hairy and angry.",
    "Corrupted, all of them. Shame.",
    "Watch the claws.",
    "A whole camp of them. Careful.",
    "They're not themselves anymore.",
}
S.Worgen = {
    "Worgen. Don't let them bite.",
    "Wolf men. Arugal's curse.",
    "They're fast. Stay together.",
    "Fur, fangs and fury.",
    "Mind your neck.",
    "They hunt in packs.",
    "Silverpine's curse, walking.",
    "Once they were men.",
}
S.Twilight = {
    "Twilight's Hammer. Cultists.",
    "They want the world to end. Disappoint them.",
    "Robes and madness.",
    "Watch the casters.",
    "Doomsayers, all of them.",
    "Another cult, another bad idea.",
    "They pray to old things. Don't listen.",
    "Shut their mouths before the chanting starts.",
}
S.BurningBlade = {
    "Burning Blade. Demon-lovers.",
    "Orcs who never learned.",
    "Mind the fel magic.",
    "They'll summon something. Stop them.",
    "Shadow casters. Interrupt them.",
    "The old corruption, back again.",
    "Cultists with fire in their hands.",
    "They sold their souls. Let's collect.",
}
S.CultDamned = {
    "Cult of the Damned.",
    "Necromancers. Kill them before the dead get up.",
    "They serve the Lich King.",
    "Plague cultists. Mind the potions.",
    "They'd make us all into ghouls.",
    "Robes, skulls and bad intentions.",
    "Stop the casting.",
    "These ones chose the Scourge. Remember that.",
}
S.Blackrock = {
    "Blackrock orcs. Tough ones.",
    "The Dark Horde.",
    "Mind the warlocks among them.",
    "They still fight the old war.",
    "Orcs in black armour. Here they come.",
    "They don't surrender.",
    "Rend's soldiers.",
    "Shields up. They hit hard.",
}
S.Whelp = {
    "Whelps. Small, but they bite.",
    "Baby dragons. Still dragons.",
    "Mind the fire.",
    "Where there's whelps, there's a mother.",
    "Little scaly menaces.",
    "Swarm. Stay together.",
    "They're quick. Watch out.",
    "Dragons in miniature.",
}
S.Boar = {
    "Boar. Mind the tusks.",
    "It's going to charge.",
    "Bacon, eventually.",
    "Angry pig.",
    "Brace yourself.",
    "Tough hide on this one.",
    "Tusks first, ask later.",
    "It's not happy to see us.",
}
S.Cat = {
    "Big cat. Watch the claws.",
    "It's stalking us.",
    "Mind the pounce.",
    "Quick and quiet.",
    "Cats. Always the cats.",
    "Teeth and claws.",
    "Watch the shadows. It hides.",
    "It's hungry.",
}
S.Bat = {
    "Bats. Mind the screeching.",
    "Wings in the dark.",
    "They fly at your face.",
    "Hold still. They come from above.",
    "Bats. Of course.",
    "Mind the bite.",
    "Hear the squeaking?",
    "Swat it.",
}
S.Scorpid = {
    "Scorpid. Mind the stinger.",
    "Poison tail. Careful.",
    "Hard shell, nasty sting.",
    "Watch the claws.",
    "Desert's finest.",
    "It's armoured. Hit the joints.",
    "Mind your ankles.",
    "Sting's on the end. Stay to the side.",
}
S["Carrion Bird"] = {
    "Vultures. Waiting for someone to die.",
    "Not today, bird.",
    "They pick bones.",
    "Mind the talons.",
    "Ugly bird.",
    "It's circling.",
    "They smell death.",
    "Off with you.",
}
S.Gorilla = {
    "Gorilla. Big arms.",
    "Mind the fists.",
    "It's angry.",
    "Strong. Very strong.",
    "Thumping its chest.",
    "Don't get grabbed.",
    "Watch the swing.",
    "Jungle muscle.",
}
S.Hyena = {
    "Hyenas. Laughing at us.",
    "They hunt in packs.",
    "Mind the bite.",
    "Scavengers.",
    "That laugh.",
    "Quick little beasts.",
    "They're circling.",
    "Mangy things.",
}
S.Owl = {
    "Owl. Watch the talons.",
    "Big bird.",
    "Mind the screech.",
    "It sees everything.",
    "Feathers and claws.",
    "From above.",
    "Night hunter.",
    "Quiet wings.",
}
S.Tallstrider = {
    "Tallstrider. Long legs, short temper.",
    "Mind the kick.",
    "Big bird.",
    "It pecks.",
    "Daft-looking thing.",
    "Watch the beak.",
    "Leggy.",
    "Squawk all you like.",
}
S.Turtle = {
    "Turtle. Hard shell.",
    "Slow, but it bites.",
    "Hit the soft bits.",
    "Mind the snap.",
    "Shell's thick.",
    "This'll take a while.",
    "Patient beast.",
    "Armoured.",
}
S["Wind Serpent"] = {
    "Wind serpent. Mind the lightning.",
    "Flying snake. Lovely.",
    "It spits lightning.",
    "Watch the sky.",
    "Feathered snake.",
    "Quick one.",
    "Mind the bite.",
    "Storm in a snake.",
}
S.Crab = {
    "Crab. Mind the pincers.",
    "Hard shell.",
    "It's sideways. Watch it.",
    "Snap snap.",
    "Shore crab. Big one.",
    "Claws up.",
    "Armoured beach rubbish.",
    "Crack it open.",
}

---------------------------------------------------------------------------
-- Kill and taunt lines for each kind of foe
---------------------------------------------------------------------------

Data.FoeLines = {
    Any = {
        Kill = {
            "One less {mob}.",
            "That's that.",
            "Down you go.",
            "Stay down.",
            "Next.",
            "Not so tough.",
            "Done with you.",
            "Rest.",
        },
        Taunt = {
            "Come on, then.",
            "Over here, {mob}.",
            "You and me.",
            "Is that the best you've got? No? Show me.",
            "I've seen scarier things in my soup.",
            "Look at me. Yes, you.",
            "You're next.",
            "Try me.",
        },
    },
    Undead = {
        Kill = { "Stay dead this time.", "Back to the grave.", "Rest. Properly.", "That's one less walking corpse.", "Dust to dust.", "Lie still." },
        Taunt = { "You should have stayed buried.", "Come here, bones.", "I'll put you back in the ground.", "Rattle at me, then.", "You smell worse than you look.", "Dead and still slow." },
    },
    Demon = {
        Kill = { "Back to the Nether.", "One less demon in the world.", "Begone.", "Your masters will miss you. Not me.", "Go home.", "That's a demon dealt with." },
        Taunt = { "You don't belong here.", "Come on, hellspawn.", "I'm not afraid of you.", "Show me your fire.", "Go back where you came from.", "Smells like sulphur. That's you, isn't it?" },
    },
    Dragonkin = {
        Kill = { "Dragonkin down.", "Scales and all.", "That's a big one finished.", "No more fire from you.", "Down, lizard.", "Another for the trophy wall." },
        Taunt = { "Big lizard. Come here.", "Breathe on someone else.", "I've fought bigger.", "Your scales won't save you.", "Come on, scaly.", "Show me the fire." },
    },
    Elemental = {
        Kill = { "Back to the elements.", "Scattered.", "That's that elemental done.", "Rest, spirit.", "Gone to dust. Or water. Or smoke.", "One less angry rock." },
        Taunt = { "You're just angry weather.", "Come on, then, storm.", "I've seen bigger puddles.", "Rocks don't scare me.", "Burn yourself out.", "Here, spirit." },
    },
    Giant = {
        Kill = { "The bigger they are.", "Timber.", "That's a giant down.", "Mind the fall.", "Big, but not big enough.", "Down, big one." },
        Taunt = { "Look down. Yes, here.", "Big as a house and twice as slow.", "Come on, mountain.", "I'll chop you down to size.", "Stomp on this.", "You'll fall hard." },
    },
    Mechanical = {
        Kill = { "Scrap.", "That's broken now.", "Spare parts.", "Machine down.", "No more ticking.", "Out of gears." },
        Taunt = { "Come on, tin can.", "I'll take you apart.", "You're held together with string.", "Who built you? Badly.", "Clank at me.", "Rust bucket." },
    },
    Beast = {
        Kill = { "Easy, beast. It's over.", "Good fight, animal.", "Down.", "That's supper sorted.", "Rest, wild thing.", "One less beast." },
        Taunt = { "Here, beast.", "Easy. Or don't. Come on.", "Growl all you like.", "I'm bigger than I look.", "Shoo.", "Over here, you." },
    },
    Spider = {
        Kill = { "Squashed.", "One less spider.", "Legs everywhere.", "Good riddance, eight-legs.", "That's the web cleared.", "Stamped." },
        Taunt = { "Come here, eight-legs.", "I hate spiders. You especially.", "Web me, I dare you.", "Too many legs, too many eyes.", "I'll stamp on you.", "Creep somewhere else." },
    },
    Raptor = {
        Kill = { "Raptor down.", "Too slow, lizard.", "That's one less raptor.", "Teeth and all.", "Clever. Not clever enough.", "Off you go, lizard." },
        Taunt = { "Here, lizard.", "Come on, clever one.", "Show me those teeth.", "All teeth, no brains.", "Run at me, then.", "I've eaten raptor. Tasty." },
    },
    Wolf = {
        Kill = { "Down, dog.", "No more howling.", "One less wolf.", "That's the pack thinned.", "Good fight, wolf.", "The pack can mourn you." },
        Taunt = { "Here, pup.", "Come on, mutt.", "Howl at me.", "Bite this.", "Sit.", "Your pack can't help you." },
    },
    Bear = {
        Kill = { "Bear down.", "That's a rug.", "Sleep, big one.", "One less bear.", "Strong, but not enough.", "Good fight, bear." },
        Taunt = { "Come on, bear.", "Roar at me.", "I'm not running.", "You're all bark.", "Big and slow.", "Here, furry." },
    },
    Crocolisk = {
        Kill = { "That's a handbag.", "Croc down.", "No more snapping.", "One less crocolisk.", "Back in the water. Floating.", "Done, scaly." },
        Taunt = { "Snap at me.", "Come out of the water.", "All jaws.", "Here, croc.", "I'll make boots of you.", "Slow on land, aren't you?" },
    },
    Murloc = {
        Kill = { "One less murloc.", "No more gargling.", "Fish down.", "That's the shore a bit quieter.", "Stop wriggling.", "Back to the sea." },
        Taunt = { "Mrrgl yourself.", "Come here, fish-face.", "Gargle at me.", "You smell like low tide.", "Bring your friends. All eleven.", "Here, fishy." },
    },
    Kobold = {
        Kill = { "No candle for you.", "Kobold down.", "Back in your hole.", "That's one less rat-dog.", "You can keep the candle.", "Stay down, little one." },
        Taunt = { "Keep your candle. I'll have your tunnel.", "Come here, rat.", "Back to your tunnel.", "Smells like wet dog.", "Little digger.", "Squeak at me." },
    },
    Gnoll = {
        Kill = { "Gnoll down.", "That's one less hyena-man.", "No more cackling.", "Stay down, dog.", "Hogger's lot. One fewer.", "Done, gnoll." },
        Taunt = { "Here, mutt.", "Come on, flea-bag.", "Cackle at me.", "Bad dog.", "Riverpaw trash.", "Fetch." },
    },
    Trogg = {
        Kill = { "Trogg down.", "Back under the rock.", "One less trogg.", "Ugly and dead.", "Stay down, stone-head.", "That's the tunnel cleared." },
        Taunt = { "Come here, rock-face.", "Ugly little thing.", "Back in your hole.", "Grunt at me.", "Dig yourself a grave.", "Here, trogg." },
    },
    Ogre = {
        Kill = { "Big ogre, big fall.", "Ogre down.", "Both heads? Both done.", "That's one less ogre.", "Mind the thud.", "Dumb as rocks. Dead as rocks." },
        Taunt = { "Come on, big lad.", "Can you count to two?", "Swing your club, then.", "You smell from here.", "Ugly and slow.", "Over here, lump." },
    },
    Harpy = {
        Kill = { "No more screeching.", "Harpy down.", "Grounded.", "Feathers everywhere.", "That's the cliffs quieter.", "One less harpy." },
        Taunt = { "Screech at me.", "Come down here.", "Ugly bird.", "Mind your feathers.", "Shriek all you like.", "Down here, harpy." },
    },
    Centaur = {
        Kill = { "Centaur down.", "No more hooves.", "That's a raider finished.", "One less centaur.", "Down, horse.", "Your clan can come and collect you." },
        Taunt = { "Come on, horse.", "Gallop at me.", "Half horse, all trouble.", "Hooves won't save you.", "Here, raider.", "Kick at me." },
    },
    Quilboar = {
        Kill = { "Quilboar down.", "Back to the warren. In pieces.", "One less boar.", "That's the thorns quieter.", "Back to the mud.", "Squeal no more." },
        Taunt = { "Here, piggy.", "Come out of your thorns.", "Squeal at me.", "Back to the mud.", "Tusks won't help.", "Pig." },
    },
    Naga = {
        Kill = { "Naga down.", "Back to the depths.", "No more hissing.", "One less naga.", "Azshara's lot. One fewer.", "Sink." },
        Taunt = { "Scales and spite.", "Leave the water. I dare you.", "Snake.", "Too many arms.", "Your queen's long gone.", "Slither over here." },
    },
    Satyr = {
        Kill = { "Satyr down.", "No more corruption.", "Goat down.", "One less satyr.", "The woods are cleaner now.", "Stay down, horns." },
        Taunt = { "Come on, goat.", "Horns and lies.", "Here, satyr.", "You stink of fel.", "Prance at me.", "Corrupt someone else." },
    },
    Defias = {
        Kill = { "The Brotherhood's a man short.", "One less bandit.", "Take off the mask. Oh, too late.", "Defias down.", "No more raids from you.", "Westfall says thanks." },
        Taunt = { "Nice bandana.", "Come on, bandit.", "Hiding behind a mask? Brave.", "Your Brotherhood's done.", "Thief.", "Stormwind's coming for you. I'm first." },
    },
    Scarlet = {
        Kill = { "Your crusade's over.", "Zealot down.", "One less fanatic.", "So much for the Light.", "Red cloth, red blood.", "Rest, fool." },
        Taunt = { "Come on, zealot.", "The Light's not with you.", "Burn someone else.", "Fanatic.", "Your crusade's a joke.", "Pray all you like." },
    },
    Syndicate = {
        Kill = { "The Syndicate's a thug short.", "Syndicate down.", "No more shakedowns.", "One less thug.", "Alterac's lot. Fewer.", "Done, thief." },
        Taunt = { "Come on, thug.", "Petty crook.", "Alterac's long gone. So are you.", "Here, Syndicate.", "Thieves and cowards.", "Take your best shot." },
    },
    DarkIron = {
        Kill = { "Dark Iron down.", "Your emperor's a man short.", "One less fire-dwarf.", "Back to the forge.", "Cooled off.", "Done, Dark Iron." },
        Taunt = { "Come on, Dark Iron.", "Ragnaros won't save you.", "Fire-dwarf.", "Your forges are cold.", "Thaurissan's lapdog.", "Here, sooty." },
    },
    Bloodsail = {
        Kill = { "Pirate down.", "Walk the plank.", "One less Bloodsail.", "No more plunder.", "The sea can have you.", "Done, pirate." },
        Taunt = { "Come on, pirate.", "Scurvy dog.", "Your ship's leaking.", "Bloodsail trash.", "Swab this.", "Here, sea-rat." },
    },
    Venture = {
        Kill = { "Venture Company's a worker short.", "One less goblin.", "No more clear-cutting.", "Goblin down.", "Profits are down.", "Done, greedy." },
        Taunt = { "Come on, goblin.", "Greedy little thing.", "Your company's bankrupt.", "Venture trash.", "Here, money-grubber.", "Cut this, then." },
    },
    Troll = {
        Kill = { "Troll down. Watch it doesn't get up.", "One less troll.", "No more voodoo.", "Tusks and all.", "Stay down, troll.", "Done, tusks." },
        Taunt = { "Come on, troll.", "Your loa are laughing.", "Tusks won't save you.", "Throw your axe, then.", "Here, troll.", "Regenerate this." },
    },
    Furbolg = {
        Kill = { "Furbolg down.", "Rest. You weren't yourself.", "One less mad bear.", "Sorry, big one.", "Done, furbolg.", "Sleep it off." },
        Taunt = { "Come on, bear-man.", "Come here, shaggy.", "Growl at me.", "You've lost your mind.", "Big, mad and slow.", "The forest's ashamed of you." },
    },
    Worgen = {
        Kill = { "Worgen down.", "Rest, wolf-man.", "Curse ended.", "One less worgen.", "The curse dies with you.", "Done, worgen." },
        Taunt = { "Here, wolf.", "Come on, cursed one.", "Howl, cursed thing.", "Try biting through steel.", "Arugal's pet.", "Heel, cur." },
    },
    Twilight = {
        Kill = { "One less doomsayer.", "Twilight down.", "The world's not ending today.", "Cult's a member short.", "Hammer's dropped.", "Doom, cancelled." },
        Taunt = { "Come on, prophet.", "The end's not coming.", "Your gods are asleep.", "Robes and nonsense.", "Here, doomsayer.", "Preach at me." },
    },
    BurningBlade = {
        Kill = { "Burning Blade down.", "One less demon-lover.", "Your masters lost a servant.", "Blade's broken.", "Fire out.", "Back to the dark." },
        Taunt = { "Come on, demon-touched.", "Demon-lover.", "Your masters won't save you.", "Your fire's borrowed.", "Here, warlock.", "Fel-touched fool." },
    },
    CultDamned = {
        Kill = { "One less cultist.", "The Lich King's a servant short.", "Necromancer down.", "No more raising.", "Done, cultist.", "Stay dead. Properly." },
        Taunt = { "Come on, cultist.", "Raise this.", "Your master's far away.", "Necromancer.", "Here, ghoul-maker.", "Damned is right." },
    },
    Blackrock = {
        Kill = { "Blackrock down.", "One less Dark Horde soldier.", "Rend's a man short.", "Done, orc.", "No more war for you.", "Rend can count one fewer." },
        Taunt = { "Come on, Blackrock.", "Rend's lapdog.", "The old war's over.", "Here, orc.", "Dark Horde trash.", "Fight me." },
    },
    Whelp = {
        Kill = { "Whelp down.", "Little dragon, little death.", "No more fire.", "One less whelp.", "Little wings, still now.", "Too young to be this much trouble." },
        Taunt = { "Here, little dragon.", "Come on, whelp.", "Breathe on me.", "Tiny wings.", "Mummy's not here.", "Little lizard." },
    },
    Boar = {
        Kill = { "Bacon.", "Boar down.", "No more charging.", "That'll roast nicely.", "That one charged its last.", "Done, pig." },
        Taunt = { "Here, hog.", "Charge me, then.", "Lower those tusks.", "Come on, pig.", "Snort at me.", "I can smell you from here." },
    },
    Cat = {
        Kill = { "Cat down.", "No more stalking.", "Nine lives? Not today.", "One less cat.", "Done, kitty.", "Rest, hunter." },
        Taunt = { "Here, kitty.", "Come on, cat.", "Pounce, then.", "Hiss at me.", "Claws in.", "Over here, puss." },
    },
    Bat = {
        Kill = { "Bat down.", "Quiet in the rafters.", "Back to the cave ceiling. Permanently.", "One less bat.", "Done, flappy.", "Swatted." },
        Taunt = { "Here, bat.", "Come on, flappy.", "Squeak all you like.", "Hang somewhere else.", "Little vampire.", "Flap over here." },
    },
    Scorpid = {
        Kill = { "Scorpid down.", "No more stinging.", "Shell cracked.", "One less scorpid.", "Done, stinger.", "Tail's still twitching. Ignore it." },
        Taunt = { "Here, stinger.", "Come on, scorpid.", "Sting me, then.", "Pinch at me.", "Armoured bug.", "Over here." },
    },
    ["Carrion Bird"] = {
        Kill = { "Vulture down.", "No more circling.", "Your turn to be eaten.", "One less vulture.", "Nobody's picking my bones today.", "Should've stayed up there." },
        Taunt = { "Here, vulture.", "I'm not dead yet.", "Come down and try it.", "Stop circling.", "Bald, ugly and hungry.", "Peck at me." },
    },
    Gorilla = {
        Kill = { "Gorilla down.", "No more thumping.", "Big arms, small brain.", "One less gorilla.", "Done, ape.", "Jungle's quieter now." },
        Taunt = { "Here, ape.", "Come on, gorilla.", "Thump your chest at me.", "Big arms.", "Swing, then.", "Pick on someone your own size. Me." },
    },
    Hyena = {
        Kill = { "Hyena down.", "No more laughing.", "One less scavenger.", "Done, mangy.", "Stop cackling.", "The pack's one short." },
        Taunt = { "Here, hyena.", "Laugh at me.", "Come on, mangy.", "Scavenger.", "Your pack's thin.", "Come and laugh at this." },
    },
    Owl = {
        Kill = { "Owl down.", "No more hooting.", "Wise, but not wise enough.", "One less owl.", "Done, bird.", "No more night hunting." },
        Taunt = { "Here, owl.", "Hoot at me.", "Come on, bird.", "Who? Me.", "Big eyes.", "Swoop, then." },
    },
    Tallstrider = {
        Kill = { "Tallstrider down.", "No more kicking.", "Long legs, short life.", "One less strider.", "Long legs, folded.", "Tripped over your own legs." },
        Taunt = { "Here, leggy.", "Those legs won't save you.", "Come on, chicken legs.", "Daft thing.", "Peck, then.", "Squawk at me." },
    },
    Turtle = {
        Kill = { "Turtle down.", "Should've stayed in the shell.", "Slow and dead.", "One less turtle.", "Done, shell.", "Finally." },
        Taunt = { "Here, turtle.", "Come out of your shell.", "Slow, aren't you?", "Poke your head out.", "Hurry up.", "Shell-head." },
    },
    ["Wind Serpent"] = {
        Kill = { "Serpent down.", "No more lightning.", "Storm's over.", "One less serpent.", "Done, snake.", "Down from the sky." },
        Taunt = { "Here, snake.", "Spit at me.", "Come on, serpent.", "Flying worm.", "Lightning, then.", "Come down out of the clouds." },
    },
    Crab = {
        Kill = { "Crab down.", "Cracked.", "Supper.", "One less crab.", "Done, pincers.", "Shell's open." },
        Taunt = { "Here, crab.", "Wave those claws at someone else.", "Come on, claws.", "Sideways, are you?", "Snap, then.", "Beach rubbish." },
    },
}

---------------------------------------------------------------------------
-- Boss taunts (Taunt button, keybind, /mono taunt with a dungeon boss targeted)
---------------------------------------------------------------------------

Data.DungeonShared = Data.DungeonShared or {}
Data.DungeonShared.BossTaunt = {
    "Over here, {boss}.",
    "You're the one they talk about? Really?",
    "Come on, {boss}. Show me.",
    "I've come a long way to put you down.",
    "Your guards were softer than I expected.",
    "This is your house? Shame about the decor.",
    "Look at me, {boss}. Just me.",
    "Big for nothing.",
    "Is that the best your dungeon can do?",
    "I've seen worse. Recently.",
    "You're slower than you look.",
    "Today's your last day, {boss}.",
}

local BOSS_TAUNTS = {
    ["The Deadmines"] = { ["Edwin VanCleef"] = { "Your Brotherhood's dead, VanCleef. All of it.", "Stormwind still won't pay you. Neither will I.", "Nice ship. Shame about the captain.", "Masons should stick to stone." } },
    ["Shadowfang Keep"] = { ["Archmage Arugal"] = { "Your wolves are dead, Arugal.", "Dalaran should've locked you up.", "Mad as a hatter. Come here.", "Blink all you like." } },
    ["Wailing Caverns"] = { ["Mutanus the Devourer"] = { "Devour this.", "You're just a bad dream.", "Wake up, Naralex. This one's mine.", "Ugly thing. Come on." } },
    ["Blackfathom Deeps"] = { ["Aku'mai"] = { "Big lizard. Small brain.", "Your cult's dead. You're next.", "Come out of the water.", "Hungry? Try me." } },
    ["The Stockade"] = { ["Bazil Thredd"] = { "Back in your cell, Thredd.", "Riot's over.", "Your Brotherhood can't break you out.", "The warden sends his regards." } },
    ["Gnomeregan"] = { ["Mekgineer Thermaplugg"] = { "Traitor.", "Your machines are scrap, Thermaplugg.", "Come out of that suit.", "The gnomes want their city back." } },
    ["Razorfen Kraul"] = { ["Charlga Razorflank"] = { "Your thorns won't save you.", "Come on, old sow.", "Your warren's burning.", "Heal yourself out of this." } },
    ["Razorfen Downs"] = { ["Amnennar the Coldbringer"] = { "Cold? I've been colder.", "Your lich magic's weak.", "The Barrens don't want you.", "Come on, bones." } },
    ["Scarlet Monastery"] = {
        ["High Inquisitor Whitemane"] = { "Raise him again. I'll wait.", "Your Light's gone out.", "Inquisitor? I've got questions.", "Come down here, Whitemane." },
        ["Scarlet Commander Mograine"] = { "Your father would be ashamed.", "Come on, Mograine.", "Your crusade ends here.", "Shield up, commander." },
        ["Herod"] = { "Spin all you like.", "The Scarlet Champion? Prove it.", "Your axe is too big for you.", "Come on, Herod." },
    },
    ["Uldaman"] = { ["Archaedas"] = { "Wake up, old man.", "Your guardians are rubble.", "Titans built you. I'll break you.", "Come on, stone." } },
    ["Zul'Farrak"] = { ["Chief Ukorz Sandscalp"] = { "Your city's fallen, chief.", "Come down off your stairs.", "Sandscalp. Come here.", "Your trolls ran." } },
    ["Maraudon"] = { ["Princess Theradras"] = { "Some princess.", "Rocks don't scare me.", "Your caves are ours.", "Come on, mountain." } },
    ["Sunken Temple"] = { ["Shade of Eranikus"] = { "Wake up, dragon.", "You're just a shadow.", "Your dream's over.", "Come down here." } },
    ["Blackrock Depths"] = { ["Emperor Dagran Thaurissan"] = { "Your throne's mine, Thaurissan.", "Ragnaros won't save you.", "Moira's leaving. With us.", "Come on, emperor." } },
    ["Blackrock Spire"] = {
        ["General Drakkisath"] = { "Your guards are dead, general.", "Come on, Drakkisath.", "Nefarian's lapdog.", "The spire's ours." },
        ["Warchief Rend Blackhand"] = { "Warchief? Don't make me laugh.", "Thrall sends his regards.", "Get off your drake.", "Your father would spit on you." },
    },
    ["Dire Maul"] = { ["King Gordok"] = { "Your crown looks better on me.", "Come on, king.", "Big ogre, small crown.", "Your guards ran." } },
    ["Stratholme"] = {
        ["Baron Rivendare"] = { "Off your horse, Baron.", "Your city's dead. You're next.", "Come on, Rivendare.", "Ride at me." },
        ["Balnazzar"] = { "Show your real face, demon.", "Your crusade was a lie.", "Come on, dreadlord.", "Back to the Nether." },
    },
    ["Scholomance"] = { ["Darkmaster Gandling"] = { "Class dismissed, Gandling.", "Your students failed.", "Teleport me, then.", "Come on, headmaster." } },
    ["Alcaz Prison"] = { ["Blazeroar"] = { "Burn all you like.", "Come on, Blazeroar.", "I've had warmer baths.", "Your fire's going out." } },
}
for dungeon, bosses in pairs(BOSS_TAUNTS) do
    local d = Data.Dungeons and Data.Dungeons[dungeon]
    if type(d) == "table" and type(d.Bosses) == "table" then
        for boss, lines in pairs(bosses) do
            local entry = d.Bosses[boss]
            if entry == true or entry == nil then
                entry = {}
                d.Bosses[boss] = entry
            end
            entry.Taunt = lines
        end
    end
end
