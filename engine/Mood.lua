--[[
    Monologue Engine: a mood that drifts with how the day is going.

    Only when the mood is set to "Let it drift" (/mono mood drift, or the mood menus). Then
    Engine:GetMood (Core) asks DriftingMood, and the mood's lines (situations/Moods.lua),
    chattiness and "My mood is..." rules all work as if you had picked it yourself.

    Things that happen add points to one of the four moods (Tune.MOOD_EVENTS); points halve
    every Tune.MOOD_HALF_LIFE seconds. The strongest mood shows while it has enough points, a
    change waits at least Tune.MOOD_MIN_HOLD seconds, and with nothing happening a strong
    mood has worn off after about twenty minutes.

    MonologueCharDB.MoodDrift = { scores = { [mood] = n }, at, mood, since, why } (wall clock,
    so it carries over a reload and wears off while you're away).
--]]

local Engine = MonologueEngine
local Tune = Engine.Tune

Tune.MOOD_HALF_LIFE = 400
Tune.MOOD_MAX_POINTS = 8      -- 8 points wear down to 1 in three half-lives: 20 minutes
Tune.MOOD_START = 3           -- points a mood needs to take over
Tune.MOOD_KEEP = 1            -- below this it's gone
Tune.MOOD_MIN_HOLD = 300      -- seconds between changes
Tune.MOOD_LONG_ROAD = 5400    -- seconds without a rest before the road wears you down
Tune.MOOD_EVENTS = {
    death     = { mood = "Weary", points = 4, why = "you died" },
    road      = { mood = "Weary", points = 4, why = "a long time without rest" },
    rest      = { mood = "Cheerful", points = 3, why = "a rest" },
    meal      = { mood = "Cheerful", points = 1.5, why = "something to eat or drink" },
    level     = { mood = "Cheerful", points = 7, why = "a new level" },
    loot      = { mood = "Cheerful", points = 4, why = "a good find" },
    kill      = { mood = "Fierce", points = 0.8, why = "a run of kills" },
    boss      = { mood = "Fierce", points = 6, why = "a boss down" },
    allydeath = { mood = "Grim", points = 4, why = "someone in your group died" },
    rival     = { mood = "Grim", points = 5, why = "an enemy player got the better of you" },
}

local function Now()
    return (GetServerTime and GetServerTime()) or time()
end

function Engine:MoodDrifts()
    return type(MonologueCharDB) == "table" and MonologueCharDB.Mood == "Drift"
end

-- The saved drift with its points worn down to now
local function Drift()
    local d = MonologueCharDB.MoodDrift
    if type(d) ~= "table" or type(d.scores) ~= "table" then
        d = { scores = {}, at = Now() }
        MonologueCharDB.MoodDrift = d
    end
    local now = Now()
    local passed = math.max(0, now - (tonumber(d.at) or now))
    if passed > 0 then
        local left = 0.5 ^ (passed / Tune.MOOD_HALF_LIFE)
        for mood, n in pairs(d.scores) do
            n = (tonumber(n) or 0) * left
            d.scores[mood] = n > 0.05 and n or nil
        end
    end
    d.at = now
    if d.mood and (d.scores[d.mood] or 0) < Tune.MOOD_KEEP then d.mood, d.why = nil, nil end
    return d, now
end

-- mood, why: how your character feels now, or nil for their normal self
function Engine:DriftingMood()
    if not self:MoodDrifts() then return nil end
    local d = Drift()
    return d.mood, d.why
end

-- Something happened (a Tune.MOOD_EVENTS key)
function Engine:MoodEvent(what)
    if not self:MoodDrifts() then return end
    local event = Tune.MOOD_EVENTS[what]
    if not event then return end
    local d, now = Drift()
    local scores = d.scores
    scores[event.mood] = math.min(Tune.MOOD_MAX_POINTS, (scores[event.mood] or 0) + event.points)
    if d.mood == event.mood then d.why = event.why; return end
    -- The strongest mood takes over, but not straight after the last change
    local top, most = nil, 0
    for _, mood in ipairs(Tune.MOOD_ORDER) do
        if (scores[mood] or 0) > most then top, most = mood, scores[mood] end
    end
    if top ~= event.mood or most < Tune.MOOD_START then return end
    if now - (tonumber(d.since) or 0) < Tune.MOOD_MIN_HOLD then return end
    d.mood, d.why, d.since = top, event.why, now
    self:Debug("mood: " .. top .. " (" .. event.why .. ")")
end

-- After a fight: the kill, and how long you've been on the road
function Engine:MoodAfterFight(killed)
    if not self:MoodDrifts() then return end
    if killed then self:MoodEvent("kill") end
    local d, now = Drift()
    d.rested = tonumber(d.rested) or now
    if now - d.rested >= Tune.MOOD_LONG_ROAD then
        d.rested = now - Tune.MOOD_LONG_ROAD / 2   -- again in three quarters of an hour
        self:MoodEvent("road")
    end
end

function Engine:MoodRested()
    if not self:MoodDrifts() then return end
    local d, now = Drift()
    d.rested = now
    self:MoodEvent("rest")
end
