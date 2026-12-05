--[[
    Monologue Data Module: Stories
    PURE DATA TABLE. Short tales told at a campfire or an inn (the story popup, its keybind and
    /mono story), drawn from the character's journal (MonologueCharDB.Journal). Each tale is
    2-3 lines, said one per click or key press.

    Kinds (journal entries): DungeonClear, BossKill, Wipe, Death, CloseCall, Rare, Elite, Level,
    Grind, Place, PvPWin. Small: nothing in the journal yet. Answer: an opener put before the
    first line when answering someone else's story.

    Tokens: {what} the boss, creature or player; {where} the dungeon or zone; {when} "earlier
    today", "last week", ...; {level} your level then; {count} how many (Grind, PvPWin) as a word ("two"), {times} "once", "twice", "three times".
    Plus the usual: {companion}, {player}, ...

    A character sheet adds its own: Profiles["Name"].Stories = { Rare = { { "...", "..." } },
    Origin = { ... } }. Origin tales (how it all started) can be told any time.

    Plain English, first person, no more than a third ending in "!". The accent goes on top.
--]]

MonologueEngine.Data.Stories = {
    DungeonClear = {
        { "{when}, we went all the way through {where}.", "Every room, every boss.", "Walked out with our boots full of loot and our heads still on." },
        { "Ever been through {where}?", "I have. Start to finish.", "I still dream about the last room some nights." },
        { "{when}, a few of us cleared {where}.", "Nobody thought we'd make it to the end.", "We did. Mostly in one piece." },
        { "Let me tell you about {where}.", "Dark, cramped, and something trying to kill you every ten steps.", "We cleared it anyway. Took most of the night." },
        { "Cleared {where} {when}.", "The last fight went on so long my arms went numb.", "Worth it, though. Worth every bruise." },
        { "You want a story? {where}.", "We went in green and came out grey.", "But we came out. That's the story." },
        { "{when} I walked out of {where} at dawn.", "Never been so glad to see the sky.", "Slept like a stone after." },
    },
    BossKill = {
        { "Did I tell you about {what}?", "Down in {where}. Big, mean, and not keen on visitors.", "Well. It's not anything now." },
        { "{when}, in {where}, we ran into {what}.", "I thought that was the end of us.", "Turned out it was the end of {what}." },
        { "There's a thing in {where} called {what}.", "Or there was.", "We had a word with it {when}." },
        { "{what}. You heard of it?", "Down in {where}. I watched it fall.", "Took every one of us to do it." },
        { "I've stood toe to toe with {what}.", "In {where}, {when}.", "Still have the scar. Want to see it? No? Fine." },
        { "{when} we went looking for {what} in {where}.", "Found it, too.", "It didn't enjoy the visit." },
        { "People talk about {what} like it can't be beaten.", "I was there in {where} when it was.", "Tell them that next time." },
    },
    Wipe = {
        { "{where}, {when}. We all went down. Every one of us.", "Ran back from the graveyard, cursing the whole way.", "Then we went back in and finished it." },
        { "Want to hear about the worst night in {where}?", "We died. A lot.", "And we still cleared it. Stubborn lot, us." },
        { "{when} in {where}, it all went wrong at once.", "One bad pull and we were all on the floor.", "Second try, though. Second try was beautiful." },
        { "Some places teach you humility.", "{where} taught us {times} in one night.", "We learned. Eventually." },
        { "I've wiped in {where}.", "Not proud of it. Not ashamed either.", "We came back. That's what counts." },
        { "{where}. We went in confident.", "We came out of it as ghosts.", "Then we went in again and won." },
    },
    Death = {
        { "{when}, in {where}, {what} got the better of me.", "Woke up at the graveyard with a headache.", "I haven't forgotten." },
        { "Want to know how I died last?", "{what}. In {where}.", "Don't laugh. It had help." },
        { "I've been killed by {what}.", "{where}, {when}.", "Next time it'll go differently." },
        { "The spirit healer knows my face by now.", "Last time it was {what}, out in {where}.", "Long walk back. Longer grudge." },
        { "{what} sent me to the graveyard {when}.", "I came back for my body. And for {what}.", "Only one of those went well." },
        { "Never trust a quiet stretch of {where}.", "{what} was waiting there for me.", "I learned that the hard way." },
    },
    CloseCall = {
        { "{when}, in {where}, I was one hit from the end.", "{what} had me on my knees.", "Got up anyway. Still not sure how." },
        { "Closest I've come? {what}.", "Out in {where}. Hardly a drop of blood left in me.", "I won. Barely counts, but I won." },
        { "You ever see your whole life go by?", "I did, against {what} in {where}.", "It was a short life. I'd like a longer one." },
        { "{what} nearly had me {when}.", "I could hear the spirit healer warming up.", "Not that day." },
        { "There's a fight in {where} I don't talk about much.", "{what}. I walked away with almost nothing left.", "But I walked away." },
        { "I learned something fighting {what}.", "In {where}, {when}, on my last legs.", "Never give up while you can still swing." },
    },
    Rare = {
        { "Out in {where}, {when}, I found {what}.", "The sort of thing people hunt for weeks.", "I just walked round a corner and there it was." },
        { "Ever heard of {what}?", "Rare beast. Lives out in {where}.", "Lived, I should say." },
        { "{when} I came across {what} in {where}.", "Everyone told me it was a myth.", "Myths don't bleed. That one did." },
        { "Hunters talk about {what} round the fire.", "I'm the one who brought it down.", "{where}, if you're curious. It's not there anymore." },
        { "Lucky day, {when}.", "{what} wandered right into me in {where}.", "Unlucky day for {what}." },
        { "You don't see {what} every day.", "I saw it once, out in {where}.", "Once was all it took." },
    },
    Elite = {
        { "{what}. Out in {where}. Just me.", "Most people bring friends for that one.", "I didn't have any handy." },
        { "{when}, I took on {what} alone.", "In {where}. Not my wisest idea.", "Still standing, though." },
        { "People said I'd need a group for {what}.", "People say a lot of things.", "I needed a long rest after, I'll give them that." },
        { "There's a brute in {where} called {what}.", "We had a long talk, {when}.", "I did most of the talking. With my weapon." },
        { "{what} thought it owned {where}.", "I disagreed.", "Took a while to settle it." },
        { "I fought {what} once.", "{where}, by myself, {when}.", "Wouldn't recommend it. Wouldn't take it back either." },
    },
    Level = {
        { "I remember when I hit {level}.", "{when}. Out in {where}.", "Felt like I could take on the whole world. I couldn't." },
        { "{level} seasons on the road, near enough.", "That's how it felt, anyway.", "I was in {where} when it sank in." },
        { "{when}, in {where}, something changed in me.", "Felt stronger. Quicker. Older, too.", "That was level {level}." },
        { "You never forget the day you reach {level}.", "Mine was in {where}.", "Somebody cheered. Probably for someone else." },
        { "When I first set out, I could barely hold my weapon.", "By {level}, I was something else entirely.", "Still learning, though. Always learning." },
        { "{level}. That's when people started taking me seriously.", "Took long enough.", "{where} was the place, if you want to know." },
    },
    Grind = {
        { "Did you know I've put down {count} {what}?", "Out in {where}.", "Somebody had to." },
        { "{what}, {count} of them. In {where}.", "I stopped seeing them after a while.", "Now I see them when I close my eyes." },
        { "{when}, I spent a whole day in {where}.", "{count} {what}, one after another.", "The rest of them still won't come near me." },
        { "If you ever need {what} cleared out of {where}, ask me.", "I've done {count} of them.", "I'm practically an expert. Or a menace." },
        { "There's a patch of {where} that's quiet now.", "That's my doing, {count} {what} later.", "Quiet's nice, isn't it?" },
        { "I counted, you know.", "{count} {what} in {where}.", "I'm not sure why I counted." },
    },
    Place = {
        { "First time I saw {where}...", "I just stood there a while.", "Some places are like that." },
        { "{when}, I first set foot in {where}.", "Didn't know a soul there.", "Still don't know most of them, honestly." },
        { "Have you been to {where}?", "I went {when}. Got lost twice.", "Worth the walk." },
        { "{where}. I remember the smell of it, first time.", "Strange what sticks with you.", "Not the faces. The smell." },
        { "I'd only heard stories about {where}.", "Then {when}, there I was.", "The stories didn't do it justice. Or did it too much justice." },
        { "Long road to {where}.", "Longer than the map said.", "But I got there {when}, and that's something." },
    },
    PvPWin = {
        { "Someone called {what} knows my name out there.", "Met in {where}. I've come out on top {times}.", "They'll keep coming. So will I." },
        { "{when}, out in {where}, I ran into {what}.", "One of the other side.", "They went home with a story too. A shorter one." },
        { "{what}. Remember that name.", "I beat them in {where}.", "They'll remember mine." },
        { "You want a real fight? The other faction.", "{what}, in {where}, {when}.", "I won. This time." },
        { "Some say the war's over.", "Tell that to {what}. We met in {where}.", "It's not over for either of us." },
        { "I've beaten {what} {times} now.", "Last time in {where}.", "I'm ahead. For now." },
    },
    Small = {
        { "Not much to tell yet.", "Still finding my feet out here.", "Ask me again in a few weeks." },
        { "Stories? I'm still making them.", "Give it time." },
        { "Nothing worth telling yet.", "But the road's long.", "I'll have something soon." },
        { "I'm new to all this.", "Mostly I've been lost.", "That's a story, I suppose." },
        { "My best story so far is a fight with a boar.", "The boar won the first round.", "Not the second." },
        { "Ask the others. They've seen more than me.", "I'm working on it." },
    },
    Answer = {
        "That's nothing.",
        "You think that's bad?",
        "Reminds me of something.",
        "Ha. Wait till you hear this one.",
        "My turn.",
        "I can beat that.",
        "Not bad. Here's one for you.",
        "Funny you should say that.",
    },
}

