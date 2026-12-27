-- Lua 5.1 mock regression: run from addon root.
local frame, enabled, sets, lines, checks
local function check(value, label) assert(value,label);checks=checks+1 end
local originalPrint=print
print=function() lines=lines+1 end
SlashCmdList={}
local function load(useLegacy)
    frame={events={}}
    function frame:RegisterEvent(event) self.events[event]=true end
    function frame:UnregisterEvent(event) self.events[event]=nil end
    function frame:SetScript(_,fn) self.fn=fn end
    CreateFrame=function() return frame end
    enabled=false;sets=0;lines=0
    local get=function() return enabled end
    local set=function(_,v)
        sets=sets+1;enabled=v==1
        if frame.events.CVAR_UPDATE then frame.fn(frame,"CVAR_UPDATE","autoLootDefault") end
    end
    C_CVar=not useLegacy and {GetCVarBool=get,SetCVar=set} or nil
    SetCVar=useLegacy and set or nil;GetCVarBool=useLegacy and get or nil
    assert(loadfile("EasyAutoLootEnabler.lua"))()
    check(frame.events.PLAYER_LOGIN,"Login registered")
    return SlashCmdList.EASYAUTOLOOTENABLER
end
local function fire(event,name)
    if frame.events[event] then frame.fn(frame,event,name) end
end
checks=0
local slash=load()
fire("PLAYER_LOGIN")
check(enabled and sets==1 and lines==1,"Default login")
check(not frame.events.PLAYER_LOGIN and not frame.events.CVAR_UPDATE,"No persistent polling")
enabled=false;fire("CVAR_UPDATE","autoLootDefault")
check(not enabled and sets==1,"No restoration by default")
slash("off");slash("silent on")
slash=load(true);fire("PLAYER_LOGIN")
check(not enabled and sets==0 and lines==0,"Per-character opt-out persists")
slash("on");check(enabled and sets==1 and lines==1,"Explicit command acknowledges silent mode")
slash("restore on")
check(frame.events.CVAR_UPDATE,"Optional change watcher")
enabled=false;fire("CVAR_UPDATE","otherSetting")
check(not enabled and sets==1,"Ignore unrelated event")
fire("CVAR_UPDATE","AUTO_LOOT_DEFAULT")
check(enabled and sets==2 and not frame.events.CVAR_UPDATE,"One restore, unregister before recursion")
enabled=false;fire("CVAR_UPDATE","autoLootDefault")
check(not enabled and sets==2,"No restoration loop")
slash("restore off");slash("restore on")
check(not frame.events.CVAR_UPDATE,"No implicit re-arm during same login")
slash=load()
fire("PLAYER_LOGIN");check(enabled and sets==1 and lines==0 and frame.events.CVAR_UPDATE,"Silent login, re-arm after reload")
enabled=false;fire("CVAR_UPDATE","autoLootDefault")
check(enabled and sets==2 and lines==0,"Silent restoration")
slash("off");check(not frame.events.CVAR_UPDATE,"Opt-out unregisters watcher")
EasyAutoLootEnablerDB=nil
slash=load()
enabled=true;fire("PLAYER_LOGIN")
check(sets==0 and lines==0,"Already enabled, no duplicate writes")
C_CVar=nil
GetCVarBool=nil;SetCVar=nil
assert(loadfile("EasyAutoLootEnabler.lua"))()
fire("PLAYER_LOGIN")
check(sets==0,"Missing API safely ignored")
print=originalPrint
print("PASS: "..checks.." EasyAutoLootEnabler checks")
