--[[
    Monologue Engine: awareness of where you are and what you're doing.
    Loaded right after Monologue_Core.lua. Everything here is an Engine: method or a Tune
    field; the main chunk has only the few locals below.

    Engine:Context() (Core) gets four more readings from AddAwareness:
      c.territory   "Friendly", "Hostile", "Contested" or "Sanctuary" (whose land this is)
      c.landmark    the subzone, when zones/Places.lua has lines for it
      c.raid        the raid you're in (dungeons/Raids.lua), by its key
      c.quest       the quest you're on (below), or nil
    ContextPool (Core) asks AwarenessOptions for the zone, landmark and territory slices.

    Quests: the quest log is read through guarded calls (both the old GetQuestLogTitle API
    and C_QuestLog). The quest you're on is the last one you made progress on, else one in
    the log for the zone you're in. Lines come from situations/Quests.lua: a quest's own
    (Named) first, then lines for any quest of that kind (Generic).

    NPCs: a friendly NPC you target is a "figure" (like a leader), so Greet, Say something
    and Taunt all speak to it: a notable NPC by name (situations/NPCs.lua: NotableNPCs) or
    any NPC by its role (innkeeper, flight master, trainer, guard...), read from its tooltip.
--]]

local Engine = MonologueEngine
-- Game calls that may return secret values (Monologue_Core.lua: Engine.Safe)
local SAFE = MonologueEngine and MonologueEngine.Safe or _G
local UnitAffectingCombat, UnitCanAttack, UnitClass, UnitExists, UnitFactionGroup, UnitIsDeadOrGhost, UnitIsPlayer, UnitName = SAFE.UnitAffectingCombat, SAFE.UnitCanAttack, SAFE.UnitClass, SAFE.UnitExists, SAFE.UnitFactionGroup, SAFE.UnitIsDeadOrGhost, SAFE.UnitIsPlayer, SAFE.UnitName
local Tune = Engine.Tune
local Clean = Engine.Clean
local UsablePool = Engine.UsablePool

---------------------------------------------------------------------------
-- Territory: whose land you're standing on
---------------------------------------------------------------------------
Tune.TERRITORY_FROM_API = { friendly = "Friendly", hostile = "Hostile", contested = "Contested",
    sanctuary = "Sanctuary", combat = "Contested", arena = "Contested" }

function Engine:Territory(zone, subzone)
    -- Goblin towns and the like: neutral, whatever the zone around them is
    if subzone and (self.Data.NeutralTowns or {})[subzone] then return "Sanctuary" end
    if type(GetZonePVPInfo) == "function" then
        local ok, pvpType = pcall(GetZonePVPInfo)
        local mapped = ok and Tune.TERRITORY_FROM_API[Clean(pvpType) or ""]
        if mapped then return mapped end
    end
    -- No answer from the client (or a PvE realm that gives none): the zone table
    local owner = (self.Data.ZoneFaction or {})[zone or ""]
    if owner == "Sanctuary" or owner == "Contested" then return owner end
    if owner == "Alliance" or owner == "Horde" then
        local mine = Clean(UnitFactionGroup("player"))
        if mine ~= "Alliance" and mine ~= "Horde" then return nil end
        return owner == mine and "Friendly" or "Hostile"
    end
    return nil
end

-- Called by Engine:Context with its fresh reading
function Engine:AddAwareness(c)
    if c.instance then
        if c.instance == "raid" then c.raid = self:CurrentRaid() end
    else
        c.territory = self:Territory(c.zone, c.subzone)
        local place = (self.Data.Places or {})[c.zone or ""]
        local subs = type(place) == "table" and place.Subzones
        if type(subs) == "table" and c.subzone and c.subzone ~= "" and type(subs[c.subzone]) == "table" then
            c.landmark = c.subzone
        end
    end
    if self:QuestLinesOn() then c.quest = self:CurrentQuest(c.zone) end
end

---------------------------------------------------------------------------
-- Zone, landmark and territory lines in the moment pool (Engine:ContextPool)
---------------------------------------------------------------------------
Tune.CONTEXT_WEIGHTS.zone = 1.5         -- the zone's (or the landmark's) own lines
Tune.CONTEXT_WEIGHTS.territory = 0.5    -- whose land this is
Tune.LANDMARK_ZONE_LINES = 3          -- a few of the zone's own lines join a landmark's deck

