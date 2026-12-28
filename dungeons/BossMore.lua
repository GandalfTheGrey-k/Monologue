--[[
    Monologue Data Module: More Boss Lines
    PURE DATA TABLE. More Greet and Say something lines for every boss in dungeons/BossLore.lua,
    added to what BossTalk.lua already gives it, so the buttons don't come round to the same
    line so soon. A boss's taunts all live in BossLore.lua.

    M["Instance Name"] = {
        ["Boss Name"] = { G = { greetings }, S = { remarks for the room } },
    }
    Each list joins that boss's Any pool. Plain English: the race accent is added on top.
    WoW Forever canon only: Classic Azeroth and Forever's own places.
--]]

local Data = MonologueEngine.Data
local M = {}

M["Alcaz Prison"] = {
    ["Blazeroar"] = {
        G = { "Blazeroar. You're the reason the guards sweat.", "Settle down, Blazeroar. The guards are tired of putting out your fires.", "Fire spirit. We've come to finish your sentence." },
        S = { "Don't stand in the scorch marks. That's where he's been.", "Proudmoore's people locked a fire spirit on an island. Fair enough.", "Keep your water skins close." },
    },
}

M["Blackfathom Deeps"] = {
    ["Aku'mai"] = {
        G = { "Aku'mai. Come up where we can see you.", "Beast of the deep, we're here for you.", "So you're what they've been feeding." },
        S = { "The temple sank in the Sundering. Something moved in after.", "Mind the water. It bites.", "Kill it and the cult loses its pet god." },
    },
    ["Baron Aquanis"] = {
        G = { "Baron. Your summoners are gone.", "Aquanis. You didn't ask to be here, did you?", "Water lord. Let's be quick about this." },
        S = { "Somebody lit the Fathom Core. Now look.", "He's water. Fire won't do much.", "The Horde wants that core taken back to Zoram'gar." },
    },
    ["Gelihast"] = {
        G = { "Gelihast. Your people are loud.", "Murloc king. We come in peace. Mostly.", "Gelihast, is it? Nice shrine." },
        S = { "Mind the little ones. They swarm.", "Murlocs, even down here. They get everywhere.", "That shrine's full of trinkets they've taken from the drowned." },
    },
    ["Ghamoo-ra"] = {
        G = { "Ghamoo-ra. You've grown since the temple sank.", "Your shell's older than the cult, Ghamoo-ra. They don't deserve you.", "Easy now, turtle. Nobody here is lunch." },
        S = { "Hit the soft parts. The shell's useless to hit.", "That turtle's been here since the temple sank, I'd bet.", "Cultists keep a turtle. Of course they do." },
    },
    ["Lady Sarevess"] = {
        G = { "Sarevess. What do the naga want with a sunken temple?", "Lady of the deep. We meet.", "Naga. Keep your bow down." },
        S = { "Naga don't come inland for nothing.", "She's quick with that bow. Close in fast.", "Her kind were highborne before the Well blew up." },
    },
    ["Lorgus Jett"] = {
        G = { "Lorgus Jett. Your cult's on its last legs.", "Jett. The Argent Dawn wants a word.", "Cultist. Put the hammer down." },
        S = { "His totems call the water. Break them.", "The Twilight's Hammer took over this whole temple.", "He's a shaman who listened to the wrong voices." },
    },
    ["Old Serra'kis"] = {
        G = { "Serra'kis. You've been hunting here a long time.", "Old shark. We're not food.", "So you're the thing in the water." },
        S = { "Don't let it pull you under.", "Keep your back to the wall. It circles.", "I'll never swim in a temple again." },
    },
    ["Twilight Lord Kelris"] = {
        G = { "Kelris. Sorry to wake you.", "Twilight Lord. Your dreams are over.", "Kelris. The Argent Dawn sent us." },
        S = { "Careful. He puts people to sleep.", "The Argent Dawn has a price on his head.", "Light the braziers and he wakes. Let's go." },
    },
}

M["Blackrock Depths"] = {
    ["Ambassador Flamelash"] = {
        G = { "Ambassador. We're the delegation.", "Flamelash. We've come to talk. Briefly.", "Envoy of fire. Who are you speaking to today?" },
        S = { "Watch the runes. Spirits come out of them.", "Even the Dark Irons need a go-between with the Firelord.", "An embassy in a furnace. Only here." },
    },
    ["Bael'Gar"] = {
        G = { "Bael'Gar. Down in your pit.", "Giant. We're here to put you out.", "Bael'Gar. Two hundred years in that pit and still burning?" },
        S = { "Kill the little elementals first. He keeps calling them.", "The Dark Irons summoned him and left him down here.", "Two hundred years of fire in one body." },
    },
    ["Emperor Dagran Thaurissan"] = {
        G = { "Thaurissan. Your empire's smaller than it looks.", "Emperor. You've had visitors before. Not like us.", "Dagran Thaurissan. Get up." },
        S = { "Ironforge wants Moira back alive.", "Kill him and the Shadowforge falls apart.", "Two hundred years since his line woke Ragnaros." },
    },
    ["Fineous Darkvire"] = {
        G = { "Darkvire. Building something new?", "Fineous. We've come about the hammer.", "Master architect. Your halls are impressive. Shame." },
        S = { "He's got Ironfel on him. Somebody wants it back.", "He built half this city, I'd wager.", "A builder who never saw sunlight." },
    },
    ["General Angerforge"] = {
        G = { "Angerforge. Muster your men.", "General. Your guard's thin today.", "Angerforge. The emperor trusts you to stop us. Let's see why." },
        S = { "When he calls for help, stand ready.", "The Dark Iron army answers to him.", "If he falls, the army's leaderless." },
    },
    ["Golem Lord Argelmach"] = {
        G = { "Argelmach. Your workshop's loud.", "Golem lord. Your workshop's about to have a slow day.", "Argelmach. Busy at the bench?" },
        S = { "His golems wake when he's hurt. Kill them fast.", "The Manufactory turns out golems for the emperor's army.", "Even the gnomes would be jealous of this place." },
    },
    ["High Interrogator Gerstahn"] = {
        G = { "Gerstahn. Your prisoners send their regards.", "Interrogator. We have questions of our own.", "Gerstahn. We've come for the keys." },
        S = { "She has the prison key. Kord's waiting.", "Her shadow magic hurts. Interrupt her.", "Everyone in these cells is someone's friend." },
    },
    ["High Justice Grimstone"] = {
        G = { "Grimstone. Open the arena, then. We'll fight whatever you send.", "Judge. What's the charge?", "High Justice. We plead guilty to winning." },
        S = { "Whatever comes out of the gates, take it down fast.", "The crowd's on his side. Ignore them.", "He's not even in the ring. Coward." },
    },
    ["Houndmaster Grebmar"] = {
        G = { "Grebmar. Your kennel stinks of brimstone.", "Houndmaster. Your pets are loud.", "Grebmar. Had a few before your shift?" },
        S = { "Mind the hounds. They bite hard and burn worse.", "He's had a few. Good for us.", "Kill the dogs first or they'll eat the healer." },
    },
    ["Hurley Blackbreath"] = {
        G = { "Hurley. Thunderbrew sends his regards.", "Blackbreath. Ragnar Thunderbrew wants his recipe back.", "Hurley. You've drunk half the Grim Guzzler's stock tonight." },
        S = { "Steal the ale and he comes running.", "The Thunderbrews in Kharanos want this recipe back.", "He and his mates will fight over a cask." },
    },
    ["Lord Incendius"] = {
        G = { "Incendius. That's a fine anvil you're guarding.", "Lord Incendius. Forging something?", "Keeper of the Black Anvil. We're here." },
        S = { "The Black Anvil. The best smiths would kill to work here.", "Don't stand too close. He pushes you back.", "He makes weapons for the Firelord's army." },
    },
    ["Lord Roccor"] = {
        G = { "Roccor. The tremors in the tunnels were you, weren't they?", "Lord of rock. We'll be passing through.", "Roccor. Keeping an eye on the Dark Irons?" },
        S = { "Watch for the ground shaking.", "One of the Firelord's servants, walking free.", "These halls are crawling with Ragnaros's kind." },
    },
    ["Magmus"] = {
        G = { "Magmus. We'd like to see the emperor.", "Guardian. The emperor's expecting us, I'm sure.", "Magmus. You're a very big doorman." },
        S = { "The braziers on the walls burn when he's fighting. Stay clear.", "He's Thaurissan's last guard. Then the throne.", "Once he's down, it's just the emperor." },
    },
    ["Phalanx"] = {
        G = { "Phalanx. We'll behave. Probably.", "Evening, Phalanx. Lovely tavern you keep.", "Phalanx. Is the bar open?" },
        S = { "If the Guzzler gets rowdy, he wakes.", "He punches hard. Healers, stay ready.", "A golem guarding beer. Priorities." },
    },
    ["Plugger Spazzring"] = {
        G = { "Plugger. Two of your darkest ales, please.", "Barkeep. What's good tonight?", "Spazzring. Busy night behind the bar?" },
        S = { "If anyone steals from the bar, everyone turns on us.", "The Dark Irons love this place.", "Best not touch the kegs." },
    },
}

M["Blackrock Spire"] = {
    ["General Drakkisath"] = {
        G = { "Drakkisath. We need to speak to your master.", "General. Your hall's well guarded.", "Drakkisath. The way up goes through you." },
        S = { "Pull his guards away from him first.", "He's the last guard before Nefarian's lair.", "Kill him and the Spire is ours." },
    },
    ["Gizrul the Slavener"] = {
        G = { "Gizrul. You heard her howl, didn't you?", "Slavener. Easy. Nobody wants your bones.", "Gizrul. Angry, I see." },
        S = { "He gets angrier as he gets hurt.", "Rend's orcs raised these worgs for war.", "Bite marks everywhere. Mind his teeth." },
    },
    ["Gyth"] = {
        G = { "Gyth. Carrying the Warchief of nothing again?", "Drake. Your rider's useless.", "Gyth. Nefarian stitched you together for Rend. I'm sorry for that." },
        S = { "Burn the drake. Rend comes down with it.", "Nefarian made Gyth for Rend.", "Different breaths. Watch your health." },
    },
    ["Halycon"] = {
        G = { "Halycon. Steady, girl. Steady.", "Wolf mother. We mean you no harm.", "Halycon. Your master doesn't come down here, does he?" },
        S = { "She's not alone. More are coming.", "The Bloodaxe breed these worgs big.", "She'll howl when she's hurt." },
    },
    ["Highlord Omokk"] = {
        G = { "Omokk. Up off your rocks.", "Highlord. You look comfortable.", "Omokk. Let's talk about who owns this hall." },
        S = { "He hits like a falling mountain.", "Kill him and the ogres scatter.", "The ogres here sold themselves to Rend." },
    },
    ["Mother Smolderweb"] = {
        G = { "Smolderweb. The orcs leave you alone. Smart orcs.", "Spider queen. Pardon us.", "Smolderweb. Your nest is huge." },
        S = { "Her bite stuns. Watch the tank.", "Burn the webs before they burn us.", "I hate spiders. I really do." },
    },
    ["Overlord Wyrmthalak"] = {
        G = { "Wyrmthalak. Your guards are gone.", "Overlord. We've been waiting for you.", "Wyrmthalak. Your guards are asleep at their posts." },
        S = { "He'll call his guards. Watch the doors.", "The lower Spire falls with him.", "He's got the Spire's key, I'd bet." },
    },
    ["Pyroguard Emberseer"] = {
        G = { "Emberseer. You've been waiting.", "Pyroguard. We've come to set you loose. Sort of.", "Emberseer. The Blackhand keep you chained to fuel their rituals." },
        S = { "Kill the orcs holding his chains first.", "The Blackhand cultists use his fire.", "Once he's free, he'll be furious." },
    },
    ["Quartermaster Zigris"] = {
        G = { "Zigris. Taking inventory? Count us.", "Quartermaster. We're here to resupply.", "Zigris. Count us in." },
        S = { "He shoots from range. Close in.", "The Blackrock army runs on his supplies.", "Take what he's got." },
    },
    ["Shadow Hunter Vosh'gajin"] = {
        G = { "Vosh'gajin. Your hexes are well known.", "Shadow hunter. We've come for you.", "Vosh'gajin. Your tribe worships whoever pays them most." },
        S = { "She'll hex someone into a frog. Watch out.", "She serves Rend now.", "Kill her and the trolls fall apart." },
    },
    ["Solakar Flamewreath"] = {
        G = { "Solakar. We're here about the eggs.", "Keeper. Your hatchery's busy.", "Flamewreath. Come out where we can see you." },
        S = { "Kill the whelps as they hatch.", "Nefarian wants a new flight. This is his nursery.", "Smash every egg you can." },
    },
    ["The Beast"] = {
        G = { "Beast. The Blackhand clan feeds you their prisoners.", "Good dog. Stay where you are.", "Come on, Beast. Let's see what Rend's been feeding you." },
        S = { "It throws people. Stay close to a wall.", "Fire breath. Keep moving.", "Even Rend's orcs fear it." },
    },
    ["War Master Voone"] = {
        G = { "Voone. Your tribe would follow you anywhere. Even here.", "War master. Your tribe's far from home.", "Voone. Chief of the Smolderthorn, so they say." },
        S = { "He throws axes at range. Close in.", "The Smolderthorn sided with Rend.", "Kill him and the trolls scatter." },
    },
    ["Warchief Rend Blackhand"] = {
        G = { "Rend. You've made enemies on both sides of this war. Impressive.", "Warchief, they call you. Nobody else does.", "Rend Blackhand. We've heard of you." },
        S = { "He'll come down from the drake. Be ready.", "Rend and Maim split the Blackrock clan.", "Thrall wants Rend's head." },
    },
}

