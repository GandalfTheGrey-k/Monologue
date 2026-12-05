--[[
    Monologue Data Module: Taunts for the other faction, and race nicknames
    PURE DATA TABLE.

    How mean your character is to the other faction is chosen per character on My Voice >
    Enemy Faction (also /mono taunts): Off (default), Civil, Rough or Savage. Taunts are said
    when you target an enemy player you have no grudge with yet, and now and then when you
    open a fight with one. Grudge tiers (Vendetta, Nemesis...) keep their own lines.

    Pools, by level:
      [Level].Horde / .Alliance   said to any enemy player of that faction
      [Level].<raceFile>          said only to that race (Orc, Troll, Tauren, Scourge, Human,
                                  Dwarf, Gnome, NightElf, Skyborne)
    A Savage pool is the faction lines plus the race's own lines.

    Tokens (Savage): {nick} / {nicks} become the target race's nickname, one or many
    ("grass muncher" / "grass munchers"); {Nick} / {Nicks} are the same with a capital letter.
    {target} is the enemy's name, as everywhere else.

    Nicknames: also used by the translator when "Race nicknames" is on (My Voice, or
    /mono nicknames), so "the orcs are coming" becomes "the green skins are coming".
      faction   whose race it is (nil: the race can join either side)
      words     what the translator swaps: "one" (singular), "many" (plural) or "either"
                (same word for both, like tauren: singular after "a", "one", "this"... or
                before a class name, plural otherwise)

    Write lines in plain English; the race accent is added on top. Keep them calm and
    specific, like every other pool (docs/VOICE_GUIDE.md): no more than a third ending in "!".
--]]

local T = {}
MonologueEngine.Data.Taunts = T

T.Nicknames = {
    Tauren = { faction = "Horde", one = "grass muncher", many = "grass munchers",
        words = { tauren = "either", taurens = "many" } },
    Scourge = { faction = "Horde", one = "bone back", many = "bone backs",
        words = { undead = "either", forsaken = "either" } },
    Orc = { faction = "Horde", one = "green skin", many = "green skins",
        words = { orc = "one", orcs = "many" } },
    Troll = { faction = "Horde", one = "tusk sucker", many = "tusk suckers",
        words = { troll = "one", trolls = "many" } },
    NightElf = { faction = "Alliance", one = "pointy", many = "pointies",
        words = { ["night elf"] = "one", ["night elves"] = "many", elf = "one", elves = "many",
            kaldorei = "either" } },
    Human = { faction = "Alliance", one = "pinkskin", many = "pinkskins",
        words = { human = "one", humans = "many" } },
    Dwarf = { faction = "Alliance", one = "stumpy", many = "stumpies",
        words = { dwarf = "one", dwarves = "many", dwarfs = "many" } },
    Gnome = { faction = "Alliance", one = "ankle biter", many = "ankle biters",
        words = { gnome = "one", gnomes = "many" } },
    Skyborne = { one = "feather duster", many = "feather dusters",
        words = { skyborne = "either" } },
}

---------------------------------------------------------------------------
-- Civil: an honest rivalry. No insults.
---------------------------------------------------------------------------
T.Civil = {
    Horde = {
        "Nothing personal, Horde. You're just on the wrong side of the line.",
        "Fair fight, then.",
        "Long way from Orgrimmar, aren't you?",
        "I'd share a fire with you some other night. Not this one.",
        "Raise your guard. I'll wait.",
        "Let's keep it clean.",
        "One of us walks back from the graveyard. Let's find out who.",
        "The war didn't ask either of us.",
        "Steady. You can have the first swing.",
        "Your banner, my banner. That's all this is.",
        "Fight well, {target}.",
        "For the Alliance, and no hard feelings!",
    },
    Alliance = {
        "Nothing personal. Your king sent you, my Warchief sent me.",
        "Fight well. I'd want the same.",
        "Long way from Stormwind, aren't you?",
        "Strength and honor. Then we fight.",
        "Lift your shield. I won't strike an open guard.",
        "Our fathers fought. Now it's us.",
        "No hard words. Just steel.",
        "One of us walks to the spirit healer. Let's see who.",
        "You came a long way to bleed here.",
        "Show me what your trainers taught you, {target}.",
        "Easy. We do this properly.",
        "For the Horde, and no hard feelings!",
    },
}

---------------------------------------------------------------------------
-- Rough: real trash talk, but no names for the race.
---------------------------------------------------------------------------
T.Rough = {
    Horde = {
        "Back to Durotar. Take the dust with you.",
        "Smells like the Barrens over here.",
        "Go home, Horde. Nobody invited you.",
        "Your Warchief can collect you at the graveyard.",
        "I've seen kobolds with better footwork.",
        "Run back to the Crossroads, {target}.",
        "Another Horde tourist. Wonderful.",
        "Ugly and slow. Pick one, at least.",
        "Your wolf smells better than you do. Barely.",
        "Not in our hills.",
        "Stay down this time!",
        "Keep walking. Ashenvale isn't yours.",
    },
    Alliance = {
        "Back behind your walls.",
        "Run home to your boy-king.",
        "Smells like perfume and fear.",
        "Shiny armor. Soft inside.",
        "Another Alliance tourist. Wonderful.",
        "Nobody wants you in the Barrens.",
        "You fight like a Stormwind guard. Badly.",
        "Run back to Southshore, {target}.",
        "Too pretty to bleed? We'll see.",
        "Your paladins can't save you out here.",
        "Stay down this time!",
        "Keep walking. This road is ours.",
    },
    Orc = {
        "All tusk, no sense.",
        "Thrall let you out on your own?",
        "Go shout at a rock. It'll listen.",
        "Less roaring, more thinking.",
        "Big shoulders, small plans.",
        "Go sharpen your temper elsewhere.",
        "Green and grumpy.",
        "Try using your head. Not as a hammer.",
    },
    Troll = {
        "Back to the Echo Isles. The crabs miss you.",
        "Stand up straight. You're embarrassing yourself.",
        "Your voodoo doesn't scare me.",
        "Brush your tusks.",
        "Fight, don't prance.",
        "Your loa must be embarrassed.",
        "Hunch any lower and you'll trip.",
        "Go bother a crab.",
    },
    Tauren = {
        "Big target. Hard to miss.",
        "Mind the hooves. I just had these boots done.",
        "Big and slow. My favorite kind.",
        "Mind where you put your hooves.",
        "A barn door would be harder to hit.",
        "Chew your cud elsewhere.",
        "Slow as a plains turtle.",
        "Big, but not scary.",
    },
    Scourge = {
        "You smell like the Undercity sewers.",
        "Something just fell off you.",
        "Did Sylvanas send you, or did you wander off?",
        "Your arm's on backwards. Again.",
        "Even the flies are leaving.",
        "Go and fall apart quietly.",
        "Back in the grave with you.",
        "Creaky bones and a bad attitude.",
    },
    Human = {
        "Short life, short temper.",
        "Back to farming. Westfall needs you.",
        "Did the guards let you out alone?",
        "Run home to Stormwind.",
        "Your armour's shinier than your skill.",
        "Humans. Always in a rush.",
        "You'll be grey before you're good.",
        "Go milk a cow.",
    },
    Dwarf = {
        "Sober up and try again.",
        "Your beard's doing more work than you are.",
        "Stand on a rock so I can see you.",
        "Your legs aren't long enough for this.",
        "Go back to your ale.",
        "Your beard does all the thinking.",
        "Stop shouting at me from down there.",
        "Mind the beard doesn't trip you.",
    },
    Gnome = {
        "Wait, where'd it go? Oh. Down there.",
        "Go fix Gnomeregan.",
        "A wind-up toy with a temper.",
        "I almost stepped on you.",
        "Your hat's taller than you.",
        "Go build something useful.",
        "Too small to bother with.",
        "Go wind yourself up somewhere else.",
    },
    NightElf = {
        "Back to your tree.",
        "Ten thousand years and that's your best?",
        "Purple and proud of it, are we?",
        "Ten thousand years of practice and you still swing like that?",
        "Go and sulk in a moonwell.",
        "Purple doesn't hide you, you know.",
        "Stay up in your tree.",
        "So old, so slow.",
    },
    Skyborne = {
        "Fly back to your island.",
        "Keep your feathers out of my face.",
        "Long fall from up there.",
        "All fluff, no fight.",
        "Mind the ground. It's hard.",
        "Your feathers are moulting.",
        "Go and find a cloud to sit on.",
        "Go roost somewhere else.",
    },
}

