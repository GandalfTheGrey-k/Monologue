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
                "The Twilight's Hammer prayed over your feeding pool. Their prayers stop today.",
                "Three heads, and every one of them answers to the cult.",
                "Elune's priestesses walked these halls before the sea took them. You're sleeping in their temple.",
                "The cultists call you a gift from the deep. I call you the end of their plan.",
                "Come out of the water, Aku'mai. The last of your keepers is dead.",
                "Whatever whispers to you from below won't hear you fall.",
            },
            Races = {
                NightElf = { "Elune's light reached this place once. It will again." },
            },
        },
        ["Baron Aquanis"] = {
            Any = {
                "Someone woke you with the Fathom Stone. You'll wish they hadn't.",
                "Water bound to a cult's altar. That's no way for an elemental to live.",
                "The Twilight's Hammer treat you like a well to draw from.",
                "Rise all you like, Aquanis. Water still runs downhill.",
                "You belonged to the sea once. Now you guard a flooded basement.",
                "Your waves break on the steps. So will you.",
            },
            Classes = {
                SHAMAN = { "Water, you don't belong to them." },
            },
        },
        ["Gelihast"] = {
            Any = {
                "Your shrine still blesses whoever stands at it. After today, that's us.",
                "The cult lets you keep your shrine as long as you keep your tribe in line.",
                "Murlocs in an elven temple. Elune must be furious.",
                "I've fought murlocs on every shore from Westfall to Darkshore. You're the deepest one yet.",
                "Your tribe dragged half of Darkshore's nets down here.",
                "Gurgle at me all you like, Gelihast. I know a war cry when I hear one, and that isn't it.",
            },
        },
        ["Ghamoo-ra"] = {
            Any = {
                "The cult feeds you whatever wanders in. Today that's me, and I'm not easy to chew.",
                "That shell has turned a lot of blades. Mine's sharper.",
                "You've grown fat on cult scraps in this pool.",
                "Slow, old and stubborn. I've met dwarves like you.",
                "Pull your head in if you like. I'll wait.",
                "The turtle soup in Auberdine had better be worth this.",
            },
        },
        ["Lady Sarevess"] = {
            Any = {
                "Azshara sent you up from the deep for a flooded temple. Was it worth the climb?",
                "A naga with a bow. Somebody taught you badly.",
                "The Highborne you came from would hate what you've become.",
                "Your queen sank with Zin-Azshari. You crawled out. Go back down.",
                "The naga want this temple. They'll have to take it past me.",
                "Every arrow you loose, I'm a step closer.",
            },
            Races = {
                NightElf = { "The naga were Highborne once. You've fallen a long way." },
            },
        },
        ["Lorgus Jett"] = {
            Any = {
                "Your totems answer to fire and water. Neither of them likes you.",
                "The Twilight's Hammer promises the end of the world. You'll see the end of yours first.",
                "Your cult hides in a drowned temple and calls it holy.",
                "Pray louder, Jett. Whatever's below isn't listening.",
                "Every honest shaman in Kalimdor would spit on your totems.",
                "The Argent Dawn keeps a list of cultists. You're near the top.",
            },
        },
        ["Old Serra'kis"] = {
            Any = {
                "Circle all you like. I'm not getting in the water.",
                "You've hunted these halls since the temple sank. I've hunted worse.",
                "Big teeth, old scars and one last meal you won't get.",
                "Sharks don't belong in temples. Neither do I. Let's settle it.",
                "Something's been eating the cult's divers. Good work. Now it's your turn.",
                "You're older than half the cult. You won't outlive any of us.",
            },
        },
        ["Twilight Lord Kelris"] = {
            Any = {
                "Asleep on the altar while your cult does the work. Typical lord.",
                "You dream of the end of the world. I'm the end of the dream.",
                "The Argent Dawn wants your head, Kelris. I'll make it quick.",
                "Whatever you serve below the water, it won't miss you.",
                "You put people to sleep. I'm putting you down.",
                "The Twilight's Hammer has no business in Elune's temple.",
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
                "An ambassador who brings his own fire spirits to every meeting.",
                "Ragnaros sends you to watch the Dark Irons. Who watches you?",
                "Your runes go dark one by one. You'll go dark after.",
                "Tell the Firelord the Dark Irons have new guests, and we're not leaving.",
                "The emperor's court bows to you because they fear your master. I don't.",
                "Diplomats talk. You burn. Let's see which works better on me.",
            },
            Classes = {
                SHAMAN = { "The fire speaks through you. I'll silence it." },
            },
        },
        ["Bael'Gar"] = {
            Any = {
                "The Dark Irons summoned you and then walled you in. Even they're scared of you.",
                "Two hundred years in a pit, and all you've got to show for it is a temper.",
                "Ragnaros's fire runs through you. I'll let it out.",
                "Your little fire spirits come and go. You stay right where you are.",
                "A giant in a hole is still in a hole.",
                "This mountain's been burning since Thaurissan's summoning. You're one of the embers.",
            },
            Races = {
                Dwarf = { "The Dark Irons chained you here. I'll unchain you the hard way." },
            },
        },
        ["Emperor Dagran Thaurissan"] = {
            speakers = { "Princess Moira Bronzebeard" },
            Any = {
                "Your ancestor called up the Firelord. Two hundred years later you're still his doormat.",
                "You took Moira and called it a marriage. Ironforge calls it something else.",
                "Your throne sits on top of a fire god. Doesn't that keep you up at night?",
                "Emperor of the Shadowforge, and every one of your subjects is waiting for you to fall.",
                "Your people are slaves to Ragnaros, and they call you emperor for it.",
                "Moira's standing right behind you. Ask her how loyal she feels.",
                "The War of the Three Hammers ended long ago. Your family never stopped losing it.",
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
                "You built a city for an emperor and he still treats you like a mason.",
                "That hammer on your belt was never yours to carry.",
                "Every hall down here has your name on it. So does every slave who built it.",
                "An architect who never once built a window.",
                "Your foundations are good, Fineous. Your judgment isn't.",
                "Build me a wall that can stop this.",
            },
        },
        ["General Angerforge"] = {
            Any = {
                "The Anvilrage legions answer to you. Today they'll watch you fall.",
                "Call your reserves, general. The more of them watch you fall, the better.",
                "You plan the war on Ironforge from a map table. The war came to you.",
                "Shout for help when you're losing. The whole Shadowforge will hear you lose.",
                "Thaurissan trusts you with his army. He's a poor judge of character.",
                "You've drilled your soldiers for years. They still run when I swing.",
            },
            Races = {
                Dwarf = { "Our clans fought yours for centuries. This is one more battle." },
            },
        },
        ["Golem Lord Argelmach"] = {
            Any = {
                "Every golem in this hall is a friend you had to build yourself.",
                "Wake your golems, Argelmach. I'll put them back to sleep for good.",
                "Your iron guards don't care if you live. Neither do I.",
                "The best engineer in the Shadowforge, and all he builds is slaves out of metal.",
                "When your golems fall, nobody left down here will fight for you.",
                "You gave your golems orders. You forgot to give them loyalty.",
            },
            Races = {
                Gnome = { "Your golems are clumsy. I'd have done better." },
            },
        },
        ["High Interrogator Gerstahn"] = {
            Any = {
                "Kharan Mighthammer has been in your cells long enough.",
                "You ask the questions down here. I've only got one. Ready?",
                "A shadow priest who tortures prisoners for an emperor. Even the shadow has standards.",
                "Your keys open every cell in this prison. They're mine now.",
                "The screams in this place have your name in them.",
                "Your prisoners get to watch you lose. Enjoy the audience.",
            },
            Races = {
                Dwarf = { "Your questions broke good dwarves. Here's mine." },
            },
        },
        ["High Justice Grimstone"] = {
            Any = {
                "The Ring of Law. The only law down here is whatever amuses the crowd.",
                "Pick your beasts, Grimstone. I'll pick the ending.",
                "You judge fights you'd never step into yourself.",
                "Your verdict was decided before we walked in. So was mine.",
                "Dark Iron justice. Throw strangers to beasts and call it a trial.",
                "Send in the next one. I'm only getting warmed up.",
            },
        },
        ["Houndmaster Grebmar"] = {
            Any = {
                "Your hounds smell trouble. They're smarter than you.",
                "A houndmaster who drinks with the guards while the dogs do the work.",
                "Whatever you feed your hounds, it isn't enough for today.",
                "When the dogs are gone, you're just a drunk with a whip.",
                "Call your dogs, Grebmar. I've brought something for each of them.",
                "You train beasts to hunt prisoners. Let's see how you do as the prey.",
            },
        },
        ["Hurley Blackbreath"] = {
            Any = {
                "Thunderbrew lager, brewed from a stolen recipe. Kharanos wants it back.",
                "You're drunk on somebody else's beer.",
                "Steal a dwarf's recipe and you've made an enemy for life. You've made several.",
                "Guard your casks, Hurley. I'm here for every one of them.",
                "You'd fight to the death over ale. Lucky for you, that's on offer.",
                "The Guzzler's toughest drunk. Tough isn't the same as good.",
            },
            Races = {
                Dwarf = { "Stealing Thunderbrew's secrets? That's a crime in Ironforge." },
            },
        },
        ["Lord Incendius"] = {
            Any = {
                "You forge weapons for an army that wants to burn the world. I'd rather break the anvil.",
                "The Black Anvil rings for Ragnaros. Today it rings for you.",
                "The Dark Irons think they own this forge. You know better.",
                "Every blade on that anvil was made to kill dwarves.",
                "Strike the anvil all you like. Sparks won't stop me.",
                "Ragnaros keeps his best smith in a cellar. That tells you what he thinks of you.",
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
                "The Firelord left you to watch the front door. Lowest job in the Depths.",
                "Ragnaros's fire leaks into every crack of this mountain. You're one of the cracks.",
                "You've stood guard down here for centuries. Nobody's coming to relieve you.",
                "Rock that walks and fire that thinks. Neither is your strong point.",
                "Stand in my way, Roccor. It's the last place you'll stand.",
                "Every dwarf who came this way went past you. Some of them even lived.",
            },
        },
        ["Magmus"] = {
            Any = {
                "The emperor hides behind you and his braziers. Both are going out.",
                "You're all that stands between me and Thaurissan. That's a lot of weight for one guard.",
                "Molten fists, molten head. You'll cool soon enough.",
                "Step aside, Magmus. The emperor has an appointment.",
                "Your braziers make a fine light to fall by.",
                "A doorman the size of a mountain, guarding a very small emperor.",
            },
        },
        ["Phalanx"] = {
            Any = {
                "A bouncer the size of a wall, for a tavern full of drunks.",
                "Somebody built you to keep the peace in a bar. Look how that's going.",
                "Every brawl in the Guzzler ends with you. Not this one.",
                "Iron, rivets and one job. You're about to fail it.",
                "I've been thrown out of better taverns than this.",
                "Lumber over here, tin can. Last orders.",
            },
        },
        ["Plugger Spazzring"] = {
            Any = {
                "Your ale's mostly water, Plugger. Ironforge would shut you down.",
                "Throw your mugs. I've been hit by worse in Kharanos.",
                "The best tavern in the Shadowforge. Also the only one.",
                "You'll pour your last pint today, Plugger.",
                "Lift one keg and your whole bar comes after us. Some service.",
                "Close the tap, Plugger. Nobody's paying tonight.",
            },
        },
    },
}

