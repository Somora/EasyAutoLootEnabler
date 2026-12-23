-- Lua 5.1 mock regression: run from the addon root.
local frame = {}
function frame:RegisterEvent(event) self.event=event end
function frame:UnregisterEvent() self.event=nil end
function frame:SetScript(_,fn) self.fn=fn end
CreateFrame=function() return frame end
local enabled,sets,lines=false,0,0
C_CVar={GetCVarBool=function() return enabled end,SetCVar=function(_,v) sets=sets+1; enabled=v==1 end}
local originalPrint=print
print=function() lines=lines+1 end
assert(loadfile("EasyAutoLootEnabler.lua"))(); assert(frame.event=="PLAYER_LOGIN"); frame.fn(frame)
assert(enabled and sets==1 and lines==1 and frame.event==nil)
assert(loadfile("EasyAutoLootEnabler.lua"))(); frame.fn(frame)
assert(sets==1 and lines==1, "Already enabled: do not write or print")
-- Older clients can provide the global CVar functions directly.
GetCVarBool=C_CVar.GetCVarBool; SetCVar=C_CVar.SetCVar; C_CVar=nil; enabled=false
assert(loadfile("EasyAutoLootEnabler.lua"))(); frame.fn(frame)
assert(enabled and sets==2 and lines==2)
print=originalPrint; print("PASS: modern/legacy CVar API, no duplicate writes or chat output")