---------------------------------------------------------------------------
-- Savage: the race nicknames, said to their face.
---------------------------------------------------------------------------
T.Savage = {
    Horde = {
        "Back to your hole, {nick}.",
        "Another {nick}. They never stop coming.",
        "Hold still, {nick}. This won't take long.",
        "Every {nick} I put down is one less for the guards.",
        "Go crying to Orgrimmar, {nick}.",
        "Look at this {nick}. Thinks it's a soldier.",
        "Run, {nick}. I like it when they run!",
        "Filthy {nick}.",
        "{Nick}. Figures.",
        "They breed you {nicks} ugly and slow, don't they?",
        "Tell the other {nicks} where you fell.",
        "I'll hang your hide in Southshore, {nick}.",
    },
    Alliance = {
        "Back to your walls, {nick}.",
        "Another {nick}. They never learn.",
        "Kneel, {nick}. It's quicker.",
        "Every {nick} I drop is a gift to the Warchief.",
        "Go crying to Stormwind, {nick}.",
        "Look at this {nick}. Dressed for a parade.",
        "Run, {nick}. I like it when they run!",
        "Soft little {nick}.",
        "{Nick}. Figures.",
        "You {nicks} never learned to hold a line.",
        "Tell the other {nicks} where you fell.",
        "I'll wear your helm home, {nick}.",
    },
    Tauren = {
        "Put the cud down, grass muncher.",
        "Go back to Mulgore and chew something.",
        "Thunder Bluff's short one grass muncher tonight.",
        "Big grass muncher. Bigger hide for my wall.",
        "You've got grass in your teeth, muncher.",
        "Moo all you like. You're still going down.",
        "All that size and nothing to show for it.",
        "Go chew your grass elsewhere.",
    },
    Scourge = {
        "Stand up straight, bone back. Oh, right. You can't.",
        "Back in the box, bone back.",
        "Tirisfal wants its corpse back.",
        "Your jaw's hanging off, bone back.",
        "I've seen better posture on a ghoul.",
        "One good swing and you're kindling, bone back.",
        "Something's dropped off you. An arm, I think.",
        "The Dark Lady won't miss one more corpse.",
    },
    Orc = {
        "Back to the camps, green skin.",
        "Durotar dust and a bad attitude. Typical green skin.",
        "Your Warchief has plenty of green skins to waste.",
        "Grunt for me, green skin.",
        "Lordaeron kept your kind in pens. Should've kept you.",
        "Let's see if you bleed green too.",
        "Big tusks, small brain.",
        "Shout all you like. Still losing.",
    },
    Troll = {
        "Back to the Echo Isles, tusk sucker.",
        "Stop slouching, tusk sucker.",
        "Your loa can't hear you from here, tusk sucker.",
        "Another tusk sucker out of the jungle.",
        "Mind the tusks. You'll have your own eye out.",
        "Sen'jin must be empty if they sent you.",
        "Stop hunching. It won't help you.",
        "The jungle sent its worst.",
    },
    Human = {
        "Back to Elwynn, pinkskin.",
        "Soft hands. A pinkskin through and through.",
        "Pinkskins bleed easy.",
        "Your boy-king will need another pinkskin by morning.",
        "Westfall's full of pinkskins who thought they were tough.",
        "Did the guards let you out alone, pinkskin?",
        "Run home to your king.",
        "Short life. Shorter today.",
    },
    Dwarf = {
        "Stand on a crate, stumpy. I can't see you.",
        "Back to your tunnels, stumpy.",
        "All beard and no legs.",
        "Ironforge sends its stumpies out drunk, I see.",
        "Hop up, stumpy. I'll wait.",
        "Your beard's taller than you, stumpy.",
        "Too drunk to stand? Or too short?",
        "I'll trim that beard for you.",
    },
    Gnome = {
        "Get off my boot, ankle biter.",
        "Gnomeregan's lost, ankle biter. So are you.",
        "I nearly stepped on you, ankle biter.",
        "An ankle biter with a wand. Adorable.",
        "Back to your toys, ankle biter.",
        "Speak up, ankle biter. I can't hear you from up here.",
        "Mind you don't get lost in the grass.",
        "Wind yourself up and try again.",
    },
    NightElf = {
        "Back to your tree, pointy.",
        "Those ears make a fine target, pointy.",
        "Teldrassil's a long swim, pointy.",
        "Ten thousand years and still losing, pointy.",
        "Pointy ears, soft bones.",
        "Go hug a tree, pointy.",
        "Elune's not watching today, pointy.",
        "Run back to the moonwell.",
    },
    Skyborne = {
        "Fly home, feather duster.",
        "Clip those wings, feather duster.",
        "Zephras Isle can keep its feather dusters.",
        "Pluck one and the rest fly off.",
        "Land, feather duster. Let's see you fight on the ground.",
        "Feathers everywhere. Hold still.",
        "Hope you land softly.",
        "All feathers, no fight.",
    },
}

---------------------------------------------------------------------------
-- Friendly ribbing: the Taunt button, keybind or /mono taunt with a player of your own side
-- (or your duel opponent) targeted. Good-natured, never cruel: the kind of thing you say to a
-- friend across the campfire. Any + the target's race + the target's class.
-- Comeback: said by a Monologue user who was just ribbed (on their next key press).
---------------------------------------------------------------------------

T.Friendly = {
    Any = {
        "You fight like you're still reading the manual.",
        "I've seen scarier things in my porridge.",
        "Nice armour. Did it come free with a drink?",
        "If you're the cavalry, we're in trouble.",
        "You look like you've lost a fight with a hedge.",
        "Stand up straight. You're embarrassing the rest of us.",
        "Remind me, what is it you actually do in a fight?",
        "I'd tell you to watch my back, but I've seen your aim.",
        "Brave words from someone who ran from a kobold.",
        "You've got the look of somebody who's lost again.",
        "I've met bears with better manners.",
        "If I wanted advice, I'd ask a murloc.",
    },
    Races = {
        Human = {
            "Humans. Always in a hurry, never on time.",
            "Is that a moustache, or did something crawl onto your lip?",
            "Another farm boy who thinks he's a knight.",
            "Stormwind's finest. Heaven help us.",
            "You lot build a castle, then argue about who owns it.",
            "Don't worry, the guards will rescue you. Eventually.",
        },
        Dwarf = {
            "Can you see over the counter, or should I order for you?",
            "Is that a beard, or did a badger fall asleep on your face?",
            "Mind your head. Oh, wait. You'll never need to.",
            "Do you sleep in that armour, or just the ale?",
            "Shorter than I remembered. Louder, too.",
            "Have you ever finished a sentence without mentioning ale?",
        },
        Gnome = {
            "I nearly stepped on you. Again.",
            "Does that contraption do anything, or just make noise?",
            "Speak up, I can't hear you from up here.",
            "Did you build that hat, or did it build you?",
            "Is it true your city is still glowing?",
            "Careful, little one. Somebody might mistake you for a footstool.",
        },
        NightElf = {
            "Ten thousand years old and still can't find the inn.",
            "Do you ever stop glowing, or is that a condition?",
            "Can those ears hear Ironforge from here?",
            "You walk like you're above it all. Literally, in your case.",
            "Hug a tree for me. I know you were going to anyway.",
            "Purple suits you. Everything's purple on you, though.",
        },
        Orc = {
            "Is that your thinking face or your angry face? I can't tell.",
            "Do you ever talk without shouting?",
            "Lok'tar yourself. Then sit down.",
            "You've got a tusk out of place. Never mind, it's all of them.",
            "Strong arms, slow feet. Classic.",
            "I've heard boars with better table manners.",
        },
        Scourge = {
            "You've got something on your face. Oh, that's your face.",
            "Is that your arm, or did you borrow one?",
            "You smell like a cellar that's given up.",
            "Don't laugh too hard, your jaw might fall off.",
            "Pale and bony. Have you tried eating something?",
            "You're looking lively. For a corpse.",
        },
        Tauren = {
            "Mind the doorframe. All of them.",
            "Do you graze, or is that rude to ask?",
            "Every time you sit down, the floor files a complaint.",
            "Big as a barn and twice as gentle. It's unsettling.",
            "I've seen you eat. The grass was afraid.",
            "Careful with the bells. Somebody might think it's supper time.",
        },
        Troll = {
            "Stand up straight, you look like a question mark.",
            "Those tusks need a trim.",
            "Is that hair, or a bird's nest with ambitions?",
            "You regenerate. Why do you always look so tired?",
            "Long arms, long legs, short patience.",
            "Do you ever stop slouching?",
        },
        Skyborne = {
            "Up in the clouds again, are we?",
            "Come down to visit the rest of us?",
            "Nice wings. Shame about the landing.",
            "Do you look down on everyone, or just me?",
            "Back to earth, feather-brain.",
            "Did the wind blow you in, or did you mean to come?",
        },
    },
    Classes = {
        WARRIOR = { "Hit it harder. That's your whole plan, isn't it?", "All muscle, no map.", "Another warrior. Who's going to do the thinking?", "You've got the subtlety of a falling anvil." },
        PALADIN = { "Do you ever stop shining?", "The Light called. It wants a break from you.", "Bubble up and run, is it?", "Holy, shiny and slightly smug." },
        HUNTER = { "Your pet does all the work, doesn't it?", "Need more arrows, or more aim?", "I've seen your pet's manners. They're better than yours.", "Shoot first, think never." },
        ROGUE = { "Stand where I can see you. Please.", "Count my coins. Go on, I'll wait.", "Lurking again? We can all see you.", "Do you own a single thing you paid for?" },
        PRIEST = { "Heal me. Oh, you'd rather pray? Fine.", "You're the reason I keep dying, you know.", "Do you ever get your robes dirty?", "Forgive me for this one." },
        SHAMAN = { "Talk to rocks much?", "Put the totems away, nobody's impressed.", "The spirits must be bored by now.", "Rain dance again? It never works." },
        MAGE = { "Conjure me a drink. Water again? Thrilling.", "Read a lot of books, do we?", "One stiff breeze and you're done for.", "Nice robe. Very floaty." },
        WARLOCK = { "Your imp has better manners than you.", "Smells like sulphur over here.", "Who did you sell your soul to, and was it worth it?", "Dark and broody. How original." },
        DRUID = { "Pick a shape and stick to it.", "Are you a bear today, or a tree?", "Did you just moo at me?", "You've got leaves in your hair. Again." },
    },
    Comeback = {
        "Big words. Let's see the big deeds.",
        "I've been insulted by better.",
        "Funny. Did you practise that in the mirror?",
        "Said the one who got lost on the way to the inn.",
        "Keep talking. I'm writing it all down.",
        "Cheeky. You'll pay for that one.",
        "And yet I'm still the one carrying you.",
        "I'd laugh, but I've heard that one before.",
        "Careful. I know where you sleep.",
        "Was that meant to sting?",
    },
}