---------------------------------------------------------------------------
-- Story parts: a story about one adventure (a dungeon run, or a day out in a zone), built from
-- what really happened in it. Open (the setup) + Middle (its most dramatic moment) + Close
-- (how it ended). Any open fits any middle and close, so each part stands on its own.
--   Open:   DungeonGroup, DungeonSolo, Road, RoadGroup, FirstVisit
--   Middle: Wipe, Death, CloseCall, Rare, PvP, Bosses, Boss, Elite, Grind, Level
--   Close:  Cleared, Left, Loot, Level, Companion, Road
-- Tokens: {when} {where} {with} (who was with you), {boss} {bosses} {lastboss}, {killer} (what
-- killed you), {mob} (your close call), {what} (the rare, elite, rival or grind), {count},
-- {item} (the best loot), {level}, {companion}.
-- A character sheet can add its own: Profiles["Name"].StoryParts = { Close = { Loot = {...} } }.
---------------------------------------------------------------------------

MonologueEngine.Data.StoryParts = {
    Open = {
        DungeonGroup = {
            "{when}, I went down into {where} with {with}.",
            "So, {when}. Me, {with}, and the whole of {where} in front of us.",
            "You know {where}? {with} talked me into it {when}.",
            "{when}, I took on {where} alongside {with}.",
            "This was {when}. Deep in {where}, with {with}.",
            "{when}, {with} dragged me into {where}. Their idea, not mine.",
            "There we were at the mouth of {where}: me, {with}.",
            "Picture it. {where}, {when}. {with} out front, and me behind them.",
        },
        Dungeon = {
            "{when}, I went down into {where}.",
            "You know {where}? I was in there {when}.",
            "So. {where}, {when}.",
            "Let me tell you about {where}, {when}.",
            "{when}, I found myself at the bottom of {where}.",
            "This was {when}, deep in {where}.",
        },
        DungeonSolo = {
            "{when}, I went into {where}. On my own, like a fool.",
            "Went down into {where} {when}. Nobody else would come.",
            "{where}, {when}. Me and nobody else.",
            "I walked into {where} {when} with nothing but my nerve.",
            "{when}, I thought I'd have a look round {where}. Just a look.",
            "Ever been into {where} alone? I went {when}.",
        },
        Road = {
            "{when}, I was out in {where}, minding my own business.",
            "So I'm in {where}, {when}, just passing through.",
            "{where}, {when}. Quiet day, I thought.",
            "This was {when}, out in {where}.",
            "{when}, I was working my way across {where}.",
            "I had a day in {where} {when}. Some day.",
            "Out in {where} {when}, the road went wrong.",
            "You'd think {where} would be quiet. It wasn't, {when}.",
        },
        RoadGroup = {
            "{when}, I was out in {where} with {with}.",
            "Crossing {where} {when}, with {with} at my side.",
            "I spent the day in {where} {when}, {with} along for it.",
            "{when}, out in {where} with {with}.",
            "{when}, {with} wanted to see {where}. So we went.",
            "{where}, {when}, with {with} for company.",
        },
        FirstVisit = {
            "{when} was my first time in {where}.",
            "I'd never set foot in {where} until {when}.",
            "First day in {where}, {when}. I didn't know what I was in for.",
            "{when}, I finally made it to {where}.",
            "Everyone talks about {where}. I saw it for myself {when}.",
            "New ground, {when}. {where}.",
        },
    },
    Middle = {
        Wipe = {
            "I died {times} in there. Kept running back.",
            "{count} deaths, and {count} long walks back from the graveyard.",
            "The spirit healer saw me {times}. We're on first-name terms now.",
            "I lost count of the corpse runs. No, I didn't. It was {count}.",
            "I went down {times}. Got up {times}, too.",
            "Died, ran back, died again, {times} over.",
        },
        Death = {
            "{killer} put me on the floor. Flat on my back.",
            "And then {killer} killed me. Just like that.",
            "I died. {killer}, since you're asking.",
            "{killer} got me. I woke up at the spirit healer, furious.",
            "I made it about halfway before {killer} ended me.",
            "{killer}. That's all I'll say. I'm still sore.",
        },
        CloseCall = {
            "{mob} had me down to a scratch. One more hit and I was done.",
            "I nearly died to {mob}. Nearly.",
            "{mob} came at me and I could feel the spirit healer waiting.",
            "There was a moment with {mob} when I thought that was it.",
            "Down to my last breath against {mob}. I don't know how I stayed up.",
            "{mob} nearly had me. I've still got the bruises.",
        },
        Rare = {
            "Then {what} came out of nowhere. A rare one, the kind you hear about.",
            "We found {what}. People hunt for that one for weeks.",
            "Round a corner, there's {what}. I couldn't believe it.",
            "{what} was just standing there. So we had a go.",
            "I've heard stories about {what}. Now I've got my own.",
            "Out of the brush comes {what}. Rare as anything.",
        },
        RareSolo = {
            "Out of nowhere, {what}. A rare one, the kind you hear about.",
            "I found {what}. People hunt for that one for weeks.",
            "{what} was just standing there. So I had a go.",
            "I'd heard stories about {what}. Now I've got my own.",
            "{what} crossed my path. Lucky me. Unlucky {what}.",
            "There it was: {what}. I'd waited for that for days.",
        },
        PvPSolo = {
            "One of theirs, {what}, jumped me out of nowhere.",
            "I crossed paths with {what}. Only one of us walked off.",
            "{what} took me for an easy mark. Wrong.",
            "{what} started it. I ended it.",
            "{what} came at me with steel out. I answered.",
            "{what} thought I'd run. I didn't.",
        },
        PvP = {
            "Then {what} from the other side jumped me.",
            "Ran into {what}, one of theirs. It didn't go their way.",
            "{what} thought I'd be easy. I wasn't.",
            "We crossed paths with {what}. Only one of us walked off.",
            "{what} picked a fight. I finished it.",
            "Some fool called {what} tried their luck.",
        },
        Bosses = {
            "We went through {bosses}, one after another.",
            "{bosses}. We put every one of them down.",
            "{bosses}, in that order. It was a long night.",
            "We fought our way past {bosses}.",
            "{bosses}. I can still hear them roaring.",
            "One by one: {bosses}.",
        },
        BossesSolo = {
            "I went through {bosses}, one after another.",
            "{bosses}. I put every one of them down myself.",
            "I fought my way past {bosses}.",
            "One by one, on my own: {bosses}.",
            "{bosses}. All of them, and only me to face them.",
            "I worked my way through {bosses}. Alone.",
        },
        BossSolo = {
            "Then I found {boss}. Or {boss} found me.",
            "{boss} was waiting for me. Big, ugly and angry.",
            "I stood toe to toe with {boss}.",
            "{boss} nearly did for me.",
            "{boss} and me. Nobody else.",
            "It was me against {boss}. Long odds.",
        },
        Boss = {
            "Then we found {boss}. Or {boss} found us.",
            "{boss} was waiting for us. Big, ugly and angry.",
            "We stood toe to toe with {boss}.",
            "{boss} nearly did for the lot of us.",
            "There's a thing down there called {boss}. Was.",
            "We met {boss}. It didn't go well for {boss}.",
        },
        Elite = {
            "{what} came at me. A real brute.",
            "I took on {what}. Alone. Don't ask me why.",
            "There was {what}, and there was me, and only one way out.",
            "{what} was bigger than anything I'd fought that week.",
            "I fought {what}. It took everything I had.",
            "{what} thought it owned the place. It was wrong.",
        },
        Grind = {
            "I must have put down {count} {what}. I lost track. No, I counted.",
            "{count} {what}, one after another, all day.",
            "By the end I'd killed {count} {what}. They'll remember me.",
            "{what}, {count} of them. My arms still ache.",
            "{count} {what}. I stopped seeing faces after the first twenty.",
            "I cleared out {count} {what}. Somebody had to.",
        },
        Level = {
            "Somewhere in all that, I reached {level}. Felt it in my bones.",
            "That's the day I hit {level}.",
            "By the end of it, I was {level}. Stronger. Older.",
            "I felt something change. Level {level}.",
            "Hit {level} halfway through. Didn't even stop to celebrate.",
            "{level}. That's what it took to get through.",
        },
    },
    Close = {
        Cleared = {
            "We got to {lastboss} in the end. Put it down for good.",
            "{lastboss} fell, and we walked out into the light.",
            "In the end it was us standing over {lastboss}.",
            "Finished it. {lastboss} last of all.",
            "We cleared the lot. {lastboss} included.",
            "By the end, {lastboss} was on the floor and we were laughing.",
            "And {lastboss}? Dead. We made sure.",
            "We did it. All the way to {lastboss}.",
        },
        ClearedSolo = {
            "I got to {lastboss} in the end. Put it down for good.",
            "{lastboss} fell, and I walked out into the light.",
            "In the end it was me standing over {lastboss}.",
            "Done. {lastboss} was the last to fall.",
            "{lastboss} was the last thing standing. Then it wasn't.",
            "When {lastboss} dropped, the whole place went quiet.",
        },
        LeftSolo = {
            "I didn't finish it. Next time.",
            "I got out before it got me. Unfinished business.",
            "I never reached the end. Not yet.",
            "I pulled out early. Sometimes you have to.",
            "It'll still be there. So will I.",
            "Turned back, that day. Lived to tell it.",
        },
        Left = {
            "We didn't finish it. Next time.",
            "We got out before it got us. Unfinished business.",
            "We called it a night before the end. It's still down there, waiting.",
            "Never reached the end. I will.",
            "We left it half done. It bothers me.",
            "We pulled out early. Sometimes you have to.",
        },
        Loot = {
            "And I walked out with {item}. Still have it.",
            "Got {item} out of it. Worth every bruise.",
            "{item}. That's what I came home with.",
            "Best part? {item}. Look at it.",
            "I came away with {item}, so I'm not complaining.",
            "Paid off, though. {item}.",
        },
        Level = {
            "Came out of it {level}, too.",
            "And I was {level} by the time it was over.",
            "Walked in one person, walked out {level}.",
            "{level} by the end. Not a bad day.",
            "I walked out {level}. Felt it in every step.",
            "{level} by the end. Earned the hard way.",
        },
        Companion = {
            "{companion} hasn't stopped going on about it since.",
            "{companion} was no help at all, for the record.",
            "{companion} still won't go near the place.",
            "{companion} slept through the worst of it.",
            "If you ask {companion}, it was all their doing.",
            "{companion} and I don't talk about that day.",
        },
        Road = {
            "Long day. Good day.",
            "I slept well that night.",
            "That's the road for you.",
            "Never a quiet day out there.",
            "I was glad of a fire that night.",
            "Anyway. That's {where} for you.",
        },
    },
}

