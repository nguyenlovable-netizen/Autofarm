--========================================================--
--         NGHUNG HUB V3 | BLOX FRUITS AUTO FARM          --
--  Super Fix: Quest Detect (VN/EN), Always Find Mob,     --
--             Force Attack + Bring Mob + Safe Tween      --
--========================================================--

if not game:IsLoaded() then
    game.Loaded:Wait()
end

-- Services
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
    task.wait(0.5)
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
    FarmHeight = 10,
    TweenSpeed = 280,
    WeaponType = "Combat",
    BringDistance = 300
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

-- SỬA TRIỆT ĐỂ: Kiểm tra nhiệm vụ dựa trên toàn bộ PlayerGui (cả tiếng Việt lẫn tiếng Anh)
local function hasActiveQuest()
    local mainGui = playerGui:FindFirstChild("Main")
    if mainGui then
        local q = mainGui:FindFirstChild("Quest")
        if q and q.Visible then return true end
    end

    -- Quét tất cả TextLabel đang hiện trên màn hình (như "0/5", "1/5", "Đánh bại...", "Nhiệm vụ")
    for _, obj in ipairs(playerGui:GetDescendants()) do
        if obj:IsA("TextLabel") and obj.Visible and obj.Text and obj.Text ~= "" then
            local t = obj.Text
            if string.match(t, "%(%d+/%d+%)") then
                return true
            end
        end
    end
    return false
end

-- Tự trang bị Melee / Combat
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

-- Bảng nhiệm vụ theo Level & Sea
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
    if dist < 5 then
        root.CFrame = CFrame.new(targetPos)
        return
    end

    stopTween()
    local duration = math.clamp(dist / math.max(getgenv().NghungConfig.TweenSpeed, 60), 0.1, 10)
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
--   SỬA TRIỆT ĐỂ: TÌM QUÁI (CẢ KHÔNG KHỚP TÊN) & GOM     --
--========================================================--
local function findEnemies(enemyName)
    local enemies = workspace:FindFirstChild("Enemies")
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not enemies or not root then return nil, {} end

    local list = {}
    local closest, closestDist = nil, math.huge
    local targetLower = string.lower(enemyName)

    -- Ưu tiên 1: Tìm đúng tên hoặc tên chứa từ khóa (vd: "Bandit")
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

    -- Ưu tiên 2 (Fallback): Nếu không khớp tên, lấy con quái gần nhất bất kỳ trong Workspace.Enemies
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

local function bringMobs(mobList, centerPos)
    if not getgenv().NghungConfig.BringMob then return end
    for _, mob in ipairs(mobList) do
        local mRoot = mob:FindFirstChild("HumanoidRootPart")
        local hum = mob:FindFirstChildOfClass("Humanoid")
        if mRoot and hum and hum.Health > 0 then
            if (mRoot.Position - centerPos).Magnitude <= getgenv().NghungConfig.BringDistance then
                pcall(function()
                    mRoot.CFrame = CFrame.new(centerPos)
                    mRoot.CanCollide = false
                    mRoot.Size = Vector3.new(14, 14, 14)
                    mRoot.Transparency = 0.85
                    hum.WalkSpeed = 0
                    hum.JumpPower = 0
                end)
            end
        end
    end
end

-- SỬA TRIỆT ĐỂ: Tấn công đa lớp (Tool:Activate + VirtualUser + Net RegisterAttack/Hit)
local function doFastAttack(targetMob)
    local char = player.Character
    if not char then return end
    local tool = equipWeapon(getgenv().NghungConfig.WeaponType)
    if tool then
        pcall(function() tool:Activate() end)
    end

    -- Click ảo giữa màn hình
    pcall(function()
        local cam = workspace.CurrentCamera
        local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
        VirtualUser:CaptureController()
        VirtualUser:Button1Down(Vector2.new(vp.X / 2, vp.Y / 2), cam.CFrame)
        task.wait(0.02)
        VirtualUser:Button1Up(Vector2.new(vp.X / 2, vp.Y / 2), cam.CFrame)
    end)

    -- Gọi Net Remote cho Blox Fruits v30+
    pcall(function()
        local modules = ReplicatedStorage:FindFirstChild("Modules")
        local net = modules and modules:FindFirstChild("Net")
        if net then
            local regAttack = net:FindFirstChild("RE/RegisterAttack")
            local regHit = net:FindFirstChild("RE/RegisterHit")
            if regAttack then regAttack:FireServer(0) end
            if regHit and targetMob then
                local hitPart = targetMob:FindFirstChild("HumanoidRootPart") or targetMob:FindFirstChild("Head")
                if hitPart then
                    regHit:FireServer(hitPart, {})
                end
            end
        end
    end)