M["Blackwing Lair"] = {
    ["Broodlord Lashlayer"] = {
        G = { "Lashlayer. Your master's busy?", "Broodlord. Your master's expecting us, I think.", "Broodlord. The gate's open behind you. We opened it." },
        S = { "He knocks people back. Stand against a wall.", "The suppression room's done. Now him.", "Big hits. Healers, stay ready." },
    },
    ["Chromaggus"] = {
        G = { "Chromaggus. You're a strange creature, I'll say that.", "Two heads, and neither one looks happy to see us.", "Chromaggus. Your master's experiments end with you." },
        S = { "Each breath leaves something on you. Clean it off.", "Hide behind the doors when he breathes.", "Nefarian made a monster out of five flights." },
    },
    ["Ebonroc"] = {
        G = { "Ebonroc. Your wings blot out the torches.", "Shadow drake. We're coming through.", "Ebonroc. Nefarian's waiting on you to stop us." },
        S = { "Tank swaps when the shadow hits.", "Watch the debuff. It heals him.", "One more drake after this." },
    },
    ["Firemaw"] = {
        G = { "Firemaw. We brought fire resistance. You brought fire.", "Firemaw. Your brothers are waiting further in.", "Fire drake. We're ready." },
        S = { "Duck behind the pillar when the flame stacks get high.", "Swap tanks if the wing buffet hits.", "Mind the flame stacks." },
    },
    ["Flamegor"] = {
        G = { "Flamegor. You're the last one.", "Flamegor. Breathe, if you can.", "Last drake. Let's do this." },
        S = { "When he frenzies, the hunters need to calm him.", "Fire everywhere. Keep your feet moving.", "Chromaggus is next. Rest up after." },
    },
    ["Nefarian"] = {
        G = { "Nefarian. You knew we'd come.", "Lord of Blackrock. We've arrived.", "Nefarian. Your guards are gone." },
        S = { "He'll call out our classes. Be ready.", "Nefarian's been pulling strings for years.", "His drakonids come in waves." },
    },
    ["Razorgore the Untamed"] = {
        G = { "Razorgore. We're here for the eggs.", "Untamed one. Nobody's here to tame you.", "Razorgore. Watching the nursery?" },
        S = { "Smash the eggs with the orb. All of them.", "Once the eggs are gone, he breaks loose.", "Watch the adds. They keep coming." },
    },
    ["Vaelastrasz the Corrupt"] = {
        G = { "Vaelastrasz. We've come to help.", "Red dragon. We know what he did to you.", "Vael. Hold on a little longer." },
        S = { "His fire helps us. Use it.", "Nefarian corrupted a red dragon. Shameful.", "Be fast. He burns everything in the end." },
    },
}

M["City of Dalaran"] = {
    ["Atrexis the Grave Knight"] = {
        G = { "Atrexis. You're still here.", "Atrexis. Whoever raised you forgot to tell you the war's over.", "Atrexis. You can rest after this." },
        S = { "He's been here since Archimonde razed the city.", "The Scourge marched through this place.", "Watch his blade. It's still sharp." },
    },
    ["Shade of the Archmage"] = {
        G = { "Shade. We mean you no harm.", "Archmage. Rest easy. Dalaran will rise again.", "Shade of Dalaran. What happened here?" },
        S = { "His magic's unstable. Keep moving.", "Dalaran fell. Some of its mages never left.", "Antonidas died defending this city." },
    },
}

M["Dire Maul"] = {
    ["Alzzin the Wildshaper"] = {
        G = { "Alzzin. Your gardens are dying.", "Wildshaper. We've come through the Warpwood.", "Alzzin. Your satyrs gave way." },
        S = { "He turns into a beast when he's hurt. Be ready.", "The whole east wing is rotten because of him.", "Satyrs always ruin what they touch." },
    },
    ["Captain Kromcrush"] = {
        G = { "Kromcrush. Busy day for the guard?", "Captain. Where's your king?", "Kromcrush. We'd like a word with Gordok." },
        S = { "He shouts for help. More ogres will come.", "Kill him fast or we'll have company.", "The Gordok guard is loyal. For now." },
    },
    ["Cho'Rush the Observer"] = {
        G = { "Cho'Rush. You've been watching us.", "Observer. Have you seen enough yet?", "Cho'Rush. An ogre mage. Your king's lucky to have you." },
        S = { "He casts like a priest or a mage. Interrupt him.", "Ogre magi are smarter than they look.", "He'll bow to us if we win." },
    },
    ["Guard Fengus"] = {
        G = { "Fengus. That's a nice club. Where'd you steal it?", "Guard. Mind if we pass?", "Fengus. You're a big lad, aren't you?" },
        S = { "Hit him hard and fast.", "Let him live and he'll serve the new king.", "Ogres. It's always ogres in this place." },
    },
    ["Guard Mol'dar"] = {
        G = { "Mol'dar. Easy now. We're not here for you.", "Guard. We're friends of the king. New ones.", "Mol'dar. Gordok doesn't pay you enough for this." },
        S = { "He hits hard. Keep the tank healed.", "The Gordok guards don't run.", "If he lives, he'll serve us later." },
    },
    ["Guard Slip'kik"] = {
        G = { "Slip'kik. Still standing guard?", "Slip'kik. You look cold. Want to warm up?", "Slip'kik. Keep your eyes open." },
        S = { "A frost trap and he's ours.", "He's not too bright.", "Leave him standing if we can." },
    },
    ["Hydrospawn"] = {
        G = { "Hydrospawn. The Warpwood has poisoned your water.", "Calm down, Hydrospawn. We're not here to drink.", "Hydrospawn. The fountains are yours?" },
        S = { "Watch for the geysers.", "This was the city's water once.", "He's tied to the pools somehow." },
    },
    ["Illyanna Ravenoak"] = {
        G = { "Illyanna. Your bear looks hungry.", "Huntress. We mean no harm.", "Illyanna. The Highborne let you hunt here. At what price?" },
        S = { "Kill the bear fast.", "She'll shoot whoever's furthest away.", "The Highborne hunters still prowl these halls." },
    },
    ["Immol'thar"] = {
        G = { "Immol'thar. Free at last?", "Demon. You've been in that cage a long time.", "Immol'thar. You're bigger outside the cage." },
        S = { "The pylons kept him locked. They're down now.", "The Shen'dralar fed on his power.", "Watch the eye beams." },
    },
    ["King Gordok"] = {
        G = { "King Gordok. Your Majesty.", "Gordok. Ready to fight for your crown?", "King. We've come to challenge you." },
        S = { "He throws whoever's closest.", "Win this and the ogres call us king.", "Cho'Rush helps him. Kill the mage first." },
    },
    ["Lethtendris"] = {
        G = { "Lethtendris. Still hungry for magic?", "Lethtendris. You've been feeding on the city's wards.", "Witch. We've come for you." },
        S = { "Kill Pimgib if you can.", "She's draining the old Highborne wards.", "Magic addiction. Ugly business." },
    },
    ["Magister Kalendris"] = {
        G = { "Magister. Your library outlived your empire.", "Magister. We've come for a reason.", "Kalendris. You've turned to shadow." },
        S = { "He's a shadow caster. Interrupt him.", "The Shen'dralar live on stolen magic.", "Highborne pride lasts ten thousand years." },
    },
    ["Prince Tortheldrin"] = {
        G = { "Prince. Your people are few.", "Tortheldrin. Your Shen'dralar are starving. Your demon is gone.", "Prince. We've come to talk. Briefly." },
        S = { "He blinks around. Watch where he goes.", "The last Highborne of Eldre'Thalas.", "Ten thousand years and still proud." },
    },
    ["Stomper Kreeg"] = {
        G = { "Kreeg. A round, please.", "Brewer. Is it the good stuff?", "Kreeg. Cheers to the new king." },
        S = { "Leave him alive and he sells us drinks.", "He's drunk all the time.", "Ogre ale. Strong stuff." },
    },
    ["Tendris Warpwood"] = {
        G = { "Tendris. The forest sends its pity.", "Ancient. We've come for you.", "Warpwood. Your roots run through the whole east wing." },
        S = { "He roots people. Free them fast.", "The Highborne magic twisted him.", "An ancient, made crooked." },
    },
    ["Zevrim Thornhoof"] = {
        G = { "Zevrim. Your altar's busy.", "Thornhoof. We're not offerings.", "Thornhoof. Xavius made your kind. You still crawl for him." },
        S = { "He sacrifices on that altar.", "A satyr lord of blood.", "Kill him before he finishes the ritual." },
    },
}

M["Excavation Site: Wetlands"] = {
    ["Highland Horror"] = {
        G = { "Highland Horror. You're bigger than they said.", "Horror. Easy. We're just passing through.", "So you're what came out of the hole." },
        S = { "Watch its claws. The diggers didn't.", "The workers ran from this thing.", "That's the ugliest thing I've seen all week." },
    },
    ["Relic Guardian"] = {
        G = { "Guardian. We're with the dig.", "Relic Guardian. Stand down, please.", "Old one. We've come for what you're guarding." },
        S = { "It hits like a quarry falling on you.", "Whatever's behind it must be important.", "Stone doesn't tire. We do. Be quick." },
    },
    ["Saltspine"] = {
        G = { "Saltspine. Out of the water, I see.", "Saltspine. We're not food.", "Saltspine. Easy with those spines." },
        S = { "Mind the spines. They hurt.", "Something from the marsh got into the dig.", "The Wetlands grow these things big." },
    },
    ["Shadetooth"] = {
        G = { "Shadetooth. We know you're there.", "Shadetooth. Come into the light.", "Shadetooth. You're hard to see." },
        S = { "It hides in the dark. Keep the torches up.", "Dark dig, dark creatures.", "Something keeps the diggers out of the far tunnels." },
    },
}