B["Blackrock Spire"] = {
    Bosses = {
        ["General Drakkisath"] = {
            Any = {
                "Nefarian left you at the door to his lair. Sentries don't get thanked.",
                "Your hall is the last thing between us and Blackwing Lair. Not for long.",
                "General of a dragon's army, and you've never once seen the sky.",
                "Your blood opens doors, Drakkisath. I've come to collect.",
                "Your guards are fire and steel. You'll be ash and scales.",
                "Every orc and whelp in this spire answers to you. Not one will stay to help.",
            },
            Alliance = { "Marshal Windsor got this far. I'll get further." },
            Horde = { "Rexxar told us what's above you." },
        },
        ["Gizrul the Slavener"] = {
            Any = {
                "You came for Halycon. You'll lie down beside her.",
                "A grieving worg is still a worg.",
                "The Bloodaxe raised you to kill. That works both ways.",
                "Slavering won't help you, Gizrul. It's just disgusting.",
                "Your mate's dead and your pack's scattered. Let's make it quick.",
                "Rend breeds worgs to fight a dragon's war. You deserved better.",
            },
        },
        ["Gyth"] = {
            Any = {
                "Nefarian made you to carry Rend. That's all you've ever been.",
                "Every flight's breath in one body, and you're still a pack animal.",
                "When you fall, Rend falls with you. I hope he lands hard.",
                "Your scales are a mess of every color. Nefarian's work never looks finished.",
                "Come down, Gyth. Bring your rider.",
                "The best Nefarian could make, and it still takes orders from an orc.",
            },
            Classes = {
                HUNTER = { "A chromatic drake. I'd love to have the scales." },
            },
        },
        ["Halycon"] = {
            Any = {
                "The Bloodaxe raised you to hunt for Rend. You deserved a better master.",
                "Your howl will bring Gizrul. Good. Saves us the walk.",
                "Your den's full of bones. Somebody's been feeding you well.",
                "Teeth like yours belong on a hunt in the Steppes, not in a cave for Rend.",
                "Down, Halycon. Your pack can watch.",
                "A fine wolf with a bad master.",
            },
            Races = {
                Orc = { "Orc wolves deserve better masters than Rend." },
            },
        },
        ["Highlord Omokk"] = {
            Any = {
                "Rend pays you in scraps to sit on that pile of rocks.",
                "The Spirestone ogres follow whoever hits hardest. Let's find out who that is.",
                "Your throne is a heap of rubble with a cushion on it.",
                "You're big enough to throw me across the hall. You'll have to catch me first.",
                "When you fall, your ogres will have a new highlord by dinner.",
                "You carry a piece of the Seal of Ascension. I'll take it off you.",
            },
        },
        ["Mother Smolderweb"] = {
            Any = {
                "Every web in the lower Spire is yours, and every one of them burns.",
                "Your children crawl over everything in this cave. Not for much longer.",
                "I've had enough of webs for one day.",
                "A thousand children, and not one of them will mourn you.",
                "Your bite numbs. My blade doesn't.",
                "Rend keeps spiders in his cellar. Of course he does.",
            },
        },
        ["Overlord Wyrmthalak"] = {
            Any = {
                "Overlord of the lower Spire, and you still answer to Rend.",
                "Call your guards. They come in pairs. They'll fall in pairs.",
                "The dragons upstairs don't even know your name.",
                "You've held these halls with orcs and ogres. Today you hold nothing.",
                "Your gem belongs in the Seal of Ascension. I'll carry it for you.",
                "An overlord who shouts for help the moment it gets hard.",
            },
        },
        ["Pyroguard Emberseer"] = {
            Any = {
                "Blackhand's incarcerators kept you chained so they could drink your fire.",
                "Break your chains, Emberseer. I'll break the rest.",
                "Fire that's been locked up this long doesn't know what to do with itself.",
                "You'll burn everything once you're loose. Start with me. I'm ready.",
                "The orcs who caged you are dead. You're next, and then the hall goes quiet.",
                "Your fire's been feeding the Spire's furnaces. No more.",
            },
            Classes = {
                SHAMAN = { "They bound you, Emberseer. I'll free you." },
            },
        },
        ["Quartermaster Zigris"] = {
            Any = {
                "The whole Blackrock army eats from your stores. Today they go hungry.",
                "Keep count, Zigris. You're one short.",
                "Your ledgers say this spire is well supplied. Your ledgers lie.",
                "Hide behind your crates, quartermaster. Crates don't stop arrows.",
                "Count your losses, Zigris. Start with yourself.",
                "A clerk with a gun, guarding barrels for a dragon.",
            },
        },
        ["Shadow Hunter Vosh'gajin"] = {
            Any = {
                "Your loa can see what you've become. They won't come when you call.",
                "A shadow hunter selling hexes to orcs who serve a dragon.",
                "Hex me if you can, Vosh'gajin.",
                "The Smolderthorn followed you into Rend's service. Now they die for it.",
                "Real shadow hunters answer to the spirits. You answer to a dragon.",
                "Your voodoo is good. Your choice of masters isn't.",
            },
            Races = {
                Troll = { "Real shadow hunters serve Vol'jin." },
            },
        },
        ["Solakar Flamewreath"] = {
            Any = {
                "Nefarian's nursery, and you're the nanny.",
                "Every egg in this rookery is another dragon for Nefarian's war. Not today.",
                "The whelps come screaming out of their shells. You'll go out the same way.",
                "You keep the fire warm for babies, Flamewreath. Some guardian.",
                "We'll smash the brood before it's born. Sorry. Not very sorry.",
                "Nefarian wants a new flight. He won't get it from this room.",
            },
        },
        ["The Beast"] = {
            Any = {
                "Even Rend's orcs walk around you. I'm walking through.",
                "Big, hot and hungry. Come on, then.",
                "You've been chained up here too long. It shows in your temper.",
                "Throw me if you like. I'll get back up.",
                "You've grown fat on orc rations.",
                "Heel, Beast. I said heel.",
            },
            Classes = {
                HUNTER = { "I've tamed worse. Well, almost." },
            },
        },
        ["War Master Voone"] = {
            Any = {
                "Your tribe left the jungle to serve orcs and a dragon.",
                "Throw your axes, Voone. I'll throw them back.",
                "The Smolderthorn were proud once. Now they guard Rend's stairs.",
                "A war master with no war of his own.",
                "You carry part of the Seal of Ascension. I'll take it off your body.",
                "Your axes are notched from dwarf skulls. Not from mine.",
            },
            Races = {
                Troll = { "Smolderthorn. You sold your tribe to Nefarian." },
            },
        },
        ["Warchief Rend Blackhand"] = {
            speakers = { "Lord Victor Nefarius" },
            Any = {
                "You call yourself warchief from a dragon's back.",
                "Blackhand's son, taking his orders from Nefarius.",
                "The Dark Horde is a pack of strays with a black dragon for a master.",
                "There's one warchief, Rend, and he doesn't hide in a mountain.",
                "Doomhammer cut your father down in this spire. History likes to repeat itself.",
                "You and Maim split the Blackrock clan in half. Today it's in pieces.",
                "Come down off the drake, Rend.",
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
                "You rot the forest and call it shaping.",
                "The Warpwood was a garden for the Highborne. You turned it into a sickroom.",
                "Change shape all you like. You're still a satyr.",
                "Every tree in Eldre'Thalas would pull you under if it could move.",
                "Wildshaper? All you've shaped is rot.",
                "Your satyrs gave their souls to the Legion. You gave yours for a garden.",
            },
            Classes = {
                DRUID = { "You twist the wild. I tend it." },
            },
        },
        ["Captain Kromcrush"] = {
            Any = {
                "Shout for your guards, captain. I want the whole hall to see this.",
                "The king's right hand, and soon there won't be a king.",
                "Gordok captains don't last long. You won't break the habit.",
                "Every ogre in this wing follows you. Not for much longer.",
                "Your king keeps you at the door because you're too big to fit through it.",
                "Captain of a guard that keeps falling over.",
            },
        },
        ["Cho'Rush the Observer"] = {
            Any = {
                "You watch everything, Cho'Rush. Watch this.",
                "The king's mage, hiding behind the king.",
                "An ogre who learned to read. Shame it didn't help.",
                "When Gordok falls, you'll crown whoever's left standing. Save us the time.",
                "Your spells are good for an ogre. That's not a compliment.",
                "Ogre law says the strongest rules. You're about to see who that is.",
            },
        },
        ["Guard Fengus"] = {
            Any = {
                "The tribute's ours, Fengus.",
                "Big club, slow swing, short day.",
                "Fall over quietly, Fengus. The king's napping.",
                "You're blocking the view, Fengus.",
                "Fengus guards the hall. Guards it badly.",
                "Your king won't miss you. He doesn't know your name.",
            },
        },
        ["Guard Mol'dar"] = {
            Any = {
                "The tribute's coming either way, Mol'dar.",
                "You're slow, Mol'dar. Slower than your king.",
                "Step aside. The new king's passing through.",
                "Gordok guards are all muscle. You're all muscle and nothing else.",
                "Mol'dar, you'll be guarding the floor in a moment.",
                "Your post's about to be empty.",
            },
        },
        ["Guard Slip'kik"] = {
            Any = {
                "You guard the hall like a sleeping ox.",
                "Wake up, guard. You've got company.",
                "One frost trap and you're a statue. I've seen it done.",
                "You'd make a fine doorstop, Slip'kik.",
                "Back to your post. Oh, too late.",
                "The king pays you to stand there. Keep standing.",
            },
        },
        ["Hydrospawn"] = {
            Any = {
                "The Highborne built these fountains for beauty. You fill them with spite.",
                "A water spirit trapped in a ruined city, angry at everyone who walks by.",
                "Throw your geysers. I've been wet before.",
                "You're the last thing still running in Eldre'Thalas.",
                "The satyrs keep you here like a guard dog in a fountain.",
                "Water that forgot where the sea is.",
            },
            Classes = {
                SHAMAN = { "Water, you've been twisted." },
            },
        },
        ["Illyanna Ravenoak"] = {
            Any = {
                "The Highborne's last huntress, hunting in her own garden.",
                "Your arrows find the healers. I'll find you first.",
                "Ferra's big. You're slow.",
                "You guard a quarter full of rot for a prince who feeds on demons.",
                "A huntress who never left the city walls.",
                "Your bow's older than my kingdom. Your aim isn't.",
            },
            Races = {
                NightElf = { "A Highborne archer. You chose the wrong queen." },
            },
        },
        ["Immol'thar"] = {
            Any = {
                "A demon in a cage made of elves' greed.",
                "The Shen'dralar drank your power for centuries. You'll be weaker for it.",
                "The pylons are down and your cage is open. Bad luck for you.",
                "They used you like a lamp to read by.",
                "Ten thousand years in a cage, and the first thing you see is me.",
                "Your keepers are next, Immol'thar. You go first.",
            },
            Classes = {
                WARLOCK = { "I know a bound demon when I see one. You're no friend of mine." },
            },
        },
        ["King Gordok"] = {
            Any = {
                "Your crown is about to change hands, Gordok.",
                "The ogres here will cheer for whoever wins. That's me.",
                "King of a ruined elf city. Some kingdom.",
                "Ogre law: the strongest wears the crown. Hand it over.",
                "Cho'Rush will crown me after this. He's practical.",
                "Your guards are lying in the halls. Your crown's next.",
            },
        },
        ["Lethtendris"] = {
            Any = {
                "You drink from the city's wards like a drunk at a tap.",
                "Your shadow magic leaked into the whole courtyard.",
                "Pimgib's tiny. You're not much bigger.",
                "The Highborne's old wards are failing because of you. You'll fail first.",
                "Magic like that eats the one who uses it. It's nearly done with you.",
                "You came here for power. You'll leave here without anything.",
            },
        },
        ["Magister Kalendris"] = {
            Any = {
                "The Highborne's last sorcerers, rotting in their library.",
                "Your spells are older than they are useful.",
                "Arcane wasn't enough for you, so you went to the shadow. Desperate.",
                "The Shen'dralar keep their books. They should have kept their dignity.",
                "A magister of a court that drowned ten thousand years ago.",
                "Your library's closing, Kalendris.",
            },
            Classes = {
                MAGE = { "Your magic's old and hungry. Mine's not." },
            },
        },
        ["Prince Tortheldrin"] = {
            Any = {
                "The Shen'dralar fed on a demon to keep their magic. Shameful.",
                "Eldre'Thalas fell long ago, prince. You just haven't noticed.",
                "Immol'thar's dead. Your people's lifeline is cut.",
                "A prince of the Highborne, ruling a library and a dozen ghosts.",
                "You still bow to a queen the sea swallowed ten thousand years ago.",
                "You hide behind spells and strangers. Fight me yourself.",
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
                "Pour me something, Kreeg. Then fall down.",
                "Your ale's the best thing about this place.",
                "Drunk again, Kreeg. You'll fight better sober. Probably not.",
                "The Gordok king's brewer, and his best customer.",
                "Stomp all you want. You can barely stand.",
                "Put down the keg, Kreeg. You'll need both hands.",
            },
        },
        ["Tendris Warpwood"] = {
            Any = {
                "An ancient, poisoned by the Highborne's greed.",
                "You guarded this forest once. Now you guard its rot.",
                "Your roots run through the whole wing. I'll cut them one by one.",
                "The Warpwood ends with you, Tendris.",
                "Ancients fought beside the night elves against the Legion. You've forgotten.",
                "Bent bark, sick sap, old anger.",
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
                "Your sacrifices stop today.",
                "A satyr at an altar of blood, in a city of scholars.",
                "Your altar's had enough blood. It's getting yours.",
                "The Legion taught you to love cruelty. I'll teach you to regret it.",
                "Your hooves won't carry you out of here.",
                "Whoever you're praying to over that altar isn't coming.",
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
                "Built for riots. I'm the only crowd here, and I'm not dispersing.",
                "Somebody in this city built you to protect gnomes. You forgot.",
                "Nine-sixty. Let's count you down to zero.",
                "Thermaplugg turned the city's peacekeepers on the people they kept.",
                "Your warranty just ran out.",
                "All that iron and one setting: swing.",
            },
        },
        ["Dark Iron Ambassador"] = {
            Any = {
                "Thaurissan's man in Gnomeregan, signing deals with a traitor.",
                "No treaty signed in a poisoned city is worth the ink.",
                "Your fire shield won't keep the gnomes' anger off you.",
                "What did Thermaplugg promise the Dark Irons? A city full of poison?",
                "Ironforge will want to know you were here.",
                "Your embassy's closing, ambassador.",
            },
            Races = {
                Dwarf = { "Dark Iron. You're a long way from your mountain." },
                Gnome = { "You helped ruin my home, ambassador." },
            },
        },
        ["Electrocutioner 6000"] = {
            Any = {
                "Gnome-built, and turned against gnomes.",
                "Six thousand volts and none of them aimed well.",
                "You guard the workshop key. Not for long.",
                "The gnomes made you. They'll take you apart for parts.",
                "Unplugged, rusted and forgotten. That's your future.",
                "Spark all you like. I've been hit by worse in Ironforge's tinker shops.",
            },
            Races = {
                Gnome = { "I know who built you. They'd want you switched off." },
            },
        },
        ["Grubbis"] = {
            Any = {
                "Troggs came up out of the deep and you call this home now.",
                "You're standing on gnome streets, Grubbis.",
                "Chomper's bigger than you. Smarter, too.",
                "The gnomes built every inch of this place. You just broke it.",
                "Your troggs crawled out of the deep. I'll push them back in.",
                "You smell like the deep tunnels, Grubbis.",
            },
            Races = {
                Gnome = { "Get your filthy hands off our tunnels, Grubbis." },
            },
        },
        ["Mekgineer Thermaplugg"] = {
            Any = {
                "You sold Gnomeregan to the troggs, Thermaplugg.",
                "Everyone who trusted you is dead or gone.",
                "You talked Mekkatorque into the radiation, then stayed behind to take the throne.",
                "Get out of the suit and face me.",
                "High Tinker Mekkatorque sends his regards.",
                "Every gnome in Ironforge knows your name. None of them say it kindly.",
                "King of a poisoned hole, sitting on a stolen chair.",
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
                "That's what Thermaplugg's poison became. A puddle with a grudge.",
                "A living piece of the city's ruin.",
                "Slither all you like. You're still just poison.",
                "You glow. I'll make you stop.",
                "Even Thermaplugg's mistakes have mistakes.",
                "Gnomeregan's people breathed you in. I'm breathing you out.",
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
                "You're cursed, Celebras, not lost. I'll break it the hard way.",
                "Zaetar's son, chained to his father's tomb.",
                "Fight me, then rest.",
                "The curse wants you to fight. Let's oblige it.",
                "Your father's spirit is waiting for you.",
                "When this is done, you'll remember who you are.",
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
                "Theradras made you. I'll unmake you.",
                "A rock that doesn't know when to stop.",
                "Roll at me, Landslide. Go on.",
                "Theradras made you from her own stone. You crumble like gravel.",
                "Theradras sent her biggest child. She should have sent her smartest.",
                "You shake the whole cave. You won't shake me.",
            },
            Classes = {
                SHAMAN = { "Earth, you've been bent to her will." },
            },
        },
        ["Lord Vyletongue"] = {
            Any = {
                "A satyr lord in Zaetar's tomb.",
                "Satyrs belong to the Legion. Go find it.",
                "You blink about like a cornered rat.",
                "This is a holy place, Vyletongue. You make it smell like a goat pen.",
                "The night elves you came from would spit on you.",
                "Your tongue's the only vile thing here that talks.",
            },
            Races = {
                NightElf = { "Satyrs were our people once. You shame the memory." },
            },
        },
        ["Noxxion"] = {
            Any = {
                "Maraudon's poison, given a body.",
                "You're what's left when the springs go bad.",
                "The springs will run clear without you.",
                "Your little slimes crawl after you like children. Ugly children.",
                "You're the worst smell in Desolace.",
                "Poison that walks. Disgusting.",
            },
            Classes = {
                DRUID = { "This poison is your doing, Noxxion." },
            },
        },
        ["Princess Theradras"] = {
            Any = {
                "Your children, the centaur, plague the whole of Kalimdor.",
                "Zaetar loved you. Look where that got him.",
                "Your own children killed their father. Did you teach them that?",
                "Therazane's daughter, buried in her own mountain.",
                "You poisoned the springs of Maraudon. They'll run clean again.",
                "Princess of a poisoned cave.",
                "Your mother Therazane would be ashamed.",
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
                "A walking thorn bush with a temper.",
                "You've grown too big for these caves.",
                "Thorns and teeth. Come on, Razorlash.",
                "The poison in the springs made you. Look at you.",
                "I'll prune you down to the roots.",
                "Thorns don't scare me. I've been through the Barrens.",
            },
        },
        ["Rotgrip"] = {
            Any = {
                "An old crocolisk in rotten water.",
                "Your jaws are bigger than your brain.",
                "The springs will be cleaner without you.",
                "You've been lying in the poisoned falls so long you've gone green.",
                "Big lizard. Bigger target.",
                "You're rotten through, Rotgrip.",
            },
        },
        ["Tinkerer Gizlock"] = {
            Any = {
                "A goblin digging up a holy cave for profit.",
                "Put the gadgets down, tinkerer.",
                "Your bombs won't buy you a way out.",
                "Somebody in Ratchet paid you for this. They won't get a refund.",
                "Back to Ratchet, goblin. Empty-handed.",
                "The treasure's not yours. Nothing here is.",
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
                "The Searing Blade brought a satyr under Orgrimmar. Thrall wants you both gone.",
                "Your kind sold Ashenvale to the Legion. You won't sell this city.",
                "Your poison's slow, satyr. My blade isn't.",
                "The Warchief asked for your head by name. Hold still.",
                "A satyr teaching orcs to love demons again. My people already paid for that lesson.",
                "You crept in through the chasm. You'll be carried out.",
            },
            Races = {
                Orc = { "My people know satyrs. We know how to put them down." },
            },
        },
        ["Jergosh the Invoker"] = {
            Any = {
                "Thrall named you a traitor in his own hall, Jergosh. That's an honor you won't survive.",
                "Your curses drain the strength from me. I have plenty to spare.",
                "The Searing Blade calls demons under the Warchief's feet. Not anymore.",
                "You invoke the same masters who made us slaves.",
                "Your circle smells of fel. I'll clean it with your blood.",
                "Every orc in Orgrimmar would spit at your name if they knew it. Soon they will.",
            },
        },
        ["Oggleflint"] = {
            Any = {
                "Your troggs have been chewing on Orgrimmar's foundations, Oggleflint. That stops today.",
                "You dug up into the one city full of orcs. Bad tunnel.",
                "The cultists let you live down here because you were useful. You aren't anymore.",
                "Your tribe clubs anything that walks past. Try it on me.",
                "Troggs crawled out of the earth to fight the Titans' children. You picked a smaller fight.",
                "The chasm's hot enough without you stinking it up.",
            },
        },
        ["Taragaman the Hungerer"] = {
            Any = {
                "Neeru Fireblade wants your heart. I'm here to cut it out.",
                "The Searing Blade fed you on Orgrimmar's shadow. The feast is over.",
                "You hunger for orc souls. You've chosen a city full of orcs who won't go quietly.",
                "Your fire nova burns. Your heart will burn better in Neeru's brazier.",
                "A demon under Thrall's throne. He'll hear you died there.",
                "My people broke the Legion's chains. You're one more link.",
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
                "You promised the quilboar life after death. You gave them the Scourge.",
                "Belnistrasz held your undead back so we could get to you. He bought us enough time.",
                "Kel'Thuzad sent you to raise the Barrens. Look what's left of your army.",
                "Your frost novas chill me. I've stood in worse cold to get here.",
                "The Scourge's reach ends in this barrow.",
                "The quilboar of the Downs sold you their dead. I'll take them back.",
                "Your phylactery is somewhere far away, lich. Your bones are right here.",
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
                "The Scourge stitched you together from everything the quilboar couldn't eat.",
                "Your disease clouds the whole barrow. I'll hold my breath until you fall.",
                "Your belly's full of the dead. Room for one more? Not me.",
                "You go mad when you're hurt. Let's see how mad.",
                "Amnennar built you to guard his door. You're a poor door.",
                "The flies love you, Glutton. Nobody else does.",
            },
        },
        ["Mordresh Fire Eye"] = {
            Any = {
                "You died a quilboar and came back a Scourge caster. Neither one impressed me.",
                "Your fire nova keeps your skeletons warm. They'll burn with you.",
                "Amnennar raised you to throw fire for him. He won't raise you twice.",
                "You keep your eye burning and your heart cold.",
                "The quilboar who died in these thorns would curse you, Mordresh.",
                "Every skeleton you raise is a quilboar you betrayed.",
            },
            Classes = {
                PRIEST = { "Lie down, Mordresh. Your death's long overdue." },
            },
        },
        ["Ragglesnout"] = {
            Any = {
                "You hide in the far corner of the barrow, Ragglesnout. I came anyway.",
                "Your shadow word hurts. Your aim doesn't.",
                "The quilboar of the Downs bow to a lich because priests like you told them to.",
                "You preach to a tribe of corpses.",
                "Amnennar keeps you around for your prayers. They won't save you.",
                "I've been looking for you all through these thorns.",
            },
        },
        ["Tuten'kash"] = {
            Any = {
                "Someone rang the gong, and out you crawled.",
                "Belnistrasz warned us the gong would wake something. He undersold you.",
                "Your venom webs me down. The web doesn't hold.",
                "The Scourge left you under the barrow like a trap. Here's your springer.",
                "Eight legs and every one of them about to curl up.",
                "You answer the gong. You won't answer it again.",
            },
        },
    },
}