end

--========================================================--
--            MODERN PROFESSIONAL UI (V3)                 --
--========================================================--
local guiParent = pcall(function() return CoreGui.Name end) and CoreGui or playerGui
for _, name in ipairs({ "NghungHubV2", "NghungHubV3", "NghungHubUI" }) do
    local old = guiParent:FindFirstChild(name)
    if old then old:Destroy() end
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NghungHubV3"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = guiParent

local OpenIcon = Instance.new("TextButton")
OpenIcon.Size = UDim2.new(0, 48, 0, 48)
OpenIcon.Position = UDim2.new(0, 14, 0.35, 0)
OpenIcon.BackgroundColor3 = Color3.fromRGB(22, 26, 38)
OpenIcon.Text = "NH"
OpenIcon.TextColor3 = Color3.fromRGB(110, 165, 255)
OpenIcon.Font = Enum.Font.GothamBlack
OpenIcon.TextSize = 15
OpenIcon.Active = true
OpenIcon.Draggable = true
OpenIcon.Visible = false
OpenIcon.Parent = ScreenGui
Instance.new("UICorner", OpenIcon).CornerRadius = UDim.new(1, 0)
local iconStroke = Instance.new("UIStroke", OpenIcon)
iconStroke.Color = Color3.fromRGB(90, 145, 255)
iconStroke.Thickness = 2

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 480, 0, 290)
Main.Position = UDim2.new(0.5, -240, 0.5, -145)
Main.BackgroundColor3 = Color3.fromRGB(15, 17, 24)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 14)
local mainStroke = Instance.new("UIStroke", Main)
mainStroke.Color = Color3.fromRGB(70, 115, 220)
mainStroke.Thickness = 1.5
mainStroke.Transparency = 0.4

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 40)
Header.BackgroundColor3 = Color3.fromRGB(21, 24, 34)
Header.BorderSizePixel = 0
Header.Parent = Main
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 14)

local Brand = Instance.new("TextLabel")
Brand.Size = UDim2.new(1, -110, 1, 0)
Brand.Position = UDim2.new(0, 16, 0, 0)
Brand.BackgroundTransparency = 1
Brand.Text = "NGHUNG HUB V3  |  BLOX FRUITS"
Brand.TextColor3 = Color3.fromRGB(235, 242, 255)
Brand.Font = Enum.Font.GothamBold
Brand.TextSize = 13
Brand.TextXAlignment = Enum.TextXAlignment.Left
Brand.Parent = Header

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 28, 0, 28)
MinBtn.Position = UDim2.new(1, -68, 0.5, -14)
MinBtn.BackgroundColor3 = Color3.fromRGB(36, 42, 58)
MinBtn.Text = "—"
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 12
MinBtn.Parent = Header
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 8)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -34, 0.5, -14)
CloseBtn.BackgroundColor3 = Color3.fromRGB(205, 65, 75)
CloseBtn.Text = "×"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 16
CloseBtn.Parent = Header
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 8)

MinBtn.MouseButton1Click:Connect(function()
    Main.Visible = false
    OpenIcon.Visible = true
end)
OpenIcon.MouseButton1Click:Connect(function()
    Main.Visible = true
    OpenIcon.Visible = false
end)
CloseBtn.MouseButton1Click:Connect(function()
    getgenv().NghungConfig.AutoFarm = false
    getgenv().NghungConfig.AutoStats = false
    stopTween()
    ScreenGui:Destroy()
end)

local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 118, 1, -76)
Sidebar.Position = UDim2.new(0, 10, 0, 48)
Sidebar.BackgroundColor3 = Color3.fromRGB(20, 23, 32)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 10)
local sideLayout = Instance.new("UIListLayout", Sidebar)
sideLayout.Padding = UDim.new(0, 6)
sideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
local sidePad = Instance.new("UIPadding", Sidebar)
sidePad.PaddingTop = UDim.new(0, 8)