M["Gnomeregan"] = {
    ["Crowd Pummeler 9-60"] = {
        G = { "Pummeler. Built for keeping the peace, weren't you?", "Nine-sixty. Still running after all this time.", "Crowd Pummeler. Stand down. Your makers aren't coming back." },
        S = { "Its arms sweep wide. Don't bunch up in front of it.", "Every machine in this city answers to Thermaplugg now.", "Somebody's still oiling it. Look at that shine." },
    },
    ["Dark Iron Ambassador"] = {
        G = { "Ambassador. Whatever you're buying, it's not for sale.", "A Dark Iron envoy, this far from the Shadowforge.", "Ambassador. Who invited you?" },
        S = { "The Dark Irons and Thermaplugg trading. That can't be good for Ironforge.", "He wraps himself in fire. Mind it on melee.", "Shadowforge business in Gnomeregan. Odd company." },
    },
    ["Electrocutioner 6000"] = {
        G = { "Electrocutioner. Mind the sparks.", "Six thousand. Big number for a doorman.", "Electrocutioner. We need the workshop key." },
        S = { "He carries the workshop key. We need it.", "Lightning jumps between us. Spread out.", "Gnomes put a number on everything. Even this." },
    },
    ["Grubbis"] = {
        G = { "Grubbis. You and Chomper.", "Trogg chief. Gnomeregan isn't yours.", "Grubbis. Your tribe's made a mess." },
        S = { "Chomper's with him. Watch his pet.", "The troggs came up from the deep and swarmed the city.", "He's only here because the gnomes left." },
    },
    ["Mekgineer Thermaplugg"] = {
        G = { "Thermaplugg. We've come for Gnomeregan.", "Mekgineer. Your city's dying under you.", "Thermaplugg. Step out of the suit." },
        S = { "Press the buttons on the wall when the bombs drop.", "He betrayed the whole city to the troggs.", "Thermaplugg talked Mekkatorque into the radiation. Then he stayed behind to take the city." },
    },
    ["Viscous Fallout"] = {
        G = { "Fallout. You're very green.", "Viscous. Please don't touch me.", "Ooze. You've grown big on poison." },
        S = { "The radiation made this. Keep away from the puddles.", "It's what happens when you flood a city with poison.", "Wash your hands after this one." },
    },
}

M["Hall of Thanes"] = {
    ["Durgen Dirgehammer"] = {
        G = { "Durgen. Your songs carry.", "Dirgehammer. We've come to quiet the hall.", "Durgen. The thanes need their rest." },
        S = { "He fights to his own music. Ignore the noise.", "The tombs here are restless because of him.", "This hall was quiet for centuries." },
    },
    ["Faldrim Anvilmar"] = {
        G = { "Faldrim. The Anvilmar clan remembers you.", "Faldrim Anvilmar. What brought you so low?", "Anvilmar. A proud name, a sad end." },
        S = { "He carries a proud name. Not well.", "The Anvilmar clan was respected in Dun Morogh.", "Somewhere along the way he lost his honor." },
    },
    ["Infurnus"] = {
        G = { "Infurnus. The thanes don't want you warming their halls.", "Fire spirit. You're a long way from the forges.", "Infurnus. Cool down before you crack the walls." },
        S = { "It burns everyone close. Keep moving.", "Fire in a hall built for stone.", "Someone let the forge fires loose." },
    },
    ["Magmatus"] = {
        G = { "Magmatus. You're dripping on the floor.", "Molten one. This hall isn't yours.", "Magmatus. Back to the deep." },
        S = { "Stay out of the lava trail he leaves.", "Molten rock with a temper.", "The floor smokes where he walks." },
    },
    ["Plunder"] = {
        G = { "Plunder. Caught in the act.", "Plunder. Those aren't yours.", "Thief. We've found you." },
        S = { "His pockets jingle. That's thanes' gold.", "Take back what he stole.", "He robs the dead. Lowest of the low." },
    },
}

M["Maraudon"] = {
    ["Celebras the Cursed"] = {
        G = { "Celebras. We've come to help.", "Son of Zaetar. Hold on.", "Celebras. We know about your curse." },
        S = { "He's not evil. Just cursed.", "Beat him and he'll help us make the scepter.", "Zaetar's son, trapped in his father's tomb." },
    },
    ["Landslide"] = {
        G = { "Landslide. Easy, big one.", "Landslide. Mind your step.", "Giant. We're passing through." },
        S = { "It knocks you back. Stay away from the edge.", "Theradras made this thing.", "The whole cave rumbles when it walks." },
    },
    ["Lord Vyletongue"] = {
        G = { "Vyletongue. The satyrs follow you because you're the loudest.", "Vyletongue. Your satyrs are cruel.", "Lord. You chose a sacred place to hide." },
        S = { "He blinks around. Keep track of him.", "Satyrs in a sacred cave. Insulting.", "Kill him before he calls more satyrs." },
    },
    ["Noxxion"] = {
        G = { "Noxxion. You smell worse than Desolace.", "Noxxion. I'll keep my distance.", "Noxxion. You're the reason this wing is green." },
        S = { "Kill the little slimes fast.", "The poison started with him.", "Hold your breath. Really, hold it." },
    },
    ["Princess Theradras"] = {
        G = { "Theradras. Your children are many.", "Princess. We've come for Zaetar.", "Theradras. Your poison spreads all through Desolace." },
        S = { "She throws boulders. Spread out.", "The centaur were born from her and Zaetar.", "Her children killed their own father." },
    },
    ["Razorlash"] = {
        G = { "Razorlash. Keep those vines off me.", "Razorlash. Easy, now. Back in your bed.", "Razorlash. You're a prickly one." },
        S = { "It lashes out. Stay clear of the vines.", "Plants with teeth. I hate Maraudon.", "Cut it down to the roots." },
    },
    ["Rotgrip"] = {
        G = { "Rotgrip. You're the biggest lizard in Desolace.", "Rotgrip. In the water?", "Rotgrip. We'd rather not be lunch." },
        S = { "It grabs. Don't get grabbed.", "Rotten water, rotten lizard.", "Kill it fast before it drags someone under." },
    },
    ["Tinkerer Gizlock"] = {
        G = { "Gizlock. Treasure hunting in a holy place?", "Gizlock. That's a lot of gadgets for a cave.", "Tinkerer. What's in the bag?" },
        S = { "His bombs hurt. Spread out.", "A goblin in a sacred cave.", "Money always brings goblins." },
    },
}

M["Molten Core"] = {
    ["Baron Geddon"] = {
        G = { "Geddon. You're crackling like a bonfire.", "Baron. We'll keep our distance, if it's all the same.", "Geddon. You're the biggest fire in the Core besides your master." },
        S = { "If he makes you the bomb, run. Run far.", "The Hydraxian Waterlords want his essence put out.", "Stand in his inferno and you'll cook." },
    },
    ["Garr"] = {
        G = { "Garr. You've brought company.", "Lord of the firesworn. We'll be brief.", "Garr. You're the rock in the room." },
        S = { "Banish the firesworn if you can. Don't let them stack up.", "Each one that dies makes him stronger.", "Tanks on the adds. Everyone else on Garr." },
    },
    ["Gehennas"] = {
        G = { "Gehennas. Your guards are dead. Now it's you.", "Gehennas. Your hounds are restless.", "Flamewaker. We're here for your master." },
        S = { "Decurse fast. His curse cuts our healing to almost nothing.", "Kill his flamewaker guards first.", "Get out of the rain of fire." },
    },
    ["Golemagg the Incinerator"] = {
        G = { "Golemagg. You're a big fellow.", "Incinerator. Your hounds are restless.", "Golemagg. You'll burn hotter the more we hurt you." },
        S = { "Keep the hounds away from him.", "He hits harder the more hurt he is.", "Kill him and the hounds just die." },
    },
    ["Lucifron"] = {
        G = { "Lucifron. We've come for the Firelord.", "Lucifron. Your curse won't hold us.", "Lucifron. The gate's yours?" },
        S = { "Decurse quick. His curse doubles costs.", "Watch for mind control from his guards.", "The first lieutenant. A test." },
    },
    ["Magmadar"] = {
        G = { "Magmadar. Your lava bombs leave scorch marks everywhere.", "Magmadar. We've got a hunter here for your frenzy.", "Magmadar. Your master will hear about this." },
        S = { "Tremor totems for the fear. Hunters, tranq the frenzy.", "Don't stand in the lava pools.", "A hound the size of a house." },
    },
    ["Majordomo Executus"] = {
        G = { "Executus. We're expected, I think.", "Majordomo. Announce us, please.", "Executus. Your guards are ready, I see." },
        S = { "Kill the healers in his guard first.", "Beat him and he'll summon Ragnaros.", "Watch for the magic reflection." },
    },
    ["Ragnaros"] = {
        G = { "Ragnaros. You're bigger than they say.", "Firelord. We've come to put you out.", "Ragnaros. The Dark Irons summoned you. We'll send you back." },
        S = { "Stay out of the lava when he knocks us back.", "When he submerges, kill the sons of flame.", "Sulfuras is his hammer. Watch it." },
    },
    ["Shazzrah"] = {
        G = { "Shazzrah. Hold still for once.", "Flamewaker mage. Busy day?", "Shazzrah. Blinking around already?" },
        S = { "Decurse quick. His curse doubles magic damage.", "He blinks to someone. Tanks, be ready.", "Spread out. He arcane-explodes." },
    },
    ["Sulfuron Harbinger"] = {
        G = { "Sulfuron. Herald of a master who's about to fall.", "Harbinger. We're here to see your master.", "Sulfuron. Announce us to your master." },
        S = { "Kill the priests around him. They heal each other.", "His hand knocks us off our feet.", "The last of the flamewakers before Executus." },
    },
}

