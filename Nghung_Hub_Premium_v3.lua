--[[==============================================================--
   ███  N G H U N G   H U B   •   v3.0   •   PREMIUM EDITION
   ------------------------------------------------------------
   • Quest Engine 3.0 — 6 nguồn tín hiệu, chống vòng lặp NPC
   • Adaptive Combat — ping-aware, multi-method hit register
   • Auto Skill / Auto Haki / Auto Stats / Auto Equip
   • Portal Travel Sea 1-2-3, anti-rubberband tween
   • UI: glass dark, theme switcher, slider, HUD, toast
   ------------------------------------------------------------
   Tác giả: Nghung   •   Phím tắt: RightShift (ẩn/hiện)
--==============================================================--]]

if not game:IsLoaded() then game.Loaded:Wait() end

local Players           = game:GetService("Players")
local TweenService      = game:GetService("TweenService")
local RunService        = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualUser       = game:GetService("VirtualUser")
local CoreGui           = game:GetService("CoreGui")
local UserInputService  = game:GetService("UserInputService")
local Stats             = game:GetService("Stats")
local Lighting          = game:GetService("Lighting")

local player    = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local BUILD = "3.0.0"
local STARTED_AT = os.clock()

--==============================================================--
--                        CẤU HÌNH                             --
--==============================================================--
local DEFAULTS = {
    -- Farm
    AutoFarm         = false,
    AutoAcceptQuest  = true,
    AutoStats        = false,
    -- Combat
    FastAttack       = true,
    AutoSkill        = false,
    AutoHaki         = false,
    BringMob         = true,
    -- Stats
    StatPriority     = "Melee",
    StatPriority2    = "Defense",
    StatAmount       = 3,
    -- Movement
    TweenSpeed       = 260,
    FarmHeight       = 8,
    ReachRadius      = 70,
    BringDistance    = 260,
    -- Combat tuning
    AttackCooldown   = 0.08,
    SkillKeys        = { "Z", "X", "C", "V" },
    SkillDelay       = 1.2,
    HakiInterval     = 4,
    -- Engine
    ReAcceptDelay    = 18,
    QuestIdleTimeout = 90,
    -- UI
    ShowHud          = true,
    Notifications    = true,
    Theme            = "Ocean",
    Minimized        = false,
}

local Config = {}
for k, v in pairs(DEFAULTS) do
    if type(v) == "table" then
        local copy = {}
        for i, x in ipairs(v) do copy[i] = x end
        Config[k] = copy
    else
        Config[k] = v
    end
end

local CONFIG_FILE = "NghungHub_v3_config.json"

local function hasFs()
    return type(writefile) == "function" and type(readfile) == "function"
end

local function saveConfig()
    if not hasFs() then return false end
    local ok = pcall(function()
        local parts = {}
        for k, v in pairs(Config) do
            if type(v) == "boolean" then
                table.insert(parts, string.format('"%s":%s', k, tostring(v)))
            elseif type(v) == "number" then
                table.insert(parts, string.format('"%s":%s', k, tostring(v)))
            elseif type(v) == "string" then
                table.insert(parts, string.format('"%s":"%s"', k, v))
            elseif type(v) == "table" then
                local arr = {}
                for _, x in ipairs(v) do table.insert(arr, string.format('"%s"', tostring(x))) end
                table.insert(parts, string.format('"%s":[%s]', k, table.concat(arr, ",")))
            end
        end
        writefile(CONFIG_FILE, "{" .. table.concat(parts, ",") .. "}")
    end)
    return ok
end

local function loadConfig()
    if not hasFs() then return end
    local ok = pcall(function()
        local raw = readfile(CONFIG_FILE)
        if not raw or #raw < 2 then return end
        for k, v in string.gmatch(raw, '"([%w_]+)":(%b"")') do
            Config[k] = v:sub(2, -2)
        end
        for k, v in string.gmatch(raw, '"([%w_]+)":([%d%.%-]+)') do
            Config[k] = tonumber(v)
        end
        for k, v in string.gmatch(raw, '"([%w_]+)":(true)') do
            Config[k] = true
        end
        for k, v in string.gmatch(raw, '"([%w_]+)":(false)') do
            Config[k] = false
        end
    end)
    return ok
end

loadConfig()
getgenv().NghungConfig = Config

--==============================================================--
--                      HÀM TIỆN ÍCH                           --
--==============================================================--
local function getCurrentSea()
    local id = game.PlaceId
    if id == 2753915549 then return 1, "Sea 1" end
    if id == 4442272183 then return 2, "Sea 2" end
    if id == 7449423635 then return 3, "Sea 3" end
    return 1, "Sea 1"
end

local function getData()
    return player:FindFirstChild("Data")
end

local function getLevel()
    local d = getData()
    local v = d and d:FindFirstChild("Level")
    return v and tonumber(v.Value) or 1
end

local function getStatPoints()
    local d = getData()
    local v = d and d:FindFirstChild("Points")
    return v and tonumber(v.Value) or 0
end

local function getBeli()
    local d = getData()
    local v = d and (d:FindFirstChild("Beli") or d:FindFirstChild("Money"))
    return v and tonumber(v.Value) or 0
end

local function getCommF()
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    return remotes and remotes:FindFirstChild("CommF_") or nil
end

local function getNet()
    local modules = ReplicatedStorage:FindFirstChild("Modules")
    return modules and modules:FindFirstChild("Net") or nil
end

local function getRoot()
    local char = player.Character
    return char and char:FindFirstChild("HumanoidRootPart") or nil
end

local function getHumanoid()
    local char = player.Character
    return char and char:FindFirstChildOfClass("Humanoid") or nil
end

local function isAt(pos, radius)
    local root = getRoot()
    if not root or not pos then return false end
    return (root.Position - pos).Magnitude <= (radius or 15)
end

local function fmtNum(n)
    n = tonumber(n) or 0
    if n >= 1e9 then return string.format("%.1fB", n / 1e9) end
    if n >= 1e6 then return string.format("%.1fM", n / 1e6) end
    if n >= 1e3 then return string.format("%.1fK", n / 1e3) end
    return tostring(math.floor(n))
end

local function prettyQuest(name)
    if not name then return nil end
    local s = name:gsub("(%a)Quest", "%1 Quest"):gsub("Quest(%d)", "Quest %1")
    s = s:gsub("Exp(%d)", "Exp %1")
    return s
end

local function timeAgo(t)
    if not t or t <= 0 then return "--" end
    local d = math.max(0, os.clock() - t)
    if d < 60 then return string.format("%ds", math.floor(d)) end
    if d < 3600 then return string.format("%dm%02ds", math.floor(d / 60), math.floor(d % 60)) end
    return string.format("%dh%02dm", math.floor(d / 3600), math.floor((d % 3600) / 60))
end

--========================  ANTI AFK  ==========================--
player.Idled:Connect(function()
    pcall(function()
        VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
        task.wait(0.2)
        VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
    end)
end)

--==============================================================--
--                    QUEST ENGINE 3.0                         --
--==============================================================--
local Quest = {
    name = nil, index = nil, data = nil,
    status = "NONE",            -- NONE | ACTIVE | DONE | UNKNOWN | SAFE
    cur = nil, req = nil, kills = 0,
    acceptedAt = 0, verifiedAt = 0, lastSignalAt = 0, lastEnemyAt = 0,
    levelAtAccept = 0, lastAcceptTry = 0,
    acceptHistory = {},         -- timestamps
    safeUntil = 0,
    source = "-", note = "Chưa có dữ liệu",
    uiText = nil, uiVisible = false,
    sawPartial = false,
    awaitingAccept = false, awaitSince = 0,
}

local ENEMY_STOPWORDS = {
    "hp", "máu", "mau", "energy", "năng lượng", "beli", "money", "robux", "gem",
    "exp", "xp", "fps", "ping", "dmg", "damage", "mastery", "cooldown", "bounty",
    "fruit", "tokens", "fragments", "level", "lvl",
}

local function lower(s) return string.lower(tostring(s or "")) end

local function anyContains(text, list)
    for _, k in ipairs(list or {}) do
        if string.find(text, k, 1, true) then return true end
    end
    return false
end

local uiCache = { at = 0, key = nil, value = nil, deepAt = 0 }

