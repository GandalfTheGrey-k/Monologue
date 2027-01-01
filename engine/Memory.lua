--[[
    Monologue Engine: which lines have been used, kept across /reload and logging out.

    GetShuffledLine (Core) deals a pool like a deck of cards, so nothing repeats until every
    line has been said. The decks themselves only live until you log out; this keeps a short
    code for each line already used, per pool, and GetShuffledLine leaves those out when it
    deals again. When a pool has nothing left, its list is cleared and it starts over.

    Codes rather than the deck's order: some pools mix in a random few shared lines, so the
    same deck never comes back after a login.

    MonologueCharDB.UsedLines = { [pool] = { t = last used (wall clock), h = "8 hex digits per line..." } }
    MonologueDB.lineMemory turns it off.
--]]

local Engine = MonologueEngine
local Tune = Engine.Tune

Tune.USED_POOLS_MAX = 150     -- the most recently used pools are kept
Tune.USED_LINES_MAX = 400     -- codes kept per pool

local function Now()
    return (GetServerTime and GetServerTime()) or time()
end

-- Lines with no letters in them ("...") have no LineHash: use the text's length and bytes
local function Code(line)
    local hash = Engine.LineHash(line)
    if hash then return hash end
    local h = 7
    for i = 1, #line do h = (h * 31 + line:byte(i)) % 4294967296 end
    return string.format("%08x", h)
end

local function Store()
    if type(MonologueCharDB) ~= "table" or type(MonologueDB) ~= "table" or MonologueDB.lineMemory == false then return nil end
    if type(MonologueCharDB.UsedLines) ~= "table" then MonologueCharDB.UsedLines = {} end
    return MonologueCharDB.UsedLines
end

-- The used codes of a pool as a set (read from the saved text once per session), or nil
function Engine:UsedSet(key)
    local store = Store()
    local entry = store and store[key]
    if type(entry) ~= "table" or type(entry.h) ~= "string" then return nil end
    self.State.UsedSets = self.State.UsedSets or {}
    local cached = self.State.UsedSets[key]
    if cached and cached.entry == entry then return cached.set end
    local set = {}
    for code in entry.h:gmatch("%x%x%x%x%x%x%x%x") do set[code] = true end
    self.State.UsedSets[key] = { entry = entry, set = set }
    return set
end

function Engine:IsLineUsed(key, line)
    local set = self:UsedSet(key)
    return set ~= nil and type(line) == "string" and set[Code(line)] == true
end

-- The pool starts over
function Engine:ForgetUsed(key)
    local store = Store()
    if store then store[key] = nil end
end

-- keep: the pool being written, never the one to go
local function DropOldest(store, keep)
    local count, oldest, at = 0, nil, nil
    for key, entry in pairs(store) do
        count = count + 1
        local t = type(entry) == "table" and tonumber(entry.t) or 0
        if key ~= keep and (not at or t < at) then oldest, at = key, t end
    end
    if count <= Tune.USED_POOLS_MAX then return false end
    store[oldest] = nil
    return true
end

function Engine:NoteUsed(key, line)
    local store = Store()
    if not store or type(line) ~= "string" then return end
    local entry = store[key]
    if type(entry) ~= "table" or type(entry.h) ~= "string" then
        entry = { h = "" }
        store[key] = entry
        entry.t = Now()
        while DropOldest(store, key) do end
    end
    entry.t = Now()
    local set, code = self:UsedSet(key), Code(line)
    if set[code] then return end
    set[code] = true
    entry.h = (entry.h .. code):sub(-8 * Tune.USED_LINES_MAX)
end