local PageHolder = Instance.new("Frame")
PageHolder.Size = UDim2.new(1, -148, 1, -76)
PageHolder.Position = UDim2.new(0, 138, 0, 48)
PageHolder.BackgroundTransparency = 1
PageHolder.Parent = Main

local StatusBar = Instance.new("TextLabel")
StatusBar.Size = UDim2.new(1, -20, 0, 22)
StatusBar.Position = UDim2.new(0, 10, 1, -26)
StatusBar.BackgroundColor3 = Color3.fromRGB(20, 23, 32)
StatusBar.TextColor3 = Color3.fromRGB(150, 185, 245)
StatusBar.Font = Enum.Font.Gotham
StatusBar.TextSize = 11
StatusBar.Text = "Sẵn sàng..."
StatusBar.Parent = Main
Instance.new("UICorner", StatusBar).CornerRadius = UDim.new(0, 6)

local pages, tabButtons = {}, {}

local function createTab(name)
    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.ScrollBarImageColor3 = Color3.fromRGB(80, 135, 255)
    page.CanvasSize = UDim2.new(0, 0, 0, 260)
    page.Visible = false
    page.Parent = PageHolder
    Instance.new("UIListLayout", page).Padding = UDim.new(0, 7)

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -14, 0, 32)
    btn.BackgroundColor3 = Color3.fromRGB(28, 32, 46)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(190, 200, 220)
    btn.Font = Enum.Font.GothamMedium
    btn.TextSize = 12
    btn.Parent = Sidebar
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

    btn.MouseButton1Click:Connect(function()
        for _, p in pairs(pages) do p.Visible = false end
        for _, b in pairs(tabButtons) do
            b.BackgroundColor3 = Color3.fromRGB(28, 32, 46)
            b.TextColor3 = Color3.fromRGB(190, 200, 220)
        end
        page.Visible = true
        btn.BackgroundColor3 = Color3.fromRGB(58, 108, 220)
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    end)

    pages[name] = page
    tabButtons[name] = btn
    return page
end

local function addToggle(parent, labelText, initial, callback)
    local state = initial
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -6, 0, 38)
    row.BackgroundColor3 = Color3.fromRGB(23, 27, 38)
    row.BorderSizePixel = 0
    row.Parent = parent
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -72, 1, 0)
    lbl.Position = UDim2.new(0, 12, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = labelText
    lbl.TextColor3 = Color3.fromRGB(228, 234, 248)
    lbl.Font = Enum.Font.GothamMedium
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 52, 0, 24)
    btn.Position = UDim2.new(1, -62, 0.5, -12)
    btn.BackgroundColor3 = state and Color3.fromRGB(52, 175, 110) or Color3.fromRGB(56, 62, 80)
    btn.Text = state and "ON" or "OFF"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.Parent = row
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

    btn.MouseButton1Click:Connect(function()
        state = not state
        TweenService:Create(btn, TweenInfo.new(0.15), {
            BackgroundColor3 = state and Color3.fromRGB(52, 175, 110) or Color3.fromRGB(56, 62, 80)
        }):Play()
        btn.Text = state and "ON" or "OFF"
        callback(state)
    end)
end

local farmTab = createTab("Auto Farm")
local combatTab = createTab("Combat")
local statsTab = createTab("Stats")

addToggle(farmTab, "Auto Farm Level (Nhận Q + Đánh)", getgenv().NghungConfig.AutoFarm, function(v)
    getgenv().NghungConfig.AutoFarm = v
    if not v then stopTween() end
end)
addToggle(farmTab, "Auto Accept Quest (Tự nhận NV)", getgenv().NghungConfig.AutoAcceptQuest, function(v)
    getgenv().NghungConfig.AutoAcceptQuest = v
end)
addToggle(farmTab, "Bring Mob (Gom quái lại gần)", getgenv().NghungConfig.BringMob, function(v)
    getgenv().NghungConfig.BringMob = v
end)

