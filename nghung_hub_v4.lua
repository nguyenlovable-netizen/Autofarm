--========================================================--
--         NGHUNG HUB V4 | BLOX FRUITS AUTO FARM          --
--  Ultimate Fix: Clean Visuals, Real Hitbox & Attack,     --
--                Smart Quest/Sea/Level + Pro UI          --
--========================================================--

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualUser = game:GetService("VirtualUser")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Anti-AFK
player.Idled:Connect(function()
    VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
    task.wait(0.4)
    VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
end)

--========================================================--
--                    CONFIGURATION                       --
--========================================================--
getgenv().NghungConfig = {
    AutoFarm = false,
    AutoAcceptQuest = true,
    AutoStats = false,
    StatPriority = "Melee",      -- Melee, Defense, Sword, Gun, Demon Fruit
    StatAmount = 3,
    FastAttack = true,
    BringMob = true,
    AttackCooldown = 0.09,       -- Tốc độ đấm nhanh
    ReachRadius = 45,            -- Tầm đánh xa (gom & kéo hitbox quanh nhân vật)
    FarmHeight = 8,              -- Độ cao bay trên đầu quái
    TweenSpeed = 300,
    WeaponType = "Combat",
    BringDistance = 280
}

--========================================================--
--                   HELPER FUNCTIONS                     --
--========================================================--
local function getCurrentSea()
    local id = game.PlaceId
    if id == 2753915549 then return 1, "Sea 1"
    elseif id == 4442272183 then return 2, "Sea 2"
    elseif id == 7449423635 then return 3, "Sea 3" end
    return 1, "Sea 1"
end

local function getLevel()
    local data = player:FindFirstChild("Data")
    local level = data and data:FindFirstChild("Level")
    return level and level.Value or 1
end

local function getStatPoints()
    local data = player:FindFirstChild("Data")
    local points = data and data:FindFirstChild("Points")
    return points and points.Value or 0
end

local function getCommF()
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    return remotes and remotes:FindFirstChild("CommF_") or nil
end

local function hasActiveQuest()
    local mainGui = playerGui:FindFirstChild("Main")
    if mainGui then
        local q = mainGui:FindFirstChild("Quest")
        if q and q.Visible then return true end
    end
    for _, obj in ipairs(playerGui:GetDescendants()) do
        if obj:IsA("TextLabel") and obj.Visible and obj.Text and obj.Text ~= "" then
            if string.match(obj.Text, "%(%d+/%d+%)") then
                return true
            end
        end
    end
    return false
end

local function equipWeapon(preferredName)
    local char = player.Character
    local backpack = player:FindFirstChild("Backpack")
    if not char or not backpack then return nil end

    local equipped = char:FindFirstChildOfClass("Tool")
    if equipped and (equipped.Name == preferredName or equipped.ToolTip == "Melee" or string.find(string.lower(equipped.Name), "combat")) then
        return equipped
    end

    local tool = backpack:FindFirstChild(preferredName)
    if not tool then
        for _, item in ipairs(backpack:GetChildren()) do
            if item:IsA("Tool") and (item.ToolTip == "Melee" or string.find(string.lower(item.Name), "combat")) then
                tool = item
                break
            end
        end
    end
    if not tool then
        tool = backpack:FindFirstChildOfClass("Tool")
    end

    if tool then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum:EquipTool(tool)
            return tool
        end
    end
    return equipped
end