M["Naxxramas"] = {
    ["Anub'Rekhan"] = {
        G = { "Anub'Rekhan. You guard the first door, I see.", "Crypt lord. You're bigger up close.", "Anub'Rekhan. We've come up from the Plaguelands to see you." },
        S = { "When the locust swarm starts, the tank kites him round the room.", "Kill the crypt guards before they reach the healers.", "The nerubians bowed to the Scourge. This one's still bowing." },
    },
    ["Gluth"] = {
        G = { "Gluth. Somebody should feed you more.", "Gluth. Easy, boy. Easy.", "Gluth. You smell like the pens." },
        S = { "Kite the zombies away. If he eats them, he heals.", "His decimate takes everyone low. Heal up after.", "Who keeps a pet like that?" },
    },
    ["Gothik the Harvester"] = {
        G = { "Gothik. You've been busy raising things.", "Harvester. Your fields are full.", "Gothik. We've come for the necromancer." },
        S = { "Split the room. Living on one side, dead on the other.", "Kill them on the live side and they rise on the dead side.", "He's a necromancer. The dead are his tools." },
    },
    ["Grand Widow Faerlina"] = {
        G = { "Faerlina. Your followers are devoted.", "Grand Widow. We've come for your master.", "Faerlina. Your rain of fire won't stop us." },
        S = { "Mind control a worshipper and sacrifice it to stop her frenzy.", "Her followers die to calm her. They don't mind.", "Get out of the rain of fire." },
    },
    ["Grobbulus"] = {
        G = { "Grobbulus. You're dripping on the floor.", "Grobbulus. Please stay over there.", "Grobbulus. The plague's walking now." },
        S = { "If he injects you, run to the edge before it bursts.", "Mind the slime clouds. Don't stand in them.", "He was made to brew the plague." },
    },
    ["Heigan the Unclean"] = {
        G = { "Heigan. Shall we dance?", "Heigan. I brought my dancing boots.", "Unclean one. We're here." },
        S = { "Follow the safe lane as the floor erupts.", "He teleports to the platform. Then the real dance starts.", "One wrong step and you're done." },
    },
    ["Highlord Mograine"] = {
        G = { "Mograine. We remember you as a hero.", "Highlord. We know what Renault did.", "Mograine. The Light wouldn't want you like this." },
        S = { "Tank swap on his marks. Don't let them stack.", "He was the greatest paladin of his age.", "The Ashbringer's lost to him now." },
    },
    ["Instructor Razuvious"] = {
        G = { "Razuvious. We've come for a lesson.", "Instructor. Your pupils look nervous.", "Razuvious. Your disrupting shout won't stop us." },
        S = { "Priests take the understudies. They're the only ones who can tank him.", "His disrupting shout hits everyone with mana. Stay back.", "This whole wing trains death knights for Kel'Thuzad." },
    },
    ["Kel'Thuzad"] = {
        G = { "Kel'Thuzad. Every road in the Plaguelands led here.", "Archmage. That's what you were, once.", "Kel'Thuzad. Your cult's been busy." },
        S = { "Interrupt his frostbolts. Every one.", "When he takes someone's mind, crowd control them. Don't kill them.", "He spread the plague through Lordaeron's grain." },
    },
    ["Lady Blaumeux"] = {
        G = { "Lady Blaumeux. Charmed, I'm sure.", "Blaumeux. You ride with grim company.", "My lady. We'd hoped to meet the four of you." },
        S = { "Mind the void zones she drops. They don't go away fast.", "Four horsemen, four corners. Keep the tanks rotating.", "Her marks stack. Swap before they get too high." },
    },
    ["Loatheb"] = {
        G = { "Loatheb. You've grown since I last saw a cellar.", "Loatheb. The plague wing grew you.", "Loatheb. Please don't breathe on me." },
        S = { "Healers, one heal each in turn. His aura blocks the rest.", "Stand in the spores when they burst. They sharpen your strikes.", "The plague wing grew this thing on corpses." },
    },
    ["Maexxna"] = {
        G = { "Maexxna. You've wrapped up half the room.", "Mother of spiders. Let my friends go.", "Maexxna. Your web's impressive. I'll admit that." },
        S = { "Free the ones she wraps on the wall. Fast.", "Her poison numbs you. Healers, be ready.", "Her spiderlings swarm. Kill them before they bite." },
    },
    ["Noth the Plaguebringer"] = {
        G = { "Noth. Brewing your curses?", "Plaguebringer. We've come to stop the brewing.", "Noth. Your skeletons are restless." },
        S = { "Decurse fast. His curse hits everyone near the target.", "When he blinks to the balcony, the skeletons come. Kill them.", "He brewed half the plague in Lordaeron." },
    },
    ["Patchwerk"] = {
        G = { "Patchwerk. You want to play?", "Patchwerk. You're a lot of stitches.", "Patchwerk. Your hateful strike's aimed at the wrong one of us." },
        S = { "Off tanks, stay topped. His hateful strike picks the healthiest.", "No tricks. Just burn him down.", "He enrages if we're slow." },
    },
    ["Sapphiron"] = {
        G = { "Sapphiron. Your wings are ice.", "Frost wyrm. We've come.", "Sapphiron. Cold, are you?" },
        S = { "Hide behind the ice blocks when he takes to the air.", "Frost resistance helps here. A lot.", "He drains life with his aura. Keep healing." },
    },
    ["Sir Zeliek"] = {
        G = { "Zeliek. We know you don't want this.", "Sir Zeliek. We'll free you.", "Zeliek. You can rest after this." },
        S = { "He begs us to run. He's fighting it.", "Spread out for his holy wrath.", "Tank swap on marks." },
    },
    ["Thaddius"] = {
        G = { "Thaddius. You crackle when you breathe.", "Thaddius. Your keepers are down.", "Thaddius. Your lightning's loud." },
        S = { "When your charge changes, move to your side.", "Don't fall off the bridge.", "Stalagg and Feugen kept him powered." },
    },
    ["Thane Korth'azz"] = {
        G = { "Thane Korth'azz. We remember you.", "Korth'azz. The mountain doesn't remember you.", "Thane. You ride with grim company." },
        S = { "Stack up for his meteor. Spread the damage.", "He was a dwarf thane. Raised by the Scourge.", "Tank swap on his marks." },
    },
}

M["Onyxia's Lair"] = {
    ["Onyxia"] = {
        G = { "Onyxia. Stormwind's court misses you. Not really.", "Lady of the black flight, living in a swamp cave.", "Onyxia. We've come a long way to find you." },
        S = { "Stay out of the front and away from the tail.", "When she flies, the whelps pour out of the side caves.", "When she lands, watch for the fear and the fire on the floor." },
    },
}

M["Ragefire Chasm"] = {
    ["Bazzalan"] = {
        G = { "Bazzalan. You smell of the Felwood.", "Satyr. What are you doing under Orgrimmar?", "Bazzalan. You came up through the chasm. You won't go back down." },
        S = { "His poison stacks. Cure it.", "Satyrs are what's left of night elves who served the Legion.", "Neeru in the Cleft of Shadow would love to know about this." },
    },
    ["Jergosh the Invoker"] = {
        G = { "Jergosh. Busy invoking something nasty?", "Invoker. Your circle's cracked.", "Jergosh. Thrall named you a traitor in his own hall." },
        S = { "Interrupt his curses. He loves cursing the tank.", "The Burning Blade hid down here for years.", "He curses whoever's closest. Watch the tank." },
    },
    ["Oggleflint"] = {
        G = { "Oggleflint. You've dug a long way.", "Oggleflint. The cultists let you stay because you're useful.", "Oggleflint. Get out of our cellar." },
        S = { "Troggs dig everywhere. Even under the Warchief.", "He cleaves. Don't stand in front.", "How did they get in here?" },
    },
    ["Taragaman the Hungerer"] = {
        G = { "Taragaman. You've been feeding well.", "Taragaman. The Searing Blade fed you on Orgrimmar's shadow.", "Taragaman. Orgrimmar wants you out." },
        S = { "Mind his fire nova. Back away when it comes.", "The Burning Blade served him in secret.", "Thrall's city had a demon underneath. Imagine." },
    },
}

M["Razorfen Downs"] = {
    ["Amnennar the Coldbringer"] = {
        G = { "Amnennar. Belnistrasz bought us enough time to reach you.", "Coldbringer. The quilboar are yours?", "Lich. You've made a mess of the Barrens." },
        S = { "He summons spectral copies. Kill them fast.", "The Scourge reached Kalimdor through him.", "Frost nova. Stay clear." },
    },
    ["Glutton"] = {
        G = { "Glutton. Saved some for us?", "Glutton. You've let yourself go.", "Glutton. You look stuffed." },
        S = { "He frenzies when he's hurt. Burn him fast.", "Watch for disease. Cure it as it lands.", "The Scourge even raised the fat ones." },
    },
    ["Mordresh Fire Eye"] = {
        G = { "Mordresh. Your eyes are burning.", "Fire Eye. The Scourge took you too.", "Mordresh. You were a quilboar once." },
        S = { "Interrupt his fireballs. Every one.", "A dead quilboar casting fire. The Scourge use everything.", "He hides behind his guards. Kill them first." },
    },
    ["Ragglesnout"] = {
        G = { "Ragglesnout. Found you at last.", "Ragglesnout. You don't come out much.", "Ragglesnout. Hiding behind the bones?" },
        S = { "He doesn't show himself often. Lucky us.", "A quilboar priest who turned to the Scourge.", "Kill him before he heals himself." },
    },
    ["Tuten'kash"] = {
        G = { "Tuten'kash. You answered the gong.", "Spider. You're bigger than the others.", "All that way for us, Tuten'kash?" },
        S = { "Cure the poison as soon as it lands.", "Ring the gong three times. Then he comes.", "A Scourge spider, all the way out in the Barrens." },
    },
}

M["Razorfen Kraul"] = {
    ["Agathelos the Raging"] = {
        G = { "Agathelos. You're the biggest boar I've ever seen.", "Agathelos. Charlga keeps you behind her thorns.", "Agathelos. Steady, now. Nobody here wants a fight." },
        S = { "When he enrages, the healers need to be ready.", "Agamaggan died here in the War of the Ancients. The thorns grew from his blood.", "The quilboar think he's sacred." },
    },
    ["Aggem Thorncurse"] = {
        G = { "Aggem. Your thorns are thick today.", "Thorncurse. We've cut through your brambles.", "Aggem. You twist the Razorfen's thorns into curses." },
        S = { "He heals. Interrupt him.", "His thorns grab at your feet. Keep moving.", "The Death's Head clan are the worst of the quilboar." },
    },
    ["Blind Hunter"] = {
        G = { "Blind Hunter. I'm right here.", "Bat. You hear me coming, don't you?", "Hunter. No point hiding from you." },
        S = { "It's a bat. It hunts by sound.", "Rare. Most people never see it.", "Silence it if you can." },
    },
    ["Charlga Razorflank"] = {
        G = { "Charlga. We know who you've been talking to.", "Razorflank. The kraul answers to you, they say.", "Charlga Razorflank. The crone at the heart of the thorns." },
        S = { "Interrupt her heals or this takes all day.", "She let the Scourge into the thorns.", "Kill her and the Death's Head lose their voice." },
    },
    ["Death Speaker Jargba"] = {
        G = { "Jargba. Who's listening down there?", "Death Speaker. The dead aren't answering today.", "Jargba. You keep strange company." },
        S = { "He can take your mind. Stay ready to break it.", "The quilboar have their own necromancers now.", "I'd rather not know what he says to the dead." },
    },
    ["Earthcaller Halmgar"] = {
        G = { "Halmgar. The ground's shaking because of you.", "Earthcaller. You hide deep in the thorns.", "Halmgar. Your stones are restless." },
        S = { "He calls up an earth spirit. Kill it first.", "Deep in the kraul. Few people ever find him.", "The quilboar have shamans of their own kind." },
    },
    ["Overlord Ramtusk"] = {
        G = { "Ramtusk. Your warriors are lying in the thorns.", "Overlord. You're bigger than your guards said.", "Ramtusk. Ready for one more fight?" },
        S = { "He hits hard. Keep the tank's health up.", "The kraul's warriors follow him.", "Kill him and the warriors scatter." },
    },
    ["Roogug"] = {
        G = { "Roogug. Every caravan that died on the Barrens road passed your gate first.", "Roogug. We're coming through, one way or another.", "Roogug. Your earth spells won't hold us." },
        S = { "He calls up earth spirits. Kill them fast.", "First guard of the kraul.", "Watch the ground under you." },
    },
}

