--[[
    Monologue Engine Core (Version .1)
    Handles 4-layer profile merging, centralized Voice Box output routing,
    cooldown management, event registration, and the persistent Nemesis Ledger.

    This file contains ZERO race, class, persona, or character speech data.
    All lines are supplied by the pure-data modules under races/, classes/,
    personas/, guilds/, groups/ and profiles/.
--]]

local ADDON_NAME = (...) or "Monologue_v.1"  -- the folder name, as the client passes it
local CHAT_PREFIX = "|cff00ccffMonologue:|r "

---------------------------------------------------------------------------
-- Engine Namespace
---------------------------------------------------------------------------

MonologueEngine = {
    Version = ".1",
    AddonName = ADDON_NAME,
    Data = {
        Races = {},
        Classes = {},
        Personas = {},
        Guilds = {},
        Groups = {},
        Profiles = {},
        Zones = {},  -- [zone name] = { lines } (zones/Zones.lua): zone-specific PvP lines
        Situations = {}, -- [situation key] = { lines } (situations/Situations.lua): world reactions
        DetailLines = {}, -- { Combat, Kill, LowHP, Idle } (situations/Details.lua): live-detail lines
        SpellContextLines = {}, -- { Player, Rare, Elite, Hurt, Party } (situations/Details.lua): shared spell context lines
        MomentLines = {}, -- { EatDrink, Mount, Rest, AllyDown } (situations/Moments.lua): everyday moments
        Allegiances = {}, -- Azeroth Identity (identity/Identity.lua): allegiances / orders
        Professions = {}, -- Azeroth Identity: trade lines
        Hometowns = {},   -- Azeroth Identity: region-grouped hometown list
        Upbringings = {}, -- Character Builder (identity/Builder.lua): upbringing / defining moment
        Traits = {},      -- Character Builder: defining trait (party banter)
        Friction = {},    -- Character Builder: party side-eye rules
        WorldMoments = {}, -- Character Builder: dungeon/battleground entry, inn, durability
        Bosses = {}, -- Optional data extension: [encounterID] = "FEAT_KEY"
    },
    ActiveProfile = {},
    ActiveContext = {},
    ShuffledPools = {},
    LastDrawn = {},
    Cooldowns = {
        GlobalBreath = 0,
        Categories = {},
    },
    State = {
        InRestrictedEncounter = false,
        InEncounter = false,
        Restrictions = {},       -- restriction types that block chat (encounters, M+, PvP matches)
        OtherRestrictions = {},  -- informational: Combat, Map and other types that don't block chat
        Recent = {},             -- recently engaged enemy players: [guid] = { fullName, key, guid, zone, time, alive }
        Memory = nil,            -- situation memory (see Engine:GetRecent): killer, diedAt, levelAt, drunkAt, streakSaid
        RecentKillNames = {},    -- [normalizedName] = time of the last credited kill, for dedupe by name
        EngagementCasts = {},    -- [guid] = true once you have cast at that player this fight
        LastKillCredit = 0,
        Pending = nil,           -- one automatic line waiting to be sent (see QueueSpeech)
        SendProblem = nil,       -- last reason a send failed, shown once in /mono status
        SendBlockedBy = nil,
        LastSpeechTime = 0,
        Engaged = nil,
        LowHealthArmed = true,
        RecentKills = {},
        GreetedAt = {},
        EmoteRepliedAt = {},     -- [guid or name key] = time your character last answered their emote
        RollMissLog = {},        -- [categoryKey] = last time a missed chance roll was logged
        RivalSkipLog = {},       -- [spell name] = last time "not an opener" was logged
        -- Pull-based combat pacing against mobs (session only; survives combat ending)
        PullCount = 0,           -- pulls since the last pull line
        NextSpeechPull = nil,    -- pull number that earns the next line (rolled from chattiness)
        PullSpeechArmed = false, -- this pull has earned a line; the next offensive cast says it
        SpokeThisPull = false,   -- a pull line was already said this fight
        PrePullSpokeAt = nil,    -- time a line was said by an opening cast, before combat began
    },
}

local Engine = MonologueEngine

-- The game can hand back "secret" values in restricted moments (boss fights and the like):
-- testing one as true or false, or comparing it, raises an error. These wrappers return nil
-- for a secret value instead (read as "unknown"). Each file takes the ones it uses as locals.
-- The global is looked up on every call, so a replaced function (or a test stub) still works.
do
    local function Scrub(n, ...)
        local isSecret = issecretvalue
        if not isSecret then return ... end
        if n == 1 then
            local v = ...
            if isSecret(v) then return nil end
            return v
        end
        local t = { ... }
        for i = 1, n do if isSecret(t[i]) then t[i] = nil end end
        return unpack(t, 1, n)
    end
    local function Pass(...) return Scrub(select("#", ...), ...) end
    Engine.Safe = {}
    for _, name in ipairs({ "IsStealthed", "IsFalling", "IsMounted", "IsResting", "IsSwimming", "IsIndoors", "IsEncounterInProgress", "GetShapeshiftForm", "UnitAffectingCombat", "UnitCanAttack", "UnitCastingInfo", "UnitChannelInfo", "UnitClass", "UnitClassification", "UnitCreatureFamily", "UnitCreatureType", "UnitExists", "UnitFactionGroup", "UnitFullName", "UnitGUID", "UnitGroupRolesAssigned", "UnitHealth", "UnitHealthMax", "UnitInParty", "UnitInRaid", "UnitIsAFK", "UnitIsDead", "UnitIsDeadOrGhost", "UnitIsEnemy", "UnitIsFeignDeath", "UnitIsFriend", "UnitIsPlayer", "UnitIsUnit", "UnitIsVisible", "UnitLevel", "UnitName", "UnitOnTaxi", "UnitPower", "UnitPowerMax", "UnitPowerType", "UnitRace", "UnitThreatSituation", "UnitBuff" }) do
        Engine.Safe[name] = function(...)
            local f = _G[name]
            if f == nil then return nil end
            return Pass(f(...))
        end
    end
end
local IsStealthed, IsFalling, IsMounted, IsResting, IsSwimming, IsIndoors, IsEncounterInProgress, GetShapeshiftForm = Engine.Safe.IsStealthed, Engine.Safe.IsFalling, Engine.Safe.IsMounted, Engine.Safe.IsResting, Engine.Safe.IsSwimming, Engine.Safe.IsIndoors, Engine.Safe.IsEncounterInProgress, Engine.Safe.GetShapeshiftForm
local UnitAffectingCombat, UnitCanAttack, UnitCastingInfo, UnitChannelInfo, UnitClass, UnitClassification, UnitCreatureFamily, UnitCreatureType = Engine.Safe.UnitAffectingCombat, Engine.Safe.UnitCanAttack, Engine.Safe.UnitCastingInfo, Engine.Safe.UnitChannelInfo, Engine.Safe.UnitClass, Engine.Safe.UnitClassification, Engine.Safe.UnitCreatureFamily, Engine.Safe.UnitCreatureType
local UnitExists, UnitFactionGroup, UnitFullName, UnitGUID, UnitGroupRolesAssigned, UnitHealth, UnitHealthMax, UnitInParty = Engine.Safe.UnitExists, Engine.Safe.UnitFactionGroup, Engine.Safe.UnitFullName, Engine.Safe.UnitGUID, Engine.Safe.UnitGroupRolesAssigned, Engine.Safe.UnitHealth, Engine.Safe.UnitHealthMax, Engine.Safe.UnitInParty
local UnitInRaid, UnitIsAFK, UnitIsDead, UnitIsDeadOrGhost, UnitIsEnemy, UnitIsFeignDeath, UnitIsFriend, UnitIsPlayer = Engine.Safe.UnitInRaid, Engine.Safe.UnitIsAFK, Engine.Safe.UnitIsDead, Engine.Safe.UnitIsDeadOrGhost, Engine.Safe.UnitIsEnemy, Engine.Safe.UnitIsFeignDeath, Engine.Safe.UnitIsFriend, Engine.Safe.UnitIsPlayer
local UnitIsUnit, UnitIsVisible, UnitLevel, UnitName, UnitOnTaxi, UnitPower, UnitPowerMax, UnitPowerType = Engine.Safe.UnitIsUnit, Engine.Safe.UnitIsVisible, Engine.Safe.UnitLevel, Engine.Safe.UnitName, Engine.Safe.UnitOnTaxi, Engine.Safe.UnitPower, Engine.Safe.UnitPowerMax, Engine.Safe.UnitPowerType
local UnitRace, UnitThreatSituation, UnitBuff = Engine.Safe.UnitRace, Engine.Safe.UnitThreatSituation, Engine.Safe.UnitBuff

-- Tuning constants for the newer systems (identity, party, situations, alpha tools). Kept in
-- one table: Lua 5.1 allows at most 200 locals in a file's main chunk.
local Tune = {}
Engine.Tune = Tune

-- Key Bindings > AddOns > Monologue (bindings are defined in Bindings.xml)
BINDING_HEADER_MONOLOGUE = "Monologue"
BINDING_NAME_MONOLOGUE_GREET = "Greet target: a player, an NPC, a boss or a leader (or say the waiting greeting)"
BINDING_NAME_MONOLOGUE_TOGGLE_IC = "Toggle in character / out of character"
BINDING_NAME_MONOLOGUE_BATTLECRY = "Battle cry"
BINDING_NAME_MONOLOGUE_TAUNT = "Taunt your target (enemy player, friend, NPC, boss, leader or creature, or a boss mid-scene)"
BINDING_NAME_MONOLOGUE_STORY = "Tell a story (press again for the next line)"
BINDING_NAME_MONOLOGUE_PICK = "Pick from three lines (for your target or the moment)"
BINDING_NAME_MONOLOGUE_SAY = "Say something (a line that fits the moment, or about the NPC, boss or leader you target)"

local frame = CreateFrame("Frame", "MonologueCoreFrame")
Engine.Frame = frame

local unitFrame = CreateFrame("Frame", "MonologueCoreUnitFrame")
Engine.UnitFrame = unitFrame

---------------------------------------------------------------------------
-- Engine Tuning Constants (mechanics only, no speech content)
---------------------------------------------------------------------------

-- Category cooldown (seconds) per trigger tier
Tune.TIER_COOLDOWNS = {
    [1] = 60,  -- Major cooldown reactions
    [2] = 90,  -- Routine spell reactions
    [3] = 60,  -- PvP rivalry callouts
    [4] = 180, -- Low health / dramatic moments
    [5] = 120, -- Guildmate greetings
    [6] = 20,  -- Duel win / loss lines
    [7] = 90,  -- Rival opener callouts (per rival)
}

-- SpellReactions pool key -> trigger tier
Tune.REACTION_TIERS = {
    Tier1_MajorCD = 1,
    Tier2_Routine = 2,
    Tier3_LowHP = 4,
}

-- SpellReactions pool key -> base proc chance (scaled by MonologueDB.chattiness)
Tune.REACTION_CHANCE = {
    Tier1_MajorCD = 0.6,
    Tier2_Routine = 0.05,
    Tier3_LowHP = 0.75,
}

-- Growth arc brackets, evaluated top-down
Tune.GROWTH_BRACKETS = {
    { minLevel = 50, arc = "stage3", stageKey = "Stage3_Late" },
    { minLevel = 20, arc = "stage2", stageKey = "Stage2_Mid" },
    { minLevel = 1,  arc = "stage1", stageKey = "Stage1_Early" },
}

-- Profile keys consumed by the merger itself and never copied into ActiveProfile
Tune.META_KEYS = {
    GrowthStages = true,
    BossFeats = true,
    FactionSubtypes = true,
    Presets = true,          -- race temperament presets are applied selectively, never copied wholesale
}

Tune.PVP_CHANCE = 0.4
Tune.GUILD_GREET_CHANCE = 0.4     -- proc chance when targeting a guildmate (scaled by chattiness)
Tune.RACE_GREET_CHANCE = 0.4      -- proc chance for a RaceGreetings line (scaled by chattiness)
Tune.CRY_THROTTLE = 3             -- seconds between battle cries, to avoid chat flood
Tune.DUEL_BANTER_SHARE = 0.35     -- greetings to a marked friend you've duelled that use duel banter
Tune.FRIEND_GREET_CHANCE = 0.6    -- proc chance for a marked friend's greeting (scaled by chattiness)
Tune.DUEL_LINE_CHANCE = 0.9       -- proc chance for a duel win/loss line (scaled by chattiness)
Tune.MAX_DUELS = 200              -- cap on duel opponents kept per character
Tune.DUEL_RESULT_DEDUPE = 5       -- seconds in which an identical duel result counts once
Tune.DUEL_STATE_MAX_AGE = 600     -- seconds before an unfinished duel request is forgotten
Tune.MAX_FRIENDS = 200            -- cap on marked friends per character
Tune.MAX_NOTE_LENGTH = 100        -- longest friend note, in bytes
Tune.GUILD_GREET_COOLDOWN = 600   -- seconds before the same guildmate is greeted again
Tune.GUILD_MOTTO_CHANCE = 0.25    -- share of greetings drawn from the guild pack's mottos
Tune.PVP_EMOTE_TOKEN = "THREATEN"
Tune.NEMESIS_THRESHOLD = 5
Tune.DOMINANCE_KILLS = 3
Tune.ENGAGEMENT_WINDOW = 20      -- seconds an enemy player counts as "engaged"
Tune.RECENT_KILL_WINDOW = 60     -- seconds before the same GUID can count as a kill again
Tune.LOW_HP_THRESHOLD = 0.25
Tune.LOW_HP_REARM = 0.50
Tune.MAX_RIVALS = 100
Tune.MAX_SKIRMISH_ZONES = 40
Tune.SKIRMISH_TTL_DAYS = 30
Tune.DEJAVU_MIN_SKIRMISHES = 3
Tune.DEJAVU_WINDOW_DAYS = 14
Tune.DAY_SECONDS = 86400
Tune.MAX_CHAT_BYTES = 255
Tune.MAX_PLAYER_LEVEL_CAP = 60

-- Open-world SAY/YELL from addon code requires a hardware event on the modern client.
-- Automated lines outside instances are rerouted as an emote in this format.
Tune.OPEN_WORLD_EMOTE_FORMAT = "says, \"%s\""

-- WoW Forever raid encounter -> feat key registry (Classic Azeroth raids).
-- Encounter IDs follow the Classic encounter ID table. Custom WoW Forever
-- encounters (or corrected IDs) can be supplied via MonologueEngine.Data.Bosses.
Engine.BossRegistry = {
    -- Molten Core
    [663] = "LUCIFRON",
    [664] = "MAGMADAR",
    [665] = "GEHENNAS",
    [666] = "GARR",
    [667] = "SHAZZRAH",
    [668] = "BARON_GEDDON",
    [669] = "SULFURON",
    [670] = "GOLEMAGG",
    [671] = "MAJORDOMO_EXECUTUS",
    [672] = "RAGNAROS",
    -- Onyxia's Lair
    [1084] = "ONYXIA",
    -- Blackwing Lair
    [610] = "RAZORGORE",
    [616] = "CHROMAGGUS",
    [617] = "NEFARIAN",
    -- Zul'Gurub
    [793] = "HAKKAR",
    -- Ruins of Ahn'Qiraj
    [723] = "OSSIRIAN",
    -- Temple of Ahn'Qiraj
    [717] = "CTHUN",
    -- Naxxramas
    [1114] = "KELTHUZAD",
}

-- Ability-press voice (MonologueDB.pressVoice): /s lines said from inside your own ability
-- press, which the client treats as a key press. Each kind of place can be switched on/off.
Tune.PRESS_VOICE_DEFAULTS = {
    enabled = true,       -- master switch
    world = true,         -- open world, fighting mobs
    worldpvp = true,      -- open world, fighting enemy players
    dungeon = true,       -- 5-man dungeons (and scenarios)
    raid = true,          -- raids
    boss = false,         -- boss fights (any instance); the client may still block chat here
    battleground = true,  -- battlegrounds (WoW Forever has no arenas)
    gap = 120,            -- seconds at least between ability-press /s lines
}

-- Persistent DB defaults
Tune.DEFAULT_CONFIG = {
    enabled = true,
    translationIntensity = 2, -- 0: Off, 1: Light, 2: Standard, 3: Unhinged
    channelStepdown = true,
    chattiness = 1.0,         -- Multiplier for proc chances (greetings, duels, PvP, spell reactions)
    pullEvery = 3,            -- Pull lines: about one every N mob pulls (Voice Lines tab slider)
    situationChance = 40,     -- % of pull/signature lines that react to the moment when a situation applies
    globalBreath = 45,        -- Seconds of silence enforced after any line
    openWorldSpeech = "EMOTE", -- legacy, no longer used (background speech never calls SendChatMessage)
    backgroundSpeech = "QUEUE", -- background events (greetings, duel/PvP lines): "QUEUE" says the line aloud on your next ability press or click; "LOCAL" prints it in your chat only
    battleCryChannel = "YELL", -- channel for /mono cry and the Battle Cry button: "YELL" or "SAY"
    buttonShown = false,       -- Battle Cry HUD button: opt-in (My Voice tab checkbox, or /mono button)
    debugMode = false,         -- Unified [Monologue Debug] output (/mono debug)
    strictSafeMode = false,    -- Strict Safe-Mode: automated speech only prints in your own chat (General tab, /mono safemode)
    minimapShown = true,       -- Minimap button visibility (/mono minimap)
    minimapAngle = 215,        -- Minimap button position, in degrees around the minimap
    chatPreview = true,        -- Preview of the translation just above the chat box while typing (General tab)
    speechEffects = true,      -- Slurred when drunk, shaky when badly hurt (General tab)
    lineMemory = true,         -- Remember used lines across logins (engine/Memory.lua, Voice Lines tab)
    partyBubbles = false,      -- Automatic lines only show in bubbles to you and Monologue users in your group
    showPartyBubbles = true,   -- Show other people's quiet bubbles
    questLines = true,         -- Lines about the quests you're on (Voice Lines tab)
    momentLines = true,        -- Everyday moments: eating, mounting, resting, an ally falling (Voice Lines tab)
    outOfCharacter = false,    -- In-character toggle (keybind, /mono ic, /mono ooc): true = no translation, no automatic lines
    queueBubble = true,        -- A bubble shows the line waiting for your next key press; click it to say it (Voice Lines tab)
    npcYells = true,           -- Now and then answer a creature or NPC yelling close by (Voice Lines tab)
    partyBanter = true,        -- Monologue users in your group may answer your lines, and you theirs (Voice Lines tab)
    fixTypos = false,          -- Fix common typos in typed chat ("teh" -> "the") (General tab)
    abilityAuto = true,        -- Spells without their own lines speak from a shared pool for their kind (Abilities tab)
    dungeonQuiet = false,      -- Automatic lines a quarter as often in dungeons, none in raids (Abilities tab)
    tauntButtonShown = false,  -- Taunt HUD button: opt-in (Voice Lines tab)
    sayButtonShown = false,    -- Say Something HUD button (Voice Lines tab); on, with Greet, for brand-new players
    storyPopup = true,         -- Story popup at campfires and inns (Stories tab; also a keybind, /mono story)
    ownStoryShare = 30,        -- % of random stories that are your own written ones, when you have some (Stories tab)
    translateKey = "ENTER",    -- Typed chat is translated on: "ENTER" (always), "SHIFT" or "CTRL" + Enter only (General tab)
    -- keepWords = { "word", ... } is written by the Words Never Translated list (My Voice tab, /mono keep)
    -- buttonPos = { point, relPoint, x, y } is written when the button is moved
}

-- Per-character progression (MonologueCharDB, SavedVariablesPerCharacter)
Tune.CHAR_DB_KEYS = {
    "Rivals",          -- Nemesis ledger: [name] = { kills, deaths, lastSeen, lastZone, pinned }
    "SkirmishHistory", -- Zone-compressed skirmish counters: [zone] = { count, firstSeen, lastSeen }
    "GrowthArc",       -- { stage1 = "PersonaKey", stage2 = "PersonaKey", stage3 = "PersonaKey" }
    "Feats",           -- [FEAT_KEY] = true
    "Friends",         -- Marked friends: [normalizedName] = { name, race, note, addedAt }
    "Duels",           -- Duel records (separate from Rivals): [normalizedName] = { name, wins, losses, lastZone, lastTime }
    "CustomVoice",     -- My Voice: { persona, oaths, wordSwaps, phraseSwaps, battleCries, guildGreeting }
    "AbilityMap",      -- Abilities tab: [spell name] = Attack | Burst | Defend | Interrupt | Heal | None
    "RecentLines",     -- The last lines drawn, kept across logins so they aren't said again soon: { { k, t }, ... }
    "UsedLines",       -- Lines already used per pool, so none repeats after a relog (engine/Memory.lua)
    "AbilityEvery",    -- Abilities tab: [spell name] = N (speaks on every Nth cast only)
    "SeenSpells",      -- Abilities tab: [spell name] = { id, at } for spells you have cast
}

---------------------------------------------------------------------------
-- Utilities
---------------------------------------------------------------------------

local issecretvalue = issecretvalue

-- Strips 12.0 secret values so they are never compared or used in arithmetic
local function Clean(value)
    if issecretvalue and issecretvalue(value) then return nil end
    return value
end
Engine.Clean = Clean

local function Print(msg)
    if Engine.State.Choosing then return end   -- only looking (engine/Choices.lua)
    DEFAULT_CHAT_FRAME:AddMessage(CHAT_PREFIX .. tostring(msg))
end
Engine.Print = Print

-- Lets an open Rivals & Friends roster window redraw when the data behind it changes
local function NotifyRosterChanged()
    if MonologueUI and MonologueUI.OnRosterDataChanged then
        MonologueUI:OnRosterDataChanged()
    end
end

---------------------------------------------------------------------------
-- Alpha diagnostics: a rolling log of the last Tune.DIAG_MAX debug events (always recorded, even
-- with debug mode off) and the last few Lua errors that mention Monologue. Both go into the
-- /mono bug report.
---------------------------------------------------------------------------

Engine.VERSION = "0.1.8.1"
Tune.DIAG_MAX = 20
Tune.MAX_ERRORS = 3
Engine.DiagnosticLog = {}
Engine.RecentErrors = {}

local function Stamp()
    return (type(date) == "function" and date("%H:%M:%S")) or ""
end

function Engine:Diag(message)
    local log = self.DiagnosticLog
    log[#log + 1] = Stamp() .. " " .. tostring(message)
    if #log > Tune.DIAG_MAX then table.remove(log, 1) end
end

local function CaptureError(message)
    local text = tostring(message)
    local stack = (type(debugstack) == "function" and debugstack(4, 6, 0)) or ""
    if not (text:find("Monologue", 1, true) or stack:find("Monologue", 1, true)) then return end
    local errors = Engine.RecentErrors
    local firstFrame = stack:match("[^\n]*Monologue[^\n]*") or ""
    errors[#errors + 1] = Stamp() .. " " .. text:sub(1, 300) .. (firstFrame ~= "" and ("\n    at " .. firstFrame:sub(1, 200)) or "")
    if #errors > Tune.MAX_ERRORS then table.remove(errors, 1) end
end
Engine.CaptureError = CaptureError

-- Errors that a pcall caught: kept like the ones nobody caught, and the last few saved
-- (MonologueDB.errorLog) so they're still there after a reload and show in /mono bug.
-- The same error again just counts up, so a check that fails every frame stays one entry.
Tune.ERROR_LOG_MAX = 5
function Engine:NoteCaughtError(label, message)
    local text = tostring(label) .. ": " .. tostring(message):sub(1, 300)
    local errors = self.RecentErrors
    if errors[#errors] ~= Stamp() .. " " .. text then
        errors[#errors + 1] = Stamp() .. " " .. text
        if #errors > Tune.MAX_ERRORS then table.remove(errors, 1) end
    end
    if type(MonologueDB) ~= "table" then return end
    local log = type(MonologueDB.errorLog) == "table" and MonologueDB.errorLog or {}
    MonologueDB.errorLog = log
    local now = type(time) == "function" and time() or 0
    for _, entry in ipairs(log) do
        if type(entry) == "table" and entry.text == text and entry.version == Engine.VERSION then
            entry.count, entry.last = (entry.count or 1) + 1, now
            return
        end
    end
    log[#log + 1] = { text = text, version = Engine.VERSION, first = now, last = now, count = 1 }
    while #log > Tune.ERROR_LOG_MAX do table.remove(log, 1) end
end

local function TryResult(label, ok, ...)
    if not ok then pcall(Engine.NoteCaughtError, Engine, label, (...)) end
    return ok, ...
end
-- pcall that remembers what failed: Engine:Try("HandleZoneChange", Engine.HandleZoneChange, Engine)
function Engine:Try(label, fn, ...)
    return TryResult(label, pcall(fn, ...))
end
-- C_Timer.After whose errors are remembered the same way
function Engine:After(delay, fn)
    C_Timer.After(delay, function() Engine:Try("delayed", fn) end)
end

-- Once per login: errors saved by other versions are history, and a new game build earns
-- every place where the client once refused a /s line another try
function Engine:ForgetStale()
    local log = MonologueDB.errorLog
    if type(log) == "table" then
        for i = #log, 1, -1 do
            if type(log[i]) ~= "table" or log[i].version ~= self.VERSION then table.remove(log, i) end
        end
    end
    local _, build
    if type(GetBuildInfo) == "function" then _, build = GetBuildInfo() end
    build = Clean(build)
    if build ~= nil and tostring(build) ~= MonologueDB.gameBuild then
        MonologueDB.gameBuild = tostring(build)
        MonologueDB.pressVoiceBlocked = {}
    end
end

-- Wraps the current error handler (Blizzard's or BugGrabber's) and always hands the error on,
-- so nothing about normal error display changes
if type(geterrorhandler) == "function" and type(seterrorhandler) == "function" then
    pcall(function()
        local previous = geterrorhandler()
        seterrorhandler(function(message, ...)
            pcall(CaptureError, message)
            if type(previous) == "function" then return previous(message, ...) end
        end)
    end)
end

-- Debug output: concise "[Monologue Debug]" lines, printed only while MonologueDB.debugMode
-- is on (/mono debug, or the Debug Mode checkbox in the config window). Every message also
-- goes into the rolling diagnostic log.
function Engine:Debug(message)
    self:Diag(message)
    if MonologueDB and MonologueDB.debugMode then
        DEFAULT_CHAT_FRAME:AddMessage("|cffffa500[Monologue Debug]|r " .. tostring(message))
    end
end

function Engine:SetDebugMode(enabled)
    if not MonologueDB then return end
    MonologueDB.debugMode = enabled and true or false
    Print("Debug mode " .. (MonologueDB.debugMode and "|cff00ff00ON|r" or "|cffff8800OFF|r"))
    if MonologueUI and MonologueUI.RefreshDebugControl then
        MonologueUI:RefreshDebugControl()
    end
end

local function DeepCopy(value)
    if type(value) ~= "table" then return value end
    local copy = {}
    for k, v in pairs(value) do
        copy[k] = DeepCopy(v)
    end
    return copy
end
Engine.DeepCopy = DeepCopy

-- Speech pools are sequences; a higher layer replaces a pool wholesale rather
-- than overwriting it index-by-index. Keyed tables merge recursively.
local function IsSequence(t)
    return type(t) == "table" and #t > 0
end

-- Deep Merge Utility for 4-Layer Profile Composition (never mutates source data)
local function DeepMerge(target, source, skipKeys)
    if type(target) ~= "table" then target = {} end
    if type(source) ~= "table" then return target end

    for k, v in pairs(source) do
        if not (skipKeys and skipKeys[k]) then
            if type(v) == "table" then
                if IsSequence(v) then
                    target[k] = DeepCopy(v)
                elseif type(target[k]) ~= "table" then
                    target[k] = DeepMerge({}, v)
                else
                    target[k] = DeepMerge(target[k], v)
                end
            else
                target[k] = v
            end
        end
    end
    return target
end
Engine.DeepMerge = DeepMerge

local function UsablePool(pool)
    return type(pool) == "table" and #pool > 0
end
Engine.UsablePool = UsablePool

local function Clamp(value, low, high)
    if type(value) ~= "number" then return low end
    if value < low then return low end
    if value > high then return high end
    return value
end

-- Truncates to the client chat byte limit without splitting a UTF-8 character
local function TruncateChat(text)
    if #text <= Tune.MAX_CHAT_BYTES then return text end
    local cut = text:sub(1, Tune.MAX_CHAT_BYTES - 3)
    cut = cut:gsub("[\192-\255][\128-\191]*$", "")
    return cut .. "..."
end

local function SanitizeLine(text)
    text = text:gsub("[\r\n]+", " ")
    text = text:gsub("^%s+", ""):gsub("%s+$", "")
    text = text:gsub("%s%s+", " ")
    return text
end

local function SafeRegisterEvent(f, event)
    local ok = pcall(f.RegisterEvent, f, event)
    return ok
end

local function IsInPvPInstance()
    if not C_PvP then return false end
    local inBG = C_PvP.IsBattleground and C_PvP.IsBattleground()
    local inArena = C_PvP.IsArena and C_PvP.IsArena()
    return (inBG or inArena) and true or false
end

-- True only for real player GUIDs ("Player-<server>-<id>"). Creature-, Pet-, Vehicle-,
-- GameObject- and every other GUID type is rejected.
local function IsPlayerGUID(guid)
    return type(guid) == "string" and guid:find("^Player%-") ~= nil
end
Engine.IsPlayerGUID = IsPlayerGUID

-- Duel opponents are fellow faction members, so only a player of the OPPOSING faction counts
-- as an enemy for rival tracking and kill credit. If either faction can't be read, the unit
-- is not excluded.
local IsDuelOpponentUnit -- assigned below, once the name helpers exist
local function IsOpposingFaction(unit)
    local mine = Clean(UnitFactionGroup("player"))
    local theirs = Clean(UnitFactionGroup(unit))
    if mine and theirs and mine == theirs then return false end
    -- The current duel opponent is never an enemy, whatever their faction reads as
    if IsDuelOpponentUnit and IsDuelOpponentUnit(unit) then return false end
    return true
end

-- An enemy that is a real player: UnitIsPlayer must be true, and when the unit's GUID is
-- readable it must be a Player GUID. (If the GUID is hidden as a secret value, UnitIsPlayer
-- alone decides.) NPCs, mobs, pets and guards never pass.
local function IsHostilePlayer(unit)
    if not (UnitExists(unit) and UnitIsPlayer(unit) and UnitIsEnemy("player", unit)) then
        return false
    end
    -- A same-faction "enemy" is a duel opponent, not a rival
    if not IsOpposingFaction(unit) then return false end
    local guid = Clean(UnitGUID(unit))
    if guid ~= nil and not IsPlayerGUID(guid) then return false end
    return true
end

-- Character names on WoW Forever can contain spaces ("Carl Nage"). Only a hyphen
-- separates a realm, so "Carl Nage-SomeRealm" becomes "Carl Nage". Lookup keys are the
-- lower-case name with spaces, hyphens and apostrophes removed ("carlnage"); the display
-- name keeps its spaces.
local function StripRealm(rawName)
    if type(rawName) ~= "string" then return nil end
    return rawName:match("^([^-]+)")
end

local function NormalizeNameKey(name)
    return (tostring(name):lower():gsub("[%s%-_']", ""))
end

local function FirstWord(name)
    if type(name) ~= "string" then return nil end
    return name:match("^(%S+)")
end

-- The full multi-word name from the unit tooltip's first line, when the tooltip is showing
-- this unit and that line starts with firstName (e.g. "Tara" -> "Tara Page"). Colour codes,
-- a trailing <Guild> and a -Realm suffix are removed. Only for "target" and "mouseover".
local function NameFromTooltip(unit, firstName)
    if unit ~= "target" and unit ~= "mouseover" then return nil end
    if not GameTooltip or not GameTooltipTextLeft1 then return nil end

    local ok, _, tooltipUnit = pcall(GameTooltip.GetUnit, GameTooltip)
    if not ok or type(tooltipUnit) ~= "string" or not UnitIsUnit(tooltipUnit, unit) then return nil end

    local text = Clean(GameTooltipTextLeft1:GetText())
    if type(text) ~= "string" then return nil end
    text = text:gsub("|c%x%x%x%x%x%x%x%x", "")
    text = text:gsub("|r", "")
    text = text:gsub("%s*<.->%s*$", "")
    text = StripRealm(text) or text
    text = text:gsub("^%s+", "")
    text = text:gsub("%s+$", "")

    if text:sub(1, #firstName):lower() ~= firstName:lower() then return nil end
    local following = text:sub(#firstName + 1, #firstName + 1)
    if following ~= "" and following ~= " " then return nil end
    if not text:find(" ", 1, true) then return nil end
    return text
end

-- A player unit's full display name and realm. Character names on WoW Forever can have
-- several words ("Tara Page"), and only the -Realm suffix is removed. Tried in order:
--   a) GetUnitName(unit, true),
--   b) UnitFullName(unit),
--   c) UnitName(unit), upgraded from the tooltip when unit is "target" or "mouseover".
-- The first candidate containing a space wins; otherwise the best single-word name.
-- Returns name, realm (realm may be nil), or nil.
local function GetFullPlayerName(unit)
    if not unit or not UnitExists(unit) then return nil end

    local candidates = {}
    local realm

    if GetUnitName then
        local raw = Clean(GetUnitName(unit, true))
        if type(raw) == "string" and raw ~= "" then
            local name = StripRealm(raw)
            if name then
                candidates[#candidates + 1] = name
                realm = raw:match("%-(.+)$")
            end
        end
    end

    local fullName, fullRealm = UnitFullName(unit)
    fullName, fullRealm = Clean(fullName), Clean(fullRealm)
    if type(fullName) == "string" and fullName ~= "" then
        candidates[#candidates + 1] = StripRealm(fullName) or fullName
        if not realm then
            if type(fullRealm) == "string" and fullRealm ~= "" then
                realm = fullRealm
            else
                realm = fullName:match("%-(.+)$")
            end
        end
    end

    for _, candidate in ipairs(candidates) do
        if candidate:find(" ", 1, true) then
            return candidate, (type(realm) == "string" and realm ~= "") and realm or nil
        end
    end

    local baseName = Clean(UnitName(unit))
    if type(baseName) == "string" and baseName ~= "" then
        baseName = StripRealm(baseName) or baseName
    else
        baseName = candidates[1]
    end
    if not baseName then return nil end

    local tooltipName = NameFromTooltip(unit, baseName)
    return tooltipName or baseName, (type(realm) == "string" and realm ~= "") and realm or nil
end

-- Every place that captures a player's name goes through this one helper
local UnitNameAndRealm = GetFullPlayerName

Engine.StripRealm = StripRealm
Engine.NormalizeNameKey = NormalizeNameKey
Engine.GetFullPlayerName = GetFullPlayerName

-- True for the opponent of the duel in progress (State.Duel, see the Duels section)
IsDuelOpponentUnit = function(unit)
    local duel = Engine.State.Duel
    if not duel then return false end
    if GetTime() - (duel.since or 0) > Tune.DUEL_STATE_MAX_AGE then
        Engine.State.Duel = nil
        return false
    end
    local name = UnitNameAndRealm(unit)
    return name ~= nil and NormalizeNameKey(name) == duel.key
end

---------------------------------------------------------------------------
-- Saved Variables
---------------------------------------------------------------------------

function Engine:InitializeDB()
    -- A first-time player (no saved settings yet) starts on the simple menu; everyone who has
    -- played before keeps the full tabs they know
    local firstTime = type(MonologueDB) ~= "table" or next(MonologueDB) == nil
    if type(MonologueDB) ~= "table" then MonologueDB = {} end
    if MonologueDB.menuMode ~= "SIMPLE" and MonologueDB.menuMode ~= "FULL" then
        MonologueDB.menuMode = firstTime and "SIMPLE" or "FULL"
    end
    -- ...and with two buttons out, so they find out their character can talk on demand
    if firstTime then MonologueDB.greetButtonShown, MonologueDB.sayButtonShown = true, true end
    if type(MonologueCharDB) ~= "table" then MonologueCharDB = {} end

    -- Progression data saved account-wide by earlier builds moves to the first
    -- character that loads, then leaves the global table.
    for _, key in ipairs(Tune.CHAR_DB_KEYS) do
        local stale = MonologueDB[key]
        if stale ~= nil then
            local current = MonologueCharDB[key]
            if type(stale) == "table" and next(stale) ~= nil
                and (type(current) ~= "table" or next(current) == nil) then
                MonologueCharDB[key] = stale
            end
            MonologueDB[key] = nil
        end
    end

    for k, v in pairs(Tune.DEFAULT_CONFIG) do
        if MonologueDB[k] == nil then
            MonologueDB[k] = DeepCopy(v)
        end
    end

    MonologueDB.translationIntensity = Clamp(math.floor(tonumber(MonologueDB.translationIntensity) or 2), 0, 3)
    MonologueDB.chattiness = Clamp(tonumber(MonologueDB.chattiness) or 1.0, 0, 3)
    MonologueDB.pullEvery = Clamp(math.floor(tonumber(MonologueDB.pullEvery) or 3), 1, 10)
    MonologueDB.situationChance = Clamp(math.floor(tonumber(MonologueDB.situationChance) or 40), 0, 100)
    MonologueDB.globalBreath = Clamp(tonumber(MonologueDB.globalBreath) or 45, 5, 600)
    MonologueDB.ownStoryShare = Clamp(math.floor(tonumber(MonologueDB.ownStoryShare) or 30), 0, 100)
    if MonologueDB.openWorldSpeech ~= "SAY" and MonologueDB.openWorldSpeech ~= "EMOTE" then
        MonologueDB.openWorldSpeech = "EMOTE"
    end
    if MonologueDB.battleCryChannel ~= "SAY" and MonologueDB.battleCryChannel ~= "YELL" then
        MonologueDB.battleCryChannel = "YELL"
    end
    if MonologueDB.backgroundSpeech ~= "LOCAL" and MonologueDB.backgroundSpeech ~= "QUEUE" then
        MonologueDB.backgroundSpeech = "LOCAL"
    end
    MonologueDB.debugMode = MonologueDB.debugMode == true
    MonologueDB.strictSafeMode = MonologueDB.strictSafeMode == true
    MonologueDB.castSendBlocked = nil   -- retired: cast events never send any more
    MonologueDB.keypressBlocked = nil   -- retired (the jump route was removed)
    MonologueDB.greetButtonShown = MonologueDB.greetButtonShown == true
    MonologueDB.tauntButtonShown = MonologueDB.tauntButtonShown == true
    MonologueDB.emoteReplies = MonologueDB.emoteReplies ~= false
    -- Ability-press voice: where /s lines may be said (menu: My Voice tab)
    if type(MonologueDB.pressVoice) ~= "table" then MonologueDB.pressVoice = {} end
    for key, default in pairs(Tune.PRESS_VOICE_DEFAULTS) do
        if type(MonologueDB.pressVoice[key]) ~= type(default) then MonologueDB.pressVoice[key] = default end
    end
    MonologueDB.pressVoice.gap = Clamp(MonologueDB.pressVoice.gap, 30, 900)
    if type(MonologueDB.pressVoiceBlocked) ~= "table" then MonologueDB.pressVoiceBlocked = {} end
    self:ForgetStale()
    MonologueDB.enabled = MonologueDB.enabled ~= false
    MonologueDB.channelStepdown = MonologueDB.channelStepdown ~= false
    -- Which chat channels the translator works in (General tab, "Translate In"). New installs
    -- get Say, Yell and Party; an existing install that had the group step-down switched off
    -- (so raid chat was translated) keeps Raid and Instance on.
    if type(MonologueDB.translateChannels) ~= "table" then
        local groupOn = MonologueDB.channelStepdown == false
        MonologueDB.translateChannels = {
            SAY = true, YELL = true, PARTY = true, RAID = groupOn, INSTANCE = groupOn,
            GUILD = false, OFFICER = false, WHISPER = false,
        }
    end
    for _, key in ipairs({ "SAY", "YELL", "PARTY", "RAID", "INSTANCE", "GUILD", "OFFICER", "WHISPER" }) do
        MonologueDB.translateChannels[key] = MonologueDB.translateChannels[key] == true
    end
    -- The Battle Cry button became opt-in: hide it once for existing installs, after which
    -- the player's own choice (checkbox or /mono button) is kept
    if not MonologueDB.cryButtonOptIn then
        MonologueDB.cryButtonOptIn = true
        MonologueDB.buttonShown = false
    end
    MonologueDB.buttonShown = MonologueDB.buttonShown == true
    MonologueDB.pressVoice = type(MonologueDB.pressVoice) == "table" and MonologueDB.pressVoice or nil
    if MonologueDB.pressVoice then MonologueDB.pressVoice.arena = nil end
    if type(MonologueDB.pressVoiceBlocked) == "table" then MonologueDB.pressVoiceBlocked.arena = nil end
    MonologueDB.minimapShown = MonologueDB.minimapShown ~= false
    MonologueDB.minimapAngle = tonumber(MonologueDB.minimapAngle) or 215
    if type(MonologueDB.buttonPos) ~= "table" then MonologueDB.buttonPos = nil end
    for _, key in ipairs(Tune.CHAR_DB_KEYS) do
        if type(MonologueCharDB[key]) ~= "table" then MonologueCharDB[key] = {} end
    end
end

---------------------------------------------------------------------------
-- Bloat Prevention & Long-Term Ledger Hygiene Engine
---------------------------------------------------------------------------

local function IsProtectedRival(rival)
    return ((rival.kills or 0) + (rival.deaths or 0)) >= Tune.NEMESIS_THRESHOLD or rival.pinned
end

function Engine:PruneRivals(maxEntries)
    if not MonologueCharDB or not MonologueCharDB.Rivals then return end

    maxEntries = maxEntries or Tune.MAX_RIVALS
    local now = GetServerTime()

    -- Pass 1: Evict stale single-clash and non-Nemesis entries
    for name, rival in pairs(MonologueCharDB.Rivals) do
        if type(rival) ~= "table" then
            MonologueCharDB.Rivals[name] = nil
        elseif not rival.pinned then
            local totalClashes = (rival.kills or 0) + (rival.deaths or 0)
            local ageInDays = (now - (rival.lastSeen or 0)) / Tune.DAY_SECONDS

            if totalClashes <= 1 and ageInDays > 30 then
                MonologueCharDB.Rivals[name] = nil
            elseif totalClashes < Tune.NEMESIS_THRESHOLD and ageInDays > 90 then
                MonologueCharDB.Rivals[name] = nil
            end
        end
    end

    -- Pass 2: Enforce strict LRU cap protecting Nemesis and pinned rivals
    local rivalList = {}
    for name, rival in pairs(MonologueCharDB.Rivals) do
        rivalList[#rivalList + 1] = { name = name, rival = rival }
    end

    if #rivalList > maxEntries then
        table.sort(rivalList, function(a, b)
            local aProtected = IsProtectedRival(a.rival) and true or false
            local bProtected = IsProtectedRival(b.rival) and true or false
            if aProtected ~= bProtected then
                return aProtected
            end
            return (a.rival.lastSeen or 0) > (b.rival.lastSeen or 0)
        end)

        for i = maxEntries + 1, #rivalList do
            MonologueCharDB.Rivals[rivalList[i].name] = nil
        end
    end
end

-- SkirmishHistory stores one aggregated counter per zone instead of per-fight
-- logs (zone compression). Stale zones expire and the table is LRU-capped.
function Engine:PruneSkirmishHistory(maxZones)
    if not MonologueCharDB or not MonologueCharDB.SkirmishHistory then return end

    maxZones = maxZones or Tune.MAX_SKIRMISH_ZONES
    local now = GetServerTime()
    local history = MonologueCharDB.SkirmishHistory

    local zoneList = {}
    for zone, entry in pairs(history) do
        if type(entry) ~= "table" or (now - (entry.lastSeen or 0)) / Tune.DAY_SECONDS > Tune.SKIRMISH_TTL_DAYS then
            history[zone] = nil
        else
            zoneList[#zoneList + 1] = { zone = zone, lastSeen = entry.lastSeen or 0 }
        end
    end

    if #zoneList > maxZones then
        table.sort(zoneList, function(a, b) return a.lastSeen > b.lastSeen end)
        for i = maxZones + 1, #zoneList do
            history[zoneList[i].zone] = nil
        end
    end
end

function Engine:RecordSkirmish(zone)
    if not MonologueCharDB or not zone or zone == "" then return end
    local now = GetServerTime()
    local entry = MonologueCharDB.SkirmishHistory[zone] or { count = 0, firstSeen = now, lastSeen = now }
    entry.count = (entry.count or 0) + 1
    entry.lastSeen = now
    MonologueCharDB.SkirmishHistory[zone] = entry
    self:PruneSkirmishHistory(Tune.MAX_SKIRMISH_ZONES)
end

function Engine:IsDejaVuZone(zone)
    local history = MonologueCharDB and MonologueCharDB.SkirmishHistory
    local entry = history and zone and history[zone]
    if not entry then return false end
    local ageInDays = (GetServerTime() - (entry.lastSeen or 0)) / Tune.DAY_SECONDS
    return (entry.count or 0) >= Tune.DEJAVU_MIN_SKIRMISHES and ageInDays <= Tune.DEJAVU_WINDOW_DAYS
end

---------------------------------------------------------------------------
-- Deck-Shuffle Pool Retrieval (Prevents raw math.random repetition)
---------------------------------------------------------------------------

-- A pool's identity for deck purposes: its size plus its first and last lines. Profile
-- rebuilds create new tables with the same lines, and the deck must survive those.
local function PoolSignature(lines)
    return #lines .. "" .. tostring(lines[1]) .. "" .. tostring(lines[#lines])
end

-- Draws from a shuffled deck per category: every line comes up once before any repeats.
-- The last few lines said are remembered across reshuffles (and profile rebuilds), so a
-- fresh deck never opens with something you just heard.
function Engine:GetShuffledLine(categoryKey, linesTable)
    if type(linesTable) ~= "table" or #linesTable == 0 then return nil end
    categoryKey = categoryKey or "default"

    -- Only looking (engine/Choices.lua): draw from copies and put everything back
    local choosing = self.State.Choosing
    if choosing and not choosing.peeking then
        local deck, last = self.ShuffledPools[categoryKey], self.LastDrawn[categoryKey]
        self.ShuffledPools[categoryKey], self.LastDrawn[categoryKey] = DeepCopy(deck), DeepCopy(last)
        choosing.peeking = true
        local line = self:GetShuffledLine(categoryKey, linesTable)
        -- Only lines already on offer are left in this deck: look through the whole pool
        if line and choosing.taken[line] then
            self.ShuffledPools[categoryKey], choosing.whole = nil, true
            line = self:GetShuffledLine(categoryKey, linesTable)
            choosing.whole = nil
        end
        choosing.peeking = nil
        self.ShuffledPools[categoryKey], self.LastDrawn[categoryKey] = deck, last
        choosing.deck, choosing.line = categoryKey, line
        return line
    end

    local deck = self.ShuffledPools[categoryKey]
    local signature = PoolSignature(linesTable)

    -- Rebuild when exhausted or when the pool's contents changed
    if not deck or #deck == 0 or deck.signature ~= signature then
        local recent = self.LastDrawn[categoryKey]
        local avoid = {}
        if type(recent) == "table" then
            local keep = math.min(#recent, #linesTable - 1)
            for i = #recent - keep + 1, #recent do
                if recent[i] then avoid[recent[i]] = true end
            end
        end

        -- Lines already used, this session or an earlier one, stay out until the rest have
        -- had their turn (engine/Memory.lua)
        local source = {}
        for i = 1, #linesTable do
            if (choosing and (choosing.whole or self.State.Redealing)) or not self:IsLineUsed(categoryKey, linesTable[i]) then source[#source + 1] = linesTable[i] end
        end
        if #source == 0 then
            if not choosing then self:ForgetUsed(categoryKey) end
            source = linesTable
        end

        local fresh, held = {}, {}
        for i = 1, #source do
            local line = source[i]
            if avoid[line] then held[#held + 1] = line else fresh[#fresh + 1] = line end
        end
        -- Fisher-Yates shuffle of the fresh lines
        for i = #fresh, 2, -1 do
            local j = math.random(i)
            fresh[i], fresh[j] = fresh[j], fresh[i]
        end
        -- Lines are drawn from the end, so recently said ones go to the front (drawn last)
        deck = { signature = signature }
        for _, line in ipairs(held) do deck[#deck + 1] = line end
        for _, line in ipairs(fresh) do deck[#deck + 1] = line end
        self.ShuffledPools[categoryKey] = deck
    end

    -- The moment-word check (LineFitsMoment) lets a few pools say what they like: stories
    -- tell the past, and dungeon and zone lines were written for exactly where you are
    self.State.DrawingDeck = categoryKey
    local line = table.remove(deck)
    -- Cross-party echo suppression: skip a line a party member just said (draw the next card;
    -- the skipped one goes to the bottom of the deck)
    if self.IsPartyEcho and #deck > 0 and self:IsPartyEcho(line) then
        for _ = 1, #deck do
            table.insert(deck, 1, line)
            line = table.remove(deck)
            if not self:IsPartyEcho(line) then break end
        end
        self:Debug("echo suppressed: a party member just said that line")
    end
    -- Said recently (in any pool, this session or the last): draw another if there is one
    if self.IsRecentlySaid and #deck > 0 and self:IsRecentlySaid(line) then
        for _ = 1, #deck do
            table.insert(deck, 1, line)
            line = table.remove(deck)
            if not self:IsRecentlySaid(line) then break end
        end
    end
    -- Requires rule: a line whose detail tokens ({weapon}, {party}, ...) can't be filled
    -- right now goes to the bottom of the deck and the next card is drawn
    if self.LineDetailsAvailable and not self:LineDetailsAvailable(line) then
        local found = false
        for _ = 1, #deck do
            table.insert(deck, 1, line)
            line = table.remove(deck)
            if self:LineDetailsAvailable(line) then found = true; break end
        end
        if not found then
            table.insert(deck, 1, line)
            self.State.DrawingDeck = nil
            -- Only cards that don't fit are left (the rest were drawn): deal a fresh deck once,
            -- or a pool could stall on a tank's line forever
            if #deck < #linesTable and not self.State.Redealing then
                self.State.Redealing = true
                self.ShuffledPools[categoryKey] = nil
                if not choosing then self:ForgetUsed(categoryKey) end
                local again = self:GetShuffledLine(categoryKey, linesTable)
                self.State.Redealing = nil
                return again
            end
            self:Debug("no line in " .. categoryKey .. " fits right now (missing details, or the wrong time or place)")
            return nil
        end
    end
    self.State.DrawingDeck = nil
    if not choosing then self:NoteLineDrawn(categoryKey, line) end
    return line
end

-- A line is being said: remembered as the latest, as said recently, and as used
function Engine:NoteLineDrawn(categoryKey, line)
    local recent = self.LastDrawn[categoryKey]
    if type(recent) ~= "table" then
        recent = {}
        self.LastDrawn[categoryKey] = recent
    end
    recent[#recent + 1] = line
    if #recent > 3 then table.remove(recent, 1) end
    if self.NoteRecentLine then self:Try("NoteRecentLine", self.NoteRecentLine, self, line) end
    self:Try("NoteUsed", self.NoteUsed, self, categoryKey, line)
end

---------------------------------------------------------------------------
-- Boss Feats
---------------------------------------------------------------------------

function Engine:IsValidFeat(featKey)
    for _, key in pairs(self.BossRegistry) do
        if key == featKey then return true end
    end
    for _, key in pairs(self.Data.Bosses) do
        if key == featKey then return true end
    end
    return false
end

function Engine:GetFeatForEncounter(encounterID)
    return self.Data.Bosses[encounterID] or self.BossRegistry[encounterID]
end

-- Boss Feat Unlock Helper
function Engine:UnlockFeat(featKey)
    if type(featKey) ~= "string" or featKey == "" or not MonologueCharDB then return false end
    featKey = featKey:upper()

    if not self:IsValidFeat(featKey) then
        Print("Unknown boss feat '" .. featKey .. "'. Feats are limited to registered WoW Forever encounters.")
        return false
    end

    MonologueCharDB.Feats = MonologueCharDB.Feats or {}
    if MonologueCharDB.Feats[featKey] then return false end

    MonologueCharDB.Feats[featKey] = true
    self:BuildActiveProfile()
    DEFAULT_CHAT_FRAME:AddMessage("|cff00ccffMonologue Feat Unlocked:|r " .. featKey)
    return true
end

---------------------------------------------------------------------------
-- Profile Assembly Engine
---------------------------------------------------------------------------

function Engine:GetGrowthStage(level)
    level = tonumber(level) or 1
    for _, bracket in ipairs(Tune.GROWTH_BRACKETS) do
        if level >= bracket.minLevel then
            return bracket.arc, bracket.stageKey
        end
    end
    return "stage1", "Stage1_Early"
end

-- Bracket descriptors (lowest level first) for configuration front-ends
function Engine:GetGrowthBrackets()
    local list = {}
    for i = #Tune.GROWTH_BRACKETS, 1, -1 do
        local bracket = Tune.GROWTH_BRACKETS[i]
        local nextBracket = Tune.GROWTH_BRACKETS[i - 1]
        local upper = nextBracket and (nextBracket.minLevel - 1) or Tune.MAX_PLAYER_LEVEL_CAP
        list[#list + 1] = { arc = bracket.arc, stageKey = bracket.stageKey, minLevel = bracket.minLevel, maxLevel = upper }
    end
    return list
end

-- Installed persona keys, excluding schema templates
function Engine:GetPersonaKeys()
    local keys = {}
    for key in pairs(self.Data.Personas) do
        if type(key) == "string" and not key:find("^_Template") then
            keys[#keys + 1] = key
        end
    end
    table.sort(keys)
    return keys
end

function Engine:GetPersonaDisplayName(personaKey)
    local persona = personaKey and self.Data.Personas[personaKey]
    if type(persona) == "table" and type(persona.displayName) == "string" then
        return persona.displayName
    end
    return personaKey
end

-- Assigns a persona to a growth stage for the current character (nil clears it)
function Engine:SetGrowthArcPersona(arc, personaKey)
    if not MonologueCharDB then return false end

    local validArc = false
    for _, bracket in ipairs(Tune.GROWTH_BRACKETS) do
        if bracket.arc == arc then validArc = true end
    end
    if not validArc then return false end
    if personaKey ~= nil and not self.Data.Personas[personaKey] then return false end

    MonologueCharDB.GrowthArc[arc] = personaKey
    self:BuildActiveProfile()
    return true
end

-- Profile keys are matched to the logged-in character by exact name first
-- ("Name-Realm", then "Name"), then by a normalized form that ignores case, spaces,
-- hyphens and apostrophes, so a profile keyed "CarlNage" matches a character shown as
-- "Carl Nage", "Carl-Nage" or "Carl" on a realm named "Nage".
local NormalizeProfileKey = NormalizeNameKey

function Engine:GetCharacterProfileKey()
    local name, realm = GetFullPlayerName("player")
    realm = realm or GetNormalizedRealmName()
    if not name then return nil end

    if realm and self.Data.Profiles[name .. "-" .. realm] then
        return name .. "-" .. realm
    end
    if self.Data.Profiles[name] then
        return name
    end

    local wanted = { [NormalizeProfileKey(name)] = true }
    if realm and realm ~= "" then
        wanted[NormalizeProfileKey(name .. realm)] = true
    end
    for key in pairs(self.Data.Profiles) do
        if type(key) == "string" and not key:find("^_Template") and wanted[NormalizeProfileKey(key)] then
            return key
        end
    end
    return nil
end

-- Finds the guild pack in Data.Guilds whose guildName matches the player's guild,
-- ignoring case, spaces and punctuation. A pack may also list alternative names in
-- guildNames = { "Name", ... }. Returns the pack's key, or nil.
function Engine:FindGuildPackKey(guildName)
    if type(guildName) ~= "string" or guildName == "" then return nil end
    local wanted = NormalizeProfileKey(guildName)

    local keys = {}
    for key in pairs(self.Data.Guilds) do
        if type(key) == "string" and not key:find("^_Template") then keys[#keys + 1] = key end
    end
    table.sort(keys)

    for _, key in ipairs(keys) do
        local pack = self.Data.Guilds[key]
        if type(pack) == "table" then
            if type(pack.guildName) == "string" and NormalizeProfileKey(pack.guildName) == wanted then
                return key
            end
            if type(pack.guildNames) == "table" then
                for _, alias in ipairs(pack.guildNames) do
                    if NormalizeProfileKey(alias) == wanted then return key end
                end
            end
        end
    end
    return nil
end

---------------------------------------------------------------------------
-- Custom Voice (MonologueCharDB.CustomVoice): in-game, per-character voice settings
-- layered on top of everything else. Never mutates the static pack tables.
---------------------------------------------------------------------------

Tune.CV_MAX_ITEMS = 30        -- per list (oaths, battle cries, swaps)
Tune.CV_MAX_TEXT = 120        -- bytes per line / swap value
Tune.CV_MAX_KEY = 40          -- bytes per swap trigger
Tune.CV_HEADER = "MONO1:"

local function CVCleanText(text, limit)
    if type(text) ~= "string" then return nil end
    text = strtrim((text:gsub("[%c|]", " ")))   -- no control chars or color/escape pipes
    if text == "" then return nil end
    if #text > limit then text = text:sub(1, limit) end
    return text
end

-- "a, b, c" -> { "a", "b", "c" }, one entry -> "a"
local function CVParseVariants(value)
    if type(value) ~= "string" then return nil end
    local variants = {}
    for piece in value:gmatch("[^,]+") do
        piece = strtrim(piece)
        if piece ~= "" then variants[#variants + 1] = piece end
    end
    if #variants == 0 then return nil end
    if #variants == 1 then return variants[1] end
    return variants
end

-- Azeroth Identity fields (My Voice tab): clan key, custom clan name, hometown, allegiance key,
-- profession key (nil = auto-detect)
Tune.CV_IDENTITY_FIELDS = { "clan", "clanName", "hometown", "allegiance", "profession",
    "upbringing", "trait", "trait2", "dialectStrength", "oath", "nemesis", "catchphrase", "companion", "taunts", "nicknames", "role", "tongue" }
-- Enemy Faction (My Voice): how mean taunts are (nil = Off), and race nicknames in your chat
-- (nil = Off; ENEMY = the other faction's races, ALL = every race). Lines: situations/Taunts.lua
Tune.TAUNT_LEVELS = { CIVIL = "Civil", ROUGH = "Rough", SAVAGE = "Savage" }
Tune.NICKNAME_MODES = { ENEMY = true, ALL = true }
-- Role in a group (My Voice, /mono role): nil = worked out for you (Engine:PlayerRole)
Tune.ROLE_MODES = { TANK = "Tank", HEALER = "Healer", DAMAGE = "Damage" }
-- Your race's own tongue (My Voice, /mono tongue): nil = KIN (with your own race only)
Tune.TONGUE_MODES = { OFF = "Off", KIN = "Kin only", SOMETIMES = "Sometimes" }
Tune.TAUNT_SHARE = 0.5     -- a target-change line at an enemy player that is a taunt, when one fits
Tune.TAUNT_BUTTON_GAP = 6  -- seconds between taunts from the button, keybind or /mono taunt
-- Taunt on charge (My Voice > Enemy Faction, per character: MonologueCharDB.tauntOnCharge):
-- these moves at an enemy player of the other faction always taunt them
Tune.TAUNT_CHARGE_SPELLS = { ["charge"] = true, ["intercept"] = true, ["feral charge"] = true,
    ["feral charge - bear"] = true, ["feral charge - cat"] = true }
Tune.TAUNT_CHARGE_GAP = 4  -- seconds, so Charge then Intercept on the same player taunts once
-- Character Anchors (free text): longer than names
Tune.CV_MAX_ANCHOR = 80
Tune.CV_ANCHOR_FIELDS = { oath = true, nemesis = true, catchphrase = true, companion = true }
-- Dialect Strength (My Voice): nil = Full (follows the General tab), LIGHT, CLEAN
Tune.CV_DIALECT_STRENGTHS = { LIGHT = true, CLEAN = true }
Tune.CV_MAX_NAME = 40

local function CVNewTable()
    return { oaths = {}, wordSwaps = {}, phraseSwaps = {}, battleCries = {}, raceStances = {}, extraLines = {}, quirks = {}, stories = {} }
end

-- Quirks (Abilities tab): "when <trigger> matching <text> [only if <condition>], say one of
-- these lines". Each: { trigger, match, cond, chance, lines }. Run by Monologue_Quirks.lua.
--   trigger  ITEM (equip or loot an item), PLACE (enter a zone or subzone), TARGET (target a
--            creature or player), CHAT (someone near you or in your group says a word)
--   match    text matched in the item's name, type or quality / the place / the target's name,
--            type, family, race or class / a whole word in the message ("" = anything; CHAT
--            needs a word)
--   cond     ALWAYS, COMBAT, PEACE, DUNGEON, RESTING, HAS:<profession>, NOT:<profession>,
--            MOOD:<mood>
--   chance   100, 60, 30 or 10 (percent)
Tune.QUIRK_TRIGGERS = { ITEM = true, PLACE = true, TARGET = true, CHAT = true }
Tune.QUIRK_CHANCES = { [100] = true, [60] = true, [30] = true, [10] = true }
Tune.QUIRK_MAX = 20
Tune.QUIRK_MAX_LINES = 12
Tune.QUIRK_MAX_MATCH = 40

function Engine:QuirkConditionValid(cond)
    if cond == "ALWAYS" or cond == "COMBAT" or cond == "PEACE" or cond == "DUNGEON" or cond == "RESTING" then return true end
    local kind, value = tostring(cond):match("^(%u+):(%a+)$")
    if kind == "HAS" or kind == "NOT" then return self.Data.Professions[value] ~= nil end
    if kind == "MOOD" then return type(Tune.MOODS) == "table" and Tune.MOODS[value] ~= nil end
    return false
end

-- Cross-race stances, from friendliest to coldest (labels live in Monologue_UI.lua)
Tune.CV_STANCES = {
    WARM = true,        -- warm, respectful
    ADMIRING = true,    -- looks up to them
    PLAYFUL = true,     -- teasing, good-natured ribbing
    WARY = true,        -- distrustful, keeps an eye on them
    GRUFF = true,       -- rivalry, stubborn pride
    DISDAINFUL = true,  -- looks down on them
}

-- Returns this character's CustomVoice table, creating or repairing it as needed
function Engine:GetCustomVoice()
    if not MonologueCharDB then return nil end
    local cv = MonologueCharDB.CustomVoice
    if type(cv) ~= "table" then
        cv = CVNewTable()
        MonologueCharDB.CustomVoice = cv
    end
    for _, key in ipairs({ "oaths", "wordSwaps", "phraseSwaps", "battleCries", "raceStances", "extraLines" }) do
        if type(cv[key]) ~= "table" then cv[key] = {} end
    end
    -- Your lines for single spells and moments: string keys, lists of non-empty strings
    for poolKey, list in pairs(cv.extraLines) do
        local clean = {}
        if type(poolKey) == "string" and type(list) == "table" then
            for _, line in ipairs(list) do
                if type(line) == "string" and line ~= "" then clean[#clean + 1] = line end
            end
        end
        cv.extraLines[poolKey] = #clean > 0 and clean or nil
    end
    -- Quirks: known triggers, a short match text, a valid condition and chance, clean lines
    local quirks = {}
    for _, q in ipairs(type(cv.quirks) == "table" and cv.quirks or {}) do
        if type(q) == "table" and Tune.QUIRK_TRIGGERS[q.trigger] and #quirks < Tune.QUIRK_MAX then
            q.match = type(q.match) == "string" and CVCleanText(q.match, Tune.QUIRK_MAX_MATCH) or ""
            if not Engine:QuirkConditionValid(q.cond) then q.cond = "ALWAYS" end
            q.chance = Tune.QUIRK_CHANCES[tonumber(q.chance)] and tonumber(q.chance) or 60
            local lines = {}
            for _, line in ipairs(type(q.lines) == "table" and q.lines or {}) do
                local text = type(line) == "string" and CVCleanText(line, Tune.CV_MAX_TEXT) or nil
                if text and #lines < Tune.QUIRK_MAX_LINES then lines[#lines + 1] = text end
            end
            q.lines = lines
            if #lines > 0 and not (q.trigger == "CHAT" and q.match == "") then quirks[#quirks + 1] = q end
        end
    end
    cv.quirks = quirks
    -- Written stories (Stories tab): a title and up to STORY_MAX_PARTS clean parts each
    local stories = {}
    for _, st in ipairs(type(cv.stories) == "table" and cv.stories or {}) do
        if type(st) == "table" and #stories < Tune.STORY_MAX then
            local title = type(st.title) == "string" and CVCleanText(st.title, Tune.STORY_MAX_TITLE) or nil
            local parts = {}
            for _, part in ipairs(type(st.parts) == "table" and st.parts or {}) do
                local text = type(part) == "string" and CVCleanText(part, Tune.STORY_MAX_PART) or nil
                if text and #parts < Tune.STORY_MAX_PARTS then parts[#parts + 1] = text end
            end
            if title and #parts > 0 then stories[#stories + 1] = { title = title, parts = parts } end
        end
    end
    cv.stories = stories
    -- Old openers and closers (before 0.1.3) become oaths: "By Magni's beard," and
    -- ", by Magni's beard!" both turn into "By Magni's beard!"
    for _, oldKey in ipairs({ "openers", "closers", "suffixes" }) do
        if type(cv[oldKey]) == "table" then
            for _, line in ipairs(cv[oldKey]) do
                if type(line) == "string" then
                    line = strtrim((line:gsub("^[%s,;:]+", ""):gsub("[%s,;:]+$", "")))
                    if line:find("%a") and #cv.oaths < Tune.CV_MAX_ITEMS then
                        line = line:sub(1, 1):upper() .. line:sub(2)
                        if not line:find("[%.!%?]$") then line = line .. "!" end
                        local duplicate = false
                        for _, existing in ipairs(cv.oaths) do
                            if type(existing) == "string" and existing:lower() == line:lower() then duplicate = true end
                        end
                        if not duplicate then cv.oaths[#cv.oaths + 1] = line end
                    end
                end
            end
        end
        cv[oldKey] = nil
    end
    -- Lists: keep only non-empty strings, in order (also closes any holes)
    for _, key in ipairs({ "oaths", "battleCries" }) do
        local clean = {}
        for _, line in ipairs(cv[key]) do
            if type(line) == "string" and line ~= "" then clean[#clean + 1] = line end
        end
        cv[key] = clean
    end
    -- Maps: string keys and string values only; stances must be WARM or GRUFF
    for _, key in ipairs({ "wordSwaps", "phraseSwaps", "raceStances" }) do
        local doomed = {}
        for k, val in pairs(cv[key]) do
            if type(k) ~= "string" or k == "" or type(val) ~= "string" or val == ""
                or (key == "raceStances" and not Tune.CV_STANCES[val]) then
                doomed[#doomed + 1] = k
            end
        end
        for _, k in ipairs(doomed) do cv[key][k] = nil end
    end
    if type(cv.persona) ~= "string" or cv.persona == "" then cv.persona = nil end
    if type(cv.guildGreeting) ~= "string" or cv.guildGreeting == "" then cv.guildGreeting = nil end
    if type(cv.racePreset) ~= "string" or cv.racePreset == "" or cv.racePreset == "Default" then cv.racePreset = nil end
    -- Azeroth Identity: plain strings or nothing (validated again where they are used)
    for _, key in ipairs(Tune.CV_IDENTITY_FIELDS) do
        if type(cv[key]) ~= "string" or cv[key] == "" then cv[key] = nil end
    end
    if cv.allegiance and not Engine.Data.Allegiances[cv.allegiance] then cv.allegiance = nil end
    if cv.profession and not Engine.Data.Professions[cv.profession] then cv.profession = nil end
    if cv.upbringing and not Engine.Data.Upbringings[cv.upbringing] then cv.upbringing = nil end
    if cv.trait and not Engine.Data.Traits[cv.trait] then cv.trait = nil end
    if cv.trait2 and (not Engine.Data.Traits[cv.trait2] or cv.trait2 == cv.trait) then cv.trait2 = nil end
    if cv.dialectStrength and not Tune.CV_DIALECT_STRENGTHS[cv.dialectStrength] then cv.dialectStrength = nil end
    if cv.taunts and not Tune.TAUNT_LEVELS[cv.taunts] then cv.taunts = nil end
    if cv.nicknames and not Tune.NICKNAME_MODES[cv.nicknames] then cv.nicknames = nil end
    if cv.role and not Tune.ROLE_MODES[cv.role] then cv.role = nil end
    if cv.tongue and (cv.tongue == "KIN" or not Tune.TONGUE_MODES[cv.tongue]) then cv.tongue = nil end
    return cv
end

function Engine:HasCustomVoice()
    local cv = MonologueCharDB and MonologueCharDB.CustomVoice
    if type(cv) ~= "table" then return false end
    for _, key in ipairs(Tune.CV_IDENTITY_FIELDS) do
        if cv[key] ~= nil then return true end
    end
    return cv.persona ~= nil or cv.guildGreeting ~= nil or cv.racePreset ~= nil
        or next(cv.raceStances or {}) ~= nil or #(cv.oaths or cv.openers or {}) > 0
        or #(cv.closers or {}) > 0 or #(cv.battleCries or {}) > 0
        or next(cv.wordSwaps or {}) ~= nil or next(cv.phraseSwaps or {}) ~= nil
        or next(cv.extraLines or {}) ~= nil or #(cv.quirks or {}) > 0 or #(cv.stories or {}) > 0
end

-- Adds a line to the quirk with this trigger, match, condition and chance (made if new).
-- Returns ok, message.
function Engine:QuirkAddLine(trigger, match, cond, chance, text)
    local cv = self:GetCustomVoice()
    if not cv then return false end
    if not Tune.QUIRK_TRIGGERS[trigger] then return false, "Pick what sets the quirk off first." end
    match = CVCleanText(match or "", Tune.QUIRK_MAX_MATCH) or ""
    if trigger == "CHAT" and match == "" then return false, "A chat quirk needs a word to listen for." end
    if not self:QuirkConditionValid(cond) then cond = "ALWAYS" end
    chance = Tune.QUIRK_CHANCES[tonumber(chance)] and tonumber(chance) or 60
    local line = CVCleanText(text, Tune.CV_MAX_TEXT)
    if not line then return false, "Type a line first." end
    for _, q in ipairs(cv.quirks) do
        if q.trigger == trigger and q.match:lower() == match:lower() and q.cond == cond and q.chance == chance then
            for _, existing in ipairs(q.lines) do
                if existing:lower() == line:lower() then return false, "That quirk already has that line." end
            end
            if #q.lines >= Tune.QUIRK_MAX_LINES then return false, "That quirk is full (" .. Tune.QUIRK_MAX_LINES .. " lines)." end
            q.lines[#q.lines + 1] = line
            return true
        end
    end
    if #cv.quirks >= Tune.QUIRK_MAX then return false, "You have the most quirks allowed (" .. Tune.QUIRK_MAX .. ")." end
    cv.quirks[#cv.quirks + 1] = { trigger = trigger, match = match, cond = cond, chance = chance, lines = { line } }
    return true
end

-- Written stories (Stories tab, /mono story <title>): { title, parts = { ... } }, each part
-- said on its own click or key press, with your accent and tokens
Tune.STORY_MAX = 20
Tune.STORY_MAX_PARTS = 10
Tune.STORY_MAX_PART = 230    -- characters per part (room for the accent within one chat line)
Tune.STORY_MAX_TITLE = 40

-- One part per line of text: blank lines dropped, each part trimmed and capped.
-- Returns parts, cut (true when something was too long or past the part limit)
function Engine:StorySplitParts(text)
    local parts, cut = {}, false
    for raw in (tostring(text or "") .. "\n"):gmatch("([^\n]*)\n") do
        local line = strtrim((raw:gsub("\r", "")))
        if line ~= "" then
            if #parts >= Tune.STORY_MAX_PARTS then cut = true
            else
                local clean = CVCleanText(line, Tune.STORY_MAX_PART)
                if clean then
                    if #clean < #line then cut = true end
                    parts[#parts + 1] = clean
                end
            end
        end
    end
    return parts, cut
end

function Engine:GetWrittenStories()
    local cv = self:GetCustomVoice()
    if not cv then return {} end
    cv.stories = type(cv.stories) == "table" and cv.stories or {}
    return cv.stories
end

-- Saves a story (index nil = a new one). Returns ok, message, index.
function Engine:StorySave(index, title, text)
    local stories = self:GetWrittenStories()
    title = CVCleanText(title or "", Tune.STORY_MAX_TITLE)
    if not title then return false, "Give your story a title." end
    local parts, cut = self:StorySplitParts(text)
    if #parts == 0 then return false, "Write at least one part (one per line)." end
    for i, st in ipairs(stories) do
        if i ~= index and st.title:lower() == title:lower() then return false, "You already have a story called that." end
    end
    if not index then
        if #stories >= Tune.STORY_MAX then return false, "You have the most stories allowed (" .. Tune.STORY_MAX .. ")." end
        index = #stories + 1
    end
    if not stories[index] and index ~= #stories + 1 then return false, "That story is gone." end
    stories[index] = { title = title, parts = parts }
    return true, cut and ("Saved. Some of it was cut: up to " .. Tune.STORY_MAX_PARTS .. " parts of "
        .. Tune.STORY_MAX_PART .. " characters.") or "Saved.", index
end

function Engine:StoryRemove(index)
    local stories = self:GetWrittenStories()
    if not stories[index] then return false end
    table.remove(stories, index)
    self.State.Story = nil
    return true
end

-- A story by number or (start of) title. Returns index or nil.
function Engine:FindWrittenStory(query)
    local stories = self:GetWrittenStories()
    local n = tonumber(query)
    if n and stories[n] then return n end
    query = tostring(query or ""):lower()
    if query == "" then return nil end
    for i, st in ipairs(stories) do if st.title:lower() == query then return i end end
    for i, st in ipairs(stories) do if st.title:lower():sub(1, #query) == query then return i end end
    return nil
end

-- Removes one line (lineIndex) or, without one, the whole quirk at index
function Engine:QuirkRemove(index, lineIndex)
    local cv = self:GetCustomVoice()
    local q = cv and cv.quirks[index]
    if not q then return false end
    if lineIndex then
        table.remove(q.lines, lineIndex)
        if #q.lines > 0 then return true end
    end
    table.remove(cv.quirks, index)
    return true
end

local function CVAppendList(base, extra)
    local out = {}
    if type(base) == "table" then
        for _, line in ipairs(base) do out[#out + 1] = line end
    end
    for _, line in ipairs(extra) do out[#out + 1] = line end
    return out
end

-- Layers the custom voice over an already merged profile (merged is a private copy)
local function ApplyCustomVoice(merged, cv)
    if type(cv) ~= "table" then return false end
    local used = false

    local dialect = type(merged.Dialect) == "table" and merged.Dialect or {}
    -- My Oaths: usable in every moment (the "Any" group)
    if type(cv.oaths) == "table" and #cv.oaths > 0 then
        local base = type(dialect.oaths) == "table" and dialect.oaths or {}
        local oaths = { Greet = base.Greet, Fight = base.Fight, Hurt = base.Hurt }
        oaths.Any = CVAppendList(#base > 0 and base or base.Any, cv.oaths)
        dialect.oaths = oaths
        used = true
    end
    for _, swapKey in ipairs({ "wordSwaps", "phraseSwaps" }) do
        for from, to in pairs(cv[swapKey]) do
            local parsed = CVParseVariants(to)
            if type(from) == "string" and parsed then
                if type(dialect[swapKey]) ~= "table" then dialect[swapKey] = {} end
                dialect[swapKey][from:lower()] = parsed
                used = true
            end
        end
    end
    if used then merged.Dialect = dialect end

    if #cv.battleCries > 0 then
        local base = merged.BattleCry
        if not (type(base) == "table" and #base > 0) then
            local reactions = type(merged.SpellReactions) == "table" and merged.SpellReactions or nil
            base = reactions and reactions.Tier1_MajorCD
        end
        merged.BattleCry = CVAppendList(base, cv.battleCries)
        used = true
    end

    if cv.guildGreeting then
        local greetings = type(merged.GuildGreetings) == "table" and merged.GuildGreetings or {}
        greetings.Standard = CVAppendList(greetings.Standard, { cv.guildGreeting })
        merged.GuildGreetings = greetings
        used = true
    end

    -- Your own lines for single spells, moments and ability kinds (Abilities tab). The
    -- merged profile is a private copy, so its pools may be replaced or extended in place.
    if type(cv.extraLines) == "table" then
        local contextKeys = { Rare = true, Elite = true, Player = true, Hurt = true, Party = true }
        local data = Engine.Data
        for poolKey, lines in pairs(cv.extraLines) do
            local kind, key
            if type(poolKey) == "string" then kind, key = poolKey:match("^(%a+):(.+)$") end
            if kind and type(lines) == "table" and #lines > 0 then
                if kind == "Spell" then
                    if type(merged.SpellLines) ~= "table" then merged.SpellLines = {} end
                    local entry = merged.SpellLines[key]
                    if type(entry) ~= "table" then
                        merged.SpellLines[key] = CVAppendList(nil, lines)
                    elseif #entry > 0 then
                        local copy = CVAppendList(entry, lines)
                        for k, val in pairs(entry) do
                            if type(k) ~= "number" then copy[k] = val end
                        end
                        merged.SpellLines[key] = copy
                    else
                        -- Lines split by persona: yours join the default pool and every persona's
                        entry.Default = CVAppendList(entry.Default, lines)
                        for k, val in pairs(entry) do
                            if k ~= "Default" and not contextKeys[k] and type(val) == "table" and #val > 0 then
                                entry[k] = CVAppendList(val, lines)
                            end
                        end
                    end
                elseif kind == "Moment" then
                    if type(merged.Moments) ~= "table" then merged.Moments = {} end
                    local base = merged.Moments[key]
                    if not (type(base) == "table" and #base > 0) then base = data.MomentLines and data.MomentLines[key] end
                    merged.Moments[key] = CVAppendList(base, lines)
                elseif kind == "Ability" then
                    if type(merged.AbilityLines) ~= "table" then merged.AbilityLines = {} end
                    local base = merged.AbilityLines[key]
                    if not (type(base) == "table" and #base > 0) then
                        base = (type(merged.Moments) == "table" and merged.Moments[key])
                            or (data.AbilityLines and data.AbilityLines[key])
                            or (data.MomentLines and data.MomentLines[key])
                    end
                    merged.AbilityLines[key] = CVAppendList(base, lines)
                end
                used = true
            end
        end
    end
    return used
end

-- Mutators used by the My Voice tab. Each returns ok, message and rebuilds the profile.
function Engine:CustomVoiceAddLine(listKey, text)
    local cv = self:GetCustomVoice()
    if not cv or (listKey ~= "oaths" and listKey ~= "battleCries") then
        return false, "bad list"
    end
    text = CVCleanText(text, Tune.CV_MAX_TEXT)
    if not text then return false, "Type a line first." end
    local list = cv[listKey]
    if #list >= Tune.CV_MAX_ITEMS then return false, "That list is full (" .. Tune.CV_MAX_ITEMS .. ")." end
    for _, existing in ipairs(list) do
        if existing:lower() == text:lower() then return false, "Already in the list." end
    end
    list[#list + 1] = text
    self:BuildActiveProfile()
    return true
end

-- expectedText (optional) guards against a stale index, e.g. a double-click on [x]
function Engine:CustomVoiceRemoveLine(listKey, index, expectedText)
    local cv = self:GetCustomVoice()
    local list = cv and cv[listKey]
    if type(list) ~= "table" or not list[index] then return false end
    if expectedText ~= nil and list[index] ~= expectedText then return false end
    table.remove(list, index)
    self:BuildActiveProfile()
    return true
end

-- Your own lines for one spell, moment or ability kind (Abilities tab). poolKey is
-- "Spell:<name>", "Moment:<moment>" or "Ability:<kind>". Returns the list (may be empty).
function Engine:GetPoolLines(poolKey)
    local cv = self:GetCustomVoice()
    local list = cv and type(poolKey) == "string" and cv.extraLines[poolKey]
    return type(list) == "table" and list or {}
end

function Engine:CustomVoiceAddPoolLine(poolKey, text)
    local cv = self:GetCustomVoice()
    if not cv then return false, "bad list" end
    if not self:ValidPoolKey(poolKey) then return false, "Pick a spell or moment first." end
    text = CVCleanText(text, Tune.CV_MAX_TEXT)
    if not text then return false, "Type a line first." end
    local list = cv.extraLines[poolKey]
    if type(list) ~= "table" then
        local pools = 0
        for _ in pairs(cv.extraLines) do pools = pools + 1 end
        if pools >= Tune.POOL_KEYS_MAX then
            return false, "You already have lines for " .. pools .. " spells and moments (the most there can be)."
        end
        list = {}
        cv.extraLines[poolKey] = list
    end
    if #list >= Tune.CV_MAX_ITEMS then return false, "That list is full (" .. Tune.CV_MAX_ITEMS .. ")." end
    for _, existing in ipairs(list) do
        if existing:lower() == text:lower() then return false, "Already in the list." end
    end
    list[#list + 1] = text
    self:BuildActiveProfile()
    return true
end

-- expectedText (optional) guards against a stale index, e.g. a double-click on [x]
function Engine:CustomVoiceRemovePoolLine(poolKey, index, expectedText)
    local cv = self:GetCustomVoice()
    local list = cv and type(poolKey) == "string" and cv.extraLines[poolKey]
    if type(list) ~= "table" or type(list[index]) ~= "string" then return false end
    if expectedText and list[index] ~= expectedText then return false end
    table.remove(list, index)
    if #list == 0 then cv.extraLines[poolKey] = nil end
    self:BuildActiveProfile()
    return true
end

function Engine:CustomVoiceAddSwap(swapKey, from, to)
    local cv = self:GetCustomVoice()
    if not cv or (swapKey ~= "wordSwaps" and swapKey ~= "phraseSwaps") then return false, "bad swap type" end
    from = CVCleanText(from, Tune.CV_MAX_KEY)
    to = CVCleanText(to, Tune.CV_MAX_TEXT)
    if not from or not to then return false, "Fill in both From and To." end
    from = from:lower()
    if not CVParseVariants(to) then return false, "Fill in both From and To." end
    local count = 0
    for _ in pairs(cv[swapKey]) do count = count + 1 end
    if cv[swapKey][from] == nil and count >= Tune.CV_MAX_ITEMS then
        return false, "That swap list is full (" .. Tune.CV_MAX_ITEMS .. ")."
    end
    cv[swapKey][from] = to
    self:BuildActiveProfile()
    return true
end

function Engine:CustomVoiceRemoveSwap(swapKey, from)
    local cv = self:GetCustomVoice()
    if not cv or not cv[swapKey] or cv[swapKey][from] == nil then return false end
    cv[swapKey][from] = nil
    self:BuildActiveProfile()
    return true
end

local function IsSelectablePersona(key)
    return type(key) == "string" and Engine.Data.Personas[key] ~= nil and not key:find("^_Template")
end

function Engine:CustomVoiceSetPersona(personaKey)
    local cv = self:GetCustomVoice()
    if not cv then return false end
    if personaKey and personaKey ~= "" and not IsSelectablePersona(personaKey) then return false end
    cv.persona = (personaKey and personaKey ~= "") and personaKey or nil
    self:BuildActiveProfile()
    return true
end

function Engine:CustomVoiceSetGuildGreeting(text)
    local cv = self:GetCustomVoice()
    if not cv then return false end
    cv.guildGreeting = CVCleanText(text, Tune.CV_MAX_TEXT)
    self:BuildActiveProfile()
    return true
end

-- Clans of the player's race (race pack Clans), in pack order: { { key, name }, ... }
function Engine:GetClanOptions()
    local raceFile = self.ActiveContext and self.ActiveContext.race
    local raceData = raceFile and self.Data.Races[raceFile]
    local clans = type(raceData) == "table" and raceData.Clans or nil
    local options = {}
    if type(clans) == "table" then
        for _, clan in ipairs(clans) do
            if type(clan) == "table" and type(clan.key) == "string" then
                options[#options + 1] = { key = clan.key, name = clan.name or clan.key, data = clan }
            end
        end
    end
    return options
end

-- Sets one Azeroth Identity field. value nil or "" clears it. Returns ok, message.
function Engine:CustomVoiceSetIdentity(field, value)
    local cv = self:GetCustomVoice()
    if not cv then return false end
    if value == "" then value = nil end
    if field == "clan" then
        if value ~= nil then
            local valid = false
            for _, option in ipairs(self:GetClanOptions()) do
                if option.key == value then valid = true end
            end
            if not valid then return false, "That clan isn't one of your race's." end
        end
        cv.clan = value
    elseif field == "clanName" or field == "hometown" then
        cv[field] = value and CVCleanText(value, Tune.CV_MAX_NAME) or nil
    elseif field == "allegiance" then
        if value ~= nil and not self.Data.Allegiances[value] then return false, "Unknown allegiance." end
        cv.allegiance = value
    elseif field == "profession" then
        if value ~= nil and not self.Data.Professions[value] then return false, "Unknown profession." end
        cv.profession = value
    elseif field == "upbringing" then
        if value ~= nil and not self.Data.Upbringings[value] then return false, "Unknown upbringing." end
        cv.upbringing = value
    elseif field == "trait" or field == "trait2" then
        if value ~= nil and not self.Data.Traits[value] then return false, "Unknown trait." end
        local other = field == "trait" and "trait2" or "trait"
        if value ~= nil and cv[other] == value then return false, "That trait is already your other one." end
        cv[field] = value
    elseif Tune.CV_ANCHOR_FIELDS[field] then
        cv[field] = value and CVCleanText(value, Tune.CV_MAX_ANCHOR) or nil
    elseif field == "dialectStrength" then
        if value == "FULL" then value = nil end
        if value ~= nil and not Tune.CV_DIALECT_STRENGTHS[value] then return false, "Unknown dialect strength." end
        cv.dialectStrength = value
    elseif field == "role" then
        if value == "AUTO" then value = nil end
        if value == "DPS" or value == "DAMAGER" then value = "DAMAGE" end
        if value ~= nil and not Tune.ROLE_MODES[value] then return false, "Unknown role." end
        cv.role = value
        self.State.RoleAt = nil
    elseif field == "tongue" then
        if value == "KIN" then value = nil end
        if value ~= nil and not Tune.TONGUE_MODES[value] then return false, "Unknown choice." end
        cv.tongue = value
    elseif field == "taunts" or field == "nicknames" then
        if value == "OFF" then value = nil end
        local known = field == "taunts" and Tune.TAUNT_LEVELS or Tune.NICKNAME_MODES
        if value ~= nil and not known[value] then return false, "Unknown choice." end
        cv[field] = value
    else
        return false, "bad field"
    end
    self:BuildActiveProfile()
    return true
end

function Engine:ResetCustomVoice()
    if not MonologueCharDB then return end
    MonologueCharDB.CustomVoice = CVNewTable()
    self:BuildActiveProfile()
end

-- Share strings: "MONO1:" + records joined by ";", each "<tag>:<value>" with every value
-- percent-encoded (so ; : = and commas can never clash). Tags: p persona, g guild greeting,
-- o opener, c closer, b battle cry, w word swap, h phrase swap (w/h values are from=to).
local function CVEncode(s)
    return (s:gsub("[^%w _%.'%-!%?]", function(c) return string.format("%%%02X", c:byte()) end))
end

local function CVDecode(s)
    return (s:gsub("%%(%x%x)", function(h) return string.char(tonumber(h, 16)) end))
end

function Engine:ExportCustomVoice()
    local cv = self:GetCustomVoice()
    if not cv then return Tune.CV_HEADER end
    local records = {}
    if cv.persona then records[#records + 1] = "p:" .. CVEncode(cv.persona) end
    if cv.racePreset then records[#records + 1] = "r:" .. CVEncode(cv.racePreset) end
    for _, race in ipairs((function() local k = {} for r in pairs(cv.raceStances) do k[#k + 1] = r end table.sort(k) return k end)()) do
        records[#records + 1] = "s:" .. CVEncode(race) .. "=" .. CVEncode(cv.raceStances[race])
    end
    if cv.guildGreeting then records[#records + 1] = "g:" .. CVEncode(cv.guildGreeting) end
    for _, line in ipairs(cv.oaths) do records[#records + 1] = "v:" .. CVEncode(line) end
    for _, line in ipairs(cv.battleCries) do records[#records + 1] = "b:" .. CVEncode(line) end
    local function addSwaps(tag, swaps)
        local keys = {}
        for from in pairs(swaps) do keys[#keys + 1] = from end
        table.sort(keys)
        for _, from in ipairs(keys) do
            records[#records + 1] = tag .. ":" .. CVEncode(from) .. "=" .. CVEncode(swaps[from])
        end
    end
    addSwaps("w", cv.wordSwaps)
    addSwaps("h", cv.phraseSwaps)
    -- e = your lines for one spell, moment or ability kind
    local poolKeys = {}
    for poolKey in pairs(cv.extraLines or {}) do poolKeys[#poolKeys + 1] = poolKey end
    table.sort(poolKeys)
    for _, poolKey in ipairs(poolKeys) do
        for _, line in ipairs(cv.extraLines[poolKey]) do
            records[#records + 1] = "e:" .. CVEncode(poolKey) .. "=" .. CVEncode(line)
        end
    end
    -- W = one part of a written story: title=part
    for _, st in ipairs(cv.stories or {}) do
        for _, part in ipairs(st.parts) do
            records[#records + 1] = "W:" .. CVEncode(st.title) .. "=" .. CVEncode(part)
        end
    end
    -- Q = one quirk line: trigger=match=condition=chance=line
    for _, q in ipairs(cv.quirks or {}) do
        for _, line in ipairs(q.lines) do
            records[#records + 1] = "Q:" .. CVEncode(q.trigger) .. "=" .. CVEncode(q.match) .. "=" .. CVEncode(q.cond)
                .. "=" .. tostring(q.chance) .. "=" .. CVEncode(line)
        end
    end
    -- Identity: l clan, n clan name, t hometown, a allegiance, f profession, u upbringing,
    -- x trait, d dialect strength, R role, T tongue (capitals: every small letter is taken)
    for _, pair in ipairs({ { "l", "clan" }, { "n", "clanName" }, { "t", "hometown" }, { "a", "allegiance" },
        { "f", "profession" }, { "u", "upbringing" }, { "x", "trait" }, { "d", "dialectStrength" },
        { "y", "trait2" }, { "k", "oath" }, { "m", "nemesis" }, { "q", "catchphrase" },
        { "j", "taunts" }, { "z", "nicknames" }, { "i", "companion" }, { "R", "role" }, { "T", "tongue" } }) do
        if cv[pair[2]] then records[#records + 1] = pair[1] .. ":" .. CVEncode(cv[pair[2]]) end
    end
    return Tune.CV_HEADER .. table.concat(records, ";")
end

Tune.CV_IDENTITY_TAGS = { l = "clan", n = "clanName", t = "hometown", a = "allegiance", f = "profession",
    u = "upbringing", x = "trait", d = "dialectStrength", y = "trait2", k = "oath", m = "nemesis", q = "catchphrase",
    j = "taunts", z = "nicknames", i = "companion", R = "role", T = "tongue" }

-- Parses a share string into a fresh table; returns nil, reason when it is not valid
local function CVParseString(str)
    if type(str) ~= "string" then return nil, "Nothing to import." end
    str = strtrim(str)
    if str:sub(1, #Tune.CV_HEADER) ~= Tune.CV_HEADER then
        return nil, "That is not a Monologue voice string (it must start with MONO1:)."
    end
    local body = str:sub(#Tune.CV_HEADER + 1)
    if #body > 100000 then return nil, "That string is too long." end
    if not body:find("%a:") then return nil, "That voice string is empty: there is nothing to import." end

    local cv = CVNewTable()
    -- v = oaths; o / c are openers and closers from older strings, turned into oaths later
    cv.openers = {}
    local lists = { v = cv.oaths, o = cv.openers, c = cv.openers, b = cv.battleCries }
    for record in (body .. ";"):gmatch("([^;]*);") do
        if record ~= "" then
            local tag, value = record:match("^(%a):(.*)$")
            if not tag then return nil, "Unreadable record in the string." end
            if tag == "W" then
                local title, part = value:match("^([^=]*)=(.*)$")
                if title then
                    title, part = CVCleanText(CVDecode(title), Tune.STORY_MAX_TITLE), CVCleanText(CVDecode(part), Tune.STORY_MAX_PART)
                end
                if title and part then
                    local into
                    for _, st in ipairs(cv.stories) do if st.title == title then into = st end end
                    if into then into.parts[#into.parts + 1] = part
                    else cv.stories[#cv.stories + 1] = { title = title, parts = { part } } end
                end
            elseif tag == "Q" then
                local trigger, match, cond, chance, line = value:match("^([^=]*)=([^=]*)=([^=]*)=([^=]*)=(.*)$")
                if trigger then
                    trigger, match, cond, line = CVDecode(trigger), CVCleanText(CVDecode(match), Tune.QUIRK_MAX_MATCH) or "",
                        CVDecode(cond), CVCleanText(CVDecode(line), Tune.CV_MAX_TEXT)
                end
                if trigger and line then
                    local into
                    for _, q in ipairs(cv.quirks) do
                        if q.trigger == trigger and q.match == match and q.cond == cond and tostring(q.chance) == chance then into = q end
                    end
                    if into then
                        into.lines[#into.lines + 1] = line
                    else
                        cv.quirks[#cv.quirks + 1] = { trigger = trigger, match = match, cond = cond, chance = tonumber(chance), lines = { line } }
                    end
                end
            elseif tag == "p" then
                cv.persona = CVCleanText(CVDecode(value), Tune.CV_MAX_KEY)
            elseif tag == "r" then
                cv.racePreset = CVCleanText(CVDecode(value), Tune.CV_MAX_KEY)
            elseif tag == "s" then
                local race, stance = value:match("^([^=]*)=(.*)$")
                race = race and CVCleanText(CVDecode(race), Tune.CV_MAX_KEY)
                stance = stance and CVDecode(stance):upper()
                if race and stance and Tune.CV_STANCES[stance] then cv.raceStances[race] = stance end
            elseif tag == "g" then
                cv.guildGreeting = CVCleanText(CVDecode(value), Tune.CV_MAX_TEXT)
            elseif lists[tag] then
                local text = CVCleanText(CVDecode(value), Tune.CV_MAX_TEXT)
                if text and #lists[tag] < Tune.CV_MAX_ITEMS then lists[tag][#lists[tag] + 1] = text end
            elseif Tune.CV_IDENTITY_TAGS[tag] then
                local field = Tune.CV_IDENTITY_TAGS[tag]
                cv[field] = CVCleanText(CVDecode(value), Tune.CV_ANCHOR_FIELDS[field] and Tune.CV_MAX_ANCHOR or Tune.CV_MAX_NAME)
            elseif tag == "e" then
                local poolKey, line = value:match("^([^=]*)=(.*)$")
                poolKey = poolKey and CVCleanText(CVDecode(poolKey), Tune.CV_MAX_TEXT)
                line = line and CVCleanText(CVDecode(line), Tune.CV_MAX_TEXT)
                if poolKey and line and Engine:ValidPoolKey(poolKey) then
                    local list = cv.extraLines[poolKey]
                    if not list then
                        local pools = 0
                        for _ in pairs(cv.extraLines) do pools = pools + 1 end
                        if pools < Tune.POOL_KEYS_MAX then
                            list = {}
                            cv.extraLines[poolKey] = list
                        end
                    end
                    if list and #list < Tune.CV_MAX_ITEMS then list[#list + 1] = line end
                end
            elseif tag == "w" or tag == "h" then
                local from, to = value:match("^([^=]*)=(.*)$")
                from = from and CVCleanText(CVDecode(from), Tune.CV_MAX_KEY)
                to = to and CVCleanText(CVDecode(to), Tune.CV_MAX_TEXT)
                local target = tag == "w" and cv.wordSwaps or cv.phraseSwaps
                if from and to and CVParseVariants(to) then target[from:lower()] = to end
            end
        end
    end
    return cv
end

-- Replaces this character's custom voice with the imported one
function Engine:ImportCustomVoice(str)
    local ok, parsed, reason = pcall(CVParseString, str)
    if not ok then return false, "That string could not be read." end
    if not parsed then return false, reason end
    local notes = {}
    if parsed.persona and not IsSelectablePersona(parsed.persona) then
        notes[#notes + 1] = "persona '" .. parsed.persona .. "' (not installed)"
        parsed.persona = nil
    end
    local known = {}
    for _, option in ipairs(self:GetRacePresetOptions()) do known[option.key] = true end
    if parsed.racePreset and not known[parsed.racePreset] then
        notes[#notes + 1] = "racial temperament '" .. parsed.racePreset .. "' (not a preset of your race)"
        parsed.racePreset = nil
    end
    -- A clan must belong to the importing character's race (its custom name goes with it)
    if parsed.clan then
        local valid = false
        for _, option in ipairs(self:GetClanOptions()) do
            if option.key == parsed.clan then valid = true end
        end
        if not valid then
            notes[#notes + 1] = "clan '" .. parsed.clan .. "' (not a clan of your race)"
            parsed.clan, parsed.clanName = nil, nil
        end
    end
    if parsed.allegiance and not self.Data.Allegiances[parsed.allegiance] then
        notes[#notes + 1] = "allegiance '" .. parsed.allegiance .. "' (unknown)"
        parsed.allegiance = nil
    end
    if parsed.profession and not self.Data.Professions[parsed.profession] then
        notes[#notes + 1] = "profession '" .. parsed.profession .. "' (unknown)"
        parsed.profession = nil
    end
    for _, check in ipairs({ { "upbringing", self.Data.Upbringings }, { "trait", self.Data.Traits },
        { "trait2", self.Data.Traits },
        { "dialectStrength", Tune.CV_DIALECT_STRENGTHS }, { "taunts", Tune.TAUNT_LEVELS },
        { "nicknames", Tune.NICKNAME_MODES }, { "role", Tune.ROLE_MODES }, { "tongue", Tune.TONGUE_MODES } }) do
        local field, known = check[1], check[2]
        if parsed[field] and not known[parsed[field]] then
            notes[#notes + 1] = field .. " '" .. parsed[field] .. "' (unknown)"
            parsed[field] = nil
        end
    end
    MonologueCharDB.CustomVoice = parsed
    self:BuildActiveProfile()
    if #notes > 0 then
        return true, "Imported, but skipped: " .. table.concat(notes, "; ") .. "."
    end
    return true
end

---------------------------------------------------------------------------
-- Azeroth Identity (My Voice tab): clan / lineage, hometown, allegiance, profession.
-- Saved in CustomVoice (clan, clanName, hometown, allegiance, profession). The lines come
-- from the race pack's Clans and identity/Identity.lua:
--   * Combat lines (race CombatOpeners, clan, allegiance) join pull lines now and then,
--   * Greet lines (clan, allegiance) join friendly greetings now and then,
--   * Hostile lines (allegiance) react to specific foes through the Situations system,
--   * Idle lines (clan, profession) are muttered on an out-of-combat ability press,
--   * hometown and profession moments (homecoming, a fallen home, homesick, city visits,
--     loot, repairs) are background lines: said on your next ability press or Greet click.
---------------------------------------------------------------------------

Tune.IDENTITY_OPENER_CHANCE = 0.30  -- share of pull lines taken from race/clan/allegiance openers
Tune.IDENTITY_GREET_SHARE = 0.25    -- share of friendly greetings taken from clan/allegiance lines
Tune.PROFILE_GREET_SHARE = 0.5      -- share of greetings from a character sheet's own (ProfileLines.Greet)
Tune.MY_GUILD_GREET_SHARE = 0.75    -- guildmate greetings that use your own (My Voice) guild greeting when a guild pack also has lines
Tune.ALLEGIANCE_HOSTILE_SHARE = 0.6 -- when both exist, allegiance foe lines win this often
Tune.IDLE_CHANCE = 0.12             -- per out-of-combat ability press (x chattiness)
Tune.IDLE_COOLDOWN = 900            -- at least 15 min between idle lines
Tune.IDENTITY_MOMENT_TIER = 8       -- category cooldown tier for hometown/profession moments
Tune.HOMETOWN_COOLDOWN = 1800
Tune.HOMESICK_COOLDOWN = 3600
Tune.HOMESICK_CHANCE = 0.25
Tune.CITY_COOLDOWN = 1200
Tune.CITY_CHANCE = 0.5
Tune.LOOT_COOLDOWN = 900
Tune.LOOT_CHANCE = 0.08
Tune.REPAIR_COOLDOWN = 1200
Tune.REPAIR_CHANCE = 0.6

-- Profession skill line IDs -> Data.Professions keys (auto-detection)
Tune.PROFESSION_BY_SKILL_LINE = {
    [164] = "Blacksmithing", [186] = "Mining", [171] = "Alchemy", [182] = "Herbalism",
    [202] = "Engineering", [165] = "Leatherworking", [393] = "Skinning", [197] = "Tailoring",
    [333] = "Enchanting", [185] = "Cooking", [356] = "Fishing", [129] = "FirstAid",
}
Tune.PROFESSION_BY_NAME = {
    blacksmithing = "Blacksmithing", mining = "Mining", alchemy = "Alchemy", herbalism = "Herbalism",
    engineering = "Engineering", leatherworking = "Leatherworking", skinning = "Skinning",
    tailoring = "Tailoring", enchanting = "Enchanting", cooking = "Cooking", fishing = "Fishing",
    ["first aid"] = "FirstAid",
}

-- The chosen clan's data table for the player's race, or nil
function Engine:GetClan()
    local cv = self:GetCustomVoice()
    if not (cv and cv.clan) then return nil end
    for _, option in ipairs(self:GetClanOptions()) do
        if option.key == cv.clan then return option.data end
    end
    return nil
end

-- "Bronzebeard Clan", a custom name, or nil
function Engine:GetClanDisplayName()
    local cv = self:GetCustomVoice()
    if cv and cv.clanName then return cv.clanName end
    local clan = self:GetClan()
    return clan and clan.name or nil
end

function Engine:GetAllegiance()
    local cv = self:GetCustomVoice()
    local key = cv and cv.allegiance
    local data = key and self.Data.Allegiances[key]
    if type(data) == "table" then return data, key end
    return nil
end

-- name, option (option is nil for a custom hometown)
function Engine:GetHometown()
    local cv = self:GetCustomVoice()
    local name = cv and cv.hometown
    if not name then return nil end
    local lowered = name:lower()
    for _, group in ipairs(self.Data.Hometowns or {}) do
        for _, option in ipairs(group.list or {}) do
            if option.name:lower() == lowered then return option.name, option end
        end
    end
    return name, nil
end

-- Learned professions (auto-detected), primary first; cached until the skills change
function Engine:DetectProfessions()
    local cache = self.State.ProfessionCache
    if cache and GetTime() - cache.at < 300 then return cache.list end
    local found, seen = {}, {}
    local function add(key)
        if key and not seen[key] and self.Data.Professions[key] then
            seen[key] = true
            found[#found + 1] = key
        end
    end
    if type(GetProfessions) == "function" and type(GetProfessionInfo) == "function" then
        local ok, p1, p2, arch, fish, cook, aid = pcall(GetProfessions)
        if ok then
            for _, index in ipairs({ p1 or false, p2 or false, cook or false, fish or false, aid or false }) do
                if index then
                    local okInfo, name, _, _, _, _, _, skillLine = pcall(GetProfessionInfo, index)
                    if okInfo then
                        add(Tune.PROFESSION_BY_SKILL_LINE[Clean(skillLine)]
                            or (type(Clean(name)) == "string" and Tune.PROFESSION_BY_NAME[name:lower()]))
                    end
                end
            end
        end
    end
    if #found == 0 and type(GetNumSkillLines) == "function" and type(GetSkillLineInfo) == "function" then
        local okCount, count = pcall(GetNumSkillLines)
        for i = 1, (okCount and tonumber(count) or 0) do
            local okInfo, name, isHeader = pcall(GetSkillLineInfo, i)
            if okInfo and not isHeader and type(Clean(name)) == "string" then
                add(Tune.PROFESSION_BY_NAME[name:lower()])
            end
        end
    end
    self.State.ProfessionCache = { at = GetTime(), list = found }
    return found
end

-- The professions whose lines are used: the manual override, else the detected ones
function Engine:GetProfessionKeys()
    local cv = self:GetCustomVoice()
    if cv and cv.profession then return { cv.profession } end
    return self:DetectProfessions()
end

function Engine:GetProfessionDisplayName()
    local key = self:GetProfessionKeys()[1]
    local data = key and self.Data.Professions[key]
    return data and data.name or nil
end

-- Candidates for one kind of identity line ("Combat", "Greet" or "Idle"). Returns a random
-- deckKey, pool, label (or nil).
-- Variety Engine: weighted cross-layer pool mixer. Every layer the character has set up
-- gets a share of the lines for a moment (kind = Combat, LowHP, Kill, Loot, Idle, Greet);
-- shares renormalize over the layers that have lines for it, and inside a layer the share
-- splits evenly (two traits, clan + upbringing, hometown + professions + anchors). Each
-- sub-pool keeps its own shuffle deck, so a character works through every combined line
-- before any one repeats.
Tune.LAYER_WEIGHTS = {
    profile = 45,     -- a character sheet's own lines (profiles/<Name>: ProfileLines[kind]); they lead
    class = 25,       -- the spell's or class pool passed in by the caller
    trait = 20,       -- defining traits (1-2)
    role = 20,        -- your role in a group (situations/Roles.lua), only while grouped
    lineage = 20,     -- clan + upbringing
    companion = 10,   -- your companion (My Voice), only when one is set
    allegiance = 15,  -- allegiance / order
    roots = 10,       -- hometown, professions, character anchors
    race = 10,        -- race pack (and temperament) pool
    detail = 10,      -- live-detail lines (situations/Details.lua): weapon, spell, party, ...
    dungeon = 35,     -- the dungeon you're in (dungeons/*.lua), only inside a known one
}

-- Returns deckKey, pool, label (or nil). classDeck/classPool/classLabel: the caller's own
-- pool (a spell's lines, the class low-health lines); raceDeck/racePool likewise.
-- A layer's weight shrinks when it has few lines (a 1-line layer is chosen 1/8 as often as a
-- full one), and all the pools of the chosen layer (clan + upbringing, hometown + professions
-- + anchors, ...) share one deck, so a tiny pool never repeats the same line over and over
Tune.LAYER_FULL_SIZE = 8
function Engine:PickLayeredPool(kind, classDeck, classPool, classLabel, raceDeck, racePool)
    local layers, total = {}, 0
    local function layer(name, subs, deckName)
        local usable, lines = {}, 0
        for _, sub in ipairs(subs) do
            if UsablePool(sub[2]) then
                usable[#usable + 1] = sub
                lines = lines + #sub[2]
            end
        end
        if #usable > 0 then
            local weight = Tune.LAYER_WEIGHTS[name] * math.min(1, lines / Tune.LAYER_FULL_SIZE)
            layers[#layers + 1] = { name = name, weight = weight, subs = usable, deck = deckName }
            total = total + weight
        end
    end
    local cv = self:GetCustomVoice() or {}
    local raceFile = self.ActiveContext and self.ActiveContext.race

    -- Your race and class together (situations/Callings.lua) share the class layer
    local callingPool = self:CallingPool(kind)
    if callingPool then
        local deck = "Calling_" .. tostring(classDeck or "none") .. "_" .. kind
        layer("class", { { classDeck, classPool, classLabel }, { "Calling_" .. kind, callingPool, "calling" } }, deck)
    else
        layer("class", { { classDeck, classPool, classLabel } })
    end

    -- In a group, your role's own lines (a tank's "On me.", a healer's "Keep it off me.")
    if IsInGroup and IsInGroup() and type(self.Data.RoleLines) == "table" then
        local role = self:PlayerRole()
        local mine = self.Data.RoleLines[role]
        if type(mine) == "table" then
            layer("role", { { "Role_" .. role .. "_" .. kind, mine[kind], "role " .. role:lower() } })
        end
    end

    -- A character sheet's own lines for this moment (Kill, Idle, Loot, LowHP, Combat, Greet):
    -- the heaviest layer, so a character with a profile sounds like themselves first
    local profileLines = self.ActiveProfile.ProfileLines
    if type(profileLines) == "table" then
        layer("profile", { { "Profile_" .. kind, profileLines[kind], "character sheet" } })
    end

    local traits = {}
    for _, field in ipairs({ "trait", "trait2" }) do
        local key = cv[field]
        local data = key and self.Data.Traits[key]
        if data then traits[#traits + 1] = { "Trait_" .. key .. "_" .. kind, data[kind], "trait " .. data.name } end
    end
    layer("trait", traits)

    local lineage = {}
    local clan = self:GetClan()
    if clan and raceFile then
        lineage[#lineage + 1] = { "Clan_" .. raceFile .. "_" .. tostring(clan.key) .. "_" .. kind, clan[kind], "clan " .. tostring(clan.name) }
    end
    local upbringing, upbringingKey = self:GetUpbringing()
    if upbringing then
        lineage[#lineage + 1] = { "Upbringing_" .. upbringingKey .. "_" .. kind, upbringing[kind], "upbringing " .. tostring(upbringing.name) }
    end
    layer("lineage", lineage)

    local allegiance, allegianceKey = self:GetAllegiance()
    if allegiance then
        layer("allegiance", { { "Allegiance_" .. allegianceKey .. "_" .. kind, allegiance[kind], "allegiance " .. tostring(allegiance.name) } })
    end

    local roots = {}
    local hometownLines = self.Data.HometownKindLines
    if cv.hometown and type(hometownLines) == "table" then
        roots[#roots + 1] = { "Roots_Hometown_" .. kind, hometownLines[kind], "hometown" }
    end
    for _, key in ipairs(self:GetProfessionKeys()) do
        local data = self.Data.Professions[key]
        roots[#roots + 1] = { "Profession_" .. key .. "_" .. kind, data and data[kind], "profession " .. key }
    end
    local anchors = self.Data.AnchorLines or {}
    for field, anchorKey in pairs({ oath = "Oath", nemesis = "Nemesis", catchphrase = "Catchphrase" }) do
        if cv[field] and type(anchors[anchorKey]) == "table" then
            roots[#roots + 1] = { "Anchor_" .. anchorKey .. "_" .. kind, anchors[anchorKey][kind], "anchor " .. field }
        end
    end
    layer("roots", roots)

    -- Your companion (My Voice: a pet or animal friend): its own layer, so it comes up now
    -- and then. A profile's CompanionLines (Carl's macaw) win over the shared ones.
    if cv.companion and self:CompanionOut() then
        local own = type(self.ActiveProfile.CompanionLines) == "table" and self.ActiveProfile.CompanionLines[kind] or nil
        local shared = type(anchors.Companion) == "table" and anchors.Companion[kind] or nil
        if UsablePool(own) then
            layer("companion", { { "Companion_Own_" .. kind, own, "your companion (profile)" } })
        else
            layer("companion", { { "Anchor_Companion_" .. kind, shared, "your companion" } })
        end
    end

    local raceSubs = { { raceDeck, racePool, "race" } }
    if kind == "Combat" and raceFile then
        -- Read from the race pack itself, so a class pack's CombatOpeners can't hide it
        local raceData = self.Data.Races[raceFile]
        raceSubs[#raceSubs + 1] = { "RaceOpeners_" .. raceFile, type(raceData) == "table" and raceData.CombatOpeners, "racial opener" }
    end
    layer("race", raceSubs)

    -- The dungeon you're in: its own lines, plus your faction's, race's and class's there
    if Tune.DUNGEON_LAYER_KINDS[kind] then
        local dungeonKey, dungeonSubs = self:DungeonSubs("Inside")
        if dungeonKey then layer("dungeon", dungeonSubs, "dungeon_" .. dungeonKey) end
    end

    -- Live-detail lines, only when at least one of them can be filled right now
    local details = self.Data.DetailLines and self.Data.DetailLines[kind]
    if UsablePool(details) and self:AnyLineAvailable(details) then
        layer("detail", { { "Detail_" .. kind, details, "detail line" } })
    end

    if total <= 0 then return nil end
    local roll = math.random() * total
    local chosen = layers[#layers]
    for _, entry in ipairs(layers) do
        roll = roll - entry.weight
        if roll <= 0 then chosen = entry; break end
    end
    if #chosen.subs == 1 then
        local sub = chosen.subs[1]
        return sub[1], sub[2], sub[3]
    end
    local combined, labels = {}, {}
    for _, sub in ipairs(chosen.subs) do
        for _, line in ipairs(sub[2]) do combined[#combined + 1] = line end
        labels[#labels + 1] = sub[3]
    end
    return "Layer_" .. (chosen.deck or chosen.name) .. "_" .. kind, combined, table.concat(labels, " + ")
end

-- Identity-only lines for a moment (no class pool): Greet, Idle, Loot, Kill, ...
function Engine:PickIdentityPool(kind)
    local moodKey, moodPool = self:MoodPool(kind)
    if moodPool then return moodKey, moodPool, "mood" end
    if kind == "Idle" and math.random() < Tune.IDLE_CONTEXT_SHARE then
        -- Now and then the place or the time of day (an inn, a town, the wilds, the evening)
        local deckKey, pool, label = self:ContextPool("Idle")
        if pool then return deckKey, pool, label end
    end
    return self:PickLayeredPool(kind)
end

-- A line for where you are and when: the place (Data.PlaceLines, and an inn's own
-- WorldMoments.Inn), the time of day (Data.TimeLines), mounted, and with withState swimming
-- or drunk too. kind is "Idle" or "Greet". Weighted: state 3, place 2, time 1. For Idle, each
-- time, place and land turn is shared with your race's and class's own lines (ContextVoices).
-- Returns deckKey, pool, label or nil.
Tune.IDLE_CONTEXT_SHARE = 0.2      -- idle chatter about the place or time instead of your voice
Tune.CONTEXT_WEIGHTS = { state = 3, place = 2, time = 1 }
function Engine:ContextPool(kind, withState)
    local c = self:Context()
    local data = self.Data
    local options, total = {}, 0
    local function option(weight, deckKey, pool, label)
        if UsablePool(pool) and self:AnyLineAvailable(pool) then
            options[#options + 1] = { w = weight, deck = deckKey, pool = pool, label = label }
            total = total + weight
        end
    end
    local W = Tune.CONTEXT_WEIGHTS
    local places, times = data.PlaceLines or {}, data.TimeLines or {}
    -- A time, place or land turn is shared with your race's and class's own lines for it
    local function slice(weight, name, deckKey, pool, label)
        local share = 0
        if kind == "Idle" then
            for _, v in ipairs(self:ContextVoices(name, c)) do
                if UsablePool(v[2]) and self:AnyLineAvailable(v[2]) then
                    option(weight * Tune.CONTEXT_VOICE_SHARE, v[1], v[2], v[3])
                    share = share + Tune.CONTEXT_VOICE_SHARE
                end
            end
        end
        option(weight * (1 - share), deckKey, pool, label)
    end
    if withState then
        if c.swimming then
            local pool, deck = self:GetSituationPool("Swimming")
            option(W.state, deck, pool, "swimming")
        end
        local recent = self:GetRecent()
        if recent.drunkAt and GetTime() - recent.drunkAt <= Tune.SITUATION_DRUNK_WINDOW then
            local pool, deck = self:GetSituationPool("Drunk")
            option(W.state, deck, pool, "drunk")
        end
    end
    if c.mounted and not c.indoors and type(places.Mounted) == "table" then
        option(W.state, "Place_Mounted_" .. kind, places.Mounted[kind], "mounted")
    end
    local place = places[c.place]
    -- Out in the wilds the land itself shares the place's turn (sand, snow, swamp...)
    local land = c.place == "Wilds" and c.terrain and (data.TerrainLines or {})[c.terrain]
    local landPool = type(land) == "table" and land[kind] or nil
    local placeWeight = (UsablePool(landPool) and self:AnyLineAvailable(landPool)) and W.place / 2 or W.place
    if type(place) == "table" then slice(placeWeight, c.place, "Place_" .. c.place .. "_" .. kind, place[kind], c.place:lower()) end
    if placeWeight < W.place then slice(placeWeight, c.terrain, "Terrain_" .. c.terrain .. "_" .. kind, landPool, c.terrain:lower()) end
    if c.place == "Inn" and kind == "Idle" then
        option(W.place, "World_Inn", data.WorldMoments and data.WorldMoments.Inn, "inn")
    end
    local period = times[c.period]
    if type(period) == "table" then slice(W.time, c.period, "Time_" .. c.period .. "_" .. kind, period[kind], c.period:lower()) end
    -- The zone or landmark you're in, and whose land it is (engine/Awareness.lua)
    if self.AwarenessOptions then self:AwarenessOptions(kind, c, option, W) end
    if total <= 0 then return nil end
    local roll = math.random() * total
    for _, o in ipairs(options) do
        roll = roll - o.w
        if roll <= 0 then return o.deck, o.pool, o.label end
    end
    local last = options[#options]
    return last.deck, last.pool, last.label
end

-- True when you're in your race's homeland (Data.RaceHomeZones: zone or subzone)
function Engine:AtRaceHome(c)
    local race = self.ActiveContext and self.ActiveContext.race
    local homes = race and (self.Data.RaceHomeZones or {})[race]
    if type(homes) ~= "table" then return false end
    c = c or self:Context()
    return (homes[c.zone or ""] or homes[c.subzone or ""]) and true or false
end

-- Your race's and class's own lines for one slice of the moment (a period, place or land
-- name), as { deckKey, pool, label } (situations/ContextRaces.lua, ContextClasses.lua).
-- Time lines are said outdoors only. In your homeland your race's Home lines stand in for
-- its place lines, and its land lines are left out.
Tune.CONTEXT_VOICE_SHARE = 0.25    -- of a slice's turn, for each of your race and class
function Engine:ContextVoices(name, c)
    local out = {}
    if type(name) ~= "string" then return out end
    local isTime = name == "Morning" or name == "Day" or name == "Evening" or name == "Night"
    if isTime and c.indoors then return out end
    local ctx = self.ActiveContext or {}
    local race, class = ctx.race, ctx.class
    local raceSlice = name
    if race and not isTime and self:AtRaceHome(c) then
        raceSlice = (name == c.place) and "Home" or nil
    end
    local racePools = race and (self.Data.RaceContext or {})[race]
    if raceSlice and type(racePools) == "table" then
        out[#out + 1] = { "RaceCtx_" .. race .. "_" .. raceSlice, racePools[raceSlice], race:lower() .. " " .. raceSlice:lower() }
    end
    local classPools = class and (self.Data.ClassContext or {})[class]
    if type(classPools) == "table" then
        out[#out + 1] = { "ClassCtx_" .. class .. "_" .. name, classPools[name], class:lower() .. " " .. name:lower() }
    end
    -- Your race and class together: Home only in the homeland, the rest anywhere
    local callingSlice = raceSlice or (name ~= "Home" and name) or nil
    local callingPool = callingSlice and self:CallingPool(callingSlice)
    if callingPool then
        out[#out + 1] = { "CallingCtx_" .. tostring(race) .. "_" .. tostring(class) .. "_" .. callingSlice, callingPool, "calling " .. callingSlice:lower() }
    end
    return out
end

-- Your race and class together (situations/Callings.lua): Callings[raceFile][CLASS][kind],
-- with an optional Alliance/Horde subtable for faction-choice races (Skyborne).
-- Returns the pool or nil.
Tune.CALLING_CRY_SHARE = 0.33      -- of manual battle cries, when your race and class have their own
function Engine:CallingPool(kind)
    local ctx = self.ActiveContext or {}
    local byRace = ctx.race and type(self.Data.Callings) == "table" and self.Data.Callings[ctx.race]
    local entry = type(byRace) == "table" and ctx.class and byRace[ctx.class]
    if type(entry) ~= "table" or type(kind) ~= "string" then return nil end
    local faction = UnitFactionGroup and UnitFactionGroup("player")
    local sub = faction and type(entry[faction]) == "table" and entry[faction] or nil
    local pool = (sub and sub[kind]) or entry[kind]
    if UsablePool(pool) then return pool end
    return nil
end

-- Layer flavor (word swaps) for the translator: about 30% of lines take
-- one from your allegiance, upbringing or traits
Tune.LAYER_FLAVOR_CHANCE = 0.3
function Engine:PickLayerFlavor()
    if math.random() >= Tune.LAYER_FLAVOR_CHANCE then return nil end
    local cv = MonologueCharDB and MonologueCharDB.CustomVoice
    if type(cv) ~= "table" then return nil end
    local options = {}
    local function add(data)
        if type(data) == "table" and type(data.Flavor) == "table" then options[#options + 1] = data.Flavor end
    end
    add(cv.allegiance and self.Data.Allegiances[cv.allegiance])
    add(cv.upbringing and self.Data.Upbringings[cv.upbringing])
    add(cv.trait and self.Data.Traits[cv.trait])
    add(cv.trait2 and self.Data.Traits[cv.trait2])
    if #options == 0 then return nil end
    return options[math.random(#options)]
end

-- Foe lines for a situation key from your allegiance and upbringing, or nil (one picked at
-- random when both have lines)
function Engine:GetAllegianceHostilePool(key)
    local options = {}
    local allegiance, allegianceKey = self:GetAllegiance()
    local hostile = allegiance and type(allegiance.Hostile) == "table" and allegiance.Hostile[key]
    if UsablePool(hostile) then options[#options + 1] = { hostile, "Allegiance_" .. allegianceKey .. "_" .. key } end
    local upbringing, upbringingKey = self:GetUpbringing()
    hostile = upbringing and type(upbringing.Hostile) == "table" and upbringing.Hostile[key]
    if UsablePool(hostile) then options[#options + 1] = { hostile, "Upbringing_" .. upbringingKey .. "_" .. key } end
    if #options == 0 then return nil end
    local pick = options[math.random(#options)]
    return pick[1], pick[2]
end

function Engine:GetUpbringing()
    local cv = self:GetCustomVoice()
    local key = cv and cv.upbringing
    local data = key and self.Data.Upbringings[key]
    if type(data) == "table" then return data, key end
    return nil
end

-- Party lines for your trait ("Rescue", "Victory", "Reply"); returns pool, deckKey
function Engine:GetTraitPool(kind)
    local cv = self:GetCustomVoice()
    local key = cv and cv.trait
    local data = key and self.Data.Traits[key]
    if type(data) == "table" and UsablePool(data[kind]) then return data[kind], "Trait_" .. key .. "_" .. kind end
    local default = self.Data.TraitDefault
    if type(default) == "table" and UsablePool(default[kind]) then return default[kind], "Trait_Default_" .. kind end
    return nil
end

-- Says a line straight from a pool (no chance roll): idle chatter on a key press
function Engine:SpeakIdentityLine(categoryKey, pool, cooldown, hardware, deckKey)
    local canSpeak, reason = self:CanSpeak(categoryKey)
    if not canSpeak then
        self:Debug("identity line skipped (" .. tostring(reason) .. ", " .. categoryKey .. ")")
        return false
    end
    local line = self:GetShuffledLine(deckKey or categoryKey, pool)
    if not line then return false end
    self.State.BareLine = true
    local ok, spoke = self:Try("Speak", self.Speak, self, line, "SAY", nil, { key = categoryKey, duration = cooldown }, nil, hardware)
    self.State.BareLine = nil
    return ok and spoke
end

-- Idle chatter: an out-of-combat ability press now and then says a clan or profession line
function Engine:TryIdleLine(hardware)
    local now = GetTime()
    if now - (self.State.LastIdleAt or -math.huge) < Tune.IDLE_COOLDOWN then return false end
    local chance = Tune.IDLE_CHANCE * (MonologueDB.chattiness or 1)
    if math.random() >= chance then return false end
    local deckKey, pool, label = self:PickIdentityPool("Idle")
    -- Now and then an aside in your own tongue, meant for your own race's ears
    local asideKey, asidePool, tongue = self:TongueAside()
    if asidePool then deckKey, pool, label = asideKey, asidePool, "your tongue (" .. tongue.name .. ")" end
    if not pool then return false end
    self:Debug("idle line from " .. label)
    self.State.BanterTopic = not tongue and "Idle" or nil
    self.State.SpeakTongue = tongue
    local okIdle, spoke = self:Try("SpeakIdentityLine", self.SpeakIdentityLine, self, deckKey, pool, Tune.IDLE_COOLDOWN, hardware)
    self.State.SpeakTongue = nil
    local ok = okIdle and spoke
    self.State.BanterTopic = nil
    if ok then self.State.LastIdleAt = now end
    return ok
end

-- A background identity moment (hometown, city, loot, repair): rolled, then queued or shown
-- locally like any background line
function Engine:SayIdentityMoment(categoryKey, pool, chance)
    if not UsablePool(pool) then return false end
    self.State.BareLine = true
    local ok, spoke = self:Try("ProcessTrigger", self.ProcessTrigger, self, Tune.IDENTITY_MOMENT_TIER, categoryKey, pool, chance or 1, nil)
    self.State.BareLine = nil
    return ok and spoke
end

-- A profession line for a moment ("City", "Loot", "Repair"), with its own cooldown
function Engine:TryProfessionMoment(moment, chance, cooldown)
    local state = self.State
    state.ProfessionMomentAt = state.ProfessionMomentAt or {}
    local now = GetTime()
    if now - (state.ProfessionMomentAt[moment] or -math.huge) < cooldown then return false end
    local keys = self:GetProfessionKeys()
    if #keys == 0 then return false end
    local key = keys[math.random(#keys)]
    local data = self.Data.Professions[key]
    local pool = data and data[moment]
    if not UsablePool(pool) then return false end
    local ok = self:SayIdentityMoment("Profession_" .. key .. "_" .. moment, pool, chance)
    if ok then state.ProfessionMomentAt[moment] = now end
    return ok
end

-- "EK", "Kalimdor", another continent name, or nil
function Engine:GetCurrentContinent()
    if not (C_Map and C_Map.GetBestMapForUnit and C_Map.GetMapInfo) then return nil end
    local okMap, mapID = pcall(C_Map.GetBestMapForUnit, "player")
    mapID = okMap and Clean(mapID) or nil
    local continentType = Enum and Enum.UIMapType and Enum.UIMapType.Continent or 2
    for _ = 1, 10 do
        if not mapID then return nil end
        local okInfo, info = pcall(C_Map.GetMapInfo, mapID)
        if not okInfo or type(info) ~= "table" then return nil end
        if info.mapType == continentType then
            local name = Clean(info.name)
            if name == "Eastern Kingdoms" then return "EK" end
            return name
        end
        mapID = info.parentMapID
        if mapID == 0 then return nil end
    end
    return nil
end

-- ZONE_CHANGED_NEW_AREA (newArea = true) and ZONE_CHANGED (a new subzone). silent = true at
-- login: only notes whether you're home, so logging in at home doesn't say a homecoming line.
function Engine:HandleZoneChange(newArea, silent)
    if not MonologueDB or not MonologueCharDB then return end
    local state, now = self.State, GetTime()
    local zone, sub = Clean(GetRealZoneText()), Clean(GetSubZoneText())
    zone = type(zone) == "string" and zone or ""
    sub = type(sub) == "string" and sub or ""

    -- Instance atmosphere: a line on entering a dungeon or a battleground
    local _, instanceType = IsInInstance()
    instanceType = Clean(instanceType) or "none"
    -- (the login pass only records where you are, so logging in inside a dungeon says nothing)
    if (newArea or silent) and instanceType ~= state.LastInstanceType then
        state.LastInstanceType = instanceType
        -- Dungeons you know (dungeons/*.lua): your own entry and leaving lines, and a run count
        local leftDungeon = state.DungeonKey
        state.DungeonKey = self:CurrentDungeon()
        if silent then
            -- Logging in inside a dungeon: a new run if you've been away long enough (no line)
            if state.DungeonKey then self:OnDungeonEnter(state.DungeonKey, true) end
        else
            if leftDungeon and leftDungeon ~= state.DungeonKey and self:OnDungeonLeave(leftDungeon) then return end
            if state.DungeonKey then
                self:OnDungeonEnter(state.DungeonKey)
                return
            end
            -- A raid you know (dungeons/Raids.lua): its own entry lines
            if instanceType == "raid" and self.OnRaidEnter and self:OnRaidEnter() then return end
            local moment = (instanceType == "party" and "DungeonEnter") or (instanceType == "pvp" and "BattlegroundEnter")
            if moment then
                self:SayIdentityMoment("World_" .. moment, self.Data.WorldMoments[moment], 0.6)
                return
            end
        end
    end

    -- The journal: the first time you set foot in a zone
    if zone ~= "" and instanceType == "none" then
        local journal = self:GetJournal()
        if journal and not journal.zones[zone] then
            journal.zones[zone] = time()
            if not silent then self:JournalAdd("Place", { z = zone }) end
        end
    end

    -- Hometown: homecoming, or reclamation for a fallen home
    local homeName, option = self:GetHometown()
    if homeName then
        local atHome
        if option then
            if option.sub then
                atHome = sub == option.sub or zone == option.sub
            else
                atHome = zone == option.zone
            end
        else
            local lowered = homeName:lower()
            atHome = zone:lower() == lowered or sub:lower() == lowered
            if atHome then
                -- Learn where a custom hometown lies, for homesick lines later
                MonologueCharDB.HometownContinent = { name = homeName, continent = self:GetCurrentContinent() }
            end
        end
        if atHome then
            if silent then state.AtHome = true; return end
            if not state.AtHome then
                state.AtHome = true
                if now - (state.HomeSaidAt or -math.huge) >= Tune.HOMETOWN_COOLDOWN then
                    local kind = option and option.fallen and "Reclaim" or "Homecoming"
                    self:Debug("hometown: " .. kind .. " (" .. homeName .. ")")
                    if self:SayIdentityMoment("Hometown_" .. kind, self.Data.HometownLines[kind], 1) then
                        state.HomeSaidAt = now
                    end
                end
            end
            return
        end
        state.AtHome = false
    end
    if silent then return end

    -- A city visit: a profession line now and then
    local cities = self.Data.CityZones or {}
    if cities[zone] or cities[sub] then
        if self:TryProfessionMoment("City", Tune.CITY_CHANCE, Tune.CITY_COOLDOWN) then return end
    end

    -- Far from home: another continent than the hometown's
    if newArea and homeName and now - (state.HomesickAt or -math.huge) >= Tune.HOMESICK_COOLDOWN then
        local homeContinent = option and option.continent
        local learned = MonologueCharDB.HometownContinent
        if not homeContinent and type(learned) == "table" and learned.name == homeName then
            homeContinent = learned.continent
        end
        local here = self:GetCurrentContinent()
        if homeContinent and here and here ~= homeContinent then
            if self:SayIdentityMoment("Hometown_Homesick", self.Data.HometownLines.Homesick, Tune.HOMESICK_CHANCE) then
                state.HomesickAt = now
            end
        end
    end
end

function Engine:HandleLootOpened()
    if UnitAffectingCombat("player") then return end
    local now = GetTime()
    if now - (self.State.LootLineAt or -math.huge) < Tune.LOOT_COOLDOWN then return end
    local deckKey, pool = self:PickIdentityPool("Loot")
    self.State.BanterTopic = "Loot"
    local ok, said = self:Try("SayIdentityMoment", self.SayIdentityMoment, self, deckKey, pool, Tune.LOOT_CHANCE)
    self.State.BanterTopic = nil
    if pool and ok and said then self.State.LootLineAt = now end
end

-- A kill (combat ends with your enemy target dead): now and then a line from any layer.
-- Background speech with a short shelf life, so it never lands on the next pull.
Tune.KILL_CHANCE = 0.15
Tune.KILL_COOLDOWN = 180
function Engine:TryKillLine()
    if not (UnitExists("target") and UnitIsDead("target") and UnitCanAttack("player", "target")) then return end
    if UnitIsDeadOrGhost("player") then return end
    local now = GetTime()
    if now - (self.State.KillLineAt or -math.huge) < Tune.KILL_COOLDOWN then return end
    local deckKey, pool = self:PickIdentityPool("Kill")
    -- About what you just killed, a good part of the time
    local foe = self.State.FightFoe
    if foe and math.random() < Tune.FOE_KILL_SHARE then
        local foeDeck, foePool = self:FoePool(foe.key, "Kill")
        if foePool then
            deckKey, pool = foeDeck, foePool
            self.State.SituationTokens = { mob = foe.name }
        end
    end
    if not pool then return end
    self.State.SpeakKind = "party"
    self.State.BareLine = true
    self.State.OathMoment = "Kill"
    self.State.BanterTopic = "Kill"
    local ok, spoke = self:Try("ProcessTrigger", self.ProcessTrigger, self, Tune.IDENTITY_MOMENT_TIER, deckKey, pool, Tune.KILL_CHANCE, nil)
    self.State.SituationTokens = nil
    self.State.SpeakKind = nil
    self.State.BareLine = nil
    self.State.OathMoment = nil
    self.State.BanterTopic = nil
    if ok and spoke then self.State.KillLineAt = now end
end

function Engine:HandleRepair()
    self:TryProfessionMoment("Repair", Tune.REPAIR_CHANCE, Tune.REPAIR_COOLDOWN)
end

-- RepairAllItems is only observed through a post-hook (addon-owned state only, pcall-guarded)
if type(RepairAllItems) == "function" then
    pcall(hooksecurefunc, "RepairAllItems", function()
        Engine:Try("HandleRepair", Engine.HandleRepair, Engine)
    end)
end

-- Gear turning yellow or red (UPDATE_INVENTORY_DURABILITY): one grumble per step down
Tune.DURABILITY_COOLDOWN = 600
function Engine:HandleDurability()
    if type(GetInventoryAlertStatus) ~= "function" then return end
    local worst = 0
    for slot = 1, 19 do
        local ok, status = pcall(GetInventoryAlertStatus, slot)
        status = ok and tonumber(Clean(status)) or 0
        if status > worst then worst = status end
    end
    local state = self.State
    local previous = state.DurabilityLevel or 0
    state.DurabilityLevel = worst
    if worst <= previous then return end
    local now = GetTime()
    if now - (state.DurabilityAt or -math.huge) < Tune.DURABILITY_COOLDOWN and worst < 2 then return end
    local moment = worst >= 2 and "DurabilityBroken" or "DurabilityLow"
    if self:SayIdentityMoment("World_" .. moment, self.Data.WorldMoments[moment], 0.7) then
        state.DurabilityAt = now
    end
end

---------------------------------------------------------------------------
-- Party call-and-response (addon channel "MONO_RP", PARTY / RAID / INSTANCE_CHAT)
-- Monologue users in a group share compact identity tags and two combat callouts:
--   I^1^allegiance^clan^trait^upbringing   who you are (sent on joining, on change, on request)
--   Q                                      "who's here?" (others answer with I)
--   L                                      "I'm below 25% health" (throttled)
--   W                                      "I just said a victory line" (elite or boss kill)
-- Reactions use the normal background routing (queued for your next key press, or local),
-- with a short shelf life, so nothing is ever sent from the addon message event itself.
---------------------------------------------------------------------------

Tune.COMM_PREFIX = "MONO_RP"
Tune.COMM_VERSION = "1"
Tune.COMM_ID_THROTTLE = 15
Tune.PARTY_LOW_HP = 0.25
Tune.PARTY_LOW_THROTTLE = 45
Tune.RESCUE_CHANCE = 0.5
Tune.RESCUE_COOLDOWN = 60
Tune.VICTORY_CHANCE = 0.5
Tune.VICTORY_REPLY_CHANCE = 0.3
Tune.FRICTION_CHANCE = 0.08
Tune.FRICTION_COOLDOWN = 1200
Tune.PARTY_MOMENT_TIER = 9

if C_ChatInfo and C_ChatInfo.RegisterAddonMessagePrefix then
    pcall(C_ChatInfo.RegisterAddonMessagePrefix, Tune.COMM_PREFIX)
end

local function ShortName(name)
    name = Clean(name)
    if type(name) ~= "string" or name == "" then return nil end
    if Ambiguate then
        local ok, short = pcall(Ambiguate, name, "none")
        if ok and type(short) == "string" then name = short end
    end
    return (name:gsub("%-.*$", ""))
end
Engine.ShortName = ShortName

-- Addon messages go only to PARTY, RAID or GUILD (never instance, whisper or numbered
-- channels), at most one every Tune.ADDON_MIN_GAP seconds across both prefixes, payload under
-- Tune.ADDON_MAX_PAYLOAD characters. Faster messages wait in a short queue (newest of each kind
-- wins; anything older than Tune.ADDON_MAX_WAIT is dropped).
Tune.ADDON_MIN_GAP = 2         -- well under the client's limits; conversation messages go first
Tune.ADDON_URGENT = { B = true, R = true, G = true, J = true, T = true, Y = true, D = true, W = true, A = true }
Tune.ADDON_MAX_PAYLOAD = 200
Tune.ADDON_MAX_QUEUE = 6
Tune.ADDON_MAX_WAIT = 60
Tune.ADDON_CHANNELS = { PARTY = true, RAID = true, GUILD = true }

local function CommChannel()
    if IsInRaid and IsInRaid() then return "RAID" end
    if IsInGroup and IsInGroup() then return "PARTY" end
    return nil
end

function Engine:PumpAddonQueue()
    local queue = self.State.AddonQueue
    if type(queue) ~= "table" or #queue == 0 then return end
    local now = GetTime()
    while queue[1] and now - queue[1].at > Tune.ADDON_MAX_WAIT do table.remove(queue, 1) end
    if #queue == 0 then return end
    local wait = Tune.ADDON_MIN_GAP - (now - (self.State.LastAddonSendAt or -math.huge))
    if wait > 0 then
        if not self.State.AddonPumpScheduled then
            self.State.AddonPumpScheduled = true
            Engine:After(wait + 0.05, function()
                Engine.State.AddonPumpScheduled = false
                Engine:PumpAddonQueue()
            end)
        end
        return
    end
    local item = table.remove(queue, 1)
    -- You left the group while it waited: drop it
    if item.channel ~= "GUILD" and item.channel ~= CommChannel() then return self:PumpAddonQueue() end
    self.State.LastAddonSendAt = now
    pcall(C_ChatInfo.SendAddonMessage, item.prefix, item.message, item.channel)
    if #queue > 0 then self:PumpAddonQueue() end
end

-- Returns true when the message was accepted (sent now or queued)
function Engine:QueueAddonMessage(prefix, message, channel)
    if not (C_ChatInfo and C_ChatInfo.SendAddonMessage) then return false end
    if not Tune.ADDON_CHANNELS[channel] or type(message) ~= "string" or #message >= Tune.ADDON_MAX_PAYLOAD then
        return false
    end
    local queue = self.State.AddonQueue or {}
    self.State.AddonQueue = queue
    local kind = prefix .. channel .. message:sub(1, 1)
    for i, item in ipairs(queue) do
        if item.kind == kind then table.remove(queue, i); break end
    end
    local entry = { prefix = prefix, message = message, channel = channel, kind = kind, at = GetTime() }
    if Tune.ADDON_URGENT[message:sub(1, 1)] then
        -- Part of a conversation: ahead of identity and echo messages
        local at = 1
        while queue[at] and Tune.ADDON_URGENT[queue[at].message:sub(1, 1)] do at = at + 1 end
        table.insert(queue, at, entry)
    else
        queue[#queue + 1] = entry
    end
    if Tune.ADDON_URGENT[message:sub(1, 1)] then self:Try("TalkLog", self.TalkLog, self, "sent " .. message:sub(1, 1) .. " (" .. message .. ")") end
    while #queue > Tune.ADDON_MAX_QUEUE do table.remove(queue, 1) end
    self:PumpAddonQueue()
    return true
end

local function CommField(value)
    if type(value) ~= "string" or value == "" then return "-" end
    return (value:gsub("[^%w]", ""))
end

function Engine:SendComm(message)
    local channel = CommChannel()
    if not channel then return false end
    return self:QueueAddonMessage(Tune.COMM_PREFIX, message, channel)
end

function Engine:BroadcastIdentity(force)
    local now = GetTime()
    if not force and now - (self.State.CommIdAt or -math.huge) < Tune.COMM_ID_THROTTLE then return end
    self.State.CommIdAt = now
    local cv = self:GetCustomVoice() or {}
    -- Last field: "b" = answers party banter, "q" = banter switched off
    self:SendComm(table.concat({ "I", Tune.COMM_VERSION, CommField(cv.allegiance), CommField(cv.clan),
        CommField(cv.trait), CommField(cv.upbringing), (MonologueDB and MonologueDB.partyBanter == false) and "q" or "b" }, "^"))
end

-- GROUP_ROSTER_UPDATE: announce yourself (debounced), ask who's here when you join a group,
-- forget players who left
-- Per-session tables that only grow: the group ones when you leave a group, the rest too
-- on a loading screen (full)
function Engine:PruneSessionTables(full)
    local state = self.State
    state.AllyDead, state.GroupGreeted, state.AggroMobs = nil, nil, nil
    if full then
        state.GreetReplyAt, state.DuelMono, state.NemesisSpotAt, state.YellAnswered = nil, nil, nil, nil
    end
end

-- A loading screen: nothing that was going on before it still is. An encounter you left has
-- no ENCOUNTER_END, and a fall or a held breath ended somewhere else.
function Engine:ResyncAfterLoading()
    local state = self.State
    state.FallStart, state.FallHealth, state.BreathToken = nil, nil, nil
    state.InEncounter = IsEncounterInProgress() and true or false
    if not state.InEncounter then state.BossScene = nil end
    self:UpdateRestrictionState()
end

function Engine:HandleRosterUpdate()
    local inGroup = IsInGroup and IsInGroup()
    local party = self.State.PartyIdentities or {}
    self.State.PartyIdentities = party
    self:Try("NoteGroupJoins", self.NoteGroupJoins, self, inGroup)
    if not inGroup then
        wipe(party)
        self.State.WasInGroup = false
        self:Try("PruneSessionTables", self.PruneSessionTables, self, false)
        return
    end
    for name in pairs(party) do
        if not (UnitInParty(name) or UnitInRaid(name)) then party[name] = nil end
    end
    local joined = not self.State.WasInGroup
    self.State.WasInGroup = true
    if self.State.CommPending then return end
    self.State.CommPending = true
    Engine:After(3, function()
        Engine.State.CommPending = false
        Engine:Try("AnnounceVersion", Engine.AnnounceVersion, Engine)
        Engine:BroadcastIdentity()
        if joined then Engine:SendComm("Q") end
    end)
end

function Engine:HandleAddonMessage(prefix, text, channel, sender)
    prefix, text, channel = Clean(prefix), Clean(text), Clean(channel)
    if prefix ~= Tune.COMM_PREFIX or type(text) ~= "string" then return end
    local name = ShortName(sender)
    if not name then return end
    if self:IsMyName(name) then
        -- Our own message, echoed back by the group channel: never answer ourselves
        self.State.MyCommName = name
        return
    end
    local kind = text:sub(1, 1)
    if Tune.ADDON_URGENT and Tune.ADDON_URGENT[kind] then self:Try("TalkLog", self.TalkLog, self, "heard " .. kind .. " from " .. name .. " (" .. text .. ")") end
    -- Greetings, thanks and duels may come over the guild channel; everything else is group-only
    if channel == "GUILD" then
        if kind ~= "G" and kind ~= "T" and kind ~= "D" and kind ~= "J" then return end
    elseif not (UnitInParty(name) or UnitInRaid(name)) then
        return
    end
    if kind == "G" or kind == "T" or kind == "J" then
        local target = text:match("^%a%^([^%^]+)$")
        if target and self:IsMyName(target) then
            if kind == "G" then self:Try("HandleGreetedBy", self.HandleGreetedBy, self, name)
            elseif kind == "J" then self:Try("HandleJested", self.HandleJested, self, name)
            else self:Try("HandleThanked", self.HandleThanked, self, name) end
        end
    elseif kind == "R" then
        local target, topic = text:match("^R%^([^%^]+)%^(%a+)$")
        if target and self:IsMyName(target) then self:Try("HandleBanterReply", self.HandleBanterReply, self, name, topic) end
    elseif kind == "D" then
        local target, phase = text:match("^D%^([^%^]+)%^(%a)$")
        if target and self:IsMyName(target) then self:Try("HandleDuelComm", self.HandleDuelComm, self, name, phase) end
    elseif kind == "I" then
        local _, version, allegiance, clan, trait, upbringing, flags = strsplit("^", text)
        local function field(v) return (v and v ~= "-" and v ~= "") and v or nil end
        self.State.PartyIdentities = self.State.PartyIdentities or {}
        self.State.PartyIdentities[name] = {
            version = version, allegiance = field(allegiance), clan = field(clan),
            trait = field(trait), upbringing = field(upbringing), at = GetTime(),
            banter = flags ~= "q",   -- older versions send no flag: assume banter is on
        }
        self:Debug("party: " .. name .. " runs Monologue (" .. text .. ")")
    elseif kind == "Q" then
        self:BroadcastIdentity()
    elseif kind == "L" then
        self:HandleAllyLowHealth(name)
    elseif kind == "W" then
        self:HandleAllyVictory(name)
    elseif kind == "S" then
        local hash = text:match("^S%^(%x+)$")
        if hash then self:AddPartyLine(hash, nil) end
    elseif kind == "N" then
        -- Only a name (it's said aloud as {rival})
        local rival = text:match("^N%^([%a][%a '%-]*)$")
        if rival and #rival <= 24 then self:HandleNemesisSpotted(name, rival) end
    elseif kind == "B" then
        local topic, hash = text:match("^B%^(%a+)$"), nil
        if not topic then topic, hash = text:match("^B%^(%a+)%^(%x+)$") end
        if topic then self:Try("HandleBanter", self.HandleBanter, self, topic, name, hash) end
    elseif kind == "U" then
        self:Try("HandleQuietLine", self.HandleQuietLine, self, name, text)
    elseif kind == "Y" then
        self:Try("HandleStoryHeard", self.HandleStoryHeard, self, name)
    elseif kind == "A" then
        -- A groupmate taunted a creature off you: A^<you>^<creature>
        local target, mob = text:match("^A%^([^%^]+)%^?(.*)$")
        if target and self:IsMyName(target) then
            self:Try("HandleRescued", self.HandleRescued, self, name, mob ~= "" and mob or nil, true)
        end
    end
end

-- Says a background party line about `name` ({target} = them), short shelf life
function Engine:SayPartyLine(categoryKey, pool, chance, name, kind)
    if not UsablePool(pool) then return false end
    self.State.ConvoLine = kind == "reply" or nil
    self.State.SpeakKind = kind or "party"
    self.State.TokenTargetName = name and self:PartyDisplayName(name) or nil
    self.State.BareLine = true
    local ok, spoke = self:Try("ProcessTrigger", self.ProcessTrigger, self, Tune.PARTY_MOMENT_TIER, categoryKey, pool, chance, nil)
    self.State.SpeakKind = nil
    self.State.TokenTargetName = nil
    self.State.BareLine = nil
    self.State.ConvoLine = nil
    if kind == "reply" and not (ok and spoke) then self:Try("TalkLog", self.TalkLog, self, "reply not said: " .. (ok and "held back (" .. tostring(select(2, self:CanSpeak(categoryKey)) or "chance") .. ")" or "error")) end
    return ok and spoke
end

-- Your own health: tell the party when you drop below 25% in a fight
function Engine:CheckPartyLowHealth(ratio)
    if not (IsInGroup and IsInGroup()) or not UnitAffectingCombat("player") then return end
    if ratio > Tune.PARTY_LOW_HP or ratio <= 0 then return end
    local now = GetTime()
    if now - (self.State.CommLowAt or -math.huge) < Tune.PARTY_LOW_THROTTLE then return end
    self.State.CommLowAt = now
    self:SendComm("L")
end

function Engine:HandleAllyLowHealth(name)
    local now = GetTime()
    if now - (self.State.RescueAt or -math.huge) < Tune.RESCUE_COOLDOWN then return end
    local pool, deckKey = self:GetTraitPool("Rescue")
    -- Usually what your role would say: a tank pulls it off them, a healer heals them
    local role = self:PlayerRole()
    local mine = type(self.Data.RoleLines) == "table" and self.Data.RoleLines[role]
    mine = type(mine) == "table" and mine.Rescue or nil
    if UsablePool(mine) and self:AnyLineAvailable(mine) and (not pool or math.random() < Tune.ROLE_RESCUE_SHARE) then
        pool, deckKey = mine, "Role_" .. role .. "_Rescue"
    end
    self:Debug("party: " .. name .. " is below 25% health")
    if self:SayPartyLine(deckKey, pool, Tune.RESCUE_CHANCE, name) then self.State.RescueAt = now end
end

-- After an elite or boss kill in a group: the first Monologue user by name speaks and tells
-- the others, who may answer 2-3 seconds later
-- True when this client speaks for the group: the first Monologue user by name. Every client
-- must pick the same speaker: everyone in the group known to run Monologue (players who leave
-- are dropped on the roster update), however long ago they said so
function Engine:IsGroupSpeaker()
    local me = self:MyCommName()
    local first = me
    for name in pairs(self.State.PartyIdentities or {}) do
        if name < first and not self:IsMyName(name) and (UnitInParty(name) or UnitInRaid(name)) then first = name end
    end
    return first == me
end

function Engine:HandleGroupVictory(kind)
    if not (IsInGroup and IsInGroup()) or UnitIsDeadOrGhost("player") then return end
    if not self:IsGroupSpeaker() then return end
    -- A buddy in the group: a word for them now and then
    local buddyDeck, buddyPool, buddyName = self:BuddyGroupPool("Victory")
    if buddyPool then
        if self:SayPartyLine(buddyDeck, buddyPool, Tune.VICTORY_CHANCE, buddyName) then self:SendComm("W") end
        return
    end
    local pool, deckKey = self:GetTraitPool("Victory")
    -- Inside a dungeon you know: half the time the line is about the place
    local dungeonDeck, dungeonPool = self:DungeonPool("Inside")
    if dungeonPool and (not pool or math.random() < Tune.DUNGEON_VICTORY_SHARE) then
        self:DungeonStat("victory", "using a dungeon line")
        return self:SayDungeonLine(dungeonDeck, dungeonPool, Tune.VICTORY_CHANCE, { dungeon = (self:CurrentDungeon()) }, true, "victory")
            and self:SendComm("W")
    elseif dungeonPool then
        self:DungeonStat("victory", "used a victory line instead (50/50)")
    end
    -- About what you just killed, a good part of the time
    local foe = self.State.FightFoe
    if foe and math.random() < Tune.FOE_KILL_SHARE then
        local foeDeck, foePool = self:FoePool(foe.key, "Kill")
        if foePool then
            self.State.SituationTokens = { mob = foe.name }
            local spoke = self:SayPartyLine(foeDeck, foePool, Tune.VICTORY_CHANCE, nil)
            self.State.SituationTokens = nil
            if spoke then self:SendComm("W") end
            return
        end
    end
    self:Debug("party: " .. kind .. " down, victory line")
    if self:SayPartyLine(deckKey, pool, Tune.VICTORY_CHANCE, nil) then self:SendComm("W") end
end

function Engine:HandleAllyVictory(name)
    if math.random() >= Tune.VICTORY_REPLY_CHANCE then return end
    local delay = 2 + math.random()
    Engine:After(delay, function()
        local pool, deckKey = Engine:GetTraitPool("Reply")
        Engine:SayPartyLine(deckKey, pool, 1, name)
    end)
end

local function MatchesFriction(rule, values)
    for field, wanted in pairs(rule) do
        if values[field] ~= wanted then return false end
    end
    return true
end

-- After a fight in a group: now and then a side-eye at a party member whose identity clashes
-- with yours (Scarlet Crusade beside a warlock, Bronzebeard beside a Dark Iron, ...)
function Engine:TryPartyFriction()
    if not (IsInGroup and IsInGroup()) then return end
    local now = GetTime()
    if now - (self.State.FrictionAt or -math.huge) < Tune.FRICTION_COOLDOWN then return end
    if math.random() >= Tune.FRICTION_CHANCE then return end
    local cv = self:GetCustomVoice() or {}
    local mine = { allegiance = cv.allegiance, clan = cv.clan, upbringing = cv.upbringing, trait = cv.trait }
    local prefix, count = "party", 4
    if IsInRaid and IsInRaid() then prefix, count = "raid", 40 end
    local matches = {}
    for i = 1, count do
        local unit = prefix .. i
        if UnitExists(unit) and not UnitIsUnit(unit, "player") then
            local name = ShortName(UnitName(unit))
            local info = name and (self.State.PartyIdentities or {})[name] or {}
            local _, classFile = UnitClass(unit)
            local _, raceFile = UnitRace(unit)
            local theirs = {
                allegiance = info.allegiance, clan = info.clan, upbringing = info.upbringing, trait = info.trait,
                class = Clean(classFile), race = Clean(raceFile),
            }
            for ruleIndex, rule in ipairs(self.Data.Friction or {}) do
                if MatchesFriction(rule.mine, mine) and MatchesFriction(rule.theirs, theirs) then
                    matches[#matches + 1] = { name = name, lines = rule.lines, rule = ruleIndex }
                end
            end
        end
    end
    if #matches == 0 then return end
    local pick = matches[math.random(#matches)]
    if self:SayPartyLine("Friction_" .. pick.rule, pick.lines, 1, pick.name) then
        self.State.FrictionAt = now
    end
end

-- The journal after a fight: a close call, a rare, or (out in the world, solo) an elite
function Engine:JournalCombatEnd(rank)
    if UnitIsDeadOrGhost("player") then return end
    local foe = UnitExists("target") and not UnitIsPlayer("target") and Clean(UnitName("target")) or nil
    foe = type(foe) == "string" and foe or self.State.LastMobName
    local hp, maxHp = Clean(UnitHealth("player")), Clean(UnitHealthMax("player"))
    if foe and hp and maxHp and maxHp > 0 and hp / maxHp <= Tune.CLOSE_CALL_HP then
        self:JournalAdd("CloseCall", { n = foe })
    end
    local dead = UnitExists("target") and UnitIsDead("target") and not UnitIsPlayer("target")
    if not dead or not foe then return end
    if rank == "rare" or rank == "rareelite" then
        self:JournalAdd("Rare", { n = foe })
    elseif rank == "elite" and not Clean((IsInInstance())) and not (IsInGroup and IsInGroup()) then
        self:JournalAdd("Elite", { n = foe })
    end
end

-- PLAYER_REGEN_ENABLED: elite fights end in a victory line; any fight may end in a side-eye
function Engine:OnCombatEndParty()
    local state = self.State
    local rank, boss, foe = state.PullRank, state.FightBoss, state.FightFoe
    -- The boss-kill event (ENCOUNTER_END) may already have said this fight's line
    local bossSaid = state.BossVictorySaid
    state.PullRank, state.FightBoss, state.BossVictorySaid = nil, nil, nil
    self:Try("MoodAfterFight", self.MoodAfterFight, self, UnitExists("target") and UnitIsDead("target")
        and UnitCanAttack("player", "target") and not UnitIsDeadOrGhost("player"))
    self:Try("JournalCombatEnd", self.JournalCombatEnd, self, rank)
    -- A dungeon boss you pulled, dead on your target: its own kill line (or the run's last)
    if boss and not UnitIsDeadOrGhost("player") and UnitExists("target") and UnitIsDead("target")
        and Clean(UnitName("target")) == boss and self:OnDungeonBossDown(boss) then
        state.FightFoe = nil
        return
    end
    if bossSaid then state.FightFoe = nil; return end
    if not self:TryDungeonAmbient() then
        local grouped = IsInGroup and IsInGroup()
        local bigFight = rank == "elite" or rank == "rareelite" or rank == "worldboss"
        if not grouped or not bigFight then self:TryKillLine() end
        if grouped then
            if bigFight then self:HandleGroupVictory("elite") end
            self:TryPartyFriction()
        end
    end
    -- Kill lines use it above; a later fight against a player must not
    if state.FightFoe == foe then state.FightFoe = nil end
end

function Engine:DescribeParty()
    local list = {}
    for name, info in pairs(self.State.PartyIdentities or {}) do
        local trait = info.trait and self.Data.Traits[info.trait]
        list[#list + 1] = name .. (trait and (" (" .. trait.name .. ")") or "")
    end
    table.sort(list)
    if #list == 0 then return "No party members with Monologue seen yet." end
    return "Party members with Monologue: " .. table.concat(list, ", ")
end

---------------------------------------------------------------------------
-- Cross-party echo suppression
-- RecentPartyLines remembers (max 12, 90 s) what party members with Monologue just said:
-- the template hash they broadcast (S^hash on MONO_RP) and the plain text of their /s, /y
-- and emotes. GetShuffledLine skips a candidate that matches either.
---------------------------------------------------------------------------

Tune.ECHO_MAX = 12
Tune.ECHO_TTL = 90

local function NormalizeLine(text)
    if type(text) ~= "string" then return nil end
    text = text:lower():gsub("{[^}]*}", ""):gsub("[^%a ]", ""):gsub("%s+", " ")
    text = strtrim(text)
    return text ~= "" and text or nil
end

-- 32-bit string hash (djb2), as 8 hex digits
local function LineHash(text)
    local normalized = NormalizeLine(text)
    if not normalized then return nil end
    local h = 5381
    for i = 1, #normalized do
        h = (h * 33 + normalized:byte(i)) % 4294967296
    end
    return string.format("%08x", h)
end
Engine.LineHash = LineHash

function Engine:AddPartyLine(hash, text)
    if hash then self:Try("NoteDungeonLine", self.NoteDungeonLine, self, hash) end
    local cache = self.State.RecentPartyLines or {}
    self.State.RecentPartyLines = cache
    cache[#cache + 1] = { hash = hash, text = text, at = GetTime() }
    while #cache > Tune.ECHO_MAX do table.remove(cache, 1) end
end

-- Recent-lines memory (MonologueCharDB.RecentLines): the last Tune.RECENT_MAX lines drawn,
-- by wall-clock time so it survives a relog. GetShuffledLine skips them when it can.
Tune.RECENT_MAX = 40
Tune.RECENT_TTL = 6 * 3600
function Engine:RecentLineList()
    local char = MonologueCharDB
    if type(char) ~= "table" then return nil end
    if type(char.RecentLines) ~= "table" then char.RecentLines = {} end
    return char.RecentLines
end

local function WallClock()
    return (GetServerTime and GetServerTime()) or time()
end

function Engine:IsRecentlySaid(line)
    local choosing = self.State.Choosing
    if choosing then
        if choosing.taken[line] then return true end   -- already on offer
        if choosing.whole then return false end
    end
    local list, key = self:RecentLineList(), NormalizeLine(line)
    if not list or not key then return false end
    local now = WallClock()
    for _, entry in ipairs(list) do
        if type(entry) == "table" and entry.k == key and now - (tonumber(entry.t) or 0) < Tune.RECENT_TTL then return true end
    end
    return false
end

function Engine:NoteRecentLine(line)
    local list, key = self:RecentLineList(), NormalizeLine(line)
    if not list or not key then return end
    list[#list + 1] = { k = key, t = WallClock() }
    while #list > Tune.RECENT_MAX do table.remove(list, 1) end
end

function Engine:IsPartyEcho(line)
    local cache = self.State.RecentPartyLines
    if type(cache) ~= "table" or #cache == 0 then return false end
    local now = GetTime()
    while cache[1] and now - cache[1].at > Tune.ECHO_TTL do table.remove(cache, 1) end
    if #cache == 0 then return false end
    local hash, normalized = LineHash(line), NormalizeLine(line)
    for _, entry in ipairs(cache) do
        if (hash and entry.hash == hash) or (normalized and entry.text == normalized) then return true end
    end
    return false
end

-- Speak: tell party members with Monologue which template was just used
function Engine:NoteSpokenLine(template)
    self.State.DungeonTalkTopic = nil
    if not (IsInGroup and IsInGroup()) then return end
    local hash = LineHash(template)
    if hash then
        self:Try("NoteDungeonLine", self.NoteDungeonLine, self, hash)
        self:SendComm("S^" .. hash)
        -- A dungeon line (not a reply): someone may answer it once it's said
        if self.State.SpeakKind ~= "reply" then
            local key = self:CurrentDungeon()
            local kind = key and self:DungeonLineKinds(key)[hash]
            if kind and Tune.DUNGEON_TALK_KINDS[kind] then self.State.DungeonTalkTopic = "Dungeon^" .. hash end
        end
    end
end

-- CHAT_MSG_SAY / _YELL / _EMOTE from a group member
function Engine:HandleGroupChat(text, sender)
    if not (IsInGroup and IsInGroup()) then return end
    local name = ShortName(sender)
    if not name or self:IsMyName(name) then return end
    if not (UnitInParty(name) or UnitInRaid(name)) then return end
    local normalized = NormalizeLine(Clean(text))
    if normalized then self:AddPartyLine(nil, normalized) end
end

---------------------------------------------------------------------------
-- Alpha testing: /mono bug report text, and the MONO_VER version check
---------------------------------------------------------------------------

function Engine:BuildBugReport(note)
    local lines = {}
    local function add(text) lines[#lines + 1] = text end
    local function str(value) return value == nil and "nil" or tostring(value) end
    note = type(note) == "string" and strtrim(note) or ""
    if note ~= "" then
        add("What happened: " .. note)
        add("")
    end
    local clientVersion, build, _, toc = GetBuildInfo()
    add(string.format("Monologue %s (folder %s) | client %s build %s (toc %s)",
        self.VERSION, ADDON_NAME, str(clientVersion), str(build), str(toc)))
    add("Zone: " .. str(Clean(GetRealZoneText())) .. " / " .. str(Clean(GetSubZoneText())))

    local _, raceFile = UnitRace("player")
    local _, classFile = UnitClass("player")
    local ctx = self.ActiveContext or {}
    local cv = (MonologueCharDB and MonologueCharDB.CustomVoice) or {}
    add(string.format("Character: %s %s level %s | profile %s | temperament %s | persona %s",
        str(Clean(raceFile)), str(Clean(classFile)), str(Clean(UnitLevel("player"))),
        str(ctx.profile), str(cv.racePreset or "Default"), str(ctx.persona)))
    add(string.format("Identity: clan %s | hometown %s | allegiance %s | upbringing %s | traits %s/%s | dialect %s",
        str(cv.clan), str(cv.hometown), str(cv.allegiance), str(cv.upbringing), str(cv.trait), str(cv.trait2),
        str(cv.dialectStrength or "FULL")))

    local db = MonologueDB or {}
    add(string.format("Settings: enabled=%s chattiness=%s background=%s accent=%s pullEvery=%s situations=%s%% breath=%ss debug=%s strictSafeMode=%s",
        str(db.enabled), str(db.chattiness), str(db.backgroundSpeech), str(db.translationIntensity),
        str(db.pullEvery), str(db.situationChance), str(db.globalBreath), str(db.debugMode), str(db.strictSafeMode)))
    -- Switches and choices added in 0.1.4 (Voice Lines, General, My Voice and Abilities tabs)
    local function Count(t)
        local n = 0
        for _ in pairs(type(t) == "table" and t or {}) do n = n + 1 end
        return n
    end
    local char = MonologueCharDB or {}
    add(string.format("More: moments=%s bubble=%s npcYells=%s banter=%s typos=%s abilityAuto=%s dungeonQuiet=%s ooc=%s mood=%s | spells seen %d, kinds chosen %d, every-Nth %d, own-line pools %d",
        str(db.momentLines ~= false), str(db.queueBubble ~= false), str(db.npcYells ~= false), str(db.partyBanter ~= false),
        str(db.fixTypos == true), str(db.abilityAuto ~= false), str(db.dungeonQuiet == true), str(db.outOfCharacter == true),
        str(self:GetMood() or "normal"), Count(char.SeenSpells), Count(char.AbilityMap), Count(char.AbilityEvery),
        Count(cv.extraLines)))
    local okRole, role, roleWhy = self:Try("PlayerRole", self.PlayerRole, self)
    add("Role: " .. str(okRole and role or "?") .. " (" .. str(okRole and roleWhy or "error") .. ")")
    local okTongue, tongue = self:Try("MyTongue", self.MyTongue, self)
    add("Tongue: " .. str(self:TongueMode()) .. ", " .. str(okTongue and tongue and (tongue.name .. " #" .. str(tongue.id)) or "none"))
    add(string.format("Chat: taunts=%s nicknames=%s translateKey=%s preview=%s tauntButton=%s quirks=%d companion=%s",
        str(cv.taunts or "off"), str(cv.nicknames or "off"), str(db.translateKey or "ENTER"), str(db.chatPreview ~= false),
        str(db.tauntButtonShown == true), #(cv.quirks or {}), str(cv.companion ~= nil)))
    local okDungeon, dungeonText = self:Try("DescribeDungeon", self.DescribeDungeon, self)
    add("Dungeon: " .. (okDungeon and tostring(dungeonText) or "?"))
    local press = db.pressVoice or {}
    local places, blocked = {}, {}
    for _, place in ipairs({ "world", "worldpvp", "dungeon", "raid", "battleground", "boss" }) do
        places[#places + 1] = place .. "=" .. (press[place] and "on" or "off")
    end
    for place, isBlocked in pairs(db.pressVoiceBlocked or {}) do
        if isBlocked then blocked[#blocked + 1] = place end
    end
    table.sort(blocked)
    add(string.format("Ability-press voice: %s gap=%ss | %s | client blocked in: %s | castSendBlocked=%s",
        press.enabled and "on" or "off", str(press.gap), table.concat(places, " "),
        #blocked > 0 and table.concat(blocked, ", ") or "none", str(db.castSendBlocked)))
    local state = self.State
    add(string.format("Pulls: pullCount=%s nextSpeechPull=%s armed=%s | safe mode: %s | last block: %s",
        str(state.PullCount), str(state.NextSpeechPull), str(state.PullSpeechArmed),
        str(state.SafeModeReason), str(state.SendBlockedBy)))

    add("")
    add("Recent log:")
    local log = self.DiagnosticLog
    local first = math.max(1, #log - 14)
    if #log == 0 then add("  (empty)") end
    for i = first, #log do add("  " .. log[i]) end
    add("")
    add("Recent errors:")
    if #self.RecentErrors == 0 then add("  none") end
    for _, err in ipairs(self.RecentErrors) do add("  " .. err) end
    local saved = MonologueDB and MonologueDB.errorLog
    if type(saved) == "table" and #saved > 0 then
        add("")
        add("Saved errors (last " .. Tune.ERROR_LOG_MAX .. "):")
        for _, entry in ipairs(saved) do
            if type(entry) == "table" then
                local when = (type(date) == "function" and entry.last and date("%Y-%m-%d %H:%M", entry.last)) or "?"
                add("  " .. when .. " v" .. tostring(entry.version) .. " x" .. tostring(entry.count or 1) .. " " .. tostring(entry.text))
            end
        end
    end
    return table.concat(lines, "\n")
end

Tune.VERSION_PREFIX = "MONO_VER"
Tune.VERSION_THROTTLE = 60
if C_ChatInfo and C_ChatInfo.RegisterAddonMessagePrefix then
    pcall(C_ChatInfo.RegisterAddonMessagePrefix, Tune.VERSION_PREFIX)
end

-- "0.1.0-alpha" -> { 0, 1, 0, 0, 1 }, "0.1.4.1" -> { 0, 1, 4, 1, 4 }: an optional fourth
-- number for small follow-up releases; release rank: alpha 1, beta 2, rc 3, none 4
Tune.PRERELEASE_RANK = { alpha = 1, beta = 2, rc = 3 }
local function VersionKey(version)
    if type(version) ~= "string" then return nil end
    local major, minor, patch, rest = version:match("^(%d+)%.(%d+)%.(%d+)(.*)$")
    if not major then return nil end
    local hotfix = rest:match("^%.(%d+)") or "0"
    local pre = rest:match("^[%.%d]*%-?(%a*)") or ""
    return { tonumber(major), tonumber(minor), tonumber(patch), tonumber(hotfix), Tune.PRERELEASE_RANK[pre:lower()] or 4 }
end

local function IsNewerVersion(theirs, mine)
    local a, b = VersionKey(theirs), VersionKey(mine)
    if not a or not b then return false end
    for i = 1, 5 do
        if a[i] ~= b[i] then return a[i] > b[i] end
    end
    return false
end

function Engine:BroadcastVersion(channel)
    if not channel or not (C_ChatInfo and C_ChatInfo.SendAddonMessage) then return end
    self.State.VersionSentAt = self.State.VersionSentAt or {}
    local now = GetTime()
    if now - (self.State.VersionSentAt[channel] or -math.huge) < Tune.VERSION_THROTTLE then return end
    self.State.VersionSentAt[channel] = now
    self:QueueAddonMessage(Tune.VERSION_PREFIX, "V^" .. self.VERSION, channel)
end

-- Login and roster changes: tell the guild and the group which version you run
function Engine:AnnounceVersion()
    if IsInGuild and IsInGuild() then self:BroadcastVersion("GUILD") end
    self:BroadcastVersion(CommChannel())
end

function Engine:HandleVersionMessage(text, channel, sender)
    local version = type(text) == "string" and text:match("^V%^([%d%.]+)$")
    if not version or #version > 16 then return end
    local name = ShortName(sender)
    if not name or self:IsMyName(name) then return end
    if IsNewerVersion(version, self.VERSION) then
        self:Diag("version: " .. name .. " runs newer " .. version)
        if not self.State.NewerVersionAlerted then
            self.State.NewerVersionAlerted = true
            Print("A newer Monologue is out: " .. version .. " (you have " .. self.VERSION .. "). "
                .. name .. " is running it.")
        end
    elseif IsNewerVersion(self.VERSION, version) then
        -- They're behind: answer (throttled) so their client can tell them
        self:BroadcastVersion(channel)
    end
end

-- One-line summary for /mono identity
function Engine:DescribeIdentity()
    local cv = self:GetCustomVoice() or {}
    local allegiance = self:GetAllegiance()
    local detected = {}
    for _, key in ipairs(self:DetectProfessions()) do
        detected[#detected + 1] = self.Data.Professions[key].name
    end
    local profession = cv.profession and self.Data.Professions[cv.profession].name
        or ("Auto-Detect (" .. (#detected > 0 and table.concat(detected, ", ") or "none found") .. ")")
    local upbringing = self:GetUpbringing()
    local trait = cv.trait and self.Data.Traits[cv.trait]
    local strength = (cv.dialectStrength == "LIGHT" and "Light Flavor") or (cv.dialectStrength == "CLEAN" and "Clean") or "Full Dialect"
    return string.format("Clan: %s   Hometown: %s   Allegiance: %s   Profession: %s\nUpbringing: %s   Trait: %s   Dialect: %s",
        self:GetClanDisplayName() or "none", cv.hometown or "none",
        allegiance and allegiance.name or "none", profession,
        upbringing and upbringing.name or "none", trait and trait.name or "none", strength)
end

-- Applies one race Presets entry onto the merged profile (a private copy). A preset may
-- define: name, dialectIntensity (-1..+1 shift of the intensity tier), oaths (replace the
-- race's), FriendGreetings and BattleCry (added in front of the race's own, per pool, so the
-- temperament colours the lines without shrinking them).
local function ApplyRacePreset(merged, raceData, presetKey)
    local presets = type(raceData.Presets) == "table" and raceData.Presets or nil
    local preset = presets and presetKey and presets[presetKey]
    if type(preset) ~= "table" or presetKey == "Default" then return nil end

    if type(merged.Dialect) ~= "table" then merged.Dialect = {} end
    if type(preset.oaths) == "table" and next(preset.oaths) ~= nil then merged.Dialect.oaths = DeepCopy(preset.oaths) end
    local function Combined(lines, base)
        local out = DeepCopy(lines)
        if type(base) == "table" then
            for _, line in ipairs(base) do out[#out + 1] = line end
        end
        return out
    end
    if type(preset.FriendGreetings) == "table" then
        local greetings = type(merged.FriendGreetings) == "table" and merged.FriendGreetings or {}
        for poolKey, lines in pairs(preset.FriendGreetings) do
            if type(lines) == "table" and #lines > 0 then greetings[poolKey] = Combined(lines, greetings[poolKey]) end
        end
        merged.FriendGreetings = greetings
    end
    if type(preset.BattleCry) == "table" and #preset.BattleCry > 0 then
        merged.BattleCry = Combined(preset.BattleCry, merged.BattleCry)
    end
    if type(preset.dialectIntensity) == "number" then merged.DialectIntensity = Clamp(preset.dialectIntensity, -1, 1) end
    return presetKey
end

-- { { key, name }, ... } for the player's race: Default first, then each preset by key
function Engine:GetRacePresetOptions()
    local options = { { key = "Default", name = "Default" } }
    local _, raceFile = UnitRace("player")
    local raceData = raceFile and self.Data.Races[raceFile]
    local presets = raceData and type(raceData.Presets) == "table" and raceData.Presets
    if presets then
        local keys = {}
        for key, preset in pairs(presets) do
            if key ~= "Default" and type(preset) == "table" then keys[#keys + 1] = key end
        end
        table.sort(keys)
        for _, key in ipairs(keys) do
            options[#options + 1] = { key = key, name = presets[key].name or key, blurb = presets[key].blurb }
        end
    end
    return options
end

function Engine:CustomVoiceSetRacePreset(key)
    local cv = self:GetCustomVoice()
    if not cv then return false end
    cv.racePreset = (key and key ~= "" and key ~= "Default") and key or nil
    self:BuildActiveProfile()
    return true
end

-- Race keys (raceFile) that can be a stance target: every installed race pack
function Engine:GetStanceRaceKeys()
    local keys = {}
    for key in pairs(self.Data.Races) do
        if type(key) == "string" and key:sub(1, 1) ~= "_" then keys[#keys + 1] = key end
    end
    table.sort(keys)
    return keys
end

-- stance: a Tune.CV_STANCES key (WARM, ADMIRING, PLAYFUL, WARY, GRUFF, DISDAINFUL), or
-- nil/"NEUTRAL"/"DEFAULT" to clear
function Engine:CustomVoiceSetStance(race, stance)
    local cv = self:GetCustomVoice()
    if not cv or type(race) ~= "string" or race == "" then return false end
    stance = type(stance) == "string" and stance:upper() or nil
    cv.raceStances[race] = Tune.CV_STANCES[stance] and stance or nil
    self:BuildActiveProfile()
    return true
end

-- Starter examples so new players aren't facing empty boxes (adds only what is missing)
function Engine:FillStarterExamples()
    local cv = self:GetCustomVoice()
    if not cv then return 0 end
    local starters = {
        oaths = { "Mark my words!", "By my honor!" },
        battleCries = { "For my friends, and for my honor!" },
    }
    local added = 0
    for listKey, lines in pairs(starters) do
        local list = cv[listKey]
        for _, line in ipairs(lines) do
            local exists = false
            for _, existing in ipairs(list) do
                if existing:lower() == line:lower() then exists = true end
            end
            if not exists and #list < Tune.CV_MAX_ITEMS then
                list[#list + 1] = line
                added = added + 1
            end
        end
    end
    if added > 0 then self:BuildActiveProfile() end
    return added
end

---------------------------------------------------------------------------
-- Cross-race stances: greeting pools chosen by the target's race
---------------------------------------------------------------------------

-- Global fallbacks, used when no race pack defines StanceGreetings for the pair.
-- Tokens: {target} (name) and {targetrace} (their race).
Tune.STANCE_FALLBACK = {
    WARM = {
        "Well met, {target}! Always glad to see one of the {targetrace} folk.",
        "{target}! Your people have always had my respect. Be welcome.",
        "Good to see you, {target}. I think highly of your kind.",
        "Hail, {target}! An honor to cross paths with you.",
        "{target}, friend of the road! May your way be easy.",
    },
    ADMIRING = {
        "{target}! I've long admired the {targetrace}. It's an honor.",
        "Well met, {target}. Your people have much to teach mine.",
        "{target}. I'd count myself lucky to fight beside one of your kind.",
        "Hail, {target}! The stories about your people don't do them justice.",
        "{target}, it's a privilege. Truly.",
    },
    PLAYFUL = {
        "Oh look, it's {target}! Try not to trip over anything this time.",
        "{target}! Still letting your people talk you into things, I see.",
        "Well, if it isn't {target}. Wondered when you'd turn up.",
        "{target}! I'd say you look well, but I'd be lying. Ha! Good to see you.",
        "Ah, {target}. Come to show me how the {targetrace} do it? This I have to see.",
    },
    WARY = {
        "{target}. I'll be keeping an eye on you.",
        "Hm. {target}. Your kind and mine have a history. Mind your step.",
        "Easy, {target}. Hands where I can see them.",
        "{target}. Don't take it personally. I don't trust anyone right away.",
        "Well met, {target}. Maybe. We'll see.",
    },
    GRUFF = {
        "Hmph. {target}. Keep to your side of the road.",
        "{target}. I'll be watching you. Your kind has a way of causing trouble.",
        "Don't expect a warm welcome from me, {target}.",
        "One of the {targetrace}. Of course. What do you want, {target}?",
        "Mind yourself around me, {target}, and we'll get along fine.",
    },
    DISDAINFUL = {
        "{target}. How... quaint.",
        "Oh. {target}. I suppose your people can't help it.",
        "{target}. Do try to keep up.",
        "Ah, the {targetrace}. Charming, in a simple sort of way.",
        "{target}. I'd say well met, but let's not exaggerate.",
    },
}

-- Kin versions of the fallback pools, used when the target is of your own race
Tune.STANCE_KIN_FALLBACK = {
    WARM = {
        "{target}! Good to see one of our own. Well met, kin.",
        "Well met, {target}! Kin is always welcome at my side.",
        "{target}! It does me good to see a familiar face out here.",
        "Hail, {target}! Our people stand together.",
    },
    ADMIRING = {
        "{target}! You do our people proud.",
        "Well met, {target}. I've heard good things about you, kin.",
        "{target}. The best of us, they say. I believe it.",
    },
    PLAYFUL = {
        "{target}! You're giving our people a bad name. Ha! Good to see you.",
        "Oh, it's {target}. I was hoping for someone better-looking. Kidding, kin!",
        "{target}! Still the second-finest of our kind, after me.",
    },
    WARY = {
        "{target}. Kin or not, I'm watching you.",
        "Hm. {target}. Being one of us doesn't make you a friend.",
        "{target}. We'll see what sort of kin you turn out to be.",
    },
    GRUFF = {
        "Hmph. {target}. You're an embarrassment to our people.",
        "{target}. Same blood, different stock. Keep your distance.",
        "Don't call me kin, {target}. You haven't earned it.",
    },
    DISDAINFUL = {
        "{target}. One of us? Hard to believe.",
        "Oh. {target}. Our people have truly lowered their standards.",
        "{target}. Try not to remind anyone we're related.",
    },
}

-- Returns categoryKey, pool for the target's race stance, or nil if none is set
function Engine:GetStanceGreetingPool(unit)
    local cv = MonologueCharDB and MonologueCharDB.CustomVoice
    local stances = type(cv) == "table" and cv.raceStances
    if type(stances) ~= "table" or next(stances) == nil then return nil end

    local _, raceFile = UnitRace(unit)
    raceFile = Clean(raceFile)
    if type(raceFile) ~= "string" then return nil end
    local stance = stances[raceFile]
    if not Tune.CV_STANCES[stance] then return nil end

    local sg = self.ActiveProfile.StanceGreetings
    if type(sg) == "table" then
        local byRace = sg[raceFile]
        if type(byRace) == "table" and UsablePool(byRace[stance]) then
            return "Stance_" .. raceFile .. "_" .. stance, byRace[stance]
        end
    end
    -- Your own race: the race packs' general stance lines talk about "your people", so use the
    -- kin versions (a pack can still write its own lines for its own race, checked above)
    local _, ownRace = UnitRace("player")
    if Clean(ownRace) == raceFile and UsablePool(Tune.STANCE_KIN_FALLBACK[stance]) then
        return "StanceKin_" .. stance, Tune.STANCE_KIN_FALLBACK[stance]
    end
    if type(sg) == "table" and UsablePool(sg[stance]) then
        return "Stance_" .. stance, sg[stance]
    end
    return "StanceFallback_" .. stance, Tune.STANCE_FALLBACK[stance]
end

function Engine:BuildActiveProfile(levelOverride)
    if not MonologueDB or not MonologueCharDB then return end

    -- Drop any non-player rows an earlier version may have recorded in the rival ledger
    local purged = self:PurgeNonPlayerRivals()
    if purged > 0 then
        Print(string.format("Removed %d non-player %s from the rival ledger.", purged, purged == 1 and "entry" or "entries"))
    end
    -- Re-key older entries to the normalized name key, keeping multi-word display names
    self:NormalizeRivalKeys()

    local _, raceFile = UnitRace("player")
    local _, classFile = UnitClass("player")
    local level = tonumber(levelOverride) or UnitLevel("player") or 1
    if level < 1 then level = 1 end

    local merged = {}
    local context = {
        race = nil,
        class = nil,
        persona = nil,
        profile = nil,
        level = level,
        arc = nil,
        stageKey = nil,
        feats = {},
    }

    local customVoice = self:GetCustomVoice()

    -- Layer 1: Base Race
    if raceFile and self.Data.Races[raceFile] then
        local raceData = self.Data.Races[raceFile]
        merged = DeepMerge(merged, raceData, Tune.META_KEYS)
        context.race = raceFile

        -- Faction-choice races (Skyborne) carry per-faction flavor, keyed by the
        -- englishFaction string from UnitFactionGroup ("Alliance" / "Horde").
        local faction = UnitFactionGroup("player")
        local subtypes = type(raceData.FactionSubtypes) == "table" and raceData.FactionSubtypes
        if faction and subtypes and type(subtypes[faction]) == "table" then
            merged = DeepMerge(merged, subtypes[faction], Tune.META_KEYS)
            context.subtype = subtypes[faction].subtypeName or faction
        end

        -- Racial temperament preset (My Voice): overrides/extends the race pack, so it sits
        -- right after the race and underneath class, persona and everything else
        context.racePreset = ApplyRacePreset(merged, raceData, customVoice and customVoice.racePreset)
    end

    -- Layer 2: Base Class
    if classFile and self.Data.Classes[classFile] then
        local classData = self.Data.Classes[classFile]
        -- The class dialect sits UNDERNEATH the race dialect: where both define the same swap
        -- (or the same list, such as openers), the race wins. Persona and profile still sit
        -- above both. Everything else in the class pack merges over the race as before.
        local raceDialect = type(merged.Dialect) == "table" and DeepCopy(merged.Dialect) or nil
        merged = DeepMerge(merged, classData, Tune.META_KEYS)
        if type(classData.Dialect) == "table" then
            merged.Dialect = DeepMerge(DeepCopy(classData.Dialect), raceDialect)
        end
        context.class = classFile
    end

    -- Layer 3: Dynamic Growth Arc & Persona Overrides
    local arcStage, stageKey = self:GetGrowthStage(level)
    context.arc = arcStage
    context.stageKey = stageKey

    local selectedPersona = (MonologueCharDB.GrowthArc and MonologueCharDB.GrowthArc[arcStage]) or MonologueDB.selectedPersona
    if customVoice and IsSelectablePersona(customVoice.persona) then
        selectedPersona = customVoice.persona   -- My Voice persona overrides the Growth Arc pick
    end
    if selectedPersona and self.Data.Personas[selectedPersona] then
        merged = DeepMerge(merged, self.Data.Personas[selectedPersona], Tune.META_KEYS)
        context.persona = selectedPersona
    end

    -- Guild pack: matched on the guild name from GetGuildInfo("player"). It sits above the
    -- persona and below the character profile, and lands in ActiveProfile.Guild
    -- (guildName, rankGreetings, mottos) for the greeting trigger.
    local guildName = Clean(GetGuildInfo("player"))
    context.guildName = guildName
    local guildKey = self:FindGuildPackKey(guildName)
    if guildKey then
        merged = DeepMerge(merged, { Guild = self.Data.Guilds[guildKey] }, Tune.META_KEYS)
        context.guild = guildKey
    end

    -- Layer 4: Specific Character Profile, GrowthStages & Unlocked BossFeats
    local profileKey = self:GetCharacterProfileKey()
    if profileKey then
        local charProfile = self.Data.Profiles[profileKey]
        merged = DeepMerge(merged, charProfile, Tune.META_KEYS)
        context.profile = profileKey

        if type(charProfile.GrowthStages) == "table" and charProfile.GrowthStages[stageKey] then
            merged = DeepMerge(merged, charProfile.GrowthStages[stageKey], Tune.META_KEYS)
        end

        if type(charProfile.BossFeats) == "table" and MonologueCharDB.Feats then
            -- Sorted so overlapping feat overrides resolve deterministically
            local featKeys = {}
            for featKey in pairs(charProfile.BossFeats) do
                if MonologueCharDB.Feats[featKey] then
                    featKeys[#featKeys + 1] = featKey
                end
            end
            table.sort(featKeys)
            for _, featKey in ipairs(featKeys) do
                merged = DeepMerge(merged, charProfile.BossFeats[featKey], Tune.META_KEYS)
                context.feats[#context.feats + 1] = featKey
            end
        end
    end

    -- Layer 5: My Voice (in-game custom voice), on top of everything
    context.customVoice = ApplyCustomVoice(merged, customVoice)

    self.ActiveProfile = merged
    self.ActiveContext = context
    -- Shuffle decks are kept: GetShuffledLine notices when a pool's contents change.
    -- Mixed decks (Engine:MixedPool) were built for who you were: build them again.
    self.State.MixedPools = nil
    if MonologueUI and MonologueUI.OnVoiceChanged then MonologueUI:OnVoiceChanged() end
end

---------------------------------------------------------------------------
-- Central Voice Box Router
---------------------------------------------------------------------------

function Engine:UpdateRestrictionState()
    local restricted = self.State.InEncounter
    for _, active in pairs(self.State.Restrictions) do
        if active then restricted = true end
    end
    self.State.InRestrictedEncounter = restricted and true or false
end

-- Returns true when a line in the given cooldown category may be spoken now
function Engine:CanSpeak(categoryKey)
    if not MonologueDB or not MonologueDB.enabled then return false, "disabled" end
    -- Out of character (keybind, /mono ooc): only a deliberate Greet still speaks
    if MonologueDB.outOfCharacter and not self.State.ExplicitLine then return false, "ooc" end

    if MonologueRPBridge and MonologueRPBridge.IsPlayerIC then
        local ok, isIC = pcall(MonologueRPBridge.IsPlayerIC, MonologueRPBridge)
        if ok and isIC == false then return false, "ooc" end
    end

    if IsStealthed() then return false, "stealth" end
    if UnitIsAFK("player") then return false, "afk" end
    if UnitIsDeadOrGhost("player") then return false, "dead" end

    local now = GetTime()
    -- Replies in a conversation skip the quiet gap: they're answering someone
    if now < self.Cooldowns.GlobalBreath and not self.State.ConvoLine then return false, "breath" end

    if categoryKey then
        local readyAt = self.Cooldowns.Categories[categoryKey]
        if readyAt and now < readyAt then return false, "category" end
    end

    return true
end

---------------------------------------------------------------------------
-- Chat gate, send wrapper and background-speech handling
--
-- The 12.x client blocks SendChatMessage (SAY, YELL and EMOTE alike) when it is called from a
-- background event (PLAYER_TARGET_CHANGED, PLAYER_REGEN_ENABLED, UNIT_HEALTH,
-- CHAT_MSG_SYSTEM, ...), raising ADDON_ACTION_BLOCKED ("Interface action failed because of
-- an AddOn"). So:
--   * SendChatMessage is called ONLY for speech tied to a hardware event (a spell cast seen
--     on UNIT_SPELLCAST_SENT, the Battle Cry button or minimap click, a /mono command), or
--     never for any channel from a background event (group channels included).
--   * Background speech (target greetings, duel and PvP reactions, low-health lines) never
--     calls it. Per MonologueDB.backgroundSpeech it is either printed locally in your own
--     chat frame ("LOCAL", the default) or held as one queued line that is said publicly
--     with your next hardware action ("QUEUE").
--   * Nothing is sent from PLAYER_REGEN_ENABLED: that is a background event too.
-- Two more cases are handled in Speak():
--   "safemode"  an encounter-style restriction (boss fight, Mythic+, PvP match): the line is
--               printed locally. Combat on its own is NOT such a restriction.
--   "lockdown"  the client reports chat messaging lockdown (InChatMessagingLockdown), or a
--               hardware-event send is refused: the line is queued for the next action.
---------------------------------------------------------------------------

Tune.PENDING_MAX_AGE = 15      -- seconds a queued line stays worth saying
Tune.GREETING_MAX_AGE = 10     -- seconds a queued greeting waits for your next key press
Tune.PARTY_MAX_AGE = 8         -- seconds a queued party reaction (rescue, victory) stays worth saying
Tune.REPLY_MAX_AGE = 30        -- seconds a reply in a conversation waits for your next key press
Tune.HARDWARE_RETRY_LIMIT = 3  -- send attempts per queued line
Tune.GROUP_CHANNELS = { PARTY = true, RAID = true, INSTANCE_CHAT = true }

-- Returns kind ("safemode" | "lockdown"), reason, or nil when chat is open
function Engine:GetChatBlock()
    if self.State.InRestrictedEncounter then
        return "safemode", "encounter-style restriction (boss fight, Mythic+ or PvP match)"
    end
    if C_ChatInfo and C_ChatInfo.InChatMessagingLockdown then
        local ok, locked = pcall(C_ChatInfo.InChatMessagingLockdown)
        if ok and locked then
            return "lockdown", "chat messaging lockdown (InChatMessagingLockdown is true)"
        end
    end
    return nil
end

function Engine:RecordSendProblem(reason)
    self.State.SendProblem = { reason = tostring(reason), time = GetTime(), shown = false }
end

function Engine:ClearSendProblem()
    self.State.SendProblem = nil
end

-- The only place SendChatMessage is called. It refuses to send unless isHardwareEvent is true
-- (or the channel is a group channel), so a background event can never trigger
-- ADDON_ACTION_BLOCKED. Returns true, or false plus the reason.
-- isHardwareEvent must be true: a real key press or click (ability-press hook, /mono command,
-- button, keybind). The UNIT_SPELLCAST_SENT event is not a key press on WoW Forever, so cast
-- events never send; their lines are background speech (local print or queued).
-- Server-safety guardrails (alpha audit):
--   * only these channels can ever be sent to; never numbered/global channels or whispers
--   * at most one public /s, /y or /e line every Tune.SEND_MIN_GAP seconds; a faster one is shown
--     in your own chat frame instead (and reported as sent, so nothing retries it)
Tune.SEND_MIN_GAP = 6

-- Seconds until /s, /y or an emote can be sent again (0 = now). Lines said sooner are only
-- shown in your own chat, so the story card counts down instead.
function Engine:PublicSendWait()
    if self.State.Choosing then return 0 end
    local last = self.State.LastPublicSendAt
    if not last then return 0 end
    return math.max(0, Tune.SEND_MIN_GAP - (GetTime() - last))
end
Tune.ALLOWED_SEND_CHANNELS = { SAY = true, YELL = true, EMOTE = true, PARTY = true, RAID = true, GUILD = true }
Tune.RATE_LIMITED_CHANNELS = { SAY = true, YELL = true, EMOTE = true }

-- tongue (optional): { name, id } from Engine:MyTongue, for /s, /y and group channels only
function Engine:TrySend(text, chatType, isHardwareEvent, tongue)
    local state = self.State
    if chatType == "EMOTE" then tongue = nil end
    -- Strict: only a real key press or click (an ability press, a /mono command, a button,
    -- a keybind) may send. Anything else is background speech and never reaches here.
    if isHardwareEvent ~= true then
        self:Debug("send refused: " .. tostring(chatType) .. " needs a key press")
        return false, "no key press for " .. tostring(chatType)
    end
    if not Tune.ALLOWED_SEND_CHANNELS[chatType] then
        self:Debug("send refused: channel " .. tostring(chatType) .. " is not allowed")
        return false, "channel " .. tostring(chatType) .. " not allowed"
    end
    if not (C_ChatInfo and C_ChatInfo.SendChatMessage) then return false, "no chat API" end
    if Tune.RATE_LIMITED_CHANNELS[chatType] and GetTime() - (state.LastPublicSendAt or -math.huge) < Tune.SEND_MIN_GAP then
        self:Debug("send rate-limited (" .. chatType .. ", one line per " .. Tune.SEND_MIN_GAP .. "s): shown in your chat only")
        self:PrintLocalSpeech(text, chatType, tongue)
        return true, "ratelimited"
    end

    state.SendBlockedBy = nil
    -- An ability-press line records which kind of place it was said in ("press:raid", ...)
    state.LastSendSource, state.LastSendAt = state.PressSource or isHardwareEvent, GetTime()
    state.Sending = true
    local ok, err
    if tongue and tongue.id then
        ok, err = pcall(C_ChatInfo.SendChatMessage, text, chatType, tongue.id)
        if not ok then
            -- The client wouldn't take the language: say it in your usual one
            self:Debug("send in " .. tostring(tongue.name) .. " refused (" .. tostring(err) .. "): trying without")
        end
    end
    if not ok then ok, err = pcall(C_ChatInfo.SendChatMessage, text, chatType) end
    state.Sending = false
    if not ok then
        self:Debug("send failed (" .. chatType .. "): " .. tostring(err))
        return false, "SendChatMessage error: " .. tostring(err)
    end
    if state.SendBlockedBy then
        self:Debug("send blocked (" .. chatType .. "): " .. state.SendBlockedBy)
        return false, "client blocked " .. state.SendBlockedBy
    end
    if Tune.RATE_LIMITED_CHANNELS[chatType] then state.LastPublicSendAt = GetTime() end
    return true
end

local function PairEmote(targetUnit, emoteToken)
    if targetUnit and emoteToken and UnitExists(targetUnit) and UnitIsEnemy("player", targetUnit) then
        DoEmote(emoteToken, targetUnit)
    end
end

-- Prints a line in your own chat frame, in a subtle RP style. Nothing is sent to the server.
-- tongue (optional, else the line being spoken): "Carl says in Dwarvish: ..."
function Engine:PrintLocalSpeech(text, chatType, tongue)
    local name = GetFullPlayerName("player") or "You"
    tongue = tongue or self.State.SpeakTongue
    local spoken
    if chatType == "EMOTE" then
        spoken = name .. " " .. text
    else
        spoken = name .. (chatType == "YELL" and " yells" or " says")
            .. (type(tongue) == "table" and tongue.name and (" in " .. tongue.name) or "") .. ': "' .. text .. '"'
    end
    DEFAULT_CHAT_FRAME:AddMessage("|cff6f8f7f[RP]|r |cffa9bfa9" .. spoken .. "|r")
end

-- Holds the newest unsent line (older queued lines are replaced). The line is already in
-- its final EMOTE form and is sent only by FlushPendingSpeech, from a hardware event.
-- sayText/sayType (optional): the line in its real /s form, said instead of the emote when
-- the flush comes from a true key press (a jump, an ability press, a /mono command or a
-- button click). kind "greeting" lines expire after Tune.GREETING_MAX_AGE seconds.
function Engine:QueueSpeech(text, chatType, targetUnit, emoteToken, reason, sayText, sayType, kind)
    -- A reply in a conversation isn't pushed out by an ordinary line (a fishing or loot line)
    local waiting = self.State.Pending
    if waiting and waiting.kind == "reply" and kind ~= "reply" and GetTime() - waiting.queuedAt <= (waiting.maxAge or 0) then
        self:Debug("speech not queued: a reply is waiting")
        return
    end
    if kind == "reply" then self:Try("TalkLog", self.TalkLog, self, "reply waiting for your next key press (" .. Tune.REPLY_MAX_AGE .. "s): " .. tostring(sayText or text)) end
    self.State.Pending = {
        text = text, chatType = chatType, targetUnit = targetUnit, emoteToken = emoteToken,
        sayText = sayText, sayType = sayType, kind = kind,
        maxAge = (kind == "greeting" and Tune.GREETING_MAX_AGE) or (kind == "party" and Tune.PARTY_MAX_AGE)
            or (kind == "reply" and Tune.REPLY_MAX_AGE) or Tune.PENDING_MAX_AGE,
        queuedAt = GetTime(), attempts = 0, topic = self.State.DungeonTalkTopic or self.State.BanterTopic,
        comm = self.State.CommOnSay, tag = self.State.PendingTag, tongue = self.State.SpeakTongue,
        -- The moment it belongs to: a line is dropped once you've changed zone or gone into or
        -- out of combat, so it never comes out somewhere it doesn't fit
        zone = Clean(GetRealZoneText()), inCombat = UnitAffectingCombat("player") and true or false,
    }
    self:Debug("speech queued (" .. tostring(reason or "waiting") .. "): " .. text)
end

-- True while a greeting is waiting for your next key press
function Engine:HasPendingGreeting()
    local pending = self.State.Pending
    return pending ~= nil and pending.kind == "greeting" and GetTime() - pending.queuedAt <= pending.maxAge
end

-- Any line waiting to be said (greeting, emote reply, duel or PvP reaction); returns its kind
-- ("greeting" or nil for other lines) as the second value. Lights up the Greet button.
function Engine:HasPendingLine()
    if self.State.Choosing then return false end
    local pending = self.State.Pending
    if pending and GetTime() - pending.queuedAt <= (pending.maxAge or Tune.PENDING_MAX_AGE) then
        return true, pending.kind
    end
    return false
end

-- The waiting line for the queue bubble: text, channel, seconds waited, max age (or nil)
function Engine:GetPendingLine()
    local pending = self.State.Pending
    if not pending then return nil end
    local age = GetTime() - pending.queuedAt
    local maxAge = pending.maxAge or Tune.PENDING_MAX_AGE
    if age > maxAge then return nil end
    if pending.sayText then return pending.sayText, pending.sayType or "SAY", age, maxAge end
    return pending.text, pending.chatType, age, maxAge
end

function Engine:DropPendingLine()
    if self.State.Pending then self:Debug("queued line dismissed") end
    self.State.Pending = nil
end

-- Sends the queued line. Call it ONLY from a hardware-event context: a /mono command
-- (source "slash") or a spell cast seen on UNIT_SPELLCAST_SENT (source "cast"). Returns true
-- if the line went out.
function Engine:FlushPendingSpeech(source)
    local pending = self.State.Pending
    if not pending then return false end

    local now = GetTime()
    local maxAge = pending.maxAge or Tune.PENDING_MAX_AGE
    if now - pending.queuedAt > maxAge then
        self.State.Pending = nil
        self:Debug("queued line dropped: older than " .. maxAge .. "s")
        if pending.kind == "reply" then self:Try("TalkLog", self.TalkLog, self, "reply dropped: no key press within " .. maxAge .. "s") end
        if type(pending.tag) == "string" and pending.tag:find("^dungeon:") then
            self:DungeonStat(pending.tag:sub(9), "dropped: no key press within " .. maxAge .. "s")
        end
        return false
    end
    if pending.attempts >= Tune.HARDWARE_RETRY_LIMIT then return false end
    -- /s needs a moment: keep the line for a later press rather than show it only locally
    if self:PublicSendWait() > 0 and pending.sayText then return false end
    local zoneNow = Clean(GetRealZoneText())
    if (pending.zone and zoneNow and pending.zone ~= zoneNow)
        or (pending.inCombat ~= nil and pending.inCombat ~= (UnitAffectingCombat("player") and true or false)) then
        self.State.Pending = nil
        self:Debug("queued line dropped: the moment has passed (zone or combat changed)")
        if type(pending.tag) == "string" and pending.tag:find("^dungeon:") then
            self:DungeonStat(pending.tag:sub(9), "dropped: combat started before your next key press")
        end
        return false
    end

    -- Strict Safe-Mode: an ability press never says a held line aloud; show it locally
    if MonologueDB.strictSafeMode and self.State.PressSource then
        self.State.Pending = nil
        self:Debug("speech route: Strict Safe-Mode -> held line shown locally")
        self:PrintLocalSpeech(pending.sayText or pending.text, pending.sayText and (pending.sayType or "SAY") or pending.chatType,
            pending.tongue)
        return true
    end

    -- Still locked down: keep waiting for a later action
    local blockKind, blockReason = self:GetChatBlock()
    if blockKind then
        self:Debug("flush (" .. tostring(source) .. ") skipped: " .. tostring(blockReason))
        return false
    end

    local hardware = (source == "cast") and "cast" or true
    if hardware == "cast" and MonologueDB.castSendBlocked then return false end

    pending.attempts = pending.attempts + 1
    -- A true key press may say the line aloud in its real /s form; the old cast-event path
    -- keeps the emote form
    local text, chatType = pending.text, pending.chatType
    if hardware == true and pending.sayText then
        text, chatType = pending.sayText, pending.sayType or "SAY"
    end
    local sent, problem = self:TrySend(text, chatType, hardware, pending.tongue)
    local clientBlocked = type(problem) == "string" and problem:find("^client blocked") ~= nil
    if not sent and chatType ~= pending.chatType and not clientBlocked then
        -- /s refused (but not blocked by the client): fall back to the emote form
        text, chatType = pending.text, pending.chatType
        sent, problem = self:TrySend(text, chatType, hardware)
    end
    if not sent then
        self:RecordSendProblem(problem)
        return false
    end

    self.State.Pending = nil
    self:ClearSendProblem()
    if type(pending.tag) == "string" and pending.tag:find("^dungeon:") then
        self:DungeonStat(pending.tag:sub(9), "said on your key press")
    end
    if pending.kind == "reply" then self:Try("TalkLog", self.TalkLog, self, "reply said on your key press") end
    if problem == "ratelimited" then return true end
    self:Debug("speech route: queued line said on your " .. ((source == "slash") and "ability press / click"
        or tostring(source)) .. " -> " .. chatType)
    if pending.topic then self:Try("SendBanterTopic", self.SendBanterTopic, self, pending.topic) end
    if pending.comm then self:Try("SendCommOnSay", self.SendCommOnSay, self, pending.comm) end
    PairEmote(pending.targetUnit, pending.emoteToken)
    return true
end

-- Speech from a background event: SendChatMessage is never called. Prints locally, or queues
-- one line for the next hardware action, per MonologueDB.backgroundSpeech.
function Engine:HandleBackgroundSpeech(text, chatType, targetUnit, emoteToken)
    if MonologueDB.backgroundSpeech == "QUEUE" then
        local outText = (chatType == "EMOTE") and text or Tune.OPEN_WORLD_EMOTE_FORMAT:format(text)
        local kind = self.State.SpeakKind
        self:Debug("speech route: background event -> waiting for your next ability press or click"
            .. (kind == "greeting" and (" (" .. Tune.GREETING_MAX_AGE .. "s)") or ""))
        self:QueueSpeech(TruncateChat(outText), "EMOTE", targetUnit, emoteToken,
            "background event, said on your next action",
            (chatType == "SAY" or chatType == "YELL") and TruncateChat(text) or nil, chatType, kind)
        return true, "queued"
    end

    self:Debug("speech route: background event -> local print (SendChatMessage not called)")
    self:PrintLocalSpeech(text, chatType)
    return true, "local"
end

-- isHardwareEvent = true marks speech triggered directly by a player action (a spell cast on
-- UNIT_SPELLCAST_SENT, the Battle Cry button, a minimap click, a /mono command). Only that
-- speech may call SendChatMessage (SAY, YELL or EMOTE). Group-channel speech (PARTY, RAID,
-- INSTANCE_CHAT) may also be sent. Everything else is background speech and is handled by
-- HandleBackgroundSpeech.
function Engine:Speak(text, chatType, targetUnit, categoryCooldown, emoteToken, isHardwareEvent)
    if type(text) ~= "string" or text == "" then return false, "empty" end
    chatType = chatType or "SAY"
    -- Never talk to yourself by name ("Stay with me, Fanci." with yourself targeted)
    if self:LineNamesMe(text, targetUnit) then
        self:Debug("speech skipped: the line would name you")
        return false, "names you"
    end

    local choosing = self.State.Choosing   -- only looking (engine/Choices.lua): nothing is spent or sent
    local catKey = categoryCooldown and (categoryCooldown.key or "default") or nil
    local allowed, reason = true, nil
    if not choosing then allowed, reason = self:CanSpeak(catKey) end
    if not allowed then
        self:Debug("speech skipped (" .. tostring(reason) .. (catKey and (", " .. catKey) or "") .. ")")
        return false, reason
    end

    -- A channel that can't be used: refused before any cooldown is spent
    if Tune.GROUP_CHANNELS[chatType] then
        if not IsInGroup() then return false, "nogroup" end
    elseif chatType ~= "SAY" and chatType ~= "YELL" and chatType ~= "EMOTE" then
        return false, "channel"
    end

    local template = text
    if not choosing then
        local now = GetTime()
        if catKey then
            self.Cooldowns.Categories[catKey] = now + (categoryCooldown.duration or 30)
        end

        -- Enforce Global Breath Lock
        self.Cooldowns.GlobalBreath = now + (MonologueDB.globalBreath or 45)
        self.State.LastSpeechTime = now

        -- Party members with Monologue skip this line for a while (echo suppression)
        self:Try("NoteSpokenLine", self.NoteSpokenLine, self, text)
    end

    -- Dialect Translation Pass (party lines respect channel stepdown).
    -- Runs BEFORE token replacement: the translator masks {tokens}, so zone and
    -- player names substituted afterwards are never run through accent rules
    -- (a Troll's th->d rule must not turn "Thrall" into "Drall").
    -- In your own tongue there's no accent to put on: the accent is how you sound in Common
    local tongue = chatType ~= "EMOTE" and self.State.SpeakTongue or nil
    -- A line picked from the window is said exactly as it was shown there
    local final = not choosing and self.State.FinalText or nil
    if not final and MonologueTranslator and MonologueTranslator.Translate and chatType ~= "EMOTE" and not tongue then
        -- Channel rules, the temperament shift and My Voice Dialect Strength all apply
        local intensity
        if MonologueTranslator.GetChannelIntensity then
            intensity = MonologueTranslator:GetChannelIntensity(chatType)
        else
            intensity = MonologueDB.translationIntensity or 2
            if chatType == "PARTY" and MonologueDB.channelStepdown then
                intensity = math.min(intensity, 1)
            end
        end
        local ok, translated = pcall(MonologueTranslator.Translate, MonologueTranslator, text, intensity)
        if ok and type(translated) == "string" then text = translated end
    end

    -- Process Dynamic RP Tokens
    if not final and MonologueRPBridge and MonologueRPBridge.ProcessTokens then
        local ok, processed = pcall(MonologueRPBridge.ProcessTokens, MonologueRPBridge, text, targetUnit)
        if ok and type(processed) == "string" then text = processed end
    end

    text = SanitizeLine(final or text)
    if text == "" then
        self:Debug("speech skipped: the line was empty after translation and tokens")
        return false, "empty"
    end
    if choosing then
        local state = self.State
        choosing.result = { text = text, template = template, chatType = chatType, unit = targetUnit,
            cooldown = categoryCooldown, emote = emoteToken, state = { SpeakTongue = state.SpeakTongue, CommOnSay = state.CommOnSay } }
        return false, "choosing"
    end

    -- Quiet party bubbles (engine/Bubbles.lua): what your character says on their own never
    -- reaches public chat. Buttons, keybinds and commands still speak aloud.
    if self:QuietLines() and (isHardwareEvent ~= true or self.State.PressSource) then
        return self:SpeakQuietly(text, chatType)
    end

    -- Strict Safe-Mode (General tab, /mono safemode): automated speech (ability presses and
    -- background events) only prints in your own chat. Explicit clicks and commands (Battle
    -- Cry, Greet, /mono cry) still speak, and typed chat is still translated.
    if MonologueDB.strictSafeMode and (not isHardwareEvent or self.State.PressSource) then
        self:Debug("speech route: Strict Safe-Mode -> local print, not sent")
        self:PrintLocalSpeech(text, chatType)
        return true, "local"
    end

    -- Restriction guardrail: an encounter-style restriction prints locally
    local blockKind, blockReason = self:GetChatBlock()
    -- An ability-press line in a boss fight, with "Boss fights" switched on in the menu, tries
    -- to send anyway (the client's own chat lockdown is still honoured below)
    if blockKind == "safemode" and self.State.PressAllowBoss and isHardwareEvent == true then
        self:Debug("speech route: boss fight allowed by the menu -> trying /s")
        blockKind = nil
    end
    if blockKind == "safemode" then
        self.State.SafeModeReason = blockReason
        self:Debug("speech route: Safe-Mode -> local print, not sent (" .. tostring(blockReason) .. ")")
        DEFAULT_CHAT_FRAME:AddMessage("|cff00ccff[Monologue Safe-Mode]:|r " .. TruncateChat(text))
        return true, "safemode"
    end

    -- Background speech never calls SendChatMessage. That includes group channels: only a
    -- hardware event (or a spell cast, until the client has refused one) may send.
    local isGroup = Tune.GROUP_CHANNELS[chatType] == true
    if isHardwareEvent == "cast" and MonologueDB.castSendBlocked then
        self:Debug("speech route: spell-cast chat is blocked on this client (/mono castchat retry to test again) -> background "
            .. tostring(MonologueDB.backgroundSpeech))
        isHardwareEvent = nil
    end
    if not isHardwareEvent then
        return self:HandleBackgroundSpeech(text, chatType, targetUnit, emoteToken)
    end

    -- From here on the speech is tied to a hardware event (or is a group channel)
    local outType, outText = chatType, TruncateChat(text)
    self:Debug("speech route: " .. (isGroup and "group channel" or "hardware event") .. " -> " .. outType)

    if blockKind == "lockdown" then
        -- Chat is locked right now: hold the line as an emote for a later hardware action
        if not isGroup then
            outType = "EMOTE"
            outText = TruncateChat(Tune.OPEN_WORLD_EMOTE_FORMAT:format(text))
        end
        self:RecordSendProblem(blockReason)
        self:QueueSpeech(outText, outType, targetUnit, emoteToken, blockReason)
        return true, "queued"
    end

    local sent, problem = self:TrySend(outText, outType, isHardwareEvent, tongue)
    if not sent and isHardwareEvent == "cast" and MonologueDB.castSendBlocked then
        -- The client just refused a cast-time send: no retry (it would be blocked again)
        return self:HandleBackgroundSpeech(text, chatType, targetUnit, emoteToken)
    end
    local clientBlocked = type(problem) == "string" and problem:find("^client blocked") ~= nil
    if not sent and isHardwareEvent and not clientBlocked and (outType == "SAY" or outType == "YELL") then
        -- The hardware-event SAY/YELL was refused: fall back to an emote right away
        self:Debug("hardware " .. outType .. " refused (" .. tostring(problem) .. "); falling back to EMOTE")
        outType = "EMOTE"
        outText = TruncateChat(Tune.OPEN_WORLD_EMOTE_FORMAT:format(text))
        sent, problem = self:TrySend(outText, outType, isHardwareEvent)
    end
    if not sent then
        -- Refused even so: keep the line for a later hardware action rather than lose it
        self:RecordSendProblem(problem)
        self:QueueSpeech(outText, outType, targetUnit, emoteToken, problem)
        self:Debug("speech route: send refused (" .. tostring(problem) .. ") -> queued for a later action")
        return true, "queued"
    end
    self:ClearSendProblem()
    if problem == "ratelimited" then return true, "local" end
    self:Debug("speech sent via " .. outType .. " (asked for " .. chatType .. "): " .. outText)
    local banterTopic = self.State.DungeonTalkTopic or self.State.BanterTopic
    self.State.DungeonTalkTopic = nil
    if banterTopic then self:Try("SendBanterTopic", self.SendBanterTopic, self, banterTopic) end
    if self.State.CommOnSay then self:Try("SendCommOnSay", self.SendCommOnSay, self, self.State.CommOnSay) end

    -- Cross-Faction Native Emote Pairing
    PairEmote(targetUnit, emoteToken)

    return true, "sent"
end

---------------------------------------------------------------------------
-- Trigger Processing Engine
---------------------------------------------------------------------------

function Engine:ProcessTrigger(tier, categoryKey, pool, chance, targetUnit, emoteToken, chatType, hardware)
    if type(pool) ~= "table" or #pool == 0 or not MonologueDB then return false end

    local effectiveChance = math.min(1, (chance or 1.0) * (MonologueDB.chattiness or 1.0) * self:MoodChattiness()
        * self:PlaceChattiness())
    if math.random() > effectiveChance then
        -- Logged at most once per 10s per category, so routine misses don't flood the log
        local misses = self.State.RollMissLog
        local now = GetTime()
        if now - (misses[categoryKey] or -math.huge) >= 10 then
            misses[categoryKey] = now
            self:Debug(string.format("%s: chance roll missed (%.0f%% = %.0f%% x chattiness %.2f)",
                tostring(categoryKey), effectiveChance * 100, (chance or 1) * 100, MonologueDB.chattiness or 1))
        end
        return false
    end

    -- Gate before drawing so suppressed procs never burn a line from the deck
    local canSpeak, skipReason = self:CanSpeak(categoryKey)
    if not canSpeak then
        self:Debug("speech skipped (" .. tostring(skipReason) .. ", " .. tostring(categoryKey) .. ")")
        return false
    end

    local line = self:GetShuffledLine(categoryKey, pool)
    if not line then return false end

    local cooldownDuration = Tune.TIER_COOLDOWNS[tier] or 60
    return self:Speak(line, chatType or "SAY", targetUnit, { key = categoryKey, duration = cooldownDuration },
        emoteToken, hardware)
end

-- hardware = true when the reaction comes straight from the player's own cast
function Engine:TriggerSpellReaction(reactionKey, targetUnit, hardware)
    local reactions = self.ActiveProfile.SpellReactions
    local pool = type(reactions) == "table" and reactions[reactionKey]
    if not pool then return false end
    return self:ProcessTrigger(Tune.REACTION_TIERS[reactionKey] or 2, "Spell_" .. reactionKey, pool,
        Tune.REACTION_CHANCE[reactionKey] or 0.1, targetUnit, nil, nil, hardware)
end

---------------------------------------------------------------------------
-- Nemesis Ledger Engine
---------------------------------------------------------------------------

-- Rivals are stored under the normalized name key with the display name (spaces kept) in
-- the entry:
--   MonologueCharDB.Rivals["carlnage"] = { name = "Carl Nage", guid, kills, deaths,
--                                          lastSeen, lastZone, pinned }

-- Removes ledger entries that cannot be real players: malformed rows and rows tagged with
-- a non-Player GUID. Names are NOT judged by spaces: WoW Forever names contain them.
-- Older entries saved without a GUID can't be classified and are kept. Returns the count
-- removed.
function Engine:PurgeNonPlayerRivals()
    local rivals = MonologueCharDB and MonologueCharDB.Rivals
    if type(rivals) ~= "table" then return 0 end

    local doomed = {}
    for key, rival in pairs(rivals) do
        if type(key) ~= "string" or key == "" or type(rival) ~= "table"
            or (rival.guid ~= nil and not IsPlayerGUID(rival.guid)) then
            doomed[#doomed + 1] = key
        end
    end
    for _, key in ipairs(doomed) do
        rivals[key] = nil
    end
    return #doomed
end

-- Converts older entries (keyed by the display name, no name field) to the normalized
-- key plus entry.name, merging entries that collapse to the same key. Returns how many
-- entries were rewritten.
function Engine:NormalizeRivalKeys()
    local rivals = MonologueCharDB and MonologueCharDB.Rivals
    if type(rivals) ~= "table" then return 0 end

    local changes = {}
    for key, rival in pairs(rivals) do
        local display = (type(rival.name) == "string" and rival.name ~= "") and rival.name or key
        display = StripRealm(display) or display
        local fixedKey = NormalizeNameKey(display)
        if fixedKey ~= "" and (fixedKey ~= key or rival.name ~= display) then
            changes[#changes + 1] = { key = key, rival = rival, display = display, fixedKey = fixedKey }
        end
    end

    for _, change in ipairs(changes) do
        local rival = change.rival
        rivals[change.key] = nil
        local existing = rivals[change.fixedKey]
        if existing then
            existing.kills = (existing.kills or 0) + (rival.kills or 0)
            existing.deaths = (existing.deaths or 0) + (rival.deaths or 0)
            if (rival.lastSeen or 0) > (existing.lastSeen or 0) then
                existing.lastSeen = rival.lastSeen
                existing.lastZone = rival.lastZone
            end
            existing.pinned = (existing.pinned or rival.pinned) and true or nil
            existing.guid = existing.guid or rival.guid
            existing.name = existing.name or change.display
        else
            rival.name = change.display
            rivals[change.fixedKey] = rival
        end
    end
    return #changes
end

-- Looks a rival up by name (display name, with or without realm, any case or spacing).
-- Returns rival, key.
function Engine:GetRival(name)
    local rivals = MonologueCharDB and MonologueCharDB.Rivals
    if not rivals or type(name) ~= "string" then return nil end
    local key = NormalizeNameKey(StripRealm(name) or name)
    return rivals[key], key
end

-- Records a clash with another PLAYER. The guid must be a Player GUID: creatures, pets,
-- vehicles and guards are ignored, so they can never enter the ledger or any rival tier.
-- trusted = true lets a caller whose source only ever concerns real players (the honor-gain
-- chat message) record a clash when no GUID is known; a GUID, when given, must always be a
-- Player GUID.
function Engine:RecordPvPInteraction(targetName, isKill, guid, trusted)
    if not MonologueCharDB or type(targetName) ~= "string" then return end
    if guid ~= nil then
        if not IsPlayerGUID(guid) then return end
    elseif not trusted then
        return
    end

    local displayName = StripRealm(targetName)
    if not displayName then return end
    local key = NormalizeNameKey(displayName)
    if key == "" then return end

    MonologueCharDB.Rivals = MonologueCharDB.Rivals or {}
    -- An older first-name-only entry for this player is upgraded rather than duplicated
    local rival = self:AdoptRival(displayName, guid) or { kills = 0, deaths = 0, lastSeen = 0, lastZone = "the wild" }
    rival.name = displayName
    rival.guid = guid or rival.guid

    if isKill then
        rival.kills = (rival.kills or 0) + 1
        self:Try("JournalAdd", self.JournalAdd, self, "PvPWin", { n = displayName, c = rival.kills })
    else
        rival.deaths = (rival.deaths or 0) + 1
        self:Try("MoodEvent", self.MoodEvent, self, "rival")
    end

    local zone = GetRealZoneText()
    if not zone or zone == "" then zone = "the wild" end

    rival.lastSeen = GetServerTime()
    rival.lastZone = zone

    MonologueCharDB.Rivals[key] = rival
    self:Try("RecordPvPEncounter", self.RecordPvPEncounter, self, displayName, guid, isKill, rival)
    self:RecordSkirmish(zone)
    self:PruneRivals(Tune.MAX_RIVALS)
    NotifyRosterChanged()
end

-- One world-PvP fight, kept for stories (MonologueCharDB.Journal.pvp, the last 10)
Tune.PVP_STORIES_MAX = 10
function Engine:RecordPvPEncounter(name, guid, won, rival)
    local j = self:GetJournal()
    if not j then return end
    j.pvp = type(j.pvp) == "table" and j.pvp or {}
    local now = GetTime()
    local entry = guid and self.State.Recent[guid] or nil
    -- How many of them: every enemy player in the fight in the last little while
    local foes = 0
    for _, other in pairs(self.State.Recent or {}) do
        if now - (other.time or 0) <= Tune.ENGAGEMENT_WINDOW * 2 then foes = foes + 1 end
    end
    local allies = {}
    if IsInGroup and IsInGroup() then
        for i = 1, 4 do
            local unit = "party" .. i
            if UnitExists(unit) and UnitIsPlayer(unit) then
                local ally = ShortName(Clean(UnitName(unit)))
                if ally and #allies < 3 then allies[#allies + 1] = ally end
            end
        end
    end
    local hp, maxHp = Clean(UnitHealth("player")), Clean(UnitHealthMax("player"))
    local zone = Clean(GetRealZoneText())
    local sub = entry and entry.sub or Clean(GetSubZoneText())
    local e = {
        t = time(), z = type(zone) == "string" and zone ~= "" and zone or "the wild",
        sub = type(sub) == "string" and sub ~= "" and sub or nil,
        foe = name, race = entry and entry.race, class = entry and entry.class,
        lvl = entry and entry.lvl, mylvl = Clean(UnitLevel("player")), won = won and true or false,
        hp = (won and type(hp) == "number" and type(maxHp) == "number" and maxHp > 0) and math.floor(hp / maxHp * 100) or 0,
        foes = math.max(1, foes), allies = allies,
        dur = entry and entry.first and math.floor(now - entry.first) or nil,
        k = rival and rival.kills or 0, d = rival and rival.deaths or 0,
    }
    e.revenge = won and e.d > 0 or nil
    j.pvp[#j.pvp + 1] = e
    while #j.pvp > Tune.PVP_STORIES_MAX do table.remove(j.pvp, 1) end
    if not won then self:JournalAdd("PvPLoss", { n = name }) end
    self:Debug("journal: PvP " .. (won and "win" or "loss") .. " vs " .. tostring(name) .. " (" .. tostring(e.class) .. ", "
        .. e.foes .. " of them, " .. e.hp .. "% health)")
end

-- Tier earned by a rival's kill/death record alone, or nil if the record doesn't reach
-- Rematch (the zone-based DejaVu tier and FirstClash are decided by GetRivalTier).
function Engine:GetRivalRecordTier(rival)
    if type(rival) ~= "table" then return nil end
    local kills, deaths = rival.kills or 0, rival.deaths or 0
    local total = kills + deaths
    if total >= Tune.NEMESIS_THRESHOLD then return "Nemesis"
    elseif kills >= Tune.DOMINANCE_KILLS then return "Dominance"
    elseif deaths > kills then return "Vendetta"
    elseif total > 1 then return "Rematch" end
    return nil
end

function Engine:GetRivalTier(targetName)
    local rival = self:GetRival(targetName)

    local recordTier = self:GetRivalRecordTier(rival)
    if recordTier then return recordTier end

    -- Unfamiliar foe on a battlefield we keep returning to
    if self:IsDejaVuZone(GetRealZoneText()) then return "DejaVu" end

    return "FirstClash"
end

-- targetName may be a stored key or any spelling of the player's name
function Engine:SetRivalPinned(targetName, pinned)
    local rival = self:GetRival(targetName)
    if not rival then return false end
    rival.pinned = pinned and true or nil
    NotifyRosterChanged()
    return true
end

function Engine:RemoveRival(targetName)
    local rival, key = self:GetRival(targetName)
    if not rival then return false end
    MonologueCharDB.Rivals[key] = nil
    NotifyRosterChanged()
    return true
end

-- Returns the stored key for a typed name, or nil
function Engine:FindRivalKey(name)
    local rival, key = self:GetRival(name)
    if rival then return key end
    return nil
end

---------------------------------------------------------------------------
-- PvP Engagement Tracking
-- Kill/death attribution without the combat log: an enemy player counts as
-- "engaged" while targeted during combat; their death or ours inside the
-- engagement window is credited to the ledger.
---------------------------------------------------------------------------

-- Kills are credited without the combat log (COMBAT_LOG_EVENT_UNFILTERED and PARTY_KILL
-- are restricted on this client). Every enemy player you fight is remembered for
-- Tune.ENGAGEMENT_WINDOW seconds in State.Recent as
--   [guid] = { fullName, key, guid, zone, time, alive }
-- (fullName keeps spaces and has the realm removed; key is the normalized lookup key).
-- A kill is credited, once per corpse, by whichever of these fires first:
--   a) a tracked enemy player on "target" or "mouseover" goes from alive to dead,
--   b) PLAYER_PVP_KILLS_CHANGED while a recently engaged enemy player is dead or targeted,
--   c) CHAT_MSG_COMBAT_HONOR_GAIN, which names the slain player before " dies".
-- Only real players qualify: UnitIsPlayer plus a "Player-" GUID.

local function IsDeadPlayerUnit(unit)
    if not UnitIsDeadOrGhost(unit) then return false end
    return not (UnitIsFeignDeath and UnitIsFeignDeath(unit))
end

-- PvP kill-tracking trace. Now part of the unified debug mode (/mono debug; /mono pvpdebug
-- remains as an alias that toggles the same switch).
function Engine:PvPTrace(message)
    self:Debug("pvp: " .. message)
end

-- Remembers an enemy player on a unit token ("target" or "mouseover") while you are in
-- combat. Returns the tracking entry (existing or new), or nil if the unit doesn't qualify.
function Engine:TrackHostile(unit)
    if not UnitExists(unit) or not UnitIsPlayer(unit) or not UnitCanAttack("player", unit)
        or not IsOpposingFaction(unit) then
        return nil
    end
    local guid = Clean(UnitGUID(unit))
    if not IsPlayerGUID(guid) then return nil end
    local name = UnitNameAndRealm(unit)
    if not name then return nil end

    local now = GetTime()
    local recent = self.State.Recent
    for knownGUID, known in pairs(recent) do
        if now - known.time > Tune.ENGAGEMENT_WINDOW then recent[knownGUID] = nil end
    end

    local entry = recent[guid]
    -- A corpse, or a fight you are not part of, never refreshes the engagement
    if IsDeadPlayerUnit(unit) then return entry end
    if not (UnitAffectingCombat("player") or UnitAffectingCombat(unit)) then return entry end

    if not entry then
        entry = { guid = guid, first = now }
        recent[guid] = entry
        self:PvPTrace("now tracking " .. name .. " (" .. unit .. ")")
        -- For the story later: who they are, and where this happened
        pcall(function()
            entry.race = Clean((UnitRace(unit)))
            local className, classFile = UnitClass(unit)
            entry.class, entry.className = Clean(classFile), Clean(className)
            entry.lvl = Clean(UnitLevel(unit))
            entry.sub = Clean(GetSubZoneText())
        end)
    end
    entry.fullName = name
    entry.key = NormalizeNameKey(name)
    entry.zone = GetRealZoneText()
    entry.time = now
    entry.alive = true
    return entry
end

-- Credits a kill for a tracked entry, once per corpse. Returns true if it was recorded.
function Engine:CreditKill(entry)
    if type(entry) ~= "table" or not IsPlayerGUID(entry.guid) then return false end

    local now = GetTime()
    if now - entry.time > Tune.ENGAGEMENT_WINDOW then
        self:PvPTrace("kill of " .. tostring(entry.fullName) .. " not credited: engagement older than " .. Tune.ENGAGEMENT_WINDOW .. "s")
        return false
    end

    local kills = self.State.RecentKills
    for killedGUID, killedAt in pairs(kills) do
        if now - killedAt > Tune.RECENT_KILL_WINDOW then kills[killedGUID] = nil end
    end
    if kills[entry.guid] then
        self:PvPTrace("kill of " .. tostring(entry.fullName) .. " already credited (duplicate ignored)")
        return false
    end

    kills[entry.guid] = now
    if entry.key then self.State.RecentKillNames[entry.key] = now end
    self.State.LastKillCredit = now
    entry.alive = false
    self:PvPTrace("KILL credited: " .. tostring(entry.fullName))

    local engaged = self.State.Engaged
    if engaged and engaged.guid == entry.guid then self.State.Engaged = nil end

    self:RecordPvPInteraction(entry.fullName, true, entry.guid)
    return true
end

-- Trigger (a): called when a tracked unit's health changes. A tracked enemy player seen
-- alive that is now dead is a kill.
function Engine:CheckUnitKill(unit)
    if not UnitExists(unit) or not UnitIsPlayer(unit) or not UnitCanAttack("player", unit)
        or not IsOpposingFaction(unit) then
        return
    end
    local guid = Clean(UnitGUID(unit))
    if not IsPlayerGUID(guid) then return end
    local entry = self.State.Recent[guid]
    if not entry then
        if IsDeadPlayerUnit(unit) then
            self:PvPTrace(unit .. " is a dead enemy player but was never tracked (not engaged in combat first)")
        end
        return
    end

    if IsDeadPlayerUnit(unit) then
        if entry.alive then
            self:PvPTrace(unit .. " " .. tostring(entry.fullName) .. " went from alive to dead")
            self:CreditKill(entry)
        else
            self:PvPTrace(unit .. " " .. tostring(entry.fullName) .. " is dead but was not seen alive since the last kill")
        end
    else
        entry.alive = true -- alive again (resurrected, or feigning) and ready to be credited later
    end
end

-- Health events on "target" and "mouseover": detect deaths, then keep engagements fresh
function Engine:HandleUnitHealth(unit)
    self:CheckUnitKill(unit)
    if unit == "target" then
        if UnitAffectingCombat("player") then self:MarkEngaged() end
    elseif unit == "mouseover" then
        self:TrackHostile("mouseover")
    end
end

-- The tracked entry for a unit token whose GUID is on record, or nil
local function RecentEntryForUnit(self, unit, requireDead)
    if not UnitExists(unit) or not UnitIsPlayer(unit) or not UnitCanAttack("player", unit)
        or not IsOpposingFaction(unit) then
        return nil
    end
    local guid = Clean(UnitGUID(unit))
    local entry = IsPlayerGUID(guid) and self.State.Recent[guid] or nil
    if entry and requireDead and not IsDeadPlayerUnit(unit) then return nil end
    return entry
end

-- Trigger (b): PLAYER_PVP_KILLS_CHANGED. Prefer a dead engaged player on target or
-- mouseover, then an engaged player you have targeted, then the most recently engaged one.
-- Ignored when a kill was just credited by another trigger.
function Engine:HandlePvPKillsChanged()
    local now = GetTime()
    if now - (self.State.LastKillCredit or 0) < 3 then
        self:PvPTrace("PLAYER_PVP_KILLS_CHANGED ignored: a kill was just credited")
        return
    end
    self:PvPTrace("PLAYER_PVP_KILLS_CHANGED fired")

    local entry = RecentEntryForUnit(self, "target", true) or RecentEntryForUnit(self, "mouseover", true)
        or RecentEntryForUnit(self, "target", false)

    if not entry then
        for _, candidate in pairs(self.State.Recent) do
            if now - candidate.time <= Tune.ENGAGEMENT_WINDOW and not self.State.RecentKills[candidate.guid]
                and (not entry or candidate.time > entry.time) then
                entry = candidate
            end
        end
    end
    if entry then
        self:CreditKill(entry)
    else
        self:PvPTrace("no recently engaged enemy player on record to credit")
    end
end

-- Trigger (c): CHAT_MSG_COMBAT_HONOR_GAIN, e.g. "Sota Stark dies, honorable kill Rank: ..."
-- Everything before " dies" is the slain player's full name (spaces kept).
function Engine:HandleHonorGain(message)
    message = Clean(message)
    if type(message) ~= "string" then return end

    local rawName = message:match("^(.-) dies")
    local slain = StripRealm(rawName)
    self:PvPTrace("honor message parsed, slain player: " .. tostring(slain))
    if not slain or slain == "" then return end

    local key = NormalizeNameKey(slain)
    local now = GetTime()
    for _, entry in pairs(self.State.Recent) do
        if entry.key == key and now - entry.time <= Tune.ENGAGEMENT_WINDOW then
            self:CreditKill(entry)
            return
        end
    end
    -- No engagement on record. Honor is only awarded for killing real enemy-faction players,
    -- so the message itself is proof: credit the kill from the name alone, taking the GUID
    -- from target or mouseover if one of them is that player.
    local killedNames = self.State.RecentKillNames
    for knownKey, killedAt in pairs(killedNames) do
        if now - killedAt > Tune.RECENT_KILL_WINDOW then killedNames[knownKey] = nil end
    end
    if killedNames[key] then
        self:PvPTrace("honor message for " .. slain .. " ignored: that kill was already credited")
        return
    end

    local guid
    for _, unit in ipairs({ "target", "mouseover" }) do
        if UnitExists(unit) and UnitIsPlayer(unit) then
            local unitName = UnitNameAndRealm(unit)
            local unitGUID = Clean(UnitGUID(unit))
            if unitName and NormalizeNameKey(unitName) == key and IsPlayerGUID(unitGUID) then
                guid = unitGUID
                break
            end
        end
    end
    if guid and self.State.RecentKills[guid] then
        self:PvPTrace("honor message for " .. slain .. " ignored: that kill was already credited")
        return
    end

    killedNames[key] = now
    if guid then self.State.RecentKills[guid] = now end
    self.State.LastKillCredit = now
    self:PvPTrace("KILL credited from honor message alone: " .. slain .. (guid and " (GUID found)" or " (no GUID)"))
    self:RecordPvPInteraction(slain, true, guid, true)
end

function Engine:MarkEngaged()
    -- Now fighting a creature, pet or guard: whatever happens next must not be credited
    -- to an earlier player foe as the killer of YOU, so drop that engagement.
    if UnitExists("target") and not UnitIsPlayer("target") and UnitCanAttack("player", "target") then
        self.State.Engaged = nil
        return
    end

    local entry = self:TrackHostile("target")
    if entry and entry.alive then
        self.State.Engaged = { name = entry.fullName, guid = entry.guid, time = entry.time }
    end
end

function Engine:HandlePlayerDeath()
    if MonologueCharDB then
        MonologueCharDB.companionOut = false
        self:Try("MoodEvent", self.MoodEvent, self, "death")
    end
    -- Remember what killed you (a creature) for the Revenge / AfterDeath situations
    local recent = self:GetRecent()
    recent.diedAt, recent.deathUsed = GetTime(), nil
    local killer
    if UnitExists("target") and UnitCanAttack("player", "target") then
        -- Killed by an enemy player: that's rival business, not a creature to settle up with
        if UnitIsPlayer("target") then killer = false else killer = Clean(UnitName("target")) end
    end
    if killer == false then
        recent.killer = nil
    else
        recent.killer = (type(killer) == "string" and killer ~= "") and killer or self.State.LastMobName
    end
    -- Dying in a dungeon is remembered for the way back in (and the next run)
    local dungeonKey = self:CurrentDungeon()
    if dungeonKey then
        local rec = self:DungeonRecord(dungeonKey)
        rec.runDeaths = (tonumber(rec.runDeaths) or 0) + 1
        if type(recent.killer) == "string" then rec.diedTo = recent.killer end
    end
    if killer ~= false and type(recent.killer) == "string" then self:JournalAdd("Death", { n = recent.killer }) end

    local engaged = self.State.Engaged
    self.State.Engaged = nil
    if not engaged or not IsPlayerGUID(engaged.guid) then return end
    if GetTime() - engaged.time > Tune.ENGAGEMENT_WINDOW then return end
    self:RecordPvPInteraction(engaged.name, false, engaged.guid)
end

---------------------------------------------------------------------------
-- Duels (MonologueCharDB.Duels)
-- Friendly bouts, kept strictly apart from open-world PvP Rivals. Each opponent has
--   Duels["carlnage"] = { name = "Carl Nage", wins, losses, lastZone, lastTime }
-- The opponent in progress is State.Duel = { name, key, since, active }: set when a duel
-- is requested or you challenge someone, confirmed on DUEL_INBOUNDS, cleared on
-- DUEL_FINISHED. The result comes from the system message
--   "<Winner> has defeated <Loser> in a duel"   (names may contain spaces)
-- which names both fighters, so it works even if the duel state was already cleared.
-- A win or loss then records the result and speaks a DuelWin / DuelLoss line.
---------------------------------------------------------------------------

function Engine:SetDuelOpponent(name, active)
    local display = type(name) == "string" and StripRealm(name) or nil
    if not display or display == "" then return end

    local key = NormalizeNameKey(display)
    local duel = self.State.Duel
    if not duel or duel.key ~= key then
        duel = { name = display, key = key }
        self.State.Duel = duel
    end
    duel.since = GetTime()
    if active then duel.active = true end
end

-- Called when you challenge a unit with StartDuel
function Engine:NoteDuelChallenge(unit)
    self.State.LastDuelActivity = GetTime()
    if type(unit) == "string" and UnitExists(unit) and UnitIsPlayer(unit) then
        self:SetDuelOpponent(UnitNameAndRealm(unit), false)
        self:Try("DuelStarting", self.DuelStarting, self, UnitNameAndRealm(unit), unit, "Challenge")
    end
end

-- StartDuel is only observed through a post-hook: the callback reads the unit and writes
-- addon-owned state (State.Duel). It never touches secure frames or Blizzard variables, and
-- any error in it is contained by pcall.
if type(StartDuel) == "function" then
    pcall(hooksecurefunc, "StartDuel", function(unit)
        Engine:Try("NoteDuelChallenge", Engine.NoteDuelChallenge, Engine, unit)
    end)
end

function Engine:HandleDuelEvent(event, ...)
    self.State.LastDuelActivity = GetTime()
    local who = Clean((...))
    self:Debug("duel event " .. tostring(event) .. (who and (" (" .. tostring(who) .. ")") or ""))
    if event == "DUEL_REQUESTED" then
        self:SetDuelOpponent(who, false)
        self:Try("DuelStarting", self.DuelStarting, self, who, nil, "Accept")
    elseif event == "DUEL_INBOUNDS" then
        if not self.State.Duel and UnitExists("target") and UnitIsPlayer("target") then
            self:SetDuelOpponent(UnitNameAndRealm("target"), true)
        elseif self.State.Duel then
            self.State.Duel.active = true
            self.State.Duel.since = GetTime()
        end
    elseif event == "DUEL_FINISHED" then
        self.State.Duel = nil
        -- A challenge or acceptance line not yet said belongs to a duel that never happened
        local pending = self.State.Pending
        if pending and pending.tag == "duelopen" then self.State.Pending = nil end
    end
end

function Engine:RemoveDuel(key)
    local duels = MonologueCharDB and MonologueCharDB.Duels
    if not duels or not key or not duels[key] then return false end
    duels[key] = nil
    NotifyRosterChanged()
    return true
end

function Engine:RecordDuel(opponentName, won)
    if not MonologueCharDB or type(opponentName) ~= "string" then return end
    local displayName = StripRealm(opponentName)
    if not displayName then return end
    local key = NormalizeNameKey(displayName)
    if key == "" then return end

    local duels = MonologueCharDB.Duels
    local duel = self:AdoptDuel(displayName) or { wins = 0, losses = 0 }
    duel.name = (#displayName >= #(duel.name or "")) and displayName or duel.name
    if won then
        duel.wins = (duel.wins or 0) + 1
    else
        duel.losses = (duel.losses or 0) + 1
    end

    local zone = GetRealZoneText()
    if not zone or zone == "" then zone = "the wild" end
    duel.lastZone = zone
    duel.lastTime = GetServerTime()
    duels[key] = duel

    -- Keep the list bounded: drop the opponent fought longest ago
    local count, oldestKey, oldestTime = 0, nil, nil
    for duelKey, entry in pairs(duels) do
        count = count + 1
        local at = type(entry) == "table" and entry.lastTime or 0
        if not oldestTime or at < oldestTime then oldestKey, oldestTime = duelKey, at end
    end
    if count > Tune.MAX_DUELS and oldestKey then duels[oldestKey] = nil end

    NotifyRosterChanged()
end

-- Speaks a DuelWin / DuelLoss line from the active profile, if one exists
function Engine:SpeakDuelLine(opponentName, won)
    local pool = self.ActiveProfile[won and "DuelWin" or "DuelLoss"]
    if not UsablePool(pool) then return end

    -- {target} names the opponent only if they are your current target
    local targetUnit
    if UnitExists("target") and UnitIsPlayer("target") then
        local targetName = UnitNameAndRealm("target")
        if targetName and NormalizeNameKey(targetName) == NormalizeNameKey(opponentName) then
            targetUnit = "target"
        end
    end
    self:ProcessTrigger(6, won and "Duel_Win" or "Duel_Loss", pool, Tune.DUEL_LINE_CHANCE, targetUnit)
end

-- Records the outcome of a duel you took part in; other people's duels are ignored
function Engine:HandleDuelResult(winnerRaw, loserRaw)
    local winner, loser = StripRealm(winnerRaw), StripRealm(loserRaw)
    if not winner or not loser then return end
    local myName = UnitNameAndRealm("player")
    if not myName then return end
    self:Debug("duel result parsed: winner '" .. winner .. "', loser '" .. loser .. "', me '" .. myName .. "'")

    local myKey = NormalizeNameKey(myName)
    local duelRecently = GetTime() - (self.State.LastDuelActivity or 0) < 60

    -- Exact name match. If the client only gave us a first name for ourselves, a
    -- "<first name> <last name>" in the message also counts, but only right after duel events.
    local function IsMe(name)
        if NormalizeNameKey(name) == myKey then return true end
        return duelRecently and not myName:find("%s") and name:find("%s") ~= nil
            and NormalizeNameKey(FirstWord(name) or name) == myKey
    end

    local opponent, won
    if IsMe(winner) then
        opponent, won = loser, true
    elseif IsMe(loser) then
        opponent, won = winner, false
    else
        self:Debug("duel result ignored: I am neither '" .. winner .. "' nor '" .. loser .. "'")
        return
    end

    local now = GetTime()
    local signature = (won and "w:" or "l:") .. NormalizeNameKey(opponent)
    if self.State.LastDuelSignature == signature and now - (self.State.LastDuelTime or 0) < Tune.DUEL_RESULT_DEDUPE then
        self:Debug("duel result ignored: duplicate of the one just recorded")
        return
    end
    self.State.LastDuelSignature, self.State.LastDuelTime = signature, now

    self.State.Duel = nil
    self:Debug("duel recorded: " .. (won and "WIN" or "LOSS") .. " vs " .. opponent)
    self:RecordDuel(opponent, won)
    self:DuelResultTalk(opponent, won)
end

-- CHAT_MSG_SYSTEM: "<Winner> has defeated <Loser> in a duel" (or "<Loser> has fled from
-- <Winner> in a duel"). The non-greedy captures keep names with spaces intact.
function Engine:HandleSystemMessage(message)
    message = Clean(message)
    if type(message) ~= "string" then return end
    if self:NoteDrunkMessage(message) then return end
    if not message:find(" in a duel", 1, true) then return end

    -- Remove colour codes and player links so only the names remain
    message = message:gsub("|H.-|h%[?(.-)%]?|h", "%1"):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
    self:Debug("duel system message: " .. message)

    local winner, loser = message:match("^(.-) has defeated (.-) in a duel")
    if not winner then
        loser, winner = message:match("^(.-) has fled from (.-) in a duel")
    end
    if winner and loser then
        self:HandleDuelResult(winner, loser)
    else
        self:Debug("duel message matched neither known pattern")
    end
end

---------------------------------------------------------------------------
-- Stored-name refresh
-- Entries saved while only a first name was available ("Tara") are upgraded to the full
-- name ("Tara Page") and re-keyed the next time that player is seen. An older entry is
-- matched to the player by GUID when it has one; otherwise a single-word stored name equal
-- to the first word of the full name (and, for friends, the same race when both are known).
-- Entries without a GUID can't be proven to be the same player, so that match is a best
-- guess; once matched, the GUID is stored and the match is exact from then on.
---------------------------------------------------------------------------

local function FindLegacyEntry(store, newKey, fullName, guid, race)
    if not fullName:find("%s") then return nil end
    local wantedFirst = NormalizeNameKey(FirstWord(fullName) or fullName)

    for oldKey, entry in pairs(store) do
        if oldKey ~= newKey and type(entry) == "table" then
            if guid and entry.guid == guid then return oldKey, entry end

            local stored = type(entry.name) == "string" and entry.name or tostring(oldKey)
            if entry.guid == nil and not stored:find("%s") and NormalizeNameKey(stored) == wantedFirst
                and (race == nil or entry.race == nil or entry.race == race) then
                return oldKey, entry
            end
        end
    end
    return nil
end

local function MoveEntry(store, oldKey, newKey, entry, fullName, label)
    Engine:Debug(tostring(label) .. " name upgrade: '" .. tostring(entry.name or oldKey) .. "' -> '" .. fullName
        .. "' (re-keyed " .. tostring(oldKey) .. " -> " .. tostring(newKey) .. ")")
    store[oldKey] = nil
    entry.name = fullName
    store[newKey] = entry
end

-- Returns the rival for fullName (upgrading an older entry for the same player), or nil.
-- Never creates an entry.
function Engine:AdoptRival(fullName, guid)
    local rivals = MonologueCharDB and MonologueCharDB.Rivals
    if not rivals or type(fullName) ~= "string" or fullName == "" then return nil end
    if guid ~= nil and not IsPlayerGUID(guid) then guid = nil end

    local key = NormalizeNameKey(fullName)
    local rival = rivals[key]
    if not rival then
        local oldKey, old = FindLegacyEntry(rivals, key, fullName, guid, nil)
        if old then
            MoveEntry(rivals, oldKey, key, old, fullName, "rival")
            rival = old
        end
    end
    if rival then
        if #fullName > #(rival.name or "") then
            Engine:Debug("rival name updated: '" .. tostring(rival.name) .. "' -> '" .. fullName .. "'")
            rival.name = fullName
        end
        if guid and not rival.guid then rival.guid = guid end
    end
    return rival, key
end

-- Returns the friend record and key for a player (upgrading an older entry), or nil
function Engine:AdoptFriend(fullName, realm, guid, race)
    local friends = MonologueCharDB and MonologueCharDB.Friends
    if not friends or next(friends) == nil or type(fullName) ~= "string" then return nil end

    local key = self:FriendKeyFor(fullName, realm)
    if not key then return nil end
    local record = friends[key]
    if not record then
        local plainKey = self:FriendKeyFor(fullName)
        if plainKey and friends[plainKey] then key, record = plainKey, friends[plainKey] end
    end
    if not record then
        local oldKey, old = FindLegacyEntry(friends, key, fullName, guid, race)
        if old then
            MoveEntry(friends, oldKey, key, old, fullName, "friend")
            old.realm = realm or old.realm
            record = old
        end
    end
    if record then
        if #fullName > #(record.name or "") then
            Engine:Debug("friend name updated: '" .. tostring(record.name) .. "' -> '" .. fullName .. "'")
            record.name = fullName
        end
        if guid and not record.guid then record.guid = guid end
        if type(race) == "string" and not record.race then record.race = race end
    end
    return record, key
end

-- Returns the duel record for an opponent (upgrading an older entry), or nil
function Engine:AdoptDuel(fullName)
    local duels = MonologueCharDB and MonologueCharDB.Duels
    if not duels or type(fullName) ~= "string" or fullName == "" then return nil end

    local key = NormalizeNameKey(fullName)
    local duel = duels[key]
    if not duel then
        local oldKey, old = FindLegacyEntry(duels, key, fullName, nil, nil)
        if old then
            MoveEntry(duels, oldKey, key, old, fullName, "duel")
            duel = old
        end
    end
    if duel and #fullName > #(duel.name or "") then
        Engine:Debug("duel name updated: '" .. tostring(duel.name) .. "' -> '" .. fullName .. "'")
        duel.name = fullName
    end
    return duel, key
end

-- Called when a unit is targeted or moused over: upgrades any stored entry for that player
function Engine:RefreshStoredNames(unit)
    local db = MonologueCharDB
    if not db or (next(db.Friends) == nil and next(db.Rivals) == nil and next(db.Duels) == nil) then return end
    if not UnitExists(unit) or not UnitIsPlayer(unit) or UnitIsUnit(unit, "player") then return end

    local fullName, realm = GetFullPlayerName(unit)
    if not fullName then return end
    local guid = Clean(UnitGUID(unit))
    if not IsPlayerGUID(guid) then guid = nil end
    local _, race = UnitRace(unit)

    if UnitCanAttack("player", unit) and IsOpposingFaction(unit) then
        self:AdoptRival(fullName, guid)
    end
    if UnitIsFriend("player", unit) then
        self:AdoptFriend(fullName, realm, guid, Clean(race))
    end
    if IsDuelOpponentUnit(unit) then
        self:AdoptDuel(fullName)
    end
    NotifyRosterChanged()
end

-- Greeting pool for a guildmate: a rank-specific pool from the guild pack, or one of the
-- pack's mottos (both "specific", third return true), falling back to the active
-- profile's GuildGreetings.Standard (third return false).
function Engine:GetGuildGreetingPool(unit)
    local profile = self.ActiveProfile
    -- No guild pack: still allow GuildGreetings.Standard (e.g. a My Voice guild greeting)
    local guild = type(profile.Guild) == "table" and profile.Guild or {}

    -- Your own guild greeting (My Voice tab) comes first, most of the time; with no guild
    -- pack, every time
    local cv = MonologueCharDB and MonologueCharDB.CustomVoice
    local own = type(cv) == "table" and type(cv.guildGreeting) == "string" and cv.guildGreeting ~= "" and cv.guildGreeting
    if own and (not (UsablePool(guild.mottos) or type(guild.rankGreetings) == "table")
        or math.random() < Tune.MY_GUILD_GREET_SHARE) then
        return "Guild_MyVoice", { own }, true
    end

    if UsablePool(guild.mottos) and math.random() < Tune.GUILD_MOTTO_CHANCE then
        return "Guild_Motto", guild.mottos, true
    end

    local _, _, rankIndex = GetGuildInfo(unit)
    rankIndex = Clean(rankIndex)
    if rankIndex ~= nil and type(guild.rankGreetings) == "table" and UsablePool(guild.rankGreetings[rankIndex]) then
        return "Guild_Rank" .. rankIndex, guild.rankGreetings[rankIndex], true
    end

    local standard = type(profile.GuildGreetings) == "table" and profile.GuildGreetings.Standard
    if UsablePool(standard) then
        return "Guild_Standard", standard, false
    end
    return nil
end

-- Greeting pool for a friendly player's race, from ActiveProfile.RaceGreetings keyed by
-- the target's raceFile (e.g. "NightElf"). A localized race name with spaces and
-- apostrophes removed is used if no raceFile is available.
function Engine:GetRaceGreetingPool(unit)
    local greetings = self.ActiveProfile.RaceGreetings
    if type(greetings) ~= "table" then return nil end

    local raceName, raceFile = UnitRace(unit)
    local raceKey = Clean(raceFile) or Clean(raceName)
    if type(raceKey) ~= "string" then return nil end
    raceKey = raceKey:gsub("[%s']", "")

    if UsablePool(greetings[raceKey]) then
        return "Race_" .. raceKey, greetings[raceKey]
    end
    local lowered = raceKey:lower()
    for key, pool in pairs(greetings) do
        if type(key) == "string" and key:lower() == lowered and UsablePool(pool) then
            return "Race_" .. key, pool
        end
    end
    return nil
end

-- Someone you don't know yet (situations/Strangers.lua): lines for anyone, for their race, and
-- for your own kin. The last step for a friendly player, so Greet always has something to say.
function Engine:StrangerGreetingPool(unit)
    local data = self.Data.StrangerGreetings
    if type(data) ~= "table" then return nil end
    local _, theirRace = UnitRace(unit)
    local _, ownRace = UnitRace("player")
    theirRace, ownRace = Clean(theirRace), Clean(ownRace)
    local kin = theirRace ~= nil and theirRace == ownRace
    local races = type(data.Races) == "table" and data.Races or {}
    local byRace = (not kin and theirRace) and races[theirRace] or nil
    local deckKey = "Greet_Stranger_" .. (kin and "Kin" or tostring(theirRace))
    return self:MixedPool(deckKey, { kin and data.Kin or nil, byRace, data.Any, n = 3 })
end

---------------------------------------------------------------------------
-- Marked Friends (per character, MonologueCharDB.Friends)
-- Keyed by the normalized player name (lower case, no spaces, hyphens or apostrophes;
-- the realm is appended for cross-realm players). Each entry is
--   { name = "Display-Name", race = raceFile, note = "free text", addedAt = serverTime }
---------------------------------------------------------------------------

local function FriendKey(name, realm)
    name, realm = Clean(name), Clean(realm)
    if type(name) ~= "string" or name == "" then return nil end
    if type(realm) == "string" and realm ~= "" then name = name .. realm end
    return NormalizeProfileKey(name)
end

-- Strips control characters and escape pipes, collapses whitespace and caps the length
local function CleanNote(note)
    if type(note) ~= "string" then return nil end
    note = note:gsub("[%c|]", ""):gsub("^%s+", ""):gsub("%s+$", ""):gsub("%s%s+", " ")
    if #note > Tune.MAX_NOTE_LENGTH then
        note = note:sub(1, Tune.MAX_NOTE_LENGTH):gsub("[\192-\255][\128-\191]*$", "")
    end
    if note == "" then return nil end
    return note
end

function Engine:FriendKeyFor(name, realm)
    return FriendKey(name, realm)
end

function Engine:CountFriends()
    local count = 0
    for _ in pairs(MonologueCharDB and MonologueCharDB.Friends or {}) do count = count + 1 end
    return count
end

-- Looks up the marked friend for a unit token. Returns record, key (or nil).
function Engine:GetFriendForUnit(unit)
    local friends = MonologueCharDB and MonologueCharDB.Friends
    if not friends or next(friends) == nil then return nil end

    local name, realm = UnitNameAndRealm(unit)
    if not name then return nil end

    local guid = Clean(UnitGUID(unit))
    if not IsPlayerGUID(guid) then guid = nil end
    local _, race = UnitRace(unit)

    -- Finds the friend by name, upgrading an older first-name-only entry on the way
    return self:AdoptFriend(name, realm, guid, Clean(race))
end

-- Finds a friend's key from typed text: a stored key, or a name (case, spaces and
-- punctuation ignored, with or without the realm).
function Engine:FindFriendKey(input)
    local friends = MonologueCharDB and MonologueCharDB.Friends
    if not friends or type(input) ~= "string" or input == "" then return nil end

    local wanted = NormalizeProfileKey(input)
    if friends[wanted] then return wanted end
    for key, record in pairs(friends) do
        if type(record) == "table" and type(record.name) == "string" then
            if NormalizeProfileKey(record.name) == wanted
                or NormalizeProfileKey(StripRealm(record.name) or record.name) == wanted then
                return key
            end
        end
    end
    return nil
end

-- Validates a unit for marking and returns name, realm, raceFile, or nil, reason
function Engine:UnitFriendInfo(unit)
    if not unit or not UnitExists(unit) or not UnitIsPlayer(unit) then
        return nil, "Target a friendly player first."
    end
    if UnitIsUnit(unit, "player") then
        return nil, "You can't mark yourself as a friend."
    end
    if not UnitIsFriend("player", unit) then
        return nil, "Only friendly players can be marked as friends."
    end
    local name, realm = UnitNameAndRealm(unit)
    if not name then
        return nil, "That player's name isn't available right now."
    end
    local _, raceFile = UnitRace(unit)
    local guid = Clean(UnitGUID(unit))
    if not IsPlayerGUID(guid) then guid = nil end
    return name, realm, Clean(raceFile), guid
end

-- Adds a friend, or updates an existing one (a nil note keeps the current note). guid is
-- optional but lets later name upgrades match this friend exactly.
-- Returns "added" | "updated" | "full", record, key.
function Engine:AddFriend(name, realm, raceFile, note, guid)
    if not MonologueCharDB then return nil end
    local key = FriendKey(name, realm)
    if not key then return nil end

    local friends = MonologueCharDB.Friends
    note = CleanNote(note)

    -- An older first-name-only entry for this player becomes the full-name entry
    local record, adoptedKey = self:AdoptFriend(Clean(name), realm, guid, raceFile)
    if record then
        key = adoptedKey or key
        if note then record.note = note end
        if type(raceFile) == "string" then record.race = raceFile end
        if guid then record.guid = guid end
        NotifyRosterChanged()
        return "updated", record, key
    end

    if self:CountFriends() >= Tune.MAX_FRIENDS then return "full" end

    -- name keeps its spaces ("Carl Nage") with any realm removed; the realm is stored apart
    local cleanName = Clean(name)
    local displayName = StripRealm(cleanName) or cleanName
    local realmName = Clean(realm)
    record = {
        name = displayName,
        realm = (type(realmName) == "string" and realmName ~= "") and realmName or nil,
        race = type(raceFile) == "string" and raceFile or nil,
        guid = guid,
        note = note or "",
        addedAt = GetServerTime(),
    }
    friends[key] = record
    NotifyRosterChanged()
    return "added", record, key
end

function Engine:RemoveFriend(key)
    local friends = MonologueCharDB and MonologueCharDB.Friends
    if not friends or not key or not friends[key] then return nil end
    local record = friends[key]
    friends[key] = nil
    NotifyRosterChanged()
    return record
end

-- Sets (or, with nil/empty text, clears) a friend's note
function Engine:SetFriendNote(key, note)
    local friends = MonologueCharDB and MonologueCharDB.Friends
    local record = friends and key and friends[key]
    if not record then return false end
    record.note = CleanNote(note) or ""
    NotifyRosterChanged()
    return true
end

-- Greeting pool for a marked friend, most specific first:
--   1. FriendGreetings[<key matching the friend's note>] (case, spaces, punctuation ignored),
--   2. FriendGreetings[<the friend's raceFile>], e.g. FriendGreetings.NightElf,
--   3. FriendGreetings.Default.
function Engine:GetFriendGreetingPool(unit, friend)
    local greetings = self.ActiveProfile.FriendGreetings
    if type(greetings) ~= "table" then return nil end

    local note = type(friend.note) == "string" and NormalizeProfileKey(friend.note) or ""
    if note ~= "" then
        local keys = {}
        for key, pool in pairs(greetings) do
            if type(key) == "string" and key ~= "Default" and UsablePool(pool) then keys[#keys + 1] = key end
        end
        table.sort(keys)
        for _, key in ipairs(keys) do
            if NormalizeProfileKey(key) == note then
                return "Friend_Note_" .. key, greetings[key]
            end
        end
    end

    local _, liveRace = UnitRace(unit)
    local raceKey = Clean(liveRace) or friend.race
    if type(raceKey) == "string" and raceKey ~= "" then
        raceKey = raceKey:gsub("[%s']", "")
        if UsablePool(greetings[raceKey]) then
            return "Friend_" .. raceKey, greetings[raceKey]
        end
        local lowered = raceKey:lower()
        for key, pool in pairs(greetings) do
            if type(key) == "string" and key ~= "Default" and key:lower() == lowered and UsablePool(pool) then
                return "Friend_" .. key, pool
            end
        end
    end

    if UsablePool(greetings.Default) then
        return "Friend_Default", greetings.Default
    end
    return nil
end

-- Greets a friendly player when you target them, out of combat. Priority:
--   1. a marked friend's greeting (/mono friend), from ActiveProfile.FriendGreetings,
--   2. a guild-rank greeting or motto from the active guild pack (guildmates only),
--   3. a RaceGreetings line for the target's race,
--   4. the profile's GuildGreetings.Standard fallback (guildmates with a guild pack).
-- The usual speech rules apply (global breath lock, category cooldown, chattiness), and
-- each player is greeted at most once per Tune.GUILD_GREET_COOLDOWN seconds.
function Engine:HandleFriendlyTarget()
    if not UnitExists("target") or not UnitIsPlayer("target") then return end
    if UnitIsUnit("target", "player") or UnitIsDeadOrGhost("target") then return end
    if not UnitIsFriend("player", "target") or UnitAffectingCombat("player") then return end

    local who = Clean(UnitGUID("target")) or UnitNameAndRealm("target")
    if not who then return end

    local now = GetTime()
    local greeted = self.State.GreetedAt
    for key, at in pairs(greeted) do
        if now - at > Tune.GUILD_GREET_COOLDOWN then greeted[key] = nil end
    end
    if greeted[who] then return end
    if self:GreetBlocked("target") then return end

    local categoryKey, pool, chance = self:PickGreeting("target")
    if not pool then return end

    local tongue = self:TongueFor("greet", "target")
    if tongue and math.random() < Tune.TONGUE_GREET_OWN then
        local kinPool, kinKey = self:TonguePool("Greet")
        if kinPool then categoryKey, pool = kinKey, kinPool end
    end
    local targetName = ShortName(UnitName("target"))
    self.State.SpeakKind = "greeting"
    self.State.OathMoment = "Greet"
    self.State.CommOnSay = self:CommFor("G", targetName, "target")
    self.State.SpeakTongue = tongue
    local okTrigger, spoke = self:Try("ProcessTrigger", self.ProcessTrigger, self, 5, categoryKey, pool, chance, "target")
    self.State.SpeakTongue = nil
    self.State.SpeakKind = nil
    self.State.OathMoment = nil
    self.State.CommOnSay = nil
    spoke = okTrigger and spoke
    if spoke then
        greeted[who] = now
        self:NoteGreeted(targetName)
    end
end

-- Chooses the greeting pool for a friendly player, most specific first. Returns
-- categoryKey, pool, chance (or nil).
function Engine:PickGreeting(unit)
    local categoryKey, pool, chance
    local fallbackKey, fallbackPool
    -- A buddy (your character sheet) gets their own hello
    local buddyKey, buddyPool = self:BuddyPool(Clean(UnitName(unit)), "Greet")
    if buddyPool then return buddyKey, buddyPool, Tune.FRIEND_GREET_CHANCE end
    -- Mid-fight (the Greet button): a quick nod, nothing more
    if UnitAffectingCombat("player") and UsablePool(self.Data.GreetFight) then
        return "Greet_Fight", self.Data.GreetFight, Tune.FRIEND_GREET_CHANCE
    end

    local friend = self:GetFriendForUnit(unit)
    if friend then
        local key, friendPool = self:GetFriendGreetingPool(unit, friend)
        if friendPool then
            categoryKey, pool, chance = key, friendPool, Tune.FRIEND_GREET_CHANCE
        end
    end

    -- Guildmates: your own guild greeting (My Voice), a rank greeting or a guild motto. These
    -- work with or without a guild pack, and beat race and stance greetings; only a marked
    -- friend's greeting comes first.
    local guildSpecific = false
    if not pool and IsInGuild() then
        local myGuild = Clean(GetGuildInfo("player"))
        local theirGuild = Clean(GetGuildInfo(unit))
        if myGuild and myGuild == theirGuild then
            local key, guildPool, specific = self:GetGuildGreetingPool(unit)
            if guildPool and specific then
                categoryKey, pool, chance = key, guildPool,
                    (key == "Guild_MyVoice") and Tune.FRIEND_GREET_CHANCE or Tune.GUILD_GREET_CHANCE
                guildSpecific = true
            elseif guildPool then
                fallbackKey, fallbackPool = key, guildPool
            end
        end
    end

    -- How long it's been, where you are, the time of day: for a friend or guildmate now and
    -- then the time apart; for anyone else a greeting about the moment
    local personal = friend ~= nil or guildSpecific or fallbackPool ~= nil
    local share = personal and Tune.GREET_MEMORY_SHARE or Tune.GREET_CONTEXT_SHARE
    if not (categoryKey and categoryKey:find("^Friend_Note_")) and categoryKey ~= "Guild_MyVoice"
        and math.random() < share then
        local momentKey, momentPool = self:GreetContextPool(unit, personal)
        if momentPool then return momentKey, momentPool, chance or Tune.RACE_GREET_CHANCE end
    end

    -- A dedicated friend note (Duo, TaraPage, ...) or a guildmate greeting wins; otherwise a
    -- cross-race stance for the target's race beats the friend's race/Default greeting and
    -- the race pools
    if not guildSpecific and not (pool and categoryKey and categoryKey:find("^Friend_Note_")) then
        local stanceKey, stancePool = self:GetStanceGreetingPool(unit)
        if stancePool then
            categoryKey, pool, chance = stanceKey, stancePool, Tune.FRIEND_GREET_CHANCE
        end
    end

    if not pool then
        local key, racePool = self:GetRaceGreetingPool(unit)
        if racePool then
            categoryKey, pool, chance = key, racePool, Tune.RACE_GREET_CHANCE
        end
    end

    if not pool and fallbackPool then
        categoryKey, pool, chance = fallbackKey, fallbackPool, Tune.GUILD_GREET_CHANCE
    end

    -- A marked friend you've duelled: now and then the greeting is about the duel score
    if friend then
        local duel = self:GetDuelRecord(GetFullPlayerName(unit) or friend.name)
        local duelPool, duelDeck = self:GetDuelBanterPool(duel)
        if duelPool and math.random() < Tune.DUEL_BANTER_SHARE then
            return duelDeck, duelPool, chance or Tune.FRIEND_GREET_CHANCE
        end
    end

    -- A character sheet's own greetings lead half the time (never over a friend note or your
    -- own guild greeting)
    local sheet = type(self.ActiveProfile.ProfileLines) == "table" and self.ActiveProfile.ProfileLines.Greet or nil
    if UsablePool(sheet) then
        if not pool then return "Profile_Greet", sheet, Tune.RACE_GREET_CHANCE end
        if not categoryKey:find("^Friend_Note_") and categoryKey ~= "Guild_MyVoice" and math.random() < Tune.PROFILE_GREET_SHARE then
            return "Profile_Greet", sheet, chance
        end
    end
    -- Someone you don't know yet: a plain hello, after your sheet's own greetings (situations/Strangers.lua)
    if not pool then
        local key, strangerPool = self:StrangerGreetingPool(unit)
        if strangerPool then categoryKey, pool, chance = key, strangerPool, Tune.RACE_GREET_CHANCE end
    end
    -- Your mood now and then (never over a dedicated friend note or your own guild greeting)
    if pool and not categoryKey:find("^Friend_Note_") and categoryKey ~= "Guild_MyVoice" then
        local moodKey, moodPool = self:MoodPool("Greet")
        if moodPool then return moodKey, moodPool, chance end
    end
    -- Now and then a clan or allegiance greeting instead (never over a dedicated friend note)
    if pool and not categoryKey:find("^Friend_Note_") and categoryKey ~= "Guild_MyVoice"
        and math.random() < Tune.IDENTITY_GREET_SHARE then
        local idKey, idPool = self:PickIdentityPool("Greet")
        if idPool then categoryKey, pool = idKey, idPool end
    end
    return categoryKey, pool, chance
end

-- In character / out of character (keybind, /mono ic, /mono ooc). Out of character: typed chat
-- is not translated and automatic lines stay quiet; Greet and Battle Cry still work.
function Engine:SetInCharacter(inCharacter)
    if not MonologueDB then return end
    MonologueDB.outOfCharacter = not inCharacter
    if not inCharacter then self.State.Pending = nil end
    Print(inCharacter and "|cff00ff00In character.|r Translation and lines are on."
        or "|cffaaaaaaOut of character.|r No translation, no automatic lines (Greet and Battle Cry still work).")
    if MonologueUI and MonologueUI.UpdateMinimapState then pcall(MonologueUI.UpdateMinimapState, MonologueUI) end
end

function Engine:ToggleInCharacter()
    if not MonologueDB then return end
    self:SetInCharacter(MonologueDB.outOfCharacter == true)
end

-- Words Never Translated (account-wide, My Voice tab and /mono keep)
Tune.KEEP_MAX_WORDS, Tune.KEEP_MAX_BYTES = 50, 40
function Engine:AddKeepWord(word)
    if not MonologueDB then return false end
    word = type(word) == "string" and strtrim((word:gsub("[%c|]", " "))) or ""
    if word == "" or not word:find("%w") then return false, "Type a word or name first." end
    if #word > Tune.KEEP_MAX_BYTES then return false, "That is too long (" .. Tune.KEEP_MAX_BYTES .. " letters at most)." end
    if type(MonologueDB.keepWords) ~= "table" then MonologueDB.keepWords = {} end
    local list = MonologueDB.keepWords
    for _, existing in ipairs(list) do
        if type(existing) == "string" and existing:lower() == word:lower() then return false, "Already on the list." end
    end
    if #list >= Tune.KEEP_MAX_WORDS then return false, "The list is full (" .. Tune.KEEP_MAX_WORDS .. ")." end
    list[#list + 1] = word
    if MonologueUI and MonologueUI.OnVoiceChanged then pcall(MonologueUI.OnVoiceChanged, MonologueUI) end
    return true
end

function Engine:RemoveKeepWord(word)
    local list = MonologueDB and MonologueDB.keepWords
    if type(list) ~= "table" or type(word) ~= "string" then return false end
    for i, existing in ipairs(list) do
        if type(existing) == "string" and existing:lower() == word:lower() then
            table.remove(list, i)
            if MonologueUI and MonologueUI.OnVoiceChanged then pcall(MonologueUI.OnVoiceChanged, MonologueUI) end
            return true
        end
    end
    return false
end

-- Greet button, keybind and /mono greet (all real key presses or clicks). Says a waiting
-- greeting now, or greets your friendly player target on demand (no chance roll; the
-- 10-minute per-player greeting cooldown still applies).
function Engine:GreetNow()
    if not MonologueDB or not MonologueCharDB then return false end
    -- Any waiting line goes first: a greeting, an emote reply, or a duel/PvP reaction
    if self:HasPendingLine() then
        return self:FlushPendingSpeech("slash")
    end
    -- A boss (targeted, or in its scene) or one of the world's leaders
    if not (UnitExists("target") and UnitIsPlayer("target")) then
        local fig = self:FigureAt()
        if fig then return self:AddressFigure("Greet", true, fig) end
    end
    if not UnitExists("target") or not UnitIsPlayer("target") or UnitIsUnit("target", "player")
        or not UnitIsFriend("player", "target") then
        Print("Target a friendly player, an NPC, a boss or a leader to greet them.")
        return false
    end
    local who = Clean(UnitGUID("target")) or UnitNameAndRealm("target")
    local name = GetFullPlayerName("target") or "them"
    local greeted = self.State.GreetedAt
    if who and greeted[who] and GetTime() - greeted[who] < Tune.GUILD_GREET_COOLDOWN then
        -- Already said hello: a word of small talk instead of a second hello
        if self:ChatFriend(true) then return true end
        Print("You greeted " .. name .. " a moment ago.")
        return false
    end
    local categoryKey, pool = self:PickGreeting("target")
    if not pool then
        Print("No greeting lines fit " .. name .. " (add a friend note, a stance or race greetings).")
        return false
    end
    -- Your own race: often in your tongue, now and then a kin greeting
    local tongue = self:TongueFor("greet", "target")
    if tongue and math.random() < Tune.TONGUE_GREET_OWN then
        local kinPool, kinKey = self:TonguePool("Greet")
        if kinPool then categoryKey, pool = kinKey, kinPool end
    end
    local line = self:GetShuffledLine(categoryKey, pool)
    if not line then return false end
    -- A deliberate greeting: don't make the player wait out the automatic breath lock
    self.Cooldowns.GlobalBreath = 0
    self.State.OathMoment = "Greet"
    self.State.ExplicitLine = true
    local targetName = ShortName(UnitName("target"))
    self.State.CommOnSay = self:CommFor("G", targetName, "target")
    self.State.SpeakTongue = tongue
    local okSpeak, ok = self:Try("Speak", self.Speak, self, line, "SAY", "target", { key = "Greet_Manual", duration = 2 }, nil, true)
    self.State.SpeakTongue = nil
    self.State.CommOnSay = nil
    self.State.OathMoment = nil
    self.State.ExplicitLine = nil
    ok = okSpeak and ok
    if ok and who then greeted[who] = GetTime() end
    if ok then self:NoteGreeted(targetName) end
    return ok
end

---------------------------------------------------------------------------
-- Emote replies: someone waves, bows, cheers, ... at you, and your character answers.
-- The emote arrives as a chat event (not a key press), so the reply waits like a greeting:
-- said on your next ability press or Greet click, dropped after Tune.GREETING_MAX_AGE seconds.
-- Lines: ActiveProfile.EmoteReplies[<kind>] (race pack or profile), else the defaults below.
-- Tokens: {target} is the player who emoted at you.
---------------------------------------------------------------------------

Tune.EMOTE_REPLY_CHANCE = 0.75     -- scaled by chattiness
Tune.EMOTE_REPLY_COOLDOWN = 180    -- seconds before replying to the same player again

-- Phrases from the English emote text aimed at you -> reply kind
Tune.EMOTE_REPLY_PATTERNS = {
    { kind = "Wave", phrases = { "waves at you", "waves to you", "greets you", "hails you",
                                  "says hello to you", "welcomes you" } },
    { kind = "Bow", phrases = { "bows before you", "bows to you", "kneels before you", "curtsies before you" } },
    { kind = "Cheer", phrases = { "cheers at you", "cheers for you", "applauds you", "claps for you" } },
    { kind = "Salute", phrases = { "salutes you" } },
    { kind = "Thank", phrases = { "thanks you" } },
    { kind = "Hug", phrases = { "hugs you" } },
    { kind = "Toast", phrases = { "toast to you", "toasts you", "raises a drink to you" } },
    { kind = "Laugh", phrases = { "laughs at you" } },
    { kind = "Challenge", phrases = { "flexes at you", "roars at you", "challenges you" } },
    { kind = "Rude", phrases = { "rude gesture at you", "spits on you", "insults you", "taunts you",
                                  "threatens you", "points at you and laughs" } },
}

Tune.EMOTE_REPLY_DEFAULTS = {
    Wave = { "Hail, {target}!", "{target}! Well met!", "Ho there, {target}!", "And good day to you, {target}!" },
    Bow = { "Rise, {target}. No need for that.", "Ha! A bow, {target}? I'm flattered.", "And to you, {target}." },
    Cheer = { "Ha! Aye, {target}!", "That's the spirit, {target}!", "Huzzah, {target}!" },
    Salute = { "And a salute to you, {target}!", "At ease, {target}.", "Honored, {target}." },
    Thank = { "Think nothing of it, {target}.", "Anytime, {target}!", "My pleasure, {target}." },
    Hug = { "Ha! Easy on the ribs, {target}!", "Good to see you too, {target}!", "Alright, alright, {target}. I missed you too." },
    Toast = { "To your health, {target}!", "Cheers, {target}!", "Bottoms up, {target}!" },
    Laugh = { "Something funny, {target}?", "Laugh it up, {target}.", "Glad I amuse you, {target}." },
    Challenge = { "Is that a challenge, {target}?", "Careful, {target}. I bite back.", "Ha! You'll need more than that, {target}." },
    Rude = { "Watch yourself, {target}.", "Mind your manners, {target}.", "Say that to my face, {target}." },
}

function Engine:HandleTextEmote(text, sender, guid)
    text, sender, guid = Clean(text), Clean(sender), Clean(guid)
    if type(text) ~= "string" or type(sender) ~= "string" then return end
    if not MonologueDB.emoteReplies then return end
    if guid and not IsPlayerGUID(guid) then return end
    if UnitAffectingCombat("player") then return end

    local name = StripRealm(sender)
    if not name or name == "" or name == Clean(UnitName("player")) then return end

    local lowered = text:lower()
    local kind
    for _, entry in ipairs(Tune.EMOTE_REPLY_PATTERNS) do
        for _, phrase in ipairs(entry.phrases) do
            if lowered:find(phrase, 1, true) then kind = entry.kind break end
        end
        if kind then break end
    end
    if not kind then return end

    local who = guid or NormalizeNameKey(name)
    local now = GetTime()
    local replied = self.State.EmoteRepliedAt
    for key, at in pairs(replied) do
        if now - at > Tune.EMOTE_REPLY_COOLDOWN then replied[key] = nil end
    end
    if replied[who] and now - replied[who] < Tune.EMOTE_REPLY_COOLDOWN then
        self:Debug("emote reply skipped: answered " .. name .. " a moment ago")
        return
    end

    local replies = self.ActiveProfile.EmoteReplies
    local pool = type(replies) == "table" and UsablePool(replies[kind]) and replies[kind] or Tune.EMOTE_REPLY_DEFAULTS[kind]
    self:Debug("emote at you: " .. name .. " (" .. kind .. ")")

    self.State.SpeakKind = "greeting"
    self.State.TokenTargetName = name
    local spoke = self:ProcessTrigger(5, "EmoteReply_" .. kind, pool, Tune.EMOTE_REPLY_CHANCE, nil)
    self.State.SpeakKind = nil
    self.State.TokenTargetName = nil
    if spoke then
        replied[who] = now
        -- Counts as greeting them: targeting them right after won't add a second hello
        if guid then self.State.GreetedAt[guid] = now end
    end
end

-- Battle cry: a manual, player-triggered line (/mono cry or the HUD button). Because it
-- runs from a slash command or a button click it is a hardware event, so it may use
-- SAY/YELL directly in the open world instead of the automated EMOTE reroute.
-- Draws from ActiveProfile.BattleCry, else SpellReactions.Tier1_MajorCD. It deliberately
-- skips the cooldowns, stealth and AFK gates that govern automatic speech, but still
-- translates the line, resolves tokens, honours encounter safe-mode (printed locally),
-- throttles repeats, and starts the global breath lock so automatic lines don't pile on.
function Engine:BattleCry(channelOverride)
    if not MonologueDB or not MonologueCharDB then return false, "not ready" end

    local now = GetTime()
    if now - (self.State.LastCryTime or 0) < Tune.CRY_THROTTLE then return false, "throttled" end

    local profile = self.ActiveProfile
    local poolKey, pool = "BattleCry", profile.BattleCry
    if not UsablePool(pool) then
        local reactions = type(profile.SpellReactions) == "table" and profile.SpellReactions or nil
        poolKey, pool = "BattleCry_Tier1", reactions and reactions.Tier1_MajorCD
    end
    -- Now and then a cry from your race and class together, unless a character sheet speaks
    local callingCry = not profile.ProfileLines and self:CallingPool("BattleCry")
    if callingCry and (not UsablePool(pool) or math.random() < Tune.CALLING_CRY_SHARE) then
        poolKey, pool = "BattleCry_Calling", callingCry
    end
    if not UsablePool(pool) then
        Print("No battle cry lines available: add a BattleCry pool or Tier1_MajorCD lines.")
        return false, "no lines"
    end

    local chatType = channelOverride or MonologueDB.battleCryChannel
    if chatType ~= "SAY" and chatType ~= "YELL" then chatType = "YELL" end

    local text = self:GetShuffledLine(poolKey, pool)
    if not text then return false, "no lines" end
    local tongue = self:TongueFor("cry")

    if MonologueTranslator and MonologueTranslator.Translate and not tongue then
        local intensity = MonologueTranslator.GetChannelIntensity
            and MonologueTranslator:GetChannelIntensity(chatType) or (MonologueDB.translationIntensity or 0)
        self.State.OathMoment = "Cry"
        local ok, translated = pcall(MonologueTranslator.Translate, MonologueTranslator, text, intensity)
        self.State.OathMoment = nil
        if ok and type(translated) == "string" then text = translated end
    end

    if MonologueRPBridge and MonologueRPBridge.ProcessTokens then
        local targetUnit = UnitExists("target") and UnitCanAttack("player", "target") and "target" or nil
        local ok, processed = pcall(MonologueRPBridge.ProcessTokens, MonologueRPBridge, text, targetUnit)
        if ok and type(processed) == "string" then text = processed end
    end

    text = SanitizeLine(text)
    if text == "" then return false, "empty" end

    self.State.LastCryTime = now
    self.Cooldowns.GlobalBreath = math.max(self.Cooldowns.GlobalBreath, now + (MonologueDB.globalBreath or 45))
    self.State.LastSpeechTime = now

    if self:GetChatBlock() == "safemode" then
        DEFAULT_CHAT_FRAME:AddMessage("|cff00ccff[Monologue Safe-Mode]:|r " .. TruncateChat(text))
        return true, "safemode"
    end

    -- Manual cries are hardware events, so they are attempted even during a chat lockdown
    local sent, problem = self:TrySend(TruncateChat(text), chatType, true, tongue)
    if not sent then
        Print("The client refused the battle cry (" .. tostring(problem) .. ").")
        return false, "send failed"
    end
    return true
end

---------------------------------------------------------------------------
-- Situations: lines that react to the moment
-- When a pull or signature line is about to be said, it may instead use a line written for
-- what is happening right now: what you're fighting (undead, a rare elite, murlocs, the
-- Defias), your own state (low mana, hurt, drunk, swimming, night, in a dungeon) or what
-- just happened (the mob that killed you, the first fight after dying or levelling, the
-- tenth kobold in a row). Lines live in Data.Situations[key] (situations/Situations.lua);
-- a race, class, persona or profile may add its own with Situations = { Undead = {...} }.
-- MonologueDB.situationChance (Voice Lines tab slider, 0-100) sets how often this happens.
-- Memory situations (Revenge, AfterDeath, AfterLevelUp, GrindStreak) are rarer, so they
-- get twice that chance and win over everything else.
---------------------------------------------------------------------------

Tune.SITUATION_DEATH_WINDOW = 600    -- AfterDeath: first lines within 10 min of dying
Tune.SITUATION_REVENGE_WINDOW = 1800 -- Revenge: the creature that killed you, within 30 min
Tune.SITUATION_LEVEL_WINDOW = 300    -- AfterLevelUp: within 5 min of the ding
-- Everyday moments (situations/Moments.lua): chance per moment and seconds before it repeats
Tune.MOMENTS = {
    EatDrink = { chance = 0.25, cooldown = 600 },
    Mount = { chance = 0.15, cooldown = 900 },
    Rest = { chance = 0.40, cooldown = 1800 },
    AllyDown = { chance = 0.50, cooldown = 120 },
    NpcYell = { chance = 0.35, cooldown = 300 },
    FlightMaster = { chance = 0.30, cooldown = 1200 },
    Mailbox = { chance = 0.15, cooldown = 1800 },
    Trainer = { chance = 0.40, cooldown = 1800 },
    QuestDone = { chance = 0.12, cooldown = 600 },
}
Tune.MAX_COMBAT_LINES = 2           -- repeat guard: fight lines (pull, signature, big cooldown) per fight
Tune.SAME_TARGET_GAP = 600           -- repeat guard: seconds before the same creature/player gets another pull line
Tune.SPEECH_HURT_FRACTION = 0.35    -- speech effects: shaky below this much health in a fight
Tune.SITUATION_DRUNK_WINDOW = 900    -- Drunk: 15 min after the last "You feel drunk" (or until sober)
Tune.GRIND_STREAK_START = 5          -- GrindStreak: the 5th pull of one creature in this zone...
Tune.GRIND_STREAK_STEP = 5           -- ...then every 5 more

Tune.MEMORY_SITUATIONS = { Revenge = true, AfterDeath = true, AfterLevelUp = true, GrindStreak = true }

-- Creature groups recognised by name (English client). First match wins.
Tune.SITUATION_NAME_KEYS = {
    -- Named gangs first (a "Scarlet Acolyte" is Scarlet, not a cultist)
    { "%f[%a]defias", "Defias" }, { "%f[%a]scarlet", "Scarlet" }, { "%f[%a]syndicate", "Syndicate" },
    { "%f[%a]dark iron", "DarkIron" }, { "%f[%a]shadowforge", "DarkIron" }, { "%f[%a]bloodsail", "Bloodsail" },
    { "%f[%a]venture co", "Venture" }, { "%f[%a]twilight", "Twilight" }, { "%f[%a]burning blade", "BurningBlade" },
    { "%f[%a]searing blade", "BurningBlade" }, { "%f[%a]cult of the damned", "CultDamned" },
    { "%f[%a]necromancer", "CultDamned" }, { "%f[%a]blackrock", "Blackrock" }, { "%f[%a]dark horde", "Blackrock" },
    { "%f[%a]whelp", "Whelp" },
    { "%f[%a]worgen", "Worgen" }, { "%f[%a]son of arugal", "Worgen" }, { "%f[%a]moonrage", "Worgen" },
    { "%f[%a]furbolg", "Furbolg" }, { "%f[%a]timbermaw", "Furbolg" }, { "%f[%a]deadwood", "Furbolg" },
    { "%f[%a]foulweald", "Furbolg" }, { "%f[%a]thistlefur", "Furbolg" }, { "%f[%a]winterfall", "Furbolg" },
    { "%f[%a]troll", "Troll" }, { "%f[%a]sandfury", "Troll" }, { "%f[%a]witherbark", "Troll" },
    { "%f[%a]skullsplitter", "Troll" }, { "%f[%a]bloodscalp", "Troll" }, { "%f[%a]vilebranch", "Troll" },
    { "%f[%a]mossflayer", "Troll" }, { "%f[%a]smolderthorn", "Troll" }, { "%f[%a]atal'ai", "Troll" },
    { "%f[%a]hakkari", "Troll" }, { "%f[%a]gurubashi", "Troll" }, { "%f[%a]shadowpine", "Troll" },
    { "%f[%a]gordok", "Ogre" }, { "%f[%a]boulderfist", "Ogre" }, { "%f[%a]mo'grosh", "Ogre" },
    { "%f[%a]kolkar", "Centaur" }, { "%f[%a]galak", "Centaur" }, { "%f[%a]magram", "Centaur" }, { "%f[%a]gelkis", "Centaur" },
    { "%f[%a]riverpaw", "Gnoll" }, { "%f[%a]mosshide", "Gnoll" }, { "%f[%a]shadowhide", "Gnoll" },
    { "%f[%a]murloc", "Murloc" }, { "%f[%a]kobold", "Kobold" }, { "%f[%a]gnoll", "Gnoll" },
    { "%f[%a]trogg", "Trogg" }, { "%f[%a]ogre", "Ogre" }, { "%f[%a]harp[yi]", "Harpy" },
    { "%f[%a]centaur", "Centaur" }, { "%f[%a]quilboar", "Quilboar" }, { "%f[%a]razorfen", "Quilboar" },
    { "%f[%a]naga%f[%A]", "Naga" }, { "%f[%a]satyr", "Satyr" },
    { "%f[%a]defias", "Defias" }, { "%f[%a]scarlet", "Scarlet" }, { "%f[%a]syndicate", "Syndicate" },
    { "%f[%a]dark iron", "DarkIron" }, { "%f[%a]bloodsail", "Bloodsail" }, { "%f[%a]venture co", "Venture" },
    -- Used by allegiance foe lines (Azeroth Identity); no shared pools
    { "%f[%a]stormwind", "Stormwind" }, { "%f[%a]booty bay", "BootyBay" }, { "%f[%a]kul tiras", "KulTiras" },
}
Tune.SITUATION_FAMILIES = { Spider = true, Raptor = true, Wolf = true, Bear = true, Crocolisk = true,
    Boar = true, Cat = true, Bat = true, Scorpid = true, ["Carrion Bird"] = true, Gorilla = true, Hyena = true,
    Owl = true, Tallstrider = true, Turtle = true, ["Wind Serpent"] = true, Crab = true }
Tune.SITUATION_TYPES = {
    Undead = true, Demon = true, Dragonkin = true, Elemental = true, Giant = true, Mechanical = true, Beast = true,
    Humanoid = true,
}

-- Specificity weights: a rare or a murloc is more worth remarking on than "it's a beast"
Tune.W_RARE, Tune.W_NAMED, Tune.W_TYPE, Tune.W_STATE, Tune.W_PLACE = 4, 3, 2, 1.5, 1

-- What a creature is, most specific first: a named gang or creature ("Defias", "Murloc"), its
-- beast family ("Spider"), or its type ("Undead"). Returns the key and the creature's name, or nil.
function Engine:FoeKey(unit)
    if not (unit and UnitExists(unit)) or UnitIsPlayer(unit) then return nil end
    local name = Clean(UnitName(unit))
    if type(name) ~= "string" or name == "" then return nil end
    local lower = name:lower()
    for _, entry in ipairs(Tune.SITUATION_NAME_KEYS) do
        if lower:find(entry[1]) then return entry[2], name end
    end
    local creatureType = Clean(UnitCreatureType(unit))
    local extra = self:FoeExtraKey(lower, creatureType, true)
    if extra then return extra, name end
    local family = Clean(UnitCreatureFamily(unit))
    if type(family) == "string" and Tune.SITUATION_FAMILIES[family] then return family, name end
    extra = self:FoeExtraKey(lower, creatureType, false)
    if extra then return extra, name end
    if type(creatureType) == "string" and Tune.SITUATION_TYPES[creatureType] then return creatureType, name end
    return nil, name
end

-- The newer kinds from situations/FoeTaunts.lua. byName: more creatures recognised by name
-- (kodos, oozes, bandits...); otherwise a finer kind inside the creature's type (a skeleton
-- among the undead, a fire elemental). lower is the creature's name in lower case.
function Engine:FoeExtraKey(lower, creatureType, byName)
    local list
    if byName then
        list = self.Data.FoeNameKeys
    elseif type(creatureType) == "string" and type(self.Data.FoeSubkinds) == "table" then
        list = self.Data.FoeSubkinds[creatureType]
    end
    if type(list) ~= "table" or type(lower) ~= "string" then return nil end
    for _, entry in ipairs(list) do
        if lower:find(entry[1]) then return entry[2] end
    end
    return nil
end

Tune.FOE_PULL_SHARE = 0.3    -- pull lines about what you're fighting, when it's something we recognise
Tune.FOE_KILL_SHARE = 0.45   -- kill and victory lines about what you just killed

-- Kill or Taunt lines for a kind of foe (situations/Foes.lua), else the shared Any pool.
-- Returns deckKey, pool or nil.
function Engine:FoePool(key, kind)
    local foes = self.Data.FoeLines or {}
    local mine = type(self.ActiveProfile.FoeLines) == "table" and self.ActiveProfile.FoeLines
    local own = mine and key and mine[key]
    if type(own) == "table" and UsablePool(own[kind]) then return "FoeOwn_" .. key .. "_" .. kind, own[kind] end
    -- A skeleton uses your sheet's Undead lines when it has none for skeletons
    local parent = key and type(self.Data.FoeParent) == "table" and self.Data.FoeParent[key]
    own = mine and parent and mine[parent]
    if type(own) == "table" and UsablePool(own[kind]) then return "FoeOwn_" .. parent .. "_" .. kind, own[kind] end
    local entry = key and foes[key]
    if type(entry) == "table" and UsablePool(entry[kind]) then return "Foe_" .. key .. "_" .. kind, entry[kind] end
    local any = foes.Any
    if type(any) == "table" and UsablePool(any[kind]) then return "Foe_Any_" .. kind, any[kind] end
    return nil
end

-- Situation memory (killer, deaths, level-ups, drunk, grind streaks). Kept in State.Memory,
-- NOT State.Recent: that table belongs to PvP engagement tracking ([guid] = entry).
function Engine:GetRecent()
    local memory = self.State.Memory
    if type(memory) ~= "table" then
        memory = {}
        self.State.Memory = memory
    end
    if type(memory.streakSaid) ~= "table" then memory.streakSaid = {} end
    return memory
end

function Engine:GetSituationChance()
    return (tonumber(MonologueDB and MonologueDB.situationChance) or 40) / 100
end

-- Usable pool for a situation key: the active profile's own first, then the shared one
-- Returns pool, deckKey. An allegiance's foe lines (Azeroth Identity) win most of the time.
function Engine:GetSituationPool(key)
    local tauntRace, tauntFaction = tostring(key):match("^Taunt_(%a+)_(%a+)$")
    if tauntRace then return self:GetTauntPool(tauntRace, tauntFaction) end
    -- Inside a dungeon you know, its own lines (yours, your faction's, race's, class's there)
    if key == "Dungeon" then
        local dungeonDeck, dungeonPool = self:DungeonPool("Inside")
        if dungeonPool then return dungeonPool, dungeonDeck end
    elseif key == "DungeonBoss" then
        local bossDeck, bossPool = self:DungeonBossPull("target")
        if bossPool then return bossPool, bossDeck end
        return nil
    end
    local own = self.ActiveProfile.Situations
    local pool = type(own) == "table" and own[key] or nil
    if not UsablePool(pool) then pool = self.Data.Situations[key] end
    if not UsablePool(pool) then pool = nil end
    local hostile, hostileDeck = self:GetAllegianceHostilePool(key)
    if hostile and (not pool or math.random() < Tune.ALLEGIANCE_HOSTILE_SHARE) then
        return hostile, hostileDeck
    end
    if pool then return pool, "Sit_" .. key end
    return nil
end

-- "Vs_Rogue" for an enemy player of that class
local function VsClassKey(unit)
    if not (unit and UnitExists(unit) and UnitIsPlayer(unit)) then return nil end
    local _, classFile = UnitClass(unit)
    classFile = Clean(classFile)
    if type(classFile) ~= "string" or classFile == "" then return nil end
    return "Vs_" .. classFile:sub(1, 1) .. classFile:sub(2):lower()
end

-- "VsRace_Scourge", "VsAlliance" for an enemy player (allegiance foe lines)
local function PlayerFoeKeys(unit)
    local keys = {}
    local _, raceFile = UnitRace(unit)
    raceFile = Clean(raceFile)
    if type(raceFile) == "string" and raceFile ~= "" then keys[#keys + 1] = "VsRace_" .. raceFile end
    local faction = Clean(UnitFactionGroup(unit))
    if faction == "Alliance" or faction == "Horde" then keys[#keys + 1] = "Vs" .. faction end
    return keys
end

-- A hostile creature's name, or nil
local function MobName(unit)
    if not (unit and UnitExists(unit)) or UnitIsPlayer(unit) or not UnitCanAttack("player", unit) then return nil end
    local name = Clean(UnitName(unit))
    if type(name) ~= "string" or name == "" then return nil end
    return name
end

---------------------------------------------------------------------------
-- Live-detail tokens: Engine.DetailTokens[name](unit) returns the value or nil when it isn't
-- known right now. The RP bridge fills {name} with it, and GetShuffledLine skips a line whose
-- detail tokens can't be filled (no {weapon} lines while unarmed, no {party} lines solo).
-- unit is the line's target unit ("target" by default). /mono tokens shows them all.
---------------------------------------------------------------------------

local function ItemName(slot)
    if type(GetInventoryItemLink) ~= "function" then return nil end
    local link = Clean(GetInventoryItemLink("player", slot))
    local name = type(link) == "string" and link:match("%[(.-)%]") or nil
    if name and name ~= "" then return name end
    return nil
end

Tune.CREATURE_TYPE_SKIP = { humanoid = true, ["not specified"] = true, critter = true }
local function MobType(unit)
    if not MobName(unit) then return nil end
    local creatureType = Clean(UnitCreatureType(unit))
    if type(creatureType) ~= "string" then return nil end
    creatureType = creatureType:lower()
    if Tune.CREATURE_TYPE_SKIP[creatureType] then return nil end
    return creatureType
end

Tune.GROUP_WORDS = { [2] = "the two of us", [3] = "the three of us", [4] = "the four of us", [5] = "the five of us" }

Engine.DetailTokens = {
    mobtype = function(unit) return MobType(unit) end,
    amobtype = function(unit)
        local creatureType = MobType(unit)
        if not creatureType then return nil end
        return (creatureType:find("^[aeiou]") and "an " or "a ") .. creatureType
    end,
    family = function(unit)
        if not MobName(unit) then return nil end
        local family = Clean(UnitCreatureFamily(unit))
        return type(family) == "string" and family ~= "" and family:lower() or nil
    end,
    targetclass = function(unit)
        if not (unit and UnitExists(unit) and UnitIsPlayer(unit) and UnitCanAttack("player", unit)) then return nil end
        local className = Clean(UnitClass(unit))
        return type(className) == "string" and className:lower() or nil
    end,
    levelgap = function(unit)
        if not (unit and UnitExists(unit) and UnitCanAttack("player", unit)) then return nil end
        local theirs, mine = Clean(UnitLevel(unit)), Clean(UnitLevel("player"))
        if type(theirs) ~= "number" or type(mine) ~= "number" then return nil end
        if theirs == -1 then return "far above my level" end
        local gap = theirs - mine
        if gap >= 5 then return "far above my level" end
        if gap >= 2 then return "a few levels above me" end
        if gap <= -10 then return "well below my level" end
        return nil
    end,
    weapon = function() return ItemName(16) end,
    offhand = function() return ItemName(17) end,
    spell = function() return Engine.State.CurrentSpell end,
    resource = function()
        local powerType = Clean(UnitPowerType("player"))
        return (powerType == 0 and "mana") or (powerType == 1 and "rage") or (powerType == 3 and "energy") or nil
    end,
    myhp = function()
        local hp, maxHp = Clean(UnitHealth("player")), Clean(UnitHealthMax("player"))
        if type(hp) ~= "number" or type(maxHp) ~= "number" or maxHp <= 0 then return nil end
        local ratio = hp / maxHp
        if ratio < 0.25 then return "barely standing" end
        if ratio < 0.5 then return "bleeding" end
        if ratio < 0.8 then return "a bit scratched" end
        return nil
    end,
    party = function()
        if not (IsInGroup and IsInGroup()) then return nil end
        local names = {}
        local prefix, count = "party", 4
        if IsInRaid and IsInRaid() then prefix, count = "raid", 40 end
        for i = 1, count do
            local unit = prefix .. i
            if UnitExists(unit) and not UnitIsUnit(unit, "player") then
                local name = GetFullPlayerName(unit)
                if name then names[#names + 1] = name end
            end
        end
        if #names == 0 then return nil end
        -- The same name for a few seconds, so one line never names two different people
        local pick = Engine.State.PartyTokenPick
        if not (pick and GetTime() - pick.at < 5 and tContains and tContains(names, pick.name)) then
            pick = { name = names[math.random(#names)], at = GetTime() }
            Engine.State.PartyTokenPick = pick
        end
        return pick.name
    end,
    groupsize = function()
        if not (IsInGroup and IsInGroup()) then return nil end
        local count = Clean(GetNumGroupMembers and GetNumGroupMembers())
        if type(count) ~= "number" or count < 2 then return nil end
        return Tune.GROUP_WORDS[count] or string.format("all %d of us", count)
    end,
}

-- Every detail token in the line can be filled right now (other tokens always can)
-- Would this line's {target} be you? (you've targeted yourself, say to heal, or the name it's
-- about is your own). A line said to someone must never name the speaker.
function Engine:TokenNamesMe(unit)
    local override = self.State.TokenTargetName
    if type(override) == "string" and override ~= "" then return self:IsMyName(override) end
    return type(unit) == "string" and UnitExists(unit) and UnitIsUnit(unit, "player") and true or false
end

-- Name tokens a situation or story fills with a person: none may be you
Tune.SELF_NAME_TOKENS = { "ally", "rescuer", "rescuee", "rezzer" }
function Engine:LineNamesMe(line, unit)
    if type(line) ~= "string" or not line:find("{", 1, true) then return false end
    if (line:find("{target}", 1, true) or line:find("{targetrace}", 1, true)) and self:TokenNamesMe(unit) then
        return true
    end
    local sit = self.State.SituationTokens
    if type(sit) == "table" then
        for _, key in ipairs(Tune.SELF_NAME_TOKENS) do
            if type(sit[key]) == "string" and line:find("{" .. key .. "}", 1, true) and self:IsMyName(sit[key]) then
                return true
            end
        end
    end
    return false
end

function Engine:LineDetailsAvailable(line, unit)
    if self:CompanionLineAway(line) then return false end
    if not self:LineFitsMoment(line) then return false end
    if not self:LineFitsRole(line) then return false end
    if type(line) ~= "string" or not line:find("{", 1, true) then return true end
    unit = unit or "target"
    if self:LineNamesMe(line, unit) then return false end
    for name in line:gmatch("{(%w+)}") do
        local resolver = self.DetailTokens[name]
        if resolver then
            local ok, value = pcall(resolver, unit)
            if not ok or value == nil then return false end
        end
    end
    return true
end

function Engine:AnyLineAvailable(pool)
    for _, line in ipairs(pool) do
        if self:LineDetailsAvailable(line) then return true end
    end
    return false
end

---------------------------------------------------------------------------
-- Context: where you are and when, read once and shared by every picker, and the check
-- that holds back a line whose words don't fit ("stars are out" indoors, "Morning" at dusk)
---------------------------------------------------------------------------
Tune.CONTEXT_CACHE_TIME = 2        -- seconds one reading of the moment is reused
Tune.MOB_LINE_KILL_WINDOW = 15     -- a {mob} line still fits this long after a kill
-- Pools the moment-word check leaves alone (deck key prefixes)
Tune.MOMENT_EXEMPT_DECKS = { "Story", "Dungeon", "Boss_", "Zone_" }

-- "Morning" 5-11, "Day" 11-17, "Evening" 17-21, "Night" 21-5 (server time, like the sky)
function Engine:TimeOfDay()
    local hour = type(GetGameTime) == "function" and Clean((GetGameTime())) or nil
    if type(hour) ~= "number" then return "Day" end
    if hour >= 21 or hour < 5 then return "Night" end
    if hour < 11 then return "Morning" end
    if hour < 17 then return "Day" end
    return "Evening"
end

-- A capital's inn: a subzone named in Data.InnSubzones, or one with "Inn" or "Tavern" in it
function Engine:IsInnSubzone(sub)
    if type(sub) ~= "string" or sub == "" then return false end
    if (self.Data.InnSubzones or {})[sub] then return true end
    return sub:find("%f[%a]Inn%f[%A]") ~= nil or sub:find("%f[%a]Tavern%f[%A]") ~= nil
end

-- One reading of the moment: period, place ("Dungeon", "Raid", "Instance", "Inn", "City", "Town",
-- "Indoors", "Wilds"), indoors, mounted, swimming, a fire nearby. Cached for a moment.
function Engine:Context(fresh)
    local now = GetTime()
    local c = self.State.ContextNow
    if c and not fresh and now - (self.State.ContextAt or 0) < Tune.CONTEXT_CACHE_TIME then return c end
    c = { period = self:TimeOfDay() }
    local inInstance, instanceType = IsInInstance()
    instanceType = Clean(instanceType)
    if Clean(inInstance) and instanceType and instanceType ~= "none" then c.instance = instanceType end
    c.dungeon = c.instance == "party"
    local function Ask(fn, ...) return type(fn) == "function" and Clean(fn(...)) and true or false end
    c.indoors = (c.instance and true) or Ask(IsIndoors)
    c.resting = Ask(IsResting)
    c.mounted = Ask(IsMounted)
    c.taxi = Ask(UnitOnTaxi, "player")
    c.swimming = Ask(IsSwimming)
    local zone = type(GetRealZoneText) == "function" and Clean(GetRealZoneText()) or ""
    local sub = type(GetSubZoneText) == "function" and Clean(GetSubZoneText()) or ""
    c.zone, c.subzone = zone, sub
    c.terrain = (self.Data.ZoneTerrain or {})[zone]
    local towns, cities = self.Data.TownSubzones or {}, self.Data.CityZones or {}
    if c.instance then
        c.place = (c.dungeon and "Dungeon") or (c.instance == "raid" and "Raid") or "Instance"
    elseif cities[zone] then
        c.town = zone
        c.place = (c.resting and self:IsInnSubzone(sub)) and "Inn" or "City"
    elseif towns[sub] or towns[zone] then
        c.town = towns[sub] and sub or zone
        c.place = (c.resting and (c.indoors or self:IsInnSubzone(sub))) and "Inn" or "Town"
    elseif c.resting then
        c.place = "Inn"
    elseif c.indoors then
        c.place = "Indoors"
    else
        c.place = "Wilds"
    end
    c.fire = ((self.State.FireLitAt and now - self.State.FireLitAt <= (Tune.STORY_FIRE_TIME or 180))
        or (self.HasFireBuff and self:HasFireBuff())) and true or false
    -- Territory, landmark, raid and quest (engine/Awareness.lua)
    if self.AddAwareness then self:Try("AddAwareness", self.AddAwareness, self, c) end
    self.State.ContextNow, self.State.ContextAt = c, now
    return c
end

-- Which moment words a line uses (Data.MomentWords, situations/Context.lua). Cached per line.
function Engine:MomentTags(line)
    local cache = self.MomentTagCache
    if not cache then cache = {}; self.MomentTagCache = cache end
    local tags = cache[line]
    if tags == nil then
        tags = false
        local low = line:lower()
        for tag, patterns in pairs(self.Data.MomentWords or {}) do
            for _, pattern in ipairs(patterns) do
                if low:find(pattern) then
                    tags = tags or {}
                    tags[#tags + 1] = tag
                    break
                end
            end
        end
        cache[line] = tags
    end
    return tags
end

-- Does the moment fit a word tag right now? Unknown tags always fit.
function Engine:MomentTagFits(tag, c)
    local late = c.period == "Evening" or c.period == "Night"
    if tag == "night" or tag == "evening" or tag == "late" then return late end
    if tag == "nightsky" then return late and not c.indoors end
    if tag == "morning" then return c.period == "Morning" end
    if tag == "daytime" then return c.period == "Morning" or c.period == "Day" end
    if tag == "sky" then return not c.indoors end
    if tag == "outhere" then return c.place == "Wilds" or c.place == "Town" or c.place == "Indoors" end
    if tag == "inhere" then return c.indoors or c.place == "Inn" end
    if tag == "fire" then return c.place == "Inn" or c.fire end
    if tag == "innhere" then return c.place == "Inn" end
    if tag == "innaway" then return c.place ~= "Inn" end
    if tag == "safehere" then return c.territory ~= "Hostile" and c.territory ~= "Contested" end
    return true
end

-- A dialect variant or an oath fits the moment by its words alone ("Good day!" not at night)
function Engine:TextFitsMoment(text)
    local tags = type(text) == "string" and self:MomentTags(text)
    if not tags then return true end
    local c = self:Context()
    for _, tag in ipairs(tags) do
        if not self:MomentTagFits(tag, c) then return false end
    end
    return true
end

---------------------------------------------------------------------------
-- Your role: tank, healer or damage (situations/Roles.lua). Lines that belong to another
-- role are held back ("Get behind me" from a healer), and in a group your role has its own.
---------------------------------------------------------------------------
Tune.ROLE_TANK_FORMS = { "Defensive Stance", "Bear Form", "Dire Bear Form", "Righteous Fury" }
Tune.ROLE_TREES = {
    PRIEST = { Discipline = "HEALER", Holy = "HEALER", Shadow = "DAMAGE" },
    PALADIN = { Holy = "HEALER", Protection = "TANK", Retribution = "DAMAGE" },
    SHAMAN = { Restoration = "HEALER", Elemental = "DAMAGE", Enhancement = "DAMAGE" },
    DRUID = { Restoration = "HEALER", Balance = "DAMAGE", ["Feral Combat"] = "DAMAGE", Feral = "DAMAGE" },
    WARRIOR = { Protection = "TANK", Arms = "DAMAGE", Fury = "DAMAGE" },
}
Tune.ROLE_CLASS_DEFAULT = { PRIEST = "HEALER" }
Tune.ROLE_CACHE_TIME = 2
Tune.ROLE_RESCUE_SHARE = 0.7    -- someone drops low: your role's line instead of your trait's

-- In a tank stance or form right now (Defensive Stance, Bear Form, Righteous Fury)
function Engine:InTankForm()
    if self:HasBuffNamed("player", Tune.ROLE_TANK_FORMS) then return true end
    if type(GetShapeshiftForm) ~= "function" or type(GetShapeshiftFormInfo) ~= "function" then return false end
    local ok, index = pcall(GetShapeshiftForm)
    if not ok or type(index) ~= "number" or index <= 0 then return false end
    local info = { pcall(GetShapeshiftFormInfo, index) }
    if not info[1] then return false end
    -- Older clients: icon, name, active, castable; newer: icon, active, castable, spellID
    local name = type(info[3]) == "string" and info[3] or nil
    if not name and type(info[5]) == "number" then
        local getName = (C_Spell and C_Spell.GetSpellName) or GetSpellInfo
        if type(getName) == "function" then
            local okName, spellName = pcall(getName, info[5])
            name = okName and Clean(spellName) or nil
        end
    end
    for _, form in ipairs(Tune.ROLE_TANK_FORMS) do
        if name == form then return true end
    end
    return false
end

-- The role your talents point to (the tree with the most points), or nil
function Engine:TalentRole(class)
    local trees = Tune.ROLE_TREES[class or ""]
    if not trees or type(GetTalentTabInfo) ~= "function" then return nil end
    local best, bestPoints = nil, 0
    for tab = 1, 3 do
        local info = { pcall(GetTalentTabInfo, tab) }
        if info[1] then
            -- Clients differ in what comes back: find the tree's name, then its points
            local role, points
            for i = 2, 12 do
                local value = info[i]
                if not role and type(value) == "string" and trees[value] then
                    role = trees[value]
                elseif role and type(value) == "number" and value >= 0 and value <= 71 then
                    points = value
                    break
                end
            end
            if role and points and points > bestPoints then best, bestPoints = role, points end
        end
    end
    return best
end

-- Your role and why: "TANK", "HEALER" or "DAMAGE", and where it came from
function Engine:ReadRole()
    local cv = self:GetCustomVoice() or {}
    if cv.role and Tune.ROLE_MODES[cv.role] then return cv.role, "set on My Voice" end
    if self:InTankForm() then return "TANK", "tank stance or form" end
    if type(UnitGroupRolesAssigned) == "function" then
        local ok, given = pcall(UnitGroupRolesAssigned, "player")
        given = ok and Clean(given) or nil
        if given == "TANK" or given == "HEALER" then return given, "your group role" end
        if given == "DAMAGER" then return "DAMAGE", "your group role" end
    end
    local sheet = self.ActiveProfile and self.ActiveProfile.Role
    sheet = type(sheet) == "string" and sheet:upper() or nil
    if sheet == "DPS" then sheet = "DAMAGE" end
    if sheet and Tune.ROLE_MODES[sheet] then return sheet, "character sheet" end
    local _, class = UnitClass("player")
    class = Clean(class)
    local talents = self:TalentRole(class)
    if talents then return talents, "talents" end
    return Tune.ROLE_CLASS_DEFAULT[class or ""] or "DAMAGE", "class"
end

function Engine:PlayerRole()
    local state = self.State
    local now = GetTime()
    if state.RoleNow and state.RoleAt and now - state.RoleAt < Tune.ROLE_CACHE_TIME then
        return state.RoleNow, state.RoleWhy
    end
    local role, why = self:ReadRole()
    state.RoleNow, state.RoleWhy, state.RoleAt = role, why, now
    return role, why
end

function Engine:RoleTags(line)
    local cache = self.RoleTagCache
    if not cache then cache = {}; self.RoleTagCache = cache end
    local tags = cache[line]
    if tags == nil then
        tags = false
        local low = line:lower()
        for tag, patterns in pairs(self.Data.RoleWords or {}) do
            for _, pattern in ipairs(patterns) do
                if low:find(pattern) then
                    tags = tags or {}
                    tags[#tags + 1] = tag
                    break
                end
            end
        end
        cache[line] = tags
    end
    return tags
end

-- The line's words fit your role: tank talk from a tank, healer promises from a healer, and
-- no healer calling for a healer. Stories are left alone.
function Engine:LineFitsRole(line)
    if type(line) ~= "string" then return true end
    local tags = self:RoleTags(line)
    if not tags then return true end
    local deck = self.State.DrawingDeck
    if type(deck) == "string" and deck:sub(1, 5) == "Story" then return true end
    local role = self:PlayerRole()
    for _, tag in ipairs(tags) do
        if tag == "tank" and role ~= "TANK" then return false end
        if tag == "healer" and role ~= "HEALER" then return false end
        if tag == "callheal" and role == "HEALER" then return false end
    end
    return true
end

---------------------------------------------------------------------------
-- Your race's own tongue (situations/Tongues.lua). Dwarves know Dwarvish, Tauren Taurahe...
-- Lines go out in it only to your own race (so nobody else sees garble meant for them),
-- plus a few asides and, with SOMETIMES, the odd battle cry. Hearing a tongue you don't know
-- may bring a remark; a stranger speaking yours may get an answer in it. Humans and Orcs
-- only know their faction's language, so for them only the remarks happen.
---------------------------------------------------------------------------
Tune.TONGUE_SHARED = { Common = true, Orcish = true }   -- faction languages: never "your tongue"
Tune.TONGUE_CACHE_TIME = 30
Tune.TONGUE_KIN_GREET = 0.5       -- greeting your own race: in your tongue this often
Tune.TONGUE_GREET_OWN = 0.35      -- ... and then a kin greeting (Tongues[race].Greet) this often
Tune.TONGUE_ASIDE_SHARE = 0.15    -- idle chatter with kin about: an aside in your tongue
Tune.TONGUE_ASIDE_PUBLIC = 0.05   -- SOMETIMES: an aside with nobody of your race about
Tune.TONGUE_CRY_SHARE = 0.2       -- SOMETIMES: a battle cry in your tongue
Tune.TONGUE_HEARD_CHANCE = 0.3    -- a tongue you don't know, heard nearby: a remark
Tune.TONGUE_HEARD_LANG_GAP = 900  -- not about the same tongue again for this long
Tune.TONGUE_HEARD_GAP = 180       -- nor any remark this soon after the last
Tune.TONGUE_REPLY_CHANCE = 0.35   -- a stranger speaks your tongue: an answer in it
Tune.TONGUE_REPLY_GAP = 1800      -- per person
Tune.TONGUE_ALIASES = { Zandali = "Troll" }

function Engine:TongueMode()
    local cv = self:GetCustomVoice()
    local mode = type(cv) == "table" and cv.tongue or nil
    return Tune.TONGUE_MODES[mode or ""] and mode or "KIN"
end

-- Reads the languages you know: your own tongue ({ name, id }, or nil) and a set of every
-- language you know (lower case)
function Engine:ReadTongues()
    local mine, known = nil, {}
    local default = type(GetDefaultLanguage) == "function" and Clean(GetDefaultLanguage("player")) or nil
    if type(default) == "string" then known[default:lower()] = true end
    if type(GetNumLanguages) == "function" and type(GetLanguageByIndex) == "function" then
        local okCount, count = pcall(GetNumLanguages)
        count = okCount and tonumber(Clean(count)) or 0
        for i = 1, math.min(count, 20) do
            local ok, name, id = pcall(GetLanguageByIndex, i)
            name, id = ok and Clean(name) or nil, ok and Clean(id) or nil
            if type(name) == "string" and name ~= "" then
                known[name:lower()] = true
                if not mine and name ~= default and not Tune.TONGUE_SHARED[name] then
                    mine = { name = name, id = tonumber(id) }
                end
            end
        end
    end
    return mine, known
end

-- Your own tongue ({ name, id } or nil), and the set of languages you know
function Engine:MyTongue()
    local state = self.State
    if not state.TongueAt or GetTime() - state.TongueAt > Tune.TONGUE_CACHE_TIME then
        state.TongueMine, state.TongueKnown = self:ReadTongues()
        state.TongueAt = GetTime()
    end
    return state.TongueMine, state.TongueKnown or {}
end

function Engine:KnowsLanguage(name)
    if type(name) ~= "string" then return false end
    local _, known = self:MyTongue()
    return known[name:lower()] == true
end

-- Another player of your race
function Engine:IsKin(unit)
    if type(unit) ~= "string" or not UnitExists(unit) or not UnitIsPlayer(unit) or UnitIsUnit(unit, "player") then return false end
    local _, theirs = UnitRace(unit)
    local _, mine = UnitRace("player")
    theirs, mine = Clean(theirs), Clean(mine)
    return type(mine) == "string" and theirs == mine
end

-- Someone of your race about: your target, or a groupmate in sight
function Engine:KinNearby()
    if self:IsKin("target") and UnitIsFriend("player", "target") then return true end
    if not (IsInGroup and IsInGroup()) then return false end
    local prefix, count = "party", 4
    if IsInRaid and IsInRaid() then prefix, count = "raid", 40 end
    for i = 1, count do
        local unit = prefix .. i
        if self:IsKin(unit) then
            local ok, visible = pcall(UnitIsVisible, unit)
            if ok and Clean(visible) then return true end
        end
    end
    return false
end

-- Lines in your tongue: Tongues[your race][kind], else Tongues.Any[kind]. Returns pool, deckKey
function Engine:TonguePool(kind)
    local data = self.Data.Tongues
    if type(data) ~= "table" then return nil end
    local _, race = UnitRace("player")
    race = Clean(race)
    local own = type(race) == "string" and data[race]
    if type(own) == "table" and UsablePool(own[kind]) then return own[kind], "Tongue_" .. race .. "_" .. kind end
    if type(data.Any) == "table" and UsablePool(data.Any[kind]) then return data.Any[kind], "Tongue_Any_" .. kind end
    return nil
end

-- Should this line go out in your tongue? situation: "greet" (unit = who), "aside", "reply",
-- "cry". Returns the language ({ name, id }) or nil.
function Engine:TongueFor(situation, unit)
    local mode = self:TongueMode()
    if mode == "OFF" then return nil end
    local tongue = self:MyTongue()
    if not tongue then return nil end
    if situation == "greet" then
        if self:IsKin(unit) and math.random() < Tune.TONGUE_KIN_GREET then return tongue end
        return nil
    elseif situation == "aside" or situation == "reply" then
        return tongue
    elseif situation == "cry" then
        if mode == "SOMETIMES" and math.random() < Tune.TONGUE_CRY_SHARE then return tongue end
    end
    return nil
end

-- Idle chatter: now and then an aside in your tongue. Returns deckKey, pool, tongue or nil.
function Engine:TongueAside()
    local mode = self:TongueMode()
    if mode == "OFF" then return nil end
    local tongue = self:MyTongue()
    if not tongue then return nil end
    local share = (self:KinNearby() and Tune.TONGUE_ASIDE_SHARE)
        or (mode == "SOMETIMES" and Tune.TONGUE_ASIDE_PUBLIC) or 0
    if math.random() >= share then return nil end
    local pool, deckKey = self:TonguePool("Aside")
    if not pool then return nil end
    return deckKey, pool, tongue
end

-- CHAT_MSG_SAY / _YELL with its language: a tongue you don't know brings a remark now and
-- then; a stranger speaking yours may get an answer in it (on your next key press)
function Engine:HandleHeardTongue(text, sender, language)
    language = Clean(language)
    if type(language) ~= "string" or language == "" then return end
    local name = ShortName(Clean(sender))
    if not name or self:IsMyName(name) then return end
    if self:TongueMode() == "OFF" then return end
    if UnitAffectingCombat("player") or UnitIsDeadOrGhost("player") then return end
    local state, now = self.State, GetTime()
    local mine = self:MyTongue()
    if mine and language:lower() == mine.name:lower() then
        if UnitInParty(name) or UnitInRaid(name) then return end
        state.TongueReplyAt = state.TongueReplyAt or {}
        local key = NormalizeNameKey(name)
        if now - (state.TongueReplyAt[key] or -math.huge) < Tune.TONGUE_REPLY_GAP then return end
        if math.random() >= Tune.TONGUE_REPLY_CHANCE then return end
        local pool, deckKey = self:TonguePool("Reply")
        if not pool then return end
        state.TongueReplyAt[key] = now
        state.SpeakTongue = mine
        local ok, spoke = self:Try("SayPartyLine", self.SayPartyLine, self, deckKey, pool, 1, name, "reply")
        state.SpeakTongue = nil
        return ok and spoke
    end
    if self:KnowsLanguage(language) then return end
    state.TongueHeardAt = state.TongueHeardAt or {}
    if now - (state.TongueHeardLast or -math.huge) < Tune.TONGUE_HEARD_GAP then return end
    if now - (state.TongueHeardAt[language] or -math.huge) < Tune.TONGUE_HEARD_LANG_GAP then return end
    if math.random() >= Tune.TONGUE_HEARD_CHANCE then return end
    local heard = self.Data.TongueHeard
    if type(heard) ~= "table" then return end
    local poolKey = Tune.TONGUE_ALIASES[language] or language
    local pool = UsablePool(heard[poolKey]) and heard[poolKey] or nil
    local deckKey = "TongueHeard_" .. poolKey
    if not pool then pool, deckKey = heard.Any, "TongueHeard_Any" end
    if not UsablePool(pool) then return end
    state.TongueHeardAt[language], state.TongueHeardLast = now, now
    state.SituationTokens = { language = language }
    local ok, spoke = self:Try("SayIdentityMoment", self.SayIdentityMoment, self, deckKey, pool, 1)
    state.SituationTokens = nil
    return ok and spoke
end

-- A creature to talk about: an attackable or freshly dead non-player target, a fight, or a kill
-- a moment ago. Without one, a {mob} line has nobody to be about.
function Engine:FoeAround()
    if UnitExists("target") and not UnitIsPlayer("target")
        and (UnitCanAttack("player", "target") or UnitIsDead("target")) then return true end
    if UnitAffectingCombat("player") then return true end
    local kill = self.State.LastKillCredit
    return kill ~= nil and GetTime() - kill <= Tune.MOB_LINE_KILL_WINDOW
end

-- The line's words fit where you are and when (see MomentTagFits)
function Engine:LineFitsMoment(line)
    if type(line) ~= "string" then return true end
    if line:find("{mob}", 1, true) and not self:FoeAround() then return false end
    local deck = self.State.DrawingDeck
    if type(deck) == "string" then
        for _, prefix in ipairs(Tune.MOMENT_EXEMPT_DECKS) do
            if deck:sub(1, #prefix) == prefix then return true end
        end
    end
    local tags = self:MomentTags(line)
    if not tags then return true end
    local c = self:Context()
    for _, tag in ipairs(tags) do
        if not self:MomentTagFits(tag, c) then return false end
    end
    return true
end

-- /mono context: what Monologue thinks the moment is
function Engine:DescribeContext()
    local c = self:Context(true)
    local parts = { c.period, c.place .. (c.town and (" (" .. c.town .. ")") or "") }
    if c.terrain then parts[#parts + 1] = c.terrain:lower() .. " country" end
    if self:AtRaceHome(c) then parts[#parts + 1] = "your homeland" end
    if c.indoors then parts[#parts + 1] = "indoors" end
    if c.resting then parts[#parts + 1] = "resting" end
    if c.mounted then parts[#parts + 1] = "mounted" end
    if c.taxi then parts[#parts + 1] = "flying" end
    if c.swimming then parts[#parts + 1] = "swimming" end
    if c.fire then parts[#parts + 1] = "by a fire" end
    if c.territory then parts[#parts + 1] = c.territory:lower() .. " territory" end
    if c.landmark then parts[#parts + 1] = "at " .. c.landmark end
    if c.raid then parts[#parts + 1] = "raid: " .. c.raid end
    if type(c.quest) == "table" then parts[#parts + 1] = "quest: " .. tostring(c.quest.title) end
    if self:MoodDrifts() then
        local mood, why = self:DriftingMood()
        parts[#parts + 1] = "mood: " .. (mood and (mood:lower() .. " (" .. tostring(why) .. ")") or "normal (drifting)")
    end
    local text = table.concat(parts, ", ") .. " |cff888888(zone " .. (c.zone ~= "" and c.zone or "?")
        .. ", subzone " .. (c.subzone ~= "" and c.subzone or "-") .. ")|r"
    if UnitExists("target") and UnitIsPlayer("target") and UnitIsFriend("player", "target") then
        local keys = self:FriendlyContexts("target")
        text = text .. "\n  Talking to your target fits: " .. (#keys > 0 and table.concat(keys, ", ") or "nothing special")
    end
    return text
end

function Engine:DescribeDetailTokens()
    local names = {}
    for name in pairs(self.DetailTokens) do names[#names + 1] = name end
    table.sort(names)
    local parts = {}
    for _, name in ipairs(names) do
        local ok, value = pcall(self.DetailTokens[name], "target")
        parts[#parts + 1] = "{" .. name .. "} = " .. ((ok and value) and ("|cff00ff00" .. tostring(value) .. "|r") or "|cff888888unavailable|r")
    end
    return table.concat(parts, "  ")
end

-- Counts pulls of each creature by name for GrindStreak (reset when you change zone)
function Engine:CountMobPull()
    local name = MobName("target")
    if not name then return end
    self.State.LastMobName = name
    local zone = Clean(GetRealZoneText()) or ""
    local counts = self.State.MobCounts
    if type(counts) ~= "table" or counts.zone ~= zone then
        counts = { zone = zone, names = {} }
        self.State.MobCounts = counts
        wipe(self:GetRecent().streakSaid)
    end
    counts.names[name] = (counts.names[name] or 0) + 1
end

-- How many of this creature you've pulled here, counting the pull now starting
function Engine:GetMobStreak(name)
    local counts = self.State.MobCounts
    local zone = Clean(GetRealZoneText()) or ""
    local n = (type(counts) == "table" and counts.zone == zone and counts.names[name]) or 0
    -- An opening cast speaks just before PLAYER_REGEN_DISABLED counts the pull
    if not UnitAffectingCombat("player") then n = n + 1 end
    return n
end

-- "You feel tipsy/drunk/completely smashed" and "You feel sober again" (system messages)
Tune.DRUNK_FALLBACKS = { "You feel tipsy.", "You feel drunk.", "You feel completely smashed." }
function Engine:NoteDrunkMessage(message)
    local sober = Clean(DRUNK_MESSAGE_SELF1) or "You feel sober again."
    if message == sober then
        self:GetRecent().drunkAt = nil
        self:GetRecent().drunkLevel = nil
        return true
    end
    for i = 2, 4 do
        local text = Clean(_G["DRUNK_MESSAGE_SELF" .. i]) or Tune.DRUNK_FALLBACKS[i - 1]
        if message == text then
            self:GetRecent().drunkAt = GetTime()
            self:GetRecent().drunkLevel = i - 1   -- 1 tipsy, 2 drunk, 3 completely smashed
            return true
        end
    end
    return false
end

-- Rough grey-level cutoff (Classic): creatures at or below this give no experience
local function GreyLevel(playerLevel)
    if playerLevel <= 5 then return 0 end
    if playerLevel <= 39 then return playerLevel - math.floor(playerLevel / 10) - 5 end
    return playerLevel - math.floor(playerLevel / 5) - 1
end

local function Fraction(current, maximum)
    current, maximum = Clean(current), Clean(maximum)
    if type(current) ~= "number" or type(maximum) ~= "number" or maximum <= 0 then return nil end
    return current / maximum
end

Tune.FOE_CONTEXT_SHARE = 0.5   -- creature taunts about the moment, when one fits
Tune.FOE_CONTEXT_LOW_HP = 0.25  -- Finish: the creature is below this much health
Tune.FOE_CONTEXT_HURT = 0.35    -- Hurt: you're below this much health
Tune.FOE_CONTEXT_BIGGER = 4     -- Bigger: this many levels above you (or a skull)
Tune.FOE_CONTEXT_WEIGHTS = { Revenge = 4, Protect = 4, Casting = 3, Finish = 2.5, Hurt = 2, Rare = 2.5,
    Bigger = 2, Again = 1.5, Elite = 1.5, Tiny = 1.5, Caster = 1, Unaware = 1 }

-- A taunt about the moment (situations/FoeTaunts.lua, FoeTauntContext), Tune.FOE_CONTEXT_SHARE
-- of the time one fits: Protect (it's hitting {ally}), Casting, Finish (nearly dead), Hurt
-- (you are), Rare, Elite, Bigger, Tiny, Caster, Again (a grind, {count}), Unaware (not
-- fighting yet), Revenge (it killed you last). Fills tokens; returns deckKey, pool or nil.
function Engine:FoeContextPool(unit, tokens, name)
    local data = self.Data.FoeTauntContext
    if type(data) ~= "table" or math.random() >= Tune.FOE_CONTEXT_SHARE then return nil end
    local mine = type(self.ActiveProfile.FoeLines) == "table" and self.ActiveProfile.FoeLines.Context
    local options, total = {}, 0
    local function add(ctx)
        local pool, deck = type(mine) == "table" and mine[ctx], "FoeCtxOwn_" .. ctx
        if not UsablePool(pool) then pool, deck = data[ctx], "FoeCtx_" .. ctx end
        if UsablePool(pool) then
            local weight = Tune.FOE_CONTEXT_WEIGHTS[ctx] or 1
            options[#options + 1] = { deck, pool, weight }
            total = total + weight
        end
    end

    local recent = self:GetRecent()
    if name and recent.killer == name and recent.diedAt and GetTime() - recent.diedAt <= Tune.SITUATION_REVENGE_WINDOW then
        add("Revenge")
    end
    local victim = unit .. "target"
    if UnitExists(victim) and UnitIsPlayer(victim) and not UnitIsUnit(victim, "player")
        and (UnitInParty(victim) or UnitInRaid(victim)) then
        local ally = Clean(UnitName(victim))
        if type(ally) == "string" and ally ~= "" then
            tokens.ally = self:PartyDisplayName(ShortName(ally) or ally)
            add("Protect")
        end
    end
    local casting = (UnitCastingInfo and Clean(UnitCastingInfo(unit))) or (UnitChannelInfo and Clean(UnitChannelInfo(unit)))
    if casting then add("Casting") end
    local hp = Fraction(UnitHealth(unit), UnitHealthMax(unit))
    if hp and hp > 0 and hp <= Tune.FOE_CONTEXT_LOW_HP then add("Finish") end
    local myHp = Fraction(UnitHealth("player"), UnitHealthMax("player"))
    if myHp and myHp <= Tune.FOE_CONTEXT_HURT then add("Hurt") end
    local rank = Clean(UnitClassification(unit))
    if rank == "rare" or rank == "rareelite" then
        add("Rare")
    elseif rank == "elite" then
        add("Elite")
    end
    local level, myLevel = Clean(UnitLevel(unit)), Clean(UnitLevel("player"))
    if type(level) == "number" and type(myLevel) == "number" then
        if level == -1 or level - myLevel >= Tune.FOE_CONTEXT_BIGGER then
            add("Bigger")
        elseif level > 0 and level <= GreyLevel(myLevel) then
            add("Tiny")
        end
    end
    if not casting and name and type(self.Data.FoeCasterWords) == "table" then
        local lower = name:lower()
        for _, word in ipairs(self.Data.FoeCasterWords) do
            if lower:find(word, 1, true) then add("Caster"); break end
        end
    end
    if name then
        local streak = self:GetMobStreak(name)
        if streak >= Tune.GRIND_STREAK_START then
            tokens.count = tostring(streak)
            add("Again")
        end
    end
    if not UnitAffectingCombat(unit) then add("Unaware") end

    if #options == 0 then return nil end
    local roll = math.random() * total
    for _, option in ipairs(options) do
        roll = roll - option[3]
        if roll <= 0 then return option[1], option[2] end
    end
    local last = options[#options]
    return last[1], last[2]
end

-- For the translator's speech effects: drunk = 0 (sober) to 3 (completely smashed), hurt =
-- below Tune.SPEECH_HURT_FRACTION health in a fight
function Engine:GetSpeechState()
    local state = { drunk = 0, hurt = false }
    local recent = self:GetRecent()
    if recent.drunkAt and GetTime() - recent.drunkAt <= Tune.SITUATION_DRUNK_WINDOW then
        state.drunk = recent.drunkLevel or 1
    end
    if UnitAffectingCombat("player") then
        local fraction = Fraction(UnitHealth("player"), UnitHealthMax("player"))
        state.hurt = fraction ~= nil and fraction > 0 and fraction < Tune.SPEECH_HURT_FRACTION
    end
    return state
end

-- Every situation that applies right now, most specific first:
--   list = { { key = "Undead", weight = 2 }, ... }, tokens = { mob, count, killer }
-- Anything the client hides (12.x secret values) is simply skipped.
function Engine:GetSituations(unit)
    local list, tokens = {}, {}
    local function add(key, weight) list[#list + 1] = { key = key, weight = weight } end
    local now, recent = GetTime(), self:GetRecent()
    local mob = MobName(unit)
    tokens.mob = mob

    -- Memory of recent events
    if mob and recent.killer == mob and recent.diedAt and now - recent.diedAt <= Tune.SITUATION_REVENGE_WINDOW then
        add("Revenge", 0)
    end
    if mob then
        local streak = self:GetMobStreak(mob)
        if streak >= Tune.GRIND_STREAK_START and streak - (recent.streakSaid[mob] or 0) >= Tune.GRIND_STREAK_STEP then
            add("GrindStreak", 0)
            tokens.count = tostring(streak)
        end
    end
    if recent.diedAt and not recent.deathUsed and now - recent.diedAt <= Tune.SITUATION_DEATH_WINDOW then
        add("AfterDeath", 0)
    end
    if recent.levelAt and not recent.levelUsed and now - recent.levelAt <= Tune.SITUATION_LEVEL_WINDOW then
        add("AfterLevelUp", 0)
    end
    if type(recent.killer) == "string" then tokens.killer = recent.killer end

    -- What you're fighting
    if mob then
        local rank = Clean(UnitClassification(unit))
        local level = Clean(UnitLevel(unit))
        local myLevel = Clean(UnitLevel("player"))
        if rank == "worldboss" or level == -1 then
            add("WorldBoss", Tune.W_RARE)
        elseif rank == "rareelite" then
            add("RareElite", Tune.W_RARE)
        elseif rank == "rare" then
            add("Rare", Tune.W_RARE)
        end

        local lower = mob:lower()
        local named = false
        for _, entry in ipairs(Tune.SITUATION_NAME_KEYS) do
            if lower:find(entry[1]) then
                add(entry[2], Tune.W_NAMED)
                named = true
                break
            end
        end
        local creatureType = Clean(UnitCreatureType(unit))
        local extra = not named and self:FoeExtraKey(lower, creatureType, true)
        if extra then add(extra, Tune.W_NAMED) end
        local family = Clean(UnitCreatureFamily(unit))
        if type(family) == "string" and Tune.SITUATION_FAMILIES[family] then add(family, Tune.W_NAMED) end
        if rank == "elite" then add("Elite", Tune.W_TYPE) end
        local sub = not named and not extra and self:FoeExtraKey(lower, creatureType, false)
        if sub then add(sub, Tune.W_NAMED) end
        if type(creatureType) == "string" and Tune.SITUATION_TYPES[creatureType] then add(creatureType, Tune.W_TYPE) end

        if type(level) == "number" and type(myLevel) == "number" and level > 0 then
            if level - myLevel >= 3 then
                add("Outlevelled", Tune.W_TYPE)
            elseif level <= GreyLevel(myLevel) then
                add("Trivial", Tune.W_TYPE)
            end
        end
    end

    -- Your own state
    local hp = Fraction(UnitHealth("player"), UnitHealthMax("player"))
    if hp and hp < 0.35 then add("Hurt", Tune.W_STATE) end
    if Clean(UnitPowerType("player")) == 0 then
        local mana = Fraction(UnitPower("player", 0), UnitPowerMax("player", 0))
        if mana and mana < 0.15 then add("LowMana", Tune.W_STATE) end
    end
    if recent.drunkAt and now - recent.drunkAt <= Tune.SITUATION_DRUNK_WINDOW then add("Drunk", Tune.W_STATE) end
    if IsSwimming and Clean(IsSwimming()) then add("Swimming", Tune.W_STATE) end

    -- Where and when
    local _, instanceType = IsInInstance()
    if Clean(instanceType) == "party" then add("Dungeon", Tune.W_PLACE) end
    -- A named boss of this dungeon
    local bossName = unit == "target" and self:DungeonBossAt(unit)
    if bossName then
        add("DungeonBoss", Tune.W_RARE)
        tokens.boss = bossName
    end
    -- Night is a sky thing: not in a dungeon, a cave or a building
    local moment = self:Context()
    if moment.period == "Night" and not moment.indoors then add("Night", Tune.W_PLACE) end

    -- Enemy players: their class, race and faction (the last two for allegiance foe lines)
    local classKey = VsClassKey(unit)
    if classKey and UnitCanAttack("player", unit) then
        add(classKey, Tune.W_NAMED)
        for _, key in ipairs(PlayerFoeKeys(unit)) do add(key, Tune.W_NAMED) end
        local tauntKey = self:TauntKey(unit)
        if tauntKey then add(tauntKey, Tune.W_NAMED) end
    end

    return list, tokens
end

-- Rolls the "react to the world" chance and picks a situation with lines.
-- Returns key, pool, tokens, deckKey or nil.
-- memoryOnly: consider only the memory situations (revenge, grind streak, after death or
-- level-up), which may interrupt even a pull that leads with the spell's own line
function Engine:PickSituation(unit, memoryOnly)
    local chance = self:GetSituationChance()
    if chance <= 0 then return nil end
    local roll = math.random()
    if roll >= math.min(1, chance * 2) then return nil end

    local list, tokens = self:GetSituations(unit)
    local candidates, total = {}, 0
    for _, s in ipairs(list) do
        local pool, deck = self:GetSituationPool(s.key)
        if pool then
            if Tune.MEMORY_SITUATIONS[s.key] then return s.key, pool, tokens, deck end
            if not memoryOnly and roll < chance then
                candidates[#candidates + 1] = { key = s.key, pool = pool, weight = s.weight, deck = deck }
                total = total + s.weight
            end
        end
    end
    if #candidates == 0 then return nil end

    -- Don't remark on the same thing twice in a row when there's anything else to say
    if #candidates > 1 then
        for i, c in ipairs(candidates) do
            if c.key == self.State.LastSituationKey then
                total = total - c.weight
                table.remove(candidates, i)
                break
            end
        end
    end
    local pick = math.random() * total
    for _, c in ipairs(candidates) do
        pick = pick - c.weight
        if pick <= 0 then return c.key, c.pool, tokens, c.deck end
    end
    local last = candidates[#candidates]
    return last.key, last.pool, tokens, last.deck
end

-- A memory situation is used up once it has been said
function Engine:MarkSituationUsed(key, tokens)
    self.State.LastSituationKey = key
    local recent = self:GetRecent()
    if key == "Revenge" then
        recent.killer = nil
        recent.deathUsed = true
    elseif key == "AfterDeath" then
        recent.deathUsed = true
    elseif key == "AfterLevelUp" then
        recent.levelUsed = true
    elseif key == "GrindStreak" and tokens and tokens.mob then
        recent.streakSaid[tokens.mob] = tonumber(tokens.count) or 0
        self:JournalAdd("Grind", { n = tokens.mob, c = tonumber(tokens.count) })
    end
end

-- "Night, Undead, LowMana" (for /mono situations and the Right Now panel). withMissing marks
-- situations that have no lines yet.
function Engine:DescribeSituations(unit, withMissing)
    local list = self:GetSituations(unit)
    if #list == 0 then return "none" end
    local parts = {}
    for _, s in ipairs(list) do
        local text = s.key
        if withMissing and not self:GetSituationPool(s.key) then text = text .. " |cff888888(no lines)|r" end
        parts[#parts + 1] = text
    end
    return table.concat(parts, ", ")
end

---------------------------------------------------------------------------
-- Score-aware rivalry, duel banter and party nemesis warnings (identity/Rivalry.lua)
-- Built on the existing ledgers: Rivals (kills = you killed them, deaths = they killed you,
-- lastZone) and Duels (wins, losses, lastZone). Tokens for these lines come from the
-- targeted player's record, or from State.ScoreTokens while a line about someone who isn't
-- your target is spoken (a spotted nemesis, a party member's warning).
---------------------------------------------------------------------------

Tune.RIVAL_SCORE_SHARE = 0.5      -- rival target lines and call-outs that use the score pools
Tune.NEMESIS_SPOT_COOLDOWN = 300  -- per enemy: one warning every 5 minutes
Tune.NEMESIS_BACKUP_CHANCE = 0.4
Tune.NEMESIS_BACKUP_COOLDOWN = 60
Tune.NEMESIS_SPOT_TIERS = { Nemesis = true, Vendetta = true, Dominance = true }

-- A real recorded zone, or nil ("the wild" is the ledger's placeholder)
local function RecordedZone(zone)
    if type(zone) ~= "string" or zone == "" or zone == "the wild" then return nil end
    return zone
end
Engine.RecordedZone = RecordedZone

-- The pool without lines that use {lastzone} when no zone is known; returns pool, deckSuffix
local function ZoneSafePool(pool, hasZone)
    if hasZone or not UsablePool(pool) then return pool, "" end
    local out = {}
    for _, line in ipairs(pool) do
        if not line:lower():find("{lastzone}", 1, true) then out[#out + 1] = line end
    end
    return out, "_NoZone"
end

local function ScoreTier(mine, theirs)
    if mine > theirs then return "Ahead" end
    if theirs > mine then return "Behind" end
    return "Tied"
end

-- pool, deckKey, tier for a rival with at least one recorded fight (else nil)
function Engine:GetRivalScorePool(rival)
    if type(rival) ~= "table" then return nil end
    local kills, deaths = rival.kills or 0, rival.deaths or 0
    if kills + deaths == 0 then return nil end
    local tier = ScoreTier(kills, deaths)
    local pools = self.Data.RivalScore
    local pool, suffix = ZoneSafePool(type(pools) == "table" and pools[tier], RecordedZone(rival.lastZone) ~= nil)
    if not UsablePool(pool) then return nil end
    return pool, "RivalScore_" .. tier .. suffix, tier
end

-- The duel record for a player name, when you have duelled them at least once
function Engine:GetDuelRecord(name)
    local duels = MonologueCharDB and MonologueCharDB.Duels
    if type(duels) ~= "table" or type(name) ~= "string" then return nil end
    local duel = duels[NormalizeNameKey(StripRealm(name) or name)]
    if type(duel) == "table" and ((duel.wins or 0) + (duel.losses or 0)) > 0 then return duel end
    return nil
end

function Engine:GetDuelBanterPool(duel)
    if type(duel) ~= "table" then return nil end
    local tier = ScoreTier(duel.wins or 0, duel.losses or 0)
    local pools = self.Data.DuelBanter
    local pool, suffix = ZoneSafePool(type(pools) == "table" and pools[tier], RecordedZone(duel.lastZone) ~= nil)
    if not UsablePool(pool) then return nil end
    return pool, "DuelBanter_" .. tier .. suffix, tier
end

-- A sworn enemy targeted or moused over while you're grouped: warn the party (once per enemy
-- every 5 minutes) and tell party members with Monologue (N^name on MONO_RP)
function Engine:CheckNemesisSpot(unit)
    if not (IsInGroup and IsInGroup()) then return end
    if not IsHostilePlayer(unit) or UnitIsDeadOrGhost(unit) then return end
    local name = GetFullPlayerName(unit) or UnitNameAndRealm(unit)
    local rival = name and self:GetRival(name)
    if not rival or not Tune.NEMESIS_SPOT_TIERS[self:GetRivalRecordTier(rival) or ""] then return end
    local key = NormalizeNameKey(StripRealm(name) or name)
    self.State.NemesisSpotAt = self.State.NemesisSpotAt or {}
    local now = GetTime()
    if now - (self.State.NemesisSpotAt[key] or -math.huge) < Tune.NEMESIS_SPOT_COOLDOWN then return end
    self.State.NemesisSpotAt[key] = now

    local display = rival.name or name
    self:SendComm("N^" .. (display:gsub("%^", "")))
    local zone = RecordedZone(rival.lastZone)
    local pool, suffix = ZoneSafePool(self.Data.NemesisSpot, zone ~= nil)
    self:Debug("party: nemesis spotted, " .. display)
    self.State.ScoreTokens = { lastzone = zone, kills = rival.kills, deaths = rival.deaths }
    self:SayPartyLine("NemesisSpot" .. suffix, pool, 1, display)
    self.State.ScoreTokens = nil
end

-- A party member with Monologue spotted their nemesis: maybe back them up
function Engine:HandleNemesisSpotted(ally, rivalName)
    if type(rivalName) ~= "string" or rivalName == "" then return end
    local now = GetTime()
    if now - (self.State.NemesisBackupAt or -math.huge) < Tune.NEMESIS_BACKUP_COOLDOWN then return end
    self:Debug("party: " .. ally .. " spotted their nemesis " .. rivalName)
    self.State.ScoreTokens = { rival = rivalName }
    local spoke = self:SayPartyLine("NemesisBackup", self.Data.NemesisBackup, Tune.NEMESIS_BACKUP_CHANCE, ally)
    self.State.ScoreTokens = nil
    if spoke then self.State.NemesisBackupAt = now end
end

Tune.ZONE_LINE_CHANCE = 0.5

-- Lines written for the zone you're in: a profile's or race pack's ZoneLines[zone] first,
-- then the shared zones/Zones.lua. Returns categoryKey, pool or nil.
function Engine:GetZonePool()
    local zone = Clean(GetRealZoneText())
    if type(zone) ~= "string" or zone == "" then return nil end
    local own = self.ActiveProfile.ZoneLines
    local pool = type(own) == "table" and own[zone] or nil
    if not UsablePool(pool) then pool = self.Data.Zones[zone] end
    if UsablePool(pool) then return "Zone_" .. zone, pool end
    return nil
end

---------------------------------------------------------------------------
-- Dungeons (dungeons/Classic.lua, dungeons/Forever.lua): each 5-man's own lines, mixed with
-- your faction's, race's and class's there and a character sheet's DungeonLines[name].
-- Entering, inside (a layer of pulls, kills, idle and loot), named bosses, the last boss,
-- leaving early, and a memory of your runs (MonologueCharDB.Dungeons).
---------------------------------------------------------------------------

Tune.DUNGEON_LAYER_KINDS = { Combat = true, Kill = true, Idle = true, Loot = true }
Tune.DUNGEON_ENTER_CHANCE = 0.8     -- a line on zoning in for a new run
Tune.DUNGEON_MEMORY_SHARE = 0.4     -- that line is about your runs (first, again, veteran, died here)
Tune.DUNGEON_RUN_GAP = 1800         -- seconds away before coming back counts as a new run
Tune.DUNGEON_PROFILE_SHARE = 0.6    -- a character sheet's own dungeon lines lead this often
Tune.DUNGEON_BOSS_PULL_SHARE = 0.6  -- a boss pull uses the boss's lines this often
Tune.DUNGEON_BOSS_KILL_CHANCE = 0.6
Tune.DUNGEON_DONE_CHANCE = 1
Tune.DUNGEON_LEAVE_CHANCE = 0.5
Tune.DUNGEON_PULL_SHARE = 0.35      -- pull lines inside a known dungeon that are the dungeon's own
Tune.DUNGEON_VICTORY_SHARE = 0.5    -- after an elite fight in a group: the dungeon's line instead of a victory line
Tune.DUNGEON_AMBIENT_CHANCE = 0.25  -- after a fight inside: now and then a line about the place
Tune.DUNGEON_AMBIENT_GAP = 75       -- seconds between those
Tune.DUNGEON_RETRY_WAIT = 15        -- a line held by the quiet gap waits up to this long, then tries again
                                    -- (longer waits mostly land on the next pull and are dropped)

-- "deadmines" for "The Deadmines", "excavationsitewetlands" for "Excavation Site: Wetlands"
function Engine:DungeonNameKey(name)
    if type(name) ~= "string" then return nil end
    local key = name:lower():gsub("^the%s+", ""):gsub("[^%w]", "")
    return key ~= "" and key or nil
end

-- The Data.Dungeons key for an instance or zone name (aliases included), or nil
function Engine:FindDungeon(name)
    local data = self.Data.Dungeons
    if type(data) ~= "table" then return nil end
    local index = self.State.DungeonIndex
    if not index or index.source ~= data then
        index = { source = data, names = {} }
        for key, entry in pairs(data) do
            local k = self:DungeonNameKey(key)
            if k then index.names[k] = key end
            if type(entry) == "table" and type(entry.aliases) == "table" then
                for _, alias in ipairs(entry.aliases) do
                    local a = self:DungeonNameKey(alias)
                    if a then index.names[a] = key end
                end
            end
        end
        self.State.DungeonIndex = index
    end
    local k = self:DungeonNameKey(name)
    return k and index.names[k] or nil
end

-- The name the client reports for this instance (GetInstanceInfo, else the zone), or nil
-- outside a 5-man
function Engine:DungeonInstanceName()
    local _, instanceType = IsInInstance()
    instanceType = Clean(instanceType)
    if instanceType ~= "party" and instanceType ~= "scenario" then return nil end
    local name = GetInstanceInfo and Clean((GetInstanceInfo())) or nil
    if type(name) ~= "string" or name == "" then name = Clean(GetRealZoneText()) end
    return type(name) == "string" and name ~= "" and name or nil
end

-- key, data for the dungeon you're in when it has lines, else nil
function Engine:CurrentDungeon()
    local name = self:DungeonInstanceName()
    if not name then return nil end
    local key = self:FindDungeon(name) or self:FindDungeon(Clean(GetRealZoneText()))
    if not key then return nil end
    return key, self.Data.Dungeons[key]
end

-- Two dungeons behind one name: Lower and Upper Blackrock Spire share one instance name, so
-- a dungeon may list Wings = { Lower = { name, bosses, subzones, Inside, Done, lastBoss }, ... }.
-- The wing you're in: the client's own name for it, else the hall you're standing in, else the
-- last boss you targeted or killed there this visit. Returns wingKey, wing or nil (not known yet).
function Engine:DungeonWing(key, data)
    data = data or (key and self.Data.Dungeons and self.Data.Dungeons[key])
    local wings = type(data) == "table" and data.Wings
    if type(wings) ~= "table" then return nil end
    local reported = { GetInstanceInfo and Clean((GetInstanceInfo())) or false, Clean(GetRealZoneText()) or false }
    local sub = Clean(GetSubZoneText())
    for w, wing in pairs(wings) do
        local wname = type(wing.name) == "string" and wing.name:lower()
        for _, n in ipairs(reported) do
            if wname and type(n) == "string" and n:lower() == wname then return w, wing end
        end
    end
    if type(sub) == "string" and sub ~= "" then
        for w, wing in pairs(wings) do
            if type(wing.subzones) == "table" and wing.subzones[sub] then return w, wing end
        end
    end
    local seen = self.State.DungeonWing
    if type(seen) == "table" and seen.key == key and wings[seen.wing] then return seen.wing, wings[seen.wing] end
    return nil
end

-- A boss seen (targeted or killed) tells you which wing you're in. Moving into the other wing
-- on the same visit is a new run there (LBRS, then UBRS).
function Engine:NoteDungeonWing(key, bossName)
    local data = key and self.Data.Dungeons and self.Data.Dungeons[key]
    local wings = type(data) == "table" and data.Wings
    if type(wings) ~= "table" or type(bossName) ~= "string" then return end
    local lower = bossName:lower()
    for w, wing in pairs(wings) do
        for _, b in ipairs(type(wing.bosses) == "table" and wing.bosses or {}) do
            if type(b) == "string" and b:lower() == lower then
                self.State.DungeonWing = { key = key, wing = w }
                local rec = self:DungeonRecord(key)
                if rec.wing and rec.wing ~= w then
                    rec.runs = (tonumber(rec.runs) or 0) + 1
                    rec.killed, rec.cleared, rec.runDeaths = {}, nil, 0
                    self:Debug("dungeon: " .. key .. ", now in " .. tostring(wing.name) .. " (run " .. rec.runs .. ")")
                end
                rec.wing = w
                return
            end
        end
    end
end

-- Per-character run memory for a dungeon
function Engine:DungeonRecord(key)
    MonologueCharDB.Dungeons = type(MonologueCharDB.Dungeons) == "table" and MonologueCharDB.Dungeons or {}
    local rec = MonologueCharDB.Dungeons[key]
    if type(rec) ~= "table" then
        rec = { runs = 0, killed = {} }
        MonologueCharDB.Dungeons[key] = rec
    end
    rec.killed = type(rec.killed) == "table" and rec.killed or {}
    return rec
end

-- The sub-pools for a moment in the current (or given) dungeon: a character sheet's own,
-- the dungeon's, and for Inside/Enter your faction's, race's and class's there.
-- Returns key, subs ({ deckKey, pool, label } list) or nil.
-- One dungeon remark at a time for the whole group. Every Monologue user tells the group
-- which line they just said (S^hash); a line from this dungeon's pools (or a sheet's lines
-- for it) holds back everyone's lines of the same kind for Tune.DUNGEON_GROUP_GAP seconds,
-- so five people don't all remark on the same wail. Kinds: Enter, Done, Leave, Boss (boss
-- pulls and kills) and Inside (everything else).
Tune.DUNGEON_GROUP_GAP = 60
function Engine:DungeonLineKinds(key)
    local cache = self.DungeonHashCache
    if cache and cache.key == key then return cache.kinds end
    local kinds = {}
    local function note(line, kind)
        local hash = type(line) == "string" and LineHash(line)
        if hash then kinds[hash] = kinds[hash] or kind end
    end
    local function walk(t, kind, depth)
        if depth > 4 then return end
        for field, v in pairs(t) do
            if type(v) == "string" then
                note(v, kind)
            elseif type(v) == "table" then
                walk(v, (field == "Kill" and kind == "Boss") and "BossKill" or kind, depth + 1)
            end
        end
    end
    local function kindOf(field)
        if field == "Enter" or field == "Done" or field == "Leave" then return field end
        if field:find("^Lore") then return "Enter" end
        if field == "Bosses" then return "Boss" end
        return "Inside"
    end
    local function addData(data)
        if type(data) ~= "table" then return end
        for field, v in pairs(data) do
            if type(v) == "table" then walk(v, kindOf(field), 1) end
        end
    end
    addData(self.Data.Dungeons and self.Data.Dungeons[key])
    for _, profile in pairs(self.Data.Profiles or {}) do
        local own = type(profile) == "table" and profile.DungeonLines
        addData(type(own) == "table" and own[key] or nil)
    end
    local shared = self.Data.DungeonShared
    if type(shared) == "table" then
        for _, field in ipairs({ "Boss", "BossKill", "Done", "Leave" }) do
            if type(shared[field]) == "table" then walk(shared[field], field, 1) end
        end
    end
    for kind, openers in pairs(self:DungeonTalk(key).openers) do
        for _, line in ipairs(openers) do note(line, kind) end
    end
    self.DungeonHashCache = { key = key, kinds = kinds }
    return kinds
end

-- A dungeon's conversations (Data.DungeonTalk[key]): { openers = { Inside = { lines } },
-- answers = { [hash of the opener] = { its answers } } }. An opener already in the dungeon's
-- own pools isn't added twice.
function Engine:DungeonTalk(key)
    local cache = self.DungeonTalkCache
    if cache and cache.key == key then return cache end
    cache = { key = key, openers = {}, answers = {} }
    local talk = self.Data.DungeonTalk and self.Data.DungeonTalk[key]
    local data = self.Data.Dungeons and self.Data.Dungeons[key] or {}
    for kind, list in pairs(type(talk) == "table" and talk or {}) do
        local have = {}
        for _, line in ipairs(type(data[kind]) == "table" and data[kind] or {}) do have[line] = true end
        -- A wing's own lines (Engine:DungeonWing) open their conversations only in that wing
        for _, wing in pairs(type(data.Wings) == "table" and data.Wings or {}) do
            for _, line in ipairs(type(wing[kind]) == "table" and wing[kind] or {}) do have[line] = true end
        end
        local openers = {}
        for _, entry in ipairs(type(list) == "table" and list or {}) do
            local opener = type(entry) == "table" and entry[1]
            local hash = type(opener) == "string" and LineHash(opener)
            if hash and #entry >= 2 then
                if not have[opener] then openers[#openers + 1] = opener end
                local answers = {}
                for i = 2, #entry do answers[#answers + 1] = entry[i] end
                cache.answers[hash] = answers
            end
        end
        cache.openers[kind] = openers
    end
    self.DungeonTalkCache = cache
    return cache
end

-- A line was said (by me, or a group member's S^hash): a dungeon line starts the group gap
function Engine:NoteDungeonLine(hash)
    if not (IsInGroup and IsInGroup()) then return end
    local key = self:CurrentDungeon()
    if not key then return end
    local kind = self:DungeonLineKinds(key)[hash]
    if not kind then return end
    if kind == "BossKill" then kind = "Boss" end
    local said = self.State.GroupDungeonAt
    if type(said) ~= "table" or said.key ~= key then
        said = { key = key }
        self.State.GroupDungeonAt = said
    end
    said[kind] = GetTime()
end

-- True while someone in the group made a dungeon remark of this kind in the last minute
function Engine:DungeonGroupQuiet(kind, key)
    if not (IsInGroup and IsInGroup()) then return false end
    local said = self.State.GroupDungeonAt
    if type(said) ~= "table" or said.key ~= (key or self:CurrentDungeon()) then return false end
    local group = (kind == "Enter" or kind == "Done" or kind == "Leave" or kind == "Boss") and kind or "Inside"
    local at = said[group]
    return at ~= nil and GetTime() - at < Tune.DUNGEON_GROUP_GAP
end

function Engine:DungeonSubs(kind, key)
    if not key and self:DungeonGroupQuiet(kind) then
        self:DungeonStat(string.lower(kind), "someone in the group just made a remark like it")
        return nil
    end
    local data
    if key then data = self.Data.Dungeons and self.Data.Dungeons[key] else key, data = self:CurrentDungeon() end
    if not key or type(data) ~= "table" then return nil end
    local subs = {}
    local function add(deck, pool, label)
        if UsablePool(pool) then subs[#subs + 1] = { deck, pool, label } end
    end
    local own = self.ActiveProfile.DungeonLines
    own = type(own) == "table" and own[key] or nil
    if type(own) == "table" then add("DungeonOwn_" .. key .. "_" .. kind, own[kind], "character sheet in " .. key) end
    add("Dungeon_" .. key .. "_" .. kind, data[kind], key)
    local wingKey, wing = self:DungeonWing(key, data)
    if wing then add("Dungeon_" .. key .. "_" .. wingKey .. "_" .. kind, wing[kind], tostring(wing.name)) end
    add("DungeonTalk_" .. key .. "_" .. kind, self:DungeonTalk(key).openers[kind], key .. " (conversation)")
    if kind == "Inside" or kind == "Enter" then
        local faction = Clean(UnitFactionGroup("player"))
        if faction == "Alliance" or faction == "Horde" then add("Dungeon_" .. key .. "_" .. faction, data[faction], key .. " (" .. faction .. ")") end
        local raceFile = self.ActiveContext and self.ActiveContext.race
        if raceFile and type(data.Races) == "table" then add("Dungeon_" .. key .. "_" .. raceFile, data.Races[raceFile], key .. " (" .. raceFile .. ")") end
        local _, classFile = UnitClass("player")
        classFile = Clean(classFile)
        if classFile and type(data.Classes) == "table" then add("Dungeon_" .. key .. "_" .. classFile, data.Classes[classFile], key .. " (" .. classFile .. ")") end
    end
    if #subs == 0 then return nil end
    return key, subs
end

-- One pool for a dungeon moment: a character sheet's own lines lead (DUNGEON_PROFILE_SHARE),
-- else everything combined. Returns deckKey, pool or nil.
function Engine:DungeonPool(kind, key)
    local dungeonKey, subs = self:DungeonSubs(kind, key)
    if not dungeonKey then return nil end
    if subs[1][1]:find("^DungeonOwn_") and (#subs == 1 or math.random() < Tune.DUNGEON_PROFILE_SHARE) then
        return subs[1][1], subs[1][2]
    end
    if #subs == 1 then return subs[1][1], subs[1][2] end
    local combined = {}
    for _, sub in ipairs(subs) do
        for _, line in ipairs(sub[2]) do combined[#combined + 1] = line end
    end
    return "Dungeon_" .. dungeonKey .. "_" .. kind .. "_Mix", combined
end

-- A named boss of the dungeon you're in: name, entry (its pull lines; Kill = kill lines), or nil
function Engine:DungeonBossAt(unit)
    if not (unit and UnitExists(unit)) or UnitIsPlayer(unit) then return nil end
    local key, data = self:CurrentDungeon()
    if not key or type(data.Bosses) ~= "table" then return nil end
    local name = Clean(UnitName(unit))
    if type(name) ~= "string" then return nil end
    local entry = data.Bosses[name]
    if entry == nil then
        local lower = name:lower()
        for bossName, bossEntry in pairs(data.Bosses) do
            if bossName:lower() == lower then name, entry = bossName, bossEntry; break end
        end
    end
    if entry == nil then return nil end
    self:NoteDungeonWing(key, name)
    return name, type(entry) == "table" and entry or {}
end

-- Pull lines for a boss: its own, else the shared ones naming it. deckKey, pool, tokens or nil
function Engine:DungeonBossPull(unit)
    local name, entry = self:DungeonBossAt(unit)
    if not name then return nil end
    if self:DungeonGroupQuiet("Boss") then
        self:DungeonStat("boss pull", "someone in the group just spoke about this boss")
        return nil
    end
    local tokens = { boss = name, dungeon = self:CurrentDungeon() }
    if UsablePool(entry) then return "Boss_" .. name, entry, tokens end
    local shared = self.Data.DungeonShared and self.Data.DungeonShared.Boss
    if UsablePool(shared) then return "DungeonShared_Boss", shared, tokens end
    return nil
end

-- Dungeon line tracker (/mono dungeon): what each kind of dungeon line tried this visit and
-- what happened to it, so it's easy to see whether they fire and what holds them back
function Engine:DungeonStat(what, outcome, line)
    local key = self:CurrentDungeon()
    if not key then return end
    local stats = self.State.DungeonStats
    if type(stats) ~= "table" or stats.key ~= key then
        stats = { key = key, counts = {}, recent = {} }
        self.State.DungeonStats = stats
    end
    local id = what .. ": " .. outcome
    stats.counts[id] = (stats.counts[id] or 0) + 1
    if line then
        table.insert(stats.recent, 1, what .. " - " .. outcome .. ": " .. line)
        if #stats.recent > 6 then table.remove(stats.recent) end
    end
    self:Debug("dungeon " .. id .. (line and (": " .. line) or ""))
end

-- Says a dungeon line in the background with {boss}, {dungeon} and {killer} filled in.
-- what: "enter", "after fight", "victory", "boss kill", ... for the tracker. A line held back
-- by the quiet gap (global breath) tries once more when the gap ends, if the moment still fits.
function Engine:SayDungeonLine(deckKey, pool, chance, tokens, party, what, retried)
    if not UsablePool(pool) then return false end
    what = what or "line"
    local canSpeak, reason = self:CanSpeak(deckKey)
    if not canSpeak then
        local wait = (self.Cooldowns.GlobalBreath or 0) - GetTime()
        if reason == "breath" and not retried and wait > 0 and wait <= Tune.DUNGEON_RETRY_WAIT then
            self:DungeonStat(what, "waiting " .. math.ceil(wait) .. "s for the quiet gap")
            local key = self:CurrentDungeon()
            Engine:After(wait + 0.5, function()
                if UnitAffectingCombat("player") or Engine:CurrentDungeon() ~= key then
                    Engine:DungeonStat(what, "dropped: the moment passed")
                    return
                end
                Engine:SayDungeonLine(deckKey, pool, chance, tokens, party, what, true)
            end)
        else
            self:DungeonStat(what, "held back (" .. tostring(reason) .. ")")
        end
        return false
    end
    self.State.SituationTokens = tokens
    self.State.PendingTag = "dungeon:" .. what
    local before = self.State.Pending
    local ok, spoke
    if party then
        ok, spoke = self:Try("SayPartyLine", self.SayPartyLine, self, deckKey, pool, chance, nil, "dungeon")
    else
        ok, spoke = self:Try("SayIdentityMoment", self.SayIdentityMoment, self, deckKey, pool, chance)
    end
    self.State.SituationTokens = nil
    self.State.PendingTag = nil
    spoke = ok and spoke
    if spoke then
        local pending = self.State.Pending
        local queued = pending ~= before and pending and pending.tag == "dungeon:" .. what
        self:DungeonStat(what, queued and "waiting for your next key press" or "said",
            queued and (pending.sayText or pending.text) or nil)
    else
        self:DungeonStat(what, "chance roll missed")
    end
    return spoke
end

-- Lore on the way in (dungeons/Lore.lua): the people and history behind the place. Lore
-- for everyone, LoreAlliance / LoreHorde for your faction, and a character sheet's own
-- DungeonLines[key].Lore. Said instead of the usual entry line, most often on your first
-- runs (you're seeing it for the first time), now and then later.
-- Returns deckKey, pool or nil.
Tune.DUNGEON_LORE_CHANCE = { first = 0.5, early = 0.3, veteran = 0.15 }   -- runs 1-2, 3-9, 10+
function Engine:DungeonLorePool(key, runs)
    local data = self.Data.Dungeons and self.Data.Dungeons[key]
    if type(data) ~= "table" then return nil end
    local shares = Tune.DUNGEON_LORE_CHANCE
    runs = tonumber(runs) or 1
    local chance = runs <= 2 and shares.first or (runs >= 10 and shares.veteran or shares.early)
    if math.random() >= chance then return nil end
    local combined = {}
    local function add(pool)
        if UsablePool(pool) then
            for _, line in ipairs(pool) do combined[#combined + 1] = line end
        end
    end
    add(data.Lore)
    local faction = Clean(UnitFactionGroup("player"))
    if faction == "Alliance" or faction == "Horde" then add(data["Lore" .. faction]) end
    local own = self.ActiveProfile.DungeonLines
    own = type(own) == "table" and own[key] or nil
    if type(own) == "table" then add(own.Lore) end
    if #combined == 0 or not self:AnyLineAvailable(combined) then return nil end
    return "Dungeon_" .. key .. "_Lore", combined
end

-- Zoning in: a new run gets a line (the dungeon's, or one about your runs); coming back in
-- the same run (after a wipe) only remarks on what killed you
function Engine:OnDungeonEnter(key, silent)
    self.State.DungeonWing = nil
    local rec = self:DungeonRecord(key)
    local now = time()
    local newRun = now - (tonumber(rec.lastAt) or 0) >= Tune.DUNGEON_RUN_GAP
    rec.lastAt = now
    if silent then
        if newRun then
            rec.runs = (tonumber(rec.runs) or 0) + 1
            rec.killed, rec.cleared, rec.runDeaths, rec.wing = {}, nil, 0, nil
        end
        return
    end
    local memory = self.Data.DungeonMemory or {}
    local tokens = { dungeon = key, killer = rec.diedTo }
    self:Debug("dungeon: " .. key .. (newRun and (" (run " .. ((rec.runs or 0) + 1) .. ")") or " (same run)"))
    if not newRun then
        if rec.diedTo and self:SayDungeonLine("DungeonMemory_Retry", memory.Retry, 0.7, tokens, nil, "back after a wipe") then rec.diedTo = nil end
        return
    end
    rec.runs = (tonumber(rec.runs) or 0) + 1
    rec.killed, rec.cleared, rec.runDeaths, rec.wing = {}, nil, 0, nil
    -- The group zones in together: one entry remark is enough
    if self:DungeonGroupQuiet("Enter", key) then
        self:DungeonStat("entering", "someone in the group just made a remark like it")
        return
    end
    local deckKey, pool = self:DungeonPool("Enter", key)
    local diedHere = rec.diedTo and UsablePool(memory.DiedHere)
    -- A bit of the place's history, most often on your first runs
    local loreKey, lorePool
    if not diedHere and pool then loreKey, lorePool = self:DungeonLorePool(key, rec.runs) end
    if lorePool then
        deckKey, pool = loreKey, lorePool
    else
        local memKey, memPool
        if diedHere then
            memKey, memPool = "DungeonMemory_DiedHere", memory.DiedHere
        elseif rec.runs == 1 then
            memKey, memPool = "DungeonMemory_First", memory.First
        elseif rec.runs >= 10 then
            memKey, memPool = "DungeonMemory_Veteran", memory.Veteran
        elseif rec.runs >= 3 then
            memKey, memPool = "DungeonMemory_Again", memory.Again
        end
        if UsablePool(memPool) and (not pool or math.random() < Tune.DUNGEON_MEMORY_SHARE) then
            deckKey, pool = memKey, memPool
            if memKey == "DungeonMemory_DiedHere" then rec.diedTo = nil end
        end
    end
    if not pool then deckKey, pool = "World_DungeonEnter", self.Data.WorldMoments.DungeonEnter end
    self:SayDungeonLine(deckKey, pool, Tune.DUNGEON_ENTER_CHANCE, tokens, nil, "entering")
end

-- Zoning out before the last boss: now and then a line. Returns true if it spoke.
function Engine:OnDungeonLeave(key)
    local rec = self:DungeonRecord(key)
    rec.lastAt = time()
    local j = self:GetJournal()
    if j and type(j.adventures) == "table" then
        for i = #j.adventures, 1, -1 do
            local a = j.adventures[i]
            if a.k == "dungeon" and a.z == key then
                if not a.cleared then a.left = true end
                break
            end
        end
    end
    if rec.cleared or UnitIsDeadOrGhost("player") then return false end
    local data = self.Data.Dungeons and self.Data.Dungeons[key]
    local own = type(data) == "table" and data.Leave or nil
    local pool = UsablePool(own) and own or (self.Data.DungeonShared and self.Data.DungeonShared.Leave)
    return self:SayDungeonLine("DungeonLeave_" .. (UsablePool(own) and key or "Shared"), pool, Tune.DUNGEON_LEAVE_CHANCE, { dungeon = key })
end

-- A boss down (ENCOUNTER_END, or a boss you pulled dead on your target): its kill line, or
-- the dungeon's Done line for the last boss. In a group only the group's speaker says it.
-- Returns true when the kill was a dungeon boss (handled, spoken or not).
function Engine:OnDungeonBossDown(name)
    if type(name) ~= "string" or name == "" or not MonologueCharDB then return false end
    local key, data = self:CurrentDungeon()
    if not key then return false end
    self:NoteDungeonWing(key, name)
    local rec = self:DungeonRecord(key)
    local lower = name:lower()
    if rec.killed[lower] then return true end
    rec.killed[lower] = true
    local entry
    for bossName, bossEntry in pairs(type(data.Bosses) == "table" and data.Bosses or {}) do
        if bossName:lower() == lower then name, entry = bossName, bossEntry; break end
    end
    local isLast = false
    local _, wing = self:DungeonWing(key, data)
    local lastBoss = (wing and wing.lastBoss) or data.lastBoss
    for _, lastName in ipairs(type(lastBoss) == "table" and lastBoss or { lastBoss }) do
        if type(lastName) == "string" and lastName:lower() == lower then isLast = true end
    end
    if isLast then rec.cleared = true end
    -- The journal (stories at the campfire)
    self:JournalAdd("BossKill", { n = name, z = key })
    if isLast then
        self:JournalAdd("DungeonClear", { z = key, n = name })
        if (tonumber(rec.runDeaths) or 0) >= 2 then self:JournalAdd("Wipe", { z = key, c = rec.runDeaths }) end
    end
    local grouped = IsInGroup and IsInGroup()
    if UnitIsDeadOrGhost("player") or (grouped and not self:IsGroupSpeaker()) then
        self:DungeonStat(isLast and "last boss" or "boss kill", "another Monologue user speaks for the group")
        return true
    end
    local shared = self.Data.DungeonShared or {}
    local deckKey, pool, chance
    if isLast then
        deckKey, pool = self:DungeonPool("Done", key)
        if not pool then deckKey, pool = "DungeonShared_Done", shared.Done end
        chance = Tune.DUNGEON_DONE_CHANCE
    else
        local own = type(entry) == "table" and entry.Kill or nil
        if UsablePool(own) then deckKey, pool = "BossKill_" .. name, own else deckKey, pool = "DungeonShared_BossKill", shared.BossKill end
        chance = Tune.DUNGEON_BOSS_KILL_CHANCE
    end
    self:Debug("dungeon: " .. name .. " down" .. (isLast and " (last boss)" or ""))
    if self:SayDungeonLine(deckKey, pool, chance, { boss = name, dungeon = key }, grouped, isLast and "last boss" or "boss kill") and grouped then
        self:SendComm("W")
    end
    return true
end

-- After a fight inside a dungeon you know (and not after a boss): now and then a line about
-- the place, so the dungeon is heard between pulls too. Returns true if one was queued.
function Engine:TryDungeonAmbient()
    if UnitIsDeadOrGhost("player") then return false end
    local key = self:CurrentDungeon()
    if not key then return false end
    local now = GetTime()
    if now - (self.State.DungeonAmbientAt or -math.huge) < Tune.DUNGEON_AMBIENT_GAP then
        self:DungeonStat("after fight", "too soon after the last one")
        return false
    end
    if math.random() >= Tune.DUNGEON_AMBIENT_CHANCE then
        self:DungeonStat("after fight", "not this fight (" .. math.floor(Tune.DUNGEON_AMBIENT_CHANCE * 100) .. "% chance)")
        return false
    end
    local deckKey, pool = self:DungeonPool("Inside")
    if not pool then return false end
    local grouped = IsInGroup and IsInGroup()
    if grouped and not self:IsGroupSpeaker() then
        self:DungeonStat("after fight", "another Monologue user speaks for the group")
        return false
    end
    self.State.DungeonAmbientAt = now
    return self:SayDungeonLine(deckKey, pool, 1, { dungeon = key }, grouped, "after fight")
end

-- For /mono dungeon and the bug report
function Engine:DescribeDungeon()
    local name = self:DungeonInstanceName()
    if not name then return "Not in a dungeon." end
    local key, data = self:CurrentDungeon()
    if not key then return "In '" .. name .. "': no lines for this dungeon yet (tell us the name)." end
    local rec = MonologueCharDB and type(MonologueCharDB.Dungeons) == "table" and MonologueCharDB.Dungeons[key] or {}
    local bosses = 0
    for _ in pairs(type(data.Bosses) == "table" and data.Bosses or {}) do bosses = bosses + 1 end
    local lore = 0
    for _, field in ipairs({ "Lore", "LoreAlliance", "LoreHorde" }) do
        lore = lore + (type(data[field]) == "table" and #data[field] or 0)
    end
    local wingKey, wing = self:DungeonWing(key, data)
    local where = Clean(GetSubZoneText())
    local wingText = ""
    if type(data.Wings) == "table" then
        wingText = " Wing: " .. (wing and tostring(wing.name) or "not known yet (target or kill a boss)")
            .. (type(where) == "string" and where ~= "" and (", in " .. where) or "") .. "."
    end
    return string.format("In '%s' -> %s: %d entry, %d lore, %d inside, %d done lines, %d named bosses. Runs: %d%s.%s",
        name, key, type(data.Enter) == "table" and #data.Enter or 0, lore, type(data.Inside) == "table" and #data.Inside or 0,
        type(data.Done) == "table" and #data.Done or 0, bosses, tonumber(rec.runs) or 0, rec.cleared and " (cleared)" or "", wingText)
end

---------------------------------------------------------------------------
-- Journal and stories (situations/Stories.lua). Each character keeps a journal of what
-- happened on the road (MonologueCharDB.Journal): dungeon clears and bosses, deaths, close
-- calls, rares, elites, level milestones, long grinds, new places and PvP wins. At a campfire
-- or an inn a popup offers to tell a 2-3 line story from it (also the keybind and /mono story),
-- one line per click or key press, and another Monologue user in the group may answer.
---------------------------------------------------------------------------

Tune.JOURNAL_MAX = 80
Tune.JOURNAL_KEEP = { DungeonClear = true, Level = true }   -- never dropped by the cap
Tune.STORY_WEIGHTS = { DungeonClear = 5, Wipe = 5, BossKill = 3, CloseCall = 4, Rare = 4, Level = 4,
    PvPWin = 4, Death = 3, Elite = 2, Grind = 2, Place = 2 }
Tune.STORY_TOLD_GAP = 86400        -- a story told in the last day is rarely picked again
Tune.STORY_ORIGIN_SHARE = 0.2      -- a character sheet's Origin tales
Tune.STORY_STEP_TIMEOUT = 60       -- an unfinished story ends after this long
Tune.STORY_ANSWER_CHANCE = 0.7
Tune.STORY_INVITE_TTL = 90
Tune.STORY_FIRE_TIME = 180         -- lighting a campfire counts as "at the fire" this long
Tune.STORY_INN_DELAY = 15          -- seconds at an inn before the popup offers a story
Tune.STORY_FIRE_SPELLS = { ["basic campfire"] = true }
Tune.STORY_FIRE_BUFFS = { "Cozy Fire", "Campfire" }
Tune.STORY_LEVELS = { [10] = true, [20] = true, [30] = true, [40] = true, [50] = true, [60] = true }
Tune.CLOSE_CALL_HP = 0.10

function Engine:GetJournal()
    if not MonologueCharDB then return nil end
    local j = MonologueCharDB.Journal
    if type(j) ~= "table" then j = {}; MonologueCharDB.Journal = j end
    j.entries = type(j.entries) == "table" and j.entries or {}
    j.zones = type(j.zones) == "table" and j.zones or {}
    j.told = type(j.told) == "table" and j.told or {}
    j.nextId = tonumber(j.nextId) or 1
    if j.adventures == nil then self:Try("RebuildAdventures", self.RebuildAdventures, self, j) end
    -- "Told" marks only for entries still in the journal (once per session)
    if not self.State.JournalPruned then
        self.State.JournalPruned = true
        local live = {}
        for _, e in ipairs(j.entries) do live[e.id] = true end
        for id in pairs(j.told) do if not live[id] then j.told[id] = nil end end
    end
    return j
end

-- Adds (or freshens) a journal entry. The same kind + name + place is one entry with a count.
-- fields: n = name, z = place, c = count; level and time are filled in. Returns the entry.
function Engine:JournalAdd(kind, fields)
    local j = self:GetJournal()
    if not j or type(kind) ~= "string" then return nil end
    fields = fields or {}
    local level = Clean(UnitLevel("player"))
    local z = fields.z
    if not z then
        z = self:CurrentDungeon() or Clean(GetRealZoneText())
        z = type(z) == "string" and z ~= "" and z or nil
    end
    for _, e in ipairs(j.entries) do
        if e.k == kind and e.n == fields.n and e.z == z then
            e.t, e.l = time(), level
            e.c = fields.c or ((tonumber(e.c) or 1) + 1)
            self:Try("AdventureNote", self.AdventureNote, self, kind, fields, z)
            return e
        end
    end
    local e = { id = j.nextId, k = kind, t = time(), z = z, n = fields.n, l = level, c = fields.c }
    j.nextId = j.nextId + 1
    j.entries[#j.entries + 1] = e
    local i = 1
    while #j.entries > Tune.JOURNAL_MAX and i <= #j.entries do
        if Tune.JOURNAL_KEEP[j.entries[i].k] then i = i + 1 else table.remove(j.entries, i) end
    end
    -- Only kept kinds left and still too many: the oldest go anyway
    while #j.entries > Tune.JOURNAL_MAX do table.remove(j.entries, 1) end
    self:Debug("journal: " .. kind .. " " .. tostring(fields.n or "") .. " @ " .. tostring(z))
    self:Try("AdventureNote", self.AdventureNote, self, kind, fields, z)
    return e
end

-- "earlier today", "a few days back", "last week", "a while ago" or "ages ago"
function Engine:JournalWhen(t)
    local age = time() - (tonumber(t) or time())
    if age < 86400 then return "earlier today" end
    if age < 4 * 86400 then return "a few days back" end
    if age < 14 * 86400 then return "last week" end
    if age < 60 * 86400 then return "a while ago" end
    return "ages ago"
end

Tune.JOURNAL_WORDS = {
    DungeonClear = "cleared %z", BossKill = "beat %n in %z", Death = "died to %n in %z",
    Wipe = "came back from a wipe in %z", CloseCall = "barely survived %n in %z", Rare = "killed %n, a rare, in %z",
    Elite = "took down %n in %z", Level = "reached level %l", Grind = "killed %c of %n in %z",
    Place = "first saw %z", PvPWin = "beat %n in %z", PvPLoss = "lost to %n in %z", Loot = "found %n in %z",
}

-- The last `count` entries in plain words, newest first (for /mono journal)
function Engine:DescribeJournal(count)
    local j = self:GetJournal()
    local out = {}
    if not j then return out end
    for i = #j.entries, math.max(1, #j.entries - (count or 15) + 1), -1 do
        local e = j.entries[i]
        local text = (Tune.JOURNAL_WORDS[e.k] or e.k):gsub("%%(%a)", function(f)
            local v = (f == "z" and e.z) or (f == "n" and e.n) or (f == "l" and e.l) or (f == "c" and e.c)
            return tostring(v or "?")
        end)
        local times = (tonumber(e.c) or 1) > 1 and e.k ~= "Grind" and e.k ~= "PvPWin" and (" (x" .. e.c .. ")") or ""
        out[#out + 1] = self:JournalWhen(e.t) .. ": " .. text .. times .. (e.l and e.k ~= "Level" and (" at level " .. e.l) or "")
    end
    return out
end

---------------------------------------------------------------------------
-- Adventures: each dungeon run, or a day out in one zone, is one adventure with what really
-- happened in it (who was with you, deaths, wipes, close calls, bosses in order, the clear,
-- rare finds, loot, levels, PvP). Stories are assembled from an adventure: a setup line, its
-- most dramatic moment, and how it ended (situations/Stories.lua: Data.StoryParts).
---------------------------------------------------------------------------

Tune.ADVENTURE_MAX = 30
Tune.ADVENTURE_LIST_MAX = 4      -- names kept per list (bosses, deaths, loot...)
Tune.ADVENTURE_SHARE = 0.85      -- stories told from an adventure (else a single-event tale)
Tune.STORY_HOOK_CHANCE = 0.7     -- "Gather round..." before the setup
Tune.STORY_TURN_BEAT = 0.7       -- a second thing that happened, as the turn
Tune.STORY_TURN_CHANCE = 0.6     -- else a turn line ("But we got up.") this often
Tune.STORY_CODA_CHANCE = 0.6     -- a last word after the ending

-- The adventure you're on now: this dungeon run, or today out in this zone. create = true
-- starts one if there isn't one.
function Engine:CurrentAdventure(create, zone)
    local j = self:GetJournal()
    if not j then return nil end
    j.adventures = type(j.adventures) == "table" and j.adventures or {}
    local dungeon = self:CurrentDungeon()
    local kind = dungeon and "dungeon" or "road"
    local z = zone or dungeon or Clean(GetRealZoneText())
    if type(z) ~= "string" or z == "" then return nil end
    local day = math.floor(time() / 86400)
    local runId
    if dungeon then runId = tonumber(self:DungeonRecord(dungeon).runs) end
    for i = #j.adventures, math.max(1, #j.adventures - 5), -1 do
        local a = j.adventures[i]
        if a.k == kind and a.z == z and ((kind == "dungeon" and a.run == runId) or (kind == "road" and a.day == day)) then
            return a
        end
    end
    if not create then return nil end
    local a = { id = j.nextId, k = kind, z = z, t0 = time(), t1 = time(), day = day, run = runId,
        l = Clean(UnitLevel("player")), party = {} }
    j.nextId = j.nextId + 1
    j.adventures[#j.adventures + 1] = a
    while #j.adventures > Tune.ADVENTURE_MAX do table.remove(j.adventures, 1) end
    return a
end

local function AddUnique(list, value)
    if type(value) ~= "string" or value == "" then return end
    for _, v in ipairs(list) do if v == value then return end end
    if #list < Tune.ADVENTURE_LIST_MAX then list[#list + 1] = value end
end

-- Who's with you: up to three group members' names
function Engine:AdventureParty(a)
    if not (IsInGroup and IsInGroup()) then
        if a.grouped == nil then a.grouped = false end
        return
    end
    a.grouped = true
    for i = 1, 4 do
        local unit = "party" .. i
        if UnitExists(unit) and UnitIsPlayer(unit) then
            local name = ShortName(Clean(UnitName(unit)))
            if name and #a.party < 3 then AddUnique(a.party, name) end
        end
    end
end

-- A journal event also goes into the adventure it happened in
function Engine:AdventureNote(kind, fields, z)
    if kind == "Place" then
        local a = self:CurrentAdventure(true, z)
        if a then a.first = true end
        return
    end
    local a = self:CurrentAdventure(true)
    if not a then return end
    a.t1 = time()
    self:AdventureParty(a)
    local function list(key) a[key] = type(a[key]) == "table" and a[key] or {}; return a[key] end
    local n = fields.n
    if kind == "BossKill" then AddUnique(list("bosses"), n)
    elseif kind == "DungeonClear" then a.cleared, a.lastboss = true, n
    elseif kind == "Wipe" then a.wipes = tonumber(fields.c) or 1
    elseif kind == "Death" then AddUnique(list("deaths"), n); a.deathCount = (a.deathCount or 0) + 1
    elseif kind == "CloseCall" then AddUnique(list("close"), n)
    elseif kind == "Rare" then AddUnique(list("rares"), n)
    elseif kind == "Elite" then AddUnique(list("elites"), n)
    elseif kind == "Level" then a.level = n
    elseif kind == "Grind" then a.grind, a.grindCount = n, tonumber(fields.c)
    elseif kind == "PvPWin" then AddUnique(list("pvp"), n)
    elseif kind == "Loot" then AddUnique(list("loot"), n)
    elseif kind == "AllyDeath" then
        AddUnique(list("allyDeaths"), n)
        if fields.by and not a.allyKiller then a.allyKiller = fields.by end
    elseif kind == "Rez" then a.rezBy = n
    elseif (kind == "Rescued" or kind == "Rescue") and type(n) == "string" then
        -- Who took things off you (Rescued), and who you took things off (Rescue): counts by name
        local key = kind == "Rescued" and "rescuers" or "rescuees"
        a[key] = type(a[key]) == "table" and a[key] or {}
        a[key][n] = (tonumber(a[key][n]) or 0) + 1
    end
end

-- The name in a count table (adventure rescuers or rescuees) with the most, and that count
function Engine:TopCount(counts)
    local best, most = nil, 0
    for name, n in pairs(type(counts) == "table" and counts or {}) do
        n = tonumber(n) or 0
        if n > most or (n == most and best and name < best) then best, most = name, n end
    end
    return best, most
end

-- CHAT_MSG_LOOT for you: rare, epic and legendary items go in the adventure
Tune.STORY_LOOT_COLORS = { ["0070dd"] = true, ["a335ee"] = true, ["ff8000"] = true }
function Engine:NoteStoryLoot(message)
    local color, name = message:match("|cff(%x%x%x%x%x%x)|Hitem:[^|]*|h%[([^%]]+)%]|h")
    if color and Tune.STORY_LOOT_COLORS[color:lower()] then
        self:JournalAdd("Loot", { n = name })
        self:Try("MoodEvent", self.MoodEvent, self, "loot")
    end
end

-- How many story-worthy things happened in an adventure
function Engine:AdventureWeight(a)
    local w = 0
    for _, key in ipairs({ "bosses", "deaths", "close", "rares", "elites", "pvp", "loot", "allyDeaths" }) do
        if type(a[key]) == "table" then w = w + #a[key] end
    end
    if a.cleared then w = w + 2 end
    if a.wipes then w = w + 2 end
    if a.level then w = w + 1 end
    if a.grind then w = w + 1 end
    if a.first then w = w + 1 end
    if a.rezBy then w = w + 1 end
    if select(2, self:TopCount(a.rescuers)) >= 2 then w = w + 1 end
    if select(2, self:TopCount(a.rescuees)) >= 2 then w = w + 1 end
    return w
end

-- Counts in stories read as words: 2 -> "two" ({count}) and "twice" ({times}); past twenty,
-- digits ("47"). Returns count, times (or nil for no number).
Tune.NUMBER_WORDS = { "one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten", "eleven", "twelve",
    "thirteen", "fourteen", "fifteen", "sixteen", "seventeen", "eighteen", "nineteen", "twenty" }
function Engine:StoryNumber(n)
    n = tonumber(n)
    if not n or n < 1 then return nil, nil end
    n = math.floor(n)
    local word = Tune.NUMBER_WORDS[n] or tostring(n)
    local times = (n == 1 and "once") or (n == 2 and "twice") or (word .. " times")
    return word, times
end

-- "Tara", "Tara and Grukk", "Tara, Grukk and Mel"
local function JoinNames(list)
    if type(list) ~= "table" or #list == 0 then return nil end
    if #list == 1 then return list[1] end
    return table.concat(list, ", ", 1, #list - 1) .. " and " .. list[#list]
end

-- Builds a 2-3 line story from an adventure: { lines, tokens } or nil
function Engine:BuildAdventureStory(a)
    local parts = self.Data.StoryParts
    if type(parts) ~= "table" then return nil end
    local own = type(self.ActiveProfile.StoryParts) == "table" and self.ActiveProfile.StoryParts or {}
    -- Alone (known for sure) uses the "I" versions of the "we" lines where there are some
    local solo = a.grouped == false and #(a.party or {}) == 0
    local function draw(section, key)
        if solo and type(parts[section]) == "table" and UsablePool(parts[section][key .. "Solo"]) then key = key .. "Solo" end
        local mine = type(own[section]) == "table" and own[section][key] or nil
        local shared = type(parts[section]) == "table" and parts[section][key] or nil
        local pool, deck = shared, "StoryPart_" .. section .. "_" .. key
        if UsablePool(mine) and (not UsablePool(shared) or math.random() < 0.6) then pool, deck = mine, "StoryPartOwn_" .. section .. "_" .. key end
        if not UsablePool(pool) then return nil end
        return self:GetShuffledLine(deck, pool)
    end
    local bosses = type(a.bosses) == "table" and a.bosses or {}
    local loot = type(a.loot) == "table" and a.loot or {}
    local tokens = {
        where = a.z, when = self:JournalWhen(a.t1), with = JoinNames(a.party),
        boss = bosses[#bosses], bosses = JoinNames(bosses), lastboss = a.lastboss or bosses[#bosses],
        killer = type(a.deaths) == "table" and a.deaths[1] or nil, mob = type(a.close) == "table" and a.close[1] or nil,
        what = (type(a.rares) == "table" and a.rares[1]) or (type(a.elites) == "table" and a.elites[1])
            or (type(a.pvp) == "table" and a.pvp[1]) or a.grind,
        item = loot[1], level = a.level or (a.l and tostring(a.l)),
        ally = type(a.allyDeaths) == "table" and a.allyDeaths[1] or nil,
        allyby = a.allyKiller or bosses[#bosses] or "something big", rezzer = a.rezBy,
    }
    local minutes = (tonumber(a.t1) and tonumber(a.t0)) and math.floor((a.t1 - a.t0) / 60) or 0
    local hours = minutes >= 45 and math.floor(minutes / 60 + 0.5) or 0
    tokens.hours = hours <= 1 and "the best part of an hour" or (hours == 2 and "two hours")
        or (hours == 3 and "three hours") or "half the night"
    tokens.count, tokens.times = self:StoryNumber(a.wipes or a.grindCount or a.deathCount)
    -- The setup
    local openKey
    if a.k == "dungeon" then openKey = tokens.with and "DungeonGroup" or (solo and "DungeonSolo" or "Dungeon")
    elseif a.first then openKey = "FirstVisit"
    else openKey = tokens.with and "RoadGroup" or "Road" end
    -- The most dramatic thing that happened
    local beats = {}
    local function beat(key, ok) if ok then beats[#beats + 1] = key end end
    -- Dying more than once in one run is its own story; once is a death
    beat("Wipe", (tonumber(a.wipes) or 0) >= 2)
    beat("Death", tokens.killer and (tonumber(a.wipes) or 0) < 2)
    beat("CloseCall", tokens.mob)
    beat("Rare", type(a.rares) == "table" and #a.rares > 0)
    beat("PvP", type(a.pvp) == "table" and #a.pvp > 0)
    beat("Bosses", #bosses >= 2)
    beat("Boss", #bosses == 1)
    beat("Elite", type(a.elites) == "table" and #a.elites > 0)
    beat("AllyFell", tokens.ally)
    beat("Saved", a.rezBy)
    local rescuer, rescues = self:TopCount(a.rescuers)
    local rescuee, rescued = self:TopCount(a.rescuees)
    tokens.rescuer, tokens.rescuee = rescuer, rescuee
    beat("SavedMe", rescues >= 2)
    beat("SavedThem", rescued >= 2)
    beat("Grind", a.grind)
    beat("Long", a.k == "dungeon" and minutes >= 45)
    beat("Level", a.level)
    if #beats == 0 and #loot == 0 then return nil end
    -- The worst moment (crisis), and a different one for the turn. Beats that share a token
    -- ({what}: rare, rival, elite, grind; {count}: wipes, grind) can't both be told.
    local TOKEN_GROUP = { Rare = "what", PvP = "what", Elite = "what", Grind = "what", Wipe = "count",
        SavedMe = "rescues", SavedThem = "rescues" }
    local middle
    if #beats > 0 then middle = (math.random() < 0.6) and beats[1] or beats[math.random(#beats)] end
    local turn
    if middle then
        local options = {}
        for _, key in ipairs(beats) do
            local clash = (TOKEN_GROUP[key] and TOKEN_GROUP[key] == TOKEN_GROUP[middle])
                or (key == "Grind" and middle == "Wipe") or (key == "Wipe" and middle == "Grind")
                or ((key == "Boss" or key == "Bosses") and (middle == "Boss" or middle == "Bosses"))
            if key ~= middle and not clash then options[#options + 1] = key end
        end
        if #options > 0 and math.random() < Tune.STORY_TURN_BEAT then turn = options[math.random(#options)] end
    end
    local function setBeatTokens(key)
        if key == "Rare" then tokens.what = a.rares[1]
        elseif key == "PvP" then tokens.what = a.pvp[1]
        elseif key == "Elite" then tokens.what = a.elites[1]
        elseif key == "Grind" then
            tokens.what = a.grind
            tokens.count, tokens.times = self:StoryNumber(a.grindCount)
        elseif key == "Wipe" then tokens.count, tokens.times = self:StoryNumber(a.wipes)
        elseif key == "SavedMe" then tokens.rescues = self:StoryNumber(rescues)
        elseif key == "SavedThem" then tokens.rescues = self:StoryNumber(rescued) end
    end
    if turn then setBeatTokens(turn) end
    if middle then setBeatTokens(middle) end
    tokens.firstboss = bosses[1]
    -- How it ended
    local ends = {}
    if a.k == "dungeon" then ends[#ends + 1] = a.cleared and "Cleared" or "Left" end
    if #loot > 0 then ends[#ends + 1] = "Loot"; ends[#ends + 1] = "Loot" end
    if a.level and middle ~= "Level" and turn ~= "Level" then ends[#ends + 1] = "Level" end
    if self:CompanionOut() then ends[#ends + 1] = "Companion" end
    if a.k ~= "dungeon" then ends[#ends + 1] = "Road" end
    local closing = ends[math.random(#ends)]
    -- The first trouble
    local rising
    if #bosses >= 2 and middle ~= "Bosses" and turn ~= "Bosses" then rising = "FirstBoss"
    elseif a.k == "dungeon" then rising = tokens.with and "Group" or "Solo"
    else rising = "Road" end
    -- The last word
    local codas = { "Any" }
    if #loot > 0 and closing ~= "Loot" then codas[#codas + 1] = "Loot"; codas[#codas + 1] = "Loot" end
    if self:CompanionOut() and closing ~= "Companion" then codas[#codas + 1] = "Companion" end
    if tokens.killer then codas[#codas + 1] = "Death" end
    local lines = {}
    local function add(line) if line then lines[#lines + 1] = line end end
    local hooked = math.random() < Tune.STORY_HOOK_CHANCE
    if hooked then add(draw("Open", "Hook")) end
    add(draw("Open", openKey))
    add(draw("Rising", rising))
    if middle then add(draw("Middle", middle)) end
    if turn then add(draw("Middle", turn))
    elseif middle and math.random() < Tune.STORY_TURN_CHANCE then add(draw("Turn", solo and "Solo" or "Any")) end
    add(draw("Close", closing))
    -- A short tale always gets its last word; a long one now and then. A buddy who was
    -- there gets the last word about them most of the time.
    local buddyCoda
    for _, ally in ipairs(type(a.party) == "table" and a.party or {}) do
        local key, pool = self:BuddyPool(ally, "Story")
        if pool then buddyCoda = self:GetShuffledLine(key, pool); break end
    end
    if buddyCoda then add(buddyCoda)
    elseif #lines < 5 or math.random() < Tune.STORY_CODA_CHANCE then add(draw("Coda", codas[math.random(#codas)])) end
    if #lines < 5 then
        -- Pad a thin adventure: the hook first, then a turn
        local hook = not hooked and draw("Open", "Hook")
        if hook then table.insert(lines, 1, hook) end
        if #lines < 5 then
            local t = draw("Turn", solo and "Solo" or "Any")
            if t then table.insert(lines, #lines - 1, t) end
        end
    end
    if #lines < 3 then return nil end
    return { lines = lines, tokens = tokens, kind = "Adventure", adventureId = a.id }
end

-- A story about one world-PvP fight (Journal.pvp): who they were, how many, how close, your
-- history with them, and how it ended. situations/Stories.lua: Data.StoryPvP. Returns the
-- story { lines, tokens, kind = "PvP" } or nil.
Tune.PVP_LEVEL_GAP = 5
Tune.PVP_CLOSE_HP = 25
function Engine:BuildPvPStory(e)
    local data = self.Data.StoryPvP
    if type(data) ~= "table" or type(e) ~= "table" or not e.foe then return nil end
    local own = type(self.ActiveProfile.StoryPvP) == "table" and self.ActiveProfile.StoryPvP or {}
    local function draw(section, key)
        local sec, mine = data[section], own[section]
        local shared = type(sec) == "table" and (key and sec[key] or (not key and sec)) or nil
        local ownPool = type(mine) == "table" and (key and mine[key] or (not key and mine)) or nil
        local pool, deck = shared, "StoryPvP_" .. section .. "_" .. tostring(key)
        if UsablePool(ownPool) and (not UsablePool(shared) or math.random() < 0.6) then pool, deck = ownPool, "StoryPvPOwn_" .. section .. "_" .. tostring(key) end
        if not UsablePool(pool) then return nil end
        return self:GetShuffledLine(deck, pool)
    end
    local allies = type(e.allies) == "table" and e.allies or {}
    local count = self:StoryNumber(e.foes)
    local tokens = {
        foe = e.foe, foerace = e.race or "one of theirs", foeclass = e.class and e.class:lower() or "fighter",
        afoerace = e.race and ((e.race:find("^[AEIOUaeiou]") and "an " or "a ") .. e.race) or "one of theirs",
        where = e.z, sub = e.sub or e.z, when = self:JournalWhen(e.t), with = JoinNames(allies),
        numfoes = count or "one", k = self:StoryNumber(e.k) or "nothing", d = self:StoryNumber(e.d) or "nothing",
    }
    if e.k == 0 then tokens.k = "none" end
    if e.d == 0 then tokens.d = "none" end
    local alone = #allies == 0
    local gap = (tonumber(e.lvl) and tonumber(e.mylvl)) and (e.lvl - e.mylvl) or 0
    if tonumber(e.lvl) == -1 then gap = 20 end
    local lines = {}
    local function add(line) if line then lines[#lines + 1] = line end end
    -- Hook and setup
    if math.random() < Tune.STORY_HOOK_CHANCE then add(draw("Hook")) end
    if (tonumber(e.foes) or 1) >= 2 and alone then add(draw("Open", "Outnumbered"))
    elseif not alone then add(draw("Open", "Allies"))
    else add(draw("Open", "Alone")) end
    -- Who they were: their class
    local byClass = type(data.Rising) == "table" and type(data.Rising.Class) == "table" and e.class and data.Rising.Class[e.class]
    if UsablePool(byClass) and math.random() < 0.8 then
        add(self:GetShuffledLine("StoryPvP_Rising_" .. e.class, byClass))
    else
        add(draw("Rising", "Any"))
    end
    -- The worst of it
    local crisis
    if (tonumber(e.foes) or 1) >= 2 then crisis = "Outnumbered"
    elseif gap >= Tune.PVP_LEVEL_GAP then crisis = "Overlevel"
    elseif gap <= -Tune.PVP_LEVEL_GAP then crisis = "Underlevel"
    elseif not e.won or (tonumber(e.hp) or 100) <= Tune.PVP_CLOSE_HP then crisis = "Close"
    else crisis = "Even" end
    add(draw("Crisis", crisis))
    -- The turn: your history with them, or your allies
    local turn
    if e.revenge then turn = "Revenge"
    elseif (e.k + e.d) >= 5 then turn = "Nemesis"
    elseif (e.k + e.d) >= 2 then turn = "Rematch"
    elseif not alone and math.random() < 0.6 then turn = "Allies"
    else turn = "First" end
    add(draw("Turn", turn))
    -- How it ended, and the last word
    local ending = not e.won and "Lost" or ((tonumber(e.hp) or 100) <= Tune.PVP_CLOSE_HP and "WonClose" or "Won")
    add(draw("End", ending))
    local buddyCoda
    for _, ally in ipairs(allies) do
        local key, pool = self:BuddyPool(ally, "Story")
        if pool then buddyCoda = self:GetShuffledLine(key, pool); break end
    end
    if buddyCoda then add(buddyCoda)
    elseif #lines < 6 or math.random() < Tune.STORY_CODA_CHANCE then add(draw("Coda", e.won and "Won" or "Lost")) end
    if #lines < 3 then return nil end
    return { lines = lines, tokens = tokens, kind = "PvP", pvp = e }
end

-- A short title for a story choice on the card
function Engine:StoryTitle(kind, ref)
    if kind == "pvp" then
        local who = ref.class and (ref.foe .. " the " .. ref.class:lower()) or ref.foe
        local where = ref.sub or ref.z
        if (tonumber(ref.foes) or 1) >= 3 then return where .. ": " .. self:StoryNumber(ref.foes) .. " of them" end
        return where .. ": " .. who .. (ref.won and "" or " (they won)")
    elseif kind == "adventure" then
        local party = type(ref.party) == "table" and #ref.party > 0 and JoinNames(ref.party)
        if ref.k == "dungeon" then return ref.z .. (party and (" with " .. party) or "") end
        local what = (type(ref.rares) == "table" and ref.rares[1]) or (type(ref.elites) == "table" and ref.elites[1])
            or (type(ref.pvp) == "table" and ref.pvp[1])
        return ref.z .. (what and (": " .. what) or (", " .. self:JournalWhen(ref.t1)))
    elseif kind == "written" then
        return ref.title .. " (yours)"
    elseif kind == "origin" then
        return "How it all started"
    end
    return "A story"
end

-- Three stories to choose from on the card: your last world-PvP fight first (win or lose),
-- then the best journey stories you haven't told lately, and one of your own (written or
-- an origin tale) when you have one. Returns { { kind, ref, title }, ... }.
Tune.STORY_CHOICES = 3
function Engine:StoryChoices()
    local j = self:GetJournal()
    local choices = {}
    if not j then return choices end
    local function add(kind, ref) if #choices < Tune.STORY_CHOICES then choices[#choices + 1] = { kind = kind, ref = ref, title = self:StoryTitle(kind, ref) } end end
    local pvp = type(j.pvp) == "table" and j.pvp[#j.pvp] or nil
    -- Told lately: offered last, not first
    local pvpFresh = pvp and time() - (tonumber(pvp.told) or 0) >= Tune.STORY_TOLD_GAP
    if pvpFresh then add("pvp", pvp) end
    -- Your own: a written story, else an origin tale (kept for the last slot)
    local written = self:GetWrittenStories()
    local origin = type(self.ActiveProfile.Stories) == "table" and UsablePool(self.ActiveProfile.Stories.Origin)
    local mine
    if #written > 0 then
        local i = math.random(#written)
        mine = { "written", i, written[i] }
    elseif origin then
        mine = { "origin", true }
    end
    -- Journey stories by how much happened, least recently told first
    local now, list = time(), {}
    local current = self:CurrentAdventure(false)
    for _, a in ipairs(type(j.adventures) == "table" and j.adventures or {}) do
        local w = self:AdventureWeight(a)
        if w > 0 and not (a == current and a.k == "dungeon" and not a.cleared) then
            if now - (tonumber(a.told) or 0) < Tune.STORY_TOLD_GAP then w = w * 0.1 end
            list[#list + 1] = { a = a, w = w + math.random() }
        end
    end
    table.sort(list, function(x, y) return x.w > y.w end)
    local slotsForJourney = Tune.STORY_CHOICES - #choices - (mine and 1 or 0)
    for i = 1, math.min(slotsForJourney, #list) do add("adventure", list[i].a) end
    if mine then
        if mine[1] == "written" then
            choices[#choices + 1] = { kind = "written", ref = mine[2], title = self:StoryTitle("written", mine[3]) }
        else
            add("origin", true)
        end
    end
    -- Still room: more journey stories, then older PvP fights
    for i = slotsForJourney + 1, #list do add("adventure", list[i].a) end
    for i = #(j.pvp or {}) - 1, 1, -1 do add("pvp", j.pvp[i]) end
    if pvp and not pvpFresh then add("pvp", pvp) end
    return choices
end

-- An adventure worth telling (not the one you're in the middle of), weighted by how much
-- happened and how long since it was told. Returns the story or nil.
function Engine:PickAdventureStory()
    local j = self:GetJournal()
    if not j or type(j.adventures) ~= "table" then return nil end
    local current = self:CurrentAdventure(false)
    local now, total, options = time(), 0, {}
    for _, a in ipairs(j.adventures) do
        local w = self:AdventureWeight(a)
        -- A dungeon run you're still in isn't a story yet (a day on the road can be)
        local ongoing = a == current and a.k == "dungeon" and not a.cleared
        if w > 0 and not ongoing then
            if now - (tonumber(a.told) or 0) < Tune.STORY_TOLD_GAP then w = w * 0.1 end
            options[#options + 1] = { a = a, w = w }
            total = total + w
        end
    end
    for _ = 1, 3 do
        if total <= 0 then return nil end
        local roll, pick = math.random() * total, options[#options]
        for _, o in ipairs(options) do
            roll = roll - o.w
            if roll <= 0 then pick = o; break end
        end
        local story = self:BuildAdventureStory(pick.a)
        if story then return story end
    end
    return nil
end

-- Older journals (before adventures): rebuild adventures from the entries, one per place and day
function Engine:RebuildAdventures(j)
    j.adventures = {}
    for _, e in ipairs(j.entries) do
        if e.z then
            local day = math.floor((tonumber(e.t) or time()) / 86400)
            local kind = (e.k == "BossKill" or e.k == "DungeonClear" or e.k == "Wipe") and "dungeon" or "road"
            local a
            for _, x in ipairs(j.adventures) do if x.z == e.z and x.day == day and x.k == kind then a = x end end
            if not a then
                a = { id = j.nextId, k = kind, z = e.z, t0 = e.t, t1 = e.t, day = day, l = e.l, party = {} }
                j.nextId = j.nextId + 1
                j.adventures[#j.adventures + 1] = a
            end
            a.t1 = math.max(tonumber(a.t1) or 0, tonumber(e.t) or 0)
            local function list(key) a[key] = type(a[key]) == "table" and a[key] or {}; return a[key] end
            if e.k == "BossKill" then AddUnique(list("bosses"), e.n)
            elseif e.k == "DungeonClear" then a.cleared, a.lastboss = true, e.n
            elseif e.k == "Wipe" then a.wipes = e.c
            elseif e.k == "Death" then AddUnique(list("deaths"), e.n)
            elseif e.k == "CloseCall" then AddUnique(list("close"), e.n)
            elseif e.k == "Rare" then AddUnique(list("rares"), e.n)
            elseif e.k == "Elite" then AddUnique(list("elites"), e.n)
            elseif e.k == "Level" then a.level = e.n
            elseif e.k == "Grind" then a.grind, a.grindCount = e.n, e.c
            elseif e.k == "PvPWin" then AddUnique(list("pvp"), e.n)
            elseif e.k == "Place" then a.first = true end
        end
    end
end

-- The tale decks for a kind: a character sheet's own first, then the shared ones
function Engine:StoryTales(kind)
    local own = type(self.ActiveProfile.Stories) == "table" and self.ActiveProfile.Stories[kind] or nil
    local shared = self.Data.Stories and self.Data.Stories[kind]
    if type(own) == "table" and #own > 0 and (type(shared) ~= "table" or #shared == 0 or math.random() < 0.6) then
        return "StoryOwn_" .. kind, own
    end
    if type(shared) == "table" and #shared > 0 then return "Story_" .. kind, shared end
    return nil
end

-- Picks a journal entry and a tale for it. Returns story { lines, tokens, kind, entryId } or nil
function Engine:PickStory(isAnswer, choice)
    local j = self:GetJournal()
    if not j then return nil end
    -- A choice from the card: a PvP fight, an adventure, one of yours, or an origin tale
    if type(choice) == "table" then
        local story
        if choice.kind == "pvp" then story = self:BuildPvPStory(choice.ref)
        elseif choice.kind == "adventure" then story = self:BuildAdventureStory(choice.ref)
        elseif choice.kind == "written" then choice = choice.ref
        elseif choice.kind == "origin" then choice = "origin" end
        if story then
            if isAnswer then
                local answers = self.Data.Stories and self.Data.Stories.Answer
                local opener = UsablePool(answers) and self:GetShuffledLine("Story_Answer", answers)
                if opener then table.insert(story.lines, 1, opener) end
            end
            story.index, story.at, story.answer = 0, GetTime(), isAnswer
            return story
        end
        if type(choice) == "table" then choice = nil end
    end
    -- One of your written stories: the one you picked, or now and then at random
    local written = self:GetWrittenStories()
    local pickIndex = type(choice) == "number" and written[choice] and choice or nil
    if not pickIndex and choice == nil and #written > 0
        and math.random() * 100 < (tonumber(MonologueDB and MonologueDB.ownStoryShare) or 30) then
        pickIndex = math.random(#written)
        if #written > 1 and pickIndex == self.State.LastWrittenStory then pickIndex = pickIndex % #written + 1 end
    end
    if pickIndex then
        self.State.LastWrittenStory = pickIndex
        local lines = {}
        for i, part in ipairs(written[pickIndex].parts) do lines[i] = part end
        if isAnswer then
            local answers = self.Data.Stories and self.Data.Stories.Answer
            local opener = UsablePool(answers) and self:GetShuffledLine("Story_Answer", answers)
            if opener then table.insert(lines, 1, opener) end
        end
        return { lines = lines, tokens = {}, kind = "Written", index = 0, at = GetTime(), answer = isAnswer }
    end
    local now = time()
    local entry, kind
    local origin = type(self.ActiveProfile.Stories) == "table" and self.ActiveProfile.Stories.Origin
    -- Most stories come from a real adventure: who, what went wrong, how it ended
    local hasOrigin = type(origin) == "table" and #origin > 0
    local wantOrigin = hasOrigin and (choice == "origin" or math.random() < Tune.STORY_ORIGIN_SHARE)
    if not wantOrigin and math.random() < Tune.ADVENTURE_SHARE then
        local story = self:PickAdventureStory()
        if story then
            if isAnswer then
                local answers = self.Data.Stories and self.Data.Stories.Answer
                local opener = UsablePool(answers) and self:GetShuffledLine("Story_Answer", answers)
                if opener then table.insert(story.lines, 1, opener) end
            end
            story.index, story.at, story.answer = 0, GetTime(), isAnswer
            return story
        end
    end
    if wantOrigin then
        kind = "Origin"
    else
        local total, options = 0, {}
        for _, e in ipairs(j.entries) do
            local w = Tune.STORY_WEIGHTS[e.k]
            if w and self:StoryTales(e.k) then
                if now - (tonumber(j.told[e.id]) or 0) < Tune.STORY_TOLD_GAP then w = w * 0.1 end
                options[#options + 1] = { e = e, w = w }
                total = total + w
            end
        end
        if total > 0 then
            local roll = math.random() * total
            for _, o in ipairs(options) do
                roll = roll - o.w
                if roll <= 0 then entry = o.e; break end
            end
            entry = entry or options[#options].e
            kind = entry.k
        elseif type(origin) == "table" and #origin > 0 then
            kind = "Origin"
        else
            kind = "Small"
        end
    end
    local deckKey, tales = self:StoryTales(kind)
    if not tales then return nil end
    -- Tales are tables of lines: a shuffled deck of tale numbers, so every tale is told
    -- before one repeats (and the last one told never comes first after a reshuffle)
    self.State.StoryDecks = self.State.StoryDecks or {}
    local deck = self.State.StoryDecks[deckKey]
    if not deck or #deck == 0 or deck.size ~= #tales then
        deck = { size = #tales }
        for i = 1, #tales do deck[i] = i end
        for i = #deck, 2, -1 do
            local r = math.random(i)
            deck[i], deck[r] = deck[r], deck[i]
        end
        local last = self.State.StoryDecks[deckKey] and self.State.StoryDecks[deckKey].last
        if last and #deck > 1 and deck[#deck] == last then deck[1], deck[#deck] = deck[#deck], deck[1] end
        self.State.StoryDecks[deckKey] = deck
    end
    local pick = table.remove(deck)
    deck.last = pick
    local tale = pick and tales[pick]
    if type(tale) ~= "table" or #tale == 0 then return nil end
    local lines = {}
    for i, line in ipairs(tale) do lines[i] = line end
    -- A last word, so even a single-event tale runs to four lines (not the starter tales)
    local coda = self.Data.StoryParts and self.Data.StoryParts.Coda
    if kind ~= "Small" and #lines < 4 and type(coda) == "table" and UsablePool(coda.Any) then
        local last = self:GetShuffledLine("StoryPart_Coda_Any", coda.Any)
        if last then lines[#lines + 1] = last end
    end
    if isAnswer then
        local answers = self.Data.Stories and self.Data.Stories.Answer
        if UsablePool(answers) then
            local opener = self:GetShuffledLine("Story_Answer", answers)
            if opener then table.insert(lines, 1, opener) end
        end
    end
    local tokens = { what = entry and entry.n, where = entry and entry.z, level = entry and entry.l and tostring(entry.l),
        when = entry and self:JournalWhen(entry.t) }
    tokens.count, tokens.times = self:StoryNumber(entry and entry.c)
    return { lines = lines, tokens = tokens, kind = kind, entryId = entry and entry.id, index = 0, at = GetTime(), answer = isAnswer }
end

-- One step of a story, from a click, the keybind or /mono story (a real key press: /s is
-- allowed). The first call picks the story; each call says its next line. Returns true if spoke.
-- choice: "journey", a written story's number, or nil (random). Only used to start a story.
function Engine:TellStoryStep(choice)
    if not MonologueDB or not MonologueCharDB then return false end
    if UnitAffectingCombat("player") then Print("Not in the middle of a fight."); return false end
    local story = self.State.Story
    if story and GetTime() - story.at > Tune.STORY_STEP_TIMEOUT then story = nil end
    if not story then
        local invite = self.State.StoryInvite
        local answering = invite and GetTime() - invite.at <= Tune.STORY_INVITE_TTL
        story = self:PickStory(answering, choice)
        if not story then Print("No stories to tell yet."); return false end
        self.State.Story = story
        self.State.StoryInvite = nil
    end
    local line = story.lines[story.index + 1]
    if not line then self.State.Story = nil; return false end
    -- Too soon after the last line: it would only show in your own chat. Wait for /s.
    local wait = self:PublicSendWait()
    if wait > 0 then
        Print(string.format("Next line in %d second%s.", math.ceil(wait), math.ceil(wait) == 1 and "" or "s"))
        if MonologueUI and MonologueUI.RefreshStoryPopup then pcall(MonologueUI.RefreshStoryPopup, MonologueUI) end
        return false
    end
    self.Cooldowns.GlobalBreath = 0
    self.State.ExplicitLine = true
    self.State.BareLine = true
    self.State.SituationTokens = story.tokens
    local okSpeak, ok = self:Try("Speak", self.Speak, self, line, "SAY", nil, { key = "Story", duration = 1 }, nil, true)
    self.State.SituationTokens = nil
    self.State.BareLine = nil
    self.State.ExplicitLine = nil
    if not (okSpeak and ok) then return false end
    story.index = story.index + 1
    story.at = GetTime()
    if story.index >= #story.lines then
        self.State.Story = nil
        local j = self:GetJournal()
        if j and story.entryId then j.told[story.entryId] = time() end
        if story.pvp then story.pvp.told = time() end
        if j and story.adventureId then
            for _, a in ipairs(j.adventures or {}) do if a.id == story.adventureId then a.told = time() end end
        end
        self.State.StoryToldAt = GetTime()
        if IsInGroup and IsInGroup() and not story.answer then self:SendComm("Y^" .. story.kind) end
    end
    if MonologueUI and MonologueUI.RefreshStoryPopup then pcall(MonologueUI.RefreshStoryPopup, MonologueUI) end
    return true
end

-- "next" (a story in progress: the next line is waiting), or nil
function Engine:StoryInProgress()
    local story = self.State.Story
    if story and GetTime() - story.at <= Tune.STORY_STEP_TIMEOUT then return story.index, #story.lines end
    return nil
end

-- Y^kind from a group member who just finished a story: one Monologue user answers
-- (the same rotating pick as party banter) by getting an invitation on the story popup
function Engine:HandleStoryHeard(sender)
    if not MonologueDB or MonologueDB.partyBanter == false then return end
    if UnitAffectingCombat("player") or UnitIsDeadOrGhost("player") then return end
    local ok, visible = pcall(UnitIsVisible, sender)
    if not ok or not Clean(visible) then return end
    local me = self:MyCommName()
    if not me or self:IsMyName(sender) then return end
    local names = { me }
    for name, info in pairs(self.State.PartyIdentities or {}) do
        if name ~= sender and not self:IsMyName(name) and info.banter ~= false then names[#names + 1] = name end
    end
    table.sort(names)
    local pick = names[(math.floor((GetServerTime and GetServerTime() or time()) / 60) % #names) + 1]
    if pick ~= me then return self:TalkLog(sender .. " told a story: " .. pick .. " answers this one") end
    if math.random() >= Tune.STORY_ANSWER_CHANCE then return self:TalkLog(sender .. " told a story: no answer this time") end
    self:TalkLog(sender .. " told a story: your card invites you to tell one back")
    self.State.StoryInvite = { from = sender, at = GetTime() }
    self:Debug("story: " .. sender .. " told one, invited to answer")
    if MonologueUI and MonologueUI.RefreshStoryPopup then pcall(MonologueUI.RefreshStoryPopup, MonologueUI) end
end

-- Lighting a campfire (from the spellcast handler)
function Engine:NoteStoryCast(spellName)
    if type(spellName) == "string" and Tune.STORY_FIRE_SPELLS[spellName:lower()] then
        self.State.FireLitAt = GetTime()
        if MonologueUI and MonologueUI.RefreshStoryPopup then pcall(MonologueUI.RefreshStoryPopup, MonologueUI) end
    end
end

-- A campfire buff on you (someone else's fire), when the client has one
function Engine:HasFireBuff()
    return self:HasBuffNamed("player", Tune.STORY_FIRE_BUFFS)
end

-- Any of these buffs (by name) on unit
function Engine:HasBuffNamed(unit, names)
    if type(names) ~= "table" or (unit ~= "player" and not UnitExists(unit)) then return false end
    if C_UnitAuras and C_UnitAuras.GetAuraDataBySpellName then
        for _, buff in ipairs(names) do
            local ok, data = pcall(C_UnitAuras.GetAuraDataBySpellName, unit, buff, "HELPFUL")
            if ok and data then return true end
        end
        return false
    end
    if not UnitBuff then return false end
    for i = 1, 40 do
        local ok, name = pcall(UnitBuff, unit, i)
        name = ok and Clean(name) or nil
        if not name then break end
        for _, buff in ipairs(names) do
            if name == buff then return true end
        end
    end
    return false
end

-- Where a story fits right now: "fire", "inn", "answer" (a group member just told one) or nil
function Engine:StorySpot()
    if not MonologueDB or not MonologueCharDB then return nil end
    if UnitAffectingCombat("player") or UnitIsDeadOrGhost("player") then return nil end
    local invite = self.State.StoryInvite
    if invite then
        if GetTime() - invite.at <= Tune.STORY_INVITE_TTL then return "answer" end
        self.State.StoryInvite = nil
    end
    local inInstance = Clean((IsInInstance()))
    if inInstance then return nil end
    if self.State.FireLitAt and GetTime() - self.State.FireLitAt <= Tune.STORY_FIRE_TIME then return "fire" end
    if self:HasFireBuff() then return "fire" end
    if self:Context().place == "Inn" then
        self.State.InnSince = self.State.InnSince or GetTime()
        if GetTime() - self.State.InnSince >= Tune.STORY_INN_DELAY then return "inn" end
        return nil
    end
    self.State.InnSince = nil
    return nil
end

---------------------------------------------------------------------------
-- Taunts and race nicknames (My Voice > Enemy Faction; lines in situations/Taunts.lua)
---------------------------------------------------------------------------

-- "CIVIL", "ROUGH", "SAVAGE" or nil (Off) for this character
function Engine:GetTauntLevel()
    local cv = MonologueCharDB and MonologueCharDB.CustomVoice
    local level = type(cv) == "table" and cv.taunts or nil
    return Tune.TAUNT_LEVELS[level] and level or nil
end

-- "Taunt_<raceFile>_<faction>" for an enemy player of the other faction, when taunts are on
function Engine:TauntKey(unit)
    if not self:GetTauntLevel() or not IsHostilePlayer(unit) then return nil end
    local _, race = UnitRace(unit)
    race = Clean(race)
    local faction = Clean(UnitFactionGroup(unit))
    if type(race) ~= "string" or not race:match("^%a+$") then return nil end
    if faction ~= "Alliance" and faction ~= "Horde" then return nil end
    return "Taunt_" .. race .. "_" .. faction
end

-- The taunt pool for a race and faction at this character's level: the faction's lines plus
-- the race's own, with {nick} / {nicks} filled in. Returns pool, deckKey or nil.
function Engine:GetTauntPool(race, faction, levelOverride)
    local level = levelOverride or self:GetTauntLevel()
    local data = self.Data.Taunts
    if not level or type(data) ~= "table" then return nil end
    local cacheKey = level .. "_" .. race .. "_" .. faction
    local cache = self.State.TauntPools
    if type(cache) ~= "table" then
        cache = {}
        self.State.TauntPools = cache
    end
    if cache[cacheKey] == nil then
        local section = data[Tune.TAUNT_LEVELS[level]] or {}
        local nick = type(data.Nicknames) == "table" and data.Nicknames[race] or nil
        local function Cap(word) return (word:gsub("^%l", string.upper)) end
        local pool = {}
        for _, lines in ipairs({ section[faction], section[race] }) do
            for _, line in ipairs(type(lines) == "table" and lines or {}) do
                if nick then
                    line = line:gsub("{Nicks}", Cap(nick.many)):gsub("{Nick}", Cap(nick.one))
                    line = line:gsub("{nicks}", nick.many):gsub("{nick}", nick.one)
                end
                if not line:find("{[Nn]ick") then pool[#pool + 1] = line end
            end
        end
        cache[cacheKey] = #pool > 0 and pool or false
    end
    if not cache[cacheKey] then return nil end
    return cache[cacheKey], "Taunt_" .. cacheKey
end

-- Race words the translator swaps for nicknames ("orcs" -> "green skins"), longest first:
-- { key = "night elves", nick = "pointies" } or, for a word that is the same in singular and
-- plural, { key = "tauren", one = "grass muncher", many = "grass munchers" }. nil when off.
function Engine:GetNicknameSwaps()
    local cv = MonologueCharDB and MonologueCharDB.CustomVoice
    local mode = type(cv) == "table" and cv.nicknames or nil
    if not Tune.NICKNAME_MODES[mode] then return nil end
    local mine = Clean(UnitFactionGroup("player"))
    if mode == "ENEMY" and mine ~= "Alliance" and mine ~= "Horde" then return nil end
    local cacheKey = mode .. "_" .. tostring(mine)
    local cache = self.State.NicknameSwaps
    if type(cache) == "table" and cache.key == cacheKey then return cache.list end
    local list = {}
    local nicknames = type(self.Data.Taunts) == "table" and self.Data.Taunts.Nicknames or {}
    for _, nick in pairs(nicknames) do
        if mode == "ALL" or (nick.faction and nick.faction ~= mine) then
            for word, form in pairs(nick.words or {}) do
                list[#list + 1] = { key = word, one = nick.one, many = nick.many,
                    nick = (form == "one" and nick.one) or (form == "many" and nick.many) or nil }
            end
        end
    end
    table.sort(list, function(a, b)
        if #a.key ~= #b.key then return #a.key > #b.key end
        return a.key < b.key
    end)
    self.State.NicknameSwaps = { key = cacheKey, list = list }
    return list
end

-- Taunt button, keybind and /mono taunt (real clicks or key presses, so /s is allowed):
-- taunts your enemy player target now, at your chosen level (Civil when taunts are Off).
-- hardware: true (default) from a click or key press; nil from a background cast event
-- (the line is held for your next key press). quiet: no chat notes when nothing fits.
function Engine:TauntNow(hardware, quiet, gap)
    if not MonologueDB or not MonologueCharDB then return false end
    if hardware == nil and not quiet then hardware = true end
    if not IsHostilePlayer("target") then
        -- A boss mid-scene in a dungeon or raid: answer it, whoever you have targeted
        if not quiet and self:SceneBoss() then return self:TauntBossScene(hardware) end
        -- One of the world's leaders (situations/Leaders.lua): yours or the other side's
        if not quiet and UnitExists("target") and not UnitIsPlayer("target")
            and self:LeaderFor(Clean(UnitName("target"))) then
            return self:AddressFigure("Taunt", hardware)
        end
        -- A friendly NPC: a notable one, or any by its role (engine/Awareness.lua)
        if not quiet and UnitExists("target") and not UnitIsPlayer("target") and not UnitCanAttack("player", "target") then
            local fig = self:FigureAt()
            if fig and fig.kind == "npc" and self:AddressFigure("Taunt", hardware, fig) then return true end
        end
        -- Your own side (or a duel opponent): good-natured ribbing, button / keybind / slash only
        if not quiet and UnitExists("target") and UnitIsPlayer("target") and not UnitIsUnit("target", "player")
            and not IsOpposingFaction("target") then
            return self:TauntFriend(hardware)
        end
        -- A boss or creature: only from the button, keybind or /mono taunt (not Charge)
        if not quiet and self:TauntCreature(hardware) then return true end
        if not quiet then Print("Target an enemy: a player of the other faction, a boss or a creature.") end
        return false
    end
    local now = GetTime()
    if now - (self.State.TauntedAt or -math.huge) < (gap or Tune.TAUNT_BUTTON_GAP) then return false end
    local _, race = UnitRace("target")
    race = Clean(race)
    local faction = Clean(UnitFactionGroup("target"))
    local pool, deckKey
    if type(race) == "string" and (faction == "Alliance" or faction == "Horde") then
        pool, deckKey = self:GetTauntPool(race, faction, self:GetTauntLevel() or "CIVIL")
    end
    if not pool then
        if not quiet then Print("No taunts fit that target.") end
        return false
    end
    local line = self:GetShuffledLine(deckKey, pool)
    if not line then return false end
    self.Cooldowns.GlobalBreath = 0
    self.State.ExplicitLine = true
    local okSpeak, ok = self:Try("Speak", self.Speak, self, line, "SAY", "target", { key = "Taunt_Manual", duration = 2 }, nil, hardware)
    self.State.ExplicitLine = nil
    ok = okSpeak and ok
    if ok then self.State.TauntedAt = now end
    return ok
end

-- Taunt button / keybind / /mono taunt on a player of your own side: friendly ribbing for
-- their race and class (situations/Taunts.lua: Friendly). If they run Monologue, they may
-- fire a comeback (J^name, party, raid or guild).
Tune.JEST_REPLY_CHANCE = 0.75
Tune.JEST_REPLY_GAP = 30
function Engine:TauntFriend(hardware)
    local now = GetTime()
    if now - (self.State.TauntedAt or -math.huge) < Tune.TAUNT_BUTTON_GAP then return true end
    local deckKey, pool = self:FriendlyTauntPool("target")
    if not pool then return false end
    local line = self:GetShuffledLine(deckKey, pool)
    if not line then return false end
    local name = ShortName(Clean(UnitName("target")))
    self.Cooldowns.GlobalBreath = 0
    self.State.ExplicitLine = true
    self.State.CommOnSay = name and self:CommFor("J", name, "target") or nil
    local okSpeak, ok = self:Try("Speak", self.Speak, self, line, "SAY", "target", { key = "Taunt_Manual", duration = 2 }, nil, hardware)
    self.State.CommOnSay = nil
    self.State.ExplicitLine = nil
    ok = okSpeak and ok
    if ok then self.State.TauntedAt = now end
    return ok
end

-- Everything that fits ribbing this player right now (situations/Taunts.lua: Friendly.Context):
-- who they are to you, levels, what you share, the moment and the place. Returns a key list.
function Engine:FriendlyContexts(unit)
    local keys = {}
    local function add(key) keys[#keys + 1] = key end
    local name = ShortName(Clean(UnitName(unit)))
    local relation = name and self:RelationTo(name, unit)
    if relation then add(relation) end
    if IsDuelOpponentUnit and IsDuelOpponentUnit(unit) then add("Duel") end
    if UnitInParty(unit) or UnitInRaid(unit) then add("Party") end
    local myGuild, theirGuild = Clean(GetGuildInfo("player")), Clean(GetGuildInfo(unit))
    if myGuild and theirGuild and myGuild == theirGuild then add("Guild") elseif not theirGuild then add("Unguilded") end
    local mine, theirs = Clean(UnitLevel("player")), Clean(UnitLevel(unit))
    if type(mine) == "number" and type(theirs) == "number" and theirs > 0 then
        if theirs - mine >= 5 then add("Higher") elseif mine - theirs >= 5 then add("Lower")
        elseif theirs == mine then add("SameLevel") end
        if theirs >= 60 then add("MaxLevel") elseif theirs < 10 then add("Fresh") end
    end
    local _, myRace = UnitRace("player")
    local _, theirRace = UnitRace(unit)
    local _, myClass = UnitClass("player")
    local _, theirClass = UnitClass(unit)
    myRace, theirRace, myClass, theirClass = Clean(myRace), Clean(theirRace), Clean(myClass), Clean(theirClass)
    if myRace and myRace == theirRace then add("SameRace") end
    if myClass and myClass == theirClass then add("SameClass") end
    if UnitIsDeadOrGhost(unit) then add("Dead")
    else
        local hp, maxHp = Clean(UnitHealth(unit)), Clean(UnitHealthMax(unit))
        if type(hp) == "number" and type(maxHp) == "number" and maxHp > 0 and hp / maxHp < 0.35 then add("Hurt") end
    end
    if UnitIsAFK and Clean(UnitIsAFK(unit)) then add("AFK") end
    local recent = self:GetRecent()
    if recent.drunkAt and GetTime() - recent.drunkAt <= Tune.SITUATION_DRUNK_WINDOW then add("Drunk") end
    -- Where and when (Engine:Context): the place, the time of day, mounted
    local c = self:Context()
    if c.place == "Dungeon" or c.place == "Raid" or c.place == "Inn" or c.place == "City" or c.place == "Town"
        or c.place == "Wilds" or c.place == "Indoors" then add(c.place) end
    if c.period == "Night" or c.period == "Morning" or c.period == "Evening" then add(c.period) end
    if c.mounted then add("Mounted") end
    if self:CompanionOut() then add("Companion") end
    return keys, myRace, theirRace, theirClass
end

-- One pool of ribbing for this player: a fitting moment (most of the time, when there is
-- one), your two races together, their race, their class, or anything. Returns deckKey, pool.
Tune.FRIENDLY_WEIGHTS = { context = 45, pair = 15, race = 15, class = 15, any = 10 }
-- Your stance toward this player's race (My Voice > Cross-Race Stances): "WARM", "PLAYFUL",
-- "WARY"... or "DEFAULT"
function Engine:StanceToward(unit)
    local _, race = UnitRace(unit)
    local cv = self:GetCustomVoice()
    local stance = cv and type(cv.raceStances) == "table" and cv.raceStances[Clean(race) or ""] or nil
    return stance or "DEFAULT"
end

function Engine:FriendlyTauntPool(unit)
    local friendly = self.Data.Taunts and self.Data.Taunts.Friendly
    if type(friendly) ~= "table" then return nil end
    -- A buddy (your character sheet): their own ribbing
    local buddyDeck, buddyPool = self:BuddyPool(Clean(UnitName(unit)), "Rib")
    if buddyPool then return buddyDeck, buddyPool end
    -- Warm or admiring toward their race: the Taunt button teases gently, nothing pointed
    local stance = self:StanceToward(unit)
    local gentle = self.Data.Taunts.Gentle
    if (stance == "WARM" or stance == "ADMIRING") and UsablePool(gentle) then return "Taunt_Gentle", gentle end
    local keys, myRace, theirRace, theirClass = self:FriendlyContexts(unit)
    local options, total = {}, 0
    local function option(weight, deckKey, pool)
        if UsablePool(pool) then
            options[#options + 1] = { w = weight, deck = deckKey, pool = pool }
            total = total + weight
        end
    end
    local context = type(friendly.Context) == "table" and friendly.Context or {}
    local usable = {}
    for _, key in ipairs(keys) do if UsablePool(context[key]) then usable[#usable + 1] = key end end
    for _, key in ipairs(usable) do option(Tune.FRIENDLY_WEIGHTS.context / #usable, "Taunt_Friendly_Ctx_" .. key, context[key]) end
    local pair = myRace and theirRace and type(friendly.Pairs) == "table" and friendly.Pairs[myRace .. ">" .. theirRace]
    option(Tune.FRIENDLY_WEIGHTS.pair, "Taunt_Friendly_Pair_" .. tostring(myRace) .. "_" .. tostring(theirRace), pair)
    option(Tune.FRIENDLY_WEIGHTS.race, "Taunt_Friendly_Race_" .. tostring(theirRace), type(friendly.Races) == "table" and theirRace and friendly.Races[theirRace])
    option(Tune.FRIENDLY_WEIGHTS.class, "Taunt_Friendly_Class_" .. tostring(theirClass), type(friendly.Classes) == "table" and theirClass and friendly.Classes[theirClass])
    option(Tune.FRIENDLY_WEIGHTS.any, "Taunt_Friendly_Any", friendly.Any)
    if total <= 0 then return nil end
    local roll = math.random() * total
    for _, o in ipairs(options) do
        roll = roll - o.w
        if roll <= 0 then return o.deck, o.pool end
    end
    local last = options[#options]
    return last.deck, last.pool
end

-- Say Something to a friendly player you've already met: friendly small talk for the moment
-- (situations/Taunts.lua: Warm). Ribbing is only ever the Taunt button.
Tune.WARM_WEIGHTS = { context = 45, race = 15, class = 15, any = 15, admiring = 20 }
function Engine:WarmChatPool(unit)
    local buddyDeck, buddyPool = self:BuddyPool(Clean(UnitName(unit)), "Chat")
    if buddyPool then return buddyDeck, buddyPool end
    local warm = self.Data.Taunts and self.Data.Taunts.Warm
    if type(warm) ~= "table" then return nil end
    local keys, _, theirRace, theirClass = self:FriendlyContexts(unit)
    local options, total = {}, 0
    local function option(weight, deckKey, pool)
        if UsablePool(pool) then
            options[#options + 1] = { w = weight, deck = deckKey, pool = pool }
            total = total + weight
        end
    end
    local context = type(warm.Context) == "table" and warm.Context or {}
    local usable = {}
    for _, key in ipairs(keys) do if UsablePool(context[key]) then usable[#usable + 1] = key end end
    for _, key in ipairs(usable) do option(Tune.WARM_WEIGHTS.context / #usable, "Chat_Warm_Ctx_" .. key, context[key]) end
    option(Tune.WARM_WEIGHTS.race, "Chat_Warm_Race_" .. tostring(theirRace), type(warm.Races) == "table" and theirRace and warm.Races[theirRace])
    option(Tune.WARM_WEIGHTS.class, "Chat_Warm_Class_" .. tostring(theirClass), type(warm.Classes) == "table" and theirClass and warm.Classes[theirClass])
    option(Tune.WARM_WEIGHTS.any, "Chat_Warm_Any", warm.Any)
    if self:StanceToward(unit) == "ADMIRING" then option(Tune.WARM_WEIGHTS.admiring, "Chat_Warm_Admiring", warm.Admiring) end
    if total <= 0 then return nil end
    local roll = math.random() * total
    for _, o in ipairs(options) do
        roll = roll - o.w
        if roll <= 0 then return o.deck, o.pool end
    end
    return options[#options].deck, options[#options].pool
end

function Engine:ChatFriend(hardware)
    local deckKey, pool = self:WarmChatPool("target")
    if not pool then return false end
    local line = self:GetShuffledLine(deckKey, pool)
    if not line then return false end
    self.Cooldowns.GlobalBreath = 0
    self.State.ExplicitLine = true
    local okSpeak, ok = self:Try("Speak", self.Speak, self, line, "SAY", "target", { key = "Say_Something", duration = 1 }, nil, hardware)
    self.State.ExplicitLine = nil
    return okSpeak and ok
end

-- Someone on your side ribbed you (J^you): now and then a comeback, on your next key press
function Engine:HandleJested(sender)
    if not MonologueDB or MonologueDB.partyBanter == false then return end
    if UnitAffectingCombat("player") or UnitIsDeadOrGhost("player") then return end
    -- Only when they're close enough to hear it
    local okVisible, visible = pcall(UnitIsVisible, sender)
    if not okVisible or not Clean(visible) then return end
    local now = GetTime()
    if now - (self.State.JestReplyAt or -math.huge) < Tune.JEST_REPLY_GAP then return end
    if math.random() >= Tune.JEST_REPLY_CHANCE then return end
    self.State.JestReplyAt = now
    Engine:After(1.5 + math.random() * 1.5, function()
        local friendly = Engine.Data.Taunts and Engine.Data.Taunts.Friendly
        local pool, key = type(friendly) == "table" and friendly.Comeback, "Taunt_Comeback"
        -- Half the time, aimed at their race
        local unit = Engine:UnitForName(sender)
        local race
        if unit then
            local _, raceFile = UnitRace(unit)
            race = Clean(raceFile)
        end
        local byRace = race and type(friendly) == "table" and type(friendly.ComebackRaces) == "table" and friendly.ComebackRaces[race]
        if UsablePool(byRace) and math.random() < 0.5 then pool, key = byRace, "Taunt_Comeback_" .. race end
        local buddyKey, buddyPool = Engine:BuddyPool(sender, "Comeback")
        if buddyPool then key, pool = buddyKey, buddyPool end
        Engine:TalkLog(sender .. " ribbed you: firing back")
        Engine:SayPartyLine(key, pool, 1, sender, "reply")
    end)
end

-- Taunt button / keybind / /mono taunt on a boss or creature: a boss's own taunts (or shared
-- ones naming it), else taunts for that kind of foe (murlocs, the Defias, undead...)
function Engine:TauntCreature(hardware)
    if not (UnitExists("target") and UnitCanAttack("player", "target")) or UnitIsPlayer("target") then return false end
    if UnitIsDead("target") then return false end
    local now = GetTime()
    if now - (self.State.TauntedAt or -math.huge) < Tune.TAUNT_BUTTON_GAP then return true end
    local deckKey, pool, tokens
    local bossName, boss = self:DungeonBossAt("target")
    -- A boss with lore (dungeons/BossLore.lua, raids too): lines for it and for who you are
    local loreKey, loreName = self:LoreInstance(), nil
    if loreKey then loreName = self:LoreBossFor(Clean(UnitName("target"))) end
    if loreName and (not bossName or math.random() < Tune.BOSS_LORE_FIGHT_SHARE) then
        deckKey, pool = self:BossLorePool(loreKey, loreName)
        if pool then tokens = { boss = loreName, mob = loreName, dungeon = loreKey } end
    end
    if pool then
        -- chosen above
    elseif bossName then
        tokens = { boss = bossName, mob = bossName, dungeon = (self:CurrentDungeon()) }
        if type(boss) == "table" and UsablePool(boss.Taunt) and math.random() < 0.6 then
            deckKey, pool = "BossTaunt_" .. bossName, boss.Taunt
        else
            local shared = self.Data.DungeonShared and self.Data.DungeonShared.BossTaunt
            if UsablePool(shared) then deckKey, pool = "DungeonShared_BossTaunt", shared end
        end
    end
    -- A creature your quest wants dead: the quest's own lines for it, or "you're on my list"
    if not pool and self.QuestTargetPool and math.random() < Tune.QUEST_TARGET_SHARE then
        deckKey, pool, tokens = self:QuestTargetPool("target", "Taunt")
    end
    if not pool then
        local key, name = self:FoeKey("target")
        tokens = { mob = name }
        -- About half the time, the moment: it's hitting your friend, casting, nearly dead...
        local okCtx, ctxDeck, ctxPool = self:Try("FoeContextPool", self.FoeContextPool, self, "target", tokens, name)
        if okCtx and ctxPool then
            deckKey, pool = ctxDeck, ctxPool
        else
            deckKey, pool = self:FoePool(key, "Taunt")
        end
    end
    if not pool then return false end
    local line = self:GetShuffledLine(deckKey, pool)
    if not line then return false end
    self.Cooldowns.GlobalBreath = 0
    self.State.ExplicitLine = true
    self.State.SituationTokens = tokens
    local okSpeak, ok = self:Try("Speak", self.Speak, self, line, "SAY", "target", { key = "Taunt_Manual", duration = 2 }, nil, hardware)
    self.State.SituationTokens = nil
    self.State.ExplicitLine = nil
    ok = okSpeak and ok
    if ok then self.State.TauntedAt = now end
    return ok
end

---------------------------------------------------------------------------
-- Boss scenes (dungeons/BossLore.lua): a boss talking before its fight in a dungeon or raid.
-- While the scene lasts, the Taunt button answers it with lines from the boss's lore and
-- your race, class and faction, whoever you have targeted (an enemy player still comes first).
---------------------------------------------------------------------------
Tune.BOSS_SCENE_WINDOW = 60          -- seconds a boss's last line keeps the scene going
Tune.BOSS_LORE_FIGHT_SHARE = 1       -- in the fight itself, how often lore beats the shared boss taunts (situations/Foes.lua)
-- Lines shared by every boss (your race's, your class's) that join one boss's deck: at most this many
-- from each, so the boss's own lines stay the most of what you hear
Tune.BOSS_SHARED_IN_DECK = 4

-- One deck from several pools: the lines that fit who you are, each said once before any comes round
-- again (layers.n counts the layers, as some may be nil). Kept for the session (a deck rebuilt on every press would never run through). A pool given
-- as { pool = ..., cap = n } adds at most n of its lines, picked at random when the deck is first built.
function Engine:MixedPool(deckKey, layers)
    self.State.MixedPools = self.State.MixedPools or {}
    local cached = self.State.MixedPools[deckKey]
    if cached then return deckKey, cached end
    local pool, seen = {}, {}
    for li = 1, layers.n or #layers do
        local layer = layers[li]
        local lines, cap = layer, nil
        if type(layer) == "table" and type(layer.pool) == "table" then lines, cap = layer.pool, layer.cap end
        if UsablePool(lines) then
            local order = {}
            for i = 1, #lines do order[i] = i end
            if cap and cap < #lines then
                for i = #order, 2, -1 do
                    local j = math.random(i)
                    order[i], order[j] = order[j], order[i]
                end
            end
            local added = 0
            for _, i in ipairs(order) do
                local line = lines[i]
                if cap and added >= cap then break end
                if type(line) == "string" and not seen[line] then
                    seen[line] = true
                    pool[#pool + 1] = line
                    added = added + 1
                end
            end
        end
    end
    if #pool == 0 then return nil end
    self.State.MixedPools[deckKey] = pool
    return deckKey, pool
end

-- key, data for the dungeon or raid you're in when it has boss lore, else nil
function Engine:LoreInstance()
    local lore = self.Data.BossLore
    if type(lore) ~= "table" then return nil end
    local _, instanceType = IsInInstance()
    instanceType = Clean(instanceType)
    if instanceType ~= "party" and instanceType ~= "raid" and instanceType ~= "scenario" then return nil end
    local index = self.State.BossLoreIndex
    if not index or index.source ~= lore then
        index = { source = lore, names = {} }
        for key, entry in pairs(lore) do
            local k = self:DungeonNameKey(key)
            if k then index.names[k] = key end
            for _, alias in ipairs(type(entry) == "table" and type(entry.aliases) == "table" and entry.aliases or {}) do
                local a = self:DungeonNameKey(alias)
                if a then index.names[a] = key end
            end
        end
        self.State.BossLoreIndex = index
    end
    local names = { GetInstanceInfo and Clean((GetInstanceInfo())) or false, Clean(GetRealZoneText()) or false }   -- false, not nil: ipairs stops at nil
    for _, name in ipairs(names) do
        local k = type(name) == "string" and self:DungeonNameKey(name)
        local key = k and index.names[k]
        if key then return key, lore[key] end
    end
    return nil
end

-- The boss a name belongs to in this instance: the boss itself, or one of its speakers
-- (Majordomo Executus speaks for Ragnaros). Returns bossName, entry or nil.
function Engine:LoreBossFor(name, key)
    if type(name) ~= "string" or name == "" then return nil end
    local data
    if key then data = self.Data.BossLore and self.Data.BossLore[key] else key, data = self:LoreInstance() end
    local bosses = type(data) == "table" and data.Bosses
    if type(bosses) ~= "table" then return nil end
    local lower = name:lower()
    for bossName, entry in pairs(bosses) do
        if bossName:lower() == lower then return bossName, entry end
        for _, speaker in ipairs(type(entry) == "table" and type(entry.speakers) == "table" and entry.speakers or {}) do
            if speaker:lower() == lower then return bossName, entry end
        end
    end
    return nil
end

-- CHAT_MSG_MONSTER_YELL / _SAY: a boss (or its speaker) of this instance is talking
function Engine:NoteBossScene(npcName)
    npcName = Clean(npcName)
    if type(npcName) ~= "string" or self.State.InEncounter then return end
    local key = self:LoreInstance()
    if not key then return end
    local boss = self:LoreBossFor(npcName, key)
    if not boss then return end
    local beaten = self.State.BossesBeaten
    if type(beaten) == "table" and beaten.key == key and beaten[boss] then return end
    self.State.BossScene = { boss = boss, key = key, at = GetTime() }
    self:Debug("boss scene: " .. boss .. " (" .. npcName .. " spoke)")
end

-- ENCOUNTER_END with a win: that boss's last words (or a speaker's) start no new scene this
-- visit. encounterName is the boss's name, or one of its speakers'.
function Engine:NoteBossBeaten(encounterName)
    local key = self:LoreInstance()
    local boss = key and self:LoreBossFor(encounterName, key)
    if not boss then return end
    local beaten = self.State.BossesBeaten
    if type(beaten) ~= "table" or beaten.key ~= key then
        beaten = { key = key }
        self.State.BossesBeaten = beaten
    end
    beaten[boss] = true
end

-- The boss whose scene is playing now: bossName, instanceKey or nil. A boss that spoke in the
-- last minute, or (out of combat) a boss or speaker you have targeted before its fight.
function Engine:SceneBoss()
    if self.State.InEncounter then return nil end
    local key = self:LoreInstance()
    if not key then
        self.State.BossScene = nil
        return nil
    end
    local scene = self.State.BossScene
    if type(scene) == "table" then
        if scene.key == key and GetTime() - (scene.at or 0) < Tune.BOSS_SCENE_WINDOW then return scene.boss, key end
        self.State.BossScene = nil
    end
    if UnitExists("target") and not UnitIsPlayer("target") and not UnitIsDead("target")
        and not UnitAffectingCombat("player") then
        local boss = self:LoreBossFor(Clean(UnitName("target")), key)
        if boss then return boss, key end
    end
    return nil
end

-- One pool of lines for this boss and who you are. Returns deckKey, pool or nil.
function Engine:BossLorePool(key, bossName)
    local data = self.Data.BossLore and self.Data.BossLore[key]
    local entry = type(data) == "table" and type(data.Bosses) == "table" and data.Bosses[bossName]
    entry = type(entry) == "table" and entry or {}
    local shared = type(self.Data.BossLoreShared) == "table" and self.Data.BossLoreShared or {}
    local race = self.ActiveContext and self.ActiveContext.race
    local _, class = UnitClass("player")
    class = Clean(class)
    local faction = Clean(UnitFactionGroup("player"))
    local function sub(t, k) return type(t) == "table" and k and t[k] or nil end
    local cap = Tune.BOSS_SHARED_IN_DECK
    -- The boss's plain taunts (situations/Foes.lua) are in the deck too
    local _, dungeon = self:CurrentDungeon()
    local plain = dungeon and sub(dungeon.Bosses, bossName)
    plain = type(plain) == "table" and plain.Taunt or nil
    local layers = {
        entry.Any,
        (faction == "Alliance" or faction == "Horde") and entry[faction] or nil,
        sub(entry.Races, race),
        sub(entry.Classes, class),
        { pool = sub(shared.Races, race), cap = cap },
        { pool = sub(shared.Classes, class), cap = cap },
        plain,
        n = 7,
    }
    local deckKey = "BossLore_" .. tostring(key) .. "_" .. bossName .. "_" .. tostring(faction) .. "_" .. tostring(race) .. "_" .. tostring(class)
    local k, pool = self:MixedPool(deckKey, layers)
    if pool then return k, pool end
    local fallback = self.Data.DungeonShared and self.Data.DungeonShared.BossTaunt
    if UsablePool(fallback) then return "DungeonShared_BossTaunt", fallback end
    return nil
end

-- Taunt button / keybind / /mono taunt during a boss's scene
function Engine:TauntBossScene(hardware)
    local bossName, key = self:SceneBoss()
    if not bossName then return false end
    local now = GetTime()
    if now - (self.State.TauntedAt or -math.huge) < Tune.TAUNT_BUTTON_GAP then return true end
    local deckKey, pool = self:BossLorePool(key, bossName)
    if not pool then return false end
    local line = self:GetShuffledLine(deckKey, pool)
    if not line then return false end
    self.Cooldowns.GlobalBreath = 0
    self.State.ExplicitLine = true
    self.State.SituationTokens = { boss = bossName, mob = bossName, dungeon = key }
    local okSpeak, ok = self:Try("Speak", self.Speak, self, line, "SAY", nil, { key = "Taunt_Manual", duration = 2 }, nil, hardware)
    self.State.SituationTokens = nil
    self.State.ExplicitLine = nil
    ok = okSpeak and ok
    if ok then
        self.State.TauntedAt = now
        self:Debug("scene taunt at " .. bossName .. " (" .. tostring(deckKey) .. ")")
    end
    return ok
end

---------------------------------------------------------------------------
-- Figures: bosses (dungeons/BossLore.lua) and the world's leaders (situations/Leaders.lua).
-- Greet, Say something and Taunt each have lines for them, mixed with lines for who you are.
-- A boss's Greet / Say pools sit beside its taunt lines; a leader's pools split into Own
-- (their own faction speaking), Other (the other side) and Any (neutral figures, or anyone).
---------------------------------------------------------------------------
Tune.FIGURE_GAP = 8                  -- seconds before the same button speaks to a figure again

-- The leader a name belongs to: leaderName, entry or nil (any of its names, any case)
function Engine:LeaderFor(name)
    local leaders = self.Data.Leaders
    if type(name) ~= "string" or name == "" or type(leaders) ~= "table" then return nil end
    local index = self.State.LeaderIndex
    if not index or index.source ~= leaders then
        index = { source = leaders, names = {} }
        for leaderName, entry in pairs(leaders) do
            index.names[leaderName:lower()] = leaderName
            for _, n in ipairs(type(entry) == "table" and type(entry.names) == "table" and entry.names or {}) do
                index.names[n:lower()] = leaderName
            end
        end
        self.State.LeaderIndex = index
    end
    local leaderName = index.names[name:lower()]
    if leaderName then return leaderName, leaders[leaderName] end
    return nil
end

-- The figure you're dealing with: a leader you've targeted, a boss you've targeted in its
-- dungeon or raid, or the boss whose scene is playing. Returns a table or nil.
function Engine:FigureAt()
    local targetName = UnitExists("target") and not UnitIsPlayer("target") and not UnitIsDead("target")
        and Clean(UnitName("target")) or nil
    if targetName then
        local leaderName, leader = self:LeaderFor(targetName)
        if leaderName then return { kind = "leader", name = leaderName, entry = leader } end
    end
    local key = self:LoreInstance()
    if key then
        local bossName, entry
        if targetName then bossName, entry = self:LoreBossFor(targetName, key) end
        if bossName then return { kind = "boss", name = bossName, entry = entry, key = key } end
        local npc = targetName and self.NpcFigure and self:NpcFigure(targetName)
        if npc then return npc end
        if not bossName then
            bossName = self:SceneBoss()
            if bossName then bossName, entry = self:LoreBossFor(bossName, key) end
        end
        if bossName then return { kind = "boss", name = bossName, entry = entry, key = key } end
        return nil
    end
    -- A notable NPC, or any friendly one by its role (innkeeper, guard...)
    if targetName and self.NpcFigure then return self:NpcFigure(targetName) end
    return nil
end

-- One pool for this figure, the button (Greet, Say, Taunt) and who you are: deckKey, pool or nil
function Engine:FigurePool(fig, mode)
    if type(fig) ~= "table" then return nil end
    if fig.kind == "boss" and mode == "Taunt" then return self:BossLorePool(fig.key, fig.name) end
    local entry = type(fig.entry) == "table" and fig.entry[mode]
    entry = type(entry) == "table" and entry or {}
    local race = self.ActiveContext and self.ActiveContext.race
    local _, class = UnitClass("player")
    class = Clean(class)
    local faction = Clean(UnitFactionGroup("player"))
    local function sub(t, k) return type(t) == "table" and k and t[k] or nil end
    local side = type(fig.entry) == "table" and fig.entry.faction
    local sideLines
    if (fig.kind == "leader" or fig.kind == "npc") and (side == "Alliance" or side == "Horde") then
        sideLines = (faction == side) and entry.Own or entry.Other
    end
    local layers = {
        entry.Any,
        sideLines,
        (faction == "Alliance" or faction == "Horde") and entry[faction] or nil,
        sub(entry.Races, race),
        sub(entry.Classes, class),
        n = 5,
    }
    -- Bosses also get a few of the lines any boss can have
    if fig.kind == "boss" then
        local shared = type(self.Data.BossLoreShared) == "table" and self.Data.BossLoreShared[mode]
        layers.n = 6
        layers[6] = { pool = shared, cap = Tune.BOSS_SHARED_IN_DECK }
    end
    local deckKey = "Figure_" .. tostring(fig.key) .. "_" .. (fig.deckName or fig.name) .. "_" .. mode .. "_" .. tostring(faction)
        .. "_" .. tostring(race) .. "_" .. tostring(class)
    return self:MixedPool(deckKey, layers)
end

-- Greet, Say something or Taunt aimed at a figure. Returns true if it spoke, true, "gap" if
-- the button is still on its short gap, false if there's no figure or no line.
function Engine:AddressFigure(mode, hardware, fig)
    fig = fig or self:FigureAt()
    if not fig then return false end
    local now = GetTime()
    local spoke = self.State.FigureSpokeAt
    if type(spoke) ~= "table" then spoke = {}; self.State.FigureSpokeAt = spoke end
    if mode == "Taunt" then
        if now - (self.State.TauntedAt or -math.huge) < Tune.TAUNT_BUTTON_GAP then return true, "gap" end
    elseif now - (spoke[mode] or -math.huge) < Tune.FIGURE_GAP then
        return true, "gap"
    end
    local deckKey, pool = self:FigurePool(fig, mode)
    if not pool then return false end
    local line = self:GetShuffledLine(deckKey, pool)
    if not line then return false end
    local onTarget = UnitExists("target") and not UnitIsPlayer("target")
        and Clean(UnitName("target")) ~= nil and (self:LeaderFor(Clean(UnitName("target"))) == fig.name
        or (fig.key and self:LoreBossFor(Clean(UnitName("target")), fig.key) == fig.name)
        or fig.onTarget == true)
    self.Cooldowns.GlobalBreath = 0
    self.State.ExplicitLine = true
    if mode == "Greet" then self.State.OathMoment = "Greet" end
    self.State.SituationTokens = { boss = fig.name, mob = fig.name, dungeon = fig.key, npc = fig.name }
    local okSpeak, ok = self:Try("Speak", self.Speak, self, line, "SAY", onTarget and "target" or nil,
        { key = mode .. "_Manual", duration = 2 }, nil, hardware)
    self.State.SituationTokens = nil
    self.State.OathMoment = nil
    self.State.ExplicitLine = nil
    ok = okSpeak and ok
    if ok then
        spoke[mode] = now
        if mode == "Taunt" then self.State.TauntedAt = now end
        self:Debug(mode:lower() .. " to " .. fig.name .. " (" .. tostring(deckKey) .. ")")
    end
    return ok
end

-- Taunt on charge: Charge or Intercept (Feral Charge for druids) at an enemy player of the
-- other faction says a taunt every time, when "Taunt when I charge" is ticked (My Voice >
-- Enemy Faction). Uses your taunt level, Civil when taunts are Off. Returns true if it spoke.
function Engine:TryChargeTaunt(name, hardware)
    if not (MonologueCharDB and MonologueCharDB.tauntOnCharge) then return false end
    if type(name) ~= "string" or not Tune.TAUNT_CHARGE_SPELLS[name:lower()] then return false end
    if not IsHostilePlayer("target") then return false end
    local ok = self:TauntNow(hardware, true, Tune.TAUNT_CHARGE_GAP)
    if ok then
        self:Debug("charge taunt: " .. name)
        self:NoteFightLine(nil, "target")
    end
    return ok
end

-- Rescues: a taunt ability at a creature that's hitting someone in your group. As the taunt
-- goes out you may name them (a buddy's Rescue lines, else Protect taunts), and their
-- Monologue hears about it (comm A) and may thank you on their next key press. Without the
-- comm (a tank with no Monologue, or aggro won back by hitting it), the rescued player's own
-- threat dropping does the same (CheckAggroLost).
Tune.RESCUE_TAUNT_SPELLS = { ["taunt"] = true, ["growl"] = true, ["mocking blow"] = true,
    ["challenging shout"] = true, ["challenging roar"] = true }
Tune.RESCUE_TAUNT_CHANCE = 0.5     -- the tank's line, when a taunt takes something off a friend
Tune.RESCUE_TAUNT_GAP = 30         -- ...at most this often
Tune.RESCUED_CHANCE = 0.75         -- the friend's thanks, when the tank's Monologue tells them
Tune.RESCUED_LOCAL_CHANCE = 0.4    -- ...when only their own threat says so
Tune.RESCUED_GAP = 30
Tune.RESCUE_HEALER_CLASSES = { PRIEST = true, DRUID = true, SHAMAN = true, PALADIN = true }
Tune.RESCUED_HEALER_SHARE = 0.6

-- A taunt ability at a creature on `unit` that's hitting someone in your group (not you):
-- returns their unit and short name, or nil
function Engine:RescueVictim(spellName, unit)
    unit = unit or "target"
    if type(spellName) ~= "string" or not Tune.RESCUE_TAUNT_SPELLS[spellName:lower()] then return nil end
    if not (UnitExists(unit) and UnitCanAttack("player", unit)) or UnitIsPlayer(unit) or UnitIsDead(unit) then return nil end
    local victim = unit .. "target"
    if not (UnitExists(victim) and UnitIsPlayer(victim)) or UnitIsUnit(victim, "player") then return nil end
    if not (UnitInParty(victim) or UnitInRaid(victim)) then return nil end
    local name = ShortName(UnitName(victim))
    if not name then return nil end
    return victim, name
end

-- UNIT_SPELLCAST_SENT: a taunt ability at a creature on a friend. A moment later
-- (Tune.RESCUE_CHECK_DELAY) see where it went: onto you, the friend is told (comm A);
-- still on them, the taunt was resisted.
Tune.RESCUE_CHECK_DELAY = 1.2
Tune.RESCUE_RESIST_SPELLS = { ["taunt"] = true, ["growl"] = true, ["mocking blow"] = true }
Tune.RESISTED_CHANCE = 0.6
Tune.RESISTED_GAP = 60
function Engine:WatchRescue(spellName)
    local victim, name = self:RescueVictim(spellName)
    if not victim then return end
    local now = GetTime()
    if now - (self.State.RescueSentAt or -math.huge) < 2 then return end
    self.State.RescueSentAt = now
    local guid, mob = Clean(UnitGUID("target")), Clean(UnitName("target"))
    local single = Tune.RESCUE_RESIST_SPELLS[spellName:lower()] or false
    if not guid or not (C_Timer and C_Timer.After) then
        self:ConfirmRescue(name, mob)
        return
    end
    Engine:After(Tune.RESCUE_CHECK_DELAY, function()
        Engine:Try("CheckRescue", Engine.CheckRescue, Engine, guid, name, mob, single)
    end)
end

-- Where the taunted creature went (see WatchRescue)
function Engine:CheckRescue(guid, name, mob, single)
    local found
    for _, unit in ipairs(self:AggroUnits()) do
        if UnitExists(unit) and Clean(UnitGUID(unit)) == guid then found = unit; break end
    end
    if not found or UnitIsDead(found) then return end
    local holder = found .. "target"
    if not UnitExists(holder) then return end
    if UnitIsUnit(holder, "player") then
        self:ConfirmRescue(name, mob)
    elseif single and UnitIsPlayer(holder) and ShortName(UnitName(holder)) == name then
        self:HandleTauntResisted(name, mob)
    end
end

-- The taunt took: tell the friend (they may thank you), and note it for stories
function Engine:ConfirmRescue(name, mob)
    mob = type(mob) == "string" and (mob:gsub("%^", "")) or nil
    local comm = self:CommFor("A", name, nil, mob ~= "" and mob or nil)
    if comm and comm.channel ~= "GUILD" then self:SendCommOnSay(comm) end
    self:Try("AdventureNote", self.AdventureNote, self, "Rescue", { n = name })
end

-- The taunt didn't take: the creature is still on your friend (said on your next key press)
function Engine:HandleTauntResisted(name, mob)
    if not MonologueDB or MonologueDB.momentLines == false or UnitIsDeadOrGhost("player") then return end
    local now = GetTime()
    if now - (self.State.ResistedAt or -math.huge) < Tune.RESISTED_GAP then return end
    if math.random() >= Tune.RESISTED_CHANCE then return end
    local key, pool = self:BuddyPool(name, "Resisted", nil, true)
    if not pool then
        local mine = type(self.ActiveProfile.FoeLines) == "table" and self.ActiveProfile.FoeLines.Context
        local lines = self.Data.AggroLines or {}
        if type(mine) == "table" and UsablePool(mine.Resisted) then
            key, pool = "FoeCtxOwn_Resisted", mine.Resisted
        elseif UsablePool(lines.Resisted) then
            key, pool = "Aggro_Resisted", lines.Resisted
        end
    end
    if not pool then return end
    self.State.ResistedAt = now
    self:Try("TalkLog", self.TalkLog, self, "taunt on " .. tostring(mob or "it") .. " resisted: " .. name .. " still has it")
    self:SayPartyLine(key, pool, 1, name, "reply")
end

-- Your taunt ability at a creature that's hitting a friend: a line naming them. Returns true
-- if it spoke (the cast's own spell line is skipped then).
function Engine:TryRescueTaunt(spellName, hardware)
    local victim, name = self:RescueVictim(spellName)
    if not victim then return false end
    local now = GetTime()
    if now - (self.State.RescueTauntAt or -math.huge) < Tune.RESCUE_TAUNT_GAP then return false end
    if math.random() >= Tune.RESCUE_TAUNT_CHANCE then return false end
    local deckKey, pool = self:BuddyPool(name, "Rescue", nil, true)
    if not pool then
        local mine = type(self.ActiveProfile.FoeLines) == "table" and self.ActiveProfile.FoeLines.Context
        local shared = self.Data.FoeTauntContext and self.Data.FoeTauntContext.Protect
        if type(mine) == "table" and UsablePool(mine.Protect) then
            deckKey, pool = "FoeCtxOwn_Protect", mine.Protect
        elseif UsablePool(shared) then
            deckKey, pool = "FoeCtx_Protect", shared
        end
    end
    if not pool then return false end
    local line = self:GetShuffledLine(deckKey, pool)
    if not line then return false end
    self.Cooldowns.GlobalBreath = 0
    self.State.ExplicitLine = true
    self.State.SituationTokens = { mob = Clean(UnitName("target")), ally = self:PartyDisplayName(name) }
    local okSpeak, ok = self:Try("Speak", self.Speak, self, line, "SAY", "target", { key = "Rescue_Taunt", duration = 2 }, nil, hardware)
    self.State.SituationTokens = nil
    self.State.ExplicitLine = nil
    ok = okSpeak and ok
    if ok then
        self.State.RescueTauntAt = now
        self:Debug("rescue taunt: " .. name)
        self:Try("NoteFightLine", self.NoteFightLine, self, nil, "target")
    end
    return ok
end

-- Someone took a creature off you: thank them (said on your next key press). heard: their
-- Monologue told you (comm A); otherwise your own threat dropped (CheckAggroLost).
function Engine:HandleRescued(tank, mob, heard)
    if not MonologueDB or MonologueDB.momentLines == false then return end
    if type(tank) ~= "string" or tank == "" or UnitIsDeadOrGhost("player") then return end
    local now = GetTime()
    if heard then self.State.RescueHeardAt = now end
    -- For stories: one note per rescue (a comm and a threat drop for the same one count once)
    if now - (self.State.RescueNotedAt or -math.huge) >= 3 then
        self.State.RescueNotedAt = now
        self:Try("AdventureNote", self.AdventureNote, self, "Rescued", { n = tank })
    end
    if now - (self.State.RescuedAt or -math.huge) < Tune.RESCUED_GAP then return end
    if math.random() >= (heard and Tune.RESCUED_CHANCE or Tune.RESCUED_LOCAL_CHANCE) then return end
    local key, pool = self:BuddyPool(tank, "Rescued")
    if not pool then
        local lines = self.Data.AggroLines or {}
        local _, class = UnitClass("player")
        class = Clean(class)
        if class and Tune.RESCUE_HEALER_CLASSES[class] and UsablePool(lines.RescuedHealer)
            and math.random() < Tune.RESCUED_HEALER_SHARE then
            key, pool = "Aggro_RescuedHealer", lines.RescuedHealer
        elseif UsablePool(lines.Rescued) then
            key, pool = "Aggro_Rescued", lines.Rescued
        end
    end
    if not pool then return end
    self:Try("TalkLog", self.TalkLog, self, tank .. " took " .. (mob or "something") .. " off you: thanking them")
    -- Taken now, so a comm and a threat drop for the same rescue never both speak
    self.State.RescuedAt = now
    self:SayPartyLine(key, pool, 1, tank, "reply")
end

-- Units that may show the creature hitting you: your target, focus, mouseover, what your
-- group is targeting, and nameplates (two lists, party and raid, built once)
function Engine:AggroUnits()
    local lists = self.AggroUnitLists
    if not lists then
        lists = { party = { "target", "focus", "mouseover" }, raid = { "target", "focus", "mouseover" } }
        for i = 1, 4 do lists.party[#lists.party + 1] = "party" .. i .. "target" end
        for i = 1, 40 do lists.raid[#lists.raid + 1] = "raid" .. i .. "target" end
        for i = 1, 40 do
            lists.party[#lists.party + 1] = "nameplate" .. i
            lists.raid[#lists.raid + 1] = "nameplate" .. i
        end
        self.AggroUnitLists = lists
    end
    return (IsInRaid and IsInRaid()) and lists.raid or lists.party
end

-- Tanking: a warrior, or a tank's form or aura (bear, Righteous Fury)
Tune.RESCUE_TANK_AURAS = { "Bear Form", "Dire Bear Form", "Righteous Fury" }
function Engine:IsTanking(unit)
    unit = unit or "player"
    local _, class = UnitClass(unit)
    if Clean(class) == "WARRIOR" then return true end
    return self:HasBuffNamed(unit, Tune.RESCUE_TANK_AURAS)
end

-- A groupmate (not you, alive) who's tanking: short name, or nil
function Engine:GroupTank()
    local prefix, count = "party", 4
    if IsInRaid and IsInRaid() then prefix, count = "raid", 40 end
    for i = 1, count do
        local unit = prefix .. i
        if UnitExists(unit) and not UnitIsUnit(unit, "player") and not UnitIsDeadOrGhost(unit)
            and self:IsTanking(unit) then
            return ShortName(UnitName(unit))
        end
    end
    return nil
end

-- The creatures on you right now (by GUID, at most Tune.AGGRO_MOBS_MAX), added to State.AggroMobs
Tune.AGGRO_MOBS_MAX = 5
function Engine:NoteAggroMobs()
    local mobs = self.State.AggroMobs or {}
    self.State.AggroMobs = mobs
    for _, unit in ipairs(self:AggroUnits()) do
        if #mobs >= Tune.AGGRO_MOBS_MAX then return end
        if UnitExists(unit) and UnitCanAttack("player", unit) and not UnitIsPlayer(unit)
            and UnitIsUnit(unit .. "target", "player") then
            local guid = Clean(UnitGUID(unit))
            local known = false
            for _, g in ipairs(mobs) do if g == guid then known = true end end
            if guid and not known then mobs[#mobs + 1] = guid end
        end
    end
end

-- UNIT_THREAT_SITUATION_UPDATE (player). Status 2 or 3: something is on you (remember it;
-- mid-fight and not the tank, you pulled it: CheckPulledAggro). Down to 1 or 0: if one of
-- those creatures is now on a groupmate, they took it (HandleRescued), or as the tank you
-- lost it (HandleAggroLost).
Tune.PULLED_CHANCE = 0.4
Tune.PULLED_GAP = 45
Tune.PULLED_MIN_FIGHT = 3        -- seconds into the fight: opening it yourself isn't a pull
Tune.AGGRO_LOST_CHANCE = 0.35
Tune.AGGRO_LOST_GAP = 45
function Engine:CheckAggroLost()
    if not UnitThreatSituation then return end
    local status = Clean(UnitThreatSituation("player"))
    local was = self.State.ThreatStatus
    self.State.ThreatStatus = status
    if not (IsInGroup and IsInGroup()) then self.State.AggroMobs = nil; return end
    if type(status) ~= "number" then return end
    local wasHolding = type(was) == "number" and was >= 2
    if status >= 2 then
        if not wasHolding then
            self.State.AggroMobs = nil
            if status == 3 then self:Try("CheckPulledAggro", self.CheckPulledAggro, self) end
        end
        self:NoteAggroMobs()
        return
    end
    if not wasHolding then return end
    local mobs = self.State.AggroMobs
    self.State.AggroMobs = nil
    if type(mobs) ~= "table" or #mobs == 0 or not UnitAffectingCombat("player") then return end
    local wanted = {}
    for _, guid in ipairs(mobs) do wanted[guid] = true end
    for _, unit in ipairs(self:AggroUnits()) do
        local guid = UnitExists(unit) and Clean(UnitGUID(unit))
        if guid and wanted[guid] then
            wanted[guid] = nil
            local holder = unit .. "target"
            if not UnitIsDead(unit) and UnitExists(holder) and UnitIsPlayer(holder) and not UnitIsUnit(holder, "player")
                and (UnitInParty(holder) or UnitInRaid(holder)) then
                local name = ShortName(UnitName(holder))
                if name then
                    if self:IsTanking("player") then
                        if not self:IsTanking(holder) then self:HandleAggroLost(name, Clean(UnitName(unit))) end
                    elseif GetTime() - (self.State.RescueHeardAt or -math.huge) >= 3 then
                        self:HandleRescued(name, Clean(UnitName(unit)), false)
                    end
                    return
                end
            end
        end
    end
end

-- You pulled something off the tank, mid-fight: sorry (on your next key press)
function Engine:CheckPulledAggro()
    if not MonologueDB or MonologueDB.momentLines == false or UnitIsDeadOrGhost("player") then return end
    if not UnitAffectingCombat("player") then return end
    local now = GetTime()
    if now - (self.State.CombatStartAt or now) < Tune.PULLED_MIN_FIGHT then return end
    if now - (self.State.PulledAt or -math.huge) < Tune.PULLED_GAP then return end
    if self:IsTanking("player") then return end
    local tank = self:GroupTank()
    if not tank or math.random() >= Tune.PULLED_CHANCE then return end
    local key, pool = self:BuddyPool(tank, "Pulled")
    if not pool then
        local lines = self.Data.AggroLines or {}
        if UsablePool(lines.Pulled) then key, pool = "Aggro_Pulled", lines.Pulled end
    end
    if not pool then return end
    self.State.PulledAt = now
    self:Try("TalkLog", self.TalkLog, self, "pulled aggro off " .. tank .. ": sorry")
    self:SayPartyLine(key, pool, 1, tank, "reply")
end

-- You're the tank and lost a creature to someone who isn't: a grumble (next key press)
function Engine:HandleAggroLost(holder, mob)
    if not MonologueDB or MonologueDB.momentLines == false or UnitIsDeadOrGhost("player") then return end
    local now = GetTime()
    if now - (self.State.AggroLostAt or -math.huge) < Tune.AGGRO_LOST_GAP then return end
    if math.random() >= Tune.AGGRO_LOST_CHANCE then return end
    local key, pool = self:BuddyPool(holder, "Lost")
    if not pool then
        local lines = self.Data.AggroLines or {}
        if UsablePool(lines.Lost) then key, pool = "Aggro_Lost", lines.Lost end
    end
    if not pool then return end
    self.State.AggroLostAt = now
    self:Try("TalkLog", self.TalkLog, self, holder .. " pulled " .. tostring(mob or "something") .. " off you: grumbling")
    self:SayPartyLine(key, pool, 1, holder, "reply")
end

function Engine:HandleTargetChanged()
    -- Upgrade any first-name-only friend, rival or duel entry for this player first
    self:RefreshStoredNames("target")

    self:HandleFriendlyTarget()

    -- In combat, keep the engagement record current. This also discards it when the new
    -- target is a creature, pet or guard, so only real players can become rivals.
    if UnitAffectingCombat("player") then
        self:MarkEngaged()
    end

    -- Rival tier lines are for enemy players only
    if not IsHostilePlayer("target") or UnitIsDeadOrGhost("target") then return end

    -- A sworn enemy while grouped: warn the party (once per enemy every 5 minutes)
    self:Try("CheckNemesisSpot", self.CheckNemesisSpot, self, "target")

    if IsInPvPInstance() then return end

    local tName = UnitNameAndRealm("target") -- full name, spaces kept, realm removed
    if not tName then return end

    local tier = self:GetRivalTier(tName)
    local pvpLines = self.ActiveProfile.PvPLines
    if type(pvpLines) ~= "table" then return end

    local pool, categoryKey = pvpLines[tier], "PvP_" .. tier
    if not pool and tier == "DejaVu" then
        pool = pvpLines.FirstClash
    end
    -- First clashes and repeat-zone fights sometimes use a line written for this zone
    if tier == "FirstClash" or tier == "DejaVu" then
        local zoneKey, zonePool = self:GetZonePool()
        if zonePool and (not pool or math.random() < Tune.ZONE_LINE_CHANCE) then
            pool, categoryKey = zonePool, zoneKey
        end
    end
    -- Below the grudge tiers, the line may react to the enemy's class instead
    -- (or to their race or faction, with an allegiance that cares)
    if tier == "FirstClash" or tier == "DejaVu" or tier == "Rematch" then
        local options = {}
        local keys = PlayerFoeKeys("target")
        keys[#keys + 1] = VsClassKey("target")
        for _, key in ipairs(keys) do
            local foePool, foeDeck = self:GetSituationPool(key)
            if foePool then options[#options + 1] = { foePool, foeDeck } end
        end
        if #options > 0 and math.random() < self:GetSituationChance() then
            local pick = options[math.random(#options)]
            pool, categoryKey = pick[1], pick[2]
        end
        -- Taunts (My Voice > Enemy Faction), at the meanness you picked
        local tauntKey = self:TauntKey("target")
        if tauntKey and math.random() < Tune.TAUNT_SHARE then
            local tauntPool, tauntDeck = self:GetSituationPool(tauntKey)
            if tauntPool then pool, categoryKey = tauntPool, tauntDeck end
        end
    end
    -- Someone you have a record with: half the time the line reflects the score
    -- (ahead: cocky; behind: bitter; tied: let's settle it)
    local rival = self:GetRival(tName)
    if rival and math.random() < Tune.RIVAL_SCORE_SHARE then
        local scorePool, scoreDeck = self:GetRivalScorePool(rival)
        if scorePool then pool, categoryKey = scorePool, scoreDeck end
    end
    if pool then
        self:ProcessTrigger(3, categoryKey, pool, Tune.PVP_CHANCE, "target", Tune.PVP_EMOTE_TOKEN)
    end
end

---------------------------------------------------------------------------
-- Combat Reactions
---------------------------------------------------------------------------

function Engine:HandlePlayerHealth()
    local hp = Clean(UnitHealth("player"))
    local maxHp = Clean(UnitHealthMax("player"))
    if not hp or not maxHp or maxHp <= 0 then return end

    local ratio = hp / maxHp
    self:CheckPartyLowHealth(ratio)
    if self.State.LowHealthArmed then
        if ratio > 0 and ratio <= Tune.LOW_HP_THRESHOLD and UnitAffectingCombat("player") then
            self.State.LowHealthArmed = false
            local reactions = self.ActiveProfile.SpellReactions
            local classPool = type(reactions) == "table" and reactions.Tier3_LowHP or nil
            local deckKey, pool = self:MoodPool("LowHP")
            if not pool then
                deckKey, pool = self:PickLayeredPool("LowHP", "Spell_Tier3_LowHP", classPool, "low health")
            end
            -- A buddy in your group (your healer, say): a line aimed at them now and then
            local buddyDeck, buddyPool = self:BuddyGroupPool("LowHP")
            if buddyPool then deckKey, pool = buddyDeck, buddyPool end
            if pool then
                self.State.OathMoment = "LowHP"
                self:Try("ProcessTrigger", self.ProcessTrigger, self, Tune.REACTION_TIERS.Tier3_LowHP, deckKey, pool, Tune.REACTION_CHANCE.Tier3_LowHP, nil)
                self.State.OathMoment = nil
            end
        end
    elseif ratio >= Tune.LOW_HP_REARM then
        self.State.LowHealthArmed = true
    end
end

local function GetSpellNameSafe(spellID)
    if C_Spell and C_Spell.GetSpellName then
        return C_Spell.GetSpellName(spellID)
    end
    if GetSpellInfo then
        local ok, name = pcall(GetSpellInfo, spellID)
        if ok then return name end
    end
    return nil
end

-- Checks every SpellTriggers entry of the active profile against the game client.
-- Data may carry an optional SpellNames = { [spellID] = "Spell Name" } table naming
-- the spell each ID is meant to be. Status per entry:
--   "ok"        the client knows the spell (and its name matches SpellNames, if given)
--   "mismatch"  the client's name for that ID differs from SpellNames (wrong ID)
--   "unknown"   the client has no spell with that ID
function Engine:ValidateSpellTriggers()
    local triggers = self.ActiveProfile.SpellTriggers
    local names = self.ActiveProfile.SpellNames
    local report = { total = 0, ok = 0, problems = {} }
    if type(triggers) ~= "table" then return report end

    local ids = {}
    for spellID in pairs(triggers) do ids[#ids + 1] = spellID end
    table.sort(ids)

    for _, spellID in ipairs(ids) do
        report.total = report.total + 1
        local actual = GetSpellNameSafe(spellID)
        local expected = type(names) == "table" and names[spellID] or nil
        if not actual then
            report.problems[#report.problems + 1] = { id = spellID, status = "unknown", expected = expected }
        elseif expected and actual:lower() ~= expected:lower() then
            report.problems[#report.problems + 1] = { id = spellID, status = "mismatch", expected = expected, actual = actual }
        else
            report.ok = report.ok + 1
        end
    end
    return report
end

---------------------------------------------------------------------------
-- Rival openers
-- When you cast at an enemy player already in your rival ledger, the character calls them
-- out by name as they charge in. Lines come from ActiveProfile.RivalOpeners:
--   RivalOpeners[tier]  (tier: Vendetta, Nemesis, ...; Rematch and Dominance use the
--                        "SwornFoe" pool, and "BloodFeud" is accepted as a Nemesis pool),
--   RivalOpeners.Default,
--   then PvPLines[tier].
-- The cast arrives on UNIT_SPELLCAST_SENT, a player action, so the call-out uses the
-- hardware-event SAY (YELL for Nemesis). Each rival is called out at most once per 90s
-- (tier 7 cooldown, keyed per rival), and background speech rules like the 45s breath lock
-- still apply.
---------------------------------------------------------------------------

-- True when the spell is harmful (an attack or a pull); unknown counts as harmful
local function IsOffensiveSpell(spellID)
    local isHarmful = C_Spell and C_Spell.IsSpellHarmful
    if type(isHarmful) ~= "function" then return true end
    local ok, harmful = pcall(isHarmful, spellID)
    if not ok or harmful == nil then return true end
    return Clean(harmful) ~= false
end

Tune.RIVAL_OPENER_TIERS = { BloodFeud = true, Vendetta = true, SwornFoe = true, Nemesis = true }
Tune.RIVAL_OPENER_TIER_POOLS = { Rematch = "SwornFoe", Dominance = "SwornFoe", Nemesis = "BloodFeud" }
Tune.RIVAL_OPENER_MIN_ENCOUNTERS = 2
Tune.RIVAL_OPENER_SPELL_CHANCE = 0.85   -- gap-closer / opener spells
Tune.RIVAL_OPENER_FIRST_CHANCE = 0.50   -- the first spell of the engagement, whatever it is
-- Classic gap-closers and openers, matched by spell name so every rank counts
Tune.RIVAL_OPENER_SPELLS = {
    ["charge"] = true, ["intercept"] = true, ["feral charge"] = true,
    ["cheap shot"] = true, ["ambush"] = true, ["pyroblast"] = true, ["aimed shot"] = true,
}

-- Returns true if a call-out line was spoken
function Engine:TryRivalOpener(spellID, hardware, sigName)
    if not IsHostilePlayer("target") or UnitIsDeadOrGhost("target") or IsInPvPInstance() then return false end
    local guid = Clean(UnitGUID("target"))
    if not IsPlayerGUID(guid) then return false end

    -- Is this the first attack you've made on this player since combat last ended? Buffs,
    -- stances and shouts (Battle Stance, Battle Shout, ...) don't use up the first cast.
    local casts = self.State.EngagementCasts
    local offensive = IsOffensiveSpell(spellID)
    local isFirstCast = offensive and not casts[guid]
    if offensive then casts[guid] = true end

    local fullName = GetFullPlayerName("target")
    local rival, key = self:GetRival(fullName)
    if not rival then return false end

    local tier = self:GetRivalRecordTier(rival) or "FirstClash"
    local encounters = (rival.kills or 0) + (rival.deaths or 0)
    if not (Tune.RIVAL_OPENER_TIERS[tier] or Tune.RIVAL_OPENER_TIER_POOLS[tier] == "SwornFoe"
        or encounters >= Tune.RIVAL_OPENER_MIN_ENCOUNTERS) then
        self:Debug("rival opener skipped: " .. tostring(fullName) .. " is only tier " .. tier)
        return false
    end

    -- Gap-closers call a rival out most of the time; any other signature move only as your
    -- first attack. Filler moves never do.
    local spellName = sigName or self:GetSignatureName(spellID)
    local isOpenerSpell = spellName ~= nil and Tune.RIVAL_OPENER_SPELLS[spellName:lower()] == true
    local chance = isOpenerSpell and Tune.RIVAL_OPENER_SPELL_CHANCE
        or ((sigName and isFirstCast) and Tune.RIVAL_OPENER_FIRST_CHANCE or nil)
    if not chance then
        local skips, now = self.State.RivalSkipLog, GetTime()
        local skipKey = tostring(spellName)
        if now - (skips[skipKey] or -math.huge) >= 30 then
            skips[skipKey] = now
            self:Debug("rival opener skipped: " .. skipKey .. " is not a gap-closer or a signature first attack")
        end
        return false
    end

    -- Pick the pool: RivalOpeners[tier] > its alias > Default > PvPLines[tier]
    local pool, source
    local openers = self.ActiveProfile.RivalOpeners
    if type(openers) == "table" then
        local alias = Tune.RIVAL_OPENER_TIER_POOLS[tier]
        if UsablePool(openers[tier]) then
            pool, source = openers[tier], "RivalOpeners." .. tier
        elseif alias and UsablePool(openers[alias]) then
            pool, source = openers[alias], "RivalOpeners." .. alias
        elseif UsablePool(openers.Default) then
            pool, source = openers.Default, "RivalOpeners.Default"
        end
    end
    if not pool then
        local pvpLines = self.ActiveProfile.PvPLines
        if type(pvpLines) == "table" and UsablePool(pvpLines[tier]) then
            pool, source = pvpLines[tier], "PvPLines." .. tier
        end
    end
    if not pool then
        self:Debug("rival opener skipped: no line pool for tier " .. tier)
        return false
    end

    local openerDeck = "RivalOpener_" .. key
    if math.random() < Tune.RIVAL_SCORE_SHARE then
        local scorePool, scoreDeck = self:GetRivalScorePool(rival)
        if scorePool then pool, source, openerDeck = scorePool, scoreDeck, scoreDeck end
    end

    local chatType = (tier == "Nemesis" or tier == "BloodFeud") and "YELL" or "SAY"
    self:Debug(string.format("rival opener: %s (tier %s, %d encounters) cast %s [opener=%s, first=%s] chance %.2f, pool %s, %s",
        tostring(fullName), tier, encounters, tostring(spellName), tostring(isOpenerSpell), tostring(isFirstCast),
        chance, source, chatType))
    return self:ProcessTrigger(7, openerDeck, pool, chance, "target", nil, chatType, hardware) and true or false
end

---------------------------------------------------------------------------
-- Pull-based combat pacing (mobs)
-- Each combat start against mobs counts as a pull. After a rolled number of pulls the
-- next offensive cast says one pull line in /s, then the count resets. The rolled range
-- comes from MonologueDB.pullEvery (the "about every N pulls" slider), N-1 to N+1.
-- Routine (Tier2) reactions against mobs come ONLY from this; Tier1_MajorCD reactions,
-- battle cries, rival call-outs and queued-line flushes are unaffected.
---------------------------------------------------------------------------

Tune.PULL_SPEECH_COOLDOWN = 15   -- seconds; the pull line's own category cooldown
Tune.OPENING_SPELL_SHARE = 0.70   -- pull lines that use the spell's own lines
Tune.OWN_OPENERS_SHARE = 0.80     -- a move without its own lines: pulls that use your CombatOpeners instead of its kind's pool
Tune.OPENING_SITUATION_SHARE = 0.20 -- pull lines that react to the moment (the last 10%: clan, traits, race...)
Tune.BIG_SPELL_CHANCE = 0.5      -- a big cooldown (SpellLines[...].big) speaking mid-fight
Tune.PVP_SPELL_CHANCE = 0.3      -- a signature move used on an enemy player
Tune.PREPULL_WINDOW = 3          -- seconds in which combat starting belongs to an opening cast

-- min, max, label for the pull pacing. MonologueDB.pullEvery (Voice Lines tab slider,
-- 1-10) is the average; each target is rolled one pull either side of it for variety.
function Engine:GetPullPacing()
    local every = math.floor(tonumber(MonologueDB and MonologueDB.pullEvery) or 3)
    if every < 1 then every = 1 end
    if every == 1 then return 1, 1, "every pull" end
    return every - 1, every + 1, "about every " .. every .. " pulls"
end

-- Rolls a target if there is none, or if chattiness changed so it is out of range
function Engine:EnsurePullTarget()
    local low, high = self:GetPullPacing()
    local target = self.State.NextSpeechPull
    if target == nil or (low == nil) ~= (target == math.huge)
        or (low and (target < low or target > high)) then
        self:RollNextSpeechPull()
    end
end

-- e.g. "pull 1/3" or "pull 3/3, armed"
function Engine:DescribePullProgress()
    self:EnsurePullTarget()
    local state = self.State
    local target = state.NextSpeechPull
    if target == math.huge then return "pull lines off" end
    if state.PullSpeechArmed and not state.SpokeThisPull then
        return "line ready for your next attack on a mob"
    end
    return "pull " .. (state.PullCount or 0) .. "/" .. (target and tostring(target) or "?")
end

function Engine:RollNextSpeechPull()
    local low, high = self:GetPullPacing()
    self.State.NextSpeechPull = low and math.random(low, high) or math.huge
    return self.State.NextSpeechPull
end

local function PullTarget()
    return "/" .. (Engine.State.NextSpeechPull == math.huge and "never" or tostring(Engine.State.NextSpeechPull))
end

-- Keeps the Settings tab's pacing readout current while it is open
local function RefreshPacingReadout()
    local ui = MonologueUI
    if ui and ui.RefreshLines then ui:RefreshLines() end
end

-- PLAYER_REGEN_DISABLED: counts the pull, unless an opening cast already said its line
function Engine:OnPullStart()
    local state = self.State
    self:EnsurePullTarget()
    self:CountMobPull()
    -- What this fight is against (nothing left over from the last one)
    state.PullRank, state.FightBoss, state.FightFoe = nil, nil, nil
    if UnitExists("target") and not UnitIsPlayer("target") and UnitCanAttack("player", "target") then
        state.PullRank = Clean(UnitClassification("target"))
        state.FightBoss = self:DungeonBossAt("target")
        local foeKey, foeName = self:FoeKey("target")
        state.FightFoe = foeName and { key = foeKey, name = foeName } or nil
    end

    if state.PrePullSpokeAt and GetTime() - state.PrePullSpokeAt <= Tune.PREPULL_WINDOW then
        -- The opening cast already counted this pull and spoke for it
        state.PrePullSpokeAt = nil
        state.SpokeThisPull = true
        state.PullSpeechArmed = false
        self:Debug("combat pull opened with a pull line (count reset, next line at pull " .. PullTarget():sub(2) .. ")")
        RefreshPacingReadout()
        return
    end
    state.PrePullSpokeAt = nil
    state.SpokeThisPull = false
    -- Fights that start on an enemy player aren't mob pulls: don't spend the mob counter
    if UnitExists("target") and UnitIsPlayer("target") and UnitCanAttack("player", "target") then
        self:Debug("combat started on a player: not counted as a mob pull")
        return
    end
    state.PullCount = math.min((state.PullCount or 0) + 1, state.NextSpeechPull)
    state.PullSpeechArmed = state.PullCount >= state.NextSpeechPull
    self:Debug("combat pull " .. state.PullCount .. PullTarget() .. (state.PullSpeechArmed and " -> armed" or ""))
    RefreshPacingReadout()
end

---------------------------------------------------------------------------
-- Signature moves. Only spells with a SpellLines pool can lead to speech; every other
-- cast (Heroic Strike, Rend, Fireball spam, ...) is filler and stays silent.
--   SpellLines["Charge"] = { Default = {...}, EagerRookie = {...}, CynicalMercenary = {...},
--                            GrizzledVeteran = {...}, ZealousCrusader = {...}, big = true|nil }
-- The active persona's pool is used when it has one, else Default. A plain list is read as
-- Default. big = true marks a major cooldown that may also speak mid-fight.
---------------------------------------------------------------------------

-- English name used for SpellLines lookups: the class pack's SpellNames[spellID] first (so
-- non-English clients still match), then the client's own spell name
function Engine:GetSignatureName(spellID)
    local names = self.ActiveProfile.SpellNames
    local name = type(names) == "table" and names[spellID] or nil
    if type(name) ~= "string" then name = Clean(GetSpellNameSafe(spellID)) end
    return type(name) == "string" and name or nil
end

-- Returns name, entry, category, fromKind for a signature spell, or nil for filler. A spell with its
-- own SpellLines keeps them (category is your Abilities-tab choice, if any); any other spell
-- speaks from its kind's pool (see the Ability Mapper). "None" silences a spell.
-- Engineering gadgets, by (lower-case) spell name: the first pattern that matches gives the
-- kind. Lines: ActiveProfile.EngineeringLines[kind] (a character sheet), else
-- Data.EngineeringLines[kind] (situations/Engineering.lua).
Tune.ENGINEERING_SPELLS = {
    { "explosive sheep", "Sheep" }, { "dragonling", "Pet" }, { "battle chicken", "Pet" },
    { "net%-o%-matic", "Net" }, { "death ray", "Gadget" }, { "shrink ray", "Gadget" },
    { "discombobulat", "Gadget" }, { "mind control cap", "Gadget" }, { "dragon gun", "Explosive" },
    { "mortar", "Explosive" }, { "grenade", "Explosive" }, { "bomb", "Explosive" },
    { "dynamite", "Explosive" }, { "sapper", "Explosive" }, { "land mine", "Explosive" },
    { "the big one", "Explosive" }, { "rocket boots", "Escape" }, { "cloaking", "Escape" },
    { "harm prevention", "Escape" }, { "repair bot", "Utility" }, { "target dummy", "Utility" },
    { "jumper cables", "Utility" }, { "firework", "Utility" },
}
function Engine:EngineeringKind(name)
    if type(name) ~= "string" then return nil end
    local lower = name:lower()
    for _, rule in ipairs(Tune.ENGINEERING_SPELLS) do
        if lower:find(rule[1]) then return rule[2] end
    end
    return nil
end

function Engine:GetSignatureEntry(spellID)
    local name = self:GetSignatureName(spellID)
    if not name then return nil end
    local category, how = self:GetAbilityCategory(name, spellID)
    if category == "None" then return nil end
    local spellLines = self.ActiveProfile.SpellLines
    local entry = type(spellLines) == "table" and spellLines[name] or nil
    if type(entry) == "table" then
        return name, entry, (how == "chosen") and category or nil
    end
    -- An engineering gadget (grenade, sheep, dragonling...): its own lines, the character
    -- sheet's first
    local gadget = self:EngineeringKind(name)
    if gadget then
        local own = type(self.ActiveProfile.EngineeringLines) == "table" and self.ActiveProfile.EngineeringLines[gadget] or nil
        local shared = self.Data.EngineeringLines and self.Data.EngineeringLines[gadget]
        local pool = UsablePool(own) and own or shared
        if UsablePool(pool) then
            if pool.midChance == nil and type(shared) == "table" then pool.midChance = shared.midChance end
            return name, pool, nil
        end
    end
    if not category then return nil end
    local pool = self:AbilityPool(category)
    if not pool then return nil end
    return name, pool, category, true
end

-- Returns deckKey, pool, label for a signature entry (nil if it has no usable lines)
-- What the signature move is being used on, most specific first: a rare, an elite, an enemy
-- player, while you're hurt, or in a group. Returns contextKey, share (how often a context
-- line is used when one applies), or nil.
Tune.SPELL_CONTEXT_SHARE = { Rare = 0.75, Elite = 0.6, Player = 0.6, Hurt = 0.5, Party = 0.3 }
function Engine:GetSpellContext(unit)
    unit = unit or "target"
    if UnitExists(unit) and UnitCanAttack("player", unit) and not UnitIsDeadOrGhost(unit) then
        if UnitIsPlayer(unit) then return "Player", Tune.SPELL_CONTEXT_SHARE.Player end
        local rank = Clean(UnitClassification(unit))
        if rank == "rare" or rank == "rareelite" or rank == "worldboss" then return "Rare", Tune.SPELL_CONTEXT_SHARE.Rare end
        if rank == "elite" then return "Elite", Tune.SPELL_CONTEXT_SHARE.Elite end
    end
    local hp, maxHp = Clean(UnitHealth("player")), Clean(UnitHealthMax("player"))
    if type(hp) == "number" and type(maxHp) == "number" and maxHp > 0 and hp / maxHp < 0.35 then
        return "Hurt", Tune.SPELL_CONTEXT_SHARE.Hurt
    end
    if IsInGroup and IsInGroup() then return "Party", Tune.SPELL_CONTEXT_SHARE.Party end
    return nil
end

-- Returns deckKey, pool, label for a signature move. When the move is used on something that
-- matters (see GetSpellContext), the line usually comes from the spell's own context pool
-- (SpellLines["Charge"].Elite) or the shared one (Data.SpellContextLines.Elite).
function Engine:ResolveSpellPool(name, entry, unit)
    local context, share = self:GetSpellContext(unit)
    if context and type(entry) == "table" and math.random() < share then
        local own = entry[context]
        if UsablePool(own) and self:AnyLineAvailable(own) then
            return "SpellLines_" .. name .. "_" .. context, own, name .. " [" .. context .. "]"
        end
        local shared = self.Data.SpellContextLines and self.Data.SpellContextLines[context]
        if not entry.ownVoice and UsablePool(shared) and self:AnyLineAvailable(shared) then
            return "SpellContext_" .. context, shared, name .. " [shared " .. context .. "]"
        end
    end
    if UsablePool(entry) then
        return "SpellLines_" .. name, entry, name
    end
    local persona = self.ActiveContext and self.ActiveContext.persona
    if persona and UsablePool(entry[persona]) then
        return "SpellLines_" .. name .. "_" .. persona, entry[persona], name .. " [" .. persona .. "]"
    end
    if UsablePool(entry.Default) then
        return "SpellLines_" .. name .. "_Default", entry.Default, name .. " [Default]"
    end
    return nil
end

-- Repeat guards for fight lines (pull, signature and big-cooldown lines): at most
-- Tune.MAX_COMBAT_LINES per fight, each move once per fight, and a pull line for the same
-- creature or player at most once per Tune.SAME_TARGET_GAP seconds. Low-health and kill
-- lines are not counted. Returns true, or false and the reason.
function Engine:FightLineAllowed(spellName, targetUnit, isPull)
    local state = self.State
    if (state.CombatLines or 0) >= Tune.MAX_COMBAT_LINES then
        return false, (state.CombatLines or 0) .. " lines already this fight"
    end
    if spellName and state.SpellsSaid and state.SpellsSaid[spellName] then
        return false, spellName .. " already spoke this fight"
    end
    if isPull and targetUnit then
        local guid = Clean(UnitGUID(targetUnit))
        local at = guid and state.SpokeToGUID and state.SpokeToGUID[guid]
        if at and GetTime() - at < Tune.SAME_TARGET_GAP then return false, "already spoke to this target" end
    end
    return true
end

function Engine:NoteFightLine(spellName, targetUnit)
    local state = self.State
    state.CombatLines = (state.CombatLines or 0) + 1
    state.SpellsSaid = state.SpellsSaid or {}
    if spellName then state.SpellsSaid[spellName] = true end
    local guid = targetUnit and Clean(UnitGUID(targetUnit))
    if guid then
        local now = GetTime()
        state.SpokeToGUID = state.SpokeToGUID or {}
        for key, at in pairs(state.SpokeToGUID) do
            if now - at >= Tune.SAME_TARGET_GAP then state.SpokeToGUID[key] = nil end
        end
        state.SpokeToGUID[guid] = now
    end
end

function Engine:SayPullLine(targetUnit, spellID, hardware)
    local state = self.State
    local categoryKey = "Pull_Speech"
    local canSpeak, reason = self:CanSpeak(categoryKey)
    if not canSpeak then
        -- Stay armed: the next offensive cast tries again. Logged once per 10s, not per press.
        local now = GetTime()
        if now - (state.PullHeldLoggedAt or -math.huge) >= 10 then
            state.PullHeldLoggedAt = now
            local wait = (reason == "breath") and string.format(", %.0fs left", self.Cooldowns.GlobalBreath - now) or ""
            self:Debug("pull line held (" .. tostring(reason) .. wait .. "), still armed")
        end
        self:DungeonStat("pull", "held back (" .. tostring(reason) .. ")")
        return false
    end
    local name, entry, _, fromKind = self:GetSignatureEntry(spellID)
    local allowed, why = self:FightLineAllowed(name, targetUnit, true)
    if not allowed then
        self:Debug("pull line skipped: " .. why)
        self:DungeonStat("pull", "skipped (" .. why .. ")")
        return false
    end
    local deckKey, pool, source
    if name then deckKey, pool, source = self:ResolveSpellPool(name, entry, targetUnit) end
    -- A move without lines of its own (it speaks for its kind: Heroic Strike, Rend, Fireball
    -- on a class without...) opens with your character's own pull lines most of the time:
    -- the profile's, the class's or the race's CombatOpeners, before the shared kind pool
    if name and fromKind then
        local openers = self.ActiveProfile.CombatOpeners
        if UsablePool(openers) and math.random() < Tune.OWN_OPENERS_SHARE then
            deckKey, pool, source = "CombatOpeners", openers, "your pull lines"
        end
    end
    if not pool then return false end
    -- {spell} names the move for every line drawn and spoken below
    self.State.CurrentSpell = name
    local spoke = self:SayPullLineFrom(targetUnit, hardware, categoryKey, deckKey, pool, source)
    self.State.CurrentSpell = nil
    if spoke then self:NoteFightLine(name, targetUnit) end
    return spoke
end

-- A pull line about the foe itself, FOE_PULL_SHARE of the time. check: roll and remember;
-- take (second call): return key, pool, tokens, deck of the remembered pick.
function Engine:FoePullLine(unit, take)
    if take then
        local pick = self.State.FoePullPick
        self.State.FoePullPick = nil
        if pick then return pick[1], pick[2], pick[3], pick[4] end
        return nil
    end
    self.State.FoePullPick = nil
    local key, name = self:FoeKey(unit)
    if not key or math.random() >= Tune.FOE_PULL_SHARE then return false end
    local pool, deck = self:GetSituationPool(key)
    if not pool then return false end
    self.State.FoePullPick = { key, pool, { mob = name }, deck }
    return true
end

-- The rest of SayPullLine: picks the layer and situation, then speaks
function Engine:SayPullLineFrom(targetUnit, hardware, categoryKey, deckKey, pool, source)
    local state = self.State

    -- Variety Engine: the spell's pool is one layer (25%) among everything this character
    -- has set up (traits, clan, upbringing, allegiance, hometown, anchors, race)
    -- Openings: the move you're using leads. Most pulls (Tune.OPENING_SPELL_SHARE) use the
    -- spell's own lines; the rest react to the moment (a situation: undead, a rare, low
    -- mana...) or come from your identity layers (clan, traits, allegiance, details...).
    -- Rare memory moments (revenge, a grind streak, the first fight after dying or levelling)
    -- can still take any pull.
    local fromLayer = false
    local sitKey, sitPool, sitTokens, sitDeck
    local roll = math.random()
    local bossDeck, bossPool, bossTokens = self:DungeonBossPull(targetUnit)
    local dungeonDeck, dungeonPool
    if not bossPool then dungeonDeck, dungeonPool = self:DungeonPool("Inside") end
    local buddyDeck, buddyPool = self:BuddyGroupPool("Pull")
    if buddyPool and not bossPool then
        -- A buddy in the group: a word over your shoulder as you go in
        sitKey, sitPool, sitTokens, sitDeck = "Buddy", buddyPool, {}, buddyDeck
    elseif bossPool and math.random() < Tune.DUNGEON_BOSS_PULL_SHARE then
        -- A named dungeon boss: its own lines (or the shared ones naming it) most of the time
        sitKey, sitPool, sitTokens, sitDeck = "DungeonBoss", bossPool, bossTokens, bossDeck
    elseif dungeonPool and math.random() < Tune.DUNGEON_PULL_SHARE then
        -- Inside a dungeon you know: a good share of pulls talk about the place itself
        sitKey, sitPool, sitTokens, sitDeck = "Dungeon", dungeonPool, { dungeon = (self:CurrentDungeon()) }, dungeonDeck
    elseif self:FoePullLine(targetUnit) then
        -- Something we recognise (a murloc, the Defias, undead...): a line about it
        sitKey, sitPool, sitTokens, sitDeck = self:FoePullLine(targetUnit, true)
    elseif roll < Tune.OPENING_SPELL_SHARE then
        -- The spell's own line (which already reacts to rares, elites, players, ...)
        sitKey, sitPool, sitTokens, sitDeck = self:PickSituation(targetUnit, true)
    elseif roll < Tune.OPENING_SPELL_SHARE + Tune.OPENING_SITUATION_SHARE then
        -- A reaction to the moment; if nothing applies, the spell's line after all
        sitKey, sitPool, sitTokens, sitDeck = self:PickSituation(targetUnit)
    else
        -- Now and then: clan, traits, allegiance, race, details
        sitKey, sitPool, sitTokens, sitDeck = self:PickSituation(targetUnit, true)
        if not sitKey then
            local mixKey, mixPool, mixLabel = self:PickLayeredPool("Combat")
            if mixPool then
                fromLayer = true
                deckKey, pool, source = mixKey, mixPool, mixLabel .. " (instead of " .. source .. ")"
            end
        end
    end
    if sitKey then
        deckKey, pool, source = sitDeck, sitPool, "situation [" .. sitKey .. "] (instead of " .. source .. ")"
    end

    local line = self:GetShuffledLine(deckKey, pool)
    if not line then return false end
    self:Debug("spell line from " .. source .. ": " .. line)
    if sitKey == "Dungeon" or sitKey == "DungeonBoss" then
        self:DungeonStat("pull", sitKey == "DungeonBoss" and "boss line" or "dungeon line", line)
    else
        self:DungeonStat("pull", "another line (your moves, the moment, your identity)", line)
    end

    -- Always /s; Speak() logs the exact "speech route:" it takes. A line that isn't the
    -- spell's own (a situation or identity reaction) is said bare: no opener or closer.
    self.State.SituationTokens = sitTokens
    self.State.BareLine = (sitKey ~= nil or fromLayer) or nil
    local ok, route = self:Speak(line, "SAY", targetUnit, { key = categoryKey, duration = Tune.PULL_SPEECH_COOLDOWN }, nil, hardware)
    self.State.SituationTokens = nil
    self.State.BareLine = nil
    if ok and sitKey then self:MarkSituationUsed(sitKey, sitTokens) end
    if not ok then
        self:Debug("pull line not spoken (" .. tostring(route) .. "), still armed")
        return false
    end

    state.PullSpeechArmed = false
    state.SpokeThisPull = true
    state.PullCount = 0
    self:RollNextSpeechPull()
    local where = (route == "sent" and "sent to /s")
        or (route == "local" and "shown in your chat frame only (not sent)")
        or (route == "queued" and "queued, not sent yet")
        or (route == "safemode" and "Safe-Mode local print (not sent)")
        or tostring(route)
    self:Debug("pull line " .. where .. "; next line at pull " .. PullTarget():sub(2))
    RefreshPacingReadout()
    return true
end

-- Spell mapping is data-driven: profiles may supply
--   SpellTriggers = { [spellID] = "Tier1_MajorCD" | "Tier2_Routine" }
-- Unmapped casts in combat against a hostile target roll for Tier2_Routine.
-- Spell IDs are rank-specific: list every rank of a ranked spell.
---------------------------------------------------------------------------
-- Everyday moments: eating or drinking, mounting up, walking into an inn or city, a party
-- member falling. Lines from ActiveProfile.Moments, else Data.MomentLines. Said as bare
-- lines (no oath), on the cast press when there is one, else as background speech.
---------------------------------------------------------------------------

Tune.EAT_DRINK_SPELLS = { food = true, drink = true, refreshment = true, ["food & drink"] = true }

-- force: said even with Everyday moments switched off (party banter answers)
function Engine:SayMoment(moment, hardware, name, force)
    if not MonologueDB or (MonologueDB.momentLines == false and not force) then return false end
    local own = type(self.ActiveProfile.Moments) == "table" and self.ActiveProfile.Moments[moment] or nil
    local pool = UsablePool(own) and own or (self.Data.MomentLines and self.Data.MomentLines[moment])
    local banterTopic = moment:match("^Banter_(.+)$")
    if banterTopic and not UsablePool(own) then
        pool = self.Data.BanterLines and self.Data.BanterLines[banterTopic]
    end
    -- Family pools (PetSummon_Imp) share their moment's chance and cooldown
    local baseMoment = moment:match("^(Pet%a+)_%a+$") or moment
    local settings = Tune.MOMENTS[baseMoment] or (banterTopic and Tune.BANTER_MOMENT)
    if not UsablePool(pool) or not settings then return false end
    local categoryKey = "Moment_" .. baseMoment
    self.State.BareLine = true
    self.State.TokenTargetName = name
    self.State.BanterTopic = (not banterTopic and Tune.BANTER_TOPICS[moment]) and moment or nil
    local ok, spoke = self:Try("ProcessTrigger", self.ProcessTrigger, self, Tune.IDENTITY_MOMENT_TIER, categoryKey, pool,
        settings.chance, nil, nil, nil, hardware)
    self.State.BareLine = nil
    self.State.TokenTargetName = nil
    self.State.BanterTopic = nil
    if ok and spoke then
        self.Cooldowns.Categories[categoryKey] = GetTime() + settings.cooldown
        return true
    end
    return false
end

-- A cast that is an everyday moment (food, drink, a mount). Returns true when it spoke.
function Engine:TryEverydayMoment(spellID, hardware)
    if not MonologueDB or MonologueDB.momentLines == false then return false end
    local name = GetSpellNameSafe(spellID)
    if type(name) ~= "string" then return false end
    if Tune.EAT_DRINK_SPELLS[name:lower()] then
        self:Try("MoodEvent", self.MoodEvent, self, "meal")
        return self:SayMoment("EatDrink", hardware)
    end
    local gather = Tune.GATHER_SPELLS[name:lower()]
    if gather then return self:SayMoment(gather, hardware) end
    if C_MountJournal and C_MountJournal.GetMountFromSpell then
        local ok, mountID = pcall(C_MountJournal.GetMountFromSpell, spellID)
        local inInstance = Clean((IsInInstance()))
        if ok and Clean(mountID) and not inInstance then
            return self:SayMoment("Mount", hardware)
        end
    end
    return false
end

-- NPC visits (flight master, mailbox, trainer, quest hand-in): background lines, out of combat
function Engine:HandleNpcVisit(moment)
    if not MonologueDB or not MonologueCharDB then return end
    if UnitAffectingCombat("player") or UnitIsDeadOrGhost("player") then return end
    local name = UnitExists("npc") and ShortName(Clean(UnitName("npc"))) or nil
    -- Turning in a quest: the quest's own lines (or any quest's), else the plain moment
    if moment == "QuestDone" and self.QuestDoneMoment and self:QuestDoneMoment(name) then return end
    -- Lines naming {target} need a name; without one only lines without it are used
    self:SayMoment(moment, nil, name)
end

-- True when a unit with this name is your target, mouseover or focus, or has a nameplate
-- (so it is close by, not shouting from across the zone)
function Engine:IsNameNearby(name)
    for _, unit in ipairs({ "target", "mouseover", "focus" }) do
        if UnitExists(unit) and Clean(UnitName(unit)) == name then return true end
    end
    if C_NamePlate and C_NamePlate.GetNamePlates then
        local ok, plates = pcall(C_NamePlate.GetNamePlates)
        if ok and type(plates) == "table" then
            for _, plate in ipairs(plates) do
                local unit = plate.namePlateUnitToken or (plate.UnitFrame and plate.UnitFrame.unit)
                if unit and Clean(UnitName(unit)) == name then return true end
            end
        end
    end
    return false
end

-- CHAT_MSG_MONSTER_YELL: now and then answer a creature or NPC yelling close by
Tune.YELL_SAME_NPC_GAP = 1800
function Engine:HandleMonsterYell(npcName)
    if not MonologueDB or not MonologueCharDB or MonologueDB.npcYells == false then return end
    npcName = Clean(npcName)
    if type(npcName) ~= "string" or npcName == "" then return end
    if self.State.InRestrictedEncounter or UnitIsDeadOrGhost("player") then return end
    local now = GetTime()
    local answered = self.State.YellAnswered or {}
    self.State.YellAnswered = answered
    if now - (answered[npcName] or -math.huge) < Tune.YELL_SAME_NPC_GAP then return end
    if not self:IsNameNearby(npcName) then return end
    if self:SayMoment("NpcYell", nil, ShortName(npcName) or npcName) then answered[npcName] = now end
end

---------------------------------------------------------------------------
-- Moods (situations/Moods.lua): how your character feels today. Per character, set with
-- /mono mood or on the My Voice tab. A share of greetings, idle, kill and low-health lines
-- come from the mood's pool, and chattiness is nudged.
---------------------------------------------------------------------------
Tune.MOOD_SHARE = 0.4
Tune.MOODS = { Grim = 0.85, Weary = 0.75, Cheerful = 1.1, Fierce = 1.0 } -- chattiness multiplier
Tune.MOOD_ORDER = { "Grim", "Weary", "Cheerful", "Fierce" }

function Engine:GetMood()
    local mood = MonologueCharDB and MonologueCharDB.Mood
    if mood == "Drift" then return (self:DriftingMood()) end   -- engine/Mood.lua
    if type(mood) == "string" and Tune.MOODS[mood] then return mood end
    return nil
end

-- name: a mood (any case), or nil / "off" / "normal" to clear. Returns the mood set, or false
function Engine:SetMood(name)
    if not MonologueCharDB then return false end
    local wanted = type(name) == "string" and name:lower() or ""
    if wanted == "" or wanted == "off" or wanted == "normal" or wanted == "none" then
        MonologueCharDB.Mood = nil
        return nil
    end
    if wanted == "drift" then
        MonologueCharDB.Mood = "Drift"
        return "Drift"
    end
    for _, mood in ipairs(Tune.MOOD_ORDER) do
        if mood:lower() == wanted then
            MonologueCharDB.Mood = mood
            return mood
        end
    end
    return false
end

-- What the mood is set to: a mood, "Drift", or nil
function Engine:MoodSetting()
    if self:MoodDrifts() then return "Drift" end
    return self:GetMood()
end

function Engine:MoodChattiness()
    local mood = self:GetMood()
    return mood and Tune.MOODS[mood] or 1
end

-- kind: Greet, Idle, Kill or LowHP. Returns deckKey, pool (a share of the time) or nil
function Engine:MoodPool(kind)
    local mood = self:GetMood()
    if not mood or math.random() >= Tune.MOOD_SHARE then return nil end
    local lines = self.Data.MoodLines and self.Data.MoodLines[mood]
    local pool = type(lines) == "table" and lines[kind] or nil
    if not UsablePool(pool) then return nil end
    return "Mood_" .. mood .. "_" .. kind, pool
end

---------------------------------------------------------------------------
-- Party banter: when you say a line aloud in a group, Monologue users nearby learn its topic
-- ("B^Kill"). One of them, the same pick on every client, may answer you a moment later.
---------------------------------------------------------------------------
Tune.BANTER_CHANCE = 0.5
Tune.BANTER_COOLDOWN = 120
Tune.BANTER_MOMENT = { chance = 1, cooldown = 60 }
Tune.BANTER_TOPICS = { Kill = true, Idle = true, EatDrink = true, Rest = true, Mount = true, Loot = true, Level = true, Dungeon = true }
-- Dungeon conversations: someone's dungeon line (entering, inside, a boss down, the end) may be
-- answered by another Monologue user, with the answer written for that line when there is one
Tune.DUNGEON_TALK_KINDS = { Enter = true, Inside = true, BossKill = true, Done = true }
Tune.DUNGEON_TALK_CHANCE = 0.6
Tune.DUNGEON_TALK_GAP = 40          -- seconds between your dungeon answers

-- Conversation log (/mono talk): what was heard and sent between Monologue users, and what
-- became of each reply
Tune.TALK_LOG_MAX = 15
function Engine:TalkLog(text)
    local log = self.State.TalkLog or {}
    self.State.TalkLog = log
    log[#log + 1] = ((type(date) == "function" and date("%H:%M:%S")) or "") .. "  " .. tostring(text)
    while #log > Tune.TALK_LOG_MAX do table.remove(log, 1) end
    self:Debug("talk: " .. tostring(text))
end

-- topic: "Kill", "Loot", ... or "Dungeon^<hash of the line>"
function Engine:SendBanterTopic(topic)
    if not MonologueDB or MonologueDB.partyBanter == false then return end
    local base = type(topic) == "string" and topic:match("^(%a+)")
    if not base or not Tune.BANTER_TOPICS[base] or not (IsInGroup and IsInGroup()) then return end
    self:SendComm("B^" .. topic)
end

function Engine:HandleBanter(topic, sender, hash)
    if not MonologueDB or not MonologueCharDB or MonologueDB.partyBanter == false then return end
    local function skip(why) self:TalkLog(sender .. " said a " .. tostring(topic) .. " line: no answer (" .. why .. ")") end
    if not Tune.BANTER_TOPICS[topic] then return end
    local dungeon = topic == "Dungeon"
    if dungeon and not self:CurrentDungeon() then return skip("you're not in the dungeon") end
    -- A word back in the middle of a fight is fine inside a dungeon (it waits for a key press)
    if UnitAffectingCombat("player") and not dungeon then return skip("you're in combat") end
    if UnitIsDeadOrGhost("player") then return skip("you're dead") end
    local ok, visible = pcall(UnitIsVisible, sender)
    if not ok or not Clean(visible) then return skip("too far away") end
    -- The answerer: Monologue users in the group other than the speaker, in name order,
    -- turning over every minute, so every client agrees and only one answers
    local me = self:MyCommName()
    if not me or self:IsMyName(sender) then return end
    local names = { me }
    for name, info in pairs(self.State.PartyIdentities or {}) do
        if name ~= sender and not self:IsMyName(name) and info.banter ~= false then names[#names + 1] = name end
    end
    table.sort(names)
    local pick = names[(math.floor((GetServerTime and GetServerTime() or time()) / 60) % #names) + 1]
    if pick ~= me then return skip(pick .. " answers this one") end
    local now = GetTime()
    local lastKey = dungeon and "DungeonTalkAt" or "BanterAt"
    local gap = dungeon and Tune.DUNGEON_TALK_GAP or Tune.BANTER_COOLDOWN
    local chance = dungeon and Tune.DUNGEON_TALK_CHANCE or Tune.BANTER_CHANCE
    if now - (self.State[lastKey] or -math.huge) < gap then
        return skip(string.format("answered someone %ds ago", math.floor(now - self.State[lastKey])))
    end
    if math.random() >= chance then return skip("not this time, " .. math.floor(chance * 100) .. "% chance") end
    self:TalkLog(sender .. " said a " .. topic .. " line: answering")
    Engine:After(1.5 + math.random() * 2, function()
        local deckKey, pool
        if dungeon then deckKey, pool = Engine:DungeonAnswerPool(sender, hash) end
        if not pool then deckKey, pool = Engine:BanterAnswerPool(topic, sender) end
        -- Once said, tell them, so they can have the last word
        Engine.State.CommOnSay = Engine:CommFor("R", sender, nil, topic)
        local ok, said = Engine:Try("SayPartyLine", Engine.SayPartyLine, Engine, deckKey, pool, 1, sender, "reply")
        Engine.State.CommOnSay = nil
        if ok and said then Engine.State[lastKey] = GetTime() end
    end)
end

---------------------------------------------------------------------------
-- Talking with other Monologue users. Directed messages on MONO_RP (party/raid, or guild for
-- greetings, thanks and duels), each sent only once its line is really said aloud
-- (State.CommOnSay rides along with the line, queued or not):
--   G^name          I just greeted <name>                -> they may greet back
--   R^name^topic    I just answered <name>'s banter      -> they may have the last word
--   T^name          I just thanked <name> for raising me -> they may answer
--   D^name^H        I'm about to duel <name> and run Monologue (sent straight away)
--   D^name^E        I lost to <name> and said so          -> the winner answers
---------------------------------------------------------------------------
Tune.GREET_REPLY_CHANCE = 0.8
Tune.GREET_REPLY_COOLDOWN = 600
Tune.GROUP_GREET_GAP = 1800       -- greeted someone: no automatic greeting again for 30 min,
                                  -- and none at all while you're still grouped with them
Tune.BANTER_CLOSE_CHANCE = 0.5
Tune.BANTER_CLOSE_COOLDOWN = 120
Tune.BANTER_RELATION_SHARE = 0.6
Tune.REZ_THANKS_CHANCE = 0.7
Tune.REZ_WINDOW = 120
Tune.THANKS_REPLY_CHANCE = 0.6
Tune.DUEL_OPEN_CHANCE = 0.7
Tune.DUEL_REPLY_WAIT = 8
Tune.DUEL_MONO_WINDOW = 300
Tune.COOL_STANCES = { WARY = true, GRUFF = true, DISDAINFUL = true }

-- True when name is this character. WoW Forever names can have several words, and the game
-- may give "Tara" in one place and "Tara Page" in another (an addon message's sender, say),
-- so every form counts: UnitName, the full name, and the name our own messages arrive with.
function Engine:IsMyName(name)
    name = type(name) == "string" and ShortName(name) or nil
    if not name then return false end
    local key = NormalizeNameKey(name)
    local single = not name:find(" ", 1, true)
    for _, mine in ipairs({ ShortName(UnitName("player")), ShortName((GetFullPlayerName("player"))), self.State.MyCommName }) do
        if mine and NormalizeNameKey(mine) == key then return true end
        -- A one-word form of a several-word name ("Tara" for "Tara Page")
        if mine and single and NormalizeNameKey(FirstWord(mine) or "") == key then return true end
    end
    return false
end

-- My name as other Monologue users know it (the sender name of my addon messages, learned
-- from their echo), so every client sorts the same names when picking who speaks
function Engine:MyCommName()
    return self.State.MyCommName or ShortName((GetFullPlayerName("player"))) or ShortName(UnitName("player"))
end

-- A unit token for a short name: your target, mouseover or focus, or a group member
function Engine:UnitForName(name)
    if type(name) ~= "string" or name == "" then return nil end
    local key = NormalizeNameKey(name)
    local function Matches(unit)
        if not (UnitExists(unit) and UnitIsPlayer(unit)) then return false end
        local short = ShortName(UnitName(unit))
        return short ~= nil and NormalizeNameKey(short) == key
    end
    for _, unit in ipairs({ "target", "mouseover", "focus" }) do
        if Matches(unit) then return unit end
    end
    local prefix, count = "party", 4
    if IsInRaid and IsInRaid() then prefix, count = "raid", 40 end
    for i = 1, count do
        if Matches(prefix .. i) then return prefix .. i end
    end
    return nil
end

-- The name to use for {target} in a line about another player: their Total RP / MSP name
-- when they have one, else their character name
function Engine:PartyDisplayName(name)
    local unit = self:UnitForName(name)
    if unit and MonologueRPBridge and MonologueRPBridge.GetRPName then
        local ok, rp = pcall(MonologueRPBridge.GetRPName, MonologueRPBridge, unit)
        if ok and type(rp) == "string" and rp ~= "" then return rp end
    end
    return name
end

-- A directed message for <name>, on the channel that reaches them (your group, else your
-- guild), or nil when no channel does
function Engine:CommFor(kind, name, unit, tail)
    if type(name) ~= "string" or name == "" then return nil end
    unit = unit or self:UnitForName(name)
    local channel
    if (unit and (UnitInParty(unit) or UnitInRaid(unit))) or UnitInParty(name) or UnitInRaid(name) then
        channel = CommChannel()
    end
    if not channel and unit and IsInGuild and IsInGuild() then
        local mine = Clean(GetGuildInfo("player"))
        if mine and mine == Clean(GetGuildInfo(unit)) then channel = "GUILD" end
    end
    if not channel then return nil end
    local short = (ShortName(name) or name):gsub("%^", "")
    return { msg = kind .. "^" .. short .. (tail and ("^" .. tail) or ""), channel = channel }
end

function Engine:SendCommOnSay(comm)
    if type(comm) ~= "table" or not comm.channel or type(comm.msg) ~= "string" then return end
    self:QueueAddonMessage(Tune.COMM_PREFIX, comm.msg, comm.channel)
end

-- How you stand with another player: "Friend" (marked with /mono friend), "Cool" (your
-- cross-race stance toward their race is wary, gruff or disdainful), or nil
function Engine:RelationTo(name, unit)
    unit = unit or self:UnitForName(name)
    if not unit then return nil end
    if self:GetFriendForUnit(unit) then return "Friend" end
    local _, race = UnitRace(unit)
    local cv = self:GetCustomVoice()
    local stance = cv and type(cv.raceStances) == "table" and cv.raceStances[Clean(race) or ""] or nil
    if stance and Tune.COOL_STANCES[stance] then return "Cool" end
    return nil
end

-- Greeting the same people again and again makes no sense: after greeting someone (or being
-- greeted by them), no automatic greeting for Tune.GROUP_GREET_GAP, nor while you're grouped
function Engine:NoteGreeted(name)
    if type(name) ~= "string" then return end
    self.State.GroupGreeted = self.State.GroupGreeted or {}
    self.State.GroupGreeted[NormalizeNameKey(name)] = GetTime()
    self:NoteGreetSeen(name)
end

-- Greeting memory: when you last greeted (or were greeted by) each player, kept between
-- sessions so a hello can be "Back again?" or "It's been an age." Old names are let go.
Tune.GREET_SEEN_MAX = 400          -- names remembered
Tune.GREET_SEEN_DAYS = 90          -- forgotten after this many days
Tune.GREET_AGAIN_HOURS = 3         -- "Back again?" within this many hours
Tune.GREET_AGAIN_MIN_MINUTES = 20  -- ...but not sooner than this (a /reload isn't a parting)
Tune.GREET_DAYS_MIN = 3            -- "Been a few days" from this many days
Tune.GREET_AGES_DAYS = 30          -- "It's been an age" from this many days
Tune.GREET_FIRST_AFTER_DAYS = 14   -- "Don't think we've met" once names have been kept this long
function Engine:NoteGreetSeen(name)
    if not MonologueCharDB or type(name) ~= "string" or type(GetServerTime) ~= "function" then return end
    local seen = MonologueCharDB.GreetSeen
    if type(seen) ~= "table" then seen = {}; MonologueCharDB.GreetSeen = seen end
    local key, now = NormalizeNameKey(name), GetServerTime()
    MonologueCharDB.GreetSeenSince = MonologueCharDB.GreetSeenSince or now
    if not seen[key] then
        self.State.GreetSeenCount = (self.State.GreetSeenCount or 0) + 1
    end
    seen[key] = now
    local count = self.State.GreetSeenCount
    if not self.State.GreetSeenCounted or count > Tune.GREET_SEEN_MAX then
        -- Count properly (first time this session, or over the cap) and let old names go
        local cutoff = now - Tune.GREET_SEEN_DAYS * 86400
        local list = {}
        for k, at in pairs(seen) do
            if type(at) ~= "number" or at < cutoff then seen[k] = nil else list[#list + 1] = { k = k, at = at } end
        end
        if #list > Tune.GREET_SEEN_MAX then
            table.sort(list, function(a, b) return a.at > b.at end)
            for i = Tune.GREET_SEEN_MAX + 1, #list do seen[list[i].k] = nil end
        end
        self.State.GreetSeenCount = math.min(#list, Tune.GREET_SEEN_MAX)
        self.State.GreetSeenCounted = true
    end
end

-- "First" (never greeted), "Again" (a few hours ago), "Days" or "Ages" apart, or nil
-- (recently enough that nothing needs saying)
function Engine:GreetMemoryKey(unit)
    if not MonologueCharDB or type(GetServerTime) ~= "function" then return nil end
    local name = ShortName(Clean(UnitName(unit)))
    if not name then return nil end
    local seen = MonologueCharDB.GreetSeen
    local at = type(seen) == "table" and seen[NormalizeNameKey(name)] or nil
    if type(at) ~= "number" then
        -- Only once the memory has been running a while: before that, "never greeted" may
        -- just mean "greeted before Monologue started remembering"
        local since = MonologueCharDB.GreetSeenSince
        if type(since) == "number" and GetServerTime() - since >= Tune.GREET_FIRST_AFTER_DAYS * 86400 then return "First" end
        return nil
    end
    local gap = GetServerTime() - at
    if gap >= Tune.GREET_AGES_DAYS * 86400 then return "Ages" end
    if gap >= Tune.GREET_DAYS_MIN * 86400 then return "Days" end
    if gap <= Tune.GREET_AGAIN_HOURS * 3600 and gap >= Tune.GREET_AGAIN_MIN_MINUTES * 60 then return "Again" end
    return nil
end

-- A greeting about the moment: how long since you met (Data.GreetMemory), the place and the
-- time of day (Data.PlaceLines / TimeLines .Greet). personal: a friend or guildmate, who never
-- gets a "Don't think we've met". Returns deckKey, pool or nil.
Tune.GREET_CONTEXT_SHARE = 0.35    -- a greeting about the moment instead of the usual one
Tune.GREET_MEMORY_SHARE = 0.3      -- a friend or guildmate's greeting is about the time apart
Tune.GREET_WEIGHTS = { memory = 3, place = 2, time = 1 }
function Engine:GreetContextPool(unit, personal)
    local memory = self.Data.GreetMemory or {}
    local key = self:GreetMemoryKey(unit)
    if key == "First" and personal then key = nil end
    local options, total = {}, 0
    local function option(weight, deckKey, pool)
        if UsablePool(pool) and self:AnyLineAvailable(pool) then
            options[#options + 1] = { w = weight, deck = deckKey, pool = pool }
            total = total + weight
        end
    end
    if key then option(Tune.GREET_WEIGHTS.memory, "Greet_Memory_" .. key, memory[key]) end
    if not personal then
        local c = self:Context()
        local place = (self.Data.PlaceLines or {})[c.place]
        if type(place) == "table" then option(Tune.GREET_WEIGHTS.place, "Place_" .. c.place .. "_Greet", place.Greet) end
        local period = (self.Data.TimeLines or {})[c.period]
        if type(period) == "table" then option(Tune.GREET_WEIGHTS.time, "Time_" .. c.period .. "_Greet", period.Greet) end
    end
    if total <= 0 then return nil end
    local roll = math.random() * total
    for _, o in ipairs(options) do
        roll = roll - o.w
        if roll <= 0 then return o.deck, o.pool end
    end
    return options[#options].deck, options[#options].pool
end

-- When each group member joined (or when you joined them): only then is a hello natural.
-- Members who leave are forgotten, so a rejoin counts as new.
Tune.GROUP_GREET_WINDOW = 120   -- seconds after someone joins your group that a greeting still fits
function Engine:NoteGroupJoins(inGroup)
    local joined = self.State.GroupJoinedAt or {}
    self.State.GroupJoinedAt = joined
    -- The first look this session (login or /reload): whoever's already here isn't new
    local seeding = not self.State.GroupJoinsSeeded
    self.State.GroupJoinsSeeded = true
    if not inGroup then wipe(joined); return end
    local now, present = GetTime(), {}
    local stamp = seeding and (now - Tune.GROUP_GREET_WINDOW - 1) or now
    local prefix, count = "party", 4
    if IsInRaid and IsInRaid() then prefix, count = "raid", 40 end
    for i = 1, count do
        local unit = prefix .. i
        if UnitExists(unit) and not UnitIsUnit(unit, "player") then
            local name = ShortName(Clean(UnitName(unit)))
            if name then
                local key = NormalizeNameKey(name)
                present[key] = true
                joined[key] = joined[key] or stamp
            end
        end
    end
    for key in pairs(joined) do if not present[key] then joined[key] = nil end end
end

function Engine:GreetBlocked(unit)
    local name = ShortName(UnitName(unit))
    if not name then return false end
    local key = NormalizeNameKey(name)
    -- In your group: a hello only right after they joined (or you joined them). Later on,
    -- clicking their frame to heal or check them never sets off a "Well met" mid-dungeon.
    if UnitInParty(unit) or UnitInRaid(unit) then
        local joined = self.State.GroupJoinedAt and self.State.GroupJoinedAt[key]
        if not joined or GetTime() - joined > Tune.GROUP_GREET_WINDOW then
            self:NoteGreeted(name)
            return true
        end
    end
    local met = self.State.GroupGreeted
    if type(met) ~= "table" then return false end
    local at = met[key]
    if not at then return false end
    if UnitInParty(unit) or UnitInRaid(unit) then
        met[key] = GetTime()   -- still together: keep the gap running from now
        return true
    end
    return GetTime() - at < Tune.GROUP_GREET_GAP
end

-- Another Monologue user greeted you aloud: greet them back (once; not if you greeted first)
function Engine:HandleGreetedBy(sender)
    if not MonologueDB or MonologueDB.partyBanter == false then return end
    if UnitAffectingCombat("player") or UnitIsDeadOrGhost("player") then return end
    local key, now = NormalizeNameKey(sender), GetTime()
    local met = self.State.GroupGreeted or {}
    self.State.GroupGreeted = met
    local greetedFirst = met[key] and now - met[key] < Tune.GREET_REPLY_COOLDOWN
    met[key] = now
    self:NoteGreetSeen(sender)
    if greetedFirst then return end
    self.State.GreetReplyAt = self.State.GreetReplyAt or {}
    if now - (self.State.GreetReplyAt[key] or -math.huge) < Tune.GREET_REPLY_COOLDOWN then return end
    if math.random() >= Tune.GREET_REPLY_CHANCE then return end
    local unit = self:UnitForName(sender)
    if unit then
        local ok, visible = pcall(UnitIsVisible, unit)
        if ok and not Clean(visible) then return end
    end
    self.State.GreetReplyAt[key] = now
    self:TalkLog(sender .. " greeted you: greeting back")
    Engine:After(1.5 + math.random() * 1.5, function()
        local deckKey, pool = Engine:GreetReplyPool(sender, unit)
        Engine.State.SpeakTongue = Engine:TongueFor("greet", unit)
        Engine:Try("SayPartyLine", Engine.SayPartyLine, Engine, deckKey, pool, 1, sender, "reply")
        Engine.State.SpeakTongue = nil
    end)
end

---------------------------------------------------------------------------
-- Buddies: a character sheet can name particular players and give them their own lines,
-- for every way two characters talk (docs/CHARACTER_SHEETS.md):
--   Profiles["You"].Buddies["Their Name"] = {
--       Greet, GreetBack, Rib (Taunt button), Chat (Say Something), Answer = { Any, Kill,
--       Loot, ... } (answering their line), Close (last word), Comeback (they ribbed you),
--       Thanks (they raised you), AllyDown (they fell), LowHP (you're hurt, they're in your
--       group), Pull (you open a fight with them in your group), Victory, Story (a last word
--       in stories you shared) }
-- Each is used most of the time it fits (Tune.BUDDY_SHARE); the usual lines fill the rest.
---------------------------------------------------------------------------
Tune.BUDDY_SHARE = 0.8
Tune.BUDDY_GROUP_SHARES = { LowHP = 0.6, Pull = 0.25, Victory = 0.35 }

-- The buddy entry for a player name (spaces, case and realm ignored), or nil
function Engine:BuddyEntry(name)
    local buddies = self.ActiveProfile and self.ActiveProfile.Buddies
    if type(buddies) ~= "table" or type(name) ~= "string" then return nil end
    local key = NormalizeNameKey(StripRealm(name) or name)
    if key == "" then return nil end
    local cache = self.State.BuddyIndex
    if not cache or cache.source ~= buddies then
        cache = { source = buddies, keys = {} }
        for buddyName, entry in pairs(buddies) do
            if type(entry) == "table" then cache.keys[NormalizeNameKey(buddyName)] = entry end
        end
        cache.canon = {}
        for k, e in pairs(cache.keys) do cache.canon[e] = k end
        self.State.BuddyIndex = cache
    end
    local entry = cache.keys[key]
    if entry then return entry, key end
    -- First name only ("Fanci" for "Fanci Light")
    for full, e in pairs(cache.keys) do
        if full:sub(1, #key) == key and #key >= 4 then return e, full end
    end
    return nil
end

-- A buddy's pool for this moment (sub: a topic, for Answer), or nil. Rolled against
-- Tune.BUDDY_SHARE unless always is set.
function Engine:BuddyPool(name, kind, sub, always)
    local entry, canon = self:BuddyEntry(name)
    if not entry then return nil end
    local pool = entry[kind]
    if type(pool) == "table" and sub ~= nil and not UsablePool(pool) then
        pool = UsablePool(pool[sub]) and pool[sub] or pool.Any
    end
    if not UsablePool(pool) then return nil end
    if not always and math.random() >= Tune.BUDDY_SHARE then return nil end
    return "Buddy_" .. canon .. "_" .. kind .. (sub and ("_" .. sub) or ""), pool
end

-- A buddy who's in your group right now: name, or nil
function Engine:BuddyInGroup()
    if not (IsInGroup and IsInGroup()) then return nil end
    local prefix, count = "party", 4
    if IsInRaid and IsInRaid() then prefix, count = "raid", 40 end
    for i = 1, count do
        local unit = prefix .. i
        if UnitExists(unit) and not UnitIsUnit(unit, "player") then
            local name = Clean(UnitName(unit))
            if name and self:BuddyEntry(name) then return ShortName(name) end
        end
    end
    return nil
end

-- With a buddy in your group: their line for a moment (LowHP, Pull, Victory) now and then
function Engine:BuddyGroupPool(kind)
    local name = self:BuddyInGroup()
    if not name then return nil end
    if math.random() >= (Tune.BUDDY_GROUP_SHARES[kind] or 0.3) then return nil end
    local deckKey, pool = self:BuddyPool(name, kind, nil, true)
    if pool then return deckKey, pool, name end
    return nil
end

-- Half the time your usual greeting for them (friend, guildmate, stance, race), else a reply
function Engine:GreetReplyPool(sender, unit)
    local buddyDeck, buddyPool = self:BuddyPool(sender, "GreetBack")
    if buddyPool then return buddyDeck, buddyPool end
    if unit and UnitExists(unit) and math.random() < 0.5 then
        local key, pool = self:PickGreeting(unit)
        if UsablePool(pool) then return key, pool end
    end
    local lines = self.Data.BanterLines or {}
    local relation = self:RelationTo(sender, unit)
    local own = relation and type(lines[relation]) == "table" and lines[relation].Greet or nil
    if UsablePool(own) and math.random() < Tune.BANTER_RELATION_SHARE then
        return "Banter_" .. relation .. "_Greet", own
    end
    return "Banter_GreetBack", lines.GreetBack
end

-- The pool for answering <sender>'s banter: a friend, a cool stance or someone of your own
-- class (after a kill) get their own answers some of the time
-- An answer to <sender>'s dungeon line (hash): a buddy's Answer.Dungeon, else the answers
-- written for that line, else the dungeon's own Answers, else the shared ones for its kind
function Engine:DungeonAnswerPool(sender, hash)
    local key = self:CurrentDungeon()
    if not key then return nil end
    local buddyDeck, buddyPool = self:BuddyPool(sender, "Answer", "Dungeon")
    if buddyPool and math.random() < 0.5 then return buddyDeck, buddyPool end
    local written = hash and self:DungeonTalk(key).answers[hash]
    if UsablePool(written) then return "DungeonTalkAnswer_" .. hash, written end
    local kind = (hash and self:DungeonLineKinds(key)[hash]) or "Inside"
    local data = self.Data.Dungeons and self.Data.Dungeons[key]
    local own = type(data) == "table" and type(data.Answers) == "table" and data.Answers[kind]
    local shared = self.Data.DungeonAnswers and self.Data.DungeonAnswers[kind]
    if UsablePool(own) and (not UsablePool(shared) or math.random() < 0.6) then return "DungeonAnswers_" .. key .. "_" .. kind, own end
    if UsablePool(shared) then return "DungeonAnswers_" .. kind, shared end
    if buddyPool then return buddyDeck, buddyPool end
    return nil
end

function Engine:BanterAnswerPool(topic, sender)
    local buddyDeck, buddyPool = self:BuddyPool(sender, "Answer", topic)
    if buddyPool then return buddyDeck, buddyPool end
    local lines = self.Data.BanterLines or {}
    if math.random() < Tune.BANTER_RELATION_SHARE then
        local unit = self:UnitForName(sender)
        local relation = self:RelationTo(sender, unit)
        local pool = relation and type(lines[relation]) == "table" and lines[relation][topic] or nil
        if UsablePool(pool) then return "Banter_" .. relation .. "_" .. topic, pool end
        if unit and topic == "Kill" and UsablePool(lines.SameClass) then
            local _, mine = UnitClass("player")
            local _, theirs = UnitClass(unit)
            if Clean(mine) and Clean(mine) == Clean(theirs) then return "Banter_SameClass", lines.SameClass end
        end
    end
    local own = type(self.ActiveProfile.Moments) == "table" and self.ActiveProfile.Moments["Banter_" .. topic] or nil
    if UsablePool(own) then return "Moment_Banter_" .. topic, own end
    return "Banter_" .. topic, lines[topic]
end

-- Someone answered your line: now and then you have the last word
function Engine:HandleBanterReply(answerer, topic)
    if not MonologueDB or MonologueDB.partyBanter == false then return end
    local function skip(why) self:TalkLog(answerer .. " answered you: no last word (" .. why .. ")") end
    if UnitAffectingCombat("player") then return skip("you're in combat") end
    if UnitIsDeadOrGhost("player") then return skip("you're dead") end
    local now = GetTime()
    if now - (self.State.BanterCloseAt or -math.huge) < Tune.BANTER_CLOSE_COOLDOWN then return skip("had the last word recently") end
    if math.random() >= Tune.BANTER_CLOSE_CHANCE then return skip("not this time, " .. math.floor(Tune.BANTER_CLOSE_CHANCE * 100) .. "% chance") end
    self:TalkLog(answerer .. " answered you: having the last word")
    self.State.BanterCloseAt = now
    Engine:After(2 + math.random() * 1.5, function()
        local close = Engine.Data.BanterLines and Engine.Data.BanterLines.Close or {}
        local pool, key = close[topic], "Banter_Close_" .. tostring(topic)
        if not UsablePool(pool) then pool, key = close.Any, "Banter_Close_Any" end
        local buddyKey, buddyPool = Engine:BuddyPool(answerer, "Close")
        if buddyPool then key, pool = buddyKey, buddyPool end
        Engine:SayPartyLine(key, pool, 1, answerer, "reply")
    end)
end

-- You were raised by another player: thank them (they may answer, if they run Monologue)
function Engine:ThankRezzer()
    local rez = self.State.RezBy
    if type(rez) ~= "table" or UnitIsDeadOrGhost("player") then return end
    self.State.RezBy = nil
    if not rez.name or GetTime() - rez.at > Tune.REZ_WINDOW then return end
    self:Try("AdventureNote", self.AdventureNote, self, "Rez", { n = rez.name })
    if not MonologueDB or MonologueDB.momentLines == false then return end
    local pool, key = self.Data.BanterLines and self.Data.BanterLines.Thanks, "Banter_Thanks"
    local buddyKey, buddyPool = self:BuddyPool(rez.name, "Thanks")
    if buddyPool then key, pool = buddyKey, buddyPool end
    self.State.CommOnSay = self:CommFor("T", rez.name)
    self:Try("SayPartyLine", self.SayPartyLine, self, key, pool, Tune.REZ_THANKS_CHANCE, rez.name)
    self.State.CommOnSay = nil
end

function Engine:HandleThanked(sender)
    if not MonologueDB or MonologueDB.partyBanter == false or UnitAffectingCombat("player") then return end
    if math.random() >= Tune.THANKS_REPLY_CHANCE then return end
    Engine:After(1.5 + math.random(), function()
        local pool = Engine.Data.BanterLines and Engine.Data.BanterLines.ThanksReply
        Engine:TalkLog(sender .. " thanked you: answering")
        Engine:SayPartyLine("Banter_ThanksReply", pool, 1, sender, "reply")
    end)
end

-- A duel is about to start (you challenged, or were challenged): say hello to their
-- Monologue, and a line of your own on your next key press (dropped if the duel never starts)
function Engine:DuelStarting(name, unit, kind)
    local short = type(name) == "string" and ShortName(StripRealm(name) or name) or nil
    if not short then return end
    local hello = self:CommFor("D", short, unit, "H")
    if hello then self:SendCommOnSay(hello) end
    if not MonologueDB or MonologueDB.momentLines == false or UnitAffectingCombat("player") then return end
    local pool = self.Data.DuelTalk and self.Data.DuelTalk[kind]
    self.State.PendingTag = "duelopen"
    self:Try("SayPartyLine", self.SayPartyLine, self, "DuelTalk_" .. kind, pool, Tune.DUEL_OPEN_CHANCE, short, "duel")
    self.State.PendingTag = nil
end

function Engine:HandleDuelComm(sender, phase)
    local key = NormalizeNameKey(sender)
    if phase == "H" then
        self.State.DuelMono = self.State.DuelMono or {}
        self.State.DuelMono[key] = GetTime()
    elseif phase == "E" then
        local wait = self.State.DuelAwait
        if not wait or wait.key ~= key then return end
        self.State.DuelAwait = nil
        Engine:After(1.5 + math.random(), function()
            local pool = Engine.Data.DuelTalk and Engine.Data.DuelTalk.WinReply
            Engine:SayPartyLine("DuelTalk_WinReply", pool, 1, sender, "duel")
        end)
    end
end

-- After a duel. Against another Monologue user the loser speaks first and the winner answers
-- (or speaks anyway after Tune.DUEL_REPLY_WAIT seconds); otherwise as before
function Engine:DuelResultTalk(opponent, won)
    local key = NormalizeNameKey(ShortName(StripRealm(opponent) or opponent) or opponent)
    local seen = self.State.DuelMono and self.State.DuelMono[key]
    if not (seen and GetTime() - seen < Tune.DUEL_MONO_WINDOW) then
        return self:SpeakDuelLine(opponent, won)
    end
    if not won then
        self.State.CommOnSay = self:CommFor("D", ShortName(StripRealm(opponent) or opponent), nil, "E")
        self:Try("SpeakDuelLine", self.SpeakDuelLine, self, opponent, false)
        self.State.CommOnSay = nil
        return
    end
    local wait = { key = key, at = GetTime() }
    self.State.DuelAwait = wait
    Engine:After(Tune.DUEL_REPLY_WAIT, function()
        if Engine.State.DuelAwait == wait then
            Engine.State.DuelAwait = nil
            Engine:SpeakDuelLine(opponent, true)
        end
    end)
end

---------------------------------------------------------------------------
-- /mono say <kind> [chance]: a line on demand, for your own macros (a slash command from a
-- macro is a key press, so it can be said aloud). Cooldowns and the breath lock still apply.
---------------------------------------------------------------------------
Tune.SAY_KINDS = { idle = "Idle", kill = "Kill", pull = "Combat", hurt = "LowHP",
    interrupt = "Interrupt", heal = "Heal", defend = "Defend" }
Tune.SAY_COOLDOWN = 30

function Engine:SayOnDemand(kind, chanceText)
    kind = type(kind) == "string" and kind:lower() or ""
    local chance = tonumber(chanceText or "") or 100
    if chance <= 0 or math.random() * 100 >= chance then return false end
    if kind == "cry" then return self:BattleCry() end
    if kind == "greet" then return self:GreetNow() end
    if kind == "" or kind == "something" then return self:SaySomething() end
    local layer = Tune.SAY_KINDS[kind]
    if not layer then
        Print("Usage: /mono say <idle|kill|pull|hurt|interrupt|heal|defend|greet|cry> [chance %]")
        return false
    end
    local inCombat = UnitAffectingCombat("player")
    if inCombat and kind ~= "kill" then
        local allowed, why = self:FightLineAllowed(nil, nil, false)
        if not allowed then
            self:Debug("/mono say " .. kind .. " skipped: " .. why)
            return false
        end
    end
    local deckKey, pool
    if layer == "Interrupt" or layer == "Heal" or layer == "Defend" then
        local own = type(self.ActiveProfile.Moments) == "table" and self.ActiveProfile.Moments[layer] or nil
        pool = UsablePool(own) and own or (self.Data.MomentLines and self.Data.MomentLines[layer])
        deckKey = "Moment_" .. layer
    elseif layer == "LowHP" then
        deckKey, pool = self:MoodPool("LowHP")
        if not pool then
            local reactions = self.ActiveProfile.SpellReactions
            local classPool = type(reactions) == "table" and reactions.Tier3_LowHP or nil
            deckKey, pool = self:PickLayeredPool("LowHP", "Spell_Tier3_LowHP", classPool, "low health")
        end
    else
        deckKey, pool = self:PickIdentityPool(layer)
    end
    if not UsablePool(pool) then return false end
    self.State.OathMoment = (layer == "Kill" and "Kill") or (layer == "LowHP" and "LowHP") or nil
    local ok, spoke = self:Try("SpeakIdentityLine", self.SpeakIdentityLine, self, "Say_" .. kind, pool, Tune.SAY_COOLDOWN, true, deckKey)
    self.State.OathMoment = nil
    spoke = ok and spoke
    if spoke and inCombat and kind ~= "kill" then self:NoteFightLine(nil, nil) end
    return spoke
end

---------------------------------------------------------------------------
-- Say Something (button, keybind, /mono say): one line that fits right now, most specific
-- first: badly hurt, a boss, a kill, the fight and what it's against, a friendly player
-- (hello, or friendly small talk once you've met), an enemy player (a taunt), a creature you're eyeing,
-- the dungeon you're in, the moment (swimming, drunk, night), then your own idle voice.
-- A real key press or click, so it goes out in /s; one line per 6s, fight limits apply.
---------------------------------------------------------------------------
Tune.SAY_SOMETHING_HURT = 0.35
Tune.SAY_SOMETHING_FOE_SHARE = 0.6   -- in a fight with something we recognise: a line about it
Tune.SAY_SOMETHING_MOMENT_SHARE = 0.25 -- the place, the time, swimming, drunk: a line about it instead of idle

-- What fits right now. Returns deckKey, pool, tokens, what (for the debug log), or a
-- function to call instead (greetings and taunts have their own rules), or nil.
function Engine:PickSomething()
    local inCombat = UnitAffectingCombat("player") and true or false
    local hp, maxHp = Clean(UnitHealth("player")), Clean(UnitHealthMax("player"))
    -- 1. Badly hurt
    if type(hp) == "number" and type(maxHp) == "number" and maxHp > 0 and hp / maxHp < Tune.SAY_SOMETHING_HURT then
        local deckKey, pool = self:MoodPool("LowHP")
        if not pool then
            local reactions = self.ActiveProfile.SpellReactions
            deckKey, pool = self:PickLayeredPool("LowHP", "Spell_Tier3_LowHP", type(reactions) == "table" and reactions.Tier3_LowHP or nil, "low health")
        end
        if pool then return deckKey, pool, nil, "hurt" end
    end
    local hasTarget = UnitExists("target") and not UnitIsUnit("target", "player")
    local isPlayer = hasTarget and UnitIsPlayer("target")
    local hostile = hasTarget and UnitCanAttack("player", "target")
    local dead = hasTarget and UnitIsDead("target")
    -- 2. A dungeon boss
    if hostile and not dead and not isPlayer then
        local bossDeck, bossPool, bossTokens = self:DungeonBossPull("target")
        if bossPool then return bossDeck, bossPool, bossTokens, "boss" end
    end
    -- 3. Something you just killed
    if hostile and dead and not isPlayer then
        local key, name = self:FoeKey("target")
        local tokens = { mob = name }
        local foeDeck, foePool = self:FoePool(key, "Kill")
        if foePool and (key or math.random() < 0.5) then return foeDeck, foePool, tokens, "kill: foe" end
        local deckKey, pool = self:PickIdentityPool("Kill")
        if pool then return deckKey, pool, tokens, "kill" end
        if foePool then return foeDeck, foePool, tokens, "kill: foe" end
    end
    -- 4. A player: friends get a hello (then friendly small talk), enemies a taunt
    if isPlayer and not dead then
        if hostile and IsHostilePlayer("target") then return function(hw) return Engine:TauntNow(hw) end, nil, nil, "taunt" end
        if not hostile then
            if self.State.Choosing or self:GreetBlocked("target") or (self.State.GreetedAt or {})[Clean(UnitGUID("target")) or ""] then
                -- Already met: friendly small talk. Ribbing is the Taunt button's job, never this.
                return function(hw) return Engine:ChatFriend(hw) end, nil, nil, "friendly chat"
            end
            return function() return Engine:GreetNow() end, nil, nil, "greeting"
        end
    end
    -- 5. A fight, or a creature you're eyeing: about it, the dungeon, or your combat voice
    if hostile and not dead and not isPlayer then
        -- A creature your quest wants dead
        if self.QuestTargetPool and math.random() < Tune.QUEST_TARGET_SHARE then
            local questDeck, questPool, questTokens = self:QuestTargetPool("target", "Say")
            if questPool then return questDeck, questPool, questTokens, "quest target" end
        end
        local key, name = self:FoeKey("target")
        local tokens = { mob = name }
        if key and math.random() < Tune.SAY_SOMETHING_FOE_SHARE then
            local pool, deck = self:GetSituationPool(key)
            if pool then return deck, pool, tokens, "foe: " .. key end
        end
        local dungeonDeck, dungeonPool = self:DungeonPool("Inside")
        if dungeonPool and math.random() < 0.4 then return dungeonDeck, dungeonPool, { dungeon = (self:CurrentDungeon()) }, "dungeon" end
        local deckKey, pool = self:PickLayeredPool("Combat")
        if pool then return deckKey, pool, tokens, "combat" end
    end
    if inCombat then
        local deckKey, pool = self:PickLayeredPool("Combat")
        if pool then return deckKey, pool, nil, "combat" end
    end
    -- 6. The dungeon you're in
    local dungeonDeck, dungeonPool = self:DungeonPool("Inside")
    if dungeonPool and math.random() < 0.6 then return dungeonDeck, dungeonPool, { dungeon = (self:CurrentDungeon()) }, "dungeon" end
    -- The raid you're in (dungeons/Raids.lua)
    if self.RaidPool then
        local raidDeck, raidPool = self:RaidPool("Inside")
        if raidPool and math.random() < 0.6 then return raidDeck, raidPool, { dungeon = (self:CurrentRaid()) }, "raid" end
    end
    -- The quest you're on (situations/Quests.lua), out of a fight
    if not inCombat and self.QuestSayPool and math.random() < Tune.SAY_SOMETHING_QUEST_SHARE then
        local questDeck, questPool, questTokens = self:QuestSayPool()
        if questPool then return questDeck, questPool, questTokens, "quest" end
    end
    -- 7. The moment: swimming, drunk, mounted, the place, the time of day
    if math.random() < Tune.SAY_SOMETHING_MOMENT_SHARE then
        local momentDeck, momentPool, label = self:ContextPool("Idle", true)
        if momentPool then return momentDeck, momentPool, nil, "moment: " .. label end
    end
    -- 8. Your own voice (an inn or city takes over now and then)
    local deckKey, pool = self:PickIdentityPool("Idle")
    if pool then return deckKey, pool, nil, "idle" end
    if dungeonPool then return dungeonDeck, dungeonPool, nil, "dungeon" end
    -- Nothing of your own: the moment after all, so a press is never silent
    local momentDeck, momentPool, label = self:ContextPool("Idle", true)
    if momentPool then return momentDeck, momentPool, nil, "moment: " .. tostring(label) end
    return nil
end

-- The button, keybind and /mono say. Returns true if a line went out.
function Engine:SaySomething()
    if not MonologueDB or not MonologueCharDB then return false end
    local wait = self:PublicSendWait()
    if wait > 0 then
        Print(string.format("Next line in %d second%s.", math.ceil(wait), math.ceil(wait) == 1 and "" or "s"))
        return false
    end
    local inCombat = UnitAffectingCombat("player") and true or false
    if inCombat and not self.State.Choosing then
        local allowed, why = self:FightLineAllowed(nil, nil, false)
        if not allowed then
            Print("Saving your breath: " .. why .. ".")
            return false
        end
    end
    -- A boss (targeted, or in its scene) or one of the world's leaders: a remark about them
    if not (UnitExists("target") and UnitIsPlayer("target")) then
        local fig = self:FigureAt()
        if fig then
            local spoke, why = self:AddressFigure("Say", true, fig)
            if spoke then
                if inCombat and why ~= "gap" then self:NoteFightLine(nil, nil) end
                return true
            end
        end
    end
    local deckKey, pool, tokens, what = self:PickSomething()
    if type(deckKey) == "function" then
        self:Debug("say something: " .. tostring(what))
        return deckKey(true) and true or false
    end
    if not UsablePool(pool) then return false end
    local line = self:GetShuffledLine(deckKey, pool)
    if not line then return false end
    self:Debug("say something: " .. tostring(what) .. " -> " .. line)
    self.Cooldowns.GlobalBreath = 0
    self.State.ExplicitLine = true
    self.State.BareLine = true
    self.State.SituationTokens = tokens
    local okSpeak, ok = self:Try("Speak", self.Speak, self, line, "SAY", UnitExists("target") and "target" or nil, { key = "Say_Something", duration = 1 }, nil, true)
    self.State.SituationTokens = nil
    self.State.BareLine = nil
    self.State.ExplicitLine = nil
    ok = okSpeak and ok
    if ok and inCombat then self:NoteFightLine(nil, nil) end
    return ok
end

---------------------------------------------------------------------------
-- Ability Mapper (Abilities tab, /mono map). Spells with their own SpellLines keep them; any
-- other spell you cast may speak from a shared pool for its kind (situations/Abilities.lua):
--   Attack                    a harmful spell: may open a fight, like a signature move
--   Burst                     a big cooldown (your choice only): may also speak mid-fight
--   Defend, Interrupt, Heal   may also speak mid-fight now and then
--   None                      never speaks, even a spell with its own lines
-- MonologueCharDB.AbilityMap[name] holds your choices, AbilityEvery[name] = N speaks on every
-- Nth cast only, and SeenSpells[name] = { id, at } lists the spells you have cast (the
-- tab's rows). The fight limits (2 lines a fight, each move once) still apply.
---------------------------------------------------------------------------
Tune.ABILITY_CATEGORIES = { "Attack", "Burst", "Defend", "Interrupt", "Heal" }
Tune.ABILITY_MID_CHANCE = { Burst = 0.5, Defend = 0.3, Interrupt = 0.3, Heal = 0.2 }
Tune.ABILITY_EVERY = { 1, 2, 3, 5, 10 }
Tune.SEEN_SPELLS_MAX = 120
Tune.INTERRUPT_SPELLS = { kick = true, pummel = true, ["shield bash"] = true, counterspell = true,
    ["earth shock"] = true }
Tune.HEAL_WORDS = { "heal", "mend", "renew", "regrowth", "rejuvenation", "holy light", "flash of light" }
Tune.ABILITY_SKIP = { attack = true, ["auto shot"] = true, shoot = true }
Tune.POOL_KEYS_MAX = 40

-- "harm", "help" or nil (unknown, or neither: food, mounts, gathering)
function Engine:SpellKind(spellID)
    if type(spellID) ~= "number" then return nil end
    if C_Spell and C_Spell.IsSpellHarmful then
        local ok, harmful = pcall(C_Spell.IsSpellHarmful, spellID)
        if ok and Clean(harmful) then return "harm" end
    end
    if C_Spell and C_Spell.IsSpellHelpful then
        local ok, helpful = pcall(C_Spell.IsSpellHelpful, spellID)
        if ok and Clean(helpful) then return "help" end
    end
    return nil
end

-- "attack" -> "Attack"; also "None" and "Auto". nil when it isn't one.
function Engine:NormalizeAbilityCategory(value)
    if type(value) ~= "string" then return nil end
    local lower = value:lower()
    if lower == "none" or lower == "off" or lower == "silent" then return "None" end
    if lower == "auto" then return "Auto" end
    if lower == "defensive" or lower == "defense" or lower == "defence" then return "Defend" end
    for _, category in ipairs(Tune.ABILITY_CATEGORIES) do
        if category:lower() == lower then return category end
    end
    return nil
end

-- The kind a spell gets without your choice: Interrupt (by name), Heal (a helpful spell
-- with a healing name) or Attack (a harmful spell). nil = silent.
function Engine:AutoAbilityCategory(name, spellID)
    if type(name) ~= "string" then return nil end
    local lower = name:lower()
    if Tune.ABILITY_SKIP[lower] then return nil end
    if Tune.INTERRUPT_SPELLS[lower] then return "Interrupt" end
    local kind = self:SpellKind(spellID)
    if kind == "harm" then return "Attack" end
    if kind == "help" then
        for _, word in ipairs(Tune.HEAL_WORDS) do
            if lower:find(word, 1, true) then return "Heal" end
        end
    end
    return nil
end

-- Returns category, how ("chosen" or "auto"), or nil
function Engine:GetAbilityCategory(name, spellID)
    local map = MonologueCharDB and MonologueCharDB.AbilityMap
    local chosen = type(map) == "table" and map[name] or nil
    if chosen == "None" or chosen == "Attack" or Tune.ABILITY_MID_CHANCE[chosen or ""] then
        return chosen, "chosen"
    end
    if MonologueDB and MonologueDB.abilityAuto == false then return nil end
    return self:AutoAbilityCategory(name, spellID), "auto"
end

-- The lines for a kind: the profile's own AbilityLines, then moment pools of the same name
-- (Defend, Interrupt, Heal), then the shared ones
function Engine:AbilityPool(category)
    local own = type(self.ActiveProfile.AbilityLines) == "table" and self.ActiveProfile.AbilityLines[category] or nil
    if UsablePool(own) then return own end
    local moments = self.ActiveProfile.Moments
    if type(moments) == "table" and UsablePool(moments[category]) then return moments[category] end
    local shared = self.Data.AbilityLines and self.Data.AbilityLines[category]
    if UsablePool(shared) then return shared end
    shared = self.Data.MomentLines and self.Data.MomentLines[category]
    return UsablePool(shared) and shared or nil
end

-- Every cast: counted (for "every Nth cast") and listed on the Abilities tab. The press
-- hook and the cast event both report a cast, so a repeat within half a second is the same one.
function Engine:NoteCast(spellID)
    spellID = Clean(spellID)
    if type(spellID) ~= "number" or not MonologueCharDB then return end
    local name = self:GetSignatureName(spellID)
    if not name then return end
    local state = self.State
    state.CastCounts = state.CastCounts or {}
    local count = state.CastCounts[name]
    local now = GetTime()
    if count and now - count.at < 0.5 then return end
    if not count then
        count = { n = 0 }
        state.CastCounts[name] = count
    end
    count.n, count.at = count.n + 1, now

    -- Only spells that could speak are listed
    local spellLines = self.ActiveProfile.SpellLines
    local own = type(spellLines) == "table" and type(spellLines[name]) == "table"
    if not own and not self:SpellKind(spellID) then return end
    local seen = MonologueCharDB.SeenSpells
    if type(seen) ~= "table" then
        seen = {}
        MonologueCharDB.SeenSpells = seen
    end
    local isNew = seen[name] == nil
    seen[name] = { id = spellID, at = GetServerTime and GetServerTime() or 0 }
    if isNew then
        local total, oldestName, oldestAt = 0, nil, math.huge
        for key, info in pairs(seen) do
            total = total + 1
            local at = type(info) == "table" and tonumber(info.at) or 0
            if at < oldestAt then oldestName, oldestAt = key, at end
        end
        if total > Tune.SEEN_SPELLS_MAX and oldestName then seen[oldestName] = nil end
        if MonologueUI and MonologueUI.OnAbilitiesChanged then pcall(MonologueUI.OnAbilitiesChanged, MonologueUI) end
    end
end

-- "Every Nth cast": true when this cast of the spell may speak
function Engine:CastTurnAllowed(name)
    local every = self:GetAbilityEvery(name)
    if every <= 1 then return true end
    local count = self.State.CastCounts and self.State.CastCounts[name]
    local n = count and count.n or 0
    if n % every == 0 then return true end
    self:Debug(name .. ": quiet this cast (speaks every " .. every .. " casts)")
    return false
end

function Engine:GetAbilityChoice(name)
    local map = MonologueCharDB and MonologueCharDB.AbilityMap
    return type(map) == "table" and map[name] or "Auto"
end

function Engine:SetAbilityCategory(name, category)
    category = self:NormalizeAbilityCategory(category)
    if type(name) ~= "string" or not category or not MonologueCharDB then return false end
    if type(MonologueCharDB.AbilityMap) ~= "table" then MonologueCharDB.AbilityMap = {} end
    MonologueCharDB.AbilityMap[name] = (category ~= "Auto") and category or nil
    return true
end

function Engine:GetAbilityEvery(name)
    local every = MonologueCharDB and type(MonologueCharDB.AbilityEvery) == "table"
        and tonumber(MonologueCharDB.AbilityEvery[name]) or 1
    return math.max(1, math.floor(every))
end

function Engine:SetAbilityEvery(name, every)
    if type(name) ~= "string" or not MonologueCharDB then return false end
    every = math.floor(tonumber(every) or 1)
    if type(MonologueCharDB.AbilityEvery) ~= "table" then MonologueCharDB.AbilityEvery = {} end
    MonologueCharDB.AbilityEvery[name] = every > 1 and every or nil
    return true
end

-- What a spell does without your choice: "own lines", a kind, or "silent"
function Engine:DescribeAbility(name)
    local spellLines = self.ActiveProfile.SpellLines
    if type(spellLines) == "table" and type(spellLines[name]) == "table" then return "own lines" end
    if MonologueDB and MonologueDB.abilityAuto == false then return "silent" end
    local seen = MonologueCharDB and MonologueCharDB.SeenSpells
    local info = type(seen) == "table" and seen[name]
    local id = type(info) == "table" and tonumber(info.id) or nil
    return self:AutoAbilityCategory(name, id) or "silent"
end

-- Sorted names of the spells you have cast
function Engine:GetSeenSpells()
    local names = {}
    local seen = MonologueCharDB and MonologueCharDB.SeenSpells
    for name in pairs(type(seen) == "table" and seen or {}) do
        if type(name) == "string" then names[#names + 1] = name end
    end
    table.sort(names)
    return names
end

-- A typed spell name ("swipe") as the name lines use ("Swipe"), or nil
function Engine:ResolveSpellName(text)
    if type(text) ~= "string" then return nil end
    text = strtrim(text)
    if text == "" then return nil end
    local lower = text:lower()
    for _, name in ipairs(self:GetSeenSpells()) do
        if name:lower() == lower then return name end
    end
    local spellLines = self.ActiveProfile.SpellLines
    if type(spellLines) == "table" then
        for name in pairs(spellLines) do
            if type(name) == "string" and name:lower() == lower then return name end
        end
    end
    if C_Spell and C_Spell.GetSpellInfo then
        local ok, info = pcall(C_Spell.GetSpellInfo, text)
        local name = ok and type(info) == "table" and Clean(info.name) or nil
        if type(name) == "string" then return name end
    end
    return nil
end

-- True for "Spell:<name>", "Moment:<known moment>" and "Ability:<kind>"
function Engine:ValidPoolKey(poolKey)
    if type(poolKey) ~= "string" then return false end
    local kind, key = poolKey:match("^(%a+):(.+)$")
    if kind == "Spell" then return #key <= 40 end
    if kind == "Moment" then
        return Tune.MOMENTS[key] ~= nil or (self.Data.MomentLines and self.Data.MomentLines[key] ~= nil) or false
    end
    if kind == "Ability" then
        local category = self:NormalizeAbilityCategory(key)
        return category == key and category ~= "None" and category ~= "Auto"
    end
    return false
end

-- Every everyday moment key, sorted (the Abilities tab's "My Lines" list)
function Engine:GetMomentKeys()
    local keys = {}
    for key in pairs(Tune.MOMENTS) do keys[#keys + 1] = key end
    table.sort(keys)
    return keys
end

-- Dungeon quiet (Abilities tab): automatic lines a quarter as often in dungeons, none in raids
Tune.DUNGEON_QUIET = 0.25
function Engine:PlaceChattiness()
    if not (MonologueDB and MonologueDB.dungeonQuiet) then return 1 end
    local _, instanceType = IsInInstance()
    instanceType = Clean(instanceType)
    if instanceType == "raid" then return 0 end
    if instanceType == "party" or instanceType == "scenario" then return Tune.DUNGEON_QUIET end
    return 1
end

---------------------------------------------------------------------------
-- Gathering, mishaps and pets (everyday moments, situations/Moments.lua)
---------------------------------------------------------------------------
Tune.MOMENTS.Mining = { chance = 0.12, cooldown = 900 }
Tune.MOMENTS.Herbalism = { chance = 0.12, cooldown = 900 }
Tune.MOMENTS.Skinning = { chance = 0.12, cooldown = 900 }
Tune.MOMENTS.Fishing = { chance = 0.12, cooldown = 900 }
Tune.MOMENTS.Crafting = { chance = 0.20, cooldown = 1800 }
Tune.MOMENTS.Merchant = { chance = 0.15, cooldown = 1800 }
Tune.MOMENTS.BagsFull = { chance = 0.50, cooldown = 900 }
Tune.MOMENTS.Drowning = { chance = 0.60, cooldown = 600 }
Tune.MOMENTS.Fall = { chance = 0.50, cooldown = 300 }
Tune.MOMENTS.PetSummon = { chance = 0.25, cooldown = 600 }
Tune.MOMENTS.PetDown = { chance = 0.60, cooldown = 300 }
-- Gathering casts by (lower-case) spell name
Tune.GATHER_SPELLS = { mining = "Mining", ["herb gathering"] = "Herbalism", skinning = "Skinning",
    fishing = "Fishing" }
Tune.FALL_MIN_TIME = 1.5       -- seconds in the air before a landing counts
Tune.FALL_MIN_LOSS = 0.10      -- share of your health the landing must cost
Tune.COMPANION_LEARN_WINDOW = 30  -- /mono companion learn: the next spell within this many seconds
Tune.PET_RETURN_QUIET = 20     -- the same pet back within this many seconds (zoning) says nothing

-- UI_ERROR_MESSAGE: "Inventory is full" and the like
function Engine:HandleUiError(first, second)
    local message = Clean(type(second) == "string" and second or first)
    if type(message) ~= "string" then return end
    if message ~= _G.ERR_INV_FULL and message ~= _G.ERR_BAG_FULL then return end
    if UnitIsDeadOrGhost("player") then return end
    self:SayMoment("BagsFull", nil)
end

-- MIRROR_TIMER_START / _STOP for the breath bar: a line once half your air is gone
function Engine:HandleMirrorTimer(event, timerName, value, _, scale)
    if Clean(timerName) ~= "BREATH" then return end
    local state = self.State
    scale = tonumber(Clean(scale))
    -- Stopped, or filling up again (back at the surface)
    if event == "MIRROR_TIMER_STOP" or (scale and scale > 0) then
        state.BreathToken = nil
        return
    end
    local token = {}
    state.BreathToken = token
    local left = (tonumber(Clean(value)) or 60000) / 1000
    Engine:After(math.max(1, left * 0.5), function()
        if state.BreathToken ~= token then return end
        state.BreathToken = nil
        if UnitIsDeadOrGhost("player") then return end
        -- Back at the surface by now (in case the client didn't report it)
        if IsSwimming and not Clean(IsSwimming()) then return end
        Engine:SayMoment("Drowning", nil)
    end)
end

-- Falling (checked a few times a second): a long fall whose landing hurt
function Engine:CheckFalling()
    if type(IsFalling) ~= "function" then return end
    local state = self.State
    if Clean(IsFalling()) then
        if not state.FallStart then
            state.FallStart = GetTime()
            local hp = Clean(UnitHealth("player"))
            state.FallHealth = type(hp) == "number" and hp or nil
        end
        return
    end
    local started, before = state.FallStart, state.FallHealth
    if not started then return end
    state.FallStart, state.FallHealth = nil, nil
    if GetTime() - started < Tune.FALL_MIN_TIME or not before then return end
    -- The damage lands a moment after you do
    Engine:After(0.4, function()
        local hp, maxHp = Clean(UnitHealth("player")), Clean(UnitHealthMax("player"))
        if type(hp) ~= "number" or type(maxHp) ~= "number" or maxHp <= 0 or hp <= 0 then return end
        if UnitIsDeadOrGhost("player") then return end
        if (before - hp) / maxHp >= Tune.FALL_MIN_LOSS then Engine:SayMoment("Fall", nil) end
    end)
end

-- A family pool (PetSummon_Imp) when there is one, else the general moment
function Engine:SayPetMoment(moment, name)
    local family = UnitCreatureFamily and Clean(UnitCreatureFamily("pet"))
    if type(family) == "string" then
        local key = moment .. "_" .. family:gsub("%W", "")
        local own = type(self.ActiveProfile.Moments) == "table" and self.ActiveProfile.Moments[key]
        local shared = self.Data.MomentLines and self.Data.MomentLines[key]
        if UsablePool(own) or UsablePool(shared) then return self:SayMoment(key, nil, name) end
    end
    return self:SayMoment(moment, nil, name)
end

-- Is the My Voice companion out right now? Classic can't say whether a vanity pet is
-- summoned, so Monologue watches the summon spell you taught it (/mono companion learn).
-- Dying or logging in puts her away. Not taught: a combat pet counts, else she's always out.
function Engine:CompanionOut()
    local cv = MonologueCharDB and MonologueCharDB.CustomVoice
    if type(cv) ~= "table" or not cv.companion then return false end
    if type(cv.companionSpell) == "table" then return MonologueCharDB.companionOut == true end
    -- A hunter's or warlock's pet with the companion's name: out while that pet is
    local name = tostring(cv.companion):lower()
    local pet = self.State.PetName or self.State.PetGoneName
    if pet and pet:lower() == name then return UnitExists("pet") and true or false end
    return true
end

-- A line that names the companion ({companion}, or her name as plain text) while she's away
function Engine:CompanionLineAway(line)
    if type(line) ~= "string" then return false end
    local cv = MonologueCharDB and MonologueCharDB.CustomVoice
    if type(cv) ~= "table" or type(cv.companionSpell) ~= "table" or not cv.companion then return false end
    if MonologueCharDB.companionOut == true then return false end
    if line:find("{companion}", 1, true) then return true end
    local lower = line:lower()
    for _, word in ipairs(self:CompanionWords(cv.companion)) do
        if lower:find("%f[%w]" .. word .. "%f[%W]") then return true end
    end
    return false
end

-- Words that mean the companion: her name, its last word ("the bird" -> "bird") and the
-- sheet's CompanionWords ({ "macaw", "parrot" }). Lowercase, pattern characters escaped.
function Engine:CompanionWords(name)
    local profile = self.ActiveProfile
    local cache = self.CompanionWordCache
    if cache and cache.name == name and cache.profile == profile then return cache.words end
    local words, seen = {}, {}
    local function add(w)
        w = type(w) == "string" and strtrim(w):lower() or ""
        if #w < 3 or w == "the" or seen[w] then return end
        seen[w] = true
        words[#words + 1] = w:gsub("[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0")
    end
    add(name)
    add(type(name) == "string" and name:match("(%a+)%s*$"))
    if type(profile) == "table" and type(profile.CompanionWords) == "table" then
        for _, w in ipairs(profile.CompanionWords) do add(w) end
    end
    self.CompanionWordCache = { name = name, profile = profile, words = words }
    return words
end

-- Every cast (the non-press pass): learning the summon spell, or the companion coming out
function Engine:NoteCompanionCast(spellID, spellName)
    if not MonologueCharDB then return end
    local cv = self:GetCustomVoice()
    if not cv then return end
    local learn = self.State.CompanionLearnAt
    if learn and GetTime() - learn <= Tune.COMPANION_LEARN_WINDOW then
        self.State.CompanionLearnAt = nil
        cv.companionSpell = { id = spellID, name = spellName }
        MonologueCharDB.companionOut = true
        Print(string.format("Companion summon learned: %s (ID %d). %s is only mentioned while out.",
            spellName or "?", spellID, cv.companion or "Your companion"))
        return
    end
    local known = cv.companionSpell
    if type(known) == "table" and (known.id == spellID or (spellName and known.name == spellName)) then
        MonologueCharDB.companionOut = true
    end
end

-- /mono companion [learn | forget]
function Engine:CompanionCommand(arg)
    local cv = self:GetCustomVoice()
    if not cv then return end
    arg = (arg or ""):lower()
    if arg == "learn" then
        self.State.CompanionLearnAt = GetTime()
        Print(string.format("Summon your companion within %d seconds.", Tune.COMPANION_LEARN_WINDOW))
        if not cv.companion then Print("Set a name in the Companion field on My Voice too.") end
    elseif arg == "forget" then
        cv.companionSpell = nil
        MonologueCharDB.companionOut = nil
        Print("Companion summon forgotten: she's mentioned any time again.")
    else
        local spell = type(cv.companionSpell) == "table" and cv.companionSpell or nil
        Print(string.format("Companion: %s. Summon: %s. %s",
            cv.companion or "none set",
            spell and string.format("%s (ID %s)", spell.name or "?", tostring(spell.id)) or "not learned (/mono companion learn)",
            self:CompanionOut() and "Out now." or "Away now."))
    end
end

-- UNIT_PET (and PLAYER_ENTERING_WORLD, which resets PetReady): a pet summoned
function Engine:HandlePetChanged()
    local state = self.State
    local name = UnitExists("pet") and ShortName(Clean(UnitName("pet"))) or nil
    local previous = state.PetName
    if not state.PetReady then
        -- First reading after login or a loading screen: remember the pet, say nothing
        state.PetReady = true
        state.PetName = name
        state.PetDead = name ~= nil and Clean(UnitIsDead("pet")) and true or false
        return
    end
    if not name then
        if previous then state.PetGoneName, state.PetGoneAt = previous, GetTime() end
        state.PetName = nil
        return
    end
    if name == previous then return end
    state.PetName = name
    state.PetDead = Clean(UnitIsDead("pet")) and true or false
    if state.PetGoneName == name and GetTime() - (state.PetGoneAt or 0) < Tune.PET_RETURN_QUIET then return end
    if state.PetDead or UnitAffectingCombat("player") or UnitIsDeadOrGhost("player") then return end
    self:SayPetMoment("PetSummon", name)
end

-- UNIT_HEALTH for the pet: it just died
function Engine:HandlePetHealth()
    if not UnitExists("pet") then return end
    local state = self.State
    local dead = Clean(UnitIsDead("pet")) and true or false
    local was = state.PetDead
    state.PetDead = dead
    if dead and was == false then
        self:SayPetMoment("PetDown", ShortName(Clean(UnitName("pet"))))
    end
end

-- PLAYER_UPDATE_RESTING: walking into an inn or a city. The first reading after login is silent.
function Engine:HandleRestingChanged()
    local resting = Clean(IsResting()) and true or false
    local was = self.State.WasResting
    self.State.WasResting = resting
    if was == nil or not resting or was then return end
    self:Try("MoodRested", self.MoodRested, self)
    if UnitAffectingCombat("player") or UnitIsDeadOrGhost("player") then return end
    -- An inn only: walking onto a city's streets is not sitting down by the fire
    if self:Context(true).place ~= "Inn" then return end
    self:SayMoment("Rest", nil)
end

-- UNIT_HEALTH for party1-4: a party member who just died (not feigning)
function Engine:CheckAllyDown(unit)
    if type(unit) ~= "string" or not unit:find("^party%d$") or not UnitExists(unit) then return end
    local guid = Clean(UnitGUID(unit))
    if not guid then return end
    self.State.AllyDead = self.State.AllyDead or {}
    local dead = UnitIsDeadOrGhost(unit) and not (UnitIsFeignDeath and UnitIsFeignDeath(unit))
    dead = Clean(dead) and true or false
    local was = self.State.AllyDead[guid]
    self.State.AllyDead[guid] = dead
    -- Only the change from alive to dead counts (the first reading of a member is silent)
    if was == nil or was or not dead then return end
    if UnitIsDeadOrGhost("player") then return end
    local name = ShortName(Clean(UnitName(unit)))
    if not name then return end
    self:Debug("party: " .. name .. " died")
    self:Try("MoodEvent", self.MoodEvent, self, "allydeath")
    self:Try("AdventureNote", self.AdventureNote, self, "AllyDeath", { n = name, by = self.State.FightBoss
        or (self.State.FightFoe and self.State.FightFoe.name) })
    local buddyKey, buddyPool = self:BuddyPool(name, "AllyDown")
    if buddyPool and MonologueDB.momentLines ~= false then
        self:SayPartyLine(buddyKey, buddyPool, 1, name)
        return
    end
    self:SayMoment("AllyDown", nil, name)
end

-- Called from UNIT_SPELLCAST_SENT, so everything here comes straight from a player action
-- (a hardware event) and may use SAY/YELL.
--
-- hardware: nil when called from UNIT_SPELLCAST_SENT (speech is background only), or true
-- when called from inside the player's ability press (see the Ability-Press Voice section),
-- where /s may be sent directly. A cast already handled by its press skips the speech part.
function Engine:HandleSpellcast(spellID, hardware)
    spellID = Clean(spellID)
    if not spellID then return end
    local pressMode = hardware == true
    local spellName = GetSpellNameSafe(spellID)

    if not pressMode then
        if self.State.LogSpells then
            Print(string.format("Cast: %s (ID %d)", spellName or "?", spellID))
        end
        if UnitAffectingCombat("player") then self:MarkEngaged() end
        self:Try("NoteCast", self.NoteCast, self, spellID)
        self:Try("NoteStoryCast", self.NoteStoryCast, self, spellName)
        self:Try("WatchRescue", self.WatchRescue, self, spellName)
        self:Try("NoteCompanionCast", self.NoteCompanionCast, self, spellID, spellName)

        -- The press already spoke (or chose silence) for this cast: no second pass
        local handled = self.State.PressHandled
        if handled and handled.spellID == spellID and GetTime() - handled.at < 1.5 then
            return
        end
    end
    -- Only the ability press itself may send to public chat. The UNIT_SPELLCAST_SENT pass
    -- (a press that was skipped, a cast from an action-bar addon, ...) is background speech:
    -- it never calls SendChatMessage, so it can never raise "Interface action failed".
    local castRoute = pressMode and true or nil

    -- Say any line held back from a background event (key presses only). If that line went
    -- out, this cast adds no second line.
    if pressMode and self:FlushPendingSpeech("slash") then return end

    local inCombat = UnitAffectingCombat("player")
    local hostileTarget = UnitExists("target") and UnitCanAttack("player", "target")
    local targetUnit = hostileTarget and "target" or nil

    -- Refreshes the engagement for an enemy player, or discards it if you are now
    -- fighting a creature (MarkEngaged does both)
    if inCombat and pressMode then
        self:MarkEngaged()
    end

    local sigName, sigEntry, sigCategory = self:GetSignatureEntry(spellID)

    -- Everyday moments: food, drink, a mount (out of combat)
    if not inCombat and not sigName and self:TryEverydayMoment(spellID, castRoute) then return end

    -- A taunt that takes a creature off a friend: name them
    if hostileTarget and self:TryRescueTaunt(spellName, castRoute) then return end

    -- Taunt on charge (My Voice > Enemy Faction): every Charge at an enemy player
    if hostileTarget and self:TryChargeTaunt(spellName, castRoute) then return end

    -- A known rival gets called out by name (signature moves only; see TryRivalOpener)
    if hostileTarget and self:TryRivalOpener(spellID, castRoute, sigName) then return end

    -- Filler moves never speak
    if not sigName then return end
    -- Every Nth cast (Abilities tab): quiet until this cast's turn comes round
    if not self:CastTurnAllowed(sigName) then return end

    -- Pull pacing against mobs (see GetPullPacing)
    local mobTarget = hostileTarget and not UnitIsPlayer("target")
    if mobTarget and (IsOffensiveSpell(spellID) or sigEntry.big or sigCategory == "Burst") then
        local state = self.State
        self:EnsurePullTarget()
        if not inCombat then
            -- An opening cast: if this pull will earn a line, say it now and let
            -- PLAYER_REGEN_DISABLED (a moment later) know the pull is already counted
            -- (a named dungeon boss always earns its pull line)
            local due = (state.PullCount or 0) + 1 >= state.NextSpeechPull or self:DungeonBossAt(targetUnit) ~= nil
            if not due then self:DungeonStat("pull", "quiet this pull (a line every " .. tostring(MonologueDB.pullEvery or 3) .. " pulls)") end
            if due and self:SayPullLine(targetUnit, spellID, castRoute) then
                state.PrePullSpokeAt = GetTime()
                self:Debug("opening cast handled this pull's line")
                return
            end
        elseif state.PullSpeechArmed and not state.SpokeThisPull then
            if self:SayPullLine(targetUnit, spellID, castRoute) then return end
        end
    end

    -- Mid-fight: a big cooldown may speak on its own; against players any signature move may
    local deckKey, pool = self:ResolveSpellPool(sigName, sigEntry, targetUnit)
    if not pool or not inCombat then return end
    local isBig = sigEntry.big or sigCategory == "Burst"
    -- A class pack's own entry may set midChance (crowd control, interrupts, heals)
    local midChance = tonumber(sigEntry.midChance) or (sigCategory and Tune.ABILITY_MID_CHANCE[sigCategory])
    if not (isBig or midChance or (hostileTarget and not mobTarget)) then return end
    local allowed, why = self:FightLineAllowed(sigName, targetUnit, false)
    if not allowed then
        self:Debug("signature line skipped: " .. why)
        return
    end
    local spoke
    self.State.CurrentSpell = sigName
    if isBig then
        spoke = self:ProcessTrigger(1, deckKey, pool, Tune.BIG_SPELL_CHANCE, targetUnit, nil, "SAY", castRoute)
    elseif midChance and not (hostileTarget and not mobTarget) then
        spoke = self:ProcessTrigger(2, deckKey, pool, midChance, targetUnit, nil, "SAY", castRoute)
    else
        spoke = self:ProcessTrigger(2, deckKey, pool, Tune.PVP_SPELL_CHANCE, targetUnit, nil, "SAY", castRoute)
    end
    self.State.CurrentSpell = nil
    if spoke then self:NoteFightLine(sigName, targetUnit) end
end

---------------------------------------------------------------------------
-- Ability-Press Voice
-- A post-hook on the client's UseAction / CastSpellByName / CastSpellByID runs inside the
-- player's own key press or click, which the client accepts for /s (verified with
-- /mono probe). The press runs the normal cast logic (rival call-outs, pull lines, spell
-- reactions) with hardware = true, so lines go to /s instead of the chat frame.
-- Gates, all from MonologueDB.pressVoice (menu: My Voice tab):
--   * the master switch and the switch for the current kind of place,
--   * at least `gap` seconds between ability-press lines,
--   * the press must really cast (not on cooldown, out of range or unusable),
--   * a place where the client refused a line is switched off (pressVoiceBlocked).
-- When a gate says no, the cast falls through to the UNIT_SPELLCAST_SENT path as before.
---------------------------------------------------------------------------

Tune.PRESS_PLACE_NAMES = {
    world = "open world", worldpvp = "world PvP", dungeon = "dungeons", raid = "raids",
    boss = "boss fights", battleground = "battlegrounds",
}

function Engine:DescribePressPlace(place)
    return Tune.PRESS_PLACE_NAMES[place] or tostring(place)
end

-- The kind of place you are in right now, as a pressVoice key
function Engine:GetPressPlace()
    if self.State.InEncounter then return "boss" end
    local _, instanceType = IsInInstance()
    instanceType = Clean(instanceType)
    if instanceType == "party" or instanceType == "scenario" then return "dungeon" end
    if instanceType == "raid" then return "raid" end
    if instanceType == "pvp" or instanceType == "arena" then return "battleground" end
    if UnitExists("target") and UnitIsPlayer("target") and UnitCanAttack("player", "target") then
        return "worldpvp"
    end
    return "world"
end

-- Returns true, place  or  false, reason
function Engine:PressVoiceAllowed()
    local settings = MonologueDB and MonologueDB.pressVoice
    if type(settings) ~= "table" or not settings.enabled then return false, "switched off in the menu" end
    local place = self:GetPressPlace()
    if not settings[place] then return false, self:DescribePressPlace(place) .. " switched off in the menu" end
    if MonologueDB.pressVoiceBlocked and MonologueDB.pressVoiceBlocked[place] then
        return false, "the client blocked /s in " .. self:DescribePressPlace(place)
    end
    return true, place
end

-- True when the press most likely started a cast: in range, and not on a cooldown that
-- began before this frame (a post-hook sees the cast's own cooldown start this frame).
-- No "usable" check: the hook runs after the cast, when its rage/mana is already spent,
-- so the spell reads as unusable even though it just went off.
local function PressLikelyCast(spellID)
    if C_Spell and C_Spell.IsSpellInRange and UnitExists("target") then
        local ok, inRange = pcall(C_Spell.IsSpellInRange, spellID, "target")
        if ok and Clean(inRange) == false then return false, "out of range" end
    end
    if C_Spell and C_Spell.GetSpellCooldown then
        local ok, info = pcall(C_Spell.GetSpellCooldown, spellID)
        if ok and type(info) == "table" then
            local start, duration = Clean(info.startTime), Clean(info.duration)
            if type(start) == "number" and type(duration) == "number" and start > 0 and duration > 0
                and start < GetTime() then
                return false, "on cooldown"
            end
        end
    end
    return true
end

function Engine:HandleAbilityPress(spellID, source)
    spellID = Clean(spellID)
    if not spellID or not MonologueDB or not MonologueCharDB then return end
    local state = self.State
    local now = GetTime()
    -- One press can pass through several hooks (a macro on a bar runs UseAction, then /cast)
    if state.LastPressAt == now then return end
    state.LastPressAt = now

    local allowed, placeOrReason = self:PressVoiceAllowed()
    if not allowed then
        state.PressSkipLog = state.PressSkipLog or {}
        if now - (state.PressSkipLog[placeOrReason] or -math.huge) >= 10 then
            state.PressSkipLog[placeOrReason] = now
            self:Debug("ability press (" .. source .. "): no /s, " .. tostring(placeOrReason))
        end
        return
    end
    local likely, why = PressLikelyCast(spellID)
    if not likely then
        -- Logged at most once per 10s per reason, so button-mashing doesn't flood the log
        state.PressSkipLog = state.PressSkipLog or {}
        if now - (state.PressSkipLog[why] or -math.huge) >= 10 then
            state.PressSkipLog[why] = now
            self:Debug("ability press (" .. source .. "): skipped, spell " .. why)
        end
        return
    end

    -- From here this press owns the cast: the UNIT_SPELLCAST_SENT pass won't speak for it
    state.PressHandled = { spellID = spellID, at = now }
    self:Try("NoteCast", self.NoteCast, self, spellID)

    -- A waiting line (a greeting, a duel or PvP reaction) goes out on this press, spacing or not
    if state.Pending then
        state.PressSource = "press:" .. placeOrReason
        local okFlush, flushed = self:Try("FlushPendingSpeech", self.FlushPendingSpeech, self, "slash")
        state.PressSource = nil
        if okFlush and flushed then return end
    end

    -- Filler moves (Heroic Strike, Rend, ...) never speak in a fight. Out of combat with no
    -- enemy targeted, any press may carry idle chatter (clan, profession) now and then.
    local idleMoment = not UnitAffectingCombat("player")
        and not (UnitExists("target") and UnitCanAttack("player", "target"))
    -- A spell that speaks only for its kind (a heal, an attack) has nothing to say out of a
    -- fight, so out of combat it carries idle chatter like any other press
    local sigName, _, _, fromKind = self:GetSignatureEntry(spellID)
    local isSignature = sigName ~= nil and not (fromKind and idleMoment)
    if not isSignature and not idleMoment then return end
    local gap = MonologueDB.pressVoice.gap or 120
    local since = now - (state.LastPressLineAt or -math.huge)
    if not isSignature then
        if since < gap then return end
        state.PressSource = "press:" .. placeOrReason
        -- Everyday moments first: food, drink, a mount
        local okMoment, spokeMoment = self:Try("TryEverydayMoment", self.TryEverydayMoment, self, spellID, true)
        if okMoment and spokeMoment then
            state.PressSource = nil
            state.LastPressLineAt = now
            state.PressQuietLogged = false
            return
        end
        local okIdle, spokeIdle = self:Try("TryIdleLine", self.TryIdleLine, self, true)
        state.PressSource = nil
        if not okIdle then
            self:Debug("idle line error: " .. tostring(spokeIdle))
        elseif spokeIdle then
            -- An idle line counts toward the "wait at least" spacing like any other press line
            state.LastPressLineAt = now
            state.PressQuietLogged = false
        end
        return
    end
    if since < gap then
        -- Said once per quiet stretch, not on every press
        if not state.PressQuietLogged then
            state.PressQuietLogged = true
            self:Debug(string.format("ability press: quiet until the spacing is up (next /s line possible in %.0fs)", gap - since))
        end
        return
    end

    local before = state.LastSpeechTime
    state.PressSource = "press:" .. placeOrReason
    state.PressAllowBoss = placeOrReason == "boss"
    local ok, err = self:Try("HandleSpellcast", self.HandleSpellcast, self, spellID, true)
    state.PressSource, state.PressAllowBoss = nil, nil
    if not ok then
        self:Debug("ability press error: " .. tostring(err))
        return
    end
    if state.LastSpeechTime == before then
        -- Nothing was due this press (pull not armed yet, reaction roll missed, ...)
        state.PressSkipLog = state.PressSkipLog or {}
        if now - (state.PressSkipLog.nothingDue or -math.huge) >= 10 then
            state.PressSkipLog.nothingDue = now
            self:Debug("ability press: no line due yet (" .. self:DescribePullProgress() .. ")")
        end
    else
        state.LastPressLineAt = now
        state.PressQuietLogged = false
        self:Debug("ability press (" .. self:DescribePressPlace(placeOrReason) .. "): line said; next one in "
            .. gap .. "s or later")
    end
end

local pressHooksInstalled = false

local function SpellFromAction(slot)
    if type(slot) ~= "number" then return nil end
    local ok, actionType, id = pcall(GetActionInfo, slot)
    if not ok then return nil end
    actionType, id = Clean(actionType), Clean(id)
    if actionType == "spell" then return id end
    if actionType == "macro" and GetMacroSpell then
        local okMacro, spellID = pcall(GetMacroSpell, id)
        if okMacro then return Clean(spellID) end
    end
    return nil
end

local function SpellFromName(name)
    if type(name) ~= "string" or not (C_Spell and C_Spell.GetSpellInfo) then return nil end
    local ok, info = pcall(C_Spell.GetSpellInfo, name)
    return ok and type(info) == "table" and Clean(info.spellID) or nil
end

function Engine:InstallPressHooks()
    if pressHooksInstalled then return end
    pressHooksInstalled = true
    if type(UseAction) == "function" then
        pcall(hooksecurefunc, "UseAction", function(slot)
            Engine:HandleAbilityPress(SpellFromAction(slot), "UseAction")
        end)
    end
    if type(CastSpellByName) == "function" then
        pcall(hooksecurefunc, "CastSpellByName", function(name)
            Engine:HandleAbilityPress(SpellFromName(name), "CastSpellByName")
        end)
    end
    if type(CastSpellByID) == "function" then
        pcall(hooksecurefunc, "CastSpellByID", function(spellID)
            Engine:HandleAbilityPress(spellID, "CastSpellByID")
        end)
    end
    -- No jump or movement hooks: /mono probe showed the client doesn't treat those keys as
    -- key presses for chat on the ground. Waiting lines go out on ability presses and clicks.
end

---------------------------------------------------------------------------
-- Event Listeners
---------------------------------------------------------------------------

frame:RegisterEvent("ADDON_LOADED")
frame:RegisterEvent("PLAYER_LOGIN")
frame:RegisterEvent("PLAYER_LEVEL_UP")
frame:RegisterEvent("PLAYER_TARGET_CHANGED")
frame:RegisterEvent("PLAYER_REGEN_DISABLED")
frame:RegisterEvent("PLAYER_DEAD")
frame:RegisterEvent("ENCOUNTER_START")
frame:RegisterEvent("ENCOUNTER_END")
frame:RegisterEvent("PLAYER_REGEN_ENABLED")
SafeRegisterEvent(frame, "ADDON_RESTRICTION_STATE_CHANGED")
SafeRegisterEvent(frame, "ADDON_ACTION_FORBIDDEN")
SafeRegisterEvent(frame, "ADDON_ACTION_BLOCKED")
SafeRegisterEvent(frame, "PLAYER_GUILD_UPDATE")
-- PvP kill credit (the combat log is restricted, so these stand in for it)
SafeRegisterEvent(frame, "UPDATE_MOUSEOVER_UNIT")
SafeRegisterEvent(frame, "PLAYER_PVP_KILLS_CHANGED")
SafeRegisterEvent(frame, "CHAT_MSG_COMBAT_HONOR_GAIN")
-- Duels (tracked separately from Rivals)
SafeRegisterEvent(frame, "DUEL_REQUESTED")
SafeRegisterEvent(frame, "RESURRECT_REQUEST")
SafeRegisterEvent(frame, "PLAYER_UNGHOST")
SafeRegisterEvent(frame, "PLAYER_ALIVE")
SafeRegisterEvent(frame, "DUEL_INBOUNDS")
SafeRegisterEvent(frame, "DUEL_FINISHED")
SafeRegisterEvent(frame, "CHAT_MSG_SYSTEM")
SafeRegisterEvent(frame, "CHAT_MSG_TEXT_EMOTE")
SafeRegisterEvent(frame, "ZONE_CHANGED_NEW_AREA")
SafeRegisterEvent(frame, "ZONE_CHANGED")
SafeRegisterEvent(frame, "LOOT_OPENED")
SafeRegisterEvent(frame, "TAXIMAP_OPENED")
SafeRegisterEvent(frame, "MAIL_SHOW")
SafeRegisterEvent(frame, "TRAINER_SHOW")
SafeRegisterEvent(frame, "QUEST_COMPLETE")
SafeRegisterEvent(frame, "MERCHANT_SHOW")
SafeRegisterEvent(frame, "TRADE_SKILL_SHOW")
SafeRegisterEvent(frame, "UI_ERROR_MESSAGE")
SafeRegisterEvent(frame, "MIRROR_TIMER_START")
SafeRegisterEvent(frame, "MIRROR_TIMER_STOP")
SafeRegisterEvent(frame, "CHAT_MSG_MONSTER_YELL")
SafeRegisterEvent(frame, "CHAT_MSG_MONSTER_SAY")
SafeRegisterEvent(frame, "SKILL_LINES_CHANGED")
SafeRegisterEvent(frame, "UPDATE_INVENTORY_DURABILITY")
SafeRegisterEvent(frame, "GROUP_ROSTER_UPDATE")
SafeRegisterEvent(frame, "CHAT_MSG_ADDON")
SafeRegisterEvent(frame, "CHAT_MSG_SAY")
SafeRegisterEvent(frame, "LANGUAGE_LIST_CHANGED")
SafeRegisterEvent(frame, "CHAT_MSG_YELL")
SafeRegisterEvent(frame, "CHAT_MSG_EMOTE")
-- Everyday moments: resting (inn or city) and a party member falling
SafeRegisterEvent(frame, "PLAYER_UPDATE_RESTING")
do
    local allyFrame = CreateFrame("Frame")
    -- Only party1-4 (the plain event fires for every unit in sight)
    local okUnits = allyFrame.RegisterUnitEvent
        and pcall(allyFrame.RegisterUnitEvent, allyFrame, "UNIT_HEALTH", "party1", "party2", "party3", "party4")
    if not okUnits then SafeRegisterEvent(allyFrame, "UNIT_HEALTH") end
    allyFrame:SetScript("OnEvent", function(_, _, unit)
        if type(unit) ~= "string" or unit:sub(1, 5) ~= "party" or not MonologueDB then return end
        if unit:find("^party%d$") then Engine:Try("CheckAllyDown", Engine.CheckAllyDown, Engine, unit) end
    end)
end
-- Pets: summoned (UNIT_PET) or fallen (the pet's health). A loading screen resets the
-- watch so the pet coming back with you says nothing.
do
    local petFrame = CreateFrame("Frame")
    pcall(petFrame.RegisterUnitEvent, petFrame, "UNIT_PET", "player")
    pcall(petFrame.RegisterUnitEvent, petFrame, "UNIT_HEALTH", "pet")
    SafeRegisterEvent(petFrame, "PLAYER_ENTERING_WORLD")
    petFrame:SetScript("OnEvent", function(_, event, isLogin)
        if not MonologueDB or not MonologueCharDB then return end
        if event == "PLAYER_ENTERING_WORLD" then
            if isLogin == true then MonologueCharDB.companionOut = false end
            Engine.State.PetReady = false
            Engine:Try("PruneSessionTables", Engine.PruneSessionTables, Engine, true)
            Engine:Try("ResyncAfterLoading", Engine.ResyncAfterLoading, Engine)
        end
        if event == "UNIT_HEALTH" then
            Engine:Try("HandlePetHealth", Engine.HandlePetHealth, Engine)
        else
            Engine:Try("HandlePetChanged", Engine.HandlePetChanged, Engine)
        end
    end)
end
-- A new shield: equipped in the off-hand slot, or looted / handed over as a reward. Says
-- something only when the profile (or race pack) has Moments.ShieldEquip lines, such as
-- Carl the engineer, who can't put a spike on it. The pool may name a profession it needs
-- (requiresProfession) and one it must not have (withoutProfession), checked against the
-- My Voice profession or the ones detected. A loading screen just remembers the shield.
Tune.MOMENTS.ShieldEquip = { chance = 0.6, cooldown = 300 }
function Engine:IsShieldItem(item)
    local getInfo = (C_Item and C_Item.GetItemInfoInstant) or GetItemInfoInstant
    if not item or type(getInfo) ~= "function" then return false end
    local ok, _, _, _, equipLoc = pcall(getInfo, item)
    return ok and Clean(equipLoc) == "INVTYPE_SHIELD"
end

function Engine:ShieldQuirkPool()
    local moments = self.ActiveProfile and self.ActiveProfile.Moments
    local pool = type(moments) == "table" and moments.ShieldEquip or nil
    if not UsablePool(pool) then return nil end
    local have = {}
    for _, key in ipairs(self:GetProfessionKeys()) do have[key] = true end
    if pool.requiresProfession and not have[pool.requiresProfession] then return nil end
    if pool.withoutProfession and have[pool.withoutProfession] then return nil end
    return pool
end

function Engine:HandleShieldEvent(event, ...)
    if event == "PLAYER_ENTERING_WORLD" then
        self.State.ShieldID = Clean(GetInventoryItemID("player", 17))
        return
    end
    local shield
    if event == "PLAYER_EQUIPMENT_CHANGED" then
        if (...) ~= 17 then return end
        local id = Clean(GetInventoryItemID("player", 17))
        if not id or id == self.State.ShieldID then return end
        self.State.ShieldID = id
        shield = self:IsShieldItem(id)
    elseif event == "CHAT_MSG_LOOT" then
        local message = Clean((...))
        if type(message) ~= "string" then return end
        local mine = false
        for _, format in ipairs({ LOOT_ITEM_SELF, LOOT_ITEM_PUSHED_SELF, LOOT_ITEM_SELF_MULTIPLE, LOOT_ITEM_PUSHED_SELF_MULTIPLE }) do
            local prefix = type(format) == "string" and format:match("^(.-)%%s") or nil
            if prefix and prefix ~= "" and message:sub(1, #prefix) == prefix then mine = true; break end
        end
        local id = mine and tonumber(message:match("|Hitem:(%d+)")) or nil
        shield = id and self:IsShieldItem(id)
        if mine then self:Try("NoteStoryLoot", self.NoteStoryLoot, self, message) end
    end
    if shield and self:ShieldQuirkPool() then self:SayMoment("ShieldEquip") end
end
do
    local shieldFrame = CreateFrame("Frame")
    SafeRegisterEvent(shieldFrame, "PLAYER_EQUIPMENT_CHANGED")
    SafeRegisterEvent(shieldFrame, "CHAT_MSG_LOOT")
    SafeRegisterEvent(shieldFrame, "PLAYER_ENTERING_WORLD")
    shieldFrame:SetScript("OnEvent", function(_, event, ...)
        if not MonologueDB or not MonologueCharDB then return end
        Engine:Try("HandleShieldEvent", Engine.HandleShieldEvent, Engine, event, ...)
    end)
end
-- Falling has no event: checked a few times a second
do
    local fallFrame = CreateFrame("Frame")
    local elapsed = 0
    fallFrame:SetScript("OnUpdate", function(_, delta)
        elapsed = elapsed + delta
        if elapsed < 0.25 then return end
        elapsed = 0
        if MonologueDB and MonologueCharDB and MonologueDB.momentLines ~= false then
            Engine:Try("CheckFalling", Engine.CheckFalling, Engine)
        end
    end)
end

unitFrame:RegisterUnitEvent("UNIT_HEALTH", "player", "target", "mouseover")
-- UNIT_SPELLCAST_SENT fires as the player's cast is sent, i.e. during their own key press or
-- click, so speech triggered from it counts as a hardware-event action
unitFrame:RegisterUnitEvent("UNIT_SPELLCAST_SENT", "player")
-- Your threat: a groupmate taking a creature off you (not on every client)
pcall(unitFrame.RegisterUnitEvent, unitFrame, "UNIT_THREAT_SITUATION_UPDATE", "player")

Tune.RESTRICTION_INACTIVE = Enum and Enum.AddOnRestrictionState and Enum.AddOnRestrictionState.Inactive or 0

-- Restriction types that actually limit chat. Combat (active during ALL combat) and Map
-- restrict secret values, not chat, so they must not trigger Safe-Mode. Unknown types are
-- treated the same way; ENCOUNTER_START and InChatMessagingLockdown cover the rest.
Tune.CHAT_RESTRICTING_TYPES = {}
do
    local restrictionTypes = Enum and Enum.AddOnRestrictionType
    if type(restrictionTypes) == "table" then
        for _, name in ipairs({ "Encounter", "ChallengeMode", "PvPMatch" }) do
            if restrictionTypes[name] ~= nil then
                Tune.CHAT_RESTRICTING_TYPES[restrictionTypes[name]] = true
            end
        end
    end
end

function Engine:OnGameEvent(event, ...)
    if event == "ADDON_LOADED" then
        local addonName = ...
        if addonName == ADDON_NAME then
            Engine:InitializeDB()
            frame:UnregisterEvent("ADDON_LOADED")
        end

    elseif event == "PLAYER_LOGIN" then
        if not MonologueDB or not MonologueCharDB then Engine:InitializeDB() end
        Engine.State.WasResting = Clean(IsResting()) and true or false
        if MonologueDB and MonologueDB.outOfCharacter then
            Engine:After(8, function()
                Print("|cffaaaaaaYou're out of character|r (no translation, no automatic lines). /mono ic or the keybind turns it back on.")
            end)
        end
        Engine.State.InEncounter = (IsEncounterInProgress and IsEncounterInProgress()) and true or false
        Engine:UpdateRestrictionState()
        Engine:BuildActiveProfile()
        Engine:InstallPressHooks()
        Engine:Try("HandleZoneChange", Engine.HandleZoneChange, Engine, false, true)
        Engine:Try("HandleRosterUpdate", Engine.HandleRosterUpdate, Engine)
        Engine:After(10, function() Engine:Try("AnnounceVersion", Engine.AnnounceVersion, Engine) end)
        if not MonologueCharDB.welcomed then
            Engine:After(6, function()
                if MonologueUI and MonologueUI.ShowWelcome then MonologueUI:ShowWelcome() end
            end)
        elseif not MonologueDB.simpleIntroShown then
            -- Players from before the simple menu: one card (per account) to try it and say
            -- what they think. Brand-new players get the welcome card instead.
            Engine:After(6, function()
                if MonologueUI and MonologueUI.ShowSimpleIntro then MonologueUI:ShowSimpleIntro() end
            end)
        end
        -- BugGrabber users: also take its captures (it may own the error handler)
        if type(BugGrabber) == "table" and type(BugGrabber.RegisterCallback) == "function" then
            pcall(BugGrabber.RegisterCallback, Engine, "BugGrabber_BugGrabbed", function(_, err)
                pcall(CaptureError, type(err) == "table" and err.message or err)
            end)
        end
        Engine:PruneRivals(Tune.MAX_RIVALS)
        Engine:PruneSkirmishHistory(Tune.MAX_SKIRMISH_ZONES)
        -- The story popup follows campfires, inns and invitations
        if C_Timer.NewTicker and not Engine.State.StoryTicker then
            Engine.State.StoryTicker = C_Timer.NewTicker(2, function()
                if MonologueUI and MonologueUI.RefreshStoryPopup then pcall(MonologueUI.RefreshStoryPopup, MonologueUI) end
            end)
        end
        DEFAULT_CHAT_FRAME:AddMessage("|cff00ccffMonologue (v.1)|r core engine initialized.")

    elseif event == "PLAYER_LEVEL_UP" then
        local newLevel = ...
        Engine:BuildActiveProfile(newLevel)
        local recent = Engine:GetRecent()
        recent.levelAt, recent.levelUsed = GetTime(), nil
        if MonologueCharDB then Engine:Try("MoodEvent", Engine.MoodEvent, Engine, "level") end
        if MonologueCharDB and Tune.STORY_LEVELS[tonumber(newLevel) or 0] then
            Engine:Try("JournalAdd", Engine.JournalAdd, Engine, "Level", { n = tostring(newLevel) })
        end
        if MonologueDB and IsInGroup and IsInGroup() then Engine:Try("SendBanterTopic", Engine.SendBanterTopic, Engine, "Level") end

    elseif event == "ADDON_RESTRICTION_STATE_CHANGED" then
        local restrictionType, restrictionState = ...
        restrictionType, restrictionState = Clean(restrictionType), Clean(restrictionState)
        if type(restrictionType) == "boolean" then
            -- Untyped form: it also fires for ordinary combat, so it can't tell us chat is
            -- blocked. Informational only; encounters come from ENCOUNTER_START and the
            -- client's own InChatMessagingLockdown answer.
            Engine.State.OtherRestrictions.default = restrictionType
        elseif restrictionState ~= nil then
            local active = (restrictionState ~= Tune.RESTRICTION_INACTIVE and restrictionState ~= false)
            if Tune.CHAT_RESTRICTING_TYPES[restrictionType] then
                Engine.State.Restrictions[restrictionType] = active
            else
                -- Combat, Map and other types: tracked for /mono status, never block chat
                Engine.State.OtherRestrictions[restrictionType or "default"] = active
            end
        else
            -- Single-value form: no type given, treated like the untyped boolean above
            Engine.State.OtherRestrictions.default = (restrictionType ~= nil and restrictionType ~= Tune.RESTRICTION_INACTIVE)
        end
        Engine:UpdateRestrictionState()

    elseif event == "ADDON_ACTION_FORBIDDEN" or event == "ADDON_ACTION_BLOCKED" then
        -- A send the client refused names this addon and the blocked function
        local blockedAddon, blockedFunction = ...
        if blockedAddon == ADDON_NAME then
            Engine:Diag(event .. ": " .. tostring(blockedFunction))
            Engine.State.SendBlockedBy = tostring(blockedFunction)
            local st = Engine.State
            -- Only a refused chat send counts (not, say, a blocked emote or frame action)
            -- Our chat send, even when the client names the blocked function UNKNOWN()
            local isChat = st.Sending or tostring(blockedFunction):find("SendChatMessage", 1, true)
            local recent = GetTime() - (st.LastSendAt or 0) < 2
            -- Ability-press voice refused in one place (e.g. raids): switch off just that place
            local pressPlace = type(st.LastSendSource) == "string" and st.LastSendSource:match("^press:(.+)$")
            if MonologueDB and pressPlace and isChat and recent and type(MonologueDB.pressVoiceBlocked) == "table"
                and not MonologueDB.pressVoiceBlocked[pressPlace] then
                MonologueDB.pressVoiceBlocked[pressPlace] = true
                Print("The client blocked a /s line here (" .. Engine:DescribePressPlace(pressPlace) .. "). Ability-press voice is now off "
                    .. "for this kind of place; lines show in your chat frame instead. /mono castchat retry to test again.")
            end
            -- Debug mode: show the blocked function and the call stack right now, so the
            -- exact trigger is caught live
            if MonologueDB and MonologueDB.debugMode then
                Engine:Debug(event .. ": " .. tostring(blockedFunction) .. " was blocked")
                local stack = debugstack(5, 4, 0)   -- past this handler, Engine:Try and the event script
                if type(stack) == "string" then
                    for line in stack:gmatch("[^\n]+") do
                        Engine:Debug("  " .. line)
                    end
                end
            end
        end

    elseif event == "PLAYER_REGEN_ENABLED" then
        -- Combat ended: reset the per-fight cast tracking. Nothing is sent from here:
        -- PLAYER_REGEN_ENABLED is a background event, and SendChatMessage from a background
        -- event raises ADDON_ACTION_BLOCKED. A held line waits for the next hardware action.
        wipe(Engine.State.EngagementCasts)
        -- Repeat guards count per fight
        Engine.State.CombatLines = 0
        Engine.State.SpellsSaid = nil
        if MonologueDB and MonologueCharDB then Engine:Try("OnCombatEndParty", Engine.OnCombatEndParty, Engine) end

    elseif event == "PLAYER_UPDATE_RESTING" then
        Engine:Try("HandleRestingChanged", Engine.HandleRestingChanged, Engine)

    elseif event == "ENCOUNTER_START" then
        Engine.State.BossScene = nil
        Engine.State.InEncounter = true
        Engine:UpdateRestrictionState()

    elseif event == "ENCOUNTER_END" then
        local encounterID, encounterName, _, _, success = ...
        Engine.State.InEncounter = false
        Engine.State.BossScene = nil
        if Clean(success) == 1 then
            Engine:Try("NoteBossBeaten", Engine.NoteBossBeaten, Engine, Clean(encounterName))
            Engine:Try("MoodEvent", Engine.MoodEvent, Engine, "boss")
        end
        Engine:UpdateRestrictionState()
        encounterID = Clean(encounterID)
        if Clean(success) == 1 and encounterID then
            local featKey = Engine:GetFeatForEncounter(encounterID)
            if featKey then Engine:UnlockFeat(featKey) end
            -- A dungeon boss you know: its own kill line, or the run's last line
            local okBoss, handled = false, false
            if MonologueDB and MonologueCharDB then
                okBoss, handled = Engine:Try("OnDungeonBossDown", Engine.OnDungeonBossDown, Engine, Clean(encounterName))
            end
            if okBoss and handled then
                Engine.State.BossVictorySaid = IsInGroup() and true or nil
                Engine.State.FightBoss = nil
            -- A boss down: the party's victory line (the combat-end check then skips it)
            elseif MonologueDB and MonologueCharDB and IsInGroup() then
                Engine.State.BossVictorySaid = true
                Engine:Try("HandleGroupVictory", Engine.HandleGroupVictory, Engine, "boss")
            end
        end

    elseif event == "PLAYER_GUILD_UPDATE" then
        -- Guild info often isn't available at login and can change later (join, leave,
        -- rename); rebuild only when the player's guild actually differs from the build.
        local unit = ...
        if (unit == nil or unit == "player") and MonologueDB and MonologueCharDB then
            if Clean(GetGuildInfo("player")) ~= Engine.ActiveContext.guildName then
                Engine:BuildActiveProfile()
            end
        end

    elseif event == "PLAYER_TARGET_CHANGED" then
        Engine:HandleTargetChanged()

    elseif event == "PLAYER_REGEN_DISABLED" then
        Engine.State.CombatStartAt = GetTime()
        Engine:MarkEngaged()
        Engine:OnPullStart()

    elseif event == "UPDATE_MOUSEOVER_UNIT" then
        Engine:RefreshStoredNames("mouseover")
        Engine:TrackHostile("mouseover")
        if MonologueDB and MonologueCharDB then Engine:Try("CheckNemesisSpot", Engine.CheckNemesisSpot, Engine, "mouseover") end

    elseif event == "PLAYER_PVP_KILLS_CHANGED" then
        Engine:HandlePvPKillsChanged()

    elseif event == "CHAT_MSG_COMBAT_HONOR_GAIN" then
        Engine:HandleHonorGain((...))

    elseif event == "DUEL_REQUESTED" or event == "DUEL_INBOUNDS" or event == "DUEL_FINISHED" then
        Engine:HandleDuelEvent(event, ...)

    elseif event == "CHAT_MSG_TEXT_EMOTE" then
        -- text, sender, ..., guid is the 12th argument
        local text, sender = ...
        local guid = select(12, ...)
        Engine:HandleTextEmote(text, sender, guid)

    elseif event == "CHAT_MSG_SYSTEM" then
        Engine:HandleSystemMessage((...))

    elseif event == "PLAYER_DEAD" then
        Engine:HandlePlayerDeath()

    elseif event == "ZONE_CHANGED_NEW_AREA" or event == "ZONE_CHANGED" then
        Engine:HandleZoneChange(event == "ZONE_CHANGED_NEW_AREA")

    elseif event == "LOOT_OPENED" then
        if MonologueDB and MonologueCharDB then Engine:HandleLootOpened() end

    elseif event == "TAXIMAP_OPENED" or event == "MAIL_SHOW" or event == "TRAINER_SHOW" or event == "QUEST_COMPLETE"
        or event == "MERCHANT_SHOW" or event == "TRADE_SKILL_SHOW" then
        local moment = (event == "TAXIMAP_OPENED" and "FlightMaster") or (event == "MAIL_SHOW" and "Mailbox")
            or (event == "TRAINER_SHOW" and "Trainer") or (event == "MERCHANT_SHOW" and "Merchant")
            or (event == "TRADE_SKILL_SHOW" and "Crafting") or "QuestDone"
        Engine:Try("HandleNpcVisit", Engine.HandleNpcVisit, Engine, moment)

    elseif event == "UI_ERROR_MESSAGE" then
        if MonologueDB and MonologueCharDB then Engine:Try("HandleUiError", Engine.HandleUiError, Engine, ...) end

    elseif event == "MIRROR_TIMER_START" or event == "MIRROR_TIMER_STOP" then
        if MonologueDB and MonologueCharDB then Engine:Try("HandleMirrorTimer", Engine.HandleMirrorTimer, Engine, event, ...) end

    elseif event == "CHAT_MSG_MONSTER_YELL" then
        local _, npcName = ...
        Engine:Try("NoteBossScene", Engine.NoteBossScene, Engine, npcName)
        Engine:Try("HandleMonsterYell", Engine.HandleMonsterYell, Engine, npcName)

    elseif event == "CHAT_MSG_MONSTER_SAY" then
        local _, npcName = ...
        Engine:Try("NoteBossScene", Engine.NoteBossScene, Engine, npcName)

    elseif event == "SKILL_LINES_CHANGED" then
        Engine.State.ProfessionCache = nil

    elseif event == "UPDATE_INVENTORY_DURABILITY" then
        if MonologueDB and MonologueCharDB then Engine:HandleDurability() end

    elseif event == "RESURRECT_REQUEST" then
        local inviter = ShortName((...))
        if inviter then Engine.State.RezBy = { name = inviter, at = GetTime() } end

    elseif event == "PLAYER_UNGHOST" or event == "PLAYER_ALIVE" then
        if MonologueDB and MonologueCharDB then Engine:Try("ThankRezzer", Engine.ThankRezzer, Engine) end

    elseif event == "GROUP_ROSTER_UPDATE" then
        if MonologueDB and MonologueCharDB then Engine:HandleRosterUpdate() end

    elseif event == "CHAT_MSG_ADDON" then
        if MonologueDB and MonologueCharDB then
            local prefix, text, channel, sender = ...
            if Clean(prefix) == "MONO_VER" then
                Engine:Try("HandleVersionMessage", Engine.HandleVersionMessage, Engine, Clean(text), Clean(channel), sender)
            else
                Engine:HandleAddonMessage(...)
            end
        end

    elseif event == "CHAT_MSG_SAY" or event == "CHAT_MSG_YELL" or event == "CHAT_MSG_EMOTE" then
        if MonologueDB and MonologueCharDB then
            local text, sender, language = ...
            Engine:Try("HandleGroupChat", Engine.HandleGroupChat, Engine, text, sender)
            if event ~= "CHAT_MSG_EMOTE" then Engine:Try("HandleHeardTongue", Engine.HandleHeardTongue, Engine, text, sender, language) end
        end

    elseif event == "LANGUAGE_LIST_CHANGED" then
        Engine.State.TongueAt = nil
    end
end
frame:SetScript("OnEvent", function(_, event, ...) Engine:Try(event, Engine.OnGameEvent, Engine, event, ...) end)

function Engine:OnUnitEvent(event, unit, ...)
    if not MonologueDB or not MonologueCharDB then return end

    if event == "UNIT_HEALTH" then
        if unit == "player" then
            Engine:HandlePlayerHealth()
        elseif unit == "target" or unit == "mouseover" then
            Engine:HandleUnitHealth(unit)
        end

    elseif event == "UNIT_SPELLCAST_SENT" then
        -- args after the unit: target name, castGUID, spellID
        local _, _, spellID = ...
        Engine:HandleSpellcast(spellID)

    elseif event == "UNIT_THREAT_SITUATION_UPDATE" then
        if unit == "player" then Engine:Try("CheckAggroLost", Engine.CheckAggroLost, Engine) end
    end
end
unitFrame:SetScript("OnEvent", function(_, event, ...) Engine:Try(event, Engine.OnUnitEvent, Engine, event, ...) end)

---------------------------------------------------------------------------
-- Ability-press probe (/mono probe)
-- One-shot test: does code running inside the player's own ability press (a post-hook on
-- the client's "use action" / "cast spell" calls, or on an action button click) count as
-- a real key press, so /s may be sent from it? Arm it, press any ability, and it reports
-- SENT or BLOCKED. The hooks do nothing unless a probe is armed.
---------------------------------------------------------------------------

Tune.PROBE_LINE = "Right then."
Tune.PROBE_TIMEOUT = 60
local probeHooks = {}        -- names of the hooks that were installed
local probeHooksInstalled = false

local function ProbeFire(hookName)
    local probe = Engine.State.Probe
    if not probe then return end
    Engine.State.Probe = nil   -- one shot: disarm before anything else
    if GetTime() - probe.armedAt > Tune.PROBE_TIMEOUT then
        Print("Probe expired (no ability press within " .. Tune.PROBE_TIMEOUT .. "s). Type /mono probe again.")
        return
    end

    local sent, problem = Engine:TrySend(Tune.PROBE_LINE, "SAY", true)
    if problem == "ratelimited" then
        Print("Probe: a line went out less than 6 seconds ago. Wait a moment and type /mono probe again.")
        return
    end
    Engine.State.LastSendSource = "probe:" .. hookName
    -- ADDON_ACTION_BLOCKED may arrive a moment after the call, so report shortly after
    Engine:After(0.5, function()
        local blockedBy = Engine.State.SendBlockedBy
        if sent and not blockedBy then
            Print("|cff00ff00Probe: /s from " .. hookName .. " was SENT.|r This key counts as a key press for /s lines.")
        else
            Print("|cffff8800Probe: /s from " .. hookName .. " was BLOCKED|r ("
                .. tostring(blockedBy or problem or "unknown reason") .. "). This key can't be used for /s lines.")
        end
    end)
end

local function InstallProbeHooks()
    if probeHooksInstalled then return end
    probeHooksInstalled = true

    -- Ability presses, plus the movement and jump keys (to test whether a plain step or jump
    -- counts as a key press too, for saying greetings aloud on your next key press)
    for _, name in ipairs({ "UseAction", "CastSpellByName", "CastSpellByID", "ActionButtonDown", "ActionButtonUp",
                            "MoveForwardStart", "MoveBackwardStart", "StrafeLeftStart", "StrafeRightStart",
                            "TurnLeftStart", "TurnRightStart", "JumpOrAscendStart", "ToggleAutoRun",
                            "MoveAndSteerStart" }) do
        if type(_G[name]) == "function" then
            local ok = pcall(hooksecurefunc, name, function() ProbeFire(name) end)
            if ok then probeHooks[#probeHooks + 1] = name end
        end
    end

    local buttons = 0
    for _, prefix in ipairs({ "ActionButton", "MultiBarBottomLeftButton", "MultiBarBottomRightButton",
                              "MultiBarRightButton", "MultiBarLeftButton" }) do
        for i = 1, 12 do
            local button = _G[prefix .. i]
            if button and button.HookScript then
                local ok = pcall(button.HookScript, button, "OnClick", function() ProbeFire("button click (" .. prefix .. i .. ")") end)
                if ok then buttons = buttons + 1 end
            end
        end
    end
    if buttons > 0 then probeHooks[#probeHooks + 1] = buttons .. " action-bar button clicks" end
end

function Engine:ArmProbe()
    InstallProbeHooks()
    if #probeHooks == 0 then
        Print("Probe: no hooks could be installed on this client, so ability presses can't be tested.")
        return
    end
    self.State.Probe = { armedAt = GetTime() }
    Print("Probe armed. Press any ability within " .. Tune.PROBE_TIMEOUT .. "s; your character will try to /s \""
        .. Tune.PROBE_LINE .. "\" once. If the client refuses, you may see one \"Interface action failed\" warning; that's expected.")
    Print("Hooks installed: " .. table.concat(probeHooks, ", "))
end

---------------------------------------------------------------------------
-- Slash Command Handler
---------------------------------------------------------------------------

local function PrintStatus()
    local ctx = Engine.ActiveContext or {}
    local state = Engine.State
    Print("Engine " .. (MonologueDB.enabled and "|cff00ff00Enabled|r" or "|cffff0000Disabled|r")
        .. " | Intensity " .. tostring(MonologueDB.translationIntensity)
        .. " | Chattiness " .. string.format("%.2f", MonologueDB.chattiness)
        .. " | Debug " .. (MonologueDB.debugMode and "|cff00ff00ON|r" or "off"))
    Print("Layers: race=" .. tostring(ctx.race) .. ", class=" .. tostring(ctx.class)
        .. ", persona=" .. tostring(ctx.persona) .. ", guild pack=" .. tostring(ctx.guild)
        .. " (guild: " .. tostring(ctx.guildName) .. "), profile=" .. tostring(ctx.profile)
        .. ", My Voice=" .. (ctx.customVoice and "|cff00ff00active|r" or "none"))
    if not Engine:HasCustomVoice() then
        Print("|cff00ccffNew here?|r Type /mono, then open the |cffffd100My Voice|r tab to set your own oaths, swaps and battle cries in-game.")
    end
    Print("Growth: level " .. tostring(ctx.level) .. " -> " .. tostring(ctx.arc) .. " (" .. tostring(ctx.stageKey) .. ")"
        .. " | Feats active: " .. ((ctx.feats and #ctx.feats > 0) and table.concat(ctx.feats, ", ") or "none"))
    local breathLeft = math.max(0, Engine.Cooldowns.GlobalBreath - GetTime())
    Print("Safe-Mode: " .. (state.InRestrictedEncounter and "|cffff8800ACTIVE|r" or "off")
        .. " | Breath lock: " .. string.format("%.0fs", breathLeft)
        .. " | Background speech: " .. tostring(MonologueDB.backgroundSpeech)
        .. " | Mood: " .. (Engine:GetMood() or "normal")
        )
    local _, _, pacing = Engine:GetPullPacing()
    Print("Combat pacing vs mobs: one /s line " .. pacing .. " | " .. Engine:DescribePullProgress())
    local pressOk, pressInfo = Engine:PressVoiceAllowed()
    local gapLeft = math.max(0, (MonologueDB.pressVoice.gap or 120) - (GetTime() - (state.LastPressLineAt or -math.huge)))
    Print("Ability-press /s here: " .. (pressOk and ("|cff00ff00on|r (" .. Engine:DescribePressPlace(pressInfo) .. ")")
        or ("|cffff8800off|r (" .. pressInfo .. ")"))
        .. (pressOk and gapLeft > 0 and string.format(" | next line possible in %.0fs", gapLeft) or ""))

    -- Chat gate: what the client says right now, and what is waiting to be sent
    local blockKind, blockReason = Engine:GetChatBlock()
    local otherActive = {}
    for restrictionType, active in pairs(state.OtherRestrictions) do
        if active then otherActive[#otherActive + 1] = tostring(restrictionType) end
    end
    table.sort(otherActive)
    Print("Chat: " .. (blockKind and ("|cffff8800blocked|r - " .. blockReason) or "|cff00ff00open|r")
        .. " | Non-chat restrictions active (type ids): "
        .. (#otherActive > 0 and table.concat(otherActive, ", ") or "none"))
    if state.Pending then
        Print("Queued line: waiting to be said on your next action (a spell cast or a /mono command).")
    end

    -- Shown once per problem so repeated /mono status calls stay quiet
    local problem = state.SendProblem
    if problem and not problem.shown then
        problem.shown = true
        Print("|cffff8800Last send problem:|r " .. problem.reason
            .. (state.Pending and " (the line is queued)" or ""))
    end
end

local function PrintRivals()
    local list = {}
    for key, rival in pairs(MonologueCharDB.Rivals or {}) do
        list[#list + 1] = {
            name = rival.name or key, rival = rival, total = (rival.kills or 0) + (rival.deaths or 0),
        }
    end
    if #list == 0 then
        Print("Nemesis ledger is empty.")
        return
    end
    table.sort(list, function(a, b) return a.total > b.total end)
    Print("Nemesis ledger (" .. #list .. " rivals, top 10):")
    for i = 1, math.min(10, #list) do
        local entry = list[i]
        DEFAULT_CHAT_FRAME:AddMessage(string.format("  %s%s - %d kills / %d deaths, last seen in %s [%s]",
            entry.name, entry.rival.pinned and " |cffffd100(pinned)|r" or "",
            entry.rival.kills or 0, entry.rival.deaths or 0,
            entry.rival.lastZone or "the wild", Engine:GetRivalTier(entry.name)))
    end
end

local function PrintHelp()
    Print("Commands:")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono ui - open the config panel")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono toggle - enable/disable the engine")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono reload - reassemble the active profile")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono status - show layers, growth stage and safe-mode")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono hooks - show chat-hook status and why the last message was or wasn't translated")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono triggers - verify the class pack's spell IDs against this client")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono companion [learn|forget] - is your companion out / learn its summon spell")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono spellid - toggle printing the ID of every spell you cast")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono chatty <0-3> - set proc chance multiplier")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono background <local|queue> - speech from background events (greetings, duel/PvP reactions): print in your chat frame, or say one line on your next action")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono cry [yell|say] - shout a battle cry now (works in the open world)")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono crychannel <yell|say> - default channel for battle cries")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono button - show or hide the Battle Cry button")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono probe - test once whether /s can be sent from an ability press on this client")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono situations - list what your lines could react to right now (target, your state, memory)")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono context - where and when Monologue thinks you are (time of day, place, zone, whose land, quest)")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono tokens - show the live details lines can use ({weapon}, {spell}, {party}, ...)")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono identity - show your clan, hometown, allegiance and profession (set them on the My Voice tab)")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono party - list party members who run Monologue (party banter)")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono bug - make a bug report to copy into Discord (alpha testing)")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono safemode - Strict Safe-Mode: automated lines only show in your own chat")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono welcome - show the welcome card again   /mono version - show your version")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono castchat [retry] - show (or reset) places where the client blocked ability-press /s lines")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono greet - say hello to your target now: a friendly player, an NPC, a boss or a leader (or say a waiting greeting)")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono ic | ooc - in character (translate, speak) or out of character (also a keybind)")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono keep <word> | unkeep <word> - words that are never translated (/mono keep lists them)")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono mood <grim|weary|cheerful|fierce|drift|off> - how your character feels today (drift: it follows how the day goes)")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono pick - choose from three lines for your target or the moment (also a keybind)")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono bubbles <on|off> - automatic lines only as bubbles for you and Monologue users in your group")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono say - say something that fits the moment, or about the boss or leader you target (also a button and a keybind)")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono talk - what's been said back and forth with other Monologue users, and why a reply didn't come")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono say <idle|kill|pull|hurt|interrupt|heal|defend|greet|cry> [chance %] - a line on demand, for macros")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono map <spell> <attack|burst|defend|interrupt|heal|none|auto> - what kind of move a spell is (/mono map lists yours)")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono test <text> - show what a message would turn into, without sending it")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono taunt - taunt your target now: an enemy player, a boss, a leader or a creature, or a boss talking before its fight (also a button and a keybind)")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono chargetaunt on|off - always taunt when you Charge or Intercept an enemy player")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono dungeon - the dungeon you're in, whether it has its own lines, and your runs")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono story [title] - tell a story (again for the next line) | /mono stories - your written ones | /mono journal - what you've done")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono storypopup on|off - the story card at campfires and inns")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono taunts <off|civil|rough|savage> - how mean you are to the other faction")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono role [auto|tank|healer|damage] - your role in a group (tank talk only from tanks)")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono tongue [off|kin|sometimes] - speaking your race's own tongue (Dwarvish, Taurahe...)")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono nicknames <off|enemy|all> - race nicknames in your chat (orcs -> green skins)")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono sendkey <enter|shift|ctrl> - translate typed chat on Enter, or only on Shift+Enter / Ctrl+Enter")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono abilities - open the Abilities tab (spell kinds, your own lines, quirks, pacing)")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono quirks - list your quirks (when something happens, say one of your lines)")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono simple | full - open the simple one-page menu, or all the options")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono lines - open the Voice Lines tab (where and how often /s lines are said)")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono voice - open the My Voice tab (custom oaths, swaps, battle cries, export/import)")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono roster - open the Rivals & Friends roster window")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono minimap [reset] - show or hide the minimap button (reset: default spot, shown)")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono friend [note] - mark your friendly target as a friend (or update their note)")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono unfriend [name] - unmark your target, or the named friend | /mono friends - list")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono feat <KEY> - unlock a boss feat | /mono feats - list feats")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono rivals - show the Nemesis ledger")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono debug [on|off] - toggle [Monologue Debug] output (speech routing, PvP, duels, name upgrades, blocked actions); /mono pvpdebug is an alias")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono duels - list your duel records (kept separate from rivals)")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono namecheck - show what each name API returns for your target")
    DEFAULT_CHAT_FRAME:AddMessage("  /mono pin <name> | /mono unpin <name> - protect a rival from pruning")
end

SLASH_MONOLOGUE1 = "/mono"
SLASH_MONOLOGUE2 = "/monologue"
SlashCmdList["MONOLOGUE"] = function(msg)
    if not MonologueDB or not MonologueCharDB then return end
    local cmd, arg = strsplit(" ", strtrim(msg or ""), 2)
    cmd = string.lower(cmd or "")
    arg = arg and strtrim(arg) or nil

    -- Using a /mono command (or the HUD and minimap buttons that run one) is a hardware
    -- event: say a line that was held back from a background event
    local flushed = false
    if cmd ~= "greet" then flushed = Engine:FlushPendingSpeech("slash") end

    if cmd == "ui" or cmd == "config" or cmd == "" then
        if MonologueUI and MonologueUI.Toggle then
            MonologueUI:Toggle()
        else
            Print("Config panel module is not loaded.")
        end

    elseif cmd == "toggle" then
        MonologueDB.enabled = not MonologueDB.enabled
        Print("Engine is now " .. (MonologueDB.enabled and "|cff00ff00Enabled|r" or "|cffff0000Disabled|r"))

    elseif cmd == "reload" then
        Engine:BuildActiveProfile()
        Print("Profile reassembled.")

    elseif cmd == "status" then
        PrintStatus()

    elseif cmd == "triggers" then
        local report = Engine:ValidateSpellTriggers()
        if report.total == 0 then
            Print("The active profile has no SpellTriggers (no class pack, or the pack defines none).")
        else
            Print(string.format("SpellTriggers: %d entries, %d verified, %d need attention.",
                report.total, report.ok, #report.problems))
            for i, problem in ipairs(report.problems) do
                if i > 25 then
                    DEFAULT_CHAT_FRAME:AddMessage("  ... and " .. (#report.problems - 25) .. " more")
                    break
                end
                if problem.status == "unknown" then
                    DEFAULT_CHAT_FRAME:AddMessage(string.format("  |cffff8800ID %d is not a spell on this client|r (expected %s)",
                        problem.id, problem.expected or "?"))
                else
                    DEFAULT_CHAT_FRAME:AddMessage(string.format("  |cffff8800ID %d is %s, expected %s|r",
                        problem.id, problem.actual, problem.expected))
                end
            end
        end

    elseif cmd == "namecheck" then
        -- Shows what each name API returns for your target, to see which one has the last name
        local unit = UnitExists("target") and "target" or (UnitExists("mouseover") and "mouseover" or nil)
        if not unit then
            Print("Target (or mouse over) a player first, then run /mono namecheck.")
        else
            local fullName, fullRealm = UnitFullName(unit)
            local tooltipLine = GameTooltipTextLeft1 and GameTooltipTextLeft1:GetText() or nil
            local resolved, resolvedRealm = Engine.GetFullPlayerName(unit)
            Print("Name check for " .. unit .. ":")
            DEFAULT_CHAT_FRAME:AddMessage("  UnitName: " .. tostring(Clean(UnitName(unit))))
            DEFAULT_CHAT_FRAME:AddMessage("  GetUnitName(unit, true): " .. tostring(GetUnitName and Clean(GetUnitName(unit, true)) or "n/a"))
            DEFAULT_CHAT_FRAME:AddMessage("  UnitFullName: " .. tostring(Clean(fullName)) .. " / realm " .. tostring(Clean(fullRealm)))
            DEFAULT_CHAT_FRAME:AddMessage("  Tooltip line 1: " .. tostring(Clean(tooltipLine)))
            DEFAULT_CHAT_FRAME:AddMessage("  GetFullPlayerName: |cff00ff00" .. tostring(resolved) .. "|r / realm " .. tostring(resolvedRealm))
        end

    elseif cmd == "duels" then
        local list = {}
        for _, duel in pairs(MonologueCharDB.Duels) do
            if type(duel) == "table" then list[#list + 1] = duel end
        end
        table.sort(list, function(a, b) return (a.lastTime or 0) > (b.lastTime or 0) end)
        if #list == 0 then
            Print("No duels recorded yet.")
        else
            Print(#list .. " duel opponent" .. (#list == 1 and "" or "s") .. " (most recent first):")
            for _, duel in ipairs(list) do
                DEFAULT_CHAT_FRAME:AddMessage(string.format("  %s - |cff1eff00%d won|r / |cffff3030%d lost|r, last in %s",
                    tostring(duel.name), duel.wins or 0, duel.losses or 0, tostring(duel.lastZone or "?")))
            end
        end

    elseif cmd == "debug" then
        local mode = arg and arg:lower() or ""
        if mode == "on" then
            Engine:SetDebugMode(true)
        elseif mode == "off" then
            Engine:SetDebugMode(false)
        elseif mode == "" then
            Engine:SetDebugMode(not MonologueDB.debugMode)
        else
            Print("Usage: /mono debug [on|off] (currently " .. (MonologueDB.debugMode and "on" or "off") .. ")")
        end

    elseif cmd == "pvpdebug" then
        -- Alias: PvP tracing is part of the unified debug mode
        Engine:SetDebugMode(not MonologueDB.debugMode)

    elseif cmd == "companion" then
        Engine:CompanionCommand(arg)

    elseif cmd == "spellid" then
        Engine.State.LogSpells = not Engine.State.LogSpells
        Print("Spell ID logging " .. (Engine.State.LogSpells and "|cff00ff00on|r: cast a spell to see its ID." or "off."))

    elseif cmd == "hooks" then
        if MonologueTranslator and MonologueTranslator.GetHookReport then
            for _, line in ipairs(MonologueTranslator:GetHookReport()) do Print(line) end
        else
            Print("Translator module is not loaded.")
        end

    elseif cmd == "chatty" then
        local value = tonumber(arg)
        if value then
            MonologueDB.chattiness = Clamp(value, 0, 3)
            Print("Chattiness set to " .. string.format("%.2f", MonologueDB.chattiness))
        else
            Print("Usage: /mono chatty <0-3>")
        end

    elseif cmd == "background" then
        local mode = arg and arg:upper()
        if mode == "LOCAL" or mode == "QUEUE" then
            MonologueDB.backgroundSpeech = mode
            Print("Background speech: " .. mode .. (mode == "LOCAL"
                and " (lines print in your own chat frame; nothing is sent)."
                or " (one line is held and said on your next spell cast or /mono command)."))
            if MonologueUI and MonologueUI.Refresh then MonologueUI:Refresh() end
        else
            Print("Usage: /mono background <local|queue> (currently " .. tostring(MonologueDB.backgroundSpeech) .. ")")
        end

    elseif cmd == "openworld" then
        Print("/mono openworld is retired: background speech never calls SendChatMessage now. See /mono background.")

    elseif cmd == "cry" then
        local channel = arg and arg:upper() or nil
        if channel ~= "SAY" and channel ~= "YELL" then channel = nil end
        Engine:BattleCry(channel)

    elseif cmd == "crychannel" then
        local mode = arg and arg:upper()
        if mode == "YELL" or mode == "SAY" then
            MonologueDB.battleCryChannel = mode
            Print("Battle cries now go out as " .. mode .. ".")
        else
            Print("Usage: /mono crychannel <yell|say> (currently " .. MonologueDB.battleCryChannel .. ")")
        end

    elseif cmd == "friend" then
        local name, realm, raceFile, guid = Engine:UnitFriendInfo("target")
        if not name then
            Print(realm) -- second return holds the reason when validation fails
        else
            local status, record = Engine:AddFriend(name, realm, raceFile, arg, guid)
            if status == "full" then
                Print("Your friends list is full (" .. Tune.MAX_FRIENDS .. "). Remove someone with /mono unfriend <name>.")
            elseif status then
                local note = record.note ~= "" and (" Note: " .. record.note) or ""
                Print(string.format("%s %s as a friend.%s",
                    record.name, status == "added" and "marked" or "updated", note))
            end
        end

    elseif cmd == "unfriend" then
        local key
        if arg and arg ~= "" then
            key = Engine:FindFriendKey(arg)
        elseif UnitExists("target") and UnitIsPlayer("target") then
            local _, targetKey = Engine:GetFriendForUnit("target")
            key = targetKey
        else
            Print("Target a friend or use /mono unfriend <name>.")
        end
        if key then
            local record = Engine:RemoveFriend(key)
            Print((record and record.name or "That player") .. " is no longer marked as a friend.")
        elseif (arg and arg ~= "") or (UnitExists("target") and UnitIsPlayer("target")) then
            Print("No marked friend matches that.")
        end

    elseif cmd == "friends" then
        local list = {}
        for _, record in pairs(MonologueCharDB.Friends) do
            if type(record) == "table" then list[#list + 1] = record end
        end
        table.sort(list, function(a, b) return tostring(a.name):lower() < tostring(b.name):lower() end)
        if #list == 0 then
            Print("No marked friends yet. Target a friendly player and type /mono friend [note].")
        else
            Print(#list .. " marked friend" .. (#list == 1 and "" or "s") .. ":")
            for _, record in ipairs(list) do
                DEFAULT_CHAT_FRAME:AddMessage(string.format("  %s - %s%s%s",
                    tostring(record.name), tostring(record.race or "unknown race"),
                    (record.note and record.note ~= "") and (" - " .. record.note) or "",
                    record.addedAt and (" |cff888888(" .. date("%Y-%m-%d", record.addedAt) .. ")|r") or ""))
            end
        end

    elseif cmd == "probe" then
        Engine:ArmProbe()

    elseif cmd == "identity" or cmd == "id" then
        Print(Engine:DescribeIdentity())

    elseif cmd == "party" then
        Print(Engine:DescribeParty())

    elseif cmd == "bug" or cmd == "report" then
        if MonologueUI and MonologueUI.ShowBugReport then
            MonologueUI:ShowBugReport()
        else
            Print(Engine:BuildBugReport(arg))
        end

    elseif cmd == "welcome" then
        if MonologueUI and MonologueUI.ShowWelcome then MonologueUI:ShowWelcome() end

    elseif cmd == "version" then
        Print("Monologue " .. Engine.VERSION)

    elseif cmd == "safemode" or cmd == "strict" then
        MonologueDB.strictSafeMode = not MonologueDB.strictSafeMode
        Print("Strict Safe-Mode " .. (MonologueDB.strictSafeMode
            and "|cff00ff00ON|r: automated lines only show in your own chat. Buttons, /mono cry and typed chat still work."
            or "|cffff8800OFF|r: automated lines are said in /s again."))
        if MonologueUI and MonologueUI.Refresh then MonologueUI:Refresh() end

    elseif cmd == "tokens" then
        Print("Live details right now (lines that need an unavailable one are skipped):")
        Print(Engine:DescribeDetailTokens())

    elseif cmd == "context" or cmd == "where" then
        Print("Right now: " .. Engine:DescribeContext())

    elseif cmd == "situations" or cmd == "sit" then
        local unit = UnitExists("target") and "target" or nil
        Print("Situations right now: " .. Engine:DescribeSituations(unit, true)
            .. string.format(" |cff888888(react chance %d%%)|r", MonologueDB.situationChance or 40))

    elseif cmd == "castchat" then
        if arg == "retry" then
            MonologueDB.castSendBlocked = false
            MonologueDB.pressVoiceBlocked = {}
            Print("Ability-press lines will try public chat again everywhere. If the client blocks one, that place switches off again automatically.")
        else
            local blocked = {}
            for place, isBlocked in pairs(MonologueDB.pressVoiceBlocked or {}) do
                if isBlocked then blocked[#blocked + 1] = Engine:DescribePressPlace(place) end
            end
            table.sort(blocked)
            Print("Ability-press chat blocked by the client in: " .. (#blocked > 0 and table.concat(blocked, ", ") or "nowhere")
                .. ". /mono castchat retry to test again.")
        end

    elseif cmd == "greet" then
        Engine:GreetNow()

    elseif cmd == "taunt" then
        Engine:TauntNow()

    elseif cmd == "talk" then
        local log = Engine.State.TalkLog or {}
        if #log == 0 then
            Print("No conversation yet this session. Lines you say in a group with other Monologue users show up here.")
        else
            Print("Conversation log (newest last):")
            for _, line in ipairs(log) do DEFAULT_CHAT_FRAME:AddMessage("  " .. line) end
        end

    elseif cmd == "dungeon" then
        Print(Engine:DescribeDungeon())
        local stats = Engine.State.DungeonStats
        if stats and stats.key == Engine:CurrentDungeon() then
            local ids = {}
            for id in pairs(stats.counts) do ids[#ids + 1] = id end
            table.sort(ids)
            DEFAULT_CHAT_FRAME:AddMessage("  |cffffd100This visit:|r")
            for _, id in ipairs(ids) do DEFAULT_CHAT_FRAME:AddMessage("    " .. id .. "  x" .. stats.counts[id]) end
            if #stats.recent > 0 then
                DEFAULT_CHAT_FRAME:AddMessage("  |cffffd100Latest:|r")
                for _, entry in ipairs(stats.recent) do DEFAULT_CHAT_FRAME:AddMessage("    " .. entry) end
            end
            DEFAULT_CHAT_FRAME:AddMessage(string.format("  |cff888888Your pacing: a pull line every %s pulls, %ss quiet gap between lines, background lines %s.|r",
                tostring(MonologueDB.pullEvery or 3), tostring(MonologueDB.globalBreath or 45),
                MonologueDB.backgroundSpeech == "QUEUE" and "wait for your next key press" or "shown only in your chat"))
        elseif Engine:CurrentDungeon() then
            DEFAULT_CHAT_FRAME:AddMessage("  Nothing tried yet this visit. Pull something.")
        end

    elseif cmd == "story" then
        local choice
        if arg and arg ~= "" then
            if arg:lower() == "journey" then
                choice = "journey"
            elseif arg:lower() == "pvp" then
                local j = Engine:GetJournal()
                local last = j and type(j.pvp) == "table" and j.pvp[#j.pvp]
                if not last then Print("No world PvP fights in your journal yet."); return end
                choice = { kind = "pvp", ref = last }
            else
                choice = Engine:FindWrittenStory(arg)
                if not choice then Print("No story called '" .. arg .. "'. /mono stories lists yours."); return end
            end
            Engine.State.Story = nil
        end
        Engine:TellStoryStep(choice)

    elseif cmd == "stories" then
        local stories = Engine:GetWrittenStories()
        if #stories == 0 then
            Print("No stories of your own yet. Write some on the Stories tab (/mono ui).")
        else
            Print("Your stories (/mono story <number or title>):")
            for i, st in ipairs(stories) do
                DEFAULT_CHAT_FRAME:AddMessage(string.format("  %d. %s (%d part%s)", i, st.title, #st.parts, #st.parts == 1 and "" or "s"))
            end
        end

    elseif cmd == "storypopup" then
        local choice = arg and arg:lower() or ""
        if choice == "on" or choice == "off" then
            MonologueDB.storyPopup = choice == "on"
            if MonologueUI and MonologueUI.RefreshStoryPopup then pcall(MonologueUI.RefreshStoryPopup, MonologueUI) end
        end
        Print("Story card at campfires and inns: " .. (MonologueDB.storyPopup ~= false and "on" or "off") .. ". /mono storypopup <on|off>")

    elseif cmd == "journal" then
        local lines = Engine:DescribeJournal(15)
        if #lines == 0 then
            Print("Your journal is empty so far. Dungeons, rares, close calls and new places go in it.")
        else
            Print("Your journal (newest first):")
            for _, line in ipairs(lines) do DEFAULT_CHAT_FRAME:AddMessage("  " .. line) end
            local j = Engine:GetJournal()
            if j and type(j.pvp) == "table" and #j.pvp > 0 then
                DEFAULT_CHAT_FRAME:AddMessage("  |cffffd100World PvP (newest first):|r")
                for i = #j.pvp, math.max(1, #j.pvp - 4), -1 do
                    local e = j.pvp[i]
                    DEFAULT_CHAT_FRAME:AddMessage(string.format("  %s: %s %s%s in %s%s", Engine:JournalWhen(e.t),
                        e.won and "beat" or "lost to", e.foe, e.class and (" (" .. e.class:lower() .. ")") or "",
                        e.sub and (e.sub .. ", " .. e.z) or e.z, (tonumber(e.foes) or 1) > 1 and (", " .. e.foes .. " of them") or ""))
                end
            end
        end

    elseif cmd == "chargetaunt" then
        local choice = arg and arg:lower() or ""
        if choice == "on" or choice == "off" then
            MonologueCharDB.tauntOnCharge = (choice == "on") or nil
            if MonologueUI and MonologueUI.OnVoiceChanged then pcall(MonologueUI.OnVoiceChanged, MonologueUI) end
        end
        Print("Taunt when I charge an enemy player: " .. (MonologueCharDB.tauntOnCharge and "on" or "off")
            .. ". /mono chargetaunt <on|off>")

    elseif cmd == "say" then
        -- One line per key press: a waiting line just said takes this press
        if not flushed then
            local kind, chance = strsplit(" ", arg or "", 2)
            Engine:SayOnDemand(kind, chance)
        end

    elseif cmd == "map" then
        if not arg or arg == "" then
            local choices = {}
            for name, category in pairs(MonologueCharDB.AbilityMap or {}) do
                choices[#choices + 1] = tostring(name) .. " = " .. tostring(category)
            end
            table.sort(choices)
            Print(#choices > 0 and ("Your ability choices: " .. table.concat(choices, ", "))
                or "No ability choices yet. /mono map <spell name> <attack|burst|defend|interrupt|heal|none|auto>")
        else
            local spellText, categoryText = arg:match("^(.-)%s+(%S+)$")
            local category = Engine:NormalizeAbilityCategory(categoryText)
            local name = category and Engine:ResolveSpellName(spellText)
            if not category then
                Print("Usage: /mono map <spell name> <attack|burst|defend|interrupt|heal|none|auto>")
            elseif not name then
                Print("No spell called '" .. tostring(spellText) .. "'. Cast it once, or check the spelling.")
            else
                Engine:SetAbilityCategory(name, category)
                Print(name .. ": " .. (category == "Auto" and ("automatic (" .. Engine:DescribeAbility(name) .. ")") or category) .. ".")
                if MonologueUI and MonologueUI.OnAbilitiesChanged then pcall(MonologueUI.OnAbilitiesChanged, MonologueUI) end
            end
        end

    elseif cmd == "test" then
        local translator = MonologueTranslator
        if not arg or arg == "" then
            Print("Usage: /mono test <text> - shows what a message would turn into, without sending it")
        elseif not (translator and translator.Translate) then
            Print("The translator is not loaded.")
        else
            local intensity = translator.GetChannelIntensity and translator:GetChannelIntensity("SAY") or 0
            if intensity <= 0 then intensity = MonologueDB.translationIntensity or 2 end
            translator.TypedChat = true
            local ok, out = pcall(translator.Translate, translator, arg, intensity)
            translator.TypedChat = nil
            Print(ok and ("Would say: " .. tostring(out)) or "The translator could not read that.")
            if not MonologueDB.fixTypos then Print("|cff888888(Typo fixes are off: General tab.)|r") end
        end

    elseif cmd == "abilities" then
        if MonologueUI and MonologueUI.ShowTab then MonologueUI:ShowTab("abilities") end

    elseif cmd == "simple" or cmd == "full" or cmd == "all" then
        if MonologueUI then
            if cmd == "simple" then MonologueUI:ShowSimple() else MonologueUI:ShowFull("settings") end
        end

    elseif cmd == "quirks" then
        local cv = Engine:GetCustomVoice() or {}
        local quirks = cv.quirks or {}
        if #quirks == 0 then
            Print("No quirks yet. Set them up on the Abilities tab (when something happens, say one of your lines).")
        else
            Print("Your quirks:")
            for i, q in ipairs(quirks) do
                DEFAULT_CHAT_FRAME:AddMessage(string.format("  %d. %s '%s' (%s, %d%%): %d line%s", i, q.trigger,
                    q.match ~= "" and q.match or "anything", q.cond, q.chance, #q.lines, #q.lines == 1 and "" or "s"))
            end
        end
        if MonologueUI and MonologueUI.ShowTab then MonologueUI:ShowTab("abilities") end

    elseif cmd == "role" then
        local choice = arg and arg:upper() or ""
        if choice ~= "" then
            if not Engine:CustomVoiceSetIdentity("role", choice) then
                Print("Role: auto, tank, healer or damage.")
                return
            end
            if MonologueUI and MonologueUI.OnVoiceChanged then pcall(MonologueUI.OnVoiceChanged, MonologueUI) end
        end
        Engine.State.RoleAt = nil
        local role, why = Engine:PlayerRole()
        Print("Role: " .. Tune.ROLE_MODES[role]:lower() .. " (" .. why .. "). /mono role <auto|tank|healer|damage>")

    elseif cmd == "tongue" then
        local choice = arg and arg:upper() or ""
        if choice ~= "" then
            if not Engine:CustomVoiceSetIdentity("tongue", choice) then
                Print("Your tongue: off, kin or sometimes.")
                return
            end
            if MonologueUI and MonologueUI.OnVoiceChanged then pcall(MonologueUI.OnVoiceChanged, MonologueUI) end
        end
        Engine.State.TongueAt = nil
        local mine = Engine:MyTongue()
        Print("Your tongue: " .. Tune.TONGUE_MODES[Engine:TongueMode()]:lower() .. ". "
            .. (mine and ("You speak " .. mine.name .. ".") or "You only speak your faction's language, so only the remarks about other tongues happen.")
            .. " /mono tongue <off|kin|sometimes>")

    elseif cmd == "taunts" or cmd == "nicknames" then
        local field = cmd
        local choice = arg and arg:upper() or ""
        local cv = Engine:GetCustomVoice() or {}
        if choice == "" then
            Print((field == "taunts" and "Taunts: " or "Race nicknames: ") .. tostring(cv[field] or "off"):lower()
                .. (field == "taunts" and ". /mono taunts <off|civil|rough|savage>" or ". /mono nicknames <off|enemy|all>"))
        else
            local ok = Engine:CustomVoiceSetIdentity(field, choice)
            if not ok then
                Print(field == "taunts" and "Taunts: off, civil, rough or savage." or "Race nicknames: off, enemy or all.")
            else
                Print((field == "taunts" and "Taunts: " or "Race nicknames: ") .. choice:lower() .. ".")
                if MonologueUI and MonologueUI.OnVoiceChanged then pcall(MonologueUI.OnVoiceChanged, MonologueUI) end
            end
        end

    elseif cmd == "sendkey" then
        local choice = arg and arg:upper() or ""
        if choice == "CONTROL" then choice = "CTRL" end
        if choice == "ENTER" or choice == "SHIFT" or choice == "CTRL" then
            MonologueDB.translateKey = choice
            Print(choice == "ENTER" and "Typed chat is translated when you press Enter."
                or ("Typed chat is translated only on " .. (choice == "SHIFT" and "Shift" or "Ctrl") .. "+Enter; plain Enter sends it as typed."))
            if MonologueUI and MonologueUI.Refresh then pcall(MonologueUI.Refresh, MonologueUI) end
        else
            Print("Translate on: " .. tostring(MonologueDB.translateKey or "ENTER"):lower() .. ". /mono sendkey <enter|shift|ctrl>")
        end

    elseif cmd == "pick" then
        if MonologueUI and MonologueUI.ToggleChoices then MonologueUI:ToggleChoices() end

    elseif cmd == "bubbles" then
        if arg == "on" or arg == "off" then MonologueDB.partyBubbles = arg == "on" end
        Print(MonologueDB.partyBubbles and "Quiet party bubbles are on: automatic lines show only to you and group members who run Monologue."
            or "Quiet party bubbles are off. /mono bubbles on")
        if MonologueUI and MonologueUI.RefreshLines then MonologueUI:RefreshLines() end

    elseif cmd == "mood" then
        if not arg or arg == "" then
            Print("Mood: " .. (Engine:GetMood() or "normal") .. (Engine:MoodDrifts() and " (drifting)" or "")
                .. ". /mono mood <grim|weary|cheerful|fierce|drift|off>")
        else
            local mood = Engine:SetMood(arg)
            if mood == false then
                Print("Moods: grim, weary, cheerful, fierce, drift (or off).")
            else
                Print(mood == "Drift" and "Your mood now drifts with how the day goes. /mono context shows it."
                    or ("Mood: " .. (mood or "normal") .. "."))
                if MonologueUI and MonologueUI.OnVoiceChanged then pcall(MonologueUI.OnVoiceChanged, MonologueUI) end
            end
        end

    elseif cmd == "ic" then
        Engine:SetInCharacter(true)

    elseif cmd == "ooc" then
        Engine:SetInCharacter(false)

    elseif cmd == "keep" then
        if arg and arg ~= "" then
            local ok, why = Engine:AddKeepWord(arg)
            Print(ok and ("'" .. arg .. "' will never be translated.") or why)
        else
            local list = type(MonologueDB.keepWords) == "table" and MonologueDB.keepWords or {}
            Print(#list > 0 and ("Never translated: " .. table.concat(list, ", ")) or "No words on the never-translate list. /mono keep <word> adds one.")
        end

    elseif cmd == "unkeep" then
        Print((arg and Engine:RemoveKeepWord(arg)) and ("'" .. arg .. "' removed from the never-translate list.")
            or "Usage: /mono unkeep <word> (it must be on the list: /mono keep shows it)")

    elseif cmd == "lines" or cmd == "voicelines" then
        if MonologueUI and MonologueUI.OpenLines then
            MonologueUI:OpenLines()
        else
            Print("UI module is not loaded.")
        end

    elseif cmd == "voice" or cmd == "myvoice" then
        if MonologueUI and MonologueUI.OpenVoice then
            MonologueUI:OpenVoice()
        else
            Print("UI module is not loaded.")
        end

    elseif cmd == "roster" then
        if MonologueUI and MonologueUI.ToggleRoster then
            MonologueUI:ToggleRoster()
        else
            Print("UI module is not loaded.")
        end

    elseif cmd == "minimap" then
        if arg and arg:lower() == "reset" and MonologueUI and MonologueUI.ResetMinimap then
            MonologueUI:ResetMinimap()
        elseif MonologueUI and MonologueUI.ToggleMinimap then
            MonologueUI:ToggleMinimap()
        else
            Print("UI module is not loaded.")
        end

    elseif cmd == "button" then
        if MonologueUI and MonologueUI.ToggleButton then
            MonologueUI:ToggleButton()
        else
            Print("UI module is not loaded.")
        end

    elseif cmd == "feat" then
        if arg and arg ~= "" then
            if not Engine:UnlockFeat(arg) and MonologueCharDB.Feats[arg:upper()] then
                Print("Feat " .. arg:upper() .. " is already unlocked.")
            end
        else
            Print("Usage: /mono feat <KEY>")
        end

    elseif cmd == "feats" then
        local unlocked = {}
        for featKey in pairs(MonologueCharDB.Feats) do unlocked[#unlocked + 1] = featKey end
        table.sort(unlocked)
        Print("Unlocked feats: " .. (#unlocked > 0 and table.concat(unlocked, ", ") or "none"))

    elseif cmd == "rivals" then
        PrintRivals()

    elseif cmd == "pin" or cmd == "unpin" then
        local key = Engine:FindRivalKey(arg)
        if key and Engine:SetRivalPinned(key, cmd == "pin") then
            local rival = Engine:GetRival(key)
            Print(((rival and rival.name) or key) .. (cmd == "pin" and " pinned to" or " unpinned from") .. " the Nemesis ledger.")
        else
            Print("No rival named '" .. tostring(arg) .. "' in the ledger.")
        end

    else
        PrintHelp()
    end
end