addToggle(combatTab, "Fast Attack (Đấm nhanh + Đấm xa)", getgenv().NghungConfig.FastAttack, function(v)
    getgenv().NghungConfig.FastAttack = v
end)
local rangeBtn = Instance.new("TextButton")
rangeBtn.Size = UDim2.new(1, -6, 0, 36)
rangeBtn.BackgroundColor3 = Color3.fromRGB(30, 36, 52)
rangeBtn.Text = "Độ cao bay trên quái: 10 (bấm đổi)"
rangeBtn.TextColor3 = Color3.fromRGB(190, 212, 255)
rangeBtn.Font = Enum.Font.GothamMedium
rangeBtn.TextSize = 12
rangeBtn.Parent = combatTab
Instance.new("UICorner", rangeBtn).CornerRadius = UDim.new(0, 8)
local heights = { 8, 10, 14, 18 }
local hIdx = 2
rangeBtn.MouseButton1Click:Connect(function()
    hIdx = (hIdx % #heights) + 1
    getgenv().NghungConfig.FarmHeight = heights[hIdx]
    rangeBtn.Text = "Độ cao bay trên quái: " .. heights[hIdx] .. " (bấm đổi)"
end)

addToggle(statsTab, "Auto Stats (Tự cộng điểm)", getgenv().NghungConfig.AutoStats, function(v)
    getgenv().NghungConfig.AutoStats = v
end)
local statOrder = { "Melee", "Defense", "Sword", "Gun", "Demon Fruit" }
local sIdx = 1
local statBtn = Instance.new("TextButton")
statBtn.Size = UDim2.new(1, -6, 0, 36)
statBtn.BackgroundColor3 = Color3.fromRGB(30, 36, 52)
statBtn.Text = "Ưu tiên: Melee (bấm để đổi)"
statBtn.TextColor3 = Color3.fromRGB(190, 212, 255)
statBtn.Font = Enum.Font.GothamMedium
statBtn.TextSize = 12
statBtn.Parent = statsTab
Instance.new("UICorner", statBtn).CornerRadius = UDim.new(0, 8)
statBtn.MouseButton1Click:Connect(function()
    sIdx = (sIdx % #statOrder) + 1
    getgenv().NghungConfig.StatPriority = statOrder[sIdx]
    statBtn.Text = "Ưu tiên: " .. statOrder[sIdx] .. " (bấm để đổi)"
end)

pages["Auto Farm"].Visible = true
tabButtons["Auto Farm"].BackgroundColor3 = Color3.fromRGB(58, 108, 220)
tabButtons["Auto Farm"].TextColor3 = Color3.fromRGB(255, 255, 255)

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

local currentTargetMob = nil

-- Loop Attack riêng biệt: chạy mỗi 0.1s khi đang AutoFarm và có mục tiêu
task.spawn(function()
    while task.wait(0.1) do
        if getgenv().NghungConfig.AutoFarm and getgenv().NghungConfig.FastAttack and currentTargetMob then
            doFastAttack(currentTargetMob)
        end
    end
end)

-- Main Loop: Kiểm tra NV (tiếng Việt/Anh) -> Bay nhận NV -> Bay & gom quái -> Đấm
task.spawn(function()
    while task.wait(0.2) do
        local seaNum, seaName = getCurrentSea()
        local level = getLevel()

        if not getgenv().NghungConfig.AutoFarm then
            currentTargetMob = nil
            StatusBar.Text = string.format("%s | Lv.%d | Points: %d | Tạm dừng", seaName, level, getStatPoints())
        else
            local q = getQuestData(level, seaNum)
            if not q then
                StatusBar.Text = "Chưa có nhiệm vụ cho Sea này"
            else
                local questActive = hasActiveQuest()
                if getgenv().NghungConfig.AutoAcceptQuest and not questActive then
                    currentTargetMob = nil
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
                        task.wait(0.8)
                    end
                else
                    local target, mobList = findEnemies(q.Enemy)
                    if target and target:FindFirstChild("HumanoidRootPart") then
                        currentTargetMob = target
                        local mobPos = target.HumanoidRootPart.Position
                        bringMobs(mobList, mobPos)
                        moveTo(mobPos + Vector3.new(0, getgenv().NghungConfig.FarmHeight, 0))
                        equipWeapon(getgenv().NghungConfig.WeaponType)
                        StatusBar.Text = string.format("Đang đánh: %s (%d con)", target.Name, #mobList)
                    else
                        currentTargetMob = nil
                        StatusBar.Text = "Đang bay tới bãi quái: " .. q.Enemy
                        moveTo(q.MobPos + Vector3.new(0, getgenv().NghungConfig.FarmHeight, 0))
                    end
                end
            end
        end
    end
end)

print("[NGHUNG HUB V3] Loaded!")