---------------------------------------------------------------------------
-- Friendly ribbing, continued: more of everything, and context.
--   Context[key]   picked most of the time when it fits (see FriendlyContexts in the core):
--                  Friend, Cool (a race you've set a cool stance toward), Duel, Party, Guild,
--                  Unguilded, Higher / Lower (5+ levels), SameLevel, MaxLevel, Fresh (under 10),
--                  SameRace, SameClass, Dead, Hurt, AFK, Drunk (you are), Dungeon, City, Inn,
--                  Night, Companion (yours, from My Voice)
--   Pairs["Mine>Theirs"]  your race ribbing theirs
--   ComebackRaces[race]   a comeback aimed at the race of whoever ribbed you
---------------------------------------------------------------------------

do
    local F = T.Friendly
    local function more(list, lines) for _, line in ipairs(lines) do list[#list + 1] = line end end

    more(F.Any, {
        "Is that a battle stance or are you just stiff?",
        "You've got the swagger. Now get the skill.",
        "Every group needs a lucky charm. You're ours, apparently.",
        "I've seen you fight. I've seen scarecrows fight better.",
        "Did you dress in the dark, or is that on purpose?",
        "Don't take this the wrong way, but you're terrible.",
        "You talk a big game for someone who died to a boar.",
        "If confidence killed things, you'd be a legend.",
        "I'm not saying you're slow. I'm saying I had time for lunch.",
        "How do you always find the one puddle on the road?",
        "Your map's upside down. Again.",
        "You're the reason they put signs on everything.",
    })
    more(F.Races.Human, { "Every human I meet says they're a knight's cousin.", "Do you ever stop talking about Stormwind?", "Human. Brave, loud, and lost.", "You lot would start a kingdom on a sandbar." })
    more(F.Races.Dwarf, { "Do you trip over your beard much?", "How many pints until you're tall enough to ride?", "That axe is bigger than you are.", "You'd fight a mountain for looking at you funny." })
    more(F.Races.Gnome, { "Stand on a crate, I can't see your face.", "Did something explode near you, or is the hair natural?", "Big brain, tiny boots.", "You'd build a machine to tie your shoelaces." })
    more(F.Races.NightElf, { "Is it true you sleep in trees?", "How old are you really? Don't answer, I'll feel young.", "Do you ever come out in daylight, or does it hurt?", "Every elf I meet sighs like the world disappointed them." })
    more(F.Races.Orc, { "Indoor voice, please.", "You've got the gentle touch of a battering ram.", "Every problem looks like a skull to you, doesn't it?", "Can you read, or do you just stare at the pictures?" })
    more(F.Races.Scourge, { "Hold still, your ear's coming loose.", "Do you ever get cold, or is that not a thing anymore?", "You look like you slept in a crypt. Oh, you did.", "Smile. Carefully." })
    more(F.Races.Tauren, { "Do you need two chairs, or should I bring a bench?", "You're the only one here who can carry the whole camp.", "Gentle giant, they say. Mind my foot, giant.", "I've seen smaller houses than you." })
    more(F.Races.Troll, { "Your hair's taller than my mother.", "Hunched over like you're looking for coins.", "You'd sell me a voodoo doll of myself if I let you.", "Do trolls ever sit up straight?" })
    more(F.Races.Skyborne, { "Wipe your feet. You've brought the sky in with you.", "Ever tried walking somewhere? Feet. Legs. It's easy.", "Your head's always in the clouds. Literally.", "Do you molt?" })
    more(F.Classes.WARRIOR, { "Do you ever use a plan, or just a bigger sword?", "Shouting at it isn't a strategy.", "You charge in like the walls owe you money.", "Armour on, brain off." })
    more(F.Classes.PALADIN, { "You glow every time you heal yourself. It's smug.", "Hammer, bubble, sermon. Every fight.", "Is that holy light, or are you just shiny?", "You'd bless a sandwich if I let you." })
    more(F.Classes.HUNTER, { "Feed your pet. It's looking at me.", "You've got more ammo than sense.", "How many times has your pet saved you today?", "Ever hit anything you were aiming at?" })
    more(F.Classes.ROGUE, { "Gave my pockets back yet?", "You're so sneaky nobody invites you anywhere.", "Do you ever walk in through a door?", "I can smell the poison from here." })
    more(F.Classes.PRIEST, { "Bless me, I'm about to do something stupid.", "Do you heal everyone, or just the ones you like?", "Robes, candles and judgement. Lovely.", "Pray I don't need you. Because you'll be late." })
    more(F.Classes.SHAMAN, { "Did your totem just wink at me?", "You smell like a thunderstorm.", "Do the elements ever tell you to stop talking?", "Wind, fire, water, and you. Weakest link's obvious." })
    more(F.Classes.MAGE, { "Is the robe enchanted, or just ugly?", "You could freeze an enemy, but not a conversation.", "Do you blink out of every argument?", "Portal me somewhere quiet. Without you." })
    more(F.Classes.WARLOCK, { "Your demon is the only one who likes you.", "Do you ever do anything without a pact?", "That green fire's not healthy.", "Stop curing your own curses, it's confusing." })
    more(F.Classes.DRUID, { "Moonkin form. The worst idea anyone ever had.", "Have you ever been a cat that wasn't sulking?", "Trees don't talk back. Is that why you like them?", "You eat leaves, don't you? Admit it." })
    more(F.Comeback, {
        "Oh, that's rich, coming from you.",
        "Hilarious. Truly. I'm laughing on the inside.",
        "Look who found their tongue.",
        "Remember that when I'm saving your hide later.",
        "Is that the best one you had? Really?",
        "I'll put that one in the book. Under 'feeble'.",
        "Bold words. Let's see you back them up.",
        "You wound me. Not really.",
        "I'd answer, but I don't want to make you cry.",
        "Keep practising. You'll get there.",
    })

    F.Context = {
        Friend = {
            "You're lucky I like you. Barely.",
            "My oldest friend, and still the worst fighter I know.",
            "I'd die for you. I'd rather not, though, so stop pulling everything.",
            "Of all the friends I could have had. You.",
            "We've been through a lot. Mostly your fault.",
            "Never change. Actually, change a little.",
        },
        Cool = {
            "Don't take this personally. Actually, do.",
            "You lot and I will never see eye to eye.",
            "I suppose we're on the same side. Lucky me.",
            "I'll fight beside you. I won't enjoy it.",
            "Keep your distance and we'll get along fine.",
            "Smile all you want. I'm still watching you.",
        },
        Duel = {
            "Ready to lose in front of everyone?",
            "I'll go easy on you. That was a lie.",
            "Loser buys the next round.",
            "Count of three, then you fall over.",
            "Say goodbye to your dignity.",
            "Try not to cry when it's over.",
        },
        Party = {
            "Whose idea was it to invite you?",
            "Stay behind me. Way behind me.",
            "If we wipe, I'm blaming you.",
            "Don't touch anything. Don't pull anything. Don't do anything.",
            "Every group has one. You're ours.",
            "Follow the leader. That means not you.",
        },
        Guild = {
            "And they let you in the guild?",
            "Somebody check the guild charter. There must be a rule about you.",
            "You're why the guild bank's always empty.",
            "Guild tabard looks better on anyone else.",
            "We should have voted on you.",
            "Guild meeting's about you, by the way.",
        },
        Unguilded = {
            "No guild? I can see why.",
            "Even the Defias wouldn't take you, would they?",
            "No tabard. No friends. No surprise.",
            "Want me to find you a guild? A small one. Very small.",
            "Still no guild? They must have heard about you.",
            "Freelancer. That's the polite word.",
        },
        Higher = {
            "All those levels and still no sense.",
            "Show-off. You don't need to be that strong.",
            "You're only ahead because you don't sleep.",
            "Big hero now, are we? Still can't cook.",
            "I'll catch up. Then you're in trouble.",
            "Did you skip a few meals to get that far ahead?",
        },
        Lower = {
            "Run along, little one. The grown-ups are talking.",
            "Do your parents know you're out this far?",
            "Cute. You'll be dangerous one day. Not today.",
            "Mind the wolves. They're bigger than you.",
            "Keep up, small fry.",
            "I remember being that weak. Fun times.",
        },
        SameLevel = {
            "Same level and I'm still better.",
            "Neck and neck. My neck's prettier.",
            "We started together. Only one of us got good.",
            "Same level, different talent.",
            "Race you to the next level. I'll even give you a head start.",
            "Equals on paper. Only on paper.",
        },
        MaxLevel = {
            "Top of the world, and still dying to falling.",
            "Nothing left to learn. You certainly stopped trying.",
            "All that power. Spent on fishing.",
            "Sixty, and still asks for directions.",
            "Legendary. Legendarily annoying.",
            "You've seen everything. Seen a bath lately?",
        },
        Fresh = {
            "Brand new, aren't you? It shows.",
            "Fresh off the boat. Smells like it too.",
            "Don't fight anything bigger than a rabbit.",
            "Welcome. Lower your expectations.",
            "You still think boars are scary, don't you?",
            "Ah, the starting gear. Classic look.",
        },
        SameRace = {
            "You give the rest of us a bad name.",
            "Our ancestors would weep.",
            "Same blood, and I still don't claim you.",
            "If anyone asks, we're not related.",
            "You're why our people get jokes made about them.",
            "One of ours. Unfortunately.",
        },
        SameClass = {
            "Same training, and you still do it wrong.",
            "Watch me. Learn something.",
            "Did we have the same trainer? Mine was good.",
            "You make our class look easy. In a bad way.",
            "Two of us, and only one knows what they're doing.",
            "I'd give you lessons, but I'm not a miracle worker.",
        },
        Dead = {
            "Comfortable down there?",
            "You've looked better. Alive, mostly.",
            "Taking a nap? Bold choice.",
            "I'll tell everyone you died bravely. I'll be lying.",
            "Want me to fetch the spirit healer, or leave you?",
            "On the floor again. You do love the floor.",
        },
        Hurt = {
            "You're leaking.",
            "That's a lot of blood for someone who said they were fine.",
            "Need a bandage, or a better plan?",
            "Did it hurt? It looked like it hurt.",
            "Walk it off. Slowly. With help.",
            "You look like you lost a fight to a fence.",
        },
        AFK = {
            "Hello? Anyone home?",
            "Look at that. Not even moving. Same as in a fight.",
            "Asleep on your feet again.",
            "I could draw on your face right now.",
            "Wake up. The war's not going to win itself.",
            "Standing perfectly still. Your best tactic yet.",
        },
        Drunk = {
            "You're... you're the worst. Hic.",
            "There's two of you. Both terrible.",
            "Hold still. You keep moving. Or I do.",
            "I'll fight you. Both of you.",
            "You're lucky I'm not sober, or I'd be meaner.",
            "Which one of you said that?",
        },
        Dungeon = {
            "Stay out of the traps. Not that you ever do.",
            "Keep your torch away from my beard.",
            "If you pull that room, I'm leaving you here.",
            "Try not to die before the first boss this time.",
            "Down here, nobody can hear you scream. Or complain.",
            "Watch your feet. Also your mouth.",
        },
        City = {
            "Look at you, strutting around the city like you own it.",
            "Showing off your gear to the guards again?",
            "City folk. Soft hands.",
            "The auction house misses you. So does your gold.",
            "Shopping again? Your bags are a disgrace.",
            "Nobody here is impressed. I checked.",
        },
        Inn = {
            "Your round. It's always your round.",
            "Sit down before you fall down.",
            "The innkeeper's been warned about you.",
            "One more ale and you'll be singing. Please don't.",
            "You've been in that chair since noon.",
            "Last time you were here, they had to throw you out.",
        },
        Night = {
            "Past your bedtime, isn't it?",
            "Dark out. Perfect, nobody can see your face.",
            "Moonlight doesn't flatter you.",
            "Some of us sleep at night. Not you, apparently.",
            "Late again. Even for you.",
            "Don't get lost in the dark. Again.",
        },
        Companion = {
            "{companion} thinks you're slow. {companion} is right.",
            "Even {companion} fights better than you.",
            "{companion} doesn't like you. Smart.",
            "I'd trade you for {companion}. Easily.",
            "{companion} wants to know why you're still here.",
            "Watch out, {companion} bites. Mostly you.",
        },
    }

    F.Pairs = {
        ["Dwarf>Gnome"] = { "You're the only one shorter than me. Thank you.", "Build me a ladder, little cousin.", "Ironforge took you in. Don't make us regret it.", "Even I have to bend down to talk to you." },
        ["Gnome>Dwarf"] = { "All beard, no brain.", "A dwarf who can count past ten? Rare.", "You'd hit a gear with a hammer to fix it.", "Smells like ale and soot. Must be a dwarf." },
        ["Dwarf>NightElf"] = { "Come down here, beanpole.", "Too tall to fit in a proper tunnel.", "Elves. Ten thousand years and still no beard.", "Does the air up there taste better?" },
        ["NightElf>Dwarf"] = { "I've had longer naps than your whole life.", "Do you ever stop drinking?", "Short, loud and covered in soot.", "The trees don't like your axe." },
        ["Human>NightElf"] = { "Ten thousand years and you're still sulking.", "Your ears get in everyone's way.", "Do you ever smile, or does it hurt?", "Elves. Too old to be any fun." },
        ["NightElf>Human"] = { "Humans. Born yesterday, dead tomorrow.", "So short-lived, so loud.", "Your whole kingdom is younger than my grudges.", "Have you finished building that city yet?" },
        ["Human>Dwarf"] = { "Need a boost onto your horse?", "Ironforge called. They want their bad temper back.", "Your beard has crumbs in it. From last week.", "Strong drink, strong arms, short legs." },
        ["Dwarf>Human"] = { "Humans. Can't hold their ale.", "Tall and fragile. Like a candle.", "Your kings change every week.", "You'd lose a drinking contest to a gnome." },
        ["Human>Gnome"] = { "Watch out, I almost stepped on you.", "Did that machine just insult me, or did you?", "Is that hat taller than you?", "Your city's still glowing, I hear." },
        ["Gnome>Human"] = { "Humans. All muscle, no wiring.", "You'd try to fix a clock with a sword.", "Big feet, small ideas.", "Slow down when you talk, I'll try to keep up." },
        ["Orc>Troll"] = { "Stand up straight, your back's a question mark.", "You Darkspear would nap through a war.", "Your tusks are ridiculous. Mine are perfect.", "Stop talking to spirits and start hitting things." },
        ["Troll>Orc"] = { "Green and grumpy. Same as always.", "You'd charge a mountain if it looked at you.", "So much shouting. So little thinking.", "Your tusks are small. Just saying." },
        ["Orc>Tauren"] = { "Big, slow, and gentle. Disappointing.", "Moo at me again and see what happens.", "You'd hug an enemy before you hit it.", "The plains are too quiet. Like you." },
        ["Tauren>Orc"] = { "Calm down. Breathe. Try it.", "So angry, little orc.", "You'd fight the wind if it blew the wrong way.", "Loud, for something so small." },
        ["Scourge>Orc"] = { "Still breathing? How tiresome.", "Your blood's too warm. It's distracting.", "Orcs. So alive. So loud about it.", "You'll join us eventually." },
        ["Orc>Scourge"] = { "You're falling apart. Literally.", "I've seen fresher meat on a butcher's floor.", "Do you creak when you walk, or is that me?", "Stay downwind, corpse." },
        ["Troll>Tauren"] = { "Big cow, big heart, small brain.", "You stomp, I sneak. I win.", "You shake the ground every step.", "Too gentle for this world, you." },
        ["Tauren>Troll"] = { "Sit still for once.", "Your hair is bigger than your plans.", "Hunched over and up to something.", "The Earth Mother sighs at you." },
        ["Scourge>Troll"] = { "You regenerate. Show-off.", "Your voodoo doesn't scare the dead.", "So much life. What a waste.", "You'll make a fine skeleton one day." },
        ["Troll>Scourge"] = { "You'd fall apart in a stiff wind.", "Even the loa won't touch you.", "Smells like old bones in here.", "Dead and still slower than me." },
    }

    F.ComebackRaces = {
        Human = { "Says the one who'll be dead of old age in forty years.", "Brave words for a farmer.", "Go back to your field, plough boy.", "Every human thinks they're the hero.", "You'll forget this by tomorrow. Humans always do." },
        Dwarf = { "Stand on a stool and say that.", "Pipe down, beard.", "That's the ale talking.", "Come back when you can reach my shoulder.", "Big talk from a small barrel." },
        Gnome = { "I didn't hear that. It came from down there somewhere.", "Go wind yourself up, tinker.", "Careful, I could carry you in my pack.", "Was that a joke or a squeak?", "Build a better insult." },
        NightElf = { "Ten thousand years and that's the best you've got?", "Go hug a tree.", "Purple and pompous.", "Your ears are bigger than your wit.", "Sulk somewhere else, elf." },
        Orc = { "Did you think of that one all by yourself?", "Inside voice, green one.", "That was a lot of words for an orc.", "Go headbutt a wall.", "You're louder than you are clever." },
        Scourge = { "Says the walking compost heap.", "Your jaw's loose. Careful.", "You smell worse than you joke.", "Go back to your crypt.", "Dead and still dull." },
        Tauren = { "Big words from a big cow.", "Go eat some grass.", "You'd lose a race to a turtle.", "Moo yourself.", "The ground shakes when you talk. That's all it does." },
        Troll = { "Stand up straight and say that, mon.", "Your tusks are crooked. Like your jokes.", "Go talk to your spirits.", "Slouching and sulking. A troll's day.", "Regenerate a better joke." },
        Skyborne = { "Come back down to earth and say that.", "Hot air, as always.", "Fly off, feather-brain.", "Your head's in the clouds again.", "All wind, no thunder." },
    }
end

-- Friendly ribbing, third pass: more of every pool
do
    local F = T.Friendly
    local function more(list, lines) for _, line in ipairs(lines) do list[#list + 1] = line end end

    more(F.Any, {
        "You've got a face for helmets.",
        "I'd say you're brave, but I've met you.",
        "Every time you swing, something nearby gets safer.",
        "You fight like the floor owes you money.",
        "I've had sturdier allies made of straw.",
        "Did you train, or just read about it once?",
        "Most heroes have a theme song. Yours is a sigh.",
        "You're living proof that luck runs out.",
        "If you were any slower, you'd be scenery.",
        "Your battle cry sounds like a sneeze.",
        "I'd follow you anywhere. Out of curiosity.",
        "Some people have a plan. You have enthusiasm.",
    })
    local R = F.Races
    more(R.Human, { "Ten humans, eleven opinions.", "Is that a sword, or a very sharp letter opener?", "You'd sell your own boots for a title.", "Humans. Always one bad harvest from a revolution.", "Did your mother pack your lunch?", "Every one of you has a tragic backstory. Every one." })
    more(R.Dwarf, { "Do you keep anything in that beard besides crumbs?", "I've met boulders with more charm.", "You snore like a collapsing mine.", "Can you swim, or do you just sink with dignity?", "Every dwarf I meet is the angriest one I've met.", "Your idea of a salad is a pickled onion." })
    more(R.Gnome, { "Do you have to run to keep up, or is that a walk?", "Pocket-sized and still too loud.", "Your goggles are on your forehead. Again.", "I'd hire you as a doorstop. A clever one.", "Every gnome invention comes with a warning label and a funeral.", "Tiny, loud and slightly singed." })
    more(R.NightElf, { "Do you get tired of being taller than everyone's patience?", "You sigh like the moon dumped you.", "Ancient, wise and still lost in a forest.", "Elves have long memories. Remember this one.", "Do the owls take you seriously? Nobody else does.", "You move like you're posing for a painting." })
    more(R.Orc, { "Do you sleep with your axe, or is it just a phase?", "Your idea of diplomacy is a smaller axe.", "You've got the patience of a lit fuse.", "Did you just growl at a door?", "Honour, blood and very loud breakfasts.", "If you frown any harder, your tusks will fall off." })
    more(R.Scourge, { "You're the only one here who can't catch a cold.", "Don't sneeze. Something might fall off.", "Ever think about a little rouge? Some colour, at least?", "You look like a ghost story told badly.", "Your bones rattle when you laugh. It's distracting.", "I've seen livelier furniture." })
    more(R.Tauren, { "Is it true you can carry a kodo?", "You're the calmest thing I've ever been afraid of.", "Your hooves are bigger than my hopes.", "Do you need a tent, or a barn?", "Every time you sneeze, the trees bow.", "Mind the chandelier. And the ceiling. And the roof." })
    more(R.Troll, { "You could pick fruit off the roof without trying.", "Your posture's a cry for help.", "Every time you grin, I count my fingers.", "Do your tusks get stuck in doorways?", "Lanky, loopy and a little suspicious.", "You'd haggle with a spirit for a better deal." })
    more(R.Skyborne, { "Your feathers are molting on my boots.", "Too good for the ground, are we?", "You walk like gravity is a rumour.", "Do you sleep standing up, like a bird?", "Ever been grounded? You should try it.", "Look at you, hovering above the rest of us. Literally." })
    local C = F.Classes
    more(C.WARRIOR, { "Your strategy has one step: hit.", "You've been hit in the head too often.", "Rage isn't a personality.", "Your shield has more dents than ideas." })
    more(C.PALADIN, { "Do you ever take that armour off, or are you sleeping in it?", "Heal yourself again, I dare you.", "Your hammer's shinier than your wit.", "You'd judge a puppy for being too cheerful." })
    more(C.HUNTER, { "Your pet looks embarrassed to be seen with you.", "Stop sniffing tracks, it's weird.", "Do you talk to your pet more than people?", "You'd tame a rock if it stood still long enough." })
    more(C.ROGUE, { "Your shadow's more trustworthy than you are.", "Stop checking for exits. We're at a campfire.", "You've got a dagger for every occasion, don't you?", "You'd stab someone just to see if your blade was sharp." })
    more(C.PRIEST, { "Is that a halo, or did you burn your hair?", "Your prayers sound like complaints.", "Heal me before you lecture me, please.", "You look at everyone like they need saving. Do I?" })
    more(C.SHAMAN, { "Your totems are prettier than you.", "Ever tried a plain old sword?", "Did your wolf just roll its eyes?", "Every time you chant, I get rained on." })
    more(C.MAGE, { "Blink once if you're out of mana. Again.", "Fireball, fireball, fireball. Very creative.", "You think a lot of yourself for someone tripping over their own robe.", "Your hat has more personality than you." })
    more(C.WARLOCK, { "Is your felhunter judging me? It's judging me.", "You'd make a pact with the devil just for the paperwork.", "Life tap again? You look terrible.", "Even your soul shards look tired of you." })
    more(C.DRUID, { "You've been a bear so long you've started grunting.", "Is that mud on your robe, or bark?", "You'd hibernate through a war if they let you.", "Shapeshift into something useful for once." })

    local X = F.Context
    more(X.Friend, { "If I had a better friend, I'd have mentioned it.", "I've watched your back for years. It's not a pretty back.", "You're the one I'd want beside me. Unfortunately.", "We'll be telling stories about you. Embarrassing ones." })
    more(X.Cool, { "I'll be polite. Don't push it.", "Keep your hands where I can see them.", "We'll get along, as long as you stay over there.", "On the same side. Don't remind me." })
    more(X.Duel, { "I'll try not to embarrass you. Much.", "Ready? It'll be quick. For me.", "Everyone's watching. No pressure.", "Bet you a gold piece you're on the floor in a minute." })
    more(X.Party, { "Pull one more mob and I'm leaving.", "I'll heal you. Eventually.", "Remember, the tank goes first. You're not the tank.", "This group was doing fine until you spoke." })
    more(X.Guild, { "Guild officer material, you. No, I'm joking.", "Who vouched for you? I want a word.", "You're the reason the guild has rules.", "Our guild leader asks about you. Worriedly." })
    more(X.Unguilded, { "No guild, no tabard, no shame.", "Nobody's claimed you yet? Fancy that.", "Lone wolf. Or just nobody asked?", "I'd invite you to mine, but I like my guild." })
    more(X.Higher, { "Look at you. Fancy gear and the same bad jokes.", "You can afford a better haircut now, surely.", "Some of us have lives, you know.", "Powerful, sure. Wise? Debatable." })
    more(X.Lower, { "Careful, the rabbits round here bite.", "Cute armour. Did you make it from bark?", "When you grow up, you can be just like me.", "Don't worry, everyone starts small. You just stayed small." })
    more(X.SameLevel, { "We climbed together. You just tripped more.", "Same level, and you still look up to me.", "Fair fight, then. Pity for you.", "Matched in power, not in looks." })
    more(X.MaxLevel, { "The strongest you'll ever be. And this is it?", "You've seen it all. Did any of it help?", "Top level, bottom of the barrel.", "All that power and nobody to impress." })
    more(X.Fresh, { "Is that a training sword? It's adorable.", "Mind the kobolds, they're tougher than they look.", "First day? It gets worse.", "You still read the quest text, don't you?" })
    more(X.SameRace, { "We've all got one in the family. You're ours.", "The elders warned us about you.", "You make our race look easy. Too easy.", "Kin, and still a disappointment." })
    more(X.SameClass, { "I'd swap my trainer for yours. Then I'd get a refund.", "Watch and learn. Please. For all our sakes.", "You're doing it wrong. All of it.", "Same tools. Very different results." })
    more(X.Dead, { "I'll hold your gold for you. Safekeeping.", "Ghost suits you. Quieter.", "Should've ducked.", "Lie there and think about what you did." })
    more(X.Hurt, { "Bleeding on my boots, are we?", "You look awful. Even for you.", "Want me to carry you? I won't, but you can ask.", "Is that a flesh wound, or your personality?" })
    more(X.AFK, { "They've gone somewhere. Probably the privy.", "Perfect target practice.", "Stood there like a statue. An ugly one.", "I could steal your boots and you'd never know." })
    more(X.Drunk, { "I love you. No, I hate you. One of those.", "Stand still. No, not you, the floor.", "I could take you. Both of you. All three.", "Why are there so many of your face?" })
    more(X.Dungeon, { "If you see a lever, do not pull it.", "Mind the ledge. Actually, go ahead.", "Quiet. You'll wake the boss. Again.", "Don't loot everything. Leave something for the rest of us." })
    more(X.City, { "Stop posing by the fountain.", "The guards are watching you. So am I.", "Bank's that way. Your gold's not, though.", "Buy a better cloak while you're here." })
    more(X.Inn, { "Your tab's longer than your sword.", "Don't start singing. Please.", "Last call was an hour ago, friend.", "If you fall asleep at the table again, I'm leaving you." })
    more(X.Night, { "Can't sleep? Me neither. You're too loud.", "The stars are out. Even they're laughing.", "Torch up. I can't see your ugly face.", "Night watch, and you're the thing I'm watching." })
    more(X.Companion, { "{companion} keeps staring at you. It's not affection.", "{companion} has better manners than you.", "Say sorry to {companion}. You know what you did.", "{companion} voted to leave you behind." })

    local P = F.Pairs
    more(P["Dwarf>Gnome"], { "Mind your step, the grass is taller than you.", "If you fell in my ale, I'd never find you.",
        "Ye could stand in me boot and wave.", "Blow up one more forge and I'll put ye in a cannon." })
    more(P["Gnome>Dwarf"], { "Your idea of engineering is a bigger hammer.", "If I stand on your shoulders, I'm tall. That's sad for you.",
        "Ale isn't engine oil. Stop trying.", "Hammers aren't precision tools. Repeat after me." })
    more(P["Dwarf>NightElf"], { "Need help reaching the ground?", "Elves live forever and never learn to brew.",
        "Ten thousand years and never learned a good drinking song.",
        "I'll get ye a ladder, so ye can reach yer own head." })
    more(P["NightElf>Dwarf"], { "Your beard has more history than your city.", "Loud, small and smelling of mead.",
        "You dig holes. We grow trees. Guess which is prettier.", "Would it hurt to whisper, once?" })
    more(P["Human>NightElf"], { "How many centuries does it take you to choose a sword?", "Ten thousand years and you still can't cook.",
        "Is there anything you're not sulking about?", "You'll outlive me just to win the argument." })
    more(P["NightElf>Human"], { "Your grandparents' grandparents were children when I was born.", "Humans. Like mayflies with swords.",
        "By the time you're done talking, I'll have aged a week.", "Your lives are so short. And so loud." })
    more(P["Human>Dwarf"], { "Do you fight sitting down, or is that standing?", "Every dwarf I meet owes somebody a grudge.",
        "Do you sleep in that beard, or under it?", "Short temper, shorter legs." })
    more(P["Dwarf>Human"], { "Humans think a pint is a lot.", "Your whole history fits in our appendix.",
        "Ye'd need a ladder ta reach a dwarf's respect.", "Humans. Fall over after one stout." })
    more(P["Human>Gnome"], { "I'd shake your hand, but I'd have to kneel.", "Your inventions explode more than they work.",
        "Stand on the table so I can see you.", "Does it work? Or will it explode?" })
    more(P["Gnome>Human"], { "You lot invented the wheel and stopped there.", "Humans. Tall, but not much else.",
        "Humans. Need a manual for a spoon.", "Your ideas are as tall as you. Well, not quite." })
    more(P["Orc>Troll"], { "Your tusks are bigger than your brain.", "Trolls. All teeth and no table manners.",
        "Your hair has more fight in it than you.", "Stand up straight. Honour demands it." })
    more(P["Troll>Orc"], { "You'd lose a staring contest to a raptor.", "Orcs. So serious all the time.",
        "So grumpy, mon. Smile once.", "Orcs. All shoutin', no dancin'." })
    more(P["Orc>Tauren"], { "Do you ever get angry? It's unnatural.", "You'd stop a war to watch a sunset.",
        "Hit something for once.", "All that size, wasted on hugging." })
    more(P["Tauren>Orc"], { "Rest a moment. The world won't run away.", "Your temper is louder than your drums.",
        "The wind is calmer than you, little orc.", "Even a bull knows when to rest." })
    more(P["Scourge>Orc"], { "Your heart's beating so loud I can hear it.", "Enjoy that skin while it's still attached.",
        "Your heartbeat is giving me a headache.", "So much yelling. Some of us are trying to rot in peace." })
    more(P["Orc>Scourge"], { "Something died in here. Oh, it's you.", "Your jaw's hanging. Literally.",
        "Put your arm back on. It's distracting.", "You smell like a battlefield after a week." })
    more(P["Troll>Tauren"], { "So big, so slow, so easy to sneak past.", "Do you ever run, or just thunder?",
        "Ya walk like an earthquake, mon.", "Big ears an' a bigger heart. Soft." })
    more(P["Tauren>Troll"], { "Stand still and let the spirits look at you.", "You sneak like a kodo in a teahouse.",
        "Stand still. You'll wear out the ground.", "Your laugh scares the kodo." })
    more(P["Scourge>Troll"], { "Regenerating doesn't make you pretty.", "Your loa can't save you from my jokes.",
        "You'd grow a leg back out of spite.", "Your tusks are lovely. Shame about the rest." })
    more(P["Troll>Scourge"], { "Even your bones look tired.", "You'd lose a race to a slow zombie. Oh, wait.",
        "Pick up ya fingers. Dey fell off again.", "Ya rattle when ya walk, mon." })

    more(F.Comeback, {
        "Was that supposed to hurt? I've had worse from a mosquito.",
        "Brilliant. Did you practise in front of a mule?",
        "And you wonder why nobody invites you to things.",
        "Says the one who fell off their mount last week.",
        "I'll get you back. Not today. But soon.",
        "That's the best you could do? I'm almost disappointed.",
        "Ha. No.",
        "Remind me to laugh later.",
        "You're lucky I'm in a good mood.",
        "I'll remember that when you need a heal.",
    })
    local CR = F.ComebackRaces
    more(CR.Human, { "Go polish your little crown.", "Says the one with the attention span of a squirrel.", "Big talk from a race that can't live past eighty." })
    more(CR.Dwarf, { "Go shave, then talk to me.", "I'd answer, but you'd need a ladder to hear it.", "That's a lot of noise for something that fits in a mine cart." })
    more(CR.Gnome, { "Speak up, tiny.", "Did your contraption write that joke for you?", "I'd argue, but I'd have to bend down." })
    more(CR.NightElf, { "Go meditate on that, elf.", "Your forest called. It wants its drama back.", "Spoken like someone ten thousand years too old to be funny." })
    more(CR.Orc, { "Sit. Stay. Good orc.", "Your tusks just wobbled. Nervous?", "That was almost clever. For an orc." })
    more(CR.Scourge, { "Sew your mouth back on before you try that again.", "Go haunt someone else.", "You're the last one who should talk about looks." })
    more(CR.Tauren, { "Careful, you might step on your own joke.", "Go graze on that thought.", "Big, slow and wrong." })
    more(CR.Troll, { "Sit up straight before you try that again.", "Your hair's got more wit than you.", "Go mutter at your spirits." })
    more(CR.Skyborne, { "Fly away, birdie.", "Land first, then talk.", "Your feathers are showing. And so's your ego." })
end

---------------------------------------------------------------------------
-- Warm: Say Something to a friendly player you've already met. Friendly small talk for the
-- moment, never a jab: ribbing is only ever the Taunt button.
--   Any, Admiring (only with an Admiring stance), Context[key] (the same keys as the ribbing),
--   Races[raceFile], Classes[CLASS]
-- Gentle: the Taunt button on a race you're warm or admiring toward: affectionate teasing.
---------------------------------------------------------------------------

T.Warm = {
    Any = {
        "Good to have you here.",
        "How are you holding up?",
        "I'm glad it's you I'm travelling with.",
        "You've got a good eye. I noticed.",
        "Anything you need, just say.",
        "We make a decent team, you and I.",
        "Quiet day. I don't mind it, with you around.",
        "You did well back there.",
        "Got enough food? I've got spare.",
        "I always feel safer with you nearby.",
        "Tell me something good. Anything.",
        "You look like you've had a long day. Sit a while.",
        "Thanks, by the way. For earlier.",
        "I'd follow you into worse places than this.",
        "Nice gear. Suits you.",
        "Mind if I walk with you a while?",
        "Nobody I'd rather have at my back.",
        "You always know where we're going. How?",
        "That was a good catch. Or a good kill. Either way.",
        "We should do this more often.",
        "Stay safe out there. I mean it.",
        "If you're tired, we can rest. No shame in it.",
        "Here, have this. I won't miss it.",
        "Whatever happens next, I'm with you.",
    },
    Admiring = {
        "I'll be honest, I've learned a lot watching you.",
        "Your people have my respect. You especially.",
        "How do you make it look so easy?",
        "I'd be lost out here without you.",
        "Teach me that trick sometime.",
        "You fight like the stories say.",
        "Honoured to share the road with you.",
        "I hope I'm half as good as you one day.",
        "Every time I think I've seen your best, you do better.",
        "Your kind has always impressed me. You've not let them down.",
    },
    Context = {
        Friend = {
            "Best part of my day, seeing you.",
            "You and me. Like always.",
            "I don't say it enough. Thank you for being my friend.",
            "Whatever we're doing, I'm glad it's together.",
            "You still make me laugh. Every time.",
            "I'd cross the world for you. Just so you know.",
            "I've missed you, you know.",
            "Life's better with you in it.",
        },
        Duel = {
            "Good luck. I mean that.",
            "Whoever wins buys the drinks. Fair?",
            "Go easy on me. Or don't, I'll learn more.",
            "Friendly bout. Nobody gets hurt. Much.",
            "Ready when you are. Bow first?",
            "Win or lose, good practice.",
            "May the best of us win. Probably you.",
            "Shake hands after, whatever happens.",
        },
        Party = {
            "Glad you're with us.",
            "Stick close. I've got your back.",
            "Shout if you need healing. Or help. Or anything.",
            "Good group, this. You especially.",
            "We'll get through this. Together.",
            "I trust you out front. Lead on.",
            "Best group I've had in ages.",
            "I'm glad we found each other.",
        },
        Guild = {
            "Proud to wear the same tabard.",
            "Good to see a guildmate out here.",
            "The guild's lucky to have you.",
            "Family, this guild. You're part of it.",
            "Guild night soon? Save me a seat.",
            "Always good to see a friendly tabard.",
            "The tabard looks good on you.",
            "Couldn't ask for a better guildmate.",
        },
        Unguilded = {
            "If you ever want a guild, ours would have you.",
            "On your own out here? Brave.",
            "Travelling light, no guild ties. I respect that.",
            "Need company now and then? I'm around.",
            "You'd fit right in with my lot, you know.",
            "Free as the wind. Must be nice.",
            "Lone wolves are welcome at our fire.",
            "No tabard, no problem. You're still a friend.",
        },
        Higher = {
            "You've come a long way. I'm impressed.",
            "Any advice for the road ahead?",
            "One day I'll catch up. Wait for me?",
            "You've seen things I haven't yet. Tell me about them.",
            "Strong as ever. Good to have you near.",
            "I look up to you. Don't let it go to your head.",
            "Teach me something someday?",
            "Strong and patient. Good teacher.",
        },
        Lower = {
            "You're doing well. Keep going.",
            "Need a hand with anything? Ask.",
            "Take your time. The road's not going anywhere.",
            "Stay close and you'll be fine.",
            "Everyone starts somewhere. You're doing great.",
            "If anything gives you trouble, send it my way.",
            "You'll get there. I believe it.",
            "Ask me anything. Anytime.",
        },
        SameLevel = {
            "We've grown up together out here.",
            "Side by side, step for step.",
            "Same road, same pace. I like it.",
            "Race you to the next one. Friendly race.",
            "We're well matched, you and I.",
            "Good to have someone at my level to lean on.",
            "Shoulder to shoulder, always.",
            "We'll level up together. Promise.",
        },
        MaxLevel = {
            "You've earned every bit of that strength.",
            "The top of the mountain. How's the view?",
            "All that you've done. Proud to know you.",
            "A hero, really. Don't argue.",
            "Seen it all, and still kind. That's rare.",
            "Whatever you face next, I'm with you.",
            "Still taking the time for the rest of us. Thank you.",
            "Legend, you are. Quiet one.",
        },
        Fresh = {
            "Welcome. It's a big world. You'll love it.",
            "First steps are the hardest. You're doing fine.",
            "Need anything? Bandages, directions, a friend?",
            "Mind the wolves, and you'll be fine.",
            "We all started where you are. It gets better.",
            "Good to see a new face out here.",
            "Ask me anything. I mean it.",
            "You'll be a hero before you know it.",
        },
        SameRace = {
            "Good to see one of our own.",
            "Kin. Always good to see kin.",
            "Our people would be proud of you.",
            "Feels like home, seeing you.",
            "Same blood, same road. Glad of it.",
            "You remind me of home.",
            "Home's never far when you're near.",
            "Our people should be proud.",
        },
        SameClass = {
            "Good to see someone who trained the same way.",
            "Show me your technique sometime? I'll show you mine.",
            "Our trainer would be proud of you.",
            "Two of us. This'll be easy.",
            "Nice form. Better than mine.",
            "We should practise together.",
            "Same trade, good company.",
            "Teach me your tricks?",
        },
        Dead = {
            "Hold on. Help's coming.",
            "Not like this. Up you get, soon.",
            "I'll wait right here for you.",
            "Rest a moment. We'll get you back.",
            "I'm not leaving without you.",
            "That was rotten luck. I'm sorry.",
            "We'll have you up soon. Don't worry.",
            "I'll keep the beasts off you.",
        },
        Hurt = {
            "You're hurt. Sit down a moment.",
            "Here, let me look at that.",
            "Take a breath. I've got this.",
            "Bandage? I've got one spare.",
            "Easy now. You've done enough.",
            "Lean on me if you need to.",
            "Here. Drink this. Slowly.",
            "Rest. I'll stand watch.",
        },
        AFK = {
            "Take your time. I'll keep watch.",
            "I'll stand guard while you're away.",
            "Resting? Good. You've earned it.",
            "Don't worry, nothing's getting past me.",
            "I'll be here when you're back.",
            "Quiet moment. Enjoy it.",
            "Rest easy. I've got you.",
            "Take all the time you need.",
        },
        Drunk = {
            "You're my best friend. Have I said? You are.",
            "I love this. I love all of this.",
            "One more. Then home. Probably.",
            "You're wonderful. Really. Hic.",
            "Let's sing. You start. No, I'll start.",
            "Best night. Best company.",
            "I'm not drunk. I'm happy. Different.",
            "You're the best. Did I say? Again?",
        },
        Dungeon = {
            "Stay close down here. I've got you.",
            "We'll get through this one. I'm sure of it.",
            "Mind your step. I don't want to lose you.",
            "Good to have you in a place like this.",
            "Torch up. I'll watch the corners.",
            "Together, room by room.",
            "Nobody gets left down here.",
            "We'll be out in the daylight soon.",
        },
        City = {
            "Fancy a drink while we're in town?",
            "Need anything from the market? I'll walk with you.",
            "Busy streets. Good to see a friendly face.",
            "Let's find somewhere quiet to sit.",
            "City's loud. You're not. I like that.",
            "Shall we stock up before we head out?",
            "Let's find something sweet to eat.",
            "So many people. You're the best of them.",
        },
        Inn = {
            "Sit with me a while.",
            "First round's on me.",
            "Warm fire, good company. Can't ask for more.",
            "Rest up. We'll head out when you're ready.",
            "Tell me about your day.",
            "Good to be somewhere safe with you.",
            "Shall I order us supper?",
            "Best seat in the house is next to you.",
        },
        Night = {
            "Lovely night. Look at those stars.",
            "Getting late. Want me to walk with you?",
            "Quiet nights like this are the best.",
            "Can't sleep either? Keep me company.",
            "The moon's bright tonight. Good for travelling.",
            "Night's peaceful. Glad I'm sharing it with you.",
            "The stars are out for you, I think.",
            "Stay close. Night roads are long.",
        },
        Companion = {
            "{companion} likes you. That's high praise.",
            "Even {companion} is glad you're here.",
            "{companion} says hello. In their own way.",
            "{companion} keeps looking at you. Fond of you, I think.",
            "You've made a friend in {companion}.",
            "{companion} and I both think you're good company.",
            "{companion} has good taste in friends.",
            "{companion} wants a pat, I think.",
        },
    },
    Races = {
        Human = { "Stormwind's lucky to have folk like you.", "You humans never give up. I admire that.", "Brave, the lot of you. You most of all.", "There's a lot of heart in your people.", "Good to see a friendly human face.",
            "Humans make the best friends. Don't tell the others.", "You never stop trying. I admire that.",
            "Short lives, big hearts." },
        Dwarf = { "Strongest grip in Ironforge, I'd wager.", "Your people build things that last. So do you.", "A dwarf at my side. I feel safer already.", "Nobody keeps a promise like a dwarf.", "That beard's a fine one. Truly.",
            "Steady as the mountain.", "Loyal to the bone, dwarves.", "Your laugh shakes the rafters. I love it." },
        Gnome = { "Cleverest person I know. Not even close.", "Your people never stop inventing. It's wonderful.", "Small and mighty. Don't let anyone tell you different.", "I'd trust your gadgets with my life.", "You light up a room. Sometimes literally.",
            "Brilliant mind. Kind heart.", "You make the world more interesting.", "Small folk, huge ideas." },
        NightElf = { "Your people have such grace.", "You make the forest feel safe.", "Elune watches over you, I'm sure of it.", "I could listen to your stories for hours.", "Calm as the moon. I envy that.",
            "Patient as the old trees.", "Your people have seen everything. And still smile.",
            "Wise, kind and quick with a glaive." },
        Orc = { "Strong and honourable. Good to have you near.", "Your people are tougher than any I know.", "Lok'tar, friend.", "I'd stand with an orc before anyone else.", "There's honour in you. It shows.",
            "Your strength is a comfort.", "Proud folk, orcs. Rightly.", "Honour suits you." },
        Scourge = { "You've been through more than any of us. Respect.", "Death couldn't stop you. Nothing will.", "Glad you're on our side, friend.", "You're stronger than people give you credit for.", "Free will suits you.",
            "You chose your own path. I respect that.", "Dead, but very much yourself.",
            "There's a good heart under there. Somewhere." },
        Tauren = { "Gentle and strong. Best kind of friend.", "The Earth Mother walks with you.", "I always feel calmer around you.", "Your people's wisdom is something else.", "Big heart. Bigger than you, even.",
            "You make the world feel gentler.", "Strong arms, kind eyes.", "The plains raised you well." },
        Troll = { "Your people survive anything. I admire that.", "Good to see you, friend.", "You've got the best laugh in Azeroth.", "The spirits must like you. I do.", "Quick and clever. Hard to beat.",
            "You make every day lighter.", "Clever and kind. Rare mix.", "Good spirits follow you." },
        Skyborne = { "You make flying look easy.", "Your people see the world like nobody else.", "Good to have you down here with us.", "There's something free about you. I like it.", "The sky's lucky to have you.",
            "You bring the open sky with you.", "Free and kind. Lovely mix.", "Never lose that wind in you." },
    },
    Classes = {
        WARRIOR = { "Glad you're up front. I feel safer.", "Strong arm, steady heart.", "Nobody holds a line like you.", "You take hits for all of us. Thank you.",
            "You don't flinch. Ever.", "I'd follow you into any fight.",
            "That shield arm must ache. Thank you for it.", "You make the hard bits look easy." },
        PALADIN = { "The Light shines a bit brighter around you.", "You make people feel safe. That's a gift.", "Steady as stone, you are.", "Thank you for always being there.",
            "Your faith steadies the rest of us.", "Hammer and heart. A good mix.",
            "You never leave anyone behind.", "Kind and strong. Rare pair." },
        HUNTER = { "Your aim's incredible.", "Your pet adores you. Good sign.", "Nothing gets past your eyes.", "I'd trust you to track me anywhere.",
            "Every shot lands. How?", "You read the wild like a book.",
            "Your beast would follow you anywhere. Me too.", "Never a wasted arrow." },
        ROGUE = { "Glad you're on our side.", "Quick hands, sharp mind.", "You see everything, don't you? Useful.", "Quiet, clever and loyal. Good mix.",
            "You'd never let us walk into a trap.", "Clever and kind. Don't hide it.", "Sharp eyes. Sharper wit.",
            "Nobody watches my back like you." },
        PRIEST = { "You've kept us all alive. Thank you.", "Your kindness shows.", "There's a calm about you I like.", "Bless you. Really.",
            "You always know when to step in.", "Gentle hands, strong heart.", "Quiet strength. I see it.",
            "The Light's lucky to have you." },
        SHAMAN = { "The elements listen to you. Amazing.", "You always know what the land needs.", "Your totems saved me more than once.", "Wise beyond your years.",
            "The spirits chose well.", "Steady as a mountain, you.", "Storm and calm in one person.",
            "You make the land feel friendly." },
        MAGE = { "That was some spellwork back there.", "Your magic's a wonder.", "Thanks for the water. Always appreciated.", "Clever doesn't begin to cover it.",
            "Your fire keeps us warm. And safe.", "You make the impossible look tidy.",
            "Sharp mind, sharper spells.", "I'd love to see your spellbook one day." },
        WARLOCK = { "Glad that power's on our side.", "You handle dark magic with a steady hand.", "Your imp's oddly charming.", "Brave, dealing with what you deal with.",
            "You carry a heavy load. Gracefully.", "Brave magic, that.", "Dark arts, good heart. Who knew.",
            "Your soul's your own. I can tell." },
        DRUID = { "The wild listens to you. Beautiful.", "Bear, cat or tree, you're always good company.", "You bring the forest with you. I like that.", "Gentle and fierce at once. Rare.",
            "The forest is proud of you.", "Whatever form you take, you're you.", "Balance suits you.",
            "You heal like the earth itself." },
    },
}

T.Gentle = {
    "You're lucky you're likeable.",
    "Still the second-best fighter here. After me.",
    "You snore, you know. Adorably.",
    "I'd tease you, but you'd only get me back.",
    "You've got crumbs on your armour. Again.",
    "Is that your serious face? It's cute.",
    "You get lost more than anyone I know. I'll keep finding you.",
    "One day you'll beat me in a race. One day.",
    "Your cooking is a crime. I eat it anyway.",
    "You talk in your sleep. I'll never tell what about.",
    "I'd follow you anywhere. Mostly to make sure you don't fall in a river.",
    "Brave, clever and only a little bit clumsy.",
    "You'd lose your head if it weren't attached.",
    "I'll let you win the next one. Maybe.",
    "Don't tell anyone, but you're my favourite.",
    "You make terrible jokes. I laugh every time.",
}