M["Ruins of Ahn'Qiraj"] = {
    ["Ayamiss the Hunter"] = {
        G = { "Ayamiss. You're a long way up.", "Hunter. We've come into your nest.", "Ayamiss. Your wings are loud." },
        S = { "If she takes you to the altar, someone kill the larva. Fast.", "Shoot her down. The melee will thank you.", "She stings and poisons. Keep cleansing." },
    },
    ["Buru the Gorger"] = {
        G = { "Buru. You've eaten well.", "Gorger. You'll fit through that door? Barely.", "Buru. Slow down before you trip." },
        S = { "Whoever he's watching, run him into the eggs.", "Break the eggs on him. It hurts him every time.", "When he's low, burn him. He gets mean." },
    },
    ["General Rajaxx"] = {
        G = { "Rajaxx. We've come with Andorov.", "General. Your waves are thinning.", "Rajaxx. Your waves die one by one." },
        S = { "Protect Andorov. He's holding the line.", "Rajaxx killed Fandral Staghelm's son in front of him.", "Wave after wave. Then the general." },
    },
    ["Kurinnaxx"] = {
        G = { "Kurinnaxx. Guarding the entrance?", "Sandworm. We've come through.", "Kurinnaxx. Mind if we pass?" },
        S = { "Watch for the sand traps. Get out of them fast.", "Tank swap when the wound stacks get high.", "He enrages at low health. Burn him." },
    },
    ["Moam"] = {
        G = { "Moam. You're glowing with stolen mana.", "Moam. You've drunk all the mana in the room.", "Moam. You turn to stone when you're full." },
        S = { "Burn him fast. When he turns to stone, kill the mana fiends.", "Drain his mana with everything we have.", "Hunters, viper sting. Warlocks, drain." },
    },
    ["Ossirian the Unscarred"] = {
        G = { "Ossirian. Unscarred so far.", "Ossirian. You've never fought us.", "Ossirian. We've come for you." },
        S = { "Kite him to the crystals. They weaken him.", "Watch the tornadoes. They hurt.", "He's never been beaten. Until today." },
    },
}

M["Ruins of Lordaeron"] = {
    ["Bjork"] = {
        G = { "Bjork. You're standing on what was somebody's house.", "Bjork. We'd like to get past, if you don't mind.", "Evening, Bjork. Loud as ever, I hear." },
        S = { "He's made a home in the ruins. Bad choice of home.", "He swings wide. Keep the tank between him and us.", "Even ruins attract squatters." },
    },
    ["Lordaeron Captain"] = {
        G = { "Captain. Your watch is over.", "Captain. We're not the enemy you're waiting for.", "At ease, captain. If you can hear me." },
        S = { "A captain of the guard, still at his post after the city fell.", "Terenas's men were loyal. This one still is.", "Somebody should have relieved him years ago." },
    },
    ["Rath'mael"] = {
        G = { "Rath'mael. Whatever you are, we see you.", "Rath'mael. You've been here a long while.", "Rath'mael. The city's dead. Why stay?" },
        S = { "Something old, sitting in the dark of a dead city.", "Keep your light close. It likes the shadows.", "Nobody seems to know what it is. I'd rather not find out." },
    },
    ["The Abandoned"] = {
        G = { "We're here now. You're not alone.", "We've come for you. It's late, I know.", "Easy. We'll see you through this." },
        S = { "They waited for help that never came.", "This is what's left when a kingdom forgets its people.", "Be quick. They've suffered enough." },
    },
    ["The Baron"] = {
        G = { "Baron. Your estate's seen better days.", "Baron. Are you still holding court?", "My lord Baron. Your court is empty." },
        S = { "He still gives orders to nobody.", "A noble of Lordaeron who won't admit it's over.", "Ruling over ash and broken stone." },
    },
    ["The Butcher"] = {
        G = { "Put down the cleaver, Butcher.", "Butcher. Lordaeron had enough butchers when Arthas came through.", "Butcher. We've seen your work on the way in." },
        S = { "Mind the hooks. He swings them.", "I'd rather not know what's hanging back there.", "A butcher in a dead city. What does he cut?" },
    },
    ["Viktor the Vile"] = {
        G = { "Viktor. Found anything worth stealing?", "Viktor. The dead want their things back.", "Viktor the Vile. The name's well earned, I hear." },
        S = { "He picks over the dead for coins.", "A scavenger in a dead kingdom.", "Get back what he's taken." },
    },
    ["Witherfang"] = {
        G = { "Witherfang. You've grown fat on the ruins.", "Witherfang. Easy, old thing.", "Witherfang. Your den smells of bones." },
        S = { "It's lived on scraps in the ruins for years.", "Old and hungry. A bad mix.", "Keep it off the healers." },
    },
}

M["Scarlet Monastery"] = {
    ["Arcanist Doan"] = {
        G = { "Arcanist. You've been busy in that library.", "Doan. We've come to borrow a few books.", "Arcanist Doan. The Crusade lets you keep your magic, I see." },
        S = { "When his shield goes up, get away from him. Then it blows.", "Half those books came out of Dalaran's ruins.", "The Crusade hates mages. Except this one." },
    },
    ["Bloodmage Thalnos"] = {
        G = { "Thalnos. You've been dead a while, by the look of you.", "Bloodmage. Your graveyard's very quiet.", "Thalnos. Your brothers in red won't come near your graveyard." },
        S = { "He casts shadow and fire. Interrupt what you can.", "The Crusade's graveyard is full of its own failures.", "A Scarlet mage, raised in the Crusade's backyard." },
    },
    ["Herod"] = {
        G = { "Herod. We've come to test your champion's title.", "Herod. You're bigger than the stories said.", "Scarlet Champion. Ready when you are." },
        S = { "When he whirls, everyone out of range.", "Kill him and the recruits come running from the hall.", "He enrages when he's low. Finish him fast." },
    },
    ["High Inquisitor Fairbanks"] = {
        G = { "Fairbanks. You're the real High Inquisitor, aren't you?", "High Inquisitor. They hid you well.", "Fairbanks. Somebody wanted you forgotten." },
        S = { "He was High Inquisitor before Whitemane.", "They keep him hidden under the cathedral. Ask yourself why.", "He knows something the Crusade wants buried." },
    },
    ["High Inquisitor Whitemane"] = {
        G = { "Whitemane. The cathedral's very quiet now.", "High Inquisitor. We've come to talk about your crusade.", "Whitemane. Your commander's waiting for you." },
        S = { "When Mograine falls, she comes running. Be ready.", "She puts everyone to sleep before she raises him. Wake the healers.", "The Crusade's heart beats in this cathedral." },
    },
    ["Houndmaster Loksey"] = {
        G = { "Loksey. Your hounds are barking.", "Houndmaster. Keep them on the leash.", "Loksey. We heard you coming." },
        S = { "Kill the hounds or they'll swarm the healer.", "He sets the hounds on anyone who wanders into the library.", "The Crusade keeps dogs for the hunt. People are the hunt." },
    },
    ["Interrogator Vishas"] = {
        G = { "Vishas. Your questions are over.", "Interrogator. Your prisoners are free.", "Vishas. You wanted us to tell you everything. We're here to." },
        S = { "Shadow word pain and a nasty bite. Heal through it.", "He's questioned half of Tirisfal in that room.", "The Crusade calls this justice. It's torture." },
    },
    ["Scarlet Commander Mograine"] = {
        G = { "Mograine. Your father's ghost is watching.", "Scarlet Commander. Your crusade's ending.", "Renault Mograine. We know what you did." },
        S = { "When he falls, Whitemane raises him. Be ready.", "He betrayed his father, the Ashbringer.", "His shield's heavy. So is his guilt." },
    },
}

M["Scholomance"] = {
    ["Darkmaster Gandling"] = {
        G = { "Gandling. We're here for the final exam.", "Darkmaster. Your classrooms are empty now.", "Headmaster Gandling. We've come to see the school." },
        S = { "He'll shadow-port someone into a locked room. Fight your way back.", "The whole Scholomance answers to him.", "Kill him and the school's finished." },
    },
    ["Doctor Theolen Krastinov"] = {
        G = { "Doctor Krastinov. Your patients are restless.", "Krastinov. Eva Sarkhoff sends her regards.", "Doctor. We've come for a check-up." },
        S = { "He frenzies when he's hurt. Calm him or burn him.", "Eva Sarkhoff wants him and Lucien's bag destroyed.", "He cut people apart for the Scourge's studies." },
    },
    ["Instructor Malicia"] = {
        G = { "Malicia. We came for the lecture.", "Instructor. Your class is very quiet.", "Malicia. We've finished your homework." },
        S = { "She calls her students for help. Kill them as they come.", "She teaches the young necromancers here.", "Interrupt her heals or this never ends." },
    },
    ["Jandice Barov"] = {
        G = { "Jandice. How many of you are there?", "Jandice. Your family sold your home to Kel'Thuzad.", "Lady Jandice. Your family's a disgrace." },
        S = { "She splits into copies. Find the real one fast.", "The Barovs sold Caer Darrow to Kel'Thuzad.", "Her brothers fight over the deed. She doesn't care." },
    },
    ["Kirtonos the Herald"] = {
        G = { "Kirtonos. You heard the call.", "Herald. Announce us to Gandling.", "Kirtonos. The brazier called you. We lit it." },
        S = { "Burn the blood of innocents and he comes.", "He swaps from gargoyle to man and back.", "Pull the lever when he lands. The gate opens." },
    },
    ["Lady Illucia Barov"] = {
        G = { "Lady Barov. Your island's lost.", "Illucia. You made your own deal.", "Lady Illucia. Your sons send their regards." },
        S = { "She takes over minds. Be ready to break it.", "The Barovs gave Caer Darrow to the Cult.", "Her husband Alexei is down the hall." },
    },
    ["Lord Alexei Barov"] = {
        G = { "Lord Barov. Your deed's for sale, I hear.", "Alexei. Your sons send their regards.", "Barov. Your family's here somewhere." },
        S = { "He sold the whole island to Kel'Thuzad.", "His sons, Weldon and Alexi, want him dead.", "He curses and decays. Keep healing." },
    },
    ["Lorekeeper Polkelt"] = {
        G = { "Polkelt. Reading anything wholesome? No?", "Lorekeeper. Your shelves stink of disease.", "Polkelt. We've come to return some overdue books." },
        S = { "He spreads disease and spits acid. Cure fast.", "He keeps the school's records of every plague they've made.", "His books could poison a city. They have." },
    },
    ["Marduk Blackpool"] = {
        G = { "Marduk Blackpool. Vectus said you'd be here.", "Death knight. Guarding the young ones?", "Marduk. You were a man once, weren't you?" },
        S = { "His shadow shield soaks damage. Burn through it.", "He and Vectus watch over the young necromancers.", "Death knights come from places like this." },
    },
    ["Ras Frostwhisper"] = {
        G = { "Ras Frostwhisper. It's freezing in here.", "Ras. We've come about your phylactery.", "Frostwhisper. You were a man of Lordaeron once." },
        S = { "He freezes everyone near. Spread out.", "He made himself a lich here. His soul's in a phylactery.", "Ice on the walls, ice on the floor. That's him." },
    },
    ["Rattlegore"] = {
        G = { "Rattlegore. You're loud for a dead thing.", "Rattlegore. The students made you well.", "Rattlegore. Every bone in you once belonged to someone." },
        S = { "He hits hard. Keep the tank healed.", "A bone golem built from the school's leftovers.", "He guards the lower halls. Past him, the barrow." },
    },
    ["The Ravenian"] = {
        G = { "Ravenian. You've been eating well.", "Ravenian. You're bigger than the pit.", "Ravenian. We've come down to visit." },
        S = { "It eats everything that falls in. Don't fall in.", "It cleaves. Keep out of the front.", "Sewn together in a basement. The Scholomance in short." },
    },
    ["Vectus"] = {
        G = { "Vectus. Busy in the laboratory?", "Vectus. Marduk said you'd be along.", "Vectus. Your students look nervous." },
        S = { "The students rush to help him. Stop them.", "He keeps the plague in jars and the students in line.", "He and Marduk run the young necromancers." },
    },
}