B["Razorfen Kraul"] = {
    Bosses = {
        ["Agathelos the Raging"] = {
            Any = {
                "The quilboar say Agamaggan's spirit lives in you. He'd be ashamed.",
                "Agamaggan died fighting the Legion. You rage at people with sticks.",
                "Charlga keeps you behind her thorns like a guard dog.",
                "Your charge knocks me down. I get back up.",
                "Your rage burns hot and short. Mine's slow and lasts.",
                "The thorns grew from a demigod's blood. You're just tusks and noise.",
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
                "You twist the Razorfen's thorns into curses, Aggem. The thorns deserve better.",
                "Your boar comes at me before you do. Brave.",
                "The Crossroads has buried too many caravan drivers because of you.",
                "Your curse is slow. So are you.",
                "You pray to Agamaggan's blood with demons whispering in your ear.",
                "Every thorn in this place will look nicer with you hanging from it.",
            },
            Horde = { "The Crossroads sent word about you, Thorncurse." },
        },
        ["Blind Hunter"] = {
            Any = {
                "You hang from the ceiling and listen for footsteps. Listen to these.",
                "No eyes, all ears. Hear me coming?",
                "The quilboar leave you in the dark because nobody else wants you near them.",
                "You hunt by sound. I'll be loud about it.",
                "Your shriek's the only thing you've got left. Go on.",
                "A whole life spent in the dark. I'll end it in the dark too.",
            },
            Classes = {
                HUNTER = { "I hunt with my eyes open." },
            },
        },
        ["Charlga Razorflank"] = {
            Any = {
                "Agamaggan's blood made these thorns. You turned them into a fortress for traitors.",
                "You made a pact with the Scourge to keep your tribe safe. How's that going?",
                "Your warriors are boar meat now, Charlga.",
                "All that wisdom, and you trusted a lich.",
                "You heal your guards while they die around you. Heal yourself next.",
                "Willix the Importer told me where to find you. He was glad to.",
                "The Razorfen raid every road in the Barrens on your word. Not after today.",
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
                "You speak to the dead, Jargba. They told me where you were.",
                "Your mind control won't hold long. I'll come back angrier.",
                "The Scourge whispers through you to the rest of the Kraul.",
                "You learned death magic from a lich and taught it to your tribe.",
                "Speak to your ancestors, Jargba. Tell them what you did to their thorns.",
                "Your dark speech is the only power you've got.",
            },
        },
        ["Earthcaller Halmgar"] = {
            Any = {
                "You call earth spirits to fight for the Razorfen. The earth's been lent, not given.",
                "Your stone elemental will crumble the moment you do.",
                "The quilboar dig these thorns deep. I'll dig your grave in them.",
                "You shake the ground. I don't fall that easily.",
                "Earthcaller, the earth hasn't answered you honestly in years.",
                "Every spirit you bind here wants to go home.",
            },
            Classes = {
                SHAMAN = { "The earth spirits hate being caged, Halmgar. They'll be glad I came." },
            },
        },
        ["Overlord Ramtusk"] = {
            Any = {
                "You command Charlga's warriors and lose them one by one.",
                "Your battle cry won't scare me. It barely scared your guards.",
                "The Kraul was sacred ground once. You made it a barracks.",
                "Your tusks are chipped, Ramtusk. Mine aren't.",
                "All those scars, and you never learned to stay out of a fight you'd lose.",
                "Charlga sent you to stop me. She'll need a new overlord.",
            },
        },
        ["Roogug"] = {
            Any = {
                "You throw stone spells from a quilboar's gate. The gate's open now.",
                "Your earthbind holds my feet. It doesn't hold my temper.",
                "The Kraul's front door had one guard. You.",
                "Every caravan that died on the Barrens road passed your gate first.",
                "Your totems won't stand longer than you do.",
                "Stand aside, Roogug, or fall aside.",
            },
        },
    },
}