-- Who you are, for deck keys and layers: faction, race, class
function Engine:WhoAmI()
    local active = self.ActiveContext or {}
    local class = active.class
    if not class then
        local _, file = UnitClass("player")
        class = Clean(file)
    end
    return Clean(UnitFactionGroup("player")), active.race, class
end

-- One entry's lines for a kind (Idle, Greet), with its faction, race and class layers.
-- entry = { Idle = {...}, Greet = {...}, Alliance = {...}, Horde = {...}, Races = {...},
-- Classes = {...} }; the faction, race and class layers are Idle lines.
function Engine:AwareLayers(entry, kind, faction, race, class)
    if type(entry) ~= "table" then return { n = 0 } end
    local idle = kind == "Idle"
    local function sub(t, k) return type(t) == "table" and k and t[k] or nil end
    return {
        entry[kind],
        idle and (faction == "Alliance" or faction == "Horde") and entry[faction] or nil,
        idle and sub(entry.Races, race) or nil,
        idle and sub(entry.Classes, class) or nil,
        n = 4,
    }
end

function Engine:AwarenessOptions(kind, c, option, W)
    if c.instance or (kind ~= "Idle" and kind ~= "Greet") then return end
    local faction, race, class = self:WhoAmI()
    local who = tostring(faction) .. "_" .. tostring(race) .. "_" .. tostring(class)
    local place = (self.Data.Places or {})[c.zone or ""]
    if type(place) == "table" then
        if c.landmark then
            local spot = place.Subzones[c.landmark]
            local layers = self:AwareLayers(spot, kind, faction, race, class)
            layers.n = layers.n + 1
            layers[layers.n] = { pool = place[kind], cap = Tune.LANDMARK_ZONE_LINES }
            local deck, pool = self:MixedPool("Landmark_" .. c.zone .. "_" .. c.landmark .. "_" .. kind .. "_" .. who, layers)
            option(W.zone, deck, pool, "landmark: " .. c.landmark)
        else
            local deck, pool = self:MixedPool("Area_" .. c.zone .. "_" .. kind .. "_" .. who,
                self:AwareLayers(place, kind, faction, race, class))
            option(W.zone, deck, pool, "zone: " .. c.zone)
        end
    end
    -- Whose land: not in a capital or an inn, which have their own lines
    if c.territory and c.place ~= "City" and c.place ~= "Inn" then
        local entry = (self.Data.TerritoryLines or {})[c.territory]
        local deck, pool = self:MixedPool("Territory_" .. c.territory .. "_" .. kind .. "_" .. who,
            self:AwareLayers(entry, kind, faction, race, class))
        option(W.territory, deck, pool, "territory: " .. c.territory:lower())
    end
end

---------------------------------------------------------------------------
-- Raids (dungeons/Raids.lua): entering one, and lines while inside
---------------------------------------------------------------------------
function Engine:CurrentRaid()
    local _, instanceType = IsInInstance()
    if Clean(instanceType) ~= "raid" then return nil end
    local raids = self.Data.Raids
    if type(raids) ~= "table" then return nil end
    local names = { GetInstanceInfo and Clean((GetInstanceInfo())) or false, Clean(GetRealZoneText()) or false }   -- false, not nil: ipairs stops at nil
    for _, name in ipairs(names) do
        if type(name) == "string" and name ~= "" then
            if raids[name] then return name, raids[name] end
            local lower = name:lower()
            for key, raid in pairs(raids) do
                if key:lower() == lower then return key, raid end
                for _, alias in ipairs(type(raid.aliases) == "table" and raid.aliases or {}) do
                    if type(alias) == "string" and alias:lower() == lower then return key, raid end
                end
            end
        end
    end
    return nil
end

-- deckKey, pool for the raid you're in (kind: Enter or Inside), or nil
function Engine:RaidPool(kind)
    local key, raid = self:CurrentRaid()
    if not key then return nil end
    local faction, race, class = self:WhoAmI()
    local function sub(t, k) return type(t) == "table" and k and t[k] or nil end
    -- The faction, race and class lines are Inside lines
    local inside = kind == "Inside"
    return self:MixedPool("Raid_" .. key .. "_" .. kind .. "_" .. tostring(faction) .. "_" .. tostring(race)
        .. "_" .. tostring(class), {
        raid[kind],
        inside and (faction == "Alliance" or faction == "Horde") and raid[faction] or nil,
        inside and sub(raid.Races, race) or nil,
        inside and sub(raid.Classes, class) or nil,
        n = 4,
    })