-- Đọc khung nhiệm vụ: trả { visible, text, req, cur, matched }
local function readQuestUi(q)
    local now = os.clock()
    local key = q and q.QuestName or "-"
    if uiCache.key == key and (now - uiCache.at) < 0.25 then
        return uiCache.value
    end

    local frame = nil
    local main = playerGui:FindFirstChild("Main")
    if main then
        local f = main:FindFirstChild("Quest")
        if f and f:IsA("GuiObject") then frame = f end
    end
    if not frame then
        for _, obj in ipairs(playerGui:GetChildren()) do
            if obj:IsA("GuiObject") then
                local n = lower(obj.Name)
                if string.find(n, "quest", 1, true) or string.find(n, "nhiem", 1, true) then
                    frame = obj
                    break
                end
            end
        end
    end

    local visible = frame and frame.Visible or false
    local texts = {}

    local function harvest(root)
        if not root then return end
        for _, obj in ipairs(root:GetDescendants()) do
            if obj:IsA("TextLabel") and obj.Visible and obj.TextTransparency < 1 then
                local t = obj.Text
                if typeof(t) == "string" and #t >= 3 then
                    table.insert(texts, t)
                end
            end
        end
    end

    if frame and visible then
        harvest(frame)
    elseif not frame and (now - uiCache.deepAt) > 2.5 then
        uiCache.deepAt = now
        for _, obj in ipairs(playerGui:GetChildren()) do
            if obj:IsA("GuiObject") and obj.Visible then
                local n = lower(obj.Name)
                if string.find(n, "main") or string.find(n, "hud") or string.find(n, "quest") then
                    harvest(obj)
                end
            end
        end
    end

    local result = { visible = visible, text = nil, req = nil, cur = nil, matched = false }

    local patterns = (q and q.Enemies) or {}
    for _, txt in ipairs(texts) do
        local l = lower(txt)
        if not anyContains(l, ENEMY_STOPWORDS) then
            local matched = false
            for _, pat in ipairs(patterns) do
                if string.find(l, lower(pat), 1, true) then matched = true break end
            end
            local hasKillWord = string.find(l, "defeat", 1, true)
                or string.find(l, "kill", 1, true)
                or string.find(l, "đánh bại", 1, true)
                or string.find(l, "hạ gục", 1, true)
                or string.find(l, "tiêu diệt", 1, true)
            if matched or (hasKillWord and #patterns > 0) then
                result.text = txt
                result.matched = true
                local c, r = string.match(txt, "(%d+)%s*/%s*(%d+)")
                if c then
                    result.cur, result.req = tonumber(c), tonumber(r)
                else
                    local n = string.match(txt, "(%d+)")
                    if n then result.req = tonumber(n) end
                end
                break
            end
        end
    end

    uiCache.at, uiCache.key, uiCache.value = now, key, result
    return result
end

local function resetQuest(q)
    Quest.name = q and q.QuestName or nil
    Quest.index = q and q.QuestIndex or nil
    Quest.data = q
    Quest.status = "NONE"
    Quest.cur, Quest.req = nil, nil
    Quest.kills = 0
    Quest.acceptedAt, Quest.verifiedAt, Quest.lastSignalAt, Quest.lastEnemyAt = 0, 0, 0, 0
    Quest.levelAtAccept = getLevel()
    Quest.acceptHistory = {}
    Quest.safeUntil = 0
    Quest.source, Quest.note = "-", "Chưa nhận nhiệm vụ"
    Quest.uiText, Quest.uiVisible = nil, false
    Quest.sawPartial = false
    Quest.awaitingAccept = false
    Quest.awaitSince = 0
end

local function setStatus(status, source, note)
    Quest.status = status
    Quest.source = source or Quest.source
    Quest.note = note or Quest.note
    Quest.lastSignalAt = os.clock()
end

local function guardAllowsAccept()
    local now = os.clock()
    if now < Quest.safeUntil then return false, "safe" end
    local recent = {}
    for _, t in ipairs(Quest.acceptHistory) do
        if (now - t) < 150 then table.insert(recent, t) end
    end
    Quest.acceptHistory = recent
    if #recent >= 4 then
        Quest.safeUntil = now + 75
        setStatus("SAFE", "GUARD", "Phát hiện lặp NPC — tạm khoá 75s để farm tiếp")
        return false, "guard"
    end
    if Quest.acceptedAt > 0 and Quest.status ~= "DONE" and (now - Quest.acceptedAt) < Config.ReAcceptDelay then
        return false, "cooldown"
    end
    return true, "ok"
end

-- Cập nhật trạng thái; trả về status
local function updateQuestState(q)
    local now = os.clock()
    local level = getLevel()

    if Quest.name ~= q.QuestName or Quest.index ~= q.QuestIndex then
        resetQuest(q)
    end

    -- (0) Đang chờ nhận NV mới -> bỏ qua tín hiệu GUI cũ (tránh "DONE ma")
    if Quest.awaitingAccept and (now - Quest.awaitSince) > 25 then
        Quest.awaitingAccept = false
    end

    -- (1) GUI nhiệm vụ
    local ui = readQuestUi(q)
    Quest.uiVisible = ui.visible
    if ui.matched and not Quest.awaitingAccept then
        Quest.uiText = ui.text
        if ui.req and ui.req > 0 then
            Quest.req = ui.req
            if ui.cur then
                Quest.cur = ui.cur
                if ui.cur < ui.req then Quest.sawPartial = true end
            end
        end
        if Quest.status ~= "DONE" then
            local grace = (now - Quest.acceptedAt) > 4 or Quest.acceptedAt == 0
            local doneByUi = ui.cur and ui.req and ui.cur >= ui.req and Quest.sawPartial and grace
            if doneByUi then
                setStatus("DONE", "GUI", string.format("Khung NV báo đủ %d/%d", ui.cur, ui.req))
            else
                if Quest.status ~= "ACTIVE" then
                    setStatus("ACTIVE", "GUI", "Khung NV xác nhận đang làm")
                else
                    Quest.lastSignalAt = now
                end
                if Quest.verifiedAt == 0 then Quest.verifiedAt = now end
            end
        end
    end

    -- (2) Lên cấp => nhận thưởng nhiệm vụ
    if Quest.status == "ACTIVE" and level > Quest.levelAtAccept then
        setStatus("DONE", "LEVEL", string.format("Lên cấp %d → %d", Quest.levelAtAccept, level))
    end

    -- (3) Đếm quái
    if Quest.status == "ACTIVE" and Quest.req and Quest.req > 0 and Quest.kills >= Quest.req then
        setStatus("DONE", "KILL", string.format("Đã hạ %d/%d quái", Quest.kills, Quest.req))
    end

    -- (4) Timeout thông minh
    if Quest.status == "ACTIVE" and (now - Quest.lastSignalAt) > Config.QuestIdleTimeout then
        if Quest.kills > 0 then
            setStatus("DONE", "TIMEOUT",
                string.format("Im lặng %ds, đã hạ %d quái", Config.QuestIdleTimeout, Quest.kills))
        else
            setStatus("UNKNOWN", "IDLE", "Chưa có tín hiệu, vẫn farm tiếp")
        end
    end

    -- (5) UNKNOWN kéo dài -> giữ ACTIVE (sticky)
    if Quest.status == "UNKNOWN" and (now - Quest.lastSignalAt) > (Config.QuestIdleTimeout + 30) then
        setStatus("ACTIVE", "STICKY", "Giữ trạng thái đang làm (chống loop NPC)")
    end

    -- (6) Không tìm thấy quái trong thời gian dài -> thử nhận lại
    if Quest.status == "ACTIVE" and Quest.kills == 0 and Quest.acceptedAt > 0 then
        local idleEnemy = Quest.lastEnemyAt > 0 and (now - Quest.lastEnemyAt) or 999
        if (now - Quest.acceptedAt) > 180 and idleEnemy > 25 then
            setStatus("NONE", "NO-MOB", "Không thấy quái — thử nhận lại NV")
        end
    end

    -- (7) Hết safe mode
    if Quest.status == "SAFE" and now >= Quest.safeUntil then
        setStatus("ACTIVE", "GUARD", "Hết thời gian khoá, farm tiếp")
    end

    return Quest.status
end

local function tryAcceptQuest(q)
    local now = os.clock()
    if (now - Quest.lastAcceptTry) < 2.5 then return false end
    Quest.lastAcceptTry = now

    local commF = getCommF()
    if not commF then
        setStatus("UNKNOWN", "REMOTE", "Không tìm thấy CommF_")
        return false
    end

    table.insert(Quest.acceptHistory, now)

    local ok, res = pcall(function()
        return commF:InvokeServer("StartQuest", q.QuestName, q.QuestIndex)
    end)

    Quest.acceptedAt = now
    Quest.lastSignalAt = now
    Quest.levelAtAccept = getLevel()
    Quest.kills = 0
    Quest.cur, Quest.req = nil, nil
    Quest.lastEnemyAt = 0
    Quest.sawPartial = false
    Quest.verifiedAt = 0
    Quest.awaitingAccept = false
    uiCache.key = nil

    if ok and res ~= false and res ~= nil then
        setStatus("ACTIVE", "SERVER", "Server xác nhận nhận NV")
    elseif ok then
        setStatus("ACTIVE", "LOCAL", "Đã gửi StartQuest (server không phản hồi rõ)")
    else
        setStatus("ACTIVE", "LOCAL", "StartQuest lỗi — vẫn farm tiếp")
    end
    return true
end

-- Ghi nhận hạ quái (hook Humanoid.Died)
local function registerKill(mob)
    if not Quest.data or Quest.status ~= "ACTIVE" then return end
    if not mob then return end
    local n = lower(mob.Name)
    local hum = mob:FindFirstChildOfClass("Humanoid")
    if hum and typeof(hum.DisplayName) == "string" then
        n = n .. " " .. lower(hum.DisplayName)
    end
    for _, pat in ipairs(Quest.data.Enemies or {}) do
        if string.find(n, lower(pat), 1, true) then
            Quest.kills = Quest.kills + 1
            Quest.lastSignalAt = os.clock()
            return
        end
    end
end
local function getQuestData(level, seaNum)
    if seaNum == 1 then
        if level < 10 then
            return { QuestName = "BanditQuest1", QuestIndex = 1,
                     Enemies = { "Bandit", "Băng Cướp" },
                     NPCPos = Vector3.new(1059, 16, 1544), MobPos = Vector3.new(1145, 17, 1630) }
        elseif level < 15 then
            return { QuestName = "JungleQuest", QuestIndex = 1,
                     Enemies = { "Monkey", "Khỉ" },
                     NPCPos = Vector3.new(-1598, 37, 153), MobPos = Vector3.new(-1490, 40, 40) }
        elseif level < 30 then
            return { QuestName = "JungleQuest", QuestIndex = 2,
                     Enemies = { "Gorilla", "Khỉ Đột" },
                     NPCPos = Vector3.new(-1598, 37, 153), MobPos = Vector3.new(-1237, 6, -486) }
        elseif level < 40 then
            return { QuestName = "BuggyQuest1", QuestIndex = 1,
                     Enemies = { "Pirate", "Hải Tặc" },
                     NPCPos = Vector3.new(-1141, 4, 3831), MobPos = Vector3.new(-1202, 4, 3915) }
        elseif level < 60 then
            return { QuestName = "BuggyQuest1", QuestIndex = 2,
                     Enemies = { "Brute", "Tên Hung Bạo", "Kẻ Hung Bạo" },
                     NPCPos = Vector3.new(-1141, 4, 3831), MobPos = Vector3.new(-1145, 14, 4350) }
        elseif level < 75 then
            return { QuestName = "DesertQuest", QuestIndex = 1,
                     Enemies = { "Desert Bandit", "Cướp Sa Mạc" },
                     NPCPos = Vector3.new(894, 6, 4392), MobPos = Vector3.new(932, 7, 4484) }
        elseif level < 90 then
            return { QuestName = "DesertQuest", QuestIndex = 2,
                     Enemies = { "Desert Officer", "Sĩ Quan Sa Mạc" },
                     NPCPos = Vector3.new(894, 6, 4392), MobPos = Vector3.new(1572, 10, 4373) }
        elseif level < 100 then
            return { QuestName = "SnowQuest", QuestIndex = 1,
                     Enemies = { "Snow Bandit", "Cướp Tuyết" },
                     NPCPos = Vector3.new(1389, 87, -1298), MobPos = Vector3.new(1354, 87, -1447) }
        elseif level < 120 then
            return { QuestName = "SnowQuest", QuestIndex = 2,
                     Enemies = { "Snowman", "Người Tuyết" },
                     NPCPos = Vector3.new(1389, 87, -1298), MobPos = Vector3.new(1201, 145, -1442) }
        elseif level < 150 then
            return { QuestName = "MarineQuest2", QuestIndex = 1,
                     Enemies = { "Chief Petty Officer", "Hạ Sĩ Quan" },
                     NPCPos = Vector3.new(-5039, 29, 4324), MobPos = Vector3.new(-4881, 23, 4273) }
        elseif level < 175 then
            return { QuestName = "SkyQuest", QuestIndex = 1,
                     Enemies = { "Sky Bandit", "Cướp Bầu Trời" },
                     NPCPos = Vector3.new(-4839, 718, -2619), MobPos = Vector3.new(-4953, 296, -2899) }
        elseif level < 190 then
            return { QuestName = "SkyQuest", QuestIndex = 2,
                     Enemies = { "Dark Master", "Bậc Thầy Bóng Tối" },
                     NPCPos = Vector3.new(-4839, 718, -2619), MobPos = Vector3.new(-5259, 391, -2229) }
        elseif level < 210 then
            return { QuestName = "PrisonerQuest", QuestIndex = 1,
                     Enemies = { "Prisoner", "Tù Nhân" },
                     NPCPos = Vector3.new(5308, 2, 475), MobPos = Vector3.new(5098, 2, 474) }
        elseif level < 250 then
            return { QuestName = "PrisonerQuest", QuestIndex = 2,
                     Enemies = { "Dangerous Prisoner", "Tù Nhân Nguy Hiểm" },
                     NPCPos = Vector3.new(5308, 2, 475), MobPos = Vector3.new(5654, 15, 866) }
        elseif level < 275 then
            return { QuestName = "ColosseumQuest", QuestIndex = 1,
                     Enemies = { "Toga Warrior", "Chiến Binh Toga" },
                     NPCPos = Vector3.new(-1580, 7, -2986), MobPos = Vector3.new(-1820, 51, -2740) }
        elseif level < 300 then
            return { QuestName = "ColosseumQuest", QuestIndex = 2,
                     Enemies = { "Gladiator", "Đấu Sĩ" },
                     NPCPos = Vector3.new(-1580, 7, -2986), MobPos = Vector3.new(-1292, 56, -3339) }
        elseif level < 325 then
            return { QuestName = "MagmaQuest", QuestIndex = 1,
                     Enemies = { "Military Soldier", "Binh Lính Quân Đội" },
                     NPCPos = Vector3.new(-5313, 12, 8515), MobPos = Vector3.new(-5411, 11, 8454) }
        elseif level < 375 then
            return { QuestName = "MagmaQuest", QuestIndex = 2,
                     Enemies = { "Military Spy", "Điệp Viên Quân Đội" },
                     NPCPos = Vector3.new(-5313, 12, 8515), MobPos = Vector3.new(-5802, 86, 8828) }
        elseif level < 400 then
            return { QuestName = "FishmanQuest", QuestIndex = 1,
                     Enemies = { "Fishman Warrior", "Chiến Binh Người Cá" },
                     NPCPos = Vector3.new(61122, 18, 1569), MobPos = Vector3.new(60878, 18, 1543) }
        elseif level < 450 then
            return { QuestName = "FishmanQuest", QuestIndex = 2,
                     Enemies = { "Fishman Commando", "Đặc Công Người Cá" },
                     NPCPos = Vector3.new(61122, 18, 1569), MobPos = Vector3.new(61922, 18, 1493) }
        elseif level < 475 then
            return { QuestName = "SkyExp1Quest", QuestIndex = 1,
                     Enemies = { "God's Guard", "Cận Vệ Của Chúa" },
                     NPCPos = Vector3.new(-4721, 843, -1949), MobPos = Vector3.new(-4710, 845, -1927) }
        elseif level < 525 then
            return { QuestName = "SkyExp1Quest", QuestIndex = 2,
                     Enemies = { "Shanda" },
                     NPCPos = Vector3.new(-7859, 5544, -381), MobPos = Vector3.new(-7678, 5566, -497) }
        elseif level < 550 then
            return { QuestName = "SkyExp2Quest", QuestIndex = 1,
                     Enemies = { "Royal Squad", "Đội Hoàng Gia" },
                     NPCPos = Vector3.new(-7906, 5635, -1411), MobPos = Vector3.new(-7624, 5637, -1465) }
        elseif level < 625 then
            return { QuestName = "SkyExp2Quest", QuestIndex = 2,
                     Enemies = { "Royal Soldier", "Lính Hoàng Gia" },
                     NPCPos = Vector3.new(-7906, 5635, -1411), MobPos = Vector3.new(-7836, 5645, -1790) }
        elseif level < 650 then
            return { QuestName = "FountainQuest", QuestIndex = 1,
                     Enemies = { "Galley Pirate", "Hải Tặc Galley" },
                     NPCPos = Vector3.new(5259, 37, 4050), MobPos = Vector3.new(5551, 78, 3930) }
        else
            return { QuestName = "FountainQuest", QuestIndex = 2,
                     Enemies = { "Galley Captain", "Thuyền Trưởng Galley" },
                     NPCPos = Vector3.new(5259, 37, 4050), MobPos = Vector3.new(5677, 92, 4966) }
        end
    elseif seaNum == 2 then
        if level < 725 then
            return { QuestName = "Area1Quest", QuestIndex = 1,
                     Enemies = { "Raider", "Kẻ Cướp Bóc" },
                     NPCPos = Vector3.new(-427, 73, 1836), MobPos = Vector3.new(-746, 39, 2390) }
        elseif level < 775 then
            return { QuestName = "Area1Quest", QuestIndex = 2,
                     Enemies = { "Mercenary", "Lính Đánh Thuê" },
                     NPCPos = Vector3.new(-427, 73, 1836), MobPos = Vector3.new(-972, 73, 1419) }
        elseif level < 800 then
            return { QuestName = "Area2Quest", QuestIndex = 1,
                     Enemies = { "Swan Pirate", "Hải Tặc Swan" },
                     NPCPos = Vector3.new(632, 73, 918), MobPos = Vector3.new(878, 122, 1235) }
        elseif level < 875 then
            return { QuestName = "Area2Quest", QuestIndex = 2,
                     Enemies = { "Factory Staff", "Nhân Viên Nhà Máy" },
                     NPCPos = Vector3.new(632, 73, 918), MobPos = Vector3.new(295, 73, -56) }
        elseif level < 900 then
            return { QuestName = "MarineQuest3", QuestIndex = 1,
                     Enemies = { "Marine Lieutenant", "Trung Úy Hải Quân" },
                     NPCPos = Vector3.new(-2442, 73, -3219), MobPos = Vector3.new(-2821, 73, -3039) }
        elseif level < 950 then
            return { QuestName = "MarineQuest3", QuestIndex = 2,
                     Enemies = { "Marine Captain", "Thuyền Trưởng Hải Quân" },
                     NPCPos = Vector3.new(-2442, 73, -3219), MobPos = Vector3.new(-1861, 73, -3254) }
        elseif level < 975 then
            return { QuestName = "ZombieQuest", QuestIndex = 1,
                     Enemies = { "Zombie" },
                     NPCPos = Vector3.new(-5497, 47, -795), MobPos = Vector3.new(-5657, 78, -928) }
        elseif level < 1000 then
            return { QuestName = "ZombieQuest", QuestIndex = 2,
                     Enemies = { "Vampire", "Ma Cà Rồng" },
                     NPCPos = Vector3.new(-5497, 47, -795), MobPos = Vector3.new(-6037, 32, -1340) }
        elseif level < 1050 then
            return { QuestName = "SnowMountainQuest", QuestIndex = 1,
                     Enemies = { "Snow Trooper", "Lính Tuyết" },
                     NPCPos = Vector3.new(609, 401, -5372), MobPos = Vector3.new(549, 427, -5563) }
        elseif level < 1100 then
            return { QuestName = "SnowMountainQuest", QuestIndex = 2,
                     Enemies = { "Winter Warrior", "Chiến Binh Mùa Đông" },
                     NPCPos = Vector3.new(609, 401, -5372), MobPos = Vector3.new(1142, 475, -5180) }
        elseif level < 1125 then
            return { QuestName = "IceSideQuest", QuestIndex = 1,
                     Enemies = { "Lab Subordinate", "Thuộc Hạ Phòng Thí Nghiệm" },
                     NPCPos = Vector3.new(-6064, 15, -4902), MobPos = Vector3.new(-5707, 15, -4513) }
        elseif level < 1175 then
            return { QuestName = "IceSideQuest", QuestIndex = 2,
                     Enemies = { "Horned Warrior", "Chiến Binh Có Sừng" },
                     NPCPos = Vector3.new(-6064, 15, -4902), MobPos = Vector3.new(-6341, 15, -5723) }
        elseif level < 1200 then
            return { QuestName = "FireSideQuest", QuestIndex = 1,
                     Enemies = { "Magma Ninja", "Ninja Dung Nham" },
                     NPCPos = Vector3.new(-5428, 15, -5299), MobPos = Vector3.new(-5449, 76, -5808) }
        elseif level < 1250 then
            return { QuestName = "FireSideQuest", QuestIndex = 2,
                     Enemies = { "Lava Pirate", "Hải Tặc Dung Nham" },
                     NPCPos = Vector3.new(-5428, 15, -5299), MobPos = Vector3.new(-5213, 49, -4701) }
        elseif level < 1275 then
            return { QuestName = "ShipQuest1", QuestIndex = 1,
                     Enemies = { "Ship Deckhand", "Thủy Thủ Tàu" },
                     NPCPos = Vector3.new(1037, 125, 32911), MobPos = Vector3.new(1212, 150, 33059) }
        elseif level < 1300 then
            return { QuestName = "ShipQuest1", QuestIndex = 2,
                     Enemies = { "Ship Engineer", "Kỹ Sư Tàu" },
                     NPCPos = Vector3.new(1037, 125, 32911), MobPos = Vector3.new(919, 43, 32777) }
        elseif level < 1325 then
            return { QuestName = "ShipQuest2", QuestIndex = 1,
                     Enemies = { "Ship Steward", "Quản Gia Tàu" },
                     NPCPos = Vector3.new(968, 125, 33244), MobPos = Vector3.new(919, 129, 33436) }
        elseif level < 1350 then
            return { QuestName = "ShipQuest2", QuestIndex = 2,
                     Enemies = { "Ship Officer", "Sĩ Quan Tàu" },
                     NPCPos = Vector3.new(968, 125, 33244), MobPos = Vector3.new(1036, 181, 33315) }
        elseif level < 1375 then
            return { QuestName = "FrostQuest", QuestIndex = 1,
                     Enemies = { "Arctic Warrior", "Chiến Binh Bắc Cực" },
                     NPCPos = Vector3.new(5667, 26, -6486), MobPos = Vector3.new(5966, 77, -6179) }
        elseif level < 1425 then
            return { QuestName = "FrostQuest", QuestIndex = 2,
                     Enemies = { "Snow Lurker", "Kẻ Rình Rập Tuyết" },
                     NPCPos = Vector3.new(5667, 26, -6486), MobPos = Vector3.new(5407, 69, -6880) }
        elseif level < 1450 then
            return { QuestName = "ForgottenQuest", QuestIndex = 1,
                     Enemies = { "Sea Soldier", "Lính Biển" },
                     NPCPos = Vector3.new(-3054, 235, -10142), MobPos = Vector3.new(-3028, 64, -9775) }
        else
            return { QuestName = "ForgottenQuest", QuestIndex = 2,
                     Enemies = { "Water Fighter", "Võ Sĩ Nước" },
                     NPCPos = Vector3.new(-3054, 235, -10142), MobPos = Vector3.new(-3352, 285, -10534) }
        end
    elseif seaNum == 3 then
        if level < 1525 then
            return { QuestName = "PiratePortQuest", QuestIndex = 1,
                     Enemies = { "Pirate Millionaire" },
                     NPCPos = Vector3.new(-290, 44, 5580), MobPos = Vector3.new(-245, 47, 5584) }
        elseif level < 1575 then
            return { QuestName = "PiratePortQuest", QuestIndex = 2,
                     Enemies = { "Pistol Billionaire" },
                     NPCPos = Vector3.new(-290, 44, 5580), MobPos = Vector3.new(-187, 86, 6013) }
        elseif level < 1600 then
            return { QuestName = "AmazonQuest", QuestIndex = 1,
                     Enemies = { "Dragon Crew Warrior" },
                     NPCPos = Vector3.new(5832, 51, -1101), MobPos = Vector3.new(6141, 51, -1340) }
        elseif level < 1625 then
            return { QuestName = "AmazonQuest", QuestIndex = 2,
                     Enemies = { "Dragon Crew Archer" },
                     NPCPos = Vector3.new(5832, 51, -1101), MobPos = Vector3.new(6616, 441, 449) }
        elseif level < 1650 then
            return { QuestName = "AmazonQuest2", QuestIndex = 1,
                     Enemies = { "Female Islander" },
                     NPCPos = Vector3.new(5446, 601, 749), MobPos = Vector3.new(4685, 735, 815) }
        elseif level < 1700 then
            return { QuestName = "AmazonQuest2", QuestIndex = 2,
                     Enemies = { "Giant Islander" },
                     NPCPos = Vector3.new(5446, 601, 749), MobPos = Vector3.new(4729, 590, -36) }
        elseif level < 1725 then
            return { QuestName = "MarineTreeIsland", QuestIndex = 1,
                     Enemies = { "Marine Commodore" },
                     NPCPos = Vector3.new(2180, 28, -6740), MobPos = Vector3.new(2286, 73, -7158) }
        elseif level < 1775 then
            return { QuestName = "MarineTreeIsland", QuestIndex = 2,
                     Enemies = { "Marine Rear Admiral" },
                     NPCPos = Vector3.new(2180, 28, -6740), MobPos = Vector3.new(3656, 160, -7001) }
        elseif level < 1800 then
            return { QuestName = "DeepForestIsland3", QuestIndex = 1,
                     Enemies = { "Fishman Raider" },
                     NPCPos = Vector3.new(-10581, 330, -8761), MobPos = Vector3.new(-10407, 331, -8368) }
        elseif level < 1825 then
            return { QuestName = "DeepForestIsland3", QuestIndex = 2,
                     Enemies = { "Fishman Captain" },
                     NPCPos = Vector3.new(-10581, 330, -8761), MobPos = Vector3.new(-10994, 352, -9002) }
        elseif level < 1850 then
            return { QuestName = "DeepForestIsland", QuestIndex = 1,
                     Enemies = { "Forest Pirate" },
                     NPCPos = Vector3.new(-13234, 331, -7625), MobPos = Vector3.new(-13274, 332, -7769) }
        elseif level < 1900 then
            return { QuestName = "DeepForestIsland", QuestIndex = 2,
                     Enemies = { "Mythological Pirate" },
                     NPCPos = Vector3.new(-13234, 331, -7625), MobPos = Vector3.new(-13680, 501, -6991) }
        elseif level < 1925 then
            return { QuestName = "DeepForestIsland2", QuestIndex = 1,
                     Enemies = { "Jungle Pirate" },
                     NPCPos = Vector3.new(-12680, 388, -9902), MobPos = Vector3.new(-12256, 331, -10485) }
        elseif level < 1975 then
            return { QuestName = "DeepForestIsland2", QuestIndex = 2,
                     Enemies = { "Musketeer Pirate" },
                     NPCPos = Vector3.new(-12680, 388, -9902), MobPos = Vector3.new(-13457, 391, -9859) }
        elseif level < 2000 then
            return { QuestName = "HauntedQuest1", QuestIndex = 1,
                     Enemies = { "Reborn Skeleton" },
                     NPCPos = Vector3.new(-9479, 141, 5566), MobPos = Vector3.new(-8763, 165, 6159) }
        elseif level < 2025 then
            return { QuestName = "HauntedQuest1", QuestIndex = 2,
                     Enemies = { "Living Zombie" },
                     NPCPos = Vector3.new(-9479, 141, 5566), MobPos = Vector3.new(-10144, 138, 5838) }
        elseif level < 2050 then
            return { QuestName = "HauntedQuest2", QuestIndex = 1,
                     Enemies = { "Demonic Soul" },
                     NPCPos = Vector3.new(-9516, 172, 6078), MobPos = Vector3.new(-9505, 172, 6158) }
        elseif level < 2075 then
            return { QuestName = "HauntedQuest2", QuestIndex = 2,
                     Enemies = { "Posessed Mummy" },
                     NPCPos = Vector3.new(-9516, 172, 6078), MobPos = Vector3.new(-9582, 6, 6205) }
        elseif level < 2100 then
            return { QuestName = "NutsIslandQuest", QuestIndex = 1,
                     Enemies = { "Peanut Scout" },
                     NPCPos = Vector3.new(-2104, 38, -10194), MobPos = Vector3.new(-2143, 47, -10029) }
        elseif level < 2125 then
            return { QuestName = "NutsIslandQuest", QuestIndex = 2,
                     Enemies = { "Peanut President" },
                     NPCPos = Vector3.new(-2104, 38, -10194), MobPos = Vector3.new(-1859, 38, -10422) }
        elseif level < 2150 then
            return { QuestName = "IceCreamIslandQuest", QuestIndex = 1,
                     Enemies = { "Ice Cream Chef" },
                     NPCPos = Vector3.new(-820, 65, -10965), MobPos = Vector3.new(-872, 65, -10919) }
        elseif level < 2200 then
            return { QuestName = "IceCreamIslandQuest", QuestIndex = 2,
                     Enemies = { "Ice Cream Commander" },
                     NPCPos = Vector3.new(-820, 65, -10965), MobPos = Vector3.new(-558, 112, -11290) }
        elseif level < 2225 then
            return { QuestName = "CakeQuest1", QuestIndex = 1,
                     Enemies = { "Cookie Crafter" },
                     NPCPos = Vector3.new(-2021, 37, -12028), MobPos = Vector3.new(-2374, 37, -12125) }
        elseif level < 2250 then
            return { QuestName = "CakeQuest1", QuestIndex = 2,
                     Enemies = { "Cake Guard" },
                     NPCPos = Vector3.new(-2021, 37, -12028), MobPos = Vector3.new(-1598, 43, -12244) }
        elseif level < 2275 then
            return { QuestName = "CakeQuest2", QuestIndex = 1,
                     Enemies = { "Baking Staff" },
                     NPCPos = Vector3.new(-1927, 37, -12842), MobPos = Vector3.new(-1887, 77, -12998) }
        elseif level < 2300 then
            return { QuestName = "CakeQuest2", QuestIndex = 2,
                     Enemies = { "Head Baker" },
                     NPCPos = Vector3.new(-1927, 37, -12842), MobPos = Vector3.new(-2216, 82, -12869) }
        elseif level < 2325 then
            return { QuestName = "ChocQuest1", QuestIndex = 1,
                     Enemies = { "Cocoa Warrior" },
                     NPCPos = Vector3.new(233, 29, -12201), MobPos = Vector3.new(-21, 80, -12352) }
        elseif level < 2350 then
            return { QuestName = "ChocQuest1", QuestIndex = 2,
                     Enemies = { "Chocolate Bar Battler" },
                     NPCPos = Vector3.new(233, 29, -12201), MobPos = Vector3.new(582, 77, -12463) }
        elseif level < 2375 then
            return { QuestName = "ChocQuest2", QuestIndex = 1,
                     Enemies = { "Sweet Thief" },
                     NPCPos = Vector3.new(150, 30, -12774), MobPos = Vector3.new(165, 76, -12600) }
        elseif level < 2400 then
            return { QuestName = "ChocQuest2", QuestIndex = 2,
                     Enemies = { "Candy Rebel" },
                     NPCPos = Vector3.new(150, 30, -12774), MobPos = Vector3.new(134, 77, -12876) }
        elseif level < 2425 then
            return { QuestName = "CandyQuest1", QuestIndex = 1,
                     Enemies = { "Candy Pirate" },
                     NPCPos = Vector3.new(-1150, 20, -14446), MobPos = Vector3.new(-1310, 20, -14500) }
        elseif level < 2450 then
            return { QuestName = "CandyQuest1", QuestIndex = 2,
                     Enemies = { "Snow Demon" },
                     NPCPos = Vector3.new(-1150, 20, -14446), MobPos = Vector3.new(-880, 20, -14500) }
        elseif level < 2475 then
            return { QuestName = "TikiQuest1", QuestIndex = 1,
                     Enemies = { "Isle Outlaw" },
                     NPCPos = Vector3.new(-16547, 55, -173), MobPos = Vector3.new(-16442, 116, -264) }
        elseif level < 2500 then
            return { QuestName = "TikiQuest1", QuestIndex = 2,
                     Enemies = { "Island Boy" },
                     NPCPos = Vector3.new(-16547, 55, -173), MobPos = Vector3.new(-16901, 84, -192) }
        elseif level < 2525 then
            return { QuestName = "TikiQuest2", QuestIndex = 1,
                     Enemies = { "Sun-kissed Warrior" },
                     NPCPos = Vector3.new(-16539, 55, 1051), MobPos = Vector3.new(-16349, 86, 1004) }
        else
            return { QuestName = "TikiQuest2", QuestIndex = 2,
                     Enemies = { "Isle Champion" },
                     NPCPos = Vector3.new(-16539, 55, 1051), MobPos = Vector3.new(-16634, 85, 1106) }
        end
    end
    return nil
end
--==============================================================--
--              DI CHUYỂN • PORTAL • CHỐNG RUBBERBAND          --
--==============================================================--
local tween, tweenGoal, lastPortalTry = nil, nil, 0

local function stopTween()
    tweenGoal = nil
    if tween then
        pcall(function() tween:Cancel() end)
        tween = nil
    end
end

local function freeze()
    stopTween()
    local root = getRoot()
    if root then
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
    end
end

-- Bảng cổng dịch chuyển giữa các vùng
local PORTALS = {
    [1] = {
        { name = "Sky",     from = Vector3.new(-4607, 872, -1667), to = Vector3.new(-7894, 5547, -380), r = 16 },
        { name = "SkyBack", from = Vector3.new(-7894, 5547, -380), to = Vector3.new(-4607, 874, -1667), r = 16 },
        { name = "Fishman", from = Vector3.new(3864, 5, -1926),    to = Vector3.new(61163, 11, 1819),  r = 18 },
        { name = "FishBack",from = Vector3.new(61163, 11, 1819),   to = Vector3.new(3864, 6, -1926),   r = 18 },
    },
    [2] = {
        { name = "Under",   from = Vector3.new(-6508, 89, -132),   to = Vector3.new(923, 126, 32852),  r = 16 },
        { name = "UnderBack", from = Vector3.new(923, 126, 32852), to = Vector3.new(-6508, 89, -132),  r = 16 },
    },
    [3] = {},
}

local function regionOf(pos, sea)
    if sea == 1 then
        if pos.Y > 3000 then return "sky" end
        if pos.X > 40000 then return "fishman" end
        return "main"
    elseif sea == 2 then
        if pos.Z > 20000 then return "under" end
        return "main"
    end
    return "main"
end

local function findPortal(sea, fromRegion, toRegion)
    local map = {
        ["main>sky"] = "Sky", ["sky>main"] = "SkyBack",
        ["main>fishman"] = "Fishman", ["fishman>main"] = "FishBack",
        ["main>under"] = "Under", ["under>main"] = "UnderBack",
    }
    local want = map[fromRegion .. ">" .. toRegion]
    if not want then return nil end
    for _, p in ipairs(PORTALS[sea] or {}) do
        if p.name == want then return p end
    end
    return nil
end

local function travel(targetPos, sea)
    local root = getRoot()
    if not root or not targetPos then return end

    local myRegion = regionOf(root.Position, sea)
    local targetRegion = regionOf(targetPos, sea)
    local now = os.clock()

    if myRegion ~= targetRegion then
        local portal = findPortal(sea, myRegion, targetRegion)
        if portal then
            if (root.Position - portal.from).Magnitude > portal.r then
                targetPos = portal.from
            else
                freeze()
                if (now - lastPortalTry) > 1.2 then
                    lastPortalTry = now
                    local commF = getCommF()
                    if commF then
                        pcall(function() commF:InvokeServer("requestEntrance", portal.to) end)
                    end
                end
                return
            end
        end
    elseif sea == 3 then
        local hydra = Vector3.new(5749, 611, -276)
        local nearHydraTarget = (targetPos - hydra).Magnitude < 2200
        local nearHydraMe = (root.Position - hydra).Magnitude < 2200
        if nearHydraTarget and not nearHydraMe and (root.Position - targetPos).Magnitude > 3000 then
            if (now - lastPortalTry) > 2 then
                lastPortalTry = now
                local commF = getCommF()
                if commF then
                    pcall(function() commF:InvokeServer("requestEntrance", hydra) end)
                end
            end
            return
        end
    end

    local dist = (root.Position - targetPos).Magnitude
    if dist < 4.5 then
        stopTween()
        root.CFrame = CFrame.new(targetPos)
        root.AssemblyLinearVelocity = Vector3.zero
        return
    end

    if tween and tweenGoal and (tweenGoal - targetPos).Magnitude < 4.5 then return end

    stopTween()
    tweenGoal = targetPos
    local speed = math.max(Config.TweenSpeed, 120)
    local duration = math.clamp(dist / speed, 0.05, 14)
    tween = TweenService:Create(root, TweenInfo.new(duration, Enum.EasingStyle.Linear), { CFrame = CFrame.new(targetPos) })
    tween.Completed:Connect(function()
        if tweenGoal == targetPos then
            tween, tweenGoal = nil, nil
        end
    end)
    tween:Play()
end

local function teleportTo(pos)
    local root = getRoot()
    if not root or not pos then return end
    stopTween()
    root.CFrame = CFrame.new(pos)
    root.AssemblyLinearVelocity = Vector3.zero
end

-- Giữ nhân vật không rơi + không bị rubberband kéo lại
task.spawn(function()
    while task.wait(0.5) do
        if Config.AutoFarm then
            local char = player.Character
            if char then
                for _, part in ipairs(char:GetDescendants()) do
                    if part:IsA("BasePart") and part.CanCollide then
                        part.CanCollide = false
                    end
                end
            end
        end
    end
end)

RunService.Stepped:Connect(function()
    if Config.AutoFarm then
        local root = getRoot()
        if root then root.AssemblyLinearVelocity = Vector3.zero end
    end
end)

--==============================================================--
--                    NHẬN DIỆN QUÁI                           --
--==============================================================--
local function isAlive(mob)
    if not mob or not mob.Parent then return false end
    local hum = mob:FindFirstChildOfClass("Humanoid")
    local root = mob:FindFirstChild("HumanoidRootPart")
    if not hum or not root then return false end
    if hum.Health <= 0 then return false end
    local st = hum:GetState()
    if st == Enum.HumanoidStateType.Dead then return false end
    if not mob:IsDescendantOf(workspace) then return false end
    if mob.Parent == nil then return false end
    return true
end

local function nameMatches(mob, patterns)
    local n = lower(mob.Name)
    local hum = mob:FindFirstChildOfClass("Humanoid")
    local d = (hum and typeof(hum.DisplayName) == "string") and lower(hum.DisplayName) or ""
    for _, pat in ipairs(patterns or {}) do
        local p = lower(pat)
        if string.find(n, p, 1, true) or (d ~= "" and string.find(d, p, 1, true)) then
            return true
        end
    end
    return false
end

local hooked = {}
local function hookDeath(mob)
    if hooked[mob] then return end
    local hum = mob:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    hooked[mob] = true
    hum.Died:Connect(function()
        hooked[mob] = nil
        registerKill(mob)
    end)
end

local function findEnemies(patterns, anchor)
    local folder = workspace:FindFirstChild("Enemies")
    local root = getRoot()
    if not folder or not root then return nil, {} end

    local list, closest, bestDist = {}, nil, math.huge
    local ref = anchor or root.Position

    for _, mob in ipairs(folder:GetChildren()) do
        if isAlive(mob) and nameMatches(mob, patterns) then
            local mr = mob:FindFirstChild("HumanoidRootPart")
            if mr and (mr.Position - ref).Magnitude <= 900 then
                table.insert(list, mob)
                hookDeath(mob)
                local d = (root.Position - mr.Position).Magnitude
                if d < bestDist then bestDist, closest = d, mob end
            end
        end
    end

    if #list == 0 then
        for _, mob in ipairs(folder:GetChildren()) do
            if isAlive(mob) and nameMatches(mob, patterns) then
                local mr = mob:FindFirstChild("HumanoidRootPart")
                if mr then
                    table.insert(list, mob)
                    hookDeath(mob)
                    local d = (root.Position - mr.Position).Magnitude
                    if d < bestDist then bestDist, closest = d, mob end
                end
            end
        end
    end

    return closest, list
end

local function bringMobs(list, center)
    if not Config.BringMob then return end
    local root = getRoot()
    if not root then return end
    local fixedCenter = center or root.Position

    pcall(function()
        if sethiddenproperty then sethiddenproperty(player, "SimulationRadius", math.huge) end
    end)
    pcall(function()
        if setfflag then sethiddenproperty(player, "MaxSimulationRadius", math.huge) end
    end)

    for _, mob in ipairs(list or {}) do
        if isAlive(mob) then
            local mr = mob:FindFirstChild("HumanoidRootPart")
            if mr then
                local d = (mr.Position - fixedCenter).Magnitude
                if d > 3 and d <= Config.BringDistance then
                    pcall(function()
                        mr.CFrame = CFrame.new(fixedCenter.X, fixedCenter.Y, fixedCenter.Z)
                        mr.AssemblyLinearVelocity = Vector3.zero
                        mr.CanCollide = false
                    end)
                end
            end
        end
    end
end

--==============================================================--
--                        CHIẾN ĐẤU                            --
--==============================================================--
local function equipWeapon(preferred)
    local char = player.Character
    local backpack = player:FindFirstChild("Backpack")
    if not char or not backpack then return nil end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return nil end

    local equipped = char:FindFirstChildOfClass("Tool")
    if equipped then return equipped end

    local tool = backpack:FindFirstChild(preferred)
    if not tool then
        for _, item in ipairs(backpack:GetChildren()) do
            if item:IsA("Tool") then
                local n = lower(item.Name)
                if item.ToolTip == "Melee" or string.find(n, "combat") or string.find(n, "fighting") or string.find(n, "sword") then
                    tool = item
                    break
                end
            end
        end
    end
    if not tool then tool = backpack:FindFirstChildOfClass("Tool") end

    if tool then
        pcall(function() hum:EquipTool(tool) end)
        return tool
    end
    return nil
end

local pingValue = 0
task.spawn(function()
    while task.wait(2) do
        pcall(function()
            local item = Stats.Network.ServerStatsItem["Data Ping"]
            if item then pingValue = item:GetValue() end
        end)
    end
end)

local function attack(mobs, primary)
    local char = player.Character
    local root = getRoot()
    if not char or not root then return end

    local tool = equipWeapon(Config.WeaponType)
    if tool then pcall(function() tool:Activate() end) end

    pcall(function()
        local cam = workspace.CurrentCamera
        local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
        VirtualUser:CaptureController()
        VirtualUser:ClickButton1(Vector2.new(vp.X * 0.5, vp.Y * 0.5), cam.CFrame)
    end)

    if not Config.FastAttack then return end

    pcall(function()
        local net = getNet()
        if not net then return end
        local regAttack = net:FindFirstChild("RE/RegisterAttack")
        local regHit = net:FindFirstChild("RE/RegisterHit")
        if regAttack then regAttack:FireServer(0) end
        if regHit then
            local hits = {}
            if primary and isAlive(primary) then
                local pr = primary:FindFirstChild("HumanoidRootPart")
                if pr and (pr.Position - root.Position).Magnitude <= Config.ReachRadius then
                    table.insert(hits, { primary, pr })
                end
            end
            for _, mob in ipairs(mobs or {}) do
                if mob ~= primary and isAlive(mob) then
                    local mr = mob:FindFirstChild("HumanoidRootPart")
                    if mr and (mr.Position - root.Position).Magnitude <= Config.ReachRadius then
                        table.insert(hits, { mob, mr })
                    end
                end
            end
            if #hits > 0 then regHit:FireServer(hits[1][2], hits) end
        end
    end)
end

local lastSkill = 0
local skillIndex = 0
local function useSkills()
    if not Config.AutoSkill then return end
    local now = os.clock()
    if (now - lastSkill) < Config.SkillDelay then return end
    lastSkill = now
    skillIndex = (skillIndex % #Config.SkillKeys) + 1
    local key = Config.SkillKeys[skillIndex]
    pcall(function()
        local vim = game:GetService("VirtualInputManager")
        vim:SendKeyEvent(true, Enum.KeyCode[key], false, game)
        task.wait(0.05)
        vim:SendKeyEvent(false, Enum.KeyCode[key], false, game)
    end)
end

local lastHaki = 0
local function useHaki()
    if not Config.AutoHaki then return end
    local now = os.clock()
    if (now - lastHaki) < Config.HakiInterval then return end
    lastHaki = now
    local commF = getCommF()
    if not commF then return end
    pcall(function() commF:InvokeServer("Buso") end)
    pcall(function() commF:InvokeServer("Ken") end)
end
--==============================================================--
--                  GIAO DIỆN PREMIUM  •  v3.0                  --
--==============================================================--
local UI = {}

UI.VERSION      = BUILD
UI.LOGO_ASSET   = ""            -- đặt "rbxassetid://..." nếu bạn upload logo PNG
UI.Themed       = {}
UI.Grads        = {}
UI.Refs         = {}
UI.Pages        = {}
UI.TabButtons   = {}
UI.Toasts       = {}
UI.CurrentTab   = "Farm"
UI.Closed       = false
UI.Theme        = Config.Theme or "Ocean"
UI.PageOrder    = { "Farm", "Combat", "Stats", "Quest", "Info" }
UI.PageTitles   = { Farm = "Tự động Farm", Combat = "Chiến đấu", Stats = "Chỉ số", Quest = "Nhiệm vụ", Info = "Thông tin" }
UI.PageIcons    = { Farm = "F", Combat = "C", Stats = "S", Quest = "Q", Info = "I" }

UI.THEMES = {
    Ocean = {
        label = "Ocean",
        bg = Color3.fromRGB(9, 11, 17), bg2 = Color3.fromRGB(13, 16, 24),
        panel = Color3.fromRGB(18, 22, 32), panel2 = Color3.fromRGB(25, 30, 43),
        stroke = Color3.fromRGB(45, 53, 76),
        accent = Color3.fromRGB(56, 132, 255), accent2 = Color3.fromRGB(130, 96, 255),
        text = Color3.fromRGB(236, 241, 252), sub = Color3.fromRGB(134, 145, 172),
        green = Color3.fromRGB(52, 211, 153), yellow = Color3.fromRGB(250, 204, 21),
        red = Color3.fromRGB(248, 113, 113),
    },
    Midnight = {
        label = "Midnight",
        bg = Color3.fromRGB(8, 9, 14), bg2 = Color3.fromRGB(12, 13, 20),
        panel = Color3.fromRGB(17, 19, 28), panel2 = Color3.fromRGB(23, 26, 38),
        stroke = Color3.fromRGB(40, 44, 62),
        accent = Color3.fromRGB(129, 140, 248), accent2 = Color3.fromRGB(56, 189, 248),
        text = Color3.fromRGB(232, 235, 248), sub = Color3.fromRGB(126, 132, 158),
        green = Color3.fromRGB(74, 222, 128), yellow = Color3.fromRGB(253, 224, 71),
        red = Color3.fromRGB(251, 113, 133),
    },
    Crimson = {
        label = "Crimson",
        bg = Color3.fromRGB(14, 9, 11), bg2 = Color3.fromRGB(20, 12, 15),
        panel = Color3.fromRGB(27, 16, 20), panel2 = Color3.fromRGB(36, 21, 26),
        stroke = Color3.fromRGB(72, 38, 46),
        accent = Color3.fromRGB(244, 63, 94), accent2 = Color3.fromRGB(251, 146, 60),
        text = Color3.fromRGB(253, 240, 242), sub = Color3.fromRGB(176, 130, 140),
        green = Color3.fromRGB(52, 211, 153), yellow = Color3.fromRGB(250, 204, 21),
        red = Color3.fromRGB(255, 99, 99),
    },
    Emerald = {
        label = "Emerald",
        bg = Color3.fromRGB(8, 13, 11), bg2 = Color3.fromRGB(11, 18, 15),
        panel = Color3.fromRGB(15, 25, 21), panel2 = Color3.fromRGB(21, 33, 28),
        stroke = Color3.fromRGB(38, 66, 55),
        accent = Color3.fromRGB(16, 185, 129), accent2 = Color3.fromRGB(132, 204, 22),
        text = Color3.fromRGB(232, 250, 243), sub = Color3.fromRGB(122, 156, 143),
        green = Color3.fromRGB(52, 211, 153), yellow = Color3.fromRGB(250, 204, 21),
        red = Color3.fromRGB(248, 113, 113),
    },
    Amethyst = {
        label = "Amethyst",
        bg = Color3.fromRGB(11, 9, 16), bg2 = Color3.fromRGB(15, 12, 22),
        panel = Color3.fromRGB(22, 17, 32), panel2 = Color3.fromRGB(30, 23, 43),
        stroke = Color3.fromRGB(58, 44, 80),
        accent = Color3.fromRGB(168, 85, 247), accent2 = Color3.fromRGB(236, 72, 153),
        text = Color3.fromRGB(244, 238, 253), sub = Color3.fromRGB(150, 133, 176),
        green = Color3.fromRGB(52, 211, 153), yellow = Color3.fromRGB(250, 204, 21),
        red = Color3.fromRGB(248, 113, 113),
    },
    Sunset = {
        label = "Sunset",
        bg = Color3.fromRGB(14, 11, 10), bg2 = Color3.fromRGB(20, 15, 13),
        panel = Color3.fromRGB(28, 20, 17), panel2 = Color3.fromRGB(37, 26, 22),
        stroke = Color3.fromRGB(74, 50, 40),
        accent = Color3.fromRGB(249, 115, 22), accent2 = Color3.fromRGB(236, 72, 153),
        text = Color3.fromRGB(255, 244, 236), sub = Color3.fromRGB(178, 146, 128),
        green = Color3.fromRGB(52, 211, 153), yellow = Color3.fromRGB(250, 204, 21),
        red = Color3.fromRGB(248, 113, 113),
    },
}

function UI.C()
    return UI.THEMES[UI.Theme] or UI.THEMES.Ocean
end

--========================  TIỆN ÍCH DỰNG UI  ==================--
function UI.mk(class, props, parent)
    local o = Instance.new(class)
    for k, v in pairs(props or {}) do
        if k ~= "Parent" then
            pcall(function() o[k] = v end)
        end
    end
    if parent then o.Parent = parent end
    return o
end

function UI.corner(obj, r)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, r or 8)
    c.Parent = obj
    return c
end

function UI.stroke(obj, color, thickness, transparency)
    local s = Instance.new("UIStroke")
    s.Color = color or UI.C().stroke
    s.Thickness = thickness or 1
    s.Transparency = transparency or 0
    pcall(function() s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border end)
    s.Parent = obj
    return s
end

function UI.grad(obj, c1, c2, rot)
    local g = Instance.new("UIGradient")
    g.Color = ColorSequence.new(c1, c2)
    g.Rotation = rot or 90
    g.Parent = obj
    return g
end

function UI.theme(obj, prop, role)
    table.insert(UI.Themed, { obj = obj, prop = prop, role = role })
    return obj
end

function UI.themeGrad(g, role1, role2, rot)
    table.insert(UI.Grads, { g = g, a = role1, b = role2, rot = rot })
    return g
end

function UI.applyTheme(name)
    if not UI.THEMES[name] then name = "Ocean" end
    UI.Theme = name
    Config.Theme = name
    local c = UI.C()
    for _, item in ipairs(UI.Themed) do
        pcall(function() item.obj[item.prop] = c[item.role] end)
    end
    for _, item in ipairs(UI.Grads) do
        pcall(function()
            item.g.Color = ColorSequence.new(c[item.a], c[item.b])
            if item.rot then item.g.Rotation = item.rot end
        end)
    end
    if UI.Refs.ThemeChip then
        pcall(function() UI.Refs.ThemeChip.Text = c.label end)
    end
    saveConfig()
end

function UI.text(parent, props)
    local t = UI.mk("TextLabel", props, parent)
    pcall(function() t.BorderSizePixel = 0 end)
    return t
end

--========================  KÉO THẢ  ===========================--
function UI.draggable(handle, target)
    local dragging, startPos, startInput = false, nil, nil
    handle.InputBegan:Connect(function(input)
        local t = input.UserInputType
        if t == Enum.UserInputType.MouseButton1 or t == Enum.UserInputType.Touch then
            dragging = true
            startPos = target.Position
            startInput = input.Position
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if not dragging then return end
        local t = input.UserInputType
        if t == Enum.UserInputType.MouseMovement or t == Enum.UserInputType.Touch then
            local dx = input.Position.X - startInput.X
            local dy = input.Position.Y - startInput.Y
            target.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + dx,
                startPos.Y.Scale, startPos.Y.Offset + dy
            )
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        local t = input.UserInputType
        if t == Enum.UserInputType.MouseButton1 or t == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

--========================  AVATAR / LOGO  =====================--
function UI.logo(parent, size)
    local holder = UI.mk("Frame", {
        Size = UDim2.fromOffset(size, size),
        BackgroundColor3 = UI.C().accent,
        BorderSizePixel = 0,
        ClipsDescendants = true,
    }, parent)
    UI.corner(holder, math.floor(size * 0.28))
    local g = UI.grad(holder, UI.C().accent, UI.C().accent2, 135)
    UI.themeGrad(g, "accent", "accent2", 135)

    local gloss = UI.mk("Frame", {
        Size = UDim2.new(1, 0, 0.5, 0),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = 0.86,
        BorderSizePixel = 0,
    }, holder)
    UI.corner(gloss, math.floor(size * 0.28))

    if UI.LOGO_ASSET ~= "" then
        local img = UI.mk("ImageLabel", {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Image = UI.LOGO_ASSET,
            ScaleType = Enum.ScaleType.Fit,
        }, holder)
        UI.Refs.LogoImage = img
    else
        local n = UI.text(holder, {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Text = "N",
            TextColor3 = Color3.fromRGB(255, 255, 255),
            Font = Enum.Font.GothamBlack,
            TextScaled = true,
        })
        local pad = Instance.new("UIPadding")
        pad.PaddingLeft = UDim.new(0.22, 0)
        pad.PaddingRight = UDim.new(0.22, 0)
        pad.PaddingTop = UDim.new(0.14, 0)
        pad.PaddingBottom = UDim.new(0.14, 0)
        pad.Parent = n
        local sh = Instance.new("UIStroke")
        sh.Color = Color3.fromRGB(0, 0, 0)
        sh.Thickness = 1
        sh.Transparency = 0.75
        sh.Parent = n
    end

    local rim = Instance.new("UIStroke")
    rim.Color = Color3.fromRGB(255, 255, 255)
    rim.Thickness = 1
    rim.Transparency = 0.72
    rim.Parent = holder
    return holder
end

function UI.setLogoAsset(id)
    UI.LOGO_ASSET = id or ""
    if UI.Refs.LogoImage then
        pcall(function() UI.Refs.LogoImage.Image = UI.LOGO_ASSET end)
    end
end

--========================  THÀNH PHẦN  ========================--
function UI.card(parent, height, order)
    local f = UI.mk("Frame", {
        Size = UDim2.new(1, 0, 0, height or 44),
        BackgroundColor3 = UI.C().panel2,
        BackgroundTransparency = 0.12,
        BorderSizePixel = 0,
        LayoutOrder = order or 0,
    }, parent)
    UI.corner(f, 10)
    UI.theme(f, "BackgroundColor3", "panel2")
    UI.stroke(f, UI.C().stroke, 1, 0.5)
    return f
end

function UI.section(parent, title, subtitle, order)
    local h = subtitle and 38 or 26
    local f = UI.mk("Frame", {
        Size = UDim2.new(1, 0, 0, h),
        BackgroundTransparency = 1,
        LayoutOrder = order or 0,
    }, parent)

    local dot = UI.mk("Frame", {
        Size = UDim2.fromOffset(3, 12),
        Position = UDim2.new(0, 2, 0, subtitle and 6 or 7),
        BackgroundColor3 = UI.C().accent,
        BorderSizePixel = 0,
    }, f)
    UI.corner(dot, 2)
    UI.theme(dot, "BackgroundColor3", "accent")

    local t = UI.text(f, {
        Size = UDim2.new(1, -14, 0, 16),
        Position = UDim2.new(0, 12, 0, subtitle and 3 or 5),
        BackgroundTransparency = 1,
        Text = string.upper(title or ""),
        TextColor3 = UI.C().text,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
    })
    UI.theme(t, "TextColor3", "text")

    if subtitle then
        local s = UI.text(f, {
            Size = UDim2.new(1, -14, 0, 14),
            Position = UDim2.new(0, 12, 0, 19),
            BackgroundTransparency = 1,
            Text = subtitle,
            TextColor3 = UI.C().sub,
            Font = Enum.Font.Gotham,
            TextSize = 10,
            TextXAlignment = Enum.TextXAlignment.Left,
        })
        UI.theme(s, "TextColor3", "sub")
    end
    return f
end

function UI.toggle(parent, opts)
    opts = opts or {}
    local row = UI.card(parent, 46, opts.order)
    local state = opts.value and true or false

    local bar = UI.mk("Frame", {
        Size = UDim2.new(0, 3, 0, 18),
        Position = UDim2.new(0, 0, 0.5, -9),
        BackgroundColor3 = UI.C().accent,
        BorderSizePixel = 0,
    }, row)
    UI.corner(bar, 2)
    UI.theme(bar, "BackgroundColor3", "accent")

    local label = UI.text(row, {
        Size = UDim2.new(1, -110, 0, 16),
        Position = UDim2.new(0, 14, 0, opts.desc and 8 or 15),
        BackgroundTransparency = 1,
        Text = opts.text or "Toggle",
        TextColor3 = UI.C().text,
        Font = Enum.Font.GothamMedium,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    })
    UI.theme(label, "TextColor3", "text")

    if opts.desc then
        local d = UI.text(row, {
            Size = UDim2.new(1, -110, 0, 14),
            Position = UDim2.new(0, 14, 0, 24),
            BackgroundTransparency = 1,
            Text = opts.desc,
            TextColor3 = UI.C().sub,
            Font = Enum.Font.Gotham,
            TextSize = 10,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
        })
        UI.theme(d, "TextColor3", "sub")
    end

    local pill = UI.mk("Frame", {
        Size = UDim2.fromOffset(44, 23),
        Position = UDim2.new(1, -58, 0.5, -11.5),
        BackgroundColor3 = UI.C().panel,
        BorderSizePixel = 0,
    }, row)
    UI.corner(pill, 12)
    UI.theme(pill, "BackgroundColor3", "panel")
    local pstroke = UI.stroke(pill, UI.C().stroke, 1, 0.35)

    local knob = UI.mk("Frame", {
        Size = UDim2.fromOffset(17, 17),
        Position = UDim2.fromOffset(3, 3),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
    }, pill)
    UI.corner(knob, 9)

    local function render(animate)
        local c = UI.C()
        local target = state and UDim2.fromOffset(24, 3) or UDim2.fromOffset(3, 3)
        local bg = state and c.accent or c.panel
        local knobCol = state and Color3.fromRGB(255, 255, 255) or c.sub
        if animate then
            pcall(function()
                TweenService:Create(knob, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Position = target, BackgroundColor3 = knobCol,
                }):Play()
                TweenService:Create(pill, TweenInfo.new(0.18), { BackgroundColor3 = bg }):Play()
            end)
        else
            knob.Position = target
            knob.BackgroundColor3 = knobCol
            pill.BackgroundColor3 = bg
        end
        pcall(function() pstroke.Transparency = state and 1 or 0.35 end)
    end

    local function set(v, animate)
        state = v and true or false
        render(animate)
        if opts.callback then pcall(opts.callback, state) end
    end

    local click = UI.mk("TextButton", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Text = "",
    }, row)
    click.MouseButton1Click:Connect(function() set(not state, true) end)

    render(false)
    return { set = function(v) set(v, false) end, get = function() return state end }