B["Scarlet Monastery"] = {
    Bosses = {
        ["Arcanist Doan"] = {
            Any = {
                "The Crusade burns mages for heresy, and keeps you in its library. Hypocrites.",
                "Your arcane shield pops eventually, Doan. Then it's my turn.",
                "You guard every book the Crusade wants nobody else to read.",
                "Your detonation's loud. I've learned to step back.",
                "A scholar who serves zealots. You knew better.",
                "Every page in this library will outlast you.",
            },
        },
        ["Bloodmage Thalnos"] = {
            Any = {
                "The Crusade buried you in its own graveyard. You didn't stay down.",
                "You fought the Scourge for the Crusade and ended up one of them.",
                "Your flame spikes come from a dead man's veins.",
                "Even the Scarlets are afraid of what's in their cemetery.",
                "Blood magic and a grave. You picked a bad path both times.",
                "I'll put you back where they buried you.",
            },
            Classes = {
                MAGE = { "Blood magic. You gave up everything Dalaran taught." },
            },
        },
        ["Herod"] = {
            Any = {
                "You've been waiting for a real challenge, Herod. Here I am.",
                "Your whirlwind's loud. Step out of it and fight.",
                "The Scarlet Champion guarding a room full of spare armor.",
                "Your recruits rush in when you fall. They'll fall faster.",
                "You train men to kill farmers and call it a holy war.",
                "All that spinning, Herod. You'll still fall over.",
            },
            Classes = {
                WARRIOR = { "A champion who only fights in his own hall. Come outside sometime." },
            },
        },
        ["High Inquisitor Fairbanks"] = {
            Any = {
                "You saw what Renault did to his father, Fairbanks. The Crusade hid you for it.",
                "They buried their own inquisitor under the cathedral.",
                "You know the truth about the Ashbringer. Pity it rots with you.",
                "The Crusade cast you out and locked the door. I found the key.",
                "You served Alexandros Mograine once. Look at you now.",
                "Whatever's left of your faith, Fairbanks, I'll put it to rest.",
            },
        },
        ["High Inquisitor Whitemane"] = {
            Any = {
                "Your crusade burns the living to save them. Some salvation.",
                "Raise him as often as you like, Whitemane. I'll put him down every time.",
                "You call it the Light. I call it murder.",
                "You put us to sleep and bring Mograine back. Cheap trick.",
                "You burn villages and call it mercy.",
                "Your Light's gone red, Whitemane.",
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
                "You train hounds to run down refugees, Loksey.",
                "Your bloodlust spreads to your dogs. It won't spread to me.",
                "The Crusade's hounds have chased their last farmer.",
                "Your hounds die first. Then the man who trained them.",
                "Every dog you've raised learned cruelty from you.",
                "Call your hounds, Loksey. I'll wait.",
            },
            Races = {
                Scourge = { "Your hounds have chased my kind for years. No more." },
            },
        },
        ["Interrogator Vishas"] = {
            Any = {
                "You want me to tell you everything, Vishas? Here it is.",
                "You cut confessions out of people who had nothing to confess.",
                "The Crusade's torturer, hiding in its cellar.",
                "Your questions are over, Vishas.",
                "Your cellar smells of fear. Yours, soon.",
                "You torture farmers and call it holy work.",
            },
            Races = {
                Scourge = { "You cut my kin open and called it questioning." },
            },
        },
        ["Scarlet Commander Mograine"] = {
            Any = {
                "Your father carried the Ashbringer. You led him into an ambush.",
                "You betrayed Alexandros for Balnazzar's promises.",
                "Whitemane keeps you around because you get back up. So do I.",
                "Your father would weep to see what you've become.",
                "Commander of a crusade that kills its own.",
                "Lay down your shield, Mograine. The Ashbringer's been waiting for you.",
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
                "Caer Darrow was a lovely place before your school.",
                "You scatter us through your rooms. We'll come find you.",
                "Kel'Thuzad hired you to teach his cult. That teaching ends today.",
                "Every necromancer in this school learned from you.",
                "Headmaster of a school where the pupils rot.",
                "You taught the Cult to raise the dead. Class dismissed.",
                "The Barovs sold you this island. Their heirs want it back.",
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
                "Eva Sarkhoff sent me, Krastinov. She remembers what you did to her family.",
                "You cut the Sarkhoffs apart and called it research.",
                "The Butcher of Caer Darrow, still in his surgery.",
                "Put the knife down, doctor. You're not operating today.",
                "Your frenzy won't help. It'll just make you sloppy.",
                "A healer who only cuts.",
            },
        },
        ["Instructor Malicia"] = {
            Any = {
                "You teach the Cult's students how to kill. Here's a lesson back.",
                "Your shadow bolts are strong. My patience is stronger.",
                "You train necromancers for Kel'Thuzad's armies.",
                "Every student in this hall answers to you. None will help you.",
                "Instructor of nothing worth learning.",
                "Class is over, Malicia.",
            },
            Classes = {
                PRIEST = { "You taught death to children." },
            },
        },
        ["Jandice Barov"] = {
            Any = {
                "Your family sold Caer Darrow to Kel'Thuzad, Jandice.",
                "You hide in a crowd of yourselves. I'll check them all.",
                "Copies of a Barov. Twice the shame.",
                "Your curse of blood won't stick long.",
                "Your brothers' heirs are fighting over the deed. Nobody's fighting over you.",
                "Your illusions are cheap, Jandice.",
            },
            Races = {
                Human = { "The Barovs betrayed Lordaeron for a little power." },
            },
        },
        ["Kirtonos the Herald"] = {
            Any = {
                "The Blood of Innocents called you to the brazier. Wrong crowd.",
                "You fly in like a bat and fight like a ghoul.",
                "Your disarm takes my weapon. I'll take your wings.",
                "Gandling's gatekeeper came when the blood burned.",
                "Half bat, half gargoyle, all trouble.",
                "The brazier called you. I'll send you back.",
            },
        },
        ["Lady Illucia Barov"] = {
            Any = {
                "You sold your home to the Cult of the Damned.",
                "Your fortune's ash, Lady Barov.",
                "The Barovs traded Caer Darrow for a seat in Gandling's school.",
                "Your heirs want the family deed. You won't need it.",
                "You fear the shadows you call. You should.",
                "Your family's buried in this school. You're next.",
            },
        },
        ["Lord Alexei Barov"] = {
            Any = {
                "You sold Caer Darrow to Kel'Thuzad and moved into his school.",
                "Your heirs are fighting over your estate already, Barov.",
                "Your family's line ends in this room.",
                "Lord of a sold estate.",
                "Your unholy aura chills the room. I've been colder.",
                "Weldon and Alexi want your deed. One of them gets it tonight.",
            },
            Races = {
                Scourge = { "You sold your people's lives, Barov. I'm one of them." },
            },
        },
        ["Lorekeeper Polkelt"] = {
            Any = {
                "Every page in your library is a plague recipe. They're all going in the fire.",
                "Your acid eats armor. I'll take it off myself.",
                "You keep the lore of rot, Polkelt. Rot with it.",
                "You teach the Scourge how to spread its plague.",
                "A librarian with acid for ink.",
                "The Cult's knowledge dies with its keeper.",
            },
            Classes = {
                MAGE = { "Some books should never be read. Yours are first." },
            },
        },
        ["Marduk Blackpool"] = {
            Any = {
                "You watch the Cult's experiments from the viewing room, Marduk.",
                "Your blade's cold and your shield's made of shadow.",
                "A death knight on guard duty. How far you've come.",
                "Your shadow shield won't last as long as my patience.",
                "The Scourge's knights look down on this school. You got stuck in it.",
                "Back to the dark, knight. The students need a new teacher.",
            },
        },
        ["Ras Frostwhisper"] = {
            Any = {
                "You gave your heart away to become a lich. Poor trade.",
                "Magistrate Marduke told me how to break your soul vessel.",
                "Your frost won't save your school, Ras.",
                "Your phylactery's cracked. So is your plan.",
                "A lich in a tower, shivering in his own cold.",
                "You were a man once. I'll make you mortal again before I kill you.",
            },
            Classes = {
                MAGE = { "You studied ice until it ate you." },
            },
        },
        ["Rattlegore"] = {
            Any = {
                "You're built from every student who failed their exams.",
                "Rattle all you want.",
                "A pile of bones stacked up tall in the Cult's basement.",
                "Rattle louder, Rattlegore. I'm not scared.",
                "Your bones come apart today. All of them.",
                "The necromancers stitched you together and forgot to give you a brain.",
            },
            Classes = {
                PRIEST = { "Bones belong in the earth." },
            },
        },
        ["The Ravenian"] = {
            Any = {
                "You were someone's homework.",
                "The Cult keeps you in a pit and feeds you its failures.",
                "You trample anything close. I'm not standing close.",
                "You're someone's failed homework, Ravenian.",
                "Hungry? You'll find me hard to chew.",
                "Even necromancers keep their worst mistakes in the basement.",
            },
        },
        ["Vectus"] = {
            Any = {
                "You breed plagued hatchlings for the Scourge, Vectus.",
                "Your blast wave burns. Your eggs burn better.",
                "Your lab's closing, Vectus.",
                "Teaching children to raise the dead. Vile.",
                "The Scourge wants dragons. You gave it whelps.",
                "Your plague jars are cracking, Vectus.",
            },
        },
    },
}

B["Shadowfang Keep"] = {
    Bosses = {
        ["Archmage Arugal"] = {
            Any = {
                "The Kirin Tor sent you to fight the Scourge. You called something worse.",
                "Dalaran sent you to win a war. You broke a kingdom instead.",
                "Silverlaine's keep never belonged to you.",
                "Call your children, Arugal. I've met them already.",
                "You blink away every time we get close. The keep isn't that big.",
                "Your wolves ran wild through Silverpine because you couldn't hold their leash.",
                "Fenrus is dead. You came down to see who did it. Here I am.",
                "The Kirin Tor will be glad to hear you're gone.",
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
                "Arugal took your keep and your peace, Silverlaine. I'm sorry for that.",
                "Rest, Silverlaine. This isn't your fight anymore.",
                "You haunt the hall you used to rule.",
                "Your keep was a lord's house once. Now it's a kennel.",
                "Whatever bound you here, I'll cut it.",
                "You held this keep once. Let it go.",
            },
            Races = {
                Human = { "You were a lord of Lordaeron. You deserved a better end." },
            },
        },
        ["Commander Springvale"] = {
            Any = {
                "You swore oaths to the Silver Hand and broke them for Arugal.",
                "A paladin's hammer in a madman's hall.",
                "Your loyalty went to the wrong master, commander.",
                "Your hammer's tarnished, Springvale.",
                "You heal yourself with Light that won't stay with you.",
                "The Light left you. So will your life.",
            },
            Classes = {
                PALADIN = { "You swore the same oaths I did, Springvale. Remember them." },
            },
        },
        ["Fenrus the Devourer"] = {
            Any = {
                "The biggest of Arugal's sons. He'll miss you.",
                "Your poison bite is the worst thing about you.",
                "When you fall, your master comes down to see. Good.",
                "Arugal's prize wolf, and still on a leash.",
                "You devour everything that comes through the door.",
                "Devour me? You'll choke.",
            },
        },
        ["Odo the Blindwatcher"] = {
            Any = {
                "A blind wolf guarding a bridge. Arugal has a sense of humor.",
                "Your howl makes you stronger. It also tells me where you are.",
                "You can't see me, Odo. You'll feel me.",
                "You watch the courtyard with no eyes.",
                "Arugal's children all have something missing. Yours is obvious.",
                "Howl all you like. I'm not running.",
            },
        },
        ["Razorclaw the Butcher"] = {
            Any = {
                "The keep's kitchen has fed on travelers long enough.",
                "Your cleaver's dull, Razorclaw.",
                "You carve meat for Arugal's wolves.",
                "Butchers belong in towns. You belong in a grave.",
                "Your mortal strike hits hard. Hit me once.",
                "The kitchen's closed, butcher.",
            },
        },
        ["Rethilgore"] = {
            Any = {
                "You keep Deathstalker Adamant and Sorcerer Ashcrombe locked up. Not for long.",
                "Hand over the keys, jailer.",
                "Your cells are opening today.",
                "A wolf with keys. Arugal's a strange master.",
                "The prisoners hear you die, and they'll walk free.",
                "Every cell in this keep is about to empty.",
            },
            Horde = { "The Forsaken in your cells are going home." },
        },
        ["Wolf Master Nandos"] = {
            Any = {
                "You breed Arugal's wolves like hounds.",
                "Your pack's thinner than it was.",
                "Call your wolves. I'll put them down.",
                "A wolf master with no wolves left.",
                "You keep a kennel in a nobleman's house.",
                "The Lupine Horror's waiting for you behind me.",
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
                "Duke Zverenhoff wants the Scarlet archive burned. You're in the way.",
                "You keep the Crusade's lies in neat little shelves.",
                "Put down the torch, archivist.",
                "An archivist who burns history. How Scarlet.",
                "The Argent Dawn knows what's in your files.",
                "Your records go up in smoke with you.",
            },
            Classes = {
                MAGE = { "Burning a library? You're beneath contempt." },
            },
        },
        ["Balnazzar"] = {
            speakers = { "Grand Crusader Dathrohan" },
            Any = {
                "Dathrohan was a good man before you wore him.",
                "A dreadlord in crusader's red.",
                "The Scarlet Crusade answered to a demon all along.",
                "You turned Mograine against his father. I'll remember that.",
                "Your brother Varimathras serves the Forsaken now. Did you know?",
                "You hid behind a crusade because you're a coward.",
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
                "Kel'Thuzad gave you a horse and took your soul.",
                "You sold Stratholme to the Cult of the Damned before it ever burned.",
                "Your ziggurats are falling one by one.",
                "Ysida Harmon's waiting in your cage. I'm not late.",
                "Your horse can't carry you out of this one, Baron.",
                "Rivendare, Kel'Thuzad won't save you.",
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
                "You were a lady of Stratholme before the plague came.",
                "Your wail doesn't scare me.",
                "Get out of my head, banshee. There's no room.",
                "You possess people because you've got nothing left of your own.",
                "Your ziggurat guards the Baron. It's coming down.",
                "You were a lady once. Now you're a scream.",
            },
            Races = {
                Scourge = { "The Dark Lady would be ashamed of you, banshee." },
            },
        },
        ["Cannon Master Willey"] = {
            Any = {
                "You aim your cannons at the Scourge and hit your own men.",
                "Your riflemen fall faster than you reload.",
                "Put down the fuse, Willey.",
                "The Scarlet bastion's last gunner.",
                "All that powder and you still can't hit me.",
                "Your cannon's empty, Willey.",
            },
            Races = {
                Dwarf = { "I know cannons, Willey. Yours is poorly kept." },
            },
        },
        ["Hearthsinger Forresten"] = {
            Any = {
                "You sang in Stratholme's taverns when it was alive.",
                "Your song stopped when the city fell.",
                "Sing one more for the dead, then join them.",
                "Your voice puts fear in people. Not in me.",
                "There'll be no encore, Forresten.",
                "Even the ghosts don't want to hear you anymore.",
            },
            Races = {
                Human = { "You sang for Stratholme once. Rest now." },
            },
        },
        ["Magistrate Barthilas"] = {
            Any = {
                "You held court for Stratholme's rich and let the poor rot in the plague.",
                "You ran for the Baron's gate the moment you saw us.",
                "The Scourge kept you in office. Strange choice.",
                "Court's adjourned, Barthilas. Permanently.",
                "A magistrate of the dead. What's the verdict?",
                "You can't run far in a city full of walls.",
            },
            Races = {
                Human = { "You judged this city once. Now I judge you." },
            },
        },
        ["Maleki the Pallid"] = {
            Any = {
                "Your ziggurat feeds the Baron's power. It's coming down.",
                "Your frost won't hold me.",
                "Maleki, you look like a corpse left out in the snow.",
                "You drain the life out of anyone near you.",
                "Your frost can't freeze a temper like mine.",
                "Pale, cold and about to be broken.",
            },
            Classes = {
                MAGE = { "Frost magic in a dead man's hands. Wasted." },
            },
        },
        ["Malor the Zealous"] = {
            Any = {
                "Aurius wants the Medallion of Faith back. It's in your strongbox.",
                "Your zeal burned out.",
                "The Crusade's last fanatic in this city.",
                "Shout your prayers louder. Nobody's listening.",
                "You hoard a medallion of faith and have none left.",
                "The Crusade's maddest man, in its maddest city.",
            },
            Races = {
                Scourge = { "You'd burn me twice if you could, Malor." },
            },
        },
        ["Nerub'enkan"] = {
            Any = {
                "The Scourge marched your people's kingdom into its army. You're still marching.",
                "Your ziggurat falls next.",
                "Eight legs and no heart.",
                "Your crypt scarabs crawl out of every corpse. I'll stamp them flat.",
                "Spin your webs. I'll cut them.",
                "A spider guarding a ziggurat. Unlucky spider.",
            },
        },
        ["Ramstein the Gorger"] = {
            Any = {
                "Stitched together from a city's dead.",
                "Your hooks won't hold me, Ramstein.",
                "You kick people across the slaughterhouse. Try me.",
                "Ramstein, you're a pile of stitches and spite.",
                "When you fall, the Baron's guards come. Let them.",
                "You're the last door before the Baron. I'm going through.",
            },
            Classes = {
                PALADIN = { "Every piece of you was a person once." },
            },
        },
        ["The Unforgiven"] = {
            Any = {
                "Whatever you did when the city fell, it's over.",
                "Your guilt has kept you here long enough.",
                "Stratholme's dead deserve rest. You included.",
                "Your frost breath is the last thing you have.",
                "Let go. The Scourge is gone from your corner of the city.",
                "Whatever you couldn't forgive, I won't hold you to it.",
            },
            Classes = {
                PALADIN = { "The Light can forgive you even if Stratholme can't." },
            },
        },
        ["Timmy the Cruel"] = {
            Any = {
                "Timmy. Not a name I expected to fear.",
                "Timmy the Cruel. Let's see how cruel.",
                "You crawled out of the market square when the ghouls fell.",
                "Timmy. Big name for a ghoul.",
                "Cruel? I'll show you cruel.",
                "Every ghoul in the square went down before you. You're next.",
            },
        },
    },
}