end

-- Zoning into a raid: a line (held for your next key press, like a dungeon's)
Tune.RAID_ENTER_CHANCE = 0.6
function Engine:OnRaidEnter()
    local key = self:CurrentRaid()
    if not key then return false end
    local deck, pool = self:RaidPool("Enter")
    if not pool then return false end
    self.State.SituationTokens = { dungeon = key }
    local ok, spoke = self:Try("ProcessTrigger", self.ProcessTrigger, self, Tune.IDENTITY_MOMENT_TIER, "Raid_Enter",
        pool, Tune.RAID_ENTER_CHANCE, nil, nil, nil, nil)
    self.State.SituationTokens = nil
    return ok and spoke and true or false
end

---------------------------------------------------------------------------
-- Quests: the log, the quest you're on, and their lines (situations/Quests.lua)
---------------------------------------------------------------------------
Tune.QUEST_ACCEPT_WAIT = 0.7          -- seconds after taking a quest before its line
Tune.QUEST_SCAN_GAP = 2               -- seconds between quest log reads
Tune.QUEST_PROGRESS_WINDOW = 900      -- a quest you just made progress on stays "current"
Tune.SAY_SOMETHING_QUEST_SHARE = 0.25 -- Say something, out of a fight: about your quest
Tune.QUEST_TARGET_SHARE = 0.5         -- Taunt or Say something at a creature your quest wants
Tune.QUEST_NAMED_SHARE = 0.7          -- a quest with its own lines: those, most of the time
Tune.MOMENTS.QuestAccept = { chance = 0.35, cooldown = 600 }
Tune.MOMENTS.QuestProgress = { chance = 0.3, cooldown = 300 }
Tune.QUEST_OBJECTIVE_KINDS = { monster = "Kill", item = "Collect", object = "Use", event = "Explore",
    reputation = "Other", log = "Other", progressbar = "Other" }

function Engine:QuestLinesOn()
    return MonologueDB and MonologueDB.questLines ~= false and MonologueDB.momentLines ~= false and true or false
end

-- "Defias Thug slain: 3/15" -> "Defias Thug", 3, 15
function Engine:ParseObjective(text)
    if type(text) ~= "string" then return nil end
    local what, have, need = text:match("^(.-):%s*(%d+)%s*/%s*(%d+)")
    if not what then return text, nil, nil end
    what = what:gsub("%s+slain$", ""):gsub("^%s+", "")
    return what, tonumber(have), tonumber(need)
end

local function NewObjective(text, kind, finished)
    local what, have, need = Engine:ParseObjective(text)
    return { text = text, what = what, have = have, need = need, finished = finished and true or false,
        kind = Tune.QUEST_OBJECTIVE_KINDS[kind or ""] or "Other" }
end

-- Reads the quest log: { [title] = { title, zone, complete, objectives = {...} } }, cached
function Engine:QuestLog(fresh)
    local q = self.State.Quest or {}
    self.State.Quest = q
    local now = GetTime()
    if q.log and not fresh and not q.dirty and now - (q.at or 0) < Tune.QUEST_SCAN_GAP then return q.log end
    local log, zone = {}, nil
    local ql = C_QuestLog
    local count = 0
    if ql and type(ql.GetNumQuestLogEntries) == "function" and type(ql.GetInfo) == "function" then
        count = Clean((ql.GetNumQuestLogEntries())) or 0
        for i = 1, count do
            local ok, info = pcall(ql.GetInfo, i)
            if ok and type(info) == "table" and type(Clean(info.title)) == "string" then
                if info.isHeader then
                    zone = info.title
                else
                    local quest = { title = info.title, zone = zone, complete = info.isComplete == true or info.isComplete == 1,
                        id = info.questID, objectives = {} }
                    local okObj, objs = false, nil
                    if info.questID and type(ql.GetQuestObjectives) == "function" then okObj, objs = pcall(ql.GetQuestObjectives, info.questID) end
                    if okObj and type(objs) == "table" then
                        for _, o in ipairs(objs) do
                            if type(o) == "table" and type(Clean(o.text)) == "string" then
                                quest.objectives[#quest.objectives + 1] = NewObjective(o.text, o.type, o.finished)
                            end
                        end
                    end
                    log[info.title] = quest
                end
            end
        end
    elseif type(GetNumQuestLogEntries) == "function" and type(GetQuestLogTitle) == "function" then
        count = Clean((GetNumQuestLogEntries())) or 0
        for i = 1, count do
            local ok, title, _, _, isHeader, _, isComplete, _, questID = pcall(GetQuestLogTitle, i)
            if ok and type(Clean(title)) == "string" then
                if isHeader then
                    zone = title
                else
                    local quest = { title = title, zone = zone, complete = isComplete == 1 or isComplete == true,
                        id = questID, objectives = {} }
                    local okN, n = false, 0
                    if type(GetNumQuestLeaderBoards) == "function" then okN, n = pcall(GetNumQuestLeaderBoards, i) end
                    if okN and type(n) == "number" and type(GetQuestLogLeaderBoard) == "function" then
                        for j = 1, n do
                            local okL, text, kind, finished = pcall(GetQuestLogLeaderBoard, j, i)
                            if okL and type(Clean(text)) == "string" then
                                quest.objectives[#quest.objectives + 1] = NewObjective(text, kind, finished)
                            end
                        end
                    end
                    log[title] = quest
                end
            end
        end
    end
    q.log, q.at, q.dirty = log, now, false
    return log
end

-- Nothing left to do but hand it in
function Engine:QuestFinished(quest)
    if quest.complete then return true end
    if #quest.objectives == 0 then return false end
    for _, o in ipairs(quest.objectives) do
        if not o.finished then return false end
    end
    return true
end

-- The quest you're on: the one you last made progress on, else one for this zone. One with
-- something left to do always comes before one that's ready to hand in.
function Engine:CurrentQuest(zone)
    local log = self:QuestLog()
    local q = self.State.Quest or {}
    local last = q.progress
    local recent = last and log[last.title] and GetTime() - last.at <= Tune.QUEST_PROGRESS_WINDOW and log[last.title] or nil
    if recent and not self:QuestFinished(recent) then return recent end
    zone = zone or Clean(GetRealZoneText())
    local best, ready = nil, recent
    for title, quest in pairs(log) do
        if quest.zone == zone then
            if self:QuestFinished(quest) then
                if not ready or (ready ~= recent and title < ready.title) then ready = quest end
            elseif not best or title < best.title then
                best = quest
            end
        end
    end
    return best or ready
end

-- The first objective still to do, or the first one
function Engine:QuestObjective(quest)
    if type(quest) ~= "table" or type(quest.objectives) ~= "table" then return nil end
    for _, o in ipairs(quest.objectives) do
        if not o.finished then return o end
    end
    return quest.objectives[1]
end

-- A quest's own lines (situations/Quests.lua: Named), if it has some for your faction
function Engine:NamedQuest(title)
    local named = self.Data.QuestLines and self.Data.QuestLines.Named
    local entry = type(named) == "table" and type(title) == "string" and named[title]
    if type(entry) ~= "table" then return nil end
    local faction = Clean(UnitFactionGroup("player"))
    if entry.faction and entry.faction ~= faction then return nil end
    return entry
end

-- Tokens for a quest line
function Engine:QuestTokens(quest, objective, giver)
    local tokens = { quest = quest and quest.title or nil, giver = giver or (quest and self:QuestGiver(quest.title)) or nil }
    objective = objective or self:QuestObjective(quest)
    if objective then
        tokens.objective = objective.what
        if objective.have and objective.need then
            tokens.count = tostring(math.max(0, objective.need - objective.have))
        end
    end
    tokens.where = quest and quest.zone or nil
    return tokens
end

-- deckKey, pool, tokens for a quest line of one kind (Accept, Idle, Progress, Done)
function Engine:QuestPool(kind, quest, giver, objective)
    local data = self.Data.QuestLines
    if type(data) ~= "table" or type(quest) ~= "table" then return nil end
    local tokens = self:QuestTokens(quest, objective, giver)
    -- Finished: nothing about what's left to do, only about handing it in
    if kind == "Idle" and self:QuestFinished(quest) then
        local ready = type(data.Generic) == "table" and data.Generic.Ready
        ready = type(ready) == "table" and ready.Any or nil
        if not UsablePool(ready) then return nil end
        return "QuestGeneric_Ready", ready, tokens
    end
    local named = self:NamedQuest(quest.title)
    if named and UsablePool(named[kind]) and (math.random() < Tune.QUEST_NAMED_SHARE or not data.Generic) then
        return "QuestNamed_" .. quest.title .. "_" .. kind, named[kind], tokens
    end
    local generic = type(data.Generic) == "table" and data.Generic[kind]
    if type(generic) ~= "table" then return nil end
    objective = objective or self:QuestObjective(quest)
    local byKind = objective and generic[objective.kind]
    local layers = { generic.Any, byKind, n = 2 }
    -- Count lines only make sense with a count
    if objective and objective.have and objective.need and objective.need > objective.have then
        layers.n = 3
        layers[3] = generic.Counted
    end
    local deck, pool = self:MixedPool("QuestGeneric_" .. kind .. "_" .. tostring(objective and objective.kind)
        .. "_" .. layers.n, layers)
    if not pool and named and UsablePool(named[kind]) then
        return "QuestNamed_" .. quest.title .. "_" .. kind, named[kind], tokens
    end
    return deck, pool, tokens
end

-- Say something about the quest you're on: deckKey, pool, tokens or nil
function Engine:QuestSayPool()
    if not self:QuestLinesOn() then return nil end
    local quest = self:CurrentQuest()
    if not quest then return nil end
    return self:QuestPool("Idle", quest)
end

-- A creature your quest wants dead: deckKey, pool, tokens for mode Taunt or Say
function Engine:QuestTargetPool(unit, mode)
    if not self:QuestLinesOn() or not UnitExists(unit) or UnitIsPlayer(unit) then return nil end
    local name = Clean(UnitName(unit))
    if type(name) ~= "string" then return nil end
    local lower = name:lower()
    for _, quest in pairs(self:QuestLog()) do
        for _, o in ipairs(quest.objectives or {}) do
            if o.kind == "Kill" and not o.finished and type(o.what) == "string" and o.what:lower() == lower then
                local tokens = self:QuestTokens(quest, o)
                tokens.mob = name
                local named = self:NamedQuest(quest.title)
                local own = named and type(named.Target) == "table" and named.Target[name]
                if UsablePool(own) and math.random() < Tune.QUEST_NAMED_SHARE then
                    return "QuestTarget_" .. quest.title .. "_" .. name, own, tokens
                end
                local generic = self.Data.QuestLines and self.Data.QuestLines.Generic
                local pool = type(generic) == "table" and type(generic.Target) == "table" and generic.Target[mode]
                if UsablePool(pool) then return "QuestTarget_" .. mode, pool, tokens end
                if UsablePool(own) then return "QuestTarget_" .. quest.title .. "_" .. name, own, tokens end
                return nil
            end
        end
    end
    return nil
end

-- Who gave you a quest (remembered from the quest window), for {giver}
function Engine:QuestGiver(title)
    local givers = MonologueCharDB and MonologueCharDB.QuestGivers
    return type(givers) == "table" and type(title) == "string" and givers[title] or nil
end

Tune.QUEST_GIVERS_MAX = 60
function Engine:NoteQuestGiver(title, giver)
    if not MonologueCharDB or type(title) ~= "string" or type(giver) ~= "string" then return end
    local givers = type(MonologueCharDB.QuestGivers) == "table" and MonologueCharDB.QuestGivers or {}
    MonologueCharDB.QuestGivers = givers
    if not givers[title] then
        local n = 0
        for _ in pairs(givers) do n = n + 1 end
        if n >= Tune.QUEST_GIVERS_MAX then
            -- Forget the ones no longer in the log
            local log = self:QuestLog()
            for t in pairs(givers) do if not log[t] then givers[t] = nil end end
        end
    end
    givers[title] = giver
    local names = type(MonologueCharDB.QuestGiverNames) == "table" and MonologueCharDB.QuestGiverNames or {}
    MonologueCharDB.QuestGiverNames = names
    names[giver] = true
end

-- A quest moment: kind Accept, Progress or Done. Background: held for your next key press.
function Engine:SayQuestMoment(kind, quest, giver, objective)
    if not self:QuestLinesOn() or type(quest) ~= "table" then return false end
    if UnitAffectingCombat("player") or UnitIsDeadOrGhost("player") then return false end
    local moment = (kind == "Accept" and "QuestAccept") or (kind == "Progress" and "QuestProgress") or "QuestDone"
    local settings = Tune.MOMENTS[moment]
    local categoryKey = "Moment_" .. moment
    if not settings then return false end
    local deck, pool, tokens = self:QuestPool(kind, quest, giver, objective)
    if not pool then return false, false end
    self.State.BareLine = true
    self.State.SituationTokens = tokens
    self.State.TokenTargetName = giver
    local ok, spoke = self:Try("ProcessTrigger", self.ProcessTrigger, self, Tune.IDENTITY_MOMENT_TIER, categoryKey,
        pool, settings.chance, nil, nil, nil, nil)
    self.State.BareLine, self.State.SituationTokens, self.State.TokenTargetName = nil, nil, nil
    if ok and spoke then
        self.Cooldowns.Categories[categoryKey] = GetTime() + settings.cooldown
        self:Debug("quest " .. kind:lower() .. ": " .. tostring(quest.title) .. " (" .. tostring(deck) .. ")")
        return true, true
    end
    return false, true
end

-- Quest events (registered below)
function Engine:HandleQuestEvent(event, ...)
    if not MonologueDB or not MonologueCharDB then return end
    local q = self.State.Quest or {}
    self.State.Quest = q
    if event == "QUEST_LOG_UPDATE" then
        q.dirty = true
    elseif event == "QUEST_DETAIL" or event == "QUEST_COMPLETE" or event == "QUEST_PROGRESS" then
        -- The quest window: its title and who's giving it
        local title = type(GetTitleText) == "function" and Clean(GetTitleText()) or nil
        local giver = UnitExists("npc") and Clean(UnitName("npc")) or nil
        q.window = { title = title, giver = giver, at = GetTime() }
        if event == "QUEST_DETAIL" and title and giver then self:NoteQuestGiver(title, giver) end
    elseif event == "QUEST_ACCEPTED" then
        q.dirty = true
        local w = q.window
        local title = w and GetTime() - w.at < 60 and w.title or nil
        if title then
            -- The log fills in a moment later: wait for it, so the line knows what kind of job it is
            self:After(Tune.QUEST_ACCEPT_WAIT, function()
                local quest = Engine:QuestLog(true)[title] or { title = title, zone = Clean(GetRealZoneText()), objectives = {} }
                Engine:SayQuestMoment("Accept", quest, w.giver)
            end)
        end
    elseif event == "UI_INFO_MESSAGE" then
        local _, message = ...
        if type(message) ~= "string" then message = (...) end
        message = Clean(message)
        if type(message) ~= "string" then return end
        local what, have, need = self:ParseObjective(message)
        if not (have and need) then return end
        q.dirty = true
        local log = self:QuestLog(true)
        for title, quest in pairs(log) do
            for _, o in ipairs(quest.objectives) do
                if o.what == what then
                    q.progress = { title = title, at = GetTime() }
                    -- An objective just finished: now and then a line about it
                    if have >= need then self:SayQuestMoment("Progress", quest, nil, o) end
                    return
                end
            end
        end
    end
end

do
    local questFrame = CreateFrame("Frame")
    for _, event in ipairs({ "QUEST_LOG_UPDATE", "QUEST_DETAIL", "QUEST_COMPLETE", "QUEST_PROGRESS",
        "QUEST_ACCEPTED", "UI_INFO_MESSAGE" }) do
        pcall(questFrame.RegisterEvent, questFrame, event)
    end
    questFrame:SetScript("OnEvent", function(_, event, ...)
        Engine:Try("HandleQuestEvent", Engine.HandleQuestEvent, Engine, event, ...)
    end)
end

-- Turning in (QUEST_COMPLETE, Core's QuestDone moment): half the time a quest line (the
-- quest's own Done lines first). Returns true when it took the moment, spoken or not, so the
-- plain moment line doesn't get a second roll.
Tune.QUEST_DONE_SHARE = 0.5
function Engine:QuestDoneMoment(giver)
    if not self:QuestLinesOn() or math.random() >= Tune.QUEST_DONE_SHARE then return false end
    -- Core's QUEST_COMPLETE handler runs before ours, so read the window here
    local title = type(GetTitleText) == "function" and Clean(GetTitleText()) or nil
    local w = self.State.Quest and self.State.Quest.window
    if not title and w and GetTime() - w.at < 60 then title, giver = w.title, giver or w.giver end
    if type(title) ~= "string" or title == "" then return false end
    local quest = self:QuestLog()[title] or { title = title, zone = Clean(GetRealZoneText()), objectives = {} }
    local _, handled = self:SayQuestMoment("Done", quest, giver or self:QuestGiver(title))
    return handled and true or false
end

---------------------------------------------------------------------------
-- NPCs: notable ones by name, any friendly one by its role (situations/NPCs.lua)
---------------------------------------------------------------------------
Tune.NPC_ROLE_TITLES = {
    ["innkeeper"] = "Innkeeper",
    ["gryphon master"] = "FlightMaster", ["wind rider master"] = "FlightMaster",
    ["hippogryph master"] = "FlightMaster", ["bat handler"] = "FlightMaster", ["flight master"] = "FlightMaster",
    ["banker"] = "Banker", ["auctioneer"] = "Auctioneer", ["stable master"] = "StableMaster",
    ["battlemaster"] = "Battlemaster", ["guild master"] = "Banker",
}

-- The <title> under an NPC's name ("<Innkeeper>"), read from a hidden tooltip
function Engine:NpcTitle(unit)
    if not (CreateFrame and UnitExists(unit)) then return nil end
    local tip = self.ScanTip
    if not tip then
        local ok, made = pcall(CreateFrame, "GameTooltip", "MonologueScanTip", nil, "GameTooltipTemplate")
        if not ok or not made then return nil end
        tip = made
        self.ScanTip = tip
    end
    local ok = pcall(function()
        tip:SetOwner(WorldFrame or UIParent, "ANCHOR_NONE")
        tip:ClearLines()
        tip:SetUnit(unit)
    end)
    if not ok then return nil end
    local line = _G["MonologueScanTipTextLeft2"]
    local text = line and Clean(line:GetText()) or nil
    tip:Hide()
    if type(text) ~= "string" then return nil end
    return text:match("^<(.+)>$")
end

-- An NPC's role from its title and name: Innkeeper, FlightMaster, Trainer, Vendor, Guard...
function Engine:NpcRole(unit, name)
    name = name or Clean(UnitName(unit))
    for _, pattern in ipairs(self.Data.NPCGuardNames or {}) do
        if type(name) == "string" and name:find(pattern) then return "Guard" end
    end
    local title = self:NpcTitle(unit)
    if type(title) == "string" then
        local low = title:lower()
        if Tune.NPC_ROLE_TITLES[low] then return Tune.NPC_ROLE_TITLES[low] end
        if low:find("trainer", 1, true) then return "Trainer" end
        return "Vendor"
    end
    local givers = MonologueCharDB and MonologueCharDB.QuestGiverNames
    if type(givers) == "table" and type(name) == "string" and givers[name] then return "QuestGiver" end
    return nil
end

-- A notable NPC by any of its names: name, entry or nil
function Engine:NotableFor(name)
    local notable = self.Data.NotableNPCs
    if type(name) ~= "string" or type(notable) ~= "table" then return nil end
    local index = self.State.NotableIndex
    if not index or index.source ~= notable then
        index = { source = notable, names = {} }
        for key, entry in pairs(notable) do
            index.names[key:lower()] = key
            for _, other in ipairs(type(entry) == "table" and type(entry.names) == "table" and entry.names or {}) do
                index.names[other:lower()] = key
            end
        end
        self.State.NotableIndex = index
    end
    local key = index.names[name:lower()]
    if key then return key, notable[key] end
    return nil
end

-- A friendly NPC you've targeted, as a figure for Greet, Say something and Taunt
function Engine:NpcFigure(targetName)
    if type(targetName) ~= "string" then return nil end
    local name, entry = self:NotableFor(targetName)
    if entry then return { kind = "npc", name = name, entry = entry, onTarget = true } end
    if UnitCanAttack("player", "target") then return nil end
    local role = self:NpcRole("target", targetName)
    local roles = self.Data.NPCRoles
    entry = role and type(roles) == "table" and roles[role]
    if type(entry) ~= "table" then return nil end
    return { kind = "npc", role = role, name = targetName, deckName = "Role_" .. role, entry = entry, onTarget = true }
end