end

function UI.slider(parent, opts)
    opts = opts or {}
    local minV = opts.min or 0
    local maxV = opts.max or 100
    local value = math.clamp(opts.value or minV, minV, maxV)
    local step = opts.step or 1
    local fmt = opts.format or function(v) return tostring(math.floor(v)) end

    local row = UI.card(parent, 56, opts.order)

    local label = UI.text(row, {
        Size = UDim2.new(0.7, -14, 0, 16),
        Position = UDim2.new(0, 14, 0, 9),
        BackgroundTransparency = 1,
        Text = opts.text or "Slider",
        TextColor3 = UI.C().text,
        Font = Enum.Font.GothamMedium,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
    })
    UI.theme(label, "TextColor3", "text")

    local valLbl = UI.text(row, {
        Size = UDim2.new(0.3, -14, 0, 16),
        Position = UDim2.new(0.7, 0, 0, 9),
        BackgroundTransparency = 1,
        Text = fmt(value),
        TextColor3 = UI.C().accent,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Right,
    })
    UI.theme(valLbl, "TextColor3", "accent")

    local track = UI.mk("Frame", {
        Size = UDim2.new(1, -28, 0, 6),
        Position = UDim2.new(0, 14, 0, 36),
        BackgroundColor3 = UI.C().panel,
        BorderSizePixel = 0,
    }, row)
    UI.corner(track, 3)
    UI.theme(track, "BackgroundColor3", "panel")

    local fill = UI.mk("Frame", {
        Size = UDim2.new(0, 0, 1, 0),
        BackgroundColor3 = UI.C().accent,
        BorderSizePixel = 0,
    }, track)
    UI.corner(fill, 3)
    local fg = UI.grad(fill, UI.C().accent, UI.C().accent2, 0)
    UI.themeGrad(fg, "accent", "accent2", 0)

    local knob = UI.mk("Frame", {
        Size = UDim2.fromOffset(12, 12),
        Position = UDim2.new(0, -6, 0.5, -6),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
    }, fill)
    UI.corner(knob, 6)
    UI.stroke(knob, UI.C().accent, 2, 0)

    local function ratioOf(v) return (v - minV) / math.max(1e-6, (maxV - minV)) end

    local function render()
        local r = math.clamp(ratioOf(value), 0, 1)
        fill.Size = UDim2.new(r, 0, 1, 0)
        valLbl.Text = fmt(value)
    end

    local function setFromX(x)
        local absX, absW = 0, 1
        pcall(function()
            absX = track.AbsolutePosition.X
            absW = math.max(1, track.AbsoluteSize.X)
        end)
        local r = math.clamp((x - absX) / absW, 0, 1)
        local raw = minV + r * (maxV - minV)
        if step and step > 0 then raw = math.floor(raw / step + 0.5) * step end
        value = math.clamp(raw, minV, maxV)
        render()
        if opts.callback then pcall(opts.callback, value) end
    end

    local dragging = false
    track.InputBegan:Connect(function(input)
        local t = input.UserInputType
        if t == Enum.UserInputType.MouseButton1 or t == Enum.UserInputType.Touch then
            dragging = true
            setFromX(input.Position.X)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if not dragging then return end
        local t = input.UserInputType
        if t == Enum.UserInputType.MouseMovement or t == Enum.UserInputType.Touch then
            setFromX(input.Position.X)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        local t = input.UserInputType
        if t == Enum.UserInputType.MouseButton1 or t == Enum.UserInputType.Touch then
            dragging = false
            saveConfig()
        end
    end)

    render()
    return {
        get = function() return value end,
        set = function(v)
            value = math.clamp(v, minV, maxV)
            render()
        end,
    }