---------------------------------------------------------------------------
-- Longer tales: the hook before the setup, the first trouble, the turn, and the last word.
-- A story runs Hook, Open, Rising, Middle (the worst moment), Turn (a second moment, or one
-- of these), Close, Coda: 5 to 7 lines. Tokens as above, plus {firstboss}.
---------------------------------------------------------------------------

do
    local P = MonologueEngine.Data.StoryParts
    P.Open.Hook = {
        "Gather round. This one's worth the telling.",
        "Pour another. This takes a while.",
        "You want a real story? Sit down.",
        "I've never told anyone this one properly.",
        "Listen. This happened, every word of it.",
        "Pull your chair in closer.",
        "This is the one I tell when the fire's burning low.",
        "Some days you remember forever. Here's one.",
        "Nobody believes this one. It's true anyway.",
        "Settle in. It starts quiet. It doesn't stay quiet.",
    }
    P.Rising = {
        FirstBoss = {
            "The first real test was {firstboss}. We barely broke a sweat. That should have warned us.",
            "{firstboss} came first. Big, loud, and down before it knew what hit it.",
            "We cut through {firstboss} like it was nothing. We got cocky after that.",
            "{firstboss} went down easy. Too easy. The deeper rooms remembered.",
            "{firstboss} was waiting at the first turn. That was the warm-up.",
            "After {firstboss}, we stopped joking. The air down there changed.",
            "We left {firstboss} on the floor and kept going. Nobody looked back.",
            "{firstboss} was only the doorkeeper. We found that out soon enough.",
        },
        FirstBossSolo = {
            "The first real test was {firstboss}. I barely broke a sweat. That should have warned me.",
            "{firstboss} came first. I put it down before it knew I was there.",
            "I left {firstboss} on the floor and kept going.",
            "{firstboss} was only the doorkeeper. I found that out soon enough.",
            "{firstboss} stood in my way first. Didn't stand long.",
            "{firstboss} came at me, and I knew it would be a long day.",
        },
        Group = {
            "The first rooms went easy. Too easy.",
            "We moved like we'd done it a hundred times. We hadn't.",
            "Somebody pulled too much in the second hall. We got through it, laughing.",
            "The deeper we went, the quieter we got.",
            "By the third room, the torches were burning low and so were our tempers.",
            "We found our rhythm. Shields up, blades out, nobody straying.",
            "Every hall was darker than the last. Nobody said it, but we all felt it.",
            "We kept our heads down and our weapons up, room after room.",
        },
        Solo = {
            "The first rooms were quiet. I didn't trust it.",
            "Every hall was darker than the last.",
            "I kept my head down and my weapon up, room after room.",
            "The deeper I went, the quieter it got.",
            "I could hear things moving in the dark ahead of me.",
            "I took it slow. One room, then the next.",
        },
        Road = {
            "The road was quiet for a while. That never lasts.",
            "I'd been walking since dawn. My feet knew it.",
            "Clouds rolling in, wind picking up. Something was coming.",
            "I stopped to drink from a stream. That's when I heard it.",
            "Nothing but trees and birdsong for miles. Then the birds stopped.",
            "The locals warned me off that stretch. I didn't listen.",
            "I kept to the road, mostly. Mostly.",
            "Long road, heavy pack, and trouble on the wind.",
        },
    }
    P.Turn = {
        Any = {
            "But we got up. We always get up.",
            "That's when it turned. Don't ask me how.",
            "Somebody shouted, somebody charged, and suddenly we were winning.",
            "We should have run. We didn't.",
            "Then the healer found their second wind, and so did we.",
            "We dug in. Shoulder to shoulder. Not one step back.",
            "Everything went quiet for a heartbeat. Then we hit back, hard.",
            "And just when it looked hopeless, it stopped being hopeless.",
        },
        Solo = {
            "But I got up. I always get up.",
            "Then something in me just refused to quit.",
            "I should have run. I didn't.",
            "I dug in. Not one step back.",
            "Everything went quiet for a heartbeat. Then I hit back, hard.",
            "Hopeless? I've heard that word before. Never listened.",
        },
    }
    P.Coda = {
        Any = {
            "And that's why I never turn my back on a quiet room.",
            "I still think about it, some nights.",
            "That's the truth of it. Ask anyone who was there.",
            "Every word true. Mostly.",
            "Anyway. Your turn.",
            "I'd do it again. Tomorrow, even.",
            "They'll sing about it one day. Badly, I expect.",
            "Remember that, next time someone tells you it can't be done.",
        },
        Loot = {
            "I still carry {item}. Every scratch on it is a story.",
            "{item} is the proof, if you doubt me.",
            "Whenever I look at {item}, I'm right back there.",
            "People ask where I got {item}. Now you know.",
            "{item} hangs on my wall now.",
            "I'd show you {item}, but I don't let it out of my sight.",
        },
        Companion = {
            "{companion} still won't let me forget it.",
            "{companion} tells it differently. {companion} is wrong.",
            "{companion} hasn't left my side since.",
            "{companion} was there for all of it. Ask.",
            "Ask {companion}. They'll make it sound worse.",
            "{companion} got the best of the rations that night. Earned it.",
        },
        Death = {
            "{killer} is still out there. We're not done, {killer} and me.",
            "I've not forgotten {killer}. I won't.",
            "One day I'll go back for {killer}. One day soon.",
            "{killer} owes me. I always collect.",
            "{killer} still visits my dreams.",
            "I'll see {killer} again. I'll be ready.",
        },
    }
    -- More vivid takes on the worst moments and the endings
    local function more(section, key, lines)
        local pool = P[section][key]
        for _, line in ipairs(lines) do pool[#pool + 1] = line end
    end
    more("Middle", "Wipe", {
        "I went down {times}. I can still feel the cold of that floor.",
        "I died, ran back, and threw myself at it again. Stubborn as a mule.",
    })
    more("Middle", "Death", {
        "{killer} caught me square and the world went dark. Next thing, the spirit healer's looking down at me.",
        "I fell to {killer}. Hard. I remember the floor coming up to meet me.",
    })
    more("Middle", "CloseCall", {
        "{mob} had me on my knees, blood in my eyes, and I swear I heard the spirit healer clear her throat.",
        "It came down to {mob} and me, both of us bleeding, and only one of us getting up.",
    })
    more("Middle", "Bosses", {
        "{bosses}. Every one of them big enough to fill a hall, and every one of them fell.",
        "We fought {bosses}, one after another, until our arms shook and our shields cracked.",
    })
    more("Middle", "Boss", {
        "{boss} filled the room. Teeth, steel and fury, all of it coming straight at us.",
        "Then {boss}. The ground shook every time it moved.",
    })
    more("Middle", "Rare", {
        "Out of the dark came {what}. The kind of beast you only hear about in taverns.",
        "{what} stepped out in front of me, and every hair on my neck stood up.",
    })
    more("Close", "Cleared", {
        "When {lastboss} finally fell, the whole place went silent. Then somebody laughed, and we all did.",
        "{lastboss} hit the floor with a sound I'll never forget. That was the end of it.",
    })
    more("Close", "Left", {
        "We limped out into the daylight, beaten but breathing. It's still down there, waiting for us.",
        "We left it unfinished. That sort of thing stays with you.",
    })
    more("Close", "Loot", {
        "I walked out of there with {item}, and the weight of it felt like a victory.",
        "And {item}, gleaming in the torchlight. That was mine.",
    })
end

---------------------------------------------------------------------------
-- World-PvP stories: one fight from your journal (the last ten are kept), told as
-- Hook, Open, Rising (who they were), Crisis (the worst of it), Turn (your history with
-- them), End and Coda. Tokens: {foe} their name, {foerace}, {foeclass} ("rogue"), {sub} the
-- subzone (or zone), {where} the zone, {when}, {with} who was with you, {numfoes} how many
-- of them ("three"), {k} / {d} your wins and losses against them so far.
-- A character sheet adds its own with StoryPvP = { End = { Won = {...} } }.
---------------------------------------------------------------------------

MonologueEngine.Data.StoryPvP = {
    Hook = {
        "You want a real story? Not a dungeon. Out in the open.",
        "This one's from the road. The road's where the good ones happen.",
        "Ever met one of theirs out in the wild? Let me tell you about the last time.",
        "There's no dungeon in this one. Just two people who couldn't walk away.",
        "Listen. I've got a fresh one. The bruises haven't faded yet.",
        "Pull up a seat. This is about the other side.",
        "I'll tell you about {foe}. You'll want to remember the name.",
        "Out in {where}, {when}. Here's how it went.",
    },
    Open = {
        Alone = {
            "{when}, I was in {sub}, in {where}. On my own, minding my own business.",
            "I was out in {sub}, {when}. Quiet road. Too quiet.",
            "Just me, out past {sub}, {when}. I should've stayed in town.",
            "{when}, I'm crossing {where} on my own. Somewhere near {sub}.",
            "I'd stopped near {sub} to catch my breath, {when}.",
            "Picture {sub}, {when}. Me, a long road, and nobody else. I thought.",
        },
        Allies = {
            "{when}, {with} and I were out near {sub}, in {where}.",
            "We were crossing {where} {when}, me and {with}, near {sub}.",
            "{when}, {with} and I had just made camp near {sub}.",
            "Out in {sub} with {with}, {when}. Good company. Bad timing.",
            "{when}. {with} at my side, {sub} ahead of us.",
            "Me and {with}, {when}, taking the long way through {where}.",
        },
        Outnumbered = {
            "{when}, I was alone in {sub}. They weren't.",
            "{where}, {when}. Me on one side. {numfoes} of them on the other.",
            "I was by myself near {sub}, {when}. Then I wasn't. Then I really wasn't.",
            "Ever been jumped by {numfoes} at once? {sub}, {when}. I have.",
            "{when}, out in {sub}. One of me. {numfoes} of them. You can see where this is going.",
            "{sub}, {when}. I counted them as they came over the hill. I stopped at {numfoes}.",
        },
    },
    Rising = {
        Any = {
            "That's when {foe} turned up: {afoerace} {foeclass}, in no mood to talk.",
            "Out of nowhere, {foe}. A {foeclass}. One of theirs.",
            "I saw the banner first. Then the {foerace}. Then the weapon.",
            "{foe}, {afoerace} {foeclass}, came straight for me.",
            "{afoerace} came over the rise. {foe}, I learned later.",
            "Then {foe} showed up. A {foeclass} with something to prove.",
        },
        Class = {
            ROGUE = { "Out of nowhere, {afoerace} rogue. {foe}. Stealthed, of course.", "I felt the knife before I saw the {foerace}. {foe}, a rogue.", "{foe} came out of the shadows. Rogues always do.", "One moment, nothing. The next, a rogue called {foe} at my back.",
                "Poison on the blade, {foe} in the shadows.", "I never heard {foe} coming. Rogues never make a sound." },
            MAGE = { "{afoerace} mage, {foe}, froze me to the spot before I'd even drawn.", "{foe}, a mage. The air went cold. Then it went on fire.", "First the frost, then the {foerace}. A mage named {foe}.", "{foe} blinked in from nowhere, hands already glowing.",
                "A mage called {foe}, and the ground under me turned to ice.",
                "Fireball first, questions never. {foe}, a mage." },
            WARRIOR = { "{afoerace} warrior came charging out of nowhere. {foe}.", "{foe}, a warrior, all shield and fury.", "I heard the war cry before I saw {foe}. A warrior, of course.", "{afoerace} with an axe as big as me. {foe}.",
                "{foe} came on like a battering ram. A warrior.",
                "A warrior, {foe}, shouting loud enough to wake the dead." },
            HUNTER = { "An arrow hit the tree next to my head. A hunter called {foe}.", "First the pet. Then the arrows. Then {foe}, {afoerace} hunter.", "{foe} and their beast had been tracking me for a while, I reckon.", "A hunter, {foe}, picking me off from the ridge.",
                "{foe}'s pet found me first. {foe} wasn't far behind.",
                "Traps in the grass. A hunter, {foe}, waiting." },
            PRIEST = { "{afoerace} priest, {foe}. I thought it'd be easy. It wasn't.", "{foe}, a priest. Every time I hit them, they healed it.", "Shadow and light, both coming from one {foerace}. {foe}.", "A priest called {foe}, and the sort of scream that makes your legs run on their own.",
                "{foe} the priest prayed. Then the pain started.", "A priest named {foe}, wrapped in shields." },
            WARLOCK = { "A warlock, {foe}, with a demon at their heel.", "{foe}, {afoerace} warlock. The air smelled of sulphur.", "First the curse, then the fear, then {foe}.", "A warlock called {foe} and an imp with a nasty laugh.",
                "Shadow bolts from the trees. {foe}, a warlock.", "{foe} had a voidwalker in front and curses behind." },
            SHAMAN = { "{afoerace} shaman, {foe}, and a ring of totems.", "{foe}, a shaman. Lightning, then an earthquake of a hit.", "Totems went down around me. A shaman called {foe}.", "{foe} called the storm down on me. A shaman. Of course.",
                "{foe} the shaman, with wolves at their side.", "Lightning out of a clear sky. A shaman, {foe}." },
            DRUID = { "A druid, {foe}. Bear one moment, cat the next.", "{foe}, {afoerace} druid. Roots around my ankles before I knew it.", "A druid called {foe}. I couldn't tell which animal to hit.", "{foe} came out of the grass as a cat. Then they were a tree. Then they were a problem.",
                "More animal than person, {foe}. A druid.", "{foe} the druid. Roots, claws and moonfire." },
            PALADIN = { "A paladin, {foe}, shining like a lantern.", "{foe}, {afoerace} paladin. Hammer, then a bubble, then the hammer again.", "A paladin called {foe}. Every time I had them, they healed.", "{foe} came at me in plate, glowing and smug.",
                "{foe}, a paladin, praying and hitting at once.",
                "{foe}, and that bubble. Always the bubble with paladins." },
        },
    },
    Crisis = {
        Outnumbered = {
            "{numfoes} of them. One of me. I did the sums and didn't like them.",
            "They came from every side. I stopped counting at {numfoes}.",
            "I had my back to a tree and {numfoes} of them in front.",
            "{numfoes} against one. Hardly fair. On them, I mean.",
            "Every time I turned, there was another one.",
            "I fought {numfoes} of them, and I won't pretend it was pretty.",
        },
        Overlevel = {
            "{foe} was a good deal stronger than me. Years ahead, I'd say.",
            "Way above me, {foe} was. Every hit felt like a falling wall.",
            "I should never have been able to stand up to {foe}. I tried anyway.",
            "Outclassed. Badly. I knew it from the first hit.",
            "They were stronger, faster and better geared. I had stubbornness.",
            "Picking on someone their own size wasn't in {foe}'s plans.",
        },
        Underlevel = {
            "{foe} was half my size, in every way that counts. Brave, though.",
            "They had no business picking that fight. They picked it anyway.",
            "{foe} must have been new. Nobody told them who to leave alone.",
            "Little one. Lots of nerve. Not much else.",
            "I nearly felt bad. Nearly.",
            "Bold of {foe}. Very bold. Not clever.",
        },
        Close = {
            "{foe} had me down to a sliver. I could see the spirit healer.",
            "It went back and forth. Every hit could have been the last.",
            "I was out of tricks and nearly out of blood.",
            "One more hit either way would have settled it.",
            "My hands were shaking by the end.",
            "Neither of us would give an inch.",
        },
        Even = {
            "Evenly matched. That's the worst kind of fight.",
            "Hit for hit, we were the same. For a while.",
            "It was a proper duel. No tricks, no help.",
            "We circled each other like dogs in the street.",
            "Fair fight. Rare, out there.",
            "Blade on blade, neither of us backing off.",
        },
    },
    Turn = {
        First = {
            "Never seen {foe} before. Didn't know what they could do.",
            "First time we'd met. I learned a lot, very quickly.",
            "A stranger, and they fought like they'd been waiting for me.",
            "I didn't know the name then. I do now.",
            "A new face. Not a friendly one.",
            "I'd never fought {foe}. I've thought about them every day since.",
        },
        Rematch = {
            "We'd met before. {k} to {d}, if you're counting. I was.",
            "Not our first fight. {foe} remembered me. I remembered them.",
            "Second time round. Neither of us had forgotten.",
            "This was a rematch, and we both knew it.",
            "We'd danced before. Same steps, different ending.",
            "{foe} hadn't changed. I had.",
        },
        Nemesis = {
            "{foe} and me go back a long way. {k} to {d}, all told.",
            "We've fought so often I know their stance better than my own.",
            "This wasn't a fight. It was a chapter.",
            "{foe}. Again. Always {foe}.",
            "Every time we meet, it gets uglier.",
            "We know each other too well, {foe} and me.",
        },
        Revenge = {
            "Last time, {foe} had put me in the dirt. Not this time.",
            "I owed {foe} one. I'd been waiting.",
            "I remembered the last time. So did my fists.",
            "Revenge, plain and simple. I'm not proud. I'm a bit proud.",
            "I'd waited a long time for that rematch.",
            "Payback. Sweet as honey.",
        },
        Allies = {
            "{with} saw what was happening and came running.",
            "Then {with} piled in, and it was a different fight.",
            "{with} had my back. Good thing, too.",
            "It turned when {with} got stuck in.",
            "Two of us, then. The odds looked better.",
            "{with} came in swinging. Bless them.",
        },
    },
    End = {
        Won = {
            "{foe} went down, and I didn't stay to gloat. Much.",
            "In the end, {foe} hit the ground and I was still standing.",
            "{foe} fell. I sat down on a rock and laughed.",
            "I won. {foe} went back to their graveyard. I went to the inn.",
            "{foe} won't take that road again in a hurry.",
            "The last hit was mine. That's all that matters.",
        },
        WonClose = {
            "I won. Barely. I had to sit down for an hour after.",
            "{foe} fell, and I fell right after, only sideways and not dead.",
            "I won with nothing left. Not a scrap.",
            "Somehow I was the one still standing. I don't know how.",
            "A hair's breadth. That's what it came down to.",
            "{foe} dropped. So did my shoulders.",
        },
        Lost = {
            "I went down. They stood over me a while. I'll remember that.",
            "{foe} won. I'm not going to dress it up.",
            "I lost. Woke up at the graveyard with my pride in pieces.",
            "{foe} put me in the dirt and rode off.",
            "Not my day. Very much {foe}'s day.",
            "I didn't win that one. The next one, though.",
        },
    },
    Coda = {
        Won = {
            "{foe} knows my name now. Good.",
            "If you see {foe}, tell them I'm still around.",
            "That's {k} to {d} now. I keep count.",
            "I'd do it again. I probably will.",
            "{foe} won't forget me in a hurry.",
            "Good fight, though. I'll give {foe} that.",
        },
        Lost = {
            "{foe}'s on my list now. Near the top.",
            "That's {k} to {d}. It won't stay that way.",
            "Next time I see {foe}, it ends differently.",
            "I've been practising since. Just saying.",
            "I've got a long memory for faces.",
            "Somewhere out there, {foe} is still laughing. Not for long.",
        },
    },
}

-- More detail in adventure stories, and more variety in every piece
do
    local P = MonologueEngine.Data.StoryParts
    local function more(list, lines) for _, line in ipairs(lines) do list[#list + 1] = line end end
    P.Middle.AllyFell = {
        "{ally} went down to {allyby}. I'll not forget the sound.",
        "We lost {ally} to {allyby}. Just for a moment, but a long moment.",
        "{allyby} caught {ally} cold. I dragged them back behind a pillar.",
        "{ally} fell. I was next to them. It should've been me.",
        "{allyby} put {ally} on the floor. That made it personal.",
        "When {ally} went down, everything went quiet for a heartbeat.",
    }
    P.Middle.Saved = {
        "I died in there. {rezzer} brought me back. I owe them a drink.",
        "{rezzer} raised me off the floor. Twice the friend I deserve.",
        "I was a ghost for a bit. {rezzer} fixed that.",
        "If it weren't for {rezzer}, I'd still be walking back from the graveyard.",
        "{rezzer} hauled me back to my feet. Never been so glad to see anyone.",
        "Down I went. Up I came, thanks to {rezzer}.",
    }
    -- {rescuer}: who took the most off you; {rescuee}: who you took the most off; {rescues}: how many
    P.Middle.SavedMe = {
        "Every time something came for me, {rescuer} dragged it off. That's {rescues} I owe them.",
        "I'd have been flattened if not for {rescuer}. They pulled {rescues} beasts off me.",
        "Whatever I upset, {rescuer} took off me. That happened {rescues} times.",
        "Nothing stayed on me long. {rescuer} saw to that, {rescues} times over.",
        "Remind me to buy {rescuer} a round. They pulled {rescues} things off me in there.",
        "Things kept going for me, and {rescuer} kept taking them away. I counted {rescues}.",
    }
    P.Middle.SavedThem = {
        "Everything in there wanted {rescuee}. I pulled {rescues} of them off.",
        "I peeled {rescues} beasts off {rescuee} that day. Still waiting on a proper thanks.",
        "Some folk just get noticed. {rescuee} is one. I made sure the noticing came to me.",
        "I lost count of how often I shouted something off {rescuee}. Well, {rescues} times.",
        "My job was keeping things off {rescuee}. I did it {rescues} times, and they lived.",
        "Whatever went for {rescuee}, I made it turn round and look at me.",
    }
    P.Middle.Long = {
        "We were down there {hours}. My legs still remember.",
        "{hours}, start to finish. The torches burned out twice.",
        "It took {hours}. Felt like a week.",
        "By the time we were done, {hours} had gone by.",
        "{hours} in the dark. You lose track of everything.",
        "We went in at dusk. {hours} later, we were still going.",
    }
    more(P.Open.Hook, {
        "Put the kettle on. This is a long one.",
        "I'll tell it once, and you'll want to hear it twice.",
        "This happened. I've got the scars to prove it.",
        "Some stories get better each time. This one doesn't need to.",
        "I swore I'd never tell this one. I'm telling it anyway.",
        "Gather in. Mind the fire.",
    })
    more(P.Open.DungeonGroup, {
        "{when}, the door of {where} shut behind {with} and me.",
        "{with} said it'd be quick. {where}, {when}. It wasn't quick.",
        "Me and {with}, {when}, torches up, down into {where}.",
        "{when}, {with} and I went through the gates of {where}.",
    })
    more(P.Open.Road, {
        "{when}, out in {where}, the road went quiet. Never trust a quiet road.",
        "I was in {where} {when}, looking for nothing in particular. Found it.",
        "{where}, {when}. Sun out, birds singing. It didn't last.",
        "Out in {where}, {when}. I'd only stopped to fill my water skin.",
    })
    more(P.Middle.Death, {
        "{killer} caught me square. Everything went grey.",
        "I never even saw {killer} coming. That's the worst of it.",
        "{killer} took me apart. Thoroughly. Professionally.",
        "One hit from {killer} and I was a ghost.",
    })
    more(P.Middle.Boss, {
        "{boss} filled the whole room. Every bit of it angry.",
        "We heard {boss} long before we saw it.",
        "{boss} turned round, and I forgot every plan I ever had.",
        "Then came {boss}, and the floor shook.",
    })
    more(P.Middle.Rare, {
        "{what} stepped out of the trees like it owned the place.",
        "Rare as hen's teeth, {what}. And twice as bitey.",
        "I'd heard tavern stories about {what}. The stories undersold it.",
        "{what} was standing in the road, waiting for someone stupid. That was me.",
    })
    more(P.Middle.CloseCall, {
        "{mob} nearly had me. I still don't know how I got up.",
        "Against {mob}, I was running on nothing but spite.",
        "{mob} kept coming. I kept bleeding. Somehow I won.",
        "I lay there after {mob} fell, just breathing.",
    })
    more(P.Close.Cleared, {
        "{lastboss} hit the floor, and somebody started singing. Badly.",
        "When {lastboss} went down, I sat on the steps and didn't move for an age.",
        "We stood over {lastboss} and nobody said anything for a while.",
        "{lastboss} fell. The place went silent. Then we all started laughing.",
    })
    more(P.Close.Left, {
        "We didn't make it to the end. Not that time.",
        "We turned back. No shame in it. Some shame in it.",
        "We left with what we had. It's still down there.",
        "We called it before it called us. Next time.",
    })
    more(P.Close.Road, {
        "I made camp that night and slept with one eye open.",
        "That's the road. You never know what's round the bend.",
        "I got to town by dark. Just.",
        "Long day. I'd do it again.",
    })
    more(P.Coda.Any, {
        "I tell it a bit differently every time. It was worse than I make it sound.",
        "Anyone who says it didn't happen wasn't there.",
        "And that's why I always carry a spare bandage.",
        "Ask me again tomorrow and I'll tell you a different one.",
        "That's my story. What's yours?",
        "I'll drink to that one. I'll drink to most of them.",
    })
end
