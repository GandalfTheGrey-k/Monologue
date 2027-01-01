--[[
    Monologue Engine: pick from three lines (the keybind, or /mono pick).

    Greet, Say something and Taunt each choose a line exactly as their buttons would, but
    while Engine.State.Choosing is set nothing is said: GetShuffledLine only looks at the top
    card, and Speak (Core) stops once the line has its accent and names filled in and hands it
    back here. Engine.State is put back afterwards, so looking costs nothing: no cooldown, no
    used line, no message to your group.

    SayChoice says one of them: the very text that was shown, from a click or key press.
    The window is in Monologue_UI.lua (UI:ToggleChoices).
--]]

local Engine = MonologueEngine
local Tune = Engine.Tune
local Clean = Engine.Clean
local SAFE = Engine.Safe

Tune.CHOICES = 3
Tune.CHOICE_TRIES = 30
Tune.CHOICE_CANT = { stealth = "stealthed", afk = "you're away", dead = "you're dead", ooc = "out of character" }
Tune.CHOICE_LABELS = { Greet = "Greet", Say = "Say", Taunt = "Taunt" }

-- Who you have targeted, to notice when it changes
function Engine:ChoiceTarget()
    if not SAFE.UnitExists("target") then return "none" end
    return Clean(SAFE.UnitGUID("target")) or Clean(SAFE.UnitName("target")) or "unknown"
end

-- One line as the given button would choose it, or nil. taken: lines not to offer again.
function Engine:PeekLine(mode, taken)
    local state, before = self.State, {}
    for key, value in pairs(state) do before[key] = value end
    local breath = self.Cooldowns.GlobalBreath
    local choosing = { taken = taken }
    state.Choosing = choosing
    state.TauntedAt, state.FigureSpokeAt = nil, nil   -- a press a moment ago doesn't matter yet
    if mode == "Greet" then self:Try("PeekLine", self.GreetNow, self)
    elseif mode == "Taunt" then self:Try("PeekLine", self.TauntNow, self, true)
    else self:Try("PeekLine", self.SaySomething, self) end
    for key in pairs(state) do
        if before[key] == nil then state[key] = nil end
    end
    for key, value in pairs(before) do state[key] = value end
    self.Cooldowns.GlobalBreath = breath
    if choosing.line then taken[choosing.line] = true end
    local choice = choosing.result
    if not choice then return nil end
    choice.mode, choice.deck, choice.line = mode, choosing.deck, choosing.line
    return choice
end

-- Up to three lines, all different: one each from Greet, Say something and Taunt where they
-- fit, the rest from whichever of them has more to say
function Engine:ChooseLines()
    local list = {}
    if not MonologueDB or not MonologueCharDB or MonologueDB.enabled == false then return list end
    local taken, shown, misses = {}, {}, {}
    local function try(mode)
        local choice = self:PeekLine(mode, taken)
        if not choice then
            misses[mode] = (misses[mode] or 0) + 1
            return
        end
        if not shown[choice.text] and #list < Tune.CHOICES then
            shown[choice.text] = true
            list[#list + 1] = choice
        end
    end
    -- Round and round until there are three. A button that keeps finding nothing is left out
    -- (two goes: a line can also be passed over by chance).
    local order = { "Greet", "Say", "Taunt" }
    for i = 0, Tune.CHOICE_TRIES - 1 do
        local mode = order[i % #order + 1]
        if (misses[mode] or 0) < 2 then try(mode) end
        if #list >= Tune.CHOICES then break end
    end
    return list
end

-- Says a line from ChooseLines. Call it only from a click or key press. Returns true when it
-- went out, or false and why ("wait" when it's too soon after the last line).
function Engine:SayChoice(choice)
    if type(choice) ~= "table" or type(choice.text) ~= "string" then return false, "nothing" end
    local wait = self:PublicSendWait()
    if wait > 0 then
        self.Print(string.format("Next line in %d second%s.", math.ceil(wait), math.ceil(wait) == 1 and "" or "s"))
        return false, "wait"
    end
    local state = self.State
    local said = choice.state
    self.Cooldowns.GlobalBreath = 0
    for key, value in pairs(said) do state[key] = value end
    state.ExplicitLine = true
    state.FinalText = choice.text
    local okSpeak, ok, why = self:Try("SayChoice", self.Speak, self, choice.template, choice.chatType, choice.unit, choice.cooldown,
        choice.emote, true)
    state.FinalText, state.ExplicitLine = nil, nil
    for key in pairs(said) do state[key] = nil end
    if not (okSpeak and ok) then
        local cant = okSpeak and Tune.CHOICE_CANT[why]
        if cant then self.Print("You can't speak while " .. cant .. ".") end
        return false, cant and "cant" or why
    end

    -- What the button itself would have noted
    local now = GetTime()
    if choice.deck then self:UseLine(choice.deck, choice.line) end
    local key = type(choice.cooldown) == "table" and choice.cooldown.key or ""
    if key == "Taunt_Manual" then
        state.TauntedAt = now
    elseif key == "Greet_Manual" and SAFE.UnitExists("target") and SAFE.UnitIsPlayer("target") then
        local who = Clean(SAFE.UnitGUID("target"))
        if who and type(state.GreetedAt) == "table" then state.GreetedAt[who] = now end
        self:Try("NoteGreeted", self.NoteGreeted, self, self.ShortName(SAFE.UnitName("target")))
    end
    if choice.mode == "Say" and SAFE.UnitAffectingCombat("player") then self:Try("NoteFightLine", self.NoteFightLine, self, nil, nil) end
    return true
end

-- A line said without drawing it: out of its deck, and remembered like any other
function Engine:UseLine(key, line)
    local deck = self.ShuffledPools[key]
    if type(deck) == "table" then
        for i = #deck, 1, -1 do
            if deck[i] == line then table.remove(deck, i); break end
        end
    end
    self:NoteLineDrawn(key, line)
end