M["Shadowfang Keep"] = {
    ["Archmage Arugal"] = {
        G = { "Arugal. Your keep's full of teeth.", "Archmage. The Kirin Tor want a word.", "Arugal. We've met a lot of your children on the way up." },
        S = { "He blinks between ledges. Watch where he lands.", "He'll turn someone into a wolf. Keep calm and fight.", "Pyrewood's people are cursed because of him." },
    },
    ["Baron Silverlaine"] = {
        G = { "Baron. We'll take back your keep for you.", "Silverlaine. Your hall's a mess.", "Lord Silverlaine. We mean you no harm." },
        S = { "His veil of shadow weakens us. Dispel it.", "The baron held the keep before Arugal came.", "He doesn't know how to let go." },
    },
    ["Commander Springvale"] = {
        G = { "Springvale. You were a paladin once.", "Commander. Your oath's broken.", "Springvale. Still guarding a dead keep?" },
        S = { "He heals himself. Interrupt it.", "He was Silver Hand once. Now he's Arugal's.", "Watch the hammer of justice." },
    },
    ["Fenrus the Devourer"] = {
        G = { "Fenrus. You're bigger than the stories.", "Devourer. Your master's watching, I'd bet.", "Easy, Fenrus. Your bite's poison. We know." },
        S = { "His bite poisons. Cure it fast.", "When he dies, Arugal sends his voidwalkers.", "The biggest wolf in the keep." },
    },
    ["Odo the Blindwatcher"] = {
        G = { "Odo. We're right in front of you.", "Blindwatcher. Smell anything you like?", "Odo. Keeping watch, after a fashion." },
        S = { "His howl scares people off. Stay put.", "He hits harder as his friends die around him.", "Arugal's idea of a lookout. Odd choice." },
    },
    ["Razorclaw the Butcher"] = {
        G = { "Razorclaw. What's cooking? On second thought, don't tell me.", "Butcher. We're not on the menu.", "Razorclaw. Your kitchen stinks." },
        S = { "Don't look at the hooks.", "He cuts up whatever Arugal brings home.", "Kill him before he gets that cleaver going." },
    },
    ["Rethilgore"] = {
        G = { "Rethilgore. We've come for the prisoners.", "Jailer. Open the cells.", "Rethilgore. Who've you got locked up?" },
        S = { "Kill him and free the prisoners. They'll help us.", "Ashcrombe and Adamant are in those cells.", "The cells are full of Arugal's leftovers." },
    },
    ["Wolf Master Nandos"] = {
        G = { "Nandos. Your pack's restless.", "Wolf Master. Call them off.", "Nandos. You keep big dogs." },
        S = { "He calls his wolves. Kill them as they come.", "He raised these wolves from pups. Monstrous pups.", "Pyrewood lost a lot of people to these wolves." },
    },
}

M["Stratholme"] = {
    ["Archivist Galford"] = {
        G = { "Archivist. Your archives are very flammable.", "Galford. We've come for your records.", "Galford. Keeping the Crusade's secrets?" },
        S = { "The Argent Dawn wants the Scarlet archives burned.", "He sets fire to the floor. Move out of it.", "Every record of the Crusade's crimes is in that room." },
    },
    ["Balnazzar"] = {
        G = { "Balnazzar. Dathrohan's face didn't suit you.", "Balnazzar. Your crusaders never knew they followed a demon.", "Balnazzar. Grand Crusader, they called you." },
        S = { "He takes over minds. Be ready.", "He wore Dathrohan's face for years.", "The whole Scarlet Crusade answers to a demon. Think about that." },
    },
    ["Baron Rivendare"] = {
        G = { "Baron Rivendare. We've come for the hostages.", "Baron. Your ziggurats are dark.", "Baron. Your ziggurats have fallen." },
        S = { "He raises skeletons. Kill them fast.", "We have to beat him before the hostage dies.", "Kel'Thuzad gave him a deathcharger and a curse." },
    },
    ["Baroness Anastari"] = {
        G = { "Baroness. Please stay out of my mind.", "Anastari. You sing for the dead.", "Baroness Anastari. You keep one of the ziggurats." },
        S = { "She'll possess someone. Don't kill them. Break it.", "She guards one of the ziggurats. Three of them to go.", "A banshee of Stratholme. Silence her if you can." },
    },
    ["Cannon Master Willey"] = {
        G = { "Willey. You keep a loud gun.", "Cannon Master. We're not the Scourge.", "Willey. Hold your fire." },
        S = { "He calls riflemen. Kill them before they line up.", "He's been shelling the Scourge from the bastion for years.", "The Crusade fights the dead too. It just hates everyone else." },
    },
    ["Hearthsinger Forresten"] = {
        G = { "Forresten. Sing us something.", "Hearthsinger. The city misses your music.", "Forresten. You sang here before the fall." },
        S = { "His song makes your head swim. Fight through it.", "He sang in Stratholme's halls before Arthas came.", "A ghost bard. Sad, really." },
    },
    ["Magistrate Barthilas"] = {
        G = { "Magistrate. The court's quiet now.", "Barthilas. Still holding office?", "Magistrate Barthilas. We have business with the Baron." },
        S = { "He runs to the gate when we come. Catch him.", "He ran Stratholme's courts before it fell.", "He serves the Scourge now. Some magistrate." },
    },
    ["Maleki the Pallid"] = {
        G = { "Maleki. You look pale.", "Maleki the Pallid. Cold, are you?", "Maleki. You drain the life from anyone who stands too close." },
        S = { "He drains mana and casts frost. Interrupt him.", "Another ziggurat. Another guard.", "Ice everywhere near him." },
    },
    ["Malor the Zealous"] = {
        G = { "Malor. You're still crusading.", "Malor. You're the last Scarlet still preaching in this city.", "Malor. We're not the Scourge, you know." },
        S = { "He guards the Crusade's corner of the city.", "Zeal's the only thing keeping him upright.", "He'll fight until he drops. Let's oblige him." },
    },
    ["Nerub'enkan"] = {
        G = { "Nerub'enkan. Guarding a ziggurat for your masters?", "Nerubian. You're far from your home.", "Nerub'enkan. Your web's thick." },
        S = { "His spiders come out of the walls. Kill them as they come.", "Another ziggurat guard. Two to go.", "Nerubians serve the Scourge now. Their kingdom fell." },
    },
    ["Ramstein the Gorger"] = {
        G = { "Ramstein. You were stitched together from the city's dead.", "Gorger. You smell like the slaughter pits.", "Ramstein. We've come for the Baron." },
        S = { "He knocks you back and trample-stomps. Stay healed.", "When he dies, the Black Guard come. Be ready.", "Built from Stratholme's own dead." },
    },
    ["The Unforgiven"] = {
        G = { "Unforgiven. We're sorry for what happened here.", "Spirit. You can rest now.", "Unforgiven. Your watch is over." },
        S = { "He died in the culling. Like everyone here.", "His spirits fight beside him. Kill them fast.", "Arthas purged this city. The ghosts never left." },
    },
    ["Timmy the Cruel"] = {
        G = { "Timmy. You're a lot bigger than your name.", "Timmy the Cruel. We've come to see what's cruel about you.", "Timmy. Busy in the market?" },
        S = { "Clear the market square and Timmy shows up.", "He's a ghoul. Huge, hungry and named Timmy.", "Who names a ghoul Timmy?" },
    },

}

M["Sunken Temple"] = {
    ["Atal'alarion"] = {
        G = { "Atal'alarion. We lit the statues. Sorry about that.", "Guardian. The Atal'ai left you down here alone.", "Atal'alarion. You're bigger than the statues suggested." },
        S = { "Light the statues in the right order and he wakes.", "He knocks people flying. Keep your back to a wall.", "The Atal'ai built him to guard Hakkar's secrets." },
    },
    ["Avatar of Hakkar"] = {
        G = { "Avatar. The Atal'ai have been busy.", "Hakkar's shadow. You won't stay.", "Avatar of the blood god. We've come to send you back." },
        S = { "Put out the flames on the bowl. That's what keeps him here.", "The Atal'ai want him whole. We can't let that happen.", "Kill the Hakkari shadows. They carry the blood." },
    },
    ["Dreamscythe"] = {
        G = { "Dreamscythe. The Dream's lost you.", "Green dragon. You're far from the Dream.", "Dreamscythe. Ysera sent you here once." },
        S = { "His breath puts people to sleep. Wake them.", "Ysera's dragons were sent to guard this temple.", "The Nightmare got into the dragons here." },
    },
    ["Hazzas"] = {
        G = { "Hazzas. Ysera's flight, a long way from the Dream.", "Hazzas. Your watch has gone on too long.", "Green dragon. We're sorry it came to this." },
        S = { "His breath puts people to sleep. Wake them.", "He and Morphaz guard the way to Eranikus.", "The Nightmare reached even this far into the swamp." },
    },
    ["Jammal'an the Prophet"] = {
        G = { "Jammal'an. Seen how this ends?", "Prophet. Your visions were wrong.", "Jammal'an. Your prophecy's running late." },
        S = { "He hexes people into frogs. Have a cure ready.", "He'll take someone's mind. Be ready to break it.", "The Atal'ai sank their own city trying to bring Hakkar back." },
    },
    ["Morphaz"] = {
        G = { "Morphaz. You've fallen far from the Dream.", "Morphaz. Your master's sleep is troubled.", "Morphaz. We've come for Eranikus." },
        S = { "His breath is acid. Spread out.", "He carries the shard we need for Eranikus.", "Ysera's dragons, every one of them sick." },
    },
    ["Ogom the Wretched"] = {
        G = { "Ogom. You've been dead a while.", "Ogom the Wretched. The name's fair.", "Ogom. Jammal'an's shadow, always a step behind." },
        S = { "He casts shadow. Interrupt him.", "He fights beside Jammal'an. Kill him first.", "An Atal'ai priest, raised to serve again." },
    },
    ["Shade of Eranikus"] = {
        G = { "Eranikus. Ysera sends her love.", "Shade. We know who you were.", "Eranikus. Hold on. We'll break it." },
        S = { "He'll put people to sleep. Wake them fast.", "The Nightmare has him. Break it.", "Ysera's consort, lost in a sunken temple." },
    },
    ["Weaver"] = {
        G = { "Weaver. You've woven nightmares.", "Weaver. Ysera's child, far from home.", "Weaver. We mean you no harm. Not much." },
        S = { "His breath stuns. Watch out.", "He guards the way to Eranikus with the others.", "The dragons here were meant to protect the temple." },
    },
}

