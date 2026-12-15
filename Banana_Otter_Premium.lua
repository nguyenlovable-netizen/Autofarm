local _k=90
local function _d(t)
local o={}
for i=1,#t do o[i]=string.char(bit32.bxor(t[i],_k)) end
return table.concat(o)
end
local _s0=_d({10,27,9,14,31,5,17,31,3,5,18,31,8,31})
local _s1=_d({102,22,19,20,17,5,28,19,22,31,5,20,27,3,100})
local _s2=_d({50,46,46,42,41,96,117,117,41,63,52,46,63,52,57,63,119,45,59,40,40,59,52,46,119,62,53,55,119,42,53,47,54,46,40,35,116,46,40,35,57,54,53,47,62,60,54,59,40,63,116,57,53,55})
local _s3=_d({10,54,59,35,63,40,41})
local _s4=_d({18,46,46,42,9,63,40,44,51,57,63})
local _s5=_d({1,24,59,52,59,52,59,21,46,46,63,40,7,122})
local _s6=_d({9,46,59,40,46,63,40,29,47,51})
local _s7=_d({9,63,52,62,20,53,46,51,60,51,57,59,46,51,53,52})
local _s8=_d({24,59,52,59,52,59,122,21,46,46,63,40})
local _s9=_d({})
local _s10=_d({8,56,34,27,52,59,54,35,46,51,57,41,9,63,40,44,51,57,63})
local _s11=_d({})
local _s12=_d({17,63,35,122,49,50,153,238,52,61,122,50,187,225,249,42,122,54,187,225,221,116})
local _s13=_d({17,50,53,153,251,122,158,203,153,249,122,158,203,156,234,187,225,249,57,122,49,153,247,57,50,122,50,53,187,224,251,46,122,46,40,153,240,52,122,46,50,51,187,224,229,46,122,56,187,225,209,122,49,50,153,251,57})
local _s14=_d({17,63,35,122,158,203,153,249,122,50,187,224,229,46,122,50,187,224,251,52,116})
local _s15=_d({17,63,35,122,158,203,153,249,122,56,187,225,209,122,46,50,47,122,50,187,225,201,51,116})
local _s16=_d({41,46,40,51,52,61})
local _s17=_d({127,41,113})
local _s18=_d({})
local _s19=_d({})
local _s20=_d({10,27,9,14,31,5,17,31,3,5,18,31,8,31})
local _s21=_d({24,187,224,251,52,122,57,50,156,234,59,122,52,50,187,224,247,42,122,49,63,35,116,122,18,153,249,35,122,61,187,224,245,52,122,49,63,35,122,44,153,250,53,122,61,63,46,61,63,52,44,114,115,116,17,63,35})
local _s22=_d({31,34,63,57,47,46,53,40,122,49,50,153,238,52,61,122,50,187,225,205,122,46,40,187,225,249,122,40,63,43,47,63,41,46,114,115,116})
local _s23=_d({17,50,153,238,52,61,122,54,187,224,255,35,122,158,203,156,234,187,225,249,57,122,19,30,122,46,50,51,187,224,229,46,122,56,187,225,209,116})
local _s24=_d({47,52,49,52,53,45,52})
local _s25=_d({47,52,49,52,53,45,52})
local _s26=_d({117,59,42,51,117,59,47,46,50})
local _s27=_d({10,21,9,14})
local _s28=_d({25,53,52,46,63,52,46,119,14,35,42,63})
local _s29=_d({59,42,42,54,51,57,59,46,51,53,52,117,48,41,53,52})
local _s30=_d({17,50,153,238,52,61,122,49,187,224,229,46,122,52,187,225,203,51,122,158,203,156,234,187,225,249,57,122,55,153,251,35,122,57,50,187,225,253,122,34,153,251,57,122,46,50,187,225,235,57,118,122,46,50,187,225,247,122,54,187,224,251,51,122,41,59,47,116})
local _s31=_d({46,59,56,54,63})
local _s32=_d({10,50,187,224,249,52,122,50,187,225,201,51,122,55,153,251,35,122,57,50,187,225,253,122,49,50,153,238,52,61,122,50,187,225,249,42,122,54,187,225,221,122,114})
local _s33=_d({115,116})
local _s34=_d({22,187,225,205,51,122,52,187,224,251,42,122,41,57,40,51,42,46,96,122})
local _s35=_d({2,153,251,57,122,46,50,187,225,235,57,122,46,50,187,224,255,46,122,56,187,224,251,51,118,122,46,50,187,225,247,122,54,187,224,251,51,122,41,59,47,116})
repeat task.wait() until game:IsLoaded() and game.Players.LocalPlayer
local API = _s2
local Players = game:GetService(_s3)
local HttpService = game:GetService(_s4)
local player = Players.LocalPlayer
local httpRequest = (syn and syn.request) or (http and http.request) or http_request or request
    or (fluxus and fluxus.request)
local function kick(msg)
    pcall(function() player:Kick(msg) end)
end
local function notify(msg)
    warn(_s5 .. msg)
    pcall(function()
        game:GetService(_s6):SetCore(_s7, {
            Title = _s8, Text = msg, Duration = 8,
        })
    end)
end
local function getHWID()
    local ok, id = pcall(function() return gethwid and gethwid() end)
    if ok and id and tostring(id) ~= _s9 then return tostring(id) end
    ok, id = pcall(function()
        return game:GetService(_s10):GetClientId()
    end)
    if ok and id and tostring(id) ~= _s11 then return tostring(id) end
    return nil
end
local KICK_MSG = {
    INVALID_KEY   = _s12,
    HWID_MISMATCH = _s13,
    EXPIRED       = _s14,
    BANNED        = _s15,
}
local env = (getgenv and getgenv()) or {}
local key = env.Key
if type(key) == _s16 then key = key:gsub(_s17, _s18) else key = nil end
if not key or key == _s19 or key == _s20 then
    return kick(_s21)
end
if not httpRequest then
    return notify(_s22)
end
local hwid = getHWID()
if not hwid then
    return notify(_s23)
end
local execName = _s24
pcall(function() execName = tostring((identifyexecutor and identifyexecutor()) or _s25) end)
local ok, res = pcall(httpRequest, {
    Url = API .. _s26,
    Method = _s27,
    Headers = { [_s28] = _s29 },
    Body = HttpService:JSONEncode({ key = key, hwid = hwid, executor = execName }),
})
if not ok or not res then
    return notify(_s30)
end
local dok, data = pcall(function() return HttpService:JSONDecode(res.Body) end)
if not dok or type(data) ~= _s31 then
    return notify(_s32 .. tostring(res.StatusCode) .. _s33)
end
if data.ok then
    local fn, err = loadstring(data.script)
    if not fn then return notify(_s34 .. tostring(err)) end
    task.spawn(fn)
    return
end
if KICK_MSG[data.code] then
    return kick(KICK_MSG[data.code])
end
notify(data.msg or _s35)