local function getQuestData(level, seaNum)
    if seaNum == 1 then
        if level < 10 then
            return { QuestName = "BanditQuest1", QuestIndex = 1, Enemy = "Bandit",
                     NPCPos = Vector3.new(1059, 16, 1544), MobPos = Vector3.new(1145, 17, 1630) }
        elseif level < 15 then
            return { QuestName = "JungleQuest", QuestIndex = 1, Enemy = "Monkey",
                     NPCPos = Vector3.new(-1598, 37, 153), MobPos = Vector3.new(-1490, 40, 40) }
        elseif level < 30 then
            return { QuestName = "JungleQuest", QuestIndex = 2, Enemy = "Gorilla",
                     NPCPos = Vector3.new(-1598, 37, 153), MobPos = Vector3.new(-1237, 6, -486) }
        elseif level < 40 then
            return { QuestName = "BuggyQuest1", QuestIndex = 1, Enemy = "Pirate",
                     NPCPos = Vector3.new(-1141, 4, 3831), MobPos = Vector3.new(-1202, 4, 3915) }
        elseif level < 60 then
            return { QuestName = "BuggyQuest1", QuestIndex = 2, Enemy = "Brute",
                     NPCPos = Vector3.new(-1141, 4, 3831), MobPos = Vector3.new(-1145, 14, 4350) }
        else
            return { QuestName = "DesertQuest", QuestIndex = 1, Enemy = "Desert Bandit",
                     NPCPos = Vector3.new(894, 6, 4392), MobPos = Vector3.new(932, 7, 4484) }
        end
    elseif seaNum == 2 then
        if level < 725 then
            return { QuestName = "Area1Quest", QuestIndex = 1, Enemy = "Raider",
                     NPCPos = Vector3.new(-427, 73, 1836), MobPos = Vector3.new(-746, 39, 2390) }
        else
            return { QuestName = "Area1Quest", QuestIndex = 2, Enemy = "Mercenary",
                     NPCPos = Vector3.new(-427, 73, 1836), MobPos = Vector3.new(-972, 73, 1419) }
        end
    elseif seaNum == 3 then
        if level < 1525 then
            return { QuestName = "PiratePortQuest", QuestIndex = 1, Enemy = "Pirate Millionaire",
                     NPCPos = Vector3.new(-290, 44, 5580), MobPos = Vector3.new(-245, 47, 5584) }
        else
            return { QuestName = "PiratePortQuest", QuestIndex = 2, Enemy = "Pistol Billionaire",
                     NPCPos = Vector3.new(-290, 44, 5580), MobPos = Vector3.new(-187, 86, 6013) }
        end
    end
    return nil
end

--========================================================--
--          SMOOTH TWEEN + NOCLIP + NO-JITTER             --
--========================================================--
local currentTween = nil

local function stopTween()
    if currentTween then
        currentTween:Cancel()
        currentTween = nil
    end
end

local function moveTo(targetPos)
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end

    local dist = (root.Position - targetPos).Magnitude
    if dist < 4.5 then
        root.CFrame = CFrame.new(targetPos)
        return
    end

    stopTween()
    local duration = math.clamp(dist / math.max(getgenv().NghungConfig.TweenSpeed, 60), 0.08, 10)
    currentTween = TweenService:Create(
        root,
        TweenInfo.new(duration, Enum.EasingStyle.Linear),
        { CFrame = CFrame.new(targetPos) }
    )
    currentTween:Play()
end

RunService.Stepped:Connect(function()
    if getgenv().NghungConfig.AutoFarm then
        local char = player.Character
        if char then
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
            local root = char:FindFirstChild("HumanoidRootPart")
            if root then
                root.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            end
        end
    end
end)

--========================================================--
--   SỬA TRIỆT ĐỂ: KHÔNG HIỆN KHỐI XÁM RỐI, GOM & ĐÁNH XA   --
--========================================================--
local function findEnemies(enemyName)
    local enemies = workspace:FindFirstChild("Enemies")
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not enemies or not root then return nil, {} end

    local list = {}
    local closest, closestDist = nil, math.huge
    local targetLower = string.lower(enemyName)

    for _, mob in ipairs(enemies:GetChildren()) do
        local hum = mob:FindFirstChildOfClass("Humanoid")
        local mRoot = mob:FindFirstChild("HumanoidRootPart")
        if hum and mRoot and hum.Health > 0 then
            if string.find(string.lower(mob.Name), targetLower, 1, true) then
                table.insert(list, mob)
                local d = (root.Position - mRoot.Position).Magnitude
                if d < closestDist then
                    closestDist = d
                    closest = mob
                end
            end
        end
    end

    if not closest then
        for _, mob in ipairs(enemies:GetChildren()) do
            local hum = mob:FindFirstChildOfClass("Humanoid")
            local mRoot = mob:FindFirstChild("HumanoidRootPart")
            if hum and mRoot and hum.Health > 0 then
                local d = (root.Position - mRoot.Position).Magnitude
                if d < 350 then
                    table.insert(list, mob)
                    if d < closestDist then
                        closestDist = d
                        closest = mob
                    end
                end
            end
        end
    end

    return closest, list
