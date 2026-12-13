--[[
    Monologue Data Module: your race's own lines for where you are and when
    PURE DATA TABLE. Loaded after situations/Context.lua. Follow docs/VOICE_GUIDE.md.

    Each race gets idle lines for every moment in situations/Context.lua, said in its own
    voice. They sit on top of the shared pools: when the engine picks a time, place or land
    line (Engine:ContextPool), your race and your class (situations/ContextClasses.lua) each
    get a share of that turn. A Troll Warlock in the Barrens at dusk mixes Troll plains
    lines, Warlock wilds lines and the shared ones.

      RaceHomeZones   zones or subzones that are a race's homeland. There its Home lines take
                      the place of its town, city, inn, indoors and wilds lines, and its land
                      lines are left out (a Dwarf in Dun Morogh isn't comparing the snow to
                      Dun Morogh).
      RaceContext     [raceFile] = {
                        Morning, Day, Evening, Night        said outdoors only
                        Wilds, Town, City, Inn, Indoors     away from home
                        Home                                in the homeland
                        Forest, Desert, Snow, Swamp, Jungle, Plains, Mountains, Scorched,
                        Blighted                            the land, out in the wilds
                      }

    Write in plain English: the race accent is added by the translator. Lines must suit any
    class (Undead Paladins, Dwarf Shamans and Skyborne of either faction included) and any
    zone of their kind: a Forest line is said in Duskwood, Ashenvale and Feralas alike, so
    name places only to compare. WoW Forever canon only: Classic Azeroth and Forever's own
    additions. Nothing from Outland, Northrend or later; the king of Stormwind is still
    missing, Thrall, Cairne, Magni, Tyrande, Sylvanas and Vol'jin lead their peoples.
--]]

local Data = MonologueEngine.Data

Data.RaceHomeZones = {}
for race, zones in pairs({
    Human = { "Stormwind City", "Elwynn Forest" },
    Dwarf = { "Ironforge", "Dun Morogh", "Loch Modan" },
    Gnome = { "Ironforge", "Dun Morogh" },
    NightElf = { "Darnassus", "Teldrassil" },
    Orc = { "Orgrimmar", "Durotar" },
    Troll = { "Orgrimmar", "Durotar" },
    Tauren = { "Thunder Bluff", "Mulgore" },
    Scourge = { "Undercity", "Tirisfal Glades" },
    Skyborne = { "Zephras Isle" },
}) do
    Data.RaceHomeZones[race] = {}
    for _, zone in ipairs(zones) do Data.RaceHomeZones[race][zone] = true end
end

