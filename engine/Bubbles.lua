--[[
    Monologue Engine: quiet party bubbles (MonologueDB.partyBubbles, off by default).

    While it's on, lines your character says on their own (reactions, ability presses, the
    world around you) never go to public chat. They show in a bubble on your screen, and your
    party members who run Monologue see the same bubble. The buttons (Greet, Taunt, Say
    Something, Battle Cry, a picked line) still speak aloud.

    Sent as MONO_RP "U<S|E|Y>^<text>", group only, one message, through the same queue as the
    rest. Older versions ignore it. Chat locked (a boss fight), no group, or a line too long
    for one message: only you see it.

    Receiving: group members only (HandleAddonMessage checks), colour codes, links and icons
    taken out, one bubble every second per player, and never from someone you ignore.
    MonologueDB.showPartyBubbles = false hides other people's. UI:ShowSpeechBubble draws them.
--]]

local Engine = MonologueEngine
local Tune = Engine.Tune
local Clean = Engine.Clean

Tune.ADDON_URGENT.U = true          -- a line is only worth seeing now
Tune.PARTY_BUBBLE_GAP = 1
Tune.PARTY_BUBBLE_KINDS = { SAY = "S", YELL = "Y", EMOTE = "E" }

function Engine:QuietLines()
    return type(MonologueDB) == "table" and MonologueDB.partyBubbles == true
end

-- A line from another player: plain text only, or nil
function Engine:CleanBubbleText(text)
    text = Clean(text)
    if type(text) ~= "string" then return nil end
    text = text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|H.-|h(.-)|h", "%1"):gsub("|[TA].-|[ta]", "")
    text = text:gsub("|r", ""):gsub("|", ""):gsub("%c", " "):gsub("%s+", " ")
    text = text:gsub("^ ", ""):gsub(" $", "")
    if #text > Tune.ADDON_MAX_PAYLOAD or not text:find("%a") then return nil end
    return text
end

function Engine:ShowBubble(name, text, kind, mine)
    local ui = MonologueUI
    if ui and ui.ShowSpeechBubble then
        local ok = self:Try("ShowSpeechBubble", ui.ShowSpeechBubble, ui, name, text, kind, mine)
        if ok then return end
    end
    DEFAULT_CHAT_FRAME:AddMessage("|cff6f8f7f[RP]|r |cffa9bfa9" .. name .. ": " .. text .. "|r")
end

-- Speak's route for an automatic line while quiet bubbles are on
function Engine:SpeakQuietly(text, chatType)
    local kind = Tune.PARTY_BUBBLE_KINDS[chatType] or "S"
    self:ShowBubble(self.ShortName(Engine.Safe.UnitName("player")) or "You", text, kind, true)
    local sent = false
    if not self:GetChatBlock() then
        sent = self:SendComm("U" .. kind .. "^" .. text) and true or false
    end
    self:Debug("quiet bubble: " .. (sent and "your party's Monologue users see it" or "only you see it"))
    local topic = self.State.DungeonTalkTopic or self.State.BanterTopic
    self.State.DungeonTalkTopic = nil
    if sent then
        if topic then self:Try("SendBanterTopic", self.SendBanterTopic, self, topic) end
        if self.State.CommOnSay then self:Try("SendCommOnSay", self.SendCommOnSay, self, self.State.CommOnSay) end
    end
    return true, "bubble"
end

-- "U<kind>^<text>" from a group member
function Engine:HandleQuietLine(name, text)
    if MonologueDB.showPartyBubbles == false or MonologueDB.enabled == false then return end
    local kind, line = text:match("^U([SYE])%^(.+)$")
    line = self:CleanBubbleText(line)
    if not line then return end
    local now = GetTime()
    local at = self.State.BubbleAt or {}
    self.State.BubbleAt = at
    if now - (at[name] or -math.huge) < Tune.PARTY_BUBBLE_GAP then return end
    if type(C_FriendList) == "table" and type(C_FriendList.IsIgnored) == "function" then
        local ok, ignored = pcall(C_FriendList.IsIgnored, name)
        if ok and Clean(ignored) == true then return end
    end
    at[name] = now
    self:ShowBubble(name, line, kind, false)
end