B["Sunken Temple"] = {
    Bosses = {
        ["Atal'alarion"] = {
            Any = {
                "The Atal'ai hid you under a puzzle of statues. We solved it.",
                "You've guarded the lower temple since Ysera sank it.",
                "A guardian of stone and blood magic. One of those I can break.",
                "Your sweeping blows knock people flat. They get up.",
                "The Atal'ai are hiding upstairs, Atal'alarion. You're the one they left behind.",
                "Every statue down here was a lock. You're the last one.",
            },
        },
        ["Avatar of Hakkar"] = {
            Any = {
                "The Atal'ai sank a city trying to bring you through. They got a shadow.",
                "The eternal flames are going out, Soulflayer.",
                "Only a shadow of a god, and still too much of one.",
                "Your Atal'ai bled themselves dry for you. You won't even last the night.",
                "Ysera's flight drowned this temple to keep you out. I'll finish the job.",
                "Your body waits in Zul'Gurub. This one ends here.",
            },
            Races = {
                Troll = { "The Gurubashi broke under you. The Darkspear won't." },
            },
        },
        ["Dreamscythe"] = {
            Any = {
                "Ysera sent you to keep Hakkar's priests asleep. Now you guard them.",
                "Eranikus's madness got into you, Dreamscythe.",
                "Your acid breath burns. So did the Nightmare that took you.",
                "Ysera would weep to see you.",
                "A green dragon gone sour.",
                "The swamp has eaten your scales and your sense.",
            },
            Classes = {
                DRUID = { "The Dream is sick, and you're part of the sickness." },
            },
        },
        ["Hazzas"] = {
            Any = {
                "Ysera trusted you with this temple. Look at you.",
                "The Emerald Dream sent you once. It wants you back.",
                "Your scales have gone grey, Hazzas. So has your heart.",
                "You fell under the same madness as Eranikus.",
                "Your breath stinks of the swamp.",
                "Another green dragon lost to bad dreams. You won't be the last.",
            },
        },
        ["Jammal'an the Prophet"] = {
            Any = {
                "The Gurubashi cast the Atal'ai out for worshipping Hakkar. They should have finished it.",
                "Your god's a shadow and your temple's a puddle.",
                "You prophesied Hakkar's return. Prophesy this.",
                "Your hex turns people into frogs. The frogs are still angry.",
                "The Atal'ai have bled for you for a thousand years, Jammal'an.",
                "Ogom's dead. Your prophet's chair is next.",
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
                "You came to keep the Atal'ai sleeping. Now you sleep with them.",
                "Wake up from the Nightmare, Morphaz.",
                "Ysera's ashamed of you.",
                "Your shard's the only thing worth taking from you.",
                "Your scales flake off in the swamp water.",
                "The Nightmare twisted Eranikus first. You followed.",
            },
        },
        ["Ogom the Wretched"] = {
            Any = {
                "Even the Atal'ai call you wretched, Ogom.",
                "Your blood prayers stop here.",
                "Jammal'an keeps you as his shadow priest. Poor job.",
                "Your curse of tongues won't stop me casting.",
                "Your prayers to Hakkar fall on dead ears.",
                "You bled the swamp's trolls dry for a god who isn't coming.",
            },
            Races = {
                Troll = { "Hakkar's priests don't speak for the trolls." },
            },
        },
        ["Shade of Eranikus"] = {
            Any = {
                "Ysera's consort, lost to a nightmare.",
                "Wake up, Eranikus. This isn't you.",
                "The Emerald Dream wants you back clean.",
                "Fight it, Eranikus. You're stronger than this.",
                "Ysera's consort, chained in a swamp.",
                "Itharius waits in the swamp for news of you. He'll hear you're free.",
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
                "The Nightmare got to you first.",
                "Ysera's dragons were meant to guard this temple. You let it rot.",
                "Weave what you like. I'll cut it.",
                "Your dreams are torn, Weaver.",
                "A green dragon gone wrong.",
                "You fly sick circles in a drowned temple.",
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
                "Your ship's never touched the sea, captain.",
                "VanCleef hired you to sail a boat in a cave.",
                "Every pirate dreams of a big score. Yours ends here.",
                "Your cleave hits everyone near you. We'll spread out.",
                "Your crew's thin, Greenskin. Thinner after this.",
                "A goblin captain with a Defias paycheck.",
            },
        },
        ["Cookie"] = {
            Any = {
                "Cookie, put down the ladle.",
                "The Brotherhood's cook. I hope dinner was good.",
                "You've been throwing food at us, murloc. That's enough.",
                "Your stew's terrible, Cookie.",
                "VanCleef hired a murloc for his galley. He's desperate.",
                "Your ladle's no match for a sword.",
            },
        },
        ["Edwin VanCleef"] = {
            Any = {
                "You were a stonemason once. You should have stayed one.",
                "Stormwind's nobles cheated you. Westfall's farmers didn't.",
                "The Brotherhood ends in this cave, VanCleef.",
                "Westfall's farmers paid for your grudge. Now you pay.",
                "You built a city's walls. Now you hide under a hill.",
                "Gryan Stoutmantle sends his regards from Sentinel Hill.",
                "Your blackguards come running when you call. Call them.",
                "You hid a ship in a mine. Clever, and still not enough.",
                "You signed your letters to Stoutmantle like a gentleman. You burned Moonbrook like a bandit.",
                "The House of Nobles never paid you. Now you'll never collect.",
                "Your Defias wear red masks so the farmers can't see who robs them. I see you.",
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
                "You melt Westfall's iron for thieves, Gilnid.",
                "The foundry's going cold.",
                "All that molten metal and not one honest coin in it.",
                "Westfall's farmers will sleep better without your smoke.",
                "Your foundry builds the Defias their ship. Not anymore.",
                "You keep goblin workers in chains to run your smelter.",
            },
        },
        ["Mr. Smite"] = {
            Any = {
                "Put the axes down, Smite. You'll want both hands.",
                "First mate of a ship that never sails.",
                "Swap your weapons all you like, Smite. None of them will help.",
                "Stomp the deck, Smite. It's the last thing you'll do.",
                "You shout for your crew. They won't come.",
                "A tauren who sold his spirit to the Defias.",
            },
        },
        ["Rhahk'Zor"] = {
            Any = {
                "Rhahk'Zor, the Brotherhood's hired ogre.",
                "VanCleef pays you in what, exactly?",
                "You guard a hole for a man who'd sell you for a copper.",
                "Smash all you like, ogre. I'm still here.",
                "Your boss is down the tunnel. You'll never see him again.",
                "You guard the first door. You're the first to fall.",
            },
        },
        ["Sneed"] = {
            Any = {
                "Without your machine you're just a small goblin with big debts.",
                "You cut Westfall's timber for the Defias.",
                "Your lumber mill builds VanCleef his ship.",
                "Run, Sneed. Your legs are shorter than my reach.",
                "Your shredder's scrap, Sneed. You're next.",
                "Goblins work for anyone who pays. VanCleef pays in stolen coin.",
            },
        },
        ["Sneed's Shredder"] = {
            Any = {
                "Get out of that shredder, Sneed.",
                "I'll take this heap apart one bolt at a time.",
                "Your saw arm's coming off.",
                "Come out of the tin can and fight.",
                "That shredder cut half the lumber for VanCleef's ship.",
                "Your saw cuts wood. I'm not wood.",
            },
        },
    },
}

B["The Stockade"] = {
    Bosses = {
        ["Bazil Thredd"] = {
            Any = {
                "VanCleef sent you in to start a riot. You started one.",
                "Warden Thelwater wants his keys back.",
                "Your riot's over, Thredd. The cells are waiting.",
                "VanCleef won't pay your bail.",
                "Your Defias brothers are dead in the Deadmines. You'll join them.",
                "The warden wants a word. So do I.",
            },
            Alliance = { "Stormwind's cells were too kind to you." },
        },
        ["Bruegal Ironknuckle"] = {
            Any = {
                "You've been hiding in the back cell. Come out.",
                "Big hands, slow feet.",
                "Ironknuckle. Let's see how iron.",
                "The riot let you out. I'll put you back.",
                "Stormwind locked you up for a reason.",
                "You're the quiet one. Not for long.",
            },
            Races = {
                Dwarf = { "A dwarf behind Stormwind's bars. Shameful." },
            },
        },
        ["Dextren Ward"] = {
            Any = {
                "Councilman Millstipe in Darkshire wants your head, Ward.",
                "You killed for pleasure. Now it's my turn.",
                "The courts were kind to you. I won't be.",
                "Your fear doesn't work on me.",
                "Back to your cell, Ward. Or the grave.",
                "Duskwood remembers the people you buried.",
            },
        },
        ["Hamhock"] = {
            Any = {
                "You eat better in prison than most in Westfall.",
                "Riot leader? You're a bully with keys.",
                "Your chain lightning won't help you in a cell.",
                "Back in your cell, Hamhock. Dinner's late today.",
                "A big ogre in a small prison. Something had to give.",
                "Sit down, Hamhock. The riot's over.",
            },
        },
        ["Kam Deepfury"] = {
            Any = {
                "The Wetlands remember what you did at Dun Modr.",
                "The Dark Irons left you to rot here.",
                "Thaurissan forgot you, Kam.",
                "Motley Garmason wants your head. He's been waiting.",
                "A Dark Iron spy, rotting in a Stormwind cell.",
                "Your riot ends in a Stormwind cell.",
            },
            Races = {
                Dwarf = { "You murdered dwarves at Dun Modr. Ironforge hasn't forgotten." },
            },
        },
        ["Targorr the Dread"] = {
            Any = {
                "Redridge has buried a lot of people because of you, Targorr.",
                "Stormwind locked you up for good reason.",
                "Dread? I've seen scarier things in Duskwood.",
                "Your cell's waiting, Targorr.",
                "Guard Berton wants proof you're dead. I'll take your head.",
                "An orc in a Stormwind cell. Long way from home.",
            },
        },
    },
}