end

-- Gom quái gọn quanh điểm đánh & giữ nguyên hình dáng (Transparency = 1, không hiện khối xám)
local function bringMobs(mobList, centerPos)
    if not getgenv().NghungConfig.BringMob then return end
    local count = 0
    for _, mob in ipairs(mobList) do
        local mRoot = mob:FindFirstChild("HumanoidRootPart")
        local hum = mob:FindFirstChildOfClass("Humanoid")
        if mRoot and hum and hum.Health > 0 then
            if (mRoot.Position - centerPos).Magnitude <= getgenv().NghungConfig.BringDistance then
                count = count + 1
                local angle = (count / math.max(#mobList, 1)) * math.pi * 2
                local offset = Vector3.new(math.cos(angle) * 3, -2, math.sin(angle) * 3)
                pcall(function()
                    mRoot.CFrame = CFrame.new(centerPos + offset)
                    mRoot.CanCollide = false
                    mRoot.Size = Vector3.new(10, 10, 10)
                    mRoot.Transparency = 1
                    hum.WalkSpeed = 0
                    hum.JumpPower = 0
                end)
            end
        end
    end
end

-- Đấm nhanh + đấm xa: kích hoạt tool, click chuột/chạm & gửi hit vào toàn bộ quái trong tầm ReachRadius
local function doFastAttack(mobList)
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not char or not root then return end

    local tool = equipWeapon(getgenv().NghungConfig.WeaponType)
    if not tool then return end

    pcall(function()
        tool:Activate()
    end)

    pcall(function()
        VirtualUser:CaptureController()
        VirtualUser:ClickButton1(Vector2.new(640, 360), workspace.CurrentCamera.CFrame)
    end)

    -- Gửi hit tới các quái trong tầm đánh xa (ReachRadius)
    pcall(function()
        local modules = ReplicatedStorage:FindFirstChild("Modules")
        local net = modules and modules:FindFirstChild("Net")
        if net then
            local regAttack = net:FindFirstChild("RE/RegisterAttack")
            local regHit = net:FindFirstChild("RE/RegisterHit")
            if regAttack then
                regAttack:FireServer(0)
            end
            if regHit and mobList then
                local hits = {}
                for _, mob in ipairs(mobList) do
                    local mRoot = mob:FindFirstChild("HumanoidRootPart")
                    local hum = mob:FindFirstChildOfClass("Humanoid")
                    if mRoot and hum and hum.Health > 0 then
                        if (mRoot.Position - root.Position).Magnitude <= getgenv().NghungConfig.ReachRadius then
                            table.insert(hits, { mob, mRoot })
                        end
                    end
                end
                if #hits > 0 then
                    regHit:FireServer(hits[1][2], hits)
                end
            end
        end
    end)
end

--========================================================--
--         SIÊU NÂNG CẤP GIAO DIỆN (GLASS PRO UI)          --
--========================================================--
local guiParent = pcall(function() return CoreGui.Name end) and CoreGui or playerGui
for _, name in ipairs({ "NghungHubUI", "NghungHubV2", "NghungHubV3", "NghungHubV4" }) do
    local old = guiParent:FindFirstChild(name)
    if old then old:Destroy() end
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NghungHubV4"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = guiParent

-- Nút nổi gọn gàng ở góc trên bên trái, không che nội dung
local ToggleBubble = Instance.new("TextButton")
ToggleBubble.Size = UDim2.new(0, 44, 0, 44)
ToggleBubble.Position = UDim2.new(0, 12, 0.22, 0)
ToggleBubble.BackgroundColor3 = Color3.fromRGB(18, 22, 34)
ToggleBubble.Text = "NH"
ToggleBubble.TextColor3 = Color3.fromRGB(125, 180, 255)
ToggleBubble.Font = Enum.Font.GothamBlack
ToggleBubble.TextSize = 14
ToggleBubble.Active = true
ToggleBubble.Draggable = true
ToggleBubble.Visible = false
ToggleBubble.Parent = ScreenGui
Instance.new("UICorner", ToggleBubble).CornerRadius = UDim.new(1, 0)
local bStroke = Instance.new("UIStroke", ToggleBubble)
bStroke.Color = Color3.fromRGB(95, 155, 255)
bStroke.Thickness = 1.8

-- Cửa sổ chính (gọn, sắc nét, có gradient & viền tinh tế)
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 460, 0, 275)
Main.Position = UDim2.new(0.5, -230, 0.5, -137)
Main.BackgroundColor3 = Color3.fromRGB(14, 17, 25)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 14)