Data.RaceContext = {
    ---------------------------------------------------------------------------
    Human = {
        Morning = {
            "Northshire's bells would be ringing about now.",
            "Bread, cheese and a long road. Good enough.",
            "Up with the farmers. Mother would be proud.",
            "Cold tea and stiff knees. Same as ever.",
        },
        Day = {
            "Still no word of the king, I suppose.",
            "Hot enough to make a Westfall farmer sweat.",
            "Half the day gone, and nothing to show but blisters.",
            "I'd give a silver for a shady tree and an apple.",
        },
        Evening = {
            "The lamplighters will be out in Stormwind soon.",
            "Something hot with gravy. That's all I ask.",
            "Duskwood taught me to be indoors by dusk.",
            "Light's fading. Let's find a road with guards on it.",
        },
        Night = {
            "Wolves calling. I hope they're only wolves.",
            "Night watch on the walls was the worst duty.",
            "Bolvar's probably still awake, signing papers.",
            "Every shadow looks like a Defias with a knife.",
        },
        Wilds = {
            "Long way from Elwynn's fields.",
            "The roads were safer before the Defias.",
            "Stormwind's walls feel very far away.",
            "The Stonemasons built a city and never saw a copper for it.",
        },
        Town = {
            "Decent folk, I'd say. Lock the door anyway.",
            "Somebody here's baking. I can smell it.",
            "Small town. Everyone knows everyone's business.",
            "Feels like Goldshire, minus the bard.",
        },
        City = {
            "Not a patch on the Stormwind canals.",
            "Every city smells of someone else's cooking.",
            "Too many people, too few benches.",
            "I'd trade all this for the Cathedral steps.",
        },
        Inn = {
            "Clean sheets would be a miracle.",
            "A bowl of stew and a seat near the hearth.",
            "Somebody's playing the lute badly. Lovely.",
            "One more mug, then bed. Probably.",
        },
        Indoors = {
            "Close walls. Reminds me of the barracks.",
            "Dusty. Somebody should open a window.",
            "Low beams. Mind your head.",
            "Feels good to be out of the wind.",
        },
        Home = {
            "Home soil. Nothing else feels like it.",
            "The guards here still know my face.",
            "Back where the bread's worth eating.",
            "The lion banners still fly. Good.",
            "Good to hear a proper accent again.",
            "Home. Mother would want me to write more.",
        },
        Forest = {
            "Pretty woods. Not as pretty as Elwynn.",
            "Woods like these hide kobolds. Or worse.",
            "I keep expecting a Goldshire roof through the trees.",
        },
        Desert = {
            "Give me Elwynn's rain any day.",
            "Nobody farms this. Nobody could.",
            "My skin's going to peel right off.",
        },
        Snow = {
            "Dwarves live in this by choice. Madness.",
            "Should have packed the wool cloak.",
            "Snow's pretty for about an hour.",
        },
        Swamp = {
            "Mud to the knees. Lovely.",
            "Fever weather, this. Keep your water boiled.",
            "Even Duskwood's drier than this.",
        },
        Jungle = {
            "Too hot, too green, too many teeth.",
            "Every vine looks like a snake.",
            "Nothing in Elwynn prepared me for this.",
        },
        Plains = {
            "Good farmland. Somebody should plant it.",
            "You could graze a thousand sheep here.",
            "Reminds me of the farms before the war.",
        },
        Mountains = {
            "My legs were made for Elwynn's hills, not this.",
            "Good stone. The Stonemasons would have loved it.",
            "Every pass looks like an ambush.",
        },
        Scorched = {
            "Smells like the end of the world.",
            "My throat's full of grit.",
            "Somebody's war did this. Long ago.",
        },
        Blighted = {
            "This was good farmland once. Look at it now.",
            "Plague country. Cover your mouth.",
            "Somewhere under all this rot, people lived.",
        },
    },

    ---------------------------------------------------------------------------
    Dwarf = {
        Morning = {
            "Bacon and a pint. Breakfast of thanes.",
            "Beard's full of frost. Lovely start.",
            "The Great Forge'll be roaring by now.",
            "Early start. The stone doesn't wait.",
        },
        Day = {
            "Thirsty work, walking.",
            "Magni's probably holding court about now.",
            "Sun's too bright. I was made for tunnels.",
            "Good day for digging, this.",
        },
        Evening = {
            "Thunderbrew will be tapping the first casks about now.",
            "Supper. Sausages, bread and a stout.",
            "Day's work done. Where's the ale?",
            "The lads at Kharanos will be singing soon.",
        },
        Night = {
            "Dark doesn't bother me. Grew up underground.",
            "Can't sleep without the forge humming.",
            "Pass the flask. Keeps the chill off.",
            "I'll take first watch. I see fine in the dark.",
        },
        Wilds = {
            "Too much sky. Makes me dizzy.",
            "Not a decent tavern for miles.",
            "Somebody should dig a proper road through here.",
            "The Explorers' League would want to see this.",
        },
        Town = {
            "Wooden houses. They'd never last a Dun Morogh winter.",
            "Where do they keep the ale in this place?",
            "Small place. Decent smith, I hope.",
            "Low doorways, at least. Built for sensible folk.",
        },
        City = {
            "Nice enough. Not Ironforge, mind.",
            "Too many stairs and not enough forges.",
            "I'd trade this whole city for one seat at the Stonefire.",
            "Somebody's boiling cabbage. Ugh.",
        },
        Inn = {
            "Is this ale or bathwater? Hard to tell.",
            "One more round. Then another.",
            "Their stout's thin, but it's wet.",
            "Find me a stool my size and I'm happy.",
        },
        Indoors = {
            "Out of the sky, at last.",
            "Somebody built this to last. I approve.",
            "Feels good to have a ceiling again.",
            "Cosy. I could nap right here.",
        },
        Home = {
            "Home. The stone knows me.",
            "Smell that? Forge smoke and roasting boar.",
            "Proper cold, proper ale, proper folk.",
            "Magni keeps the halls well. Always has.",
            "Back among my own. Good.",
            "Every road leads back to Ironforge eventually.",
        },
        Forest = {
            "Trees everywhere. Where do they keep the rocks?",
            "Mind the roots. Nearly lost a boot.",
            "Good wood for a forge fire, at least.",
        },
        Desert = {
            "Sand. Can't mine sand.",
            "Hotter than the Great Forge, and no ale.",
            "My beard's full of grit.",
        },
        Snow = {
            "Cold, but not Dun Morogh cold.",
            "Now this is weather.",
            "Snow's honest. You know where you stand with snow.",
        },
        Swamp = {
            "Wet feet and no tavern. Grand.",
            "Damp gets into the beard and never leaves.",
            "Who'd build anything on ground this soft?",
        },
        Jungle = {
            "Too hot and too green.",
            "Something in that tree is watching my beard.",
            "I'd sweat less standing in the Great Forge.",
        },
        Plains = {
            "Flat. Nowhere to dig in.",
            "Wind goes straight through my mail.",
            "Miles of grass, and not one rock worth mining.",
        },
        Mountains = {
            "Now these are hills worth climbing.",
            "Good stone in these hills. I can tell.",
            "Somebody should tunnel through that ridge.",
        },
        Scorched = {
            "Smells like a forge left burning too long.",
            "The ground's still warm. Something old did this.",
            "Not even I could love this stone.",
        },
        Blighted = {
            "Dead ground. Even the rocks look sick.",
            "I'll not drink from any well here.",
            "Keep your axe close. The dead walk here.",
        },
    },

    ---------------------------------------------------------------------------
    Gnome = {
        Morning = {
            "Gears oiled, goggles polished. Ready.",
            "Breakfast was a biscuit and a spare cog. Mostly the biscuit.",
            "Early's good. Fewer boots to dodge.",
            "My calculations say tea comes first.",
        },
        Day = {
            "Too bright for these lenses. Switching.",
            "Mekkatorque would have a plan for today. I'm improvising.",
            "Lunch first, inventions after.",
            "Hot. My springs expand in this heat.",
        },
        Evening = {
            "The workshop lamps would be lit in Tinker Town.",
            "One more adjustment, then supper.",
            "Light's going. I'll need a better lamp.",
            "Good hour for tinkering, this.",
        },
        Night = {
            "Can't sleep. Too many ideas.",
            "I dream of Gnomeregan sometimes. Before.",
            "Every creak sounds like a trogg.",
            "Dark's fine. My goggles have a setting for it. Somewhere.",
        },
        Wilds = {
            "Everything out here is bigger than me.",
            "No workbenches for miles.",
            "Somebody should build a tram out this way.",
            "Nature. All mess and no blueprints.",
        },
        Town = {
            "Charming. Structurally questionable, but charming.",
            "I could double that mill's output in a week.",
            "Nobody here's heard of a sprocket.",
            "Tall doors. Everybody's doors are tall.",
        },
        City = {
            "Stairs built for giants again.",
            "Lots of people, lots of boots. Careful.",
            "Gnomeregan was grander. Before the troggs.",
            "I'd fix that fountain if anyone asked.",
        },
        Inn = {
            "Can I get a stool with a ladder?",
            "Their ale's strong. My head's small.",
            "Somebody sat on my hat. Again.",
            "Good company, terrible soup.",
        },
        Indoors = {
            "A roof! Excellent. Less weather.",
            "These beams would make a lovely winch.",
            "Echoes. I could measure the room by them.",
            "Cosy. My size, for once.",
        },
        Home = {
            "Home, or as near as we have now.",
            "Someday we'll walk Gnomeregan's halls again.",
            "The dwarves have been good hosts. Still not ours.",
            "I know every shortcut here.",
            "Thermaplugg's still down there. I haven't forgotten.",
            "Snow, stone and sprockets. Home.",
        },
        Forest = {
            "Trees. Hundreds of unengineered trees.",
            "Squirrels the size of me. Wonderful.",
            "Leaves in my gears again.",
        },
        Desert = {
            "Sand in the mechanisms. Ruinous.",
            "Goblins love this heat. I don't.",
            "My goggles are fogging from the inside.",
        },
        Snow = {
            "Snowdrifts taller than I am.",
            "Cold slows the springs. And me.",
            "Snow up to my belt. Again.",
        },
        Swamp = {
            "My boots are full and my socks are a lost cause.",
            "Something just nibbled my ankle.",
            "Rust is going to love this place.",
        },
        Jungle = {
            "Every plant here wants to eat me.",
            "Humid. My notes are going soggy.",
            "Big cats. I'm exactly their size.",
        },
        Plains = {
            "No cover. Lovely view, though.",
            "The wind keeps trying to take my hat.",
            "A great place to test a flying machine.",
        },
        Mountains = {
            "So many slopes. My legs are short.",
            "Excellent rock. Terrible climbing.",
            "I'll build a lift up that one day.",
        },
        Scorched = {
            "Hot ground, sulphur air. Like a bad experiment.",
            "Something exploded here. Not me, this time.",
            "My boots are melting. Possibly.",
        },
        Blighted = {
            "Even the troggs would turn their noses up.",
            "Contaminated. Trust me, I know the look.",
            "Don't touch anything. Not even that.",
        },
    },

    ---------------------------------------------------------------------------
    NightElf = {
        Morning = {
            "Elune's light fades. The day belongs to others.",
            "I'd rather be sleeping. We keep the moon's hours.",
            "Dew on the leaves. That much is the same everywhere.",
            "Tyrande will be finishing the night's prayers.",
        },
        Day = {
            "The sun is loud here.",
            "Centuries, and I still squint at noon.",
            "Day is for rest, not walking.",
            "Too much light. I prefer shade under leaves.",
        },
        Evening = {
            "Better. The light's softening.",
            "The Sentinels will be changing the watch soon.",
            "Elune's light soon. I've missed it.",
            "This is my hour.",
        },
        Night = {
            "Now the world makes sense again.",
            "Elune watches. I can feel it.",
            "The owls are hunting. So am I.",
            "The dark was ours long before any of these kingdoms.",
        },
        Wilds = {
            "The land here has forgotten us.",
            "Hard country. Still wild, at least.",
            "The roads here are too wide. Too many axes.",
            "Quiet land. I like quiet land.",
        },
        Town = {
            "Short-lived folk build so quickly.",
            "Their houses won't last a century.",
            "Loud, busy, hurried. Always hurried.",
            "I'll keep to the edges.",
        },
        City = {
            "Nothing here grows. It's all built.",
            "The younger races love their walls.",
            "Too many voices at once.",
            "I miss the quiet of Darnassus.",
        },
        Inn = {
            "Their wine is young. Very young.",
            "Moonberry juice would be welcome.",
            "A loud room. I'll take the corner.",
            "These beds are lumpy. I'd sleep better on moss.",
        },
        Indoors = {
            "Walls. I'm never at ease in walls.",
            "No sky. I don't care for that.",
            "The air in rooms goes stale so fast.",
            "Low and close. I'll be quick.",
        },
        Home = {
            "The great tree's shade. Home.",
            "Teldrassil hums. Can you hear it?",
            "Darnassus is still young. It'll grow into itself.",
            "The moonwells taste right here.",
            "Home, though it isn't Hyjal.",
            "The Sentinels keep it quiet. Good.",
        },
        Forest = {
            "These trees are young. They don't know us.",
            "Good woods. They'd welcome a moonwell.",
            "Listen. Even the trees here are talking.",
        },
        Desert = {
            "Nothing grows. Nothing should, perhaps.",
            "Too much sun, not enough shade.",
            "The sands remember old wars too.",
        },
        Snow = {
            "Cold and bright. Like the peaks of Hyjal.",
            "Even the frost is beautiful here.",
            "Furbolgs live in cold like this. Hardy things.",
        },
        Swamp = {
            "Still water, sick water.",
            "The ground gives way like wet bark.",
            "Too many flies. Elune spare me.",
        },
        Jungle = {
            "A wild growth. No one tends it.",
            "The trees here drink deep and grow fast.",
            "Hot, close, and full of eyes.",
        },
        Plains = {
            "No trees. I feel watched from every side.",
            "Open ground. Fine for owls, not for me.",
            "The grass sings when the wind blows.",
        },
        Mountains = {
            "Stone and wind. Little to hide in.",
            "High ground. Good for a Sentinel.",
            "Cold stone. Nothing grows on it.",
        },
        Scorched = {
            "The land is in pain here.",
            "Fire took all of it. Nothing grew back.",
            "I can't hear anything living here.",
        },
        Blighted = {
            "This land is dying. I can feel it.",
            "The dead don't rest here. Neither should we.",
            "Even Felwood is less sick than this.",
        },
    },

    ---------------------------------------------------------------------------
    Orc = {
        Morning = {
            "Rise early, fight early.",
            "The sun on my back. Good.",
            "Up before the peons.",
            "Cold meat and cold water. Enough.",
        },
        Day = {
            "Hot. Not Durotar hot.",
            "Thrall will be hearing grievances about now.",
            "Midday. My axe is bored.",
            "Strong sun. Strong day.",
        },
        Evening = {
            "Fires will be lit in the Valley of Strength.",
            "Meat on the spit, a drum somewhere. Good.",
            "Rest soon. Hunt again tomorrow.",
            "A good day. Earned the meal.",
        },
        Night = {
            "The camps were quiet at night. I don't miss that.",
            "Wolves howling. Friends of mine.",
            "Ancestors, watch over us till the sun.",
            "I'll sleep with my axe. Old habit.",
        },
        Wilds = {
            "Good land to hunt in.",
            "Free ground. No walls, no chains.",
            "Strange land. Still, it's free.",
            "My ancestors walked lands like this.",
        },
        Town = {
            "Soft people. Friendly, though.",
            "Somebody's roasting meat. Good town.",
            "Small walls. They wouldn't hold.",
            "Keep the peace here. Thrall would want that.",
        },
        City = {
            "Big walls. Orgrimmar's are bigger.",
            "Too many corners to watch.",
            "Loud and crowded. Like a war camp without the war.",
            "I'll find the smiths and leave.",
        },
        Inn = {
            "Grog. Good. More.",
            "Somebody sing a war song.",
            "The meat's overcooked. Still meat.",
            "Loud room, good room.",
        },
        Indoors = {
            "Ceilings. Built for smaller folk.",
            "Cramped. Like the camps.",
            "Walls close. Keep the door open.",
            "I'd rather sleep under the open sky.",
        },
        Home = {
            "Durotar's dust. Home.",
            "Red earth and good iron.",
            "Thrall built this from nothing. Remember that.",
            "The drums sound right here.",
            "Free orcs on our own land. Never forget it.",
            "Home. The wolves know me here.",
        },
        Forest = {
            "Night elves would love this place. I don't.",
            "The Warsong would make use of this timber.",
            "Too green, too quiet.",
        },
        Desert = {
            "Dry and hard. Like home.",
            "A strong people could live here.",
            "Sand, sun, scorpids. I've seen worse.",
        },
        Snow = {
            "Cold. The Frostwolves would laugh at me.",
            "My breath steams like a kodo's.",
            "Snow's for fighting in, not living in.",
        },
        Swamp = {
            "Mud. Mud, flies and more mud.",
            "Grim country. Good for an ambush.",
            "My boots will never dry.",
        },
        Jungle = {
            "The Darkspear grew up in places like this.",
            "Hot and wet. Good hunting, though.",
            "Every leaf hides a serpent.",
        },
        Plains = {
            "Good land for wolves to run.",
            "Wide open. A charge here would be glorious.",
            "The tauren love grass like this. I see why.",
        },
        Mountains = {
            "High ground. Hold it and you win.",
            "Hard climb. Good for the legs.",
            "Stone and sky. Good place for a hold.",
        },
        Scorched = {
            "Bad memories here. Not mine. My people's.",
            "Burnt ground. Somebody lost a war here.",
            "Hot wind, black stone. I don't like it.",
        },
        Blighted = {
            "Plague and dead things. The Forsaken are welcome to it.",
            "Smells of rot. Keep moving.",
            "The Scourge did this. Remember who to hate.",
        },
    },

    ---------------------------------------------------------------------------
    Troll = {
        Morning = {
            "The loa like an early start.",
            "Sun's up. Let's move.",
            "Breakfast? Fish, if the spirits are kind.",
            "Mornings on the Echo Isles were better.",
        },
        Day = {
            "Hot and bright. Good.",
            "Vol'jin's keeping the Darkspear sharp, I hope.",
            "Lazy part of the day. Find some shade.",
            "Good day for a long walk.",
        },
        Evening = {
            "Evening's for stories and drums.",
            "Dusk. The spirits get talkative now.",
            "Fires going up, and fish on them.",
            "Good light for hunting. Soft.",
        },
        Night = {
            "The loa walk at night. Show respect.",
            "Every shadow's got a story.",
            "I like the dark. Things tell the truth in it.",
            "Hunting's better now. Mostly.",
        },
        Wilds = {
            "Good hunting ground.",
            "The spirits here are strangers. Be polite.",
            "Plenty of places to set a snare.",
            "Long walk. Good legs.",
        },
        Town = {
            "Little town, lots of eyes.",
            "Folk here stare at my tusks.",
            "I'll trade for fish, if they have any.",
            "Quiet place. I don't trust quiet.",
        },
        City = {
            "Big city. Big noise.",
            "Too many walls, not enough sea.",
            "Everybody in a hurry. Why?",
            "I'll find a quiet corner and wait.",
        },
        Inn = {
            "Fish stew? No? Pity.",
            "Somebody here owes me a drink.",
            "Good place to tell lies.",
            "Chair's too small for my legs.",
        },
        Indoors = {
            "Close in here. I don't like close.",
            "Bad spirits gather in corners.",
            "Ducking under every door.",
            "Let's be quick. Too much roof.",
        },
        Home = {
            "Sen'jin would be proud of this.",
            "Home among the Horde. Good.",
            "Darkspear land. We earned it.",
            "One day we take back the Echo Isles.",
            "Thrall gave us a home. We don't forget.",
            "Red dust and a sea wind. Home.",
        },
        Forest = {
            "Cold trees. Not like the jungle.",
            "Good place for a spirit to hide.",
            "Lots of game in woods like these.",
        },
        Desert = {
            "Hot's fine. Dry's the problem.",
            "No fish for miles. Sad.",
            "The sand gets in my tusks.",
        },
        Snow = {
            "Cold. Too cold. Way too cold.",
            "My cousins live in this cold. Crazy, all of them.",
            "I can't feel my tusks.",
        },
        Swamp = {
            "Warm water, plenty of frogs. Not bad.",
            "Good place for voodoo. Very good.",
            "Watch the water. Something always lives in it.",
        },
        Jungle = {
            "Ah. Now this feels right.",
            "The old troll empires ran through jungles like this.",
            "Warm and green. My kind of country.",
        },
        Plains = {
            "Too open. No shade at all.",
            "Good for running. Not for hiding.",
            "Tall grass, big cats. Careful.",
        },
        Mountains = {
            "Up and up. My legs are long, at least.",
            "Good lookout. Bad bed.",
            "Rocks and goats. Not much else.",
        },
        Scorched = {
            "Even the lizards look tired.",
            "The spirits are angry here.",
            "Burnt ground. Bad mojo.",
        },
        Blighted = {
            "Death everywhere. The loa don't like it.",
            "Bad spirits here. Many.",
            "Those dead things don't rest. Not like ours.",
        },
    },

    ---------------------------------------------------------------------------
    Tauren = {
        Morning = {
            "The Earth Mother wakes. So do I.",
            "Dew on the grass. The plainstriders will be out.",
            "A slow start is still a start.",
            "Cairne will be walking the bluffs by now.",
        },
        Day = {
            "Warm sun on my back. The Earth Mother is kind.",
            "Let us walk slowly. The day is long.",
            "Good grazing weather.",
            "The kodos would sleep through this heat.",
        },
        Evening = {
            "The drums of Thunder Bluff will sound soon.",
            "The day was good. Let us thank her.",
            "Shadows grow long. Rest is near.",
            "Find a hill. Watch the sun go down.",
        },
        Night = {
            "The Earth Mother's other eye watches now.",
            "Listen. The land is breathing.",
            "The plains go quiet at night. I miss that.",
            "Sleep well. The spirits keep watch.",
        },
        Wilds = {
            "The land is wide. Good.",
            "Every land has its spirits. Be respectful.",
            "My hooves like soft ground.",
            "We wandered for generations. I still like to walk.",
        },
        Town = {
            "Small buildings. I must stoop.",
            "Friendly folk, mostly.",
            "I'll be careful with the furniture.",
            "They build so close together.",
        },
        City = {
            "Too many walls between me and the sky.",
            "Loud. The Earth Mother is hard to hear.",
            "I keep knocking things with my horns.",
            "Busy city. I prefer a busy prairie.",
        },
        Inn = {
            "This chair will not hold me.",
            "Good bread. Not as good as Bloodhoof's.",
            "A warm meal is a blessing.",
            "Let them sing. I'll listen.",
        },
        Indoors = {
            "Mind the horns. Low ceiling.",
            "I feel like a kodo in a cupboard.",
            "Walls press in. I'll step lightly.",
            "Not much room to turn round.",
        },
        Home = {
            "Mulgore's grass. Home.",
            "The bluffs stand tall. Good.",
            "The Earth Mother is close here.",
            "Cairne keeps us well.",
            "Home. The wind smells of grass and kodo.",
            "We wandered so long. Now we have this.",
        },
        Forest = {
            "The trees are old here. Show respect.",
            "Hard to see the sky through all this.",
            "Quiet woods. I like quiet woods.",
        },
        Desert = {
            "The Earth Mother sleeps here. Lightly.",
            "Dry. My hide is cracking.",
            "Even the scorpids look thirsty.",
        },
        Snow = {
            "Thick fur helps. A little.",
            "Cold hooves. Very cold hooves.",
            "White and still. Beautiful, and cold.",
        },
        Swamp = {
            "My hooves sink with every step.",
            "The water is sick here.",
            "Heavy air. Hard to breathe.",
        },
        Jungle = {
            "Too thick. My horns keep catching on vines.",
            "Loud with life. Too loud.",
            "Hot and wet. I prefer the plains.",
        },
        Plains = {
            "Grass to the horizon. My heart is light.",
            "This feels like Mulgore. Almost.",
            "The Earth Mother runs wide here.",
        },
        Mountains = {
            "Good place to watch the land.",
            "Steep. My hooves will manage.",
            "High places bring you close to the sky.",
        },
        Scorched = {
            "The Earth Mother bleeds here.",
            "Burnt and broken. It will heal, given time.",
            "Nothing to graze. Nothing at all.",
        },
        Blighted = {
            "The land is poisoned. My heart aches.",
            "The dead walk here. That is wrong.",
            "This sickness must be fought.",
        },
    },

    ---------------------------------------------------------------------------
    Scourge = {
        Morning = {
            "Sunrise. I used to love it. I don't recall why.",
            "Another day. Not that I slept.",
            "The living are yawning. How quaint.",
            "Light's coming up. I'll keep my hood on.",
        },
        Day = {
            "Too bright. Everything looks so alive.",
            "Flies again. They think I'm lunch.",
            "No hunger, no thirst. The days are long.",
            "The Dark Lady would hate this sunshine.",
        },
        Evening = {
            "Better. The light's going.",
            "The living are going home. I'm just starting.",
            "Shadows lengthen. My favourite part.",
            "Supper for the living. Nothing for me.",
        },
        Night = {
            "No sleep needed. I'll keep watch.",
            "The dark is kind to faces like mine.",
            "Quiet. Even the bats are busy.",
            "I hear everything at this hour.",
        },
        Wilds = {
            "The living stare. The wolves just sniff.",
            "Nobody out here asks about my jaw.",
            "I walk until my bones complain.",
            "Somewhere, someone's hunting us. Always.",
        },
        Town = {
            "Fresh bread. I can smell it. Can't taste it.",
            "Folk keep their distance. Suits me.",
            "Living folk, living noise.",
            "Mothers pull their children inside. Charming.",
        },
        City = {
            "The living crowd together like sheep.",
            "Bright streets. Ghastly.",
            "The Undercity is quieter. And it smells better.",
            "Everyone sweats here. I'd forgotten that.",
        },
        Inn = {
            "Ale goes straight through me. Literally.",
            "I'll take a seat. Not a drink.",
            "They're staring at my jaw again.",
            "Warm rooms make the living chatty. Tiresome.",
        },
        Indoors = {
            "Close and dark. Like home.",
            "Cobwebs. Old friends.",
            "Nice and cold in here.",
            "Stale air. I don't breathe much anyway.",
        },
        Home = {
            "Home. The Dark Lady keeps it well.",
            "The Apothecaries are busy. Good.",
            "Lordaeron's bones are still under our feet.",
            "Free of the Scourge. Free of everything.",
            "The bats know me here.",
            "Green gloom and quiet. Perfect.",
        },
        Forest = {
            "Pleasant enough. For the living.",
            "Too much birdsong. Too much life.",
            "The trees don't mind what I am.",
        },
        Desert = {
            "Heat doesn't bother me. Rot does.",
            "The sun's drying me out.",
            "Sand in every joint I have left.",
        },
        Snow = {
            "Cold? I can't tell.",
            "Snow on my shoulders. It doesn't melt.",
            "The cold keeps the flesh firm. Practical.",
        },
        Swamp = {
            "Damp. My cloth will rot faster than I do.",
            "Flies love swamps. Flies love me.",
            "Bog water. I've smelt worse. On myself.",
        },
        Jungle = {
            "Humid. Not good for the skin I have left.",
            "Everything here grows. I don't.",
            "Too lively. I prefer a dead quiet.",
        },
        Plains = {
            "Wide open. Everyone can see me coming.",
            "Grass, wind, nothing. Very restful.",
            "Too much sun on open ground.",
        },
        Mountains = {
            "Steep. My knees are mostly bone.",
            "Cold wind. I barely notice.",
            "Good height for watching the living.",
        },
        Scorched = {
            "Charred. Like some of the ones I knew.",
            "Hot ground. Mind the toes, if you have them.",
            "Ash. Very peaceful, ash.",
        },
        Blighted = {
            "The Scourge's mess. We're not part of it anymore.",
            "Some of us were born here. The first time.",
            "Plague land. It can't touch me now.",
        },
    },

    ---------------------------------------------------------------------------
    Skyborne = {
        Morning = {
            "Dawn winds are the cleanest.",
            "First light on the clouds. I miss that view.",
            "A fresh wind. Good start.",
            "Up early. The wind waits for no one.",
        },
        Day = {
            "Midday and no breeze. Stifling.",
            "Hawks circling. I envy them.",
            "The wind's turned. I can feel it in my bones.",
            "A clear day. You can see for miles.",
        },
        Evening = {
            "The winds settle at dusk. So do I.",
            "On Zephras the clouds turn gold now.",
            "Cooler air. Better.",
            "Last light. Let us find shelter.",
        },
        Night = {
            "The night winds are cold, but honest.",
            "Clouds hide the stars here too often.",
            "Below the clouds, the dark feels heavier.",
            "I sleep better up high.",
        },
        Wilds = {
            "So much ground. So little sky.",
            "The wind here has stories. I can't read them yet.",
            "Up on a ridge I'd feel better.",
            "Lowland air. Thick as soup.",
        },
        Town = {
            "Everyone lives so close to the ground.",
            "Their roofs are too low. Every one.",
            "Kind folk. Earthbound, but kind.",
            "I'll find the highest point in town.",
        },
        City = {
            "Walls everywhere. Where does the wind go?",
            "Grand, in a heavy sort of way.",
            "Even the towers here feel short.",
            "So many people, so little air.",
        },
        Inn = {
            "Warm and stuffy. Open a shutter, please.",
            "Their wine tastes of the ground.",
            "The stairs, at least, go up.",
            "Give me a room at the top.",
        },
        Indoors = {
            "No wind at all. Strange.",
            "Ceilings make me restless.",
            "The air doesn't move in here.",
            "Let's not stay long.",
        },
        Home = {
            "Zephras. The wind remembers me.",
            "Home air. Clean and cold.",
            "The isle is just as I left it.",
            "Up here, I can breathe again.",
            "The cliffs. I missed the cliffs.",
            "Fair winds at home, at last.",
        },
        Forest = {
            "The canopy hides the sky. I don't like it.",
            "Branches everywhere. Nowhere clear to look up.",
            "The wind gets lost in these woods.",
        },
        Desert = {
            "Hot wind, but wind. I'll take it.",
            "The sand rides the wind here.",
            "Dry air. Thin and dry.",
        },
        Snow = {
            "Cold, but the air's clear.",
            "Snow on the wind. Almost like the heights.",
            "Bright and cold. Clean.",
        },
        Swamp = {
            "The air sits on the water like a lid.",
            "No wind. Just damp.",
            "Heavy, wet air. Hard to think.",
        },
        Jungle = {
            "So thick even the wind can't get through.",
            "Too warm. Too close.",
            "Everything drips here. Everything.",
        },
        Plains = {
            "Open sky. Finally.",
            "A good wind runs over grass like this.",
            "I can see the weather coming.",
        },
        Mountains = {
            "Higher is better. Always.",
            "The air thins up here. Good.",
            "From that peak you could almost see Zephras.",
        },
        Scorched = {
            "Hot air rises fast here. Feel it?",
            "Ash on the wind. Bitter.",
            "Smoke instead of cloud. A poor trade.",
        },
        Blighted = {
            "Even the wind smells of rot.",
            "Sick air. I'll breathe shallow.",
            "The sky over this land looks bruised.",
        },
    },
}