B["Uldaman"] = {
    Bosses = {
        ["Ancient Stone Keeper"] = {
            Any = {
                "You keep the titans' halls clean of intruders. Not this one.",
                "Your sand storms don't hide you.",
                "You've waited a long time for someone to fight.",
                "Old stone, about to become gravel.",
                "The titans aren't coming back for you.",
                "Your halls are full of dwarves and troggs now.",
            },
        },
        ["Archaedas"] = {
            Any = {
                "The titans left you to guard this place. Not from me.",
                "Old stone. Older than Ironforge.",
                "Your makers left long ago. You should have gone with them.",
                "Wake your guardians. I'll put them back to sleep.",
                "The Discs of Norgannon are coming with me.",
                "Your earthen guardians crack like old pottery.",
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
                "Baelog, Eric and Olaf. The League's lost dwarves.",
                "Your expedition ended badly, Baelog.",
                "Prospector Stormpike wants your journal.",
                "You dug too deep, and now you've found me.",
                "Your friends fall with you.",
                "The League wants its supplies back.",
            },
            Races = {
                Dwarf = { "A League man, gone wrong in the dark." },
            },
        },
        ["Galgann Firehammer"] = {
            Any = {
                "Thaurissan sent you digging for titan secrets. You found me instead.",
                "Your fire nova won't melt this place, Galgann.",
                "The Shadowforge's finest archaeologist. That's not saying much.",
                "Your Dark Irons dig for knowledge they won't understand.",
                "Your amulet and your notes come with me.",
                "Your digging's done, Galgann.",
            },
            Races = {
                Dwarf = { "The Dark Irons will never learn where we came from. Not from these halls." },
            },
        },
        ["Grimlok"] = {
            Any = {
                "Your troggs broke into a titan vault with clubs.",
                "Your troggs worship you. They shouldn't.",
                "King of the troggs, and still a trogg.",
                "You call down lightning in a stone vault. Smart.",
                "Your basilisks and your troggs are all you have.",
                "The earthen made the troggs. You never knew that.",
            },
        },
        ["Ironaya"] = {
            Any = {
                "None may steal the secrets of the makers? I'm here to try.",
                "A titan's watcher, still standing guard.",
                "Ironaya, the vault opens whether you like it or not.",
                "Your arcing smash hits hard. You'll miss.",
                "A guardian of titan iron, rusted at the joints.",
                "You've guarded a door for an age. Step aside.",
            },
        },
        ["Obsidian Sentinel"] = {
            Any = {
                "Black glass breaks like any other glass.",
                "Your shards crawl off when we hit you. We'll crush them too.",
                "Your makers left and never said goodbye.",
                "Crack, Sentinel. Then crack again.",
                "You guard an empty hall for makers who forgot you.",
                "Every piece of you that breaks off is one more for us.",
            },
        },
        ["Revelosh"] = {
            Any = {
                "Put the tablets down, Revelosh. They're older than your whole tribe.",
                "A trogg shaman with his pockets full of history.",
                "Your lightning's borrowed. So are your treasures.",
                "Your stolen tablets come back with me.",
                "The troggs broke into Uldaman and you stole the first thing you saw.",
                "Hand over what you stole, Revelosh.",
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
                "Pull your head in or lose it, Kresh.",
                "The Nightmare twisted half the caverns. You just got bigger.",
                "Your shell's the only tough thing about you.",
                "You swim the caverns' rivers while the druids go mad around you.",
                "Slow and steady loses today.",
                "You never hurt anyone who didn't wade into your water. Sorry about this.",
            },
        },
        ["Lady Anacondra"] = {
            Any = {
                "Naralex taught you better, Anacondra.",
                "You came to heal the Barrens. You made it worse.",
                "Your sleep spells won't work on someone this angry.",
                "Nara Wildmane wants your gem. I'll cut it from your hand.",
                "You heal the very land you're poisoning.",
                "The Nightmare whispered and you answered.",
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
                "Turn into a snake all you like, Cobrahn. Snakes die too.",
                "You followed Naralex into the caverns and left him to his nightmare.",
                "Your venom won't save you.",
                "Nara Wildmane asked for your gem. She'll have it by nightfall.",
                "You took the serpent's shape and forgot your own.",
                "The Fang lords each think they're the strongest. You're the first to find out.",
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
                "Call lightning in a cave. Bold, and stupid.",
                "You swore to heal the Barrens with Naralex. Look what you made.",
                "Your thunderclap won't knock me down for long.",
                "Your storms don't reach the surface, Pythas.",
                "Nara Wildmane wants your gem. Hand it over.",
                "You sleep through the land's suffering and call it dreaming.",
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
                "The last Fang lord. The last to fall.",
                "Your snakes have more sense than you.",
                "You wait at the deepest pool for Naralex to wake. He won't wake for you.",
                "Your healing touch keeps you up. I'll keep you down.",
                "Nara Wildmane wants every Fang gem. Yours is the last.",
                "The Nightmare chose you to keep the caverns sick.",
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
                "You're Naralex's nightmare. I'm the one waking him.",
                "Naralex has slept long enough. You're in the way.",
                "The disciple's ritual drew you out. Good.",
                "A murloc nightmare. Of all the shapes to choose.",
                "Your terrify won't send me running.",
                "Naralex wakes when you fall.",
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
                "The Nightmare's poison made you this, Skum.",
                "Big, slow and swimming in poison.",
                "Your chained bolt's the worst of you.",
                "A thunder lizard who forgot how to thunder.",
                "Every deviate beast down here was something better once.",
                "Swim back to your puddle.",
            },
        },
        ["Verdan the Everliving"] = {
            Any = {
                "Everliving? Let's test that.",
                "The caverns' sickness grew roots in you.",
                "Your grasping vines pull people close. Pull me.",
                "Your roots run deep. So will my axe.",
                "Whatever the Nightmare promised you, it lied.",
                "The Barrens' oases will come back green without you.",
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
                "You keep the Sandfury's basilisks fed on travelers.",
                "Your basilisks are dust, Antu'sul. You're next.",
                "Call your children. I'll send them home in pieces.",
                "Your healing ward keeps you up. I'll break it.",
                "Sul'lithuz turns people to stone. Not me.",
                "Come out of your pit, Antu'sul.",
            },
        },
        ["Chief Ukorz Sandscalp"] = {
            Any = {
                "The Sandfury hid behind their walls. The walls didn't help.",
                "A chief hiding at the top of his own pyramid.",
                "Your warriors charged down the stairs and never got back up.",
                "Ruuzlu dies first, then you.",
                "The Sandfury raid every caravan out of Gadgetzan. Not after today.",
                "The Sandfury's last chief.",
            },
            Alliance = { "Gadgetzan wants the desert safe. You're in the way." },
            Horde = { "The Horde doesn't need allies like you." },
            Races = {
                Troll = { "We're both trolls, Ukorz. Only one of us chose the right side.", "Vol'jin's people walk in the sun. Yours rot in it." },
            },
        },
        ["Gahz'rilla"] = {
            Any = {
                "Wizzle Brassbolts wants one of your scales. I'll take it off you.",
                "The gong called you, Gahz'rilla. It called me too.",
                "Your ice breath doesn't scare me.",
                "The Sandfury worship you. We're here to skin you.",
                "Ice breath in a desert. Strange beast.",
                "The Mallet of Zul'Farrak rang you up. I'll ring you down.",
            },
            Classes = {
                HUNTER = { "A hydra this size would make a fine trophy." },
            },
        },
        ["Hydromancer Velratha"] = {
            Any = {
                "Tabetha wants the Tiara of the Deep back. You stole it.",
                "Your water won't hide you.",
                "Your pool's going dry, Velratha.",
                "A water mage in a desert. Brave choice.",
                "Your healing wave won't keep you up.",
                "Your waves won't wash me away.",
            },
            Classes = {
                SHAMAN = { "Water answers me too, Velratha." },
            },
        },
        ["Nekrum Gutchewer"] = {
            Any = {
                "You eat the dead of your own tribe, Nekrum.",
                "Gutchewer. You earned that name the wrong way.",
                "You've chewed your last meal, Nekrum.",
                "Sezz'ziz heals you while you fight. He won't heal you for long.",
                "Dead, rotting and still hungry. What a life.",
                "Back in the ground, Gutchewer. Chew on dirt.",
            },
            Races = {
                Troll = { "No troll should sink as low as you." },
            },
        },
        ["Ruuzlu"] = {
            Any = {
                "Your chief's hiding behind you, Ruuzlu.",
                "An executioner with no one left to execute.",
                "Swing that axe. I'll swing mine.",
                "Ukorz sends you first because he's scared to come down.",
                "Step aside or fall, Ruuzlu.",
                "Your cleave hits hard. Hit me once.",
            },
        },
        ["Sergeant Bly"] = {
            Any = {
                "We freed you from a cage, Bly. Gratitude's not your strength.",
                "The Divino-matic Rod's going back to Gadgetzan.",
                "You'd sell your own crew for the right price.",
                "Your crew fought beside us on the stairs. Now they turn on us.",
                "Chief Engineer Bilgewhizzle wants his rod. Hand it over.",
                "Your shield bash won't stop me.",
            },
        },
        ["Shadowpriest Sezz'ziz"] = {
            Any = {
                "Your shadows are thin in the sun, Sezz'ziz.",
                "Your heals keep Nekrum standing. Not for long.",
                "You pray to loa who stopped listening.",
                "Your psychic scream sends us running. We'll be back.",
                "A shadow priest in a desert. Bad luck.",
                "The dark has no favorites, Sezz'ziz.",
            },
            Classes = {
                PRIEST = { "Your prayers go to the wrong gods, Sezz'ziz." },
            },
        },
        ["Theka the Martyr"] = {
            Any = {
                "Martyr? You'll get your wish.",
                "Turn into a beetle. I'll step on you.",
                "Your scarabs scatter, Theka.",
                "You die for the Sandfury. They won't remember you.",
                "Your fevered plague won't slow me down.",
                "The Sandfury made a martyr of you. Let's finish it.",
            },
        },
        ["Witch Doctor Zum'rah"] = {
            Any = {
                "You raise the Sandfury's dead out of the sand.",
                "Your zombies fall apart in the sun.",
                "Your graveyard's empty now.",
                "Raise all the dead you like. They fall down again.",
                "You warned us off your graveyard. We didn't listen.",
                "Your shadow bolt ward is the only thing between us.",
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
                "Whoever locked a fire spirit in a stone cell never planned to come back for it.",
                "You've scorched every wall in here and you're still inside them.",
                "Pace all you like, Blazeroar. The cell doesn't get any bigger.",
                "All that heat and nothing left to burn but me. Bad choice.",
                "You smell of hot stone and spite.",
                "Somebody will have to tell the warden how you got out. I'd rather tell him how you went out.",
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
                "Ragnaros bound half of Thunderaan's essence to you. I've come to cut it loose.",
                "You turn people into bombs because you can't hit them yourself.",
                "Burn as bright as you like. You still go out.",
                "Duke Hydraxis has waited years to hear you've fallen.",
                "Your inferno's a warm bath next to what's coming for your master.",
                "Every lieutenant who fell before you thought he was the strongest.",
            },
            Classes = {
                SHAMAN = { "Fire and air, twisted together. I'll pull you apart." },
            },
        },
        ["Garr"] = {
            Any = {
                "Ragnaros chained part of Thunderaan's soul to you. It doesn't belong to you.",
                "Your firesworn burst when they die. You'll just crumble.",
                "Rock and fire, Garr. Neither lasts.",
                "Every firesworn that falls makes you stronger. We'll kill you anyway.",
                "Your little friends die first. You get to watch.",
                "A boulder with a crowd of admirers.",
            },
            Classes = {
                SHAMAN = { "You were rock once, Garr. Ragnaros burned it out of you." },
            },
        },
        ["Gehennas"] = {
            Any = {
                "Your curse cuts our healing. Our patience is fine.",
                "Rain all the fire you like. We've been rained on all the way down here.",
                "Ragnaros has a lot of flamewakers. He won't miss one.",
                "Your guards fall first, then you, then the next one, all the way to your master.",
                "A flamewaker with one trick and two bodyguards.",
                "Your curse is weak, Gehennas. Like your master's patience.",
            },
        },
        ["Golemagg the Incinerator"] = {
            Any = {
                "Your core ragers can't die while you live. So you go first.",
                "You'll go out like a candle, Incinerator.",
                "Your dogs are bigger than your brain.",
                "Every wound I give you just makes you angrier. Good. Angry giants miss.",
                "A furnace with legs, guarding a lake of lava.",
                "When you fall, your hounds fall with you. Loyal to the end.",
            },
        },
        ["Lucifron"] = {
            Any = {
                "You're the first of Ragnaros's lieutenants. Somebody always has to go first.",
                "Your curses slow us down. They don't stop us.",
                "You guard the way into the Core. Consider it opened.",
                "Your doom's slow. I'm not.",
                "First of the lieutenants, first to fall.",
                "Your protectors take minds. Take mine, and see what you get.",
            },
        },
        ["Magmadar"] = {
            Any = {
                "Ragnaros's favorite hound, and he still keeps you on a lava floor.",
                "Lava for blood and fear for breath.",
                "Howl all you like. Our tremor totems are louder.",
                "Sit, Magmadar. Your master's not watching.",
                "Frenzy, and our hunters will put you to sleep. Not permanently. Yet.",
                "Your howl's all bark.",
            },
            Classes = {
                HUNTER = { "I've calmed angrier beasts than you." },
            },
        },
        ["Majordomo Executus"] = {
            Any = {
                "Call your master, Majordomo. I'd like a word.",
                "Your lieutenants are cold now. Their runes are doused. You're next.",
                "Ragnaros keeps you on a short chain.",
                "A steward of fire, polishing the floor for a god who hates you.",
                "Beat you, and you'll fetch your master yourself. How convenient.",
                "Run back to your master and tell him we're coming.",
            },
        },
        ["Ragnaros"] = {
            Any = {
                "Thaurissan called you up. We're sending you back down.",
                "The Firelord, stuck under a mountain, waiting for someone to free him.",
                "You've had Blackrock in flames for two hundred years. Today it cools.",
                "Sulfuras looks heavy. Put it down.",
                "The Hydraxians send their regards. So does Thunderaan.",
                "Firelord of a hole in the ground.",
                "You were summoned too early. You'll leave too early.",
                "Your servants are ash, your lieutenants are dead and your Majordomo bowed out. It's just you.",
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
                "A flamewaker who thinks he's a mage.",
                "Blink, blink, blink. Hold still, Shazzrah.",
                "Your counterspells won't stop me.",
                "You teleport into the middle of us and act surprised when we hit you.",
                "Curse us all you like. Your magic's sloppy.",
                "A mage with no school, serving a lord with no patience.",
            },
            Classes = {
                MAGE = { "Your arcane magic is sloppy, Shazzrah." },
            },
        },
        ["Sulfuron Harbinger"] = {
            Any = {
                "The herald of a fire god, and nobody wants to hear the message.",
                "Your priests heal each other. They can't heal a corpse.",
                "Your god's next, harbinger.",
                "You knock us down with the hand of Ragnaros. We get back up.",
                "Last lieutenant before the Majordomo. Last chance to run.",
                "Your message doesn't need delivering.",
            },
        },
    },
}