local grad = Instance.new("UIGradient", Main)
grad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(18, 22, 34)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 14, 21))
})
grad.Rotation = 135

local mStroke = Instance.new("UIStroke", Main)
mStroke.Color = Color3.fromRGB(85, 140, 255)
mStroke.Thickness = 1.4
mStroke.Transparency = 0.45

-- Top Bar
local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 38)
TopBar.BackgroundColor3 = Color3.fromRGB(22, 27, 42)
TopBar.BackgroundTransparency = 0.25
TopBar.BorderSizePixel = 0
TopBar.Parent = Main
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 14)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -100, 1, 0)
Title.Position = UDim2.new(0, 14, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "NGHUNG HUB V4  •  PRO EDITION"
Title.TextColor3 = Color3.fromRGB(238, 244, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 13
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 26, 0, 26)
MinBtn.Position = UDim2.new(1, -62, 0.5, -13)
MinBtn.BackgroundColor3 = Color3.fromRGB(38, 46, 68)
MinBtn.Text = "—"
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 11
MinBtn.Parent = TopBar
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 7)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 26, 0, 26)
CloseBtn.Position = UDim2.new(1, -32, 0.5, -13)
CloseBtn.BackgroundColor3 = Color3.fromRGB(210, 62, 76)
CloseBtn.Text = "×"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 15
CloseBtn.Parent = TopBar
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 7)

MinBtn.MouseButton1Click:Connect(function()
    Main.Visible = false
    ToggleBubble.Visible = true
end)
ToggleBubble.MouseButton1Click:Connect(function()
    Main.Visible = true
    ToggleBubble.Visible = false
end)
CloseBtn.MouseButton1Click:Connect(function()
    getgenv().NghungConfig.AutoFarm = false
    getgenv().NghungConfig.AutoStats = false
    stopTween()
    ScreenGui:Destroy()
end)

-- Sidebar + Page
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 114, 1, -72)
Sidebar.Position = UDim2.new(0, 10, 0, 44)
Sidebar.BackgroundColor3 = Color3.fromRGB(19, 23, 35)
Sidebar.BackgroundTransparency = 0.25
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 10)
local sLayout = Instance.new("UIListLayout", Sidebar)
sLayout.Padding = UDim.new(0, 6)
sLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
local sPad = Instance.new("UIPadding", Sidebar)
sPad.PaddingTop = UDim.new(0, 8)

local PageArea = Instance.new("Frame")
PageArea.Size = UDim2.new(1, -142, 1, -72)
PageArea.Position = UDim2.new(0, 132, 0, 44)
PageArea.BackgroundTransparency = 1
PageArea.Parent = Main

local StatusBar = Instance.new("TextLabel")
StatusBar.Size = UDim2.new(1, -20, 0, 22)
StatusBar.Position = UDim2.new(0, 10, 1, -26)
StatusBar.BackgroundColor3 = Color3.fromRGB(20, 24, 36)
StatusBar.TextColor3 = Color3.fromRGB(155, 192, 255)
StatusBar.Font = Enum.Font.GothamMedium
StatusBar.TextSize = 11
StatusBar.Text = "Sẵn sàng..."
StatusBar.Parent = Main
Instance.new("UICorner", StatusBar).CornerRadius = UDim.new(0, 6)