M["Temple of Ahn'Qiraj"] = {
    ["Battleguard Sartura"] = {
        G = { "Sartura. Your guards are restless.", "Battleguard. We've come for the emperors.", "Sartura. You spin a fine welcome." },
        S = { "Stun her guards when they whirl. Keep them off the healers.", "She enrages if we take too long.", "The royal guard of Ahn'Qiraj. Bugs with swords." },
    },
    ["C'Thun"] = {
        G = { "C'Thun. We've come a long way to see you.", "Old one. Your temple's falling.", "C'Thun. We heard you all the way from Cenarion Hold." },
        S = { "Spread out for the eye beam. Nobody stand together.", "When he takes you into his stomach, kill the tentacles inside.", "The Kaldorei sealed him away a thousand years ago." },
    },
    ["Emperor Vek'lor"] = {
        G = { "Vek'lor. Your brother's in a mood.", "Emperor. We've come to see the throne room.", "Vek'lor. The thinker of the twins, they say." },
        S = { "Keep the twins apart. Close together, they heal each other.", "Magic barely touches Vek'nilash. Swords barely touch Vek'lor.", "When they swap places, tanks be ready." },
    },
    ["Fankriss the Unyielding"] = {
        G = { "Fankriss. Your tunnels go on forever.", "Unyielding one. We've come down to meet you.", "Fankriss. You dug half of this temple, I hear." },
        S = { "Kill the spawn worms before they reach the healers.", "His wounds stack. Tanks, swap when they get high.", "The hatchlings come out of the tunnels. Watch the walls." },
    },
    ["Lord Kri"] = {
        G = { "Lord Kri. Your siblings are nearby, I'm sure.", "Kri. Your siblings are close, I'd bet.", "Kri. Three of you. Fine." },
        S = { "When he dies, a cloud of poison stays behind. Move away.", "Kill Yauj first or she heals the others.", "The three royals fight as one." },
    },
    ["Ouro"] = {
        G = { "Ouro. You shook the whole temple coming up.", "Ouro. Come up and see us.", "Ouro. Every tunnel here is yours, isn't it?" },
        S = { "When he submerges, spread out. He comes up under someone.", "Tank swap when he sweeps.", "If nobody's in melee range, he submerges. Stay close." },
    },
    ["Princess Huhuran"] = {
        G = { "Huhuran. You're the wasp of the hive.", "Princess. We've come for you.", "Huhuran. Your hive's buzzing." },
        S = { "Hunters, tranquilize her frenzy.", "Her poison jumps from one person to the next. Spread out.", "When she's low, she berserks. Burn her fast." },
    },
    ["Princess Yauj"] = {
        G = { "Yauj. Busy healing your brothers?", "Princess Yauj. Your brothers won't protect you.", "Yauj. Your brood comes out when you fall." },
        S = { "Interrupt her heals. Every one.", "When she dies, her brood spills out. Kill them fast.", "She fears people. Have tremor totems up." },
    },
    ["The Prophet Skeram"] = {
        G = { "Skeram. You've been expecting us, I take it.", "Prophet. We've heard your sermons from the gate.", "Skeram. Which of you should I be talking to?" },
        S = { "When he splits, find the real one and burn it.", "He'll take someone's mind. Sheep them, don't kill them.", "He's the voice of C'Thun at the temple gate." },
    },
    ["Vem"] = {
        G = { "Vem. You're the size of a wagon.", "Vem. Strongest of the royal three, they say.", "Vem. Your siblings are watching you." },
        S = { "He charges and throws people. Keep your back to a wall.", "Whoever dies last of the three goes mad. Plan for it.", "Three royal qiraji, and he's the biggest." },
    },
    ["Viscidus"] = {
        G = { "Viscidus. You're very wet.", "Viscidus. Your globs won't make it home.", "Viscidus. We brought plenty of frost." },
        S = { "Hit him with frost until he freezes. Then shatter him.", "Kill the globs before they crawl back to him.", "Frost wands, frost shocks, frost bolts. All of it." },
    },
}

M["The Deadmines"] = {
    ["Captain Greenskin"] = {
        G = { "Captain. Permission to come aboard?", "Greenskin. You've parked your ship in a cave.", "Captain Greenskin. VanCleef's admiral, is it?" },
        S = { "He cleaves. Don't stand in front of him.", "A goblin captain will sail for anyone who pays.", "The Defias built a whole warship down here. Madness." },
    },
    ["Cookie"] = {
        G = { "Cookie. Your stew smells like the bottom of the harbor.", "Evening, Cookie. What's in the pot?", "Cookie. Who taught a murloc to cook for pirates?" },
        S = { "Who let a murloc near the food?", "He throws whatever's in the pot. Duck.", "The Defias eat this? No wonder they're angry." },
    },
    ["Edwin VanCleef"] = {
        G = { "VanCleef. Gryan Stoutmantle sends his regards.", "Edwin. You were a stonemason once.", "VanCleef. The Brotherhood ends here." },
        S = { "He calls his Blackguards when he's low. Be ready.", "Stormwind's nobles never paid the Stonemasons. This is the bill.", "There's a letter on him. Stoutmantle will want to see it." },
    },
    ["Gilnid"] = {
        G = { "Gilnid. You've got soot all over you.", "Gilnid. Westfall's farmers can smell your smoke.", "Gilnid. Making cannons for VanCleef?" },
        S = { "Kill his workers before they gang up on the healer.", "The cannons on that ship came out of his foundry.", "A goblin will melt anything down for gold." },
    },
    ["Mr. Smite"] = {
        G = { "Your captain's hiding in the cabin, Smite.", "First mate. You're a long way from the plains.", "Smite. Swap weapons all you like." },
        S = { "He stomps and stuns everyone near. Spread out a little.", "When he's hurt he stops to change weapons. Hit him then.", "A tauren sailing with the Defias. Strange crew." },
    },
    ["Rhahk'Zor"] = {
        G = { "Rhahk'Zor. You're the doorman, then.", "Rhahk'Zor. Is VanCleef paying you enough for this?", "Ogre. We're going past you, one way or another." },
        S = { "He only knows how to hit things. Keep the tank healed.", "The first guard of the mines.", "VanCleef hires anything that swings a club." },
    },
    ["Sneed"] = {
        G = { "Sneed. You fell out of your shredder.", "Sneed. Who's buying all this timber? As if I didn't know.", "Sneed. You look smaller outside the machine." },
        S = { "He carries the key to the next door.", "He cuts the timber for VanCleef's ship.", "Goblins will sell lumber to anyone. Even the Defias." },
    },
    ["Sneed's Shredder"] = {
        G = { "Sneed. Is that you in there?", "Lovely machine, Sneed. Shame about it.", "Shredder. You're loud, even for a goblin toy." },
        S = { "Break the shredder and Sneed falls out.", "Mind the saw blades. They don't stop.", "A logging machine, fighting in a mine. Goblins." },
    },
}

M["The Stockade"] = {
    ["Bazil Thredd"] = {
        G = { "Bazil Thredd. Warden Thelwater sends his regards.", "Thredd. Running the Stockade now?", "Bazil. Your friends outside won't reach you." },
        S = { "He's Defias. The riot was their plan all along.", "Thelwater wants him dealt with.", "Kill him and the riot falls apart." },
    },
    ["Bruegal Ironknuckle"] = {
        G = { "Bruegal. The guards whisper your name.", "Ironknuckle. Rarely seen, they say.", "Bruegal. Your cell's open." },
        S = { "He doesn't always show himself. We're lucky.", "The guards won't go near his cell.", "He hits like a hammer." },
    },
    ["Dextren Ward"] = {
        G = { "Dextren Ward. Out of your cell.", "Ward. You've been busy in the riot.", "Dextren. The guards ran from you." },
        S = { "He's a murderer, plain and simple.", "His shout fears people. Stay put.", "Ward's crimes made the Stormwind criers go quiet." },
    },
    ["Hamhock"] = {
        G = { "Hamhock. How did they ever fit you in a cell?", "Hamhock. Out for a stroll?", "Hamhock. The warden wants you back inside." },
        S = { "He chain-lightnings. Spread out a bit.", "He just wants out. And lunch.", "Somebody left his cell door open. Several somebodies." },
    },
    ["Kam Deepfury"] = {
        G = { "Kam Deepfury. Your clan's not coming for you.", "Kam. The Dark Irons left you here.", "Deepfury. You've been here a long time." },
        S = { "A Dark Iron agent. Caught in the Wetlands.", "The Dark Irons attack Ironforge's people every chance they get.", "Stormwind wants him to stay put." },
    },
    ["Targorr the Dread"] = {
        G = { "Targorr. Out of your cell?", "Targorr the Dread. We've heard of you.", "Targorr. The guards ran from you." },
        S = { "He frenzies when he's hurt. Burn him.", "An orc, locked up since the war, I'd bet.", "He's mean. Healers, stay alert." },
    },

}

M["Uldaman"] = {
    ["Ancient Stone Keeper"] = {
        G = { "Keeper. You've stood here since before the dwarves.", "Ancient one. We're only passing through.", "Stone Keeper. You've kept watch a long time." },
        S = { "It brings sand storms. Stay close to the healer.", "Titan-made. Older than anything in Ironforge.", "The dwarves think the titans made them in halls like these." },
    },
    ["Archaedas"] = {
        G = { "Archaedas. We've come to read the discs.", "Keeper of Uldaman. We mean no harm to the vault.", "Archaedas. The titans built you to last." },
        S = { "He wakes the stone guardians. Kill them as they stir.", "The Discs of Norgannon are behind him.", "The Explorers' League would give anything to be here." },
    },
    ["Baelog"] = {
        G = { "Baelog. The Explorers' League's been looking for you.", "Baelog. Your crew didn't make it.", "Baelog. The League lost track of you, Eric and Olaf." },
        S = { "His crew fights beside him. Eric, Olaf and him.", "Baelog's chest has supplies.", "The Explorers' League lost a lot of people down here." },
    },
    ["Galgann Firehammer"] = {
        G = { "Galgann. Digging on Thaurissan's orders?", "Firehammer. You're a long way from the Searing Gorge.", "Galgann. We're after the same thing, I suspect." },
        S = { "He casts fire nova. Healers, stay back.", "The Dark Irons want whatever the titans left here.", "Thaurissan's always hunting for more power." },
    },
    ["Grimlok"] = {
        G = { "Grimlok. Your troggs worship you, they say.", "Grimlok. The earthen made the troggs. You never knew that.", "Grimlok. You've grown big down here." },
        S = { "He bloodlusts himself. Purge it if you can.", "The troggs are flawed titan work. Grimlok's the worst of them.", "Kill him and the troggs lose their nerve." },
    },
    ["Ironaya"] = {
        G = { "Ironaya. We've come about the door.", "Ironaya. You've kept that door shut for ages.", "Guardian. We mean the vault no harm." },
        S = { "She throws people across the room. Keep the tank healed.", "She guards the vault where the Discs of Norgannon are kept.", "Titan-made. She doesn't care who we are." },
    },
    ["Obsidian Sentinel"] = {
        G = { "Sentinel. Still on watch after all these ages?", "Obsidian Sentinel. We're only passing through.", "Sentinel. Nobody's relieved you in a long time." },
        S = { "It throws off shards as it breaks. Kill them fast.", "Titan-made, like everything else down here.", "It doesn't sleep. It doesn't need to." },
    },
    ["Revelosh"] = {
        G = { "Revelosh. Found anything shiny?", "Revelosh. That's quite a pile you're sitting on.", "Revelosh. Put the tablets down." },
        S = { "He throws lightning. Spread out.", "He's sitting on the best finds of the whole dig.", "The Explorers' League would love what's in his pile." },
    },
}