end

function UI.stepper(parent, opts)
    opts = opts or {}
    local minV, maxV = opts.min or 0, opts.max or 100
    local value = math.clamp(opts.value or minV, minV, maxV)
    local step = opts.step or 1
    local row = UI.card(parent, 46, opts.order)

    local label = UI.text(row, {
        Size = UDim2.new(1, -130, 0, 16),
        Position = UDim2.new(0, 14, 0.5, -8),
        BackgroundTransparency = 1,
        Text = opts.text or "Stepper",
        TextColor3 = UI.C().text,
        Font = Enum.Font.GothamMedium,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    })
    UI.theme(label, "TextColor3", "text")

    local box = UI.mk("Frame", {
        Size = UDim2.fromOffset(112, 26),
        Position = UDim2.new(1, -126, 0.5, -13),
        BackgroundColor3 = UI.C().panel,
        BorderSizePixel = 0,
    }, row)
    UI.corner(box, 8)
    UI.theme(box, "BackgroundColor3", "panel")

    local function mkBtn(txt, x)
        local b = UI.mk("TextButton", {
            Size = UDim2.fromOffset(26, 26),
            Position = UDim2.new(0, x, 0, 0),
            BackgroundTransparency = 1,
            Text = txt,
            TextColor3 = UI.C().sub,
            Font = Enum.Font.GothamBold,
            TextSize = 15,
        }, box)
        UI.theme(b, "TextColor3", "sub")
        return b
    end

    local minus = mkBtn("-", 0)
    local plus = mkBtn("+", 86)

    local valLbl = UI.text(box, {
        Size = UDim2.fromOffset(60, 26),
        Position = UDim2.fromOffset(26, 0),
        BackgroundTransparency = 1,
        Text = tostring(value),
        TextColor3 = UI.C().text,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
    })
    UI.theme(valLbl, "TextColor3", "text")

    local function set(v)
        value = math.clamp(v, minV, maxV)
        valLbl.Text = (opts.format and opts.format(value)) or tostring(value)
        if opts.callback then pcall(opts.callback, value) end
    end

    minus.MouseButton1Click:Connect(function() set(value - step) end)
    plus.MouseButton1Click:Connect(function() set(value + step) end)

    set(value)
    return { get = function() return value end, set = set }