local pages, tabBtns = {}, {}

local function makeTab(name)
    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.ScrollBarImageColor3 = Color3.fromRGB(95, 150, 255)
    page.CanvasSize = UDim2.new(0, 0, 0, 240)
    page.Visible = false
    page.Parent = PageArea
    Instance.new("UIListLayout", page).Padding = UDim.new(0, 7)

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -12, 0, 32)
    btn.BackgroundColor3 = Color3.fromRGB(28, 34, 50)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(190, 205, 230)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 12
    btn.Parent = Sidebar
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

    btn.MouseButton1Click:Connect(function()
        for _, p in pairs(pages) do p.Visible = false end
        for _, b in pairs(tabBtns) do
            b.BackgroundColor3 = Color3.fromRGB(28, 34, 50)
            b.TextColor3 = Color3.fromRGB(190, 205, 230)
        end
        page.Visible = true
        btn.BackgroundColor3 = Color3.fromRGB(65, 122, 245)
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    end)

    pages[name] = page
    tabBtns[name] = btn
    return page
end

local function makeToggle(parent, text, defaultVal, cb)
    local state = defaultVal
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -4, 0, 38)
    row.BackgroundColor3 = Color3.fromRGB(24, 29, 43)
    row.BorderSizePixel = 0
    row.Parent = parent
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -70, 1, 0)
    lbl.Position = UDim2.new(0, 12, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(232, 238, 250)
    lbl.Font = Enum.Font.GothamMedium
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    local sw = Instance.new("TextButton")
    sw.Size = UDim2.new(0, 50, 0, 24)
    sw.Position = UDim2.new(1, -60, 0.5, -12)
    sw.BackgroundColor3 = state and Color3.fromRGB(46, 185, 115) or Color3.fromRGB(58, 66, 86)
    sw.Text = state and "ON" or "OFF"
    sw.TextColor3 = Color3.fromRGB(255, 255, 255)
    sw.Font = Enum.Font.GothamBold
    sw.TextSize = 11
    sw.Parent = row
    Instance.new("UICorner", sw).CornerRadius = UDim.new(0, 6)

    sw.MouseButton1Click:Connect(function()
        state = not state
        TweenService:Create(sw, TweenInfo.new(0.14), {
            BackgroundColor3 = state and Color3.fromRGB(46, 185, 115) or Color3.fromRGB(58, 66, 86)
        }):Play()
        sw.Text = state and "ON" or "OFF"
        cb(state)
    end)
end

local function makeCycleBtn(parent, prefix, options, currentIdx, cb)
    local idx = currentIdx
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -4, 0, 36)
    btn.BackgroundColor3 = Color3.fromRGB(30, 37, 56)
    btn.Text = prefix .. ": " .. tostring(options[idx]) .. "  ↻"
    btn.TextColor3 = Color3.fromRGB(195, 218, 255)
    btn.Font = Enum.Font.GothamMedium
    btn.TextSize = 12
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

    btn.MouseButton1Click:Connect(function()
        idx = (idx % #options) + 1
        btn.Text = prefix .. ": " .. tostring(options[idx]) .. "  ↻"
        cb(options[idx])
    end)
end

local farmTab = makeTab("Auto Farm")
local combatTab = makeTab("Combat")
local statsTab = makeTab("Stats")

makeToggle(farmTab, "Auto Farm Level", getgenv().NghungConfig.AutoFarm, function(v)
    getgenv().NghungConfig.AutoFarm = v
    if not v then stopTween() end
end)
makeToggle(farmTab, "Auto Accept Quest", getgenv().NghungConfig.AutoAcceptQuest, function(v)
    getgenv().NghungConfig.AutoAcceptQuest = v
end)
makeToggle(farmTab, "Bring Mob (Gom quái)", getgenv().NghungConfig.BringMob, function(v)
    getgenv().NghungConfig.BringMob = v
end)

makeToggle(combatTab, "Fast Attack & Reach", getgenv().NghungConfig.FastAttack, function(v)
    getgenv().NghungConfig.FastAttack = v
end)
makeCycleBtn(combatTab, "Tầm đánh xa (Reach)", { 30, 45, 65, 85 }, 2, function(val)
    getgenv().NghungConfig.ReachRadius = val
end)
makeCycleBtn(combatTab, "Độ cao bay", { 6, 8, 12, 16 }, 2, function(val)
    getgenv().NghungConfig.FarmHeight = val
end)

makeToggle(statsTab, "Auto Stats", getgenv().NghungConfig.AutoStats, function(v)
    getgenv().NghungConfig.AutoStats = v
end)
makeCycleBtn(statsTab, "Ưu tiên điểm", { "Melee", "Defense", "Sword", "Gun", "Demon Fruit" }, 1, function(val)
    getgenv().NghungConfig.StatPriority = val
end)

pages["Auto Farm"].Visible = true
tabBtns["Auto Farm"].BackgroundColor3 = Color3.fromRGB(65, 122, 245)
tabBtns["Auto Farm"].TextColor3 = Color3.fromRGB(255, 255, 255)

--========================================================--
--                   AUTOMATION LOOPS                     --
--========================================================--
task.spawn(function()
    while task.wait(0.8) do
        if getgenv().NghungConfig.AutoStats then
            local pts = getStatPoints()
            local commF = getCommF()
            if pts > 0 and commF then
                pcall(function()
                    commF:InvokeServer("AddPoint", getgenv().NghungConfig.StatPriority, math.min(pts, getgenv().NghungConfig.StatAmount))
                end)
            end
        end
    end
end)

local activeMobList = {}

task.spawn(function()
    while task.wait(getgenv().NghungConfig.AttackCooldown) do
        if getgenv().NghungConfig.AutoFarm and getgenv().NghungConfig.FastAttack and #activeMobList > 0 then
            doFastAttack(activeMobList)
        end
    end
end)

task.spawn(function()
    while task.wait(0.2) do
        local seaNum, seaName = getCurrentSea()
        local level = getLevel()

        if not getgenv().NghungConfig.AutoFarm then
            activeMobList = {}
            StatusBar.Text = string.format("%s | Lv.%d | Points: %d | Tạm dừng", seaName, level, getStatPoints())
        else
            local q = getQuestData(level, seaNum)
            if not q then
                StatusBar.Text = "Chưa có nhiệm vụ cho Sea này"
            else
                local questActive = hasActiveQuest()
                if getgenv().NghungConfig.AutoAcceptQuest and not questActive then
                    activeMobList = {}
                    StatusBar.Text = "Đang bay nhận NV: " .. q.QuestName
                    moveTo(q.NPCPos + Vector3.new(0, 3, 0))
                    local char = player.Character
                    local root = char and char:FindFirstChild("HumanoidRootPart")
                    if root and (root.Position - q.NPCPos).Magnitude < 20 then
                        local commF = getCommF()
                        if commF then
                            pcall(function()
                                commF:InvokeServer("StartQuest", q.QuestName, q.QuestIndex)
                            end)
                        end
                        task.wait(0.7)
                    end
                else
                    local target, mobList = findEnemies(q.Enemy)
                    if target and target:FindFirstChild("HumanoidRootPart") then
                        activeMobList = mobList
                        local mobPos = target.HumanoidRootPart.Position
                        bringMobs(mobList, mobPos)
                        moveTo(mobPos + Vector3.new(0, getgenv().NghungConfig.FarmHeight, 0))
                        equipWeapon(getgenv().NghungConfig.WeaponType)
                        StatusBar.Text = string.format("Đang farm: %s (%d quái)", target.Name, #mobList)
                    else
                        activeMobList = {}
                        StatusBar.Text = "Đang bay tới bãi: " .. q.Enemy
                        moveTo(q.MobPos + Vector3.new(0, getgenv().NghungConfig.FarmHeight, 0))
                    end
                end
            end
        end
    end
end)

print("[NGHUNG HUB V4] Ready!")