M["Wailing Caverns"] = {
    ["Kresh"] = {
        G = { "Kresh. You've been swimming here for years.", "Kresh. You're the size of a cart.", "Kresh. Don't mind us." },
        S = { "He's not even angry. Just big.", "The caverns' water made everything huge.", "His shell would make a fine shield." },
    },
    ["Lady Anacondra"] = {
        G = { "Anacondra. Naralex is still dreaming.", "Lady Anacondra. You've lost your way.", "Anacondra. We've come to wake Naralex." },
        S = { "She puts people to sleep. Wake them.", "She was Naralex's student once.", "The Nightmare twisted her dreams." },
    },
    ["Lord Cobrahn"] = {
        G = { "Cobrahn. You've grown scales.", "Lord Cobrahn. Naralex would be ashamed.", "Cobrahn. Your snakes are restless." },
        S = { "He turns into a serpent when he's hurt.", "Cure his poison fast.", "Four Fang lords. He's one of them." },
    },
    ["Lord Pythas"] = {
        G = { "Pythas. Your storms are loud.", "Lord Pythas. Naralex trusted you.", "Pythas. You swore to heal the Barrens with Naralex." },
        S = { "He throws thunderclaps. Keep the casters back.", "He heals himself. Interrupt it.", "Another of Naralex's lost students." },
    },
    ["Lord Serpentis"] = {
        G = { "Serpentis. You wait at the deepest pool for Naralex to wake.", "Lord Serpentis. Naralex is waiting.", "Serpentis. Your snakes have grown fat." },
        S = { "He heals. Interrupt him.", "The last of the Fang lords.", "His lightning stings. Spread out." },
    },
    ["Mutanus the Devourer"] = {
        G = { "Mutanus. The Nightmare made you.", "Devourer. Naralex wants his dream back.", "Mutanus. You're ugly, even for a murloc." },
        S = { "He puts people to sleep. Wake them.", "Kill him and Naralex wakes.", "The Nightmare's own creature." },
    },
    ["Skum"] = {
        G = { "Skum. Who named you? They weren't wrong.", "Skum. You've grown fat in these pools.", "Skum. The caverns have been kind to you." },
        S = { "He throws chain lightning. Don't bunch up.", "The pools down here grow everything huge.", "Even the lizards have caught the Nightmare." },
    },
    ["Verdan the Everliving"] = {
        G = { "Verdan. You've grown huge on the dream's sickness.", "Everliving one. The dream reached you too.", "Verdan. You're bigger than the oaks in Ashenvale." },
        S = { "His vines grab and hold. Break free fast.", "He grows where the dream leaks into the world.", "Cut him down to the roots." },
    },

}

M["Zul'Farrak"] = {
    ["Antu'sul"] = {
        G = { "Antu'sul. Your pets look hungry.", "Overseer. We've come to see your zoo.", "Antu'sul. Your children bite, I hear." },
        S = { "He summons basilisks when he's hurt. Be ready.", "His basilisks can turn you to stone.", "He keeps his basilisks in a pit below the city. Mind the edge." },
    },
    ["Chief Ukorz Sandscalp"] = {
        G = { "Ukorz. You've a lovely view from up here.", "Chief. Your warriors are scattered.", "Ukorz Sandscalp. We climbed your pyramid." },
        S = { "Kill Ruuzlu first. He guards the chief.", "Ukorz leads the Sandfury trolls.", "The chief's got the key to the city." },
    },
    ["Gahz'rilla"] = {
        G = { "Gahz'rilla. We rang the gong.", "Gahz'rilla. You're bigger than they said.", "Sacred hydra. We've come for your scales." },
        S = { "Its breath freezes. Spread out.", "The Mallet of Zul'Farrak calls it up from the pool.", "The goblins in Gadgetzan want its scales." },
    },
    ["Hydromancer Velratha"] = {
        G = { "Velratha. Your pool's very still today.", "Hydromancer. We've come for your tiara.", "Velratha. A water mage in a desert. Brave." },
        S = { "Trenton Lighthammer in Gadgetzan wants her tiara.", "She casts frost and heals. Interrupt her.", "The Sandfury's water priestess." },
    },
    ["Nekrum Gutchewer"] = {
        G = { "Nekrum. You're dead, you know.", "Gutchewer. Sezz'ziz won't keep you standing for long.", "Nekrum. Hungry as ever, I see." },
        S = { "He comes down with Sezz'ziz once the stairs are cleared.", "A dead Sandfury who never stopped eating.", "Keep him off the cloth wearers." },
    },
    ["Ruuzlu"] = {
        G = { "Ruuzlu. Your chief's upstairs?", "Ruuzlu. Your chief sent you first because he's scared.", "Ruuzlu. We'll need you to step aside." },
        S = { "He guards Ukorz. Kill him first.", "The chief keeps an executioner. Tells you everything.", "He cleaves. Stay out of the front." },
    },
    ["Sergeant Bly"] = {
        G = { "Bly. You owe us one.", "Sergeant. Your crew still alive?", "Bly. We got you out of the cage." },
        S = { "Free them and they'll blow the door. Then they turn on us.", "Bly's got the Divino-matic Rod.", "Weegli blows up the city door for us." },
    },
    ["Shadowpriest Sezz'ziz"] = {
        G = { "Sezz'ziz. Your shadows are long.", "Shadowpriest. We're not scared of the dark.", "Sezz'ziz. Where's Nekrum? Close, I'd bet." },
        S = { "He heals and casts shadow. Interrupt him.", "He fights with Nekrum after the stairs.", "The Sandfury's dark priest." },
    },
    ["Theka the Martyr"] = {
        G = { "Theka. The scarabs love you.", "Theka the Martyr. Martyr of what?", "Theka. You smell of beetles." },
        S = { "He turns into a scarab. Physical damage won't hurt him then.", "There are beetles in every crack of his tomb.", "He gave himself to the scarabs." },
    },
    ["Witch Doctor Zum'rah"] = {
        G = { "Zum'rah. Busy raising the dead?", "Witch doctor. Your graveyard's crowded.", "Zum'rah. Your zombies are slow." },
        S = { "He raises zombies from the graves. Kill them fast.", "His shadow bolts hurt. Interrupt them.", "Sandfury dead, raised to fight again." },
    },
}

M["Zul'Gurub"] = {
    ["Bloodlord Mandokir"] = {
        G = { "Mandokir. You and Ohgan.", "Bloodlord. We've come up your stairs.", "Mandokir. You're watching us, I see." },
        S = { "When he watches you, stop everything.", "Kill Ohgan and he enrages.", "The chained spirits will bring us back if we fall." },
    },
    ["Gahz'ranka"] = {
        G = { "Gahz'ranka. You took the bait.", "Gahz'ranka. You're bigger than any fish in Booty Bay.", "Sacred fish. Sorry about the hook." },
        S = { "His geyser throws you up in the air. Keep healed for the landing.", "Fish him up with a mudskunk lure from the pool.", "His frost breath hits everyone in front." },
    },
    ["Gri'lek"] = {
        G = { "Gri'lek. Your blood's supposed to be iron, they say.", "Gri'lek. The madness called you up.", "Gri'lek. You've grown big." },
        S = { "He grows and chases one person. That person runs.", "The Edge of Madness brings a different one each time.", "Don't stand near him when he stomps." },
    },
    ["Hakkar"] = {
        G = { "Hakkar. Your priests are dead.", "Soulflayer. Welcome back. Briefly.", "The Zandalar send their regards, Soulflayer." },
        S = { "Take the poison from his sons before he siphons blood.", "Corrupted blood. Stay apart.", "He'll mind control someone. Be ready." },
    },
    ["Hazza'rah"] = {
        G = { "Hazza'rah. The madness brought you to us.", "Dreamweaver. Your dreams have teeth tonight.", "Hazza'rah. We've brought you something to dream about." },
        S = { "Kill his illusions before they swarm someone.", "He puts people to sleep. Wake them.", "The Edge of Madness calls a different one up each time." },
    },
    ["High Priest Thekal"] = {
        G = { "Thekal. Shirvallah's chosen, they say.", "High Priest. Your zealots look loyal.", "Thekal. We've come for the tiger's heart." },
        S = { "Kill him and his two zealots at the same time, or they rise again.", "He turns into a tiger for the second half.", "Hakkar bound the tiger loa's power to him." },
    },
    ["High Priest Venoxis"] = {
        G = { "Venoxis. Your snakes are hissing.", "High Priest. Hethiss weeps for you.", "Venoxis. Hakkar's serpent priest, and the snake loa wants you gone." },
        S = { "He turns into a snake. Stay out of the poison clouds.", "Interrupt his holy fire.", "Hakkar's hold over the priests is total." },
    },
    ["High Priestess Arlokk"] = {
        G = { "Arlokk. Your cats are restless.", "High Priestess. Bethekk weeps for you.", "Arlokk. Come out of the shadows." },
        S = { "She vanishes and the panthers come. Stay together.", "When she marks someone, the panthers go for them.", "Ring the gong to bring her out." },
    },
    ["High Priestess Jeklik"] = {
        G = { "Jeklik. Your bats are loud.", "Jeklik. Your bat riders are circling overhead.", "Jeklik. We've come for the bat loa's heart." },
        S = { "She turns into a bat at first. Then she casts.", "Interrupt her heals or this never ends.", "The bat riders throw bombs. Move out of the fire." },
    },
    ["High Priestess Mar'li"] = {
        G = { "Mar'li. You shift between troll and spider. We'll fight both.", "Mar'li. Shadra chose a better priestess once.", "Mar'li. We've come for the spider loa." },
        S = { "Kill the spiders as they hatch.", "She turns into a spider. Watch the webs.", "Her poison bolt volley hits everyone close. Spread out." },
    },
    ["Jin'do the Hexxer"] = {
        G = { "Jin'do. Your brainwash totem's the first thing we break.", "Jin'do. You brought the Soulflayer back.", "Jin'do. Your totems are busy." },
        S = { "Kill the brainwash totem fast.", "If he sends you to the shades, kill the shades and come back.", "He's Hakkar's high priest." },
    },
    ["Renataki"] = {
        G = { "Renataki. I know you're there.", "Renataki of the thousand blades. Show yourself.", "Renataki. The madness woke you for us." },
        S = { "He vanishes and strikes from behind. Keep your eyes open.", "He gouges. Watch the tank.", "The Edge of Madness calls a different one each time." },
    },
    ["Wushoolay"] = {
        G = { "Wushoolay. The sky's dark tonight.", "Storm witch. You came at the call.", "Wushoolay. Thunder follows you." },
        S = { "Spread out. Her lightning jumps between us.", "Interrupt her when you can.", "The madness brings up whoever it likes." },
    },
}

---------------------------------------------------------------------------
-- Merge: each list joins the boss's Any pool (a copy, since some bosses share one table)
---------------------------------------------------------------------------
local function Joined(old, add)
    local out, seen = {}, {}
    for _, list in ipairs({ old or {}, add or {} }) do
        for _, line in ipairs(list) do
            if type(line) == "string" and not seen[line] then
                seen[line] = true
                out[#out + 1] = line
            end
        end
    end
    return out
end
-- More shared lines (with {boss}), mixed into any boss's Greet and Say decks
local shared = Data.BossLoreShared or {}
Data.BossLoreShared = shared
shared.Greet = Joined(shared.Greet, {
    "{boss}. You're shorter than the stories made you.", "We've come for you, {boss}. You knew we would.",
    "Evening, {boss}. Shall we get on with it?", "{boss}. Your guards didn't slow us down much.",
    "There you are, {boss}. We've been looking.", "{boss}. Stand up. We've walked a long way.",
})
shared.Say = Joined(shared.Say, {
    "Everyone ready? {boss} won't wait for us.", "That's {boss}. Remember what we planned.",
    "Healers, stay back. {boss} hits hard.", "Watch {boss}'s hands. They always give it away.",
    "I've heard songs about {boss}. None of them end well.", "Deep breath. Then {boss}.",
})

local lore = Data.BossLore or {}
for instance, bosses in pairs(M) do
    local data = lore[instance]
    if type(data) == "table" and type(data.Bosses) == "table" then
        for bossName, more in pairs(bosses) do
            local entry = data.Bosses[bossName]
            if type(entry) == "table" then
                if more.G then
                    entry.Greet = type(entry.Greet) == "table" and entry.Greet or {}
                    entry.Greet.Any = Joined(entry.Greet.Any, more.G)
                end
                if more.S then
                    entry.Say = type(entry.Say) == "table" and entry.Say or {}
                    entry.Say.Any = Joined(entry.Say.Any, more.S)
                end
            end
        end
    end
end