B["Onyxia's Lair"] = {
    Bosses = {
        ["Onyxia"] = {
            Any = {
                "Lady Prestor. You look different without the gown.",
                "You wormed your way into Stormwind's court. There's no court down here.",
                "Bolvar trusted you. That was his only mistake.",
                "Take a deep breath, Onyxia. It's your last.",
                "A dragon playing courtier. The act's over.",
                "Your whelps hatch faster than you can count them. Doesn't matter.",
                "You whispered in the regent's ear for years. Whisper now.",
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
                "Nefarian keeps you at the gate. Gatekeepers die first.",
                "The suppression room's quiet now. You're next.",
                "Knock me back as often as you like. I keep coming back.",
                "Your master's experiments are behind you. You're the last wall.",
                "You command the brood, and the brood's lying in the hall behind us.",
                "Slow claws, broodlord. Very slow.",
            },
        },
        ["Chromaggus"] = {
            Any = {
                "Nefarian stitched you together from every flight and still made a failure.",
                "Five breaths, one body, no mind.",
                "Every brood affliction you've got, our healers have a cure for.",
                "Every color of dragonflight in one ugly body.",
                "Nefarian's favorite pet, kept behind a gate.",
                "Your breath can't stop all of us.",
            },
        },
        ["Ebonroc"] = {
            Any = {
                "Your shadow feeds you. I'll starve it.",
                "Second of three drakes. Nobody remembers the second.",
                "Mark me with your shadow. I'll pass it on.",
                "You heal yourself off our tank. That's cheating.",
                "Nefarian's black scales, and his bad temper too.",
                "Another drake for the pile.",
            },
        },
        ["Firemaw"] = {
            Any = {
                "Flap all you like. I've got a pillar to stand behind.",
                "Your flames stack up. So does my patience.",
                "You're all mouth, Firemaw.",
                "Burn all you like. I'll outlast you.",
                "First of the three drakes, first to fall.",
                "Nefarian's guard dog, with wings.",
            },
        },
        ["Flamegor"] = {
            Any = {
                "The last drake, last of a dead line.",
                "Frenzy all you like. Our hunters have a cure for that.",
                "Your brothers fell in the halls behind us. You know how this ends.",
                "Nefarian sends his angriest drake last. Still not angry enough.",
                "Fire and fury, and nothing else.",
                "Rage away. I'm not scared.",
            },
        },
        ["Nefarian"] = {
            speakers = { "Lord Victor Nefarius" },
            Any = {
                "Lord Victor Nefarius. You've hidden behind that name too long.",
                "A black dragon lord, playing with eggs at the top of a mountain.",
                "Your chromatic children are failures. So are you.",
                "Rend died for you. Did you even notice?",
                "Your sister's head is on a spike in the city. Yours goes next to it.",
                "You call out our classes like a schoolteacher. Here's your lesson.",
                "Your father's flight is scattered, and you're up here playing alchemist.",
                "Come down from the balcony, Nefarius.",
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
                "Every egg you guard dies tonight.",
                "Nefarius left you a nursery and an orb. He kept the throne for himself.",
                "He doesn't care about you, Razorgore. He cares about the eggs, and we're breaking them.",
                "Untamed, they call you. Somebody tamed you well enough to babysit.",
                "The last egg just cracked. Now it's only you.",
                "His orcs and drakonids are dying for a pile of shells.",
            },
        },
        ["Vaelastrasz the Corrupt"] = {
            Any = {
                "Nefarius did this to you, Vael. He'll pay for it.",
                "We'll end it quickly, red one. You deserve that much.",
                "Alexstrasza's flight never deserved this.",
                "Fight it, Vael. Give us your fire and fight it.",
                "You held him off long enough to warn us. We won't waste it.",
                "When you're free, you'll be free of him too.",
            },
        },
    },
}

B["Zul'Gurub"] = {
    Bosses = {
        ["Bloodlord Mandokir"] = {
            Any = {
                "Keep your eye on me, Mandokir. I'll keep mine on you.",
                "Every kill makes you stronger, they say. You won't get mine.",
                "Ohgan's down. Now you've got nobody to ride.",
                "The spirits of our fallen come back to fight you. They chose sides.",
                "You threaten us before every charge. Save your breath.",
                "The Bloodlord, last of Hakkar's warlords.",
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
                "You bit a mudskunk lure. Not the brightest fish.",
                "Sacred to the Gurubashi. Supper to us.",
                "Out of the water, Gahz'ranka.",
                "Your frost breath and your splash won't save you.",
                "The Pool of the Ancient Gods won't miss you.",
                "Back under the water, and stay there.",
            },
            Races = {
                Troll = { "The Gurubashi fed you. I'll feed you steel." },
            },
        },
        ["Gri'lek"] = {
            Any = {
                "Gri'lek, of the iron blood. Not iron enough.",
                "The Gurubashi's mojo called you to the Edge of Madness.",
                "Chase me, Gri'lek. I'm quick.",
                "Your avatar form makes you big. It also makes you slow.",
                "You're stuck in this world until we send you back.",
                "Iron blood, wooden head.",
            },
            Races = {
                Troll = { "The Gurubashi summoned you. The Darkspear will send you back." },
            },
        },
        ["Hakkar"] = {
            Any = {
                "The Soulflayer. Your priests are dead. Your blood's next.",
                "The Zandalar called for heroes. Here I am.",
                "The Gurubashi empire died for your hunger.",
                "Your blood siphon drinks our poisoned blood. Enjoy it.",
                "Every high priest that fell took a loa's power from you.",
                "Your corrupted blood spreads. So does our anger.",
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
                "Your illusions don't fool me.",
                "Weave your illusions. I'll cut through every one.",
                "A dreamweaver with nothing but nightmares to sell.",
                "The Gurubashi's madness called you here. We'll send you back.",
                "Your sleep puts me down. Your nightmares die when I wake.",
                "Wake up, Hazza'rah. The dream's over.",
            },
        },
        ["High Priest Thekal"] = {
            Any = {
                "The tiger loa is waiting to have you back, Thekal.",
                "Your zealots rise again. So do I.",
                "Shirvallah deserves a better priest than you.",
                "Hakkar gave you the tiger's shape. We'll take it off you.",
                "You and your zealots fall together or not at all.",
                "Your tigers can't save you.",
            },
        },
        ["High Priest Venoxis"] = {
            Any = {
                "Hethiss deserves better than you, Venoxis.",
                "The snake loa turned from you.",
                "Your poison clouds fill the temple. We'll walk out of them.",
                "Your snakes are scattered and your poison's weak.",
                "Turn into a snake. I've killed bigger.",
                "Your holy nova won't help a priest of Hakkar.",
            },
        },
        ["High Priestess Arlokk"] = {
            Any = {
                "Bethekk deserves better than you.",
                "Come out of the dark, Arlokk.",
                "You vanish and your panthers come. Both fall.",
                "You mark one of us for your cats. We'll protect them.",
                "Your panthers fall like your god.",
                "The panther loa wants its freedom.",
            },
        },
        ["High Priestess Jeklik"] = {
            Any = {
                "The bat loa wants you gone, Jeklik.",
                "Your bat riders will drop their bombs on you.",
                "Turn into a bat. I'll swat you.",
                "Your great heal won't finish if I'm interrupting it.",
                "Hir'eek's priestess, flying in circles.",
                "Your swarm of bats is the last you'll ever call.",
            },
        },
        ["High Priestess Mar'li"] = {
            Any = {
                "Shadra's ashamed of you, Mar'li.",
                "Your spider eggs crack under my boot.",
                "Your spiders are dead.",
                "You shift between troll and spider. Neither will save you.",
                "Your poison bolt volley won't stop us.",
                "A spider priestess with a short reign.",
            },
        },
        ["Jin'do the Hexxer"] = {
            Any = {
                "Your hexes won't take on me, Jin'do.",
                "You brought Hakkar back. We'll send you both away.",
                "Your brainwash totem turns friends on each other. We'll break it.",
                "Your shades come for whoever you curse. We'll be ready.",
                "A trickster with a bag of tricks.",
                "The brainwashing ends with you.",
            },
            Races = {
                Troll = { "A witch doctor of the Gurubashi. My grandmother would laugh at your curses." },
            },
        },
        ["Renataki"] = {
            Any = {
                "A thousand blades, and I only count two.",
                "Vanish all you like. You have to come back sometime.",
                "The madness picked a sneak. Fine by me.",
                "Your ambush hits hard. I'll hit harder.",
                "The Gurubashi's mojo called you here. Bad call.",
                "Your blades are sharp, but your aim isn't.",
            },
            Classes = {
                ROGUE = { "I know a disappearing trick or two myself." },
            },
        },
        ["Wushoolay"] = {
            Any = {
                "The storm witch, blown in on the madness.",
                "Call down the lightning. I'll still be standing.",
                "Your storm's a drizzle, Wushoolay.",
                "Your chain lightning jumps between us. We'll spread out.",
                "The Edge of Madness picked a loud one.",
                "You'll go back where the mojo found you.",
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
                "You lay your larvae on a sacrificial altar. Not today.",
                "You stay in the air because you're scared of the ground.",
                "Your stingers poison the whole raid. We brought cures.",
                "The Cenarion Circle has hunted your hive for months. Here we are.",
                "You call yourself a hunter. You never met the one hunting you.",
                "Come down, Ayamiss. We'll be waiting for you on the ground.",
            },
            Classes = {
                HUNTER = { "I've tracked game across all of Kalimdor. A big wasp isn't hard." },
            },
        },
        ["Buru the Gorger"] = {
            Any = {
                "You chase one of us around and around. We break your eggs on the way.",
                "Your own eggs crack your shell. That's the whole plan.",
                "You eat whatever the Qiraji throw you. Here's something tougher.",
                "Every egg you guard is another bug that won't reach Silithus.",
                "You're too big to turn quickly, Buru.",
                "Your armor's thick. It gets thinner with every egg.",
            },
        },
        ["General Rajaxx"] = {
            speakers = { "Lieutenant General Andorov" },
            Any = {
                "Andorov's held this line for years. Today we break you.",
                "You killed Valstann Staghelm in the War of the Shifting Sands. Fandral never forgot.",
                "Your waves die one by one. You'll be the last.",
                "A thousand years behind the Scarab Wall made you soft, general.",
                "Your Qiraji shout your name. They'll stop soon.",
                "You thought the gates would never open again. We rang the gong.",
            },
            Races = {
                NightElf = { "You killed Valstann Staghelm in front of my people. I've come to pay you back." },
            },
        },
        ["Kurinnaxx"] = {
            Any = {
                "You guard the ruins' first gate. You'll be the first to fall.",
                "Your sand traps slow us. They don't stop us.",
                "Your bite festers in the wound. We heal faster than you think.",
                "The Cenarion Circle wants the way cleared. You're in the way.",
                "You've been eating the dead under these sands for a thousand years.",
                "A sandworm in the Qiraji's front yard.",
            },
        },
        ["Moam"] = {
            Any = {
                "You drain our mana and swell up with it. Don't burst before we're done.",
                "You turn to stone when you're full. Easy to hit when you can't move.",
                "Your mana fiends come out when you hide. We'll kill them too.",
                "Moam, the Qiraji made you a battery. We're here to drain it.",
                "Every drop of mana you steal makes you slower.",
                "Crack, stone. Here we come.",
            },
            Classes = {
                MAGE = { "Drink my mana, then. Choke on it." },
                PRIEST = { "My mana's tied to my faith. You can't digest that." },
            },
        },
        ["Ossirian the Unscarred"] = {
            Any = {
                "Stand near a crystal, Ossirian. We'll pick your weakness for you.",
                "The Old God's power keeps you unscarred. The crystals take it away.",
                "You've never lost a fight. You've never fought us.",
                "The Qiraji dug these ruins out of the sand for you. You'll be buried in them.",
                "Your tornadoes push us around. We come back.",
                "Unscarred? Let's change that.",
            },
        },
    },
}