end

function UI.cycle(parent, opts)
    opts = opts or {}
    local list = opts.options or {}
    local idx = 1
    for i, v in ipairs(list) do
        if v == opts.value then idx = i break end
    end

    local row = UI.card(parent, 46, opts.order)
    local label = UI.text(row, {
        Size = UDim2.new(1, -140, 0, 16),
        Position = UDim2.new(0, 14, 0.5, -8),
        BackgroundTransparency = 1,
        Text = opts.text or "Cycle",
        TextColor3 = UI.C().text,
        Font = Enum.Font.GothamMedium,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    })
    UI.theme(label, "TextColor3", "text")

    local chip = UI.mk("TextButton", {
        Size = UDim2.fromOffset(120, 26),
        Position = UDim2.new(1, -134, 0.5, -13),
        BackgroundColor3 = UI.C().panel,
        Text = list[idx] or "-",
        TextColor3 = UI.C().accent,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        AutoButtonColor = false,
    }, row)
    UI.corner(chip, 8)
    UI.theme(chip, "BackgroundColor3", "panel")
    UI.theme(chip, "TextColor3", "accent")
    UI.stroke(chip, UI.C().stroke, 1, 0.4)

    local function setChip(text)
        chip.Text = text
    end

    chip.MouseButton1Click:Connect(function()
        if #list == 0 then return end
        idx = (idx % #list) + 1
        setChip(list[idx])
        if opts.callback then pcall(opts.callback, list[idx]) end
    end)

    return {
        get = function() return list[idx] end,
        set = function(v)
            for i, x in ipairs(list) do
                if x == v then idx = i setChip(x) return end
            end
        end,
    }
end

function UI.button(parent, opts)
    opts = opts or {}
    local primary = opts.primary ~= false
    local b = UI.mk("TextButton", {
        Size = UDim2.new(1, 0, 0, opts.height or 40),
        BackgroundColor3 = primary and UI.C().accent or UI.C().panel2,
        Text = opts.text or "Button",
        TextColor3 = primary and Color3.fromRGB(255, 255, 255) or UI.C().text,
        Font = Enum.Font.GothamBold,
        TextSize = opts.textSize or 12,
        AutoButtonColor = false,
        BorderSizePixel = 0,
        LayoutOrder = opts.order or 0,
    }, parent)
    UI.corner(b, 10)
    if primary then
        local g = UI.grad(b, UI.C().accent, UI.C().accent2, 0)
        UI.themeGrad(g, "accent", "accent2", 0)
        if opts.trackFill then UI.Refs.FarmBtnFill = g end
    else
        UI.theme(b, "BackgroundColor3", "panel2")
        UI.theme(b, "TextColor3", "text")
        UI.stroke(b, UI.C().stroke, 1, 0.4)
    end

    local hover = UI.mk("Frame", {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    }, b)
    UI.corner(hover, 10)

    b.MouseEnter:Connect(function() pcall(function() hover.BackgroundTransparency = 0.92 end) end)
    b.MouseLeave:Connect(function() pcall(function() hover.BackgroundTransparency = 1 end) end)
    b.MouseButton1Click:Connect(function()
        if opts.callback then pcall(opts.callback) end
    end)
    return b
end

--========================  THẺ NHIỆM VỤ  ======================--
function UI.questCard(parent, order)
    local card = UI.mk("Frame", {
        Size = UDim2.new(1, 0, 0, 158),
        BackgroundColor3 = UI.C().panel2,
        BackgroundTransparency = 0.08,
        BorderSizePixel = 0,
        LayoutOrder = order or 0,
    }, parent)
    UI.corner(card, 12)
    UI.theme(card, "BackgroundColor3", "panel2")
    UI.stroke(card, UI.C().stroke, 1, 0.4)

    local accentBar = UI.mk("Frame", {
        Size = UDim2.new(1, 0, 0, 3),
        BackgroundColor3 = UI.C().accent,
        BorderSizePixel = 0,
    }, card)
    UI.corner(accentBar, 2)
    local abg = UI.grad(accentBar, UI.C().accent, UI.C().accent2, 0)
    UI.themeGrad(abg, "accent", "accent2", 0)
    UI.Refs.QuestAccent = accentBar

    local title = UI.text(card, {
        Size = UDim2.new(1, -120, 0, 18),
        Position = UDim2.new(0, 16, 0, 14),
        BackgroundTransparency = 1,
        Text = "Chưa có nhiệm vụ",
        TextColor3 = UI.C().text,
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    })
    UI.theme(title, "TextColor3", "text")
    UI.Refs.QuestTitle = title

    local status = UI.text(card, {
        Size = UDim2.fromOffset(104, 22),
        Position = UDim2.new(1, -120, 0, 12),
        BackgroundColor3 = UI.C().panel,
        Text = "CHƯA RÕ",
        TextColor3 = UI.C().sub,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
    })
    UI.corner(status, 6)
    UI.Refs.QuestStatus = status

    local prog = UI.text(card, {
        Size = UDim2.new(1, -32, 0, 14),
        Position = UDim2.new(0, 16, 0, 40),
        BackgroundTransparency = 1,
        Text = "Tiến độ: --",
        TextColor3 = UI.C().sub,
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
    })
    UI.theme(prog, "TextColor3", "sub")
    UI.Refs.QuestProgress = prog

    local track = UI.mk("Frame", {
        Size = UDim2.new(1, -32, 0, 8),
        Position = UDim2.new(0, 16, 0, 60),
        BackgroundColor3 = UI.C().panel,
        BorderSizePixel = 0,
    }, card)
    UI.corner(track, 4)
    UI.theme(track, "BackgroundColor3", "panel")

    local fill = UI.mk("Frame", {
        Size = UDim2.new(0, 0, 1, 0),
        BackgroundColor3 = UI.C().accent,
        BorderSizePixel = 0,
    }, track)
    UI.corner(fill, 4)
    local fg = UI.grad(fill, UI.C().accent, UI.C().accent2, 0)
    UI.themeGrad(fg, "accent", "accent2", 0)
    UI.Refs.QuestFill = fill

    local src = UI.text(card, {
        Size = UDim2.new(1, -32, 0, 14),
        Position = UDim2.new(0, 16, 0, 76),
        BackgroundTransparency = 1,
        Text = "Nguồn: --",
        TextColor3 = UI.C().sub,
        Font = Enum.Font.Gotham,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    })
    UI.theme(src, "TextColor3", "sub")
    UI.Refs.QuestSource = src

    local note = UI.text(card, {
        Size = UDim2.new(1, -32, 0, 30),
        Position = UDim2.new(0, 16, 0, 94),
        BackgroundTransparency = 1,
        Text = "Chưa có dữ liệu",
        TextColor3 = UI.C().text,
        Font = Enum.Font.Gotham,
        TextSize = 10,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
    })
    UI.theme(note, "TextColor3", "text")
    UI.Refs.QuestNote = note

    local meta = UI.text(card, {
        Size = UDim2.new(1, -32, 0, 14),
        Position = UDim2.new(0, 16, 0, 132),
        BackgroundTransparency = 1,
        Text = "Hạ quái: 0  •  Nhận lúc: --",
        TextColor3 = UI.C().sub,
        Font = Enum.Font.Gotham,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
    })
    UI.theme(meta, "TextColor3", "sub")
    UI.Refs.QuestMeta = meta

    return card
end

--========================  DỰNG CỬA SỔ  =======================--
function UI.build()
    local c = UI.C()

    local guiParent = CoreGui
    for _, old in ipairs(guiParent:GetChildren()) do
        if old.Name == "NghungHubPremiumV3" or old.Name == "NghungHubPremiumV2" then
            pcall(function() old:Destroy() end)
        end
    end

    local screen = UI.mk("ScreenGui", {
        Name = "NghungHubPremiumV3",
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        DisplayOrder = 999,
    }, guiParent)
    pcall(function() screen.IgnoreGuiInset = true end)
    UI.Refs.Screen = screen

    --========================  CỬA SỔ CHÍNH  ==================--
    local win = UI.mk("Frame", {
        Name = "Window",
        Size = UDim2.fromOffset(724, 476),
        Position = UDim2.new(0.5, -362, 0.5, -238),
        BackgroundColor3 = c.bg,
        BorderSizePixel = 0,
        ClipsDescendants = true,
    }, screen)
    UI.corner(win, 16)
    UI.theme(win, "BackgroundColor3", "bg")
    UI.stroke(win, c.stroke, 1, 0.25)
    UI.Refs.Window = win

    local scale = Instance.new("UIScale")
    scale.Scale = 1
    scale.Parent = win
    pcall(function()
        local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize
        if vp and vp.Y then
            scale.Scale = math.clamp(vp.Y / 900, 0.72, 1.08)
        end
    end)

    local topLine = UI.mk("Frame", {
        Size = UDim2.new(1, 0, 0, 2),
        BackgroundColor3 = c.accent,
        BorderSizePixel = 0,
    }, win)
    local tlg = UI.grad(topLine, c.accent, c.accent2, 0)
    UI.themeGrad(tlg, "accent", "accent2", 0)

    --========================  THANH TIÊU ĐỀ  =================--
    local top = UI.mk("Frame", {
        Name = "TopBar",
        Size = UDim2.new(1, 0, 0, 66),
        Position = UDim2.fromOffset(0, 2),
        BackgroundColor3 = c.bg2,
        BorderSizePixel = 0,
    }, win)
    UI.theme(top, "BackgroundColor3", "bg2")

    local topGrad = Instance.new("UIGradient")
    topGrad.Color = ColorSequence.new(c.panel, c.bg2)
    topGrad.Rotation = 90
    topGrad.Parent = top
    table.insert(UI.Grads, { g = topGrad, a = "panel", b = "bg2", rot = 90 })

    local topBorder = UI.mk("Frame", {
        Size = UDim2.new(1, 0, 0, 1),
        Position = UDim2.new(0, 0, 1, -1),
        BackgroundColor3 = c.stroke,
        BackgroundTransparency = 0.4,
        BorderSizePixel = 0,
    }, top)
    UI.theme(topBorder, "BackgroundColor3", "stroke")

    local avatar = UI.logo(top, 40)
    avatar.Position = UDim2.fromOffset(16, 13)

    local brand = UI.text(top, {
        Size = UDim2.fromOffset(190, 18),
        Position = UDim2.fromOffset(66, 16),
        BackgroundTransparency = 1,
        Text = "NGHUNG HUB",
        TextColor3 = c.text,
        Font = Enum.Font.GothamBlack,
        TextSize = 15,
        TextXAlignment = Enum.TextXAlignment.Left,
    })
    UI.theme(brand, "TextColor3", "text")

    local brandSub = UI.text(top, {
        Size = UDim2.fromOffset(230, 14),
        Position = UDim2.fromOffset(66, 34),
        BackgroundTransparency = 1,
        Text = "PREMIUM  •  v" .. UI.VERSION .. "  •  " .. select(2, getCurrentSea()),
        TextColor3 = c.sub,
        Font = Enum.Font.Gotham,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
    })
    UI.theme(brandSub, "TextColor3", "sub")

    local pill = UI.mk("Frame", {
        Size = UDim2.fromOffset(148, 26),
        Position = UDim2.new(1, -244, 0, 20),
        BackgroundColor3 = c.panel,
        BorderSizePixel = 0,
    }, top)
    UI.corner(pill, 13)
    UI.theme(pill, "BackgroundColor3", "panel")
    UI.stroke(pill, c.stroke, 1, 0.45)

    local dot = UI.mk("Frame", {
        Size = UDim2.fromOffset(7, 7),
        Position = UDim2.new(0, 12, 0.5, -3.5),
        BackgroundColor3 = c.sub,
        BorderSizePixel = 0,
    }, pill)
    UI.corner(dot, 4)
    UI.Refs.StateDot = dot

    local stateTxt = UI.text(pill, {
        Size = UDim2.new(1, -28, 1, 0),
        Position = UDim2.fromOffset(24, 0),
        BackgroundTransparency = 1,
        Text = "ĐANG CHỜ",
        TextColor3 = c.sub,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    })
    UI.Refs.StateText = stateTxt

    local function topBtn(txt, x, colorRole)
        local b = UI.mk("TextButton", {
            Size = UDim2.fromOffset(26, 26),
            Position = UDim2.new(1, x, 0, 20),
            BackgroundColor3 = c.panel,
            Text = txt,
            TextColor3 = c.sub,
            Font = Enum.Font.GothamBold,
            TextSize = 13,
            AutoButtonColor = false,
            BorderSizePixel = 0,
        }, top)
        UI.corner(b, 8)
        UI.theme(b, "BackgroundColor3", "panel")
        UI.theme(b, "TextColor3", colorRole or "sub")
        return b
    end

    local minBtn = topBtn("–", -66)
    local closeBtn = topBtn("×", -36, "red")

    UI.draggable(top, win)

    --========================  SIDEBAR  ========================--
    local side = UI.mk("Frame", {
        Name = "Sidebar",
        Size = UDim2.new(0, 170, 1, -96),
        Position = UDim2.fromOffset(0, 68),
        BackgroundColor3 = c.bg2,
        BorderSizePixel = 0,
    }, win)
    UI.theme(side, "BackgroundColor3", "bg2")

    local sideBorder = UI.mk("Frame", {
        Size = UDim2.new(0, 1, 1, 0),
        Position = UDim2.new(1, -1, 0, 0),
        BackgroundColor3 = c.stroke,
        BackgroundTransparency = 0.5,
        BorderSizePixel = 0,
    }, side)
    UI.theme(sideBorder, "BackgroundColor3", "stroke")

    local sideList = Instance.new("UIListLayout")
    sideList.Padding = UDim.new(0, 6)
    sideList.SortOrder = Enum.SortOrder.LayoutOrder
    sideList.Parent = side

    local sidePad = Instance.new("UIPadding")
    sidePad.PaddingTop = UDim.new(0, 12)
    sidePad.PaddingLeft = UDim.new(0, 12)
    sidePad.PaddingRight = UDim.new(0, 12)
    sidePad.Parent = side

    local content = UI.mk("Frame", {
        Name = "Content",
        Size = UDim2.new(1, -170, 1, -96),
        Position = UDim2.fromOffset(170, 68),
        BackgroundColor3 = c.bg,
        BorderSizePixel = 0,
    }, win)
    UI.theme(content, "BackgroundColor3", "bg")
    UI.Refs.Content = content

    --========================  FOOTER  =========================--
    local foot = UI.mk("Frame", {
        Name = "Footer",
        Size = UDim2.new(1, 0, 0, 28),
        Position = UDim2.new(0, 0, 1, -28),
        BackgroundColor3 = c.bg2,
        BorderSizePixel = 0,
    }, win)
    UI.theme(foot, "BackgroundColor3", "bg2")

    local footBorder = UI.mk("Frame", {
        Size = UDim2.new(1, 0, 0, 1),
        BackgroundColor3 = c.stroke,
        BackgroundTransparency = 0.5,
        BorderSizePixel = 0,
    }, foot)
    UI.theme(footBorder, "BackgroundColor3", "stroke")

    local footLbl = UI.text(foot, {
        Size = UDim2.new(1, -200, 1, 0),
        Position = UDim2.fromOffset(16, 0),
        BackgroundTransparency = 1,
        Text = "Level --  •  Beli --  •  Ping --  •  Uptime --",
        TextColor3 = c.sub,
        Font = Enum.Font.Gotham,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
    })
    UI.theme(footLbl, "TextColor3", "sub")
    UI.Refs.Footer = footLbl

    local footRight = UI.text(foot, {
        Size = UDim2.fromOffset(180, 28),
        Position = UDim2.new(1, -196, 0, 0),
        BackgroundTransparency = 1,
        Text = "RightShift để ẩn/hiện",
        TextColor3 = c.sub,
        Font = Enum.Font.Gotham,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Right,
    })
    UI.theme(footRight, "TextColor3", "sub")

    --========================  TAB  ============================--
    for i, name in ipairs(UI.PageOrder) do
        local btn = UI.mk("TextButton", {
            Size = UDim2.new(1, 0, 0, 40),
            BackgroundColor3 = c.panel,
            BackgroundTransparency = 1,
            Text = "",
            AutoButtonColor = false,
            LayoutOrder = i,
            BorderSizePixel = 0,
        }, side)
        UI.corner(btn, 9)

        local ind = UI.mk("Frame", {
            Size = UDim2.new(0, 3, 0, 0),
            Position = UDim2.new(0, 0, 0.5, 0),
            BackgroundColor3 = c.accent,
            BorderSizePixel = 0,
        }, btn)
        UI.corner(ind, 2)
        UI.theme(ind, "BackgroundColor3", "accent")

        local iconBox = UI.mk("Frame", {
            Size = UDim2.fromOffset(24, 24),
            Position = UDim2.fromOffset(12, 8),
            BackgroundColor3 = c.panel2,
            BorderSizePixel = 0,
        }, btn)
        UI.corner(iconBox, 7)

        local iconTxt = UI.text(iconBox, {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Text = UI.PageIcons[name] or "?",
            TextColor3 = c.sub,
            Font = Enum.Font.GothamBlack,
            TextSize = 11,
        })

        local lbl = UI.text(btn, {
            Size = UDim2.new(1, -52, 1, 0),
            Position = UDim2.fromOffset(44, 0),
            BackgroundTransparency = 1,
            Text = UI.PageTitles[name] or name,
            TextColor3 = c.sub,
            Font = Enum.Font.GothamMedium,
            TextSize = 12,
            TextXAlignment = Enum.TextXAlignment.Left,
        })

        UI.TabButtons[name] = { btn = btn, ind = ind, iconBox = iconBox, iconTxt = iconTxt, label = lbl }
        btn.MouseButton1Click:Connect(function() UI.selectTab(name) end)
    end

    --========================  TRANG  ==========================--
    for _, name in ipairs(UI.PageOrder) do
        local sf = UI.mk("ScrollingFrame", {
            Name = name .. "Page",
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = c.accent,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            Visible = false,
            ClipsDescendants = true,
        }, content)
        pcall(function() sf.AutomaticCanvasSize = Enum.AutomaticSize.Y end)
        pcall(function() sf.ScrollBarImageTransparency = 0.5 end)

        local pad = Instance.new("UIPadding")
        pad.PaddingTop = UDim.new(0, 14)
        pad.PaddingBottom = UDim.new(0, 16)
        pad.PaddingLeft = UDim.new(0, 16)
        pad.PaddingRight = UDim.new(0, 16)
        pad.Parent = sf

        local list = Instance.new("UIListLayout")
        list.Padding = UDim.new(0, 8)
        list.SortOrder = Enum.SortOrder.LayoutOrder
        list.Parent = sf

        UI.Pages[name] = sf
    end

    --========================  HUD  ============================--
    local hud = UI.mk("Frame", {
        Name = "Hud",
        Size = UDim2.fromOffset(258, 96),
        Position = UDim2.fromOffset(18, 18),
        BackgroundColor3 = c.bg,
        BackgroundTransparency = 0.06,
        BorderSizePixel = 0,
        Visible = Config.ShowHud,
    }, screen)
    UI.corner(hud, 12)
    UI.theme(hud, "BackgroundColor3", "bg")
    UI.stroke(hud, c.stroke, 1, 0.35)
    UI.Refs.Hud = hud
    UI.draggable(hud, hud)

    local hudLine = UI.mk("Frame", {
        Size = UDim2.new(1, 0, 0, 2),
        BackgroundColor3 = c.accent,
        BorderSizePixel = 0,
    }, hud)
    local hlg = UI.grad(hudLine, c.accent, c.accent2, 0)
    UI.themeGrad(hlg, "accent", "accent2", 0)

    local hudLogo = UI.logo(hud, 22)
    hudLogo.Position = UDim2.fromOffset(10, 10)

    local hudTitle = UI.text(hud, {
        Size = UDim2.fromOffset(120, 14),
        Position = UDim2.fromOffset(38, 10),
        BackgroundTransparency = 1,
        Text = "NGHUNG HUB",
        TextColor3 = c.text,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
    })
    UI.theme(hudTitle, "TextColor3", "text")

    local hudState = UI.text(hud, {
        Size = UDim2.fromOffset(120, 12),
        Position = UDim2.fromOffset(38, 22),
        BackgroundTransparency = 1,
        Text = "Đang chờ",
        TextColor3 = c.sub,
        Font = Enum.Font.Gotham,
        TextSize = 9,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    })
    UI.theme(hudState, "TextColor3", "sub")
    UI.Refs.HudState = hudState

    local hudPing = UI.text(hud, {
        Size = UDim2.fromOffset(70, 12),
        Position = UDim2.new(1, -80, 0, 10),
        BackgroundTransparency = 1,
        Text = "-- ms",
        TextColor3 = c.sub,
        Font = Enum.Font.Gotham,
        TextSize = 9,
        TextXAlignment = Enum.TextXAlignment.Right,
    })
    UI.theme(hudPing, "TextColor3", "sub")
    UI.Refs.HudPing = hudPing

    local hudQuest = UI.text(hud, {
        Size = UDim2.new(1, -20, 0, 13),
        Position = UDim2.fromOffset(10, 40),
        BackgroundTransparency = 1,
        Text = "Chưa có nhiệm vụ",
        TextColor3 = c.text,
        Font = Enum.Font.GothamMedium,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    })
    UI.theme(hudQuest, "TextColor3", "text")
    UI.Refs.HudQuest = hudQuest

    local hudTrack = UI.mk("Frame", {
        Size = UDim2.new(1, -20, 0, 5),
        Position = UDim2.fromOffset(10, 58),
        BackgroundColor3 = c.panel,
        BorderSizePixel = 0,
    }, hud)
    UI.corner(hudTrack, 3)
    UI.theme(hudTrack, "BackgroundColor3", "panel")

    local hudFill = UI.mk("Frame", {
        Size = UDim2.new(0, 0, 1, 0),
        BackgroundColor3 = c.accent,
        BorderSizePixel = 0,
    }, hudTrack)
    UI.corner(hudFill, 3)
    local hfg = UI.grad(hudFill, c.accent, c.accent2, 0)
    UI.themeGrad(hfg, "accent", "accent2", 0)
    UI.Refs.HudFill = hudFill

    local hudMeta = UI.text(hud, {
        Size = UDim2.new(1, -20, 0, 13),
        Position = UDim2.fromOffset(10, 70),
        BackgroundTransparency = 1,
        Text = "Hạ quái: 0  •  Level --",
        TextColor3 = c.sub,
        Font = Enum.Font.Gotham,
        TextSize = 9,
        TextXAlignment = Enum.TextXAlignment.Left,
    })
    UI.theme(hudMeta, "TextColor3", "sub")
    UI.Refs.HudMeta = hudMeta

    --========================  TOAST  ==========================--
    local toastHolder = UI.mk("Frame", {
        Name = "Toasts",
        Size = UDim2.fromOffset(286, 400),
        Position = UDim2.new(1, -302, 1, -418),
        BackgroundTransparency = 1,
    }, screen)
    local tlist = Instance.new("UIListLayout")
    tlist.Padding = UDim.new(0, 8)
    tlist.SortOrder = Enum.SortOrder.LayoutOrder
    tlist.VerticalAlignment = Enum.VerticalAlignment.Bottom
    tlist.Parent = toastHolder
    UI.Refs.ToastHolder = toastHolder

    --========================  BONG BÓNG  ======================--
    local bubble = UI.mk("TextButton", {
        Name = "Bubble",
        Size = UDim2.fromOffset(54, 54),
        Position = UDim2.new(0, 24, 0.5, -27),
        BackgroundColor3 = c.accent,
        Text = "",
        AutoButtonColor = false,
        Visible = false,
        BorderSizePixel = 0,
    }, screen)
    UI.corner(bubble, 27)
    local bgr = UI.grad(bubble, c.accent, c.accent2, 135)
    UI.themeGrad(bgr, "accent", "accent2", 135)
    UI.stroke(bubble, Color3.fromRGB(255, 255, 255), 1, 0.7)
    UI.Refs.Bubble = bubble

    local bTxt = UI.text(bubble, {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Text = "N",
        TextColor3 = Color3.fromRGB(255, 255, 255),
        Font = Enum.Font.GothamBlack,
        TextSize = 22,
    })
    local bpad = Instance.new("UIPadding")
    bpad.PaddingLeft = UDim.new(0.24, 0)
    bpad.PaddingRight = UDim.new(0.24, 0)
    bpad.PaddingTop = UDim.new(0.16, 0)
    bpad.PaddingBottom = UDim.new(0.16, 0)
    bpad.Parent = bTxt

    UI.draggable(bubble, bubble)

    bubble.MouseButton1Click:Connect(function()
        UI.show()
    end)

    minBtn.MouseButton1Click:Connect(function() UI.minimize() end)
    closeBtn.MouseButton1Click:Connect(function() UI.close() end)

    pcall(function()
        UserInputService.InputBegan:Connect(function(input, processed)
            if processed then return end
            if input.KeyCode == Enum.KeyCode.RightShift then
                if UI.Refs.Window and UI.Refs.Window.Visible then
                    UI.minimize()
                else
                    UI.show()
                end
            end
        end)
    end)

    UI.selectTab("Farm")
end

--========================  ĐIỀU KHIỂN  ========================--
function UI.selectTab(name)
    if not UI.Pages[name] then return end
    UI.CurrentTab = name
    local c = UI.C()
    for tabName, refs in pairs(UI.TabButtons) do
        local active = (tabName == name)
        pcall(function()
            refs.btn.BackgroundTransparency = active and 0.88 or 1
            refs.btn.BackgroundColor3 = c.accent
            refs.label.TextColor3 = active and c.text or c.sub
            refs.iconBox.BackgroundColor3 = active and c.accent or c.panel2
            refs.iconTxt.TextColor3 = active and Color3.fromRGB(255, 255, 255) or c.sub
            refs.ind.Size = UDim2.new(0, 3, 0, active and 20 or 0)
            refs.ind.Position = UDim2.new(0, 0, 0.5, active and -10 or 0)
        end)
    end
    for pageName, page in pairs(UI.Pages) do
        page.Visible = (pageName == name)
    end
end

function UI.minimize()
    if UI.Refs.Window then UI.Refs.Window.Visible = false end
    if UI.Refs.Bubble then UI.Refs.Bubble.Visible = true end
    Config.Minimized = true
    saveConfig()
end

function UI.show()
    if UI.Refs.Window then UI.Refs.Window.Visible = true end
    if UI.Refs.Bubble then UI.Refs.Bubble.Visible = false end
    Config.Minimized = false
    saveConfig()
end

function UI.close()
    UI.Closed = true
    if UI.Refs.Screen then pcall(function() UI.Refs.Screen:Destroy() end) end
end

--========================  API TRẠNG THÁI  ====================--
local STATE_COLORS = {
    idle  = "sub",
    farm  = "green",
    quest = "accent",
    done  = "green",
    warn  = "yellow",
    error = "red",
}

function UI.setStatus(kind, text)
    local c = UI.C()
    local role = STATE_COLORS[kind] or "sub"
    local col = c[role] or c.sub
    if UI.Refs.StateDot then UI.Refs.StateDot.BackgroundColor3 = col end
    if UI.Refs.StateText then
        UI.Refs.StateText.Text = string.upper(text or "")
        UI.Refs.StateText.TextColor3 = col
    end
    if UI.Refs.HudState then
        UI.Refs.HudState.Text = text or ""
        UI.Refs.HudState.TextColor3 = col
    end
end

function UI.setFarmState(on)
    if UI.Refs.FarmBtn then
        UI.Refs.FarmBtn.Text = on and "DỪNG FARM" or "BẮT ĐẦU FARM"
    end
    if UI.Refs.FarmBtnFill then
        pcall(function()
            local c = UI.C()
            UI.Refs.FarmBtnFill.Color = ColorSequence.new(
                on and c.red or c.accent,
                on and Color3.fromRGB(190, 60, 60) or c.accent2
            )
        end)
    end
end

function UI.updateQuest(q, force)
    if not q then return end
    local sig = table.concat({
        tostring(q.status), tostring(q.cur), tostring(q.req),
        tostring(q.kills), tostring(q.source), tostring(q.name),
    }, "|")
    if not force and sig == UI.Refs.QuestSig then return end
    UI.Refs.QuestSig = sig

    local c = UI.C()
    local statusColor, statusText = c.sub, "CHƯA RÕ"

    if q.status == "ACTIVE" then
        statusColor, statusText = c.accent, "ĐANG LÀM"
    elseif q.status == "DONE" then
        statusColor, statusText = c.green, "HOÀN THÀNH"
    elseif q.status == "NONE" then
        statusColor, statusText = c.yellow, "CHƯA NHẬN"
    elseif q.status == "SAFE" then
        statusColor, statusText = c.red, "TẠM KHOÁ"
    elseif q.status == "UNKNOWN" then
        statusColor, statusText = c.yellow, "ĐANG XÁC MINH"
    end

    if UI.Refs.QuestStatus then
        UI.Refs.QuestStatus.Text = statusText
        UI.Refs.QuestStatus.TextColor3 = statusColor
    end
    if UI.Refs.QuestAccent then
        UI.Refs.QuestAccent.BackgroundColor3 = statusColor
    end

    local nameTxt = prettyQuest(q.name) or "Chưa có nhiệm vụ"
    if UI.Refs.QuestTitle then UI.Refs.QuestTitle.Text = nameTxt end
    if UI.Refs.HudQuest then UI.Refs.HudQuest.Text = nameTxt end

    local cur = q.cur or 0
    local req = q.req or 0
    local ratio = (req > 0) and math.clamp(cur / req, 0, 1) or 0
    local progTxt
    if req > 0 then
        progTxt = string.format("Tiến độ: %d / %d  (%d%%)", cur, req, math.floor(ratio * 100))
    else
        progTxt = string.format("Tiến độ: %d quái đã hạ", q.kills or 0)
        if (q.kills or 0) > 0 then ratio = math.min(1, (q.kills or 0) / 50) end
    end
    if UI.Refs.QuestProgress then UI.Refs.QuestProgress.Text = progTxt end
    if UI.Refs.QuestFill then UI.Refs.QuestFill.Size = UDim2.new(ratio, 0, 1, 0) end
    if UI.Refs.HudFill then UI.Refs.HudFill.Size = UDim2.new(ratio, 0, 1, 0) end

    if UI.Refs.QuestSource then
        UI.Refs.QuestSource.Text = string.format("Nguồn: %s  •  Cập nhật: %s", tostring(q.source or "-"), timeAgo(q.lastSignalAt))
    end
    if UI.Refs.QuestNote then
        UI.Refs.QuestNote.Text = tostring(q.note or "Chưa có dữ liệu")
    end
    if UI.Refs.QuestMeta then
        UI.Refs.QuestMeta.Text = string.format("Hạ quái: %d  •  Nhận lúc: %s  •  Cấp: %d",
            q.kills or 0, timeAgo(q.acceptedAt), q.levelAtAccept or 0)
    end
    if UI.Refs.HudMeta then
        UI.Refs.HudMeta.Text = string.format("Hạ quái: %d  •  Level %d", q.kills or 0, getLevel())
    end
end

function UI.updatePerf(info)
    info = info or {}
    if UI.Refs.Footer then
        UI.Refs.Footer.Text = string.format(
            "Level %s  •  Beli %s  •  Ping %s  •  Uptime %s",
            fmtNum(getLevel()), fmtNum(getBeli()),
            info.ping and (tostring(math.floor(info.ping)) .. " ms") or "--",
            timeAgo(STARTED_AT)
        )
    end
    if UI.Refs.HudPing and info.ping then
        UI.Refs.HudPing.Text = tostring(math.floor(info.ping)) .. " ms"
    end
end

function UI.toast(text, kind)
    if not Config.Notifications then return end
    if not UI.Refs.ToastHolder then return end
    local c = UI.C()
    local role = STATE_COLORS[kind or "quest"] or "accent"
    local col = c[role] or c.accent

    local box = UI.mk("Frame", {
        Size = UDim2.new(1, 0, 0, 46),
        BackgroundColor3 = c.panel,
        BackgroundTransparency = 0.05,
        BorderSizePixel = 0,
    }, UI.Refs.ToastHolder)
    UI.corner(box, 10)
    UI.stroke(box, c.stroke, 1, 0.4)

    local bar = UI.mk("Frame", {
        Size = UDim2.new(0, 3, 1, -14),
        Position = UDim2.new(0, 0, 0, 7),
        BackgroundColor3 = col,
        BorderSizePixel = 0,
    }, box)
    UI.corner(bar, 2)

    local lbl = UI.text(box, {
        Size = UDim2.new(1, -24, 1, 0),
        Position = UDim2.fromOffset(14, 0),
        BackgroundTransparency = 1,
        Text = tostring(text),
        TextColor3 = c.text,
        Font = Enum.Font.GothamMedium,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextWrapped = true,
    })

    task.delay(3.6, function()
        pcall(function()
            TweenService:Create(box, TweenInfo.new(0.25), {
                BackgroundTransparency = 1,
            }):Play()
            TweenService:Create(lbl, TweenInfo.new(0.25), {
                TextTransparency = 1,
            }):Play()
            task.wait(0.3)
            box:Destroy()
        end)
    end)
end
--==============================================================--
--              NỘI DUNG TRANG  +  VÒNG LẶP CHÍNH               --
--==============================================================--

--========================  TRANG FARM  ========================--
do
    local p = UI.Pages.Farm
    UI.section(p, "Trạng thái nhiệm vụ", "6 nguồn tín hiệu • chống lặp NPC", 1)
    UI.questCard(p, 2)

    local farmBtn = UI.button(p, {
        text = Config.AutoFarm and "DỪNG FARM" or "BẮT ĐẦU FARM",
        height = 44,
        order = 3,
        trackFill = true,
        callback = function()
            Config.AutoFarm = not Config.AutoFarm
            UI.setFarmState(Config.AutoFarm)
            UI.setStatus(Config.AutoFarm and "farm" or "idle", Config.AutoFarm and "Đang farm" or "Đã dừng")
            UI.toast(Config.AutoFarm and "Đã bật Auto Farm" or "Đã tắt Auto Farm", Config.AutoFarm and "farm" or "idle")
            saveConfig()
        end,
    })
    UI.Refs.FarmBtn = farmBtn

    UI.section(p, "Tuỳ chọn farm", nil, 4)

    UI.toggle(p, {
        text = "Tự nhận nhiệm vụ",
        desc = "Tự tới NPC và nhận NV theo level",
        value = Config.AutoAcceptQuest,
        order = 5,
        callback = function(v) Config.AutoAcceptQuest = v saveConfig() end,
    })

    UI.slider(p, {
        text = "Tốc độ bay",
        min = 120, max = 500, step = 10,
        value = Config.TweenSpeed,
        order = 6,
        format = function(v) return tostring(math.floor(v)) .. " st/s" end,
        callback = function(v) Config.TweenSpeed = v saveConfig() end,
    })

    UI.slider(p, {
        text = "Độ cao farm",
        min = 0, max = 30, step = 1,
        value = Config.FarmHeight,
        order = 7,
        format = function(v) return tostring(math.floor(v)) .. " m" end,
        callback = function(v) Config.FarmHeight = v saveConfig() end,
    })

    UI.toggle(p, {
        text = "Hiện HUD nhỏ",
        desc = "Bảng trạng thái nổi trên màn hình",
        value = Config.ShowHud,
        order = 8,
        callback = function(v)
            Config.ShowHud = v
            if UI.Refs.Hud then UI.Refs.Hud.Visible = v end
            saveConfig()
        end,
    })
end

--========================  TRANG COMBAT  ======================--
do
    local p = UI.Pages.Combat
    UI.section(p, "Tấn công", "Tối ưu theo ping thực tế", 1)

    UI.toggle(p, {
        text = "Đánh nhanh (Net)",
        desc = "Dùng RE/RegisterAttack + RegisterHit",
        value = Config.FastAttack,
        order = 2,
        callback = function(v) Config.FastAttack = v saveConfig() end,
    })

    UI.slider(p, {
        text = "Nhịp đánh",
        min = 0.03, max = 0.5, step = 0.01,
        value = Config.AttackCooldown,
        order = 3,
        format = function(v) return string.format("%.2fs", v) end,
        callback = function(v) Config.AttackCooldown = v saveConfig() end,
    })

    UI.slider(p, {
        text = "Tầm với",
        min = 20, max = 160, step = 5,
        value = Config.ReachRadius,
        order = 4,
        format = function(v) return tostring(math.floor(v)) .. " m" end,
        callback = function(v) Config.ReachRadius = v saveConfig() end,
    })

    UI.section(p, "Gom quái", nil, 5)

    UI.toggle(p, {
        text = "Gom quái về chỗ",
        desc = "Kéo quái lại gần để đánh nhanh hơn",
        value = Config.BringMob,
        order = 6,
        callback = function(v) Config.BringMob = v saveConfig() end,
    })

    UI.slider(p, {
        text = "Bán kính gom",
        min = 60, max = 600, step = 20,
        value = Config.BringDistance,
        order = 7,
        format = function(v) return tostring(math.floor(v)) .. " m" end,
        callback = function(v) Config.BringDistance = v saveConfig() end,
    })

    UI.section(p, "Kỹ năng", nil, 8)

    UI.toggle(p, {
        text = "Tự dùng kỹ năng",
        desc = "Xoay vòng Z / X / C / V",
        value = Config.AutoSkill,
        order = 9,
        callback = function(v) Config.AutoSkill = v saveConfig() end,
    })

    UI.slider(p, {
        text = "Giãn cách kỹ năng",
        min = 0.4, max = 4, step = 0.1,
        value = Config.SkillDelay,
        order = 10,
        format = function(v) return string.format("%.1fs", v) end,
        callback = function(v) Config.SkillDelay = v saveConfig() end,
    })

    UI.toggle(p, {
        text = "Tự Buso / Ken",
        desc = "Bật haki và quan sát tự động",
        value = Config.AutoHaki,
        order = 11,
        callback = function(v) Config.AutoHaki = v saveConfig() end,
    })

    UI.slider(p, {
        text = "Giãn cách haki",
        min = 1, max = 15, step = 1,
        value = Config.HakiInterval,
        order = 12,
        format = function(v) return tostring(math.floor(v)) .. "s" end,
        callback = function(v) Config.HakiInterval = v saveConfig() end,
    })
end

--========================  TRANG STATS  =======================-- 
do
    local p = UI.Pages.Stats
    UI.section(p, "Phân bổ điểm", "Tự động cộng điểm khi có điểm", 1)

    UI.toggle(p, {
        text = "Tự phân bổ điểm",
        desc = "Cộng điểm ngay khi đủ số lượng",
        value = Config.AutoStats,
        order = 2,
        callback = function(v) Config.AutoStats = v saveConfig() end,
    })

    UI.cycle(p, {
        text = "Ưu tiên 1",
        options = { "Melee", "Defense", "Sword", "Gun", "Demon Fruit" },
        value = Config.StatPriority,
        order = 3,
        callback = function(v) Config.StatPriority = v saveConfig() end,
    })

    UI.cycle(p, {
        text = "Ưu tiên 2",
        options = { "Melee", "Defense", "Sword", "Gun", "Demon Fruit" },
        value = Config.StatPriority2,
        order = 4,
        callback = function(v) Config.StatPriority2 = v saveConfig() end,
    })

    UI.stepper(p, {
        text = "Số điểm mỗi lần",
        min = 1, max = 100, step = 1,
        value = Config.StatAmount,
        order = 5,
        callback = function(v) Config.StatAmount = v saveConfig() end,
    })

    UI.button(p, {
        text = "PHÂN BỔ NGAY",
        order = 6,
        callback = function()
            local before = getStatPoints()
            allocateStats(true)
            local after = getStatPoints()
            if after < before then
                UI.toast(string.format("Đã cộng %d điểm", before - after), "done")
            else
                UI.toast("Không có điểm để cộng", "warn")
            end
        end,
    })

    UI.section(p, "Chỉ số hiện tại", nil, 7)
    local info = UI.card(p, 62, 8)
    local infoTxt = UI.text(info, {
        Size = UDim2.new(1, -24, 1, 0),
        Position = UDim2.fromOffset(14, 0),
        BackgroundTransparency = 1,
        Text = "Đang tải...",
        TextColor3 = UI.C().text,
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
    })
    UI.theme(infoTxt, "TextColor3", "text")
    UI.Refs.StatsInfo = infoTxt
end

--========================  TRANG QUEST  =======================--
do
    local p = UI.Pages.Quest
    UI.section(p, "Nhiệm vụ hiện tại", "Trạng thái được xác minh đa tín hiệu", 1)
    UI.questCard(p, 2)

    UI.button(p, {
        text = "NHẬN / LÀM MỚI NHIỆM VỤ",
        order = 3,
        callback = function()
            local sea = getCurrentSea()
            local q = getQuestData(getLevel(), sea)
            if not q then UI.toast("Không có dữ liệu NV", "error") return end
            Quest.lastAcceptTry = 0
            Quest.safeUntil = 0
            if isAt(q.NPCPos, 25) then
                tryAcceptQuest(q)
                UI.toast("Đã gửi yêu cầu nhận NV", "quest")
            else
                travel(q.NPCPos, sea)
                UI.toast("Đang bay tới NPC...", "quest")
            end
        end,
    })

    UI.button(p, {
        text = "BỎ QUA NHIỆM VỤ NÀY",
        primary = false,
        order = 4,
        callback = function()
            local q = getQuestData(getLevel(), getCurrentSea())
            if q then resetQuest(q) end
            Quest.status = "NONE"
            Quest.safeUntil = os.clock() + 4
            UI.toast("Đã bỏ qua nhiệm vụ", "warn")
        end,
    })

    UI.section(p, "Chống lặp NPC", "3 lớp khoá bảo vệ", 5)

    UI.slider(p, {
        text = "Chờ tối thiểu giữa 2 lần nhận",
        min = 5, max = 60, step = 1,
        value = Config.ReAcceptDelay,
        order = 6,
        format = function(v) return tostring(math.floor(v)) .. "s" end,
        callback = function(v) Config.ReAcceptDelay = v saveConfig() end,
    })

    UI.slider(p, {
        text = "Ngưỡng im lặng",
        min = 30, max = 240, step = 10,
        value = Config.QuestIdleTimeout,
        order = 7,
        format = function(v) return tostring(math.floor(v)) .. "s" end,
        callback = function(v) Config.QuestIdleTimeout = v saveConfig() end,
    })

    local log = UI.card(p, 96, 8)
    local logTxt = UI.text(log, {
        Size = UDim2.new(1, -24, 1, -16),
        Position = UDim2.fromOffset(14, 8),
        BackgroundTransparency = 1,
        Text = "",
        TextColor3 = UI.C().sub,
        Font = Enum.Font.Code,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        TextWrapped = true,
    })
    UI.theme(logTxt, "TextColor3", "sub")
    UI.Refs.QuestLog = logTxt
end

--========================  TRANG INFO  ========================--
do
    local p = UI.Pages.Info
    UI.section(p, "Giao diện", nil, 1)

    UI.cycle(p, {
        text = "Bảng màu",
        options = { "Ocean", "Midnight", "Crimson", "Emerald", "Amethyst", "Sunset" },
        value = Config.Theme,
        order = 2,
        callback = function(v) UI.applyTheme(v) end,
    })

    UI.toggle(p, {
        text = "Thông báo",
        desc = "Hiện toast khi có sự kiện",
        value = Config.Notifications,
        order = 3,
        callback = function(v) Config.Notifications = v saveConfig() end,
    })

    UI.toggle(p, {
        text = "Hiện HUD nhỏ",
        value = Config.ShowHud,
        order = 4,
        callback = function(v)
            Config.ShowHud = v
            if UI.Refs.Hud then UI.Refs.Hud.Visible = v end
            saveConfig()
        end,
    })

    UI.button(p, {
        text = "ĐẶT LẠI CẤU HÌNH",
        primary = false,
        order = 5,
        callback = function()
            for k, v in pairs(DEFAULTS) do
                if type(v) == "table" then
                    local copy = {}
                    for i, x in ipairs(v) do copy[i] = x end
                    Config[k] = copy
                else
                    Config[k] = v
                end
            end
            saveConfig()
            UI.applyTheme(Config.Theme)
            if UI.Refs.Hud then UI.Refs.Hud.Visible = Config.ShowHud end
            UI.setFarmState(Config.AutoFarm)
            UI.toast("Đã đặt lại cấu hình", "warn")
        end,
    })

    UI.section(p, "Thông tin", nil, 6)

    local box = UI.card(p, 118, 7)
    local txt = UI.text(box, {
        Size = UDim2.new(1, -24, 1, -16),
        Position = UDim2.fromOffset(14, 10),
        BackgroundTransparency = 1,
        Text = string.format(
            "Nghung Hub Premium  •  v%s\nQuest Engine 3.0  •  6 tín hiệu xác minh\nBiển: %s  •  PlaceId: %s\nPhím tắt: RightShift (ẩn/hiện)\nTác giả: Nghung",
            UI.VERSION, select(2, getCurrentSea()), tostring(game.PlaceId)
        ),
        TextColor3 = UI.C().text,
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        TextWrapped = true,
    })
    UI.theme(txt, "TextColor3", "text")
end

--========================  HÀM HỖ TRỢ LOOP  ===================--
local lastAtk, lastPerf, lastStats, lastDoneAt = 0, 0, 0, 0

function allocateStats(force)
    if not Config.AutoStats and not force then return end
    local commF = getCommF()
    if not commF then return end
    local pts = getStatPoints()
    if pts < Config.StatAmount then return end

    local function spend(stat)
        pcall(function() commF:InvokeServer("AddPoint", stat, Config.StatAmount) end)
    end

    spend(Config.StatPriority)
    if getStatPoints() >= Config.StatAmount then
        spend(Config.StatPriority2)
    end
end

local function updateStatsPanel()
    if not UI.Refs.StatsInfo then return end
    UI.Refs.StatsInfo.Text = string.format(
        "Level: %d      Điểm chưa dùng: %d\nBeli: %s      Ưu tiên: %s → %s",
        getLevel(), getStatPoints(), fmtNum(getBeli()),
        Config.StatPriority, Config.StatPriority2
    )
end

local function pushQuestLog(q)
    if not UI.Refs.QuestLog then return end
    local line = string.format("[%s] %s • %s • %s",
        timeAgo(q.lastSignalAt), tostring(q.status), tostring(q.source), tostring(q.note))
    local prev = UI.Refs.QuestLog.Text or ""
    local lines = {}
    for l in string.gmatch(prev, "[^\n]+") do table.insert(lines, l) end
    table.insert(lines, 1, line)
    while #lines > 4 do table.remove(lines) end
    UI.Refs.QuestLog.Text = table.concat(lines, "\n")
end

--========================  VÒNG LẶP CHÍNH  ====================--
local function step()
    local sea = getCurrentSea()
    local level = getLevel()
    local q = getQuestData(level, sea)

    if not q then
        UI.setStatus("error", "Không có NV cho level " .. tostring(level))
        return
    end

    if Quest.name ~= q.QuestName or Quest.index ~= q.QuestIndex then
        resetQuest(q)
    end

    local status = updateQuestState(q)

    -- (A) HOÀN THÀNH → sang nhiệm vụ kế tiếp
    if status == "DONE" then
        if (os.clock() - lastDoneAt) > 2 then
            lastDoneAt = os.clock()
            UI.toast("Hoàn thành " .. (prettyQuest(q.QuestName) or "nhiệm vụ") .. "!", "done")
            pushQuestLog(Quest)
            -- phần thưởng đã nhận => reset bộ đếm chống lặp (tiến trình thật)
            Quest.acceptHistory = {}
            Quest.safeUntil = 0
            resetQuest(q)
            Quest.status = "NONE"
            Quest.awaitingAccept = true
            Quest.awaitSince = os.clock()
        end
        UI.setStatus("done", "Hoàn thành nhiệm vụ")
        UI.updateQuest(Quest)
        return
    end

    -- (B) CHƯA NHẬN → tới NPC
    if status == "NONE" then
        if not Config.AutoAcceptQuest then
            UI.setStatus("idle", "Chưa nhận NV (tự nhận đang tắt)")
            UI.updateQuest(Quest)
            return
        end

        if not isAt(q.NPCPos, 24) then
            travel(q.NPCPos, sea)
            UI.setStatus("quest", "Đang tới NPC nhận NV")
        else
            local allowed, reason = guardAllowsAccept()
            if allowed then
                tryAcceptQuest(q)
                UI.toast("Đã nhận " .. (prettyQuest(q.QuestName) or "nhiệm vụ"), "quest")
                pushQuestLog(Quest)
            else
                UI.setStatus("warn", "Chờ nhận NV (" .. tostring(reason) .. ")")
            end
        end
        UI.updateQuest(Quest)
        return
    end

    -- (C) ĐANG LÀM / CHƯA RÕ / TẠM KHOÁ → farm
    local closest, list = findEnemies(q.Enemies, q.MobPos)

    if closest then
        Quest.lastEnemyAt = os.clock()
        local mr = closest:FindFirstChild("HumanoidRootPart")
        -- Mốc Y luôn lấy từ MobPos gốc để tránh trôi vô hạn
        local baseY = q.MobPos.Y + Config.FarmHeight
        local goal
        if Config.BringMob then
            goal = Vector3.new(q.MobPos.X, baseY, q.MobPos.Z)
        else
            local target = (mr and mr.Position) or q.MobPos
            goal = Vector3.new(target.X, baseY, target.Z)
        end

        if not isAt(goal, 14) then
            travel(goal, sea)
        elseif Config.BringMob then
            bringMobs(list, goal)
        end

        local now = os.clock()
        if (now - lastAtk) >= Config.AttackCooldown then
            lastAtk = now
            attack(list, closest)
            useSkills()
            useHaki()
        end

        UI.setStatus("farm", string.format("Farm %d quái • %s", #list, tostring(Quest.status)))
    else
        if not isAt(q.MobPos, 45) then
            travel(q.MobPos, sea)
            UI.setStatus("farm", "Đang bay tới bãi quái")
        else
            UI.setStatus("warn", "Chờ quái hồi sinh...")
        end
    end

    UI.updateQuest(Quest)
end

--========================  KHỞI ĐỘNG  =========================--
UI.build()
UI.applyTheme(Config.Theme)
UI.setFarmState(Config.AutoFarm)
UI.setStatus(Config.AutoFarm and "farm" or "idle", Config.AutoFarm and "Đang farm" or "Sẵn sàng")

if Config.Minimized then UI.minimize() end

task.spawn(function()
    task.wait(1)
    UI.toast("Nghung Hub Premium v" .. UI.VERSION .. " đã sẵn sàng", "done")
end)

task.spawn(function()
    while task.wait(0.1) do
        if UI.Closed then break end

        if Config.AutoFarm then
            local ok, err = pcall(step)
            if not ok then
                print("[NGHUNG HUB] Lỗi vòng lặp: " .. tostring(err))
                UI.setStatus("error", "Lỗi: " .. tostring(err):sub(1, 40))
            end
        end

        local now = os.clock()
        if (now - lastPerf) > 1 then
            lastPerf = now
            pcall(function()
                UI.updatePerf({ ping = pingValue })
                updateStatsPanel()
            end)
        end

        if (now - lastStats) > 2 then
            lastStats = now
            pcall(allocateStats)
        end
    end
end)
