local GetCVarBool = (C_CVar and C_CVar.GetCVarBool) or GetCVarBool
local SetCVar = (C_CVar and C_CVar.SetCVar) or SetCVar
local print = print
local frame = CreateFrame("Frame", "EasyAutoLootEnablerFrame")
local restoredThisLogin = false

local function Database()
    if type(EasyAutoLootEnablerDB) ~= "table" then EasyAutoLootEnablerDB = {} end
    local db = EasyAutoLootEnablerDB
    if type(db.enabled) ~= "boolean" then db.enabled = true end
    if type(db.silent) ~= "boolean" then db.silent = false end
    if type(db.restore) ~= "boolean" then db.restore = false end
    return db
end

local function output(message, automatic)
    if not automatic or not Database().silent then
        print("EasyAutoLootEnabler: " .. message)
    end
end

local function enabled()
    if type(GetCVarBool) == "function" then
        local ok, value = pcall(GetCVarBool, "autoLootDefault")
        if ok and (not issecretvalue or not issecretvalue(value)) and type(value) == "boolean" then
            return value
        end
    end
end

local function ensureEnabled()
    if enabled() ~= false or type(SetCVar) ~= "function" then return end
    local ok = pcall(SetCVar, "autoLootDefault", 1)
    if ok and enabled() == true then
        output("Auto loot has been enabled.", true)
    else
        output("Could not confirm auto loot was enabled.", true)
    end
end

local function syncRestoreEvent()
    local db = Database()
    if db.enabled and db.restore and not restoredThisLogin then
        frame:RegisterEvent("CVAR_UPDATE")
    else
        frame:UnregisterEvent("CVAR_UPDATE")
    end
end

frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function(self, event, name)
    local db = Database()
    if event == "PLAYER_LOGIN" then
        self:UnregisterEvent("PLAYER_LOGIN")
        -- The login action remains the historical default.
        if db.enabled then ensureEnabled() end
        syncRestoreEvent()
    elseif event == "CVAR_UPDATE" and db.enabled and db.restore and not restoredThisLogin
        and (not issecretvalue or not issecretvalue(name)) and type(name) == "string"
        and name:lower():gsub("_", "") == "autolootdefault" and enabled() == false then
        -- One restoration per login, then stop listening; never fight another
        -- addon or repeatedly override a player's deliberate setting change.
        restoredThisLogin = true
        syncRestoreEvent()
        ensureEnabled()
    end
end)

SLASH_EASYAUTOLOOTENABLER1 = "/easyautoloot"
SLASH_EASYAUTOLOOTENABLER2 = "/eale"
SlashCmdList["EASYAUTOLOOTENABLER"] = function(message)
    local db = Database()
    local command = (message or ""):lower():match("^%s*(.-)%s*$")
    if command == "on" or command == "off" then
        db.enabled = command == "on"
        if db.enabled then ensureEnabled() end
        syncRestoreEvent()
        output("Login auto-loot enforcement " .. command .. ".")
    elseif command == "silent on" or command == "silent off" then
        db.silent = command == "silent on"
        output("Silent mode " .. (db.silent and "on." or "off."))
    elseif command == "restore on" or command == "restore off" then
        db.restore = command == "restore on"
        syncRestoreEvent()
        output("One-time restoration " .. (db.restore and "on." or "off.") ..
            (db.restore and restoredThisLogin and " Already used this login; re-arms on next login/reload." or ""))
    elseif command == "" or command == "status" then
        local current = enabled()
        output("Login enforcement " .. (db.enabled and "on" or "off") ..
            "; silent " .. (db.silent and "on" or "off") ..
            "; restore " .. (db.restore and (restoredThisLogin and "used this login" or "on") or "off") ..
            "; game auto-loot " .. (current == nil and "unknown" or (current and "on" or "off")) .. ".")
    else
        output("/eale on/off, /eale silent on/off, /eale restore on/off, /eale status.")
    end
end