B["Temple of Ahn'Qiraj"] = {
    aliases = { "Ahn'Qiraj Temple", "Ahn'Qiraj" },
    Bosses = {
        ["Battleguard Sartura"] = {
            Any = {
                "You guard the way to Fankriss with blades and nothing else.",
                "Your royal guards fall with you.",
                "Spin all you like, Sartura. You'll get dizzy first.",
                "The emperors trusted you with their door. They shouldn't have.",
                "Your blades are fast. Ours are many.",
                "Every whirlwind ends, Sartura. Yours ends with you.",
            },
        },
        ["C'Thun"] = {
            speakers = { "Eye of C'Thun" },
            Any = {
                "Whisper all you like. I'm not listening.",
                "An old god with a single eye. I'll take that eye.",
                "Ahn'Qiraj was built to serve you. It's coming down.",
                "The titans locked you away. We'll finish their work.",
                "Your stomach's full of heroes. Room for a few more who fight back.",
                "Your servants promised you'd wake. You'll die half asleep.",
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
                "Two emperors, one throne room, no way out.",
                "Your brother hits hard. You cast from behind him. Cowards, both of you.",
                "Swap places all you like. You both fall.",
                "Your brother's sword can't help you when you're on the other side of the room.",
                "You and your brother are C'Thun's favorite pets.",
                "Blink back to your brother, Vek'lor. He'll want to watch.",
            },
            Races = {
                NightElf = { "The Scarab Wall held you for a thousand years. I'm finishing what it started." },
            },
        },
        ["Fankriss the Unyielding"] = {
            Any = {
                "Unyielding? Everything yields to a sharp enough edge.",
                "Your spawn crawl out of the walls. They'll crawl back dead.",
                "Your worms burrow under us. We'll stand our ground.",
                "Your entangle pulls us to you. Thanks for the shortcut.",
                "A worm with an emperor's favor.",
                "The hive is under us, and it's dying.",
            },
        },
        ["Lord Kri"] = {
            Any = {
                "Your poison cloud lingers after you die. We'll walk out of it.",
                "Kri, your siblings won't save you.",
                "One of three. Soon one of none.",
                "When you fall, Vem and Yauj get angry. Let them.",
                "You fight with your mouth full of venom.",
                "The royal family of the hive ends today.",
            },
        },
        ["Ouro"] = {
            Any = {
                "Dig down, Ouro. I'll be here when you come up.",
                "Your sand blast won't move me.",
                "A worm the size of a hill.",
                "Every time you surface, we hit harder.",
                "The temple floor shakes when you move. We don't.",
                "You'll be the last worm in this hive.",
            },
        },
        ["Princess Huhuran"] = {
            Any = {
                "Your wyvern sting puts us to sleep. Your poison wakes us up.",
                "A princess with a stinger. How regal.",
                "Your poison spreads. So will my blade.",
                "Your frenzy won't help you. We brought a tranquilizer.",
                "The hive's guard is wearing thin.",
                "Your berserk is your last trick.",
            },
            Races = {
                NightElf = { "The silithid killed our people at the Wall. You'll pay for that." },
            },
        },
        ["Princess Yauj"] = {
            Any = {
                "Heal them all you like, Yauj.",
                "Your brood comes out when you fall. Let it.",
                "A princess who hides behind her brothers.",
                "Your fear sends us running. We come right back.",
                "Your healing's the only reason your family's alive. We'll stop it.",
                "You'll be the last of the three to fall.",
            },
        },
        ["The Prophet Skeram"] = {
            Any = {
                "Your prophecies all end the same way. With you on the floor.",
                "Skeram, split yourself as often as you like. I'll find the real one.",
                "Your mind control turns friends on each other. We'll forgive them.",
                "You speak for a god who's about to go quiet.",
                "A prophet who never saw us coming.",
                "You greet everyone at the temple's door. Here we are.",
            },
        },
        ["Vem"] = {
            Any = {
                "Charge me again, Vem. I'm still standing.",
                "The heaviest of the royals, and the slowest.",
                "Your siblings will mourn you. Briefly.",
                "Your knockback throws us across the room. We walk back.",
                "Your armor's thick. Your brain's thicker.",
                "Three bugs, one fate.",
            },
        },
        ["Viscidus"] = {
            Any = {
                "I'll freeze you solid and break you into pebbles.",
                "A poison puddle in a holy temple.",
                "Your globs crawl home. They won't make it.",
                "Your toxin slows us. Frost slows you more.",
                "You split when we shatter you. Keep splitting.",
                "Split all you like, Viscidus.",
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
                "A spider king serving a lich. Some king.",
                "You kneel to Kel'Thuzad and call yourself a lord.",
                "Your locusts swarm, and we walk away from them.",
                "The nerubians bowed to the Scourge. You're still bowing.",
                "You guard the first door of the necropolis. Somebody has to fall first.",
                "Your swarm's loud. You're louder when you fall.",
            },
        },
        ["Gluth"] = {
            Any = {
                "Kel'Thuzad feeds you scraps, Gluth.",
                "Eat your zombies all you like. You're next.",
                "All that chewing and you're still hungry.",
                "Who keeps a dog in a necropolis? A lich with no friends.",
                "We'll keep the zombies away from you. Starve, Gluth.",
                "Bad dog. Very bad dog.",
            },
        },
        ["Gothik the Harvester"] = {
            Any = {
                "Hiding on your balcony while your dead do the work.",
                "You harvest the dead. I'll harvest you.",
                "Kill them on the living side and they rise on the dead side. Clever. We're cleverer.",
                "Send your dead. I'll send them back.",
                "A necromancer who never learned to fight.",
                "Come down, Gothik. Your army's running out.",
            },
        },
        ["Grand Widow Faerlina"] = {
            Any = {
                "Your followers die for you. Shame you won't die for them.",
                "A widow of the Cult. Who did you lose?",
                "Your devotion is wasted on a lich.",
                "We'll sacrifice one of your worshippers to calm you. They'd want that, wouldn't they?",
                "The Cult of the Damned's grand priestess, mad with love for a corpse.",
                "Your frenzy won't help you, widow.",
            },
            Classes = {
                PRIEST = { "Your faith is in a lich. Pathetic." },
            },
        },
        ["Grobbulus"] = {
            Any = {
                "You're the reason this city's sick.",
                "Back into the vat, you sack of plague.",
                "Kel'Thuzad brewed half of Lordaeron's plague in you.",
                "Inject me with slime. I'll walk it away from the others and keep hitting you.",
                "You're a bag of Kel'Thuzad's leftover slime.",
                "All that slime and no backbone.",
            },
        },
        ["Heigan the Unclean"] = {
            Any = {
                "Dance, then. I'll lead.",
                "I can dance longer than you can, Heigan.",
                "Your floor erupts on a timer. I can count.",
                "The plague quarter's yours, and so is the floor. We'll take both.",
                "Teleport to your platform. The dance floor's ours.",
                "Unclean? You dance in your own filth.",
            },
        },
        ["Highlord Mograine"] = {
            Any = {
                "Your son betrayed you, Mograine. Now your master has.",
                "You were the Light's own champion. Now you ride for a lich.",
                "The Ashbringer's bearer, made a horseman.",
                "Renault struck you down for the Crusade. Kel'Thuzad picked you up.",
                "The greatest paladin of your day, wearing a dead man's armor.",
                "We'll put you to rest properly this time.",
            },
            Classes = {
                PALADIN = { "You were the greatest paladin of your day. I'll set you free." },
            },
        },
        ["Instructor Razuvious"] = {
            Any = {
                "You teach the dead to swing a sword. They learn slowly.",
                "Your understudies will hold you down while I work.",
                "Your shouting gives me a headache.",
                "Your students are ours now.",
                "A drillmaster for death knights. Your best lesson's about to be your last.",
                "You trained every death knight in this wing. They'll watch you fall.",
            },
            Classes = {
                WARRIOR = { "Teach me, instructor. I'm listening." },
            },
        },
        ["Kel'Thuzad"] = {
            Any = {
                "You founded a cult and buried a kingdom, Kel'Thuzad.",
                "You were a mage of Dalaran once. Look at you now.",
                "Your necropolis floats over the Plaguelands. Today it falls.",
                "All your cults, all your plague, and it comes down to us.",
                "The Kirin Tor laughed at you once. Nobody's laughing now.",
                "You put plague in Lordaeron's grain. Every village you killed sent us.",
                "You summoned Archimonde to Dalaran. Look how that turned out for everyone.",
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
                "Your mark doesn't frighten me, lady.",
                "Ride all you like. Your horse has nowhere to go.",
                "A noblewoman of the dead, still dressed for court.",
                "Your void zones are slow. We're not.",
                "Four horsemen, four corners, one end.",
                "Kel'Thuzad gave you a horse and a title. He took everything else.",
            },
        },
        ["Loatheb"] = {
            Any = {
                "Your spores won't stop my healers.",
                "A toadstool with ambitions.",
                "Your doom's slow. My blade isn't.",
                "Your own spores make us stronger. Bad design.",
                "Grown on the dead of Lordaeron, and smelling like it.",
                "I've stepped on bigger mushrooms than you.",
            },
        },
        ["Maexxna"] = {
            Any = {
                "Your web's coming down.",
                "Eight eyes, and none of them see the end coming.",
                "Every web I've ever walked into ends today.",
                "Wrap us up on the walls. We cut each other loose.",
                "Spider queen of a tomb. What a kingdom.",
                "Your poison numbs. It doesn't stop.",
            },
        },
        ["Noth the Plaguebringer"] = {
            Any = {
                "Plague brewer, your batch went bad.",
                "Blink to your balcony again. I'll wait.",
                "You bring plague. I bring the cure.",
                "A plague priest who hides on a balcony when it gets hard.",
                "Your skeletons climb out of the walls every time you run. You run a lot.",
                "Your curse spreads. So will the word that you fell.",
            },
            Races = {
                Human = { "Your plague killed Lordaeron's farms." },
            },
        },
        ["Patchwerk"] = {
            Any = {
                "Kel'Thuzad sewed you up and sent you out. Poor stitching.",
                "Stitched together for one fight. This one.",
                "Hit me, Patchwerk. I'm still here.",
                "You hit hard. I hit back.",
                "No tricks, no spells, just fists. I respect that. I'm still killing you.",
                "I've seen better work on a scarecrow.",
            },
        },
        ["Sapphiron"] = {
            Any = {
                "A blue dragon, raised and made a slave.",
                "Your frozen breath doesn't scare me.",
                "Frozen bones, still flying.",
                "Take to the air. We'll be behind the ice when you land.",
                "Kel'Thuzad keeps a dragon at his door. A dead one.",
                "Your blizzard's cold. Your master's colder.",
            },
        },
        ["Sir Zeliek"] = {
            Any = {
                "You still pray. I can hear it.",
                "You deserved better than this.",
                "Your prayers are wasted on a lich.",
                "You beg us to run. We're staying. We'll free you.",
                "A paladin forced to ride for a lich.",
                "Your sword's heavier than your conscience.",
            },
        },
        ["Thaddius"] = {
            speakers = { "Stalagg", "Feugen" },
            Any = {
                "Built from the dead and lightning.",
                "Positive, negative, it makes no difference. You fall.",
                "You're a jar of lightning with a bad temper.",
                "Stalagg and Feugen kept you charged. They're gone.",
                "Stitched and shocked, and still coming.",
                "All that power and no brains.",
            },
        },
        ["Thane Korth'azz"] = {
            Any = {
                "A thane of Ironforge, riding for the Scourge.",
                "You died a dwarf. You ride as something else.",
                "Your meteor's slow, Korth'azz.",
                "Drop your meteor on us. We'll share the weight.",
                "Your clan would bury you properly if they knew you were here.",
                "Kel'Thuzad gave you a horse. He took your name and your mountain.",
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

-- An instance's other names: the dungeon's own aliases (dungeons/Classic.lua, Forever.lua)
for key, entry in pairs(B) do
    local dungeon = Data.Dungeons and Data.Dungeons[key]
    if type(dungeon) == "table" and type(dungeon.aliases) == "table" then
        entry.aliases = entry.aliases or {}
        for _, alias in ipairs(dungeon.aliases) do entry.aliases[#entry.aliases + 1] = alias end
    end
end
