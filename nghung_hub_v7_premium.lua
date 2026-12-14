--========================================================--
--          NGHUNG HUB BY NGHUNG [PREMIUM] - V7           --
--   Fixed: Quest Reset/New Quest By Lv, Hitbox/Attack,   --
--          Smooth Loop & Clean Idle State                --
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
    task.wait(0.25)
    VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
end)

--========================================================--
--                    CONFIGURATION                       --
--========================================================--
getgenv().NghungConfig = {
    AutoFarm = false,
    AutoAcceptQuest = true,
    AutoStats = false,
    StatPriority = "Melee",
    StatAmount = 3,
    FastAttack = true,
    BringMob = true,
    AttackCooldown = 0.08,
    ReachRadius = 65,
    FarmHeight = 8.5,
    TweenSpeed = 320,
    WeaponType = "Combat",
    BringDistance = 260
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
    return level and tonumber(level.Value) or 1
end

local function getStatPoints()
    local data = player:FindFirstChild("Data")
    local points = data and data:FindFirstChild("Points")
    return points and tonumber(points.Value) or 0
end

local function getCommF()
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    return remotes and remotes:FindFirstChild("CommF_") or nil
end

-- Kiểm tra chính xác nhiệm vụ đang chạy + đã hoàn thành đủ số lượng chưa
local function getQuestProgressStatus()
    local mainGui = playerGui:FindFirstChild("Main")
    local questFrame = mainGui and mainGui:FindFirstChild("Quest")
    if not questFrame or not questFrame:IsA("GuiObject") or not questFrame.Visible then
        return false, false
    end

    local foundCounter = false
    local isCompleted = false

    for _, obj in ipairs(questFrame:GetDescendants()) do
        if obj:IsA("TextLabel") and obj.Visible and typeof(obj.Text) == "string" then
            local cur, req = string.match(obj.Text, "(%d+)%s*/%s*(%d+)")
            if cur and req then
                foundCounter = true
                if tonumber(cur) >= tonumber(req) and tonumber(req) > 0 then
                    isCompleted = true
                end
            end
        end
    end

    if foundCounter then
        return true, isCompleted
    end

    return true, false
end

local function equipWeapon(preferredName)
    local char = player.Character
    local backpack = player:FindFirstChild("Backpack")
    if not char or not backpack then return nil end

    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return nil end

    local equipped = char:FindFirstChildOfClass("Tool")
    if equipped and equipped.Parent == char then
        return equipped
    end

    local tool = backpack:FindFirstChild(preferredName)
    if not tool then
        for _, item in ipairs(backpack:GetChildren()) do
            if item:IsA("Tool") and (item.ToolTip == "Melee" or string.find(string.lower(item.Name), "combat") or string.find(string.lower(item.Name), "fighting")) then
                tool = item
                break
            end
        end
    end
    if not tool then
        tool = backpack:FindFirstChildOfClass("Tool")
    end

    if tool then
        pcall(function()
            hum:EquipTool(tool)
        end)
        return tool
    end
    return nil
end

-- Xác định nhiệm vụ theo từng mốc Level
local function getQuestData(level, seaNum)
    if seaNum == 1 then
        if level < 10 then
            return { QuestName = "BanditQuest1", QuestIndex = 1, Enemy = "Bandit", MinLv = 1, MaxLv = 9,
                     NPCPos = Vector3.new(1059, 16, 1544), MobPos = Vector3.new(1145, 17, 1630) }
        elseif level < 15 then
            return { QuestName = "JungleQuest", QuestIndex = 1, Enemy = "Monkey", MinLv = 10, MaxLv = 14,
                     NPCPos = Vector3.new(-1598, 37, 153), MobPos = Vector3.new(-1490, 40, 40) }
        elseif level < 30 then
            return { QuestName = "JungleQuest", QuestIndex = 2, Enemy = "Gorilla", MinLv = 15, MaxLv = 29,
                     NPCPos = Vector3.new(-1598, 37, 153), MobPos = Vector3.new(-1237, 6, -486) }
        elseif level < 40 then
            return { QuestName = "BuggyQuest1", QuestIndex = 1, Enemy = "Pirate", MinLv = 30, MaxLv = 39,
                     NPCPos = Vector3.new(-1141, 4, 3831), MobPos = Vector3.new(-1202, 4, 3915) }
        elseif level < 60 then
            return { QuestName = "BuggyQuest1", QuestIndex = 2, Enemy = "Brute", MinLv = 40, MaxLv = 59,
                     NPCPos = Vector3.new(-1141, 4, 3831), MobPos = Vector3.new(-1145, 14, 4350) }
        elseif level < 75 then
            return { QuestName = "DesertQuest", QuestIndex = 1, Enemy = "Desert Bandit", MinLv = 60, MaxLv = 74,
                     NPCPos = Vector3.new(894, 6, 4392), MobPos = Vector3.new(932, 7, 4484) }
        elseif level < 90 then
            return { QuestName = "DesertQuest", QuestIndex = 2, Enemy = "Desert Officer", MinLv = 75, MaxLv = 89,
                     NPCPos = Vector3.new(894, 6, 4392), MobPos = Vector3.new(1572, 10, 4373) }
        elseif level < 100 then
            return { QuestName = "SnowQuest", QuestIndex = 1, Enemy = "Snow Bandit", MinLv = 90, MaxLv = 99,
                     NPCPos = Vector3.new(1389, 87, -1298), MobPos = Vector3.new(1354, 87, -1447) }
        else
            return { QuestName = "SnowQuest", QuestIndex = 2, Enemy = "Snowman", MinLv = 100, MaxLv = 119,
                     NPCPos = Vector3.new(1389, 87, -1298), MobPos = Vector3.new(1201, 145, -1442) }
        end
    elseif seaNum == 2 then
        if level < 725 then
            return { QuestName = "Area1Quest", QuestIndex = 1, Enemy = "Raider", MinLv = 700, MaxLv = 724,
                     NPCPos = Vector3.new(-427, 73, 1836), MobPos = Vector3.new(-746, 39, 2390) }
        else
            return { QuestName = "Area1Quest", QuestIndex = 2, Enemy = "Mercenary", MinLv = 725, MaxLv = 774,
                     NPCPos = Vector3.new(-427, 73, 1836), MobPos = Vector3.new(-972, 73, 1419) }
        end
    elseif seaNum == 3 then
        if level < 1525 then
            return { QuestName = "PiratePortQuest", QuestIndex = 1, Enemy = "Pirate Millionaire", MinLv = 1500, MaxLv = 1524,
                     NPCPos = Vector3.new(-290, 44, 5580), MobPos = Vector3.new(-245, 47, 5584) }
        else
            return { QuestName = "PiratePortQuest", QuestIndex = 2, Enemy = "Pistol Billionaire", MinLv = 1525, MaxLv = 1574,
                     NPCPos = Vector3.new(-290, 44, 5580), MobPos = Vector3.new(-187, 86, 6013) }
        end
    end
    return nil
end

--========================================================--
--          SMOOTH TWEEN + SAFE NOCLIP                    --
--========================================================--
local currentTween = nil
local currentGoalPos = nil

local function stopTween()
    currentGoalPos = nil
    if currentTween then
        pcall(function()
            currentTween:Cancel()
        end)
        currentTween = nil
    end
end

local function holdPosition()
    stopTween()
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if root then
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
    end
end

local function moveTo(targetPos)
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end

    local dist = (root.Position - targetPos).Magnitude
    if dist < 4 then
        stopTween()
        root.CFrame = CFrame.new(targetPos)
        root.AssemblyLinearVelocity = Vector3.zero
        return
    end

    if currentTween and currentGoalPos and (currentGoalPos - targetPos).Magnitude < 4 then
        return
    end

    stopTween()
    currentGoalPos = targetPos
    local duration = math.clamp(dist / math.max(getgenv().NghungConfig.TweenSpeed, 80), 0.06, 8)
    currentTween = TweenService:Create(
        root,
        TweenInfo.new(duration, Enum.EasingStyle.Linear),
        { CFrame = CFrame.new(targetPos) }
    )
    currentTween.Completed:Connect(function()
        if currentGoalPos == targetPos then
            currentTween = nil
            currentGoalPos = nil
        end
    end)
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
                root.AssemblyLinearVelocity = Vector3.zero
            end
        end
    end
end)

--========================================================--
--  FIX LỌC QUÁI, GOM MẶT ĐẤT & ĐÁNH MƯỢT (NO BUG HIT)    --
--========================================================--
local function isRealAliveMob(mob)
    if not mob or not mob.Parent then return false end
    local hum = mob:FindFirstChildOfClass("Humanoid")
    local mRoot = mob:FindFirstChild("HumanoidRootPart")
    if not hum or not mRoot then return false end
    if hum.Health <= 0 or hum:GetState() == Enum.HumanoidStateType.Dead then return false end
    if not mRoot:IsDescendantOf(workspace) then return false end
    if mRoot.Position.Y < -500 then return false end
    return true
end

local function getGroundY(pos, defaultY)
    local rayParams = RaycastParams.new()
    rayParams.FilterType = Enum.RaycastFilterType.Exclude
    local exclude = {}
    if player.Character then table.insert(exclude, player.Character) end
    local enemies = workspace:FindFirstChild("Enemies")
    if enemies then table.insert(exclude, enemies) end
    rayParams.FilterDescendantsInstances = exclude

    local result = workspace:Raycast(pos + Vector3.new(0, 25, 0), Vector3.new(0, -120, 0), rayParams)
    if result then
        return result.Position.Y + 3.2
    end
    return defaultY
end

local function findEnemies(enemyName, areaAnchorPos)
    local enemies = workspace:FindFirstChild("Enemies")
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not enemies or not root then return nil, {} end

    local list = {}
    local closest, closestDist = nil, math.huge
    local targetLower = string.lower(enemyName)
    local referencePos = areaAnchorPos or root.Position

    for _, mob in ipairs(enemies:GetChildren()) do
        if isRealAliveMob(mob) then
            local mRoot = mob:FindFirstChild("HumanoidRootPart")
            if string.find(string.lower(mob.Name), targetLower, 1, true) then
                if (mRoot.Position - referencePos).Magnitude <= 380 then
                    table.insert(list, mob)
                    local d = (root.Position - mRoot.Position).Magnitude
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

local function bringMobs(mobList, anchorPos, fallbackGroundY)
    if not getgenv().NghungConfig.BringMob then return end
    local safeY = math.max(getGroundY(anchorPos, fallbackGroundY), fallbackGroundY)
    local total = math.max(#mobList, 1)

    for idx, mob in ipairs(mobList) do
        if isRealAliveMob(mob) then
            local mRoot = mob:FindFirstChild("HumanoidRootPart")
            local hum = mob:FindFirstChildOfClass("Humanoid")
            if (mRoot.Position - anchorPos).Magnitude <= getgenv().NghungConfig.BringDistance then
                local angle = (idx / total) * math.pi * 2
                local offset = Vector3.new(math.cos(angle) * 2.2, 0, math.sin(angle) * 2.2)
                pcall(function()
                    mRoot.CFrame = CFrame.new(anchorPos.X + offset.X, safeY, anchorPos.Z + offset.Z)
                    mRoot.AssemblyLinearVelocity = Vector3.zero
                    mRoot.AssemblyAngularVelocity = Vector3.zero
                    mRoot.CanCollide = false
                    hum.WalkSpeed = 0
                    hum.JumpPower = 0
                end)
            end
        end
    end
end

local lastClickTime = 0
local function doFastAttack(mobList)
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not char or not root then return end

    local tool = equipWeapon(getgenv().NghungConfig.WeaponType)
    if not tool then return end

    pcall(function()
        tool:Activate()
    end)

    local now = os.clock()
    if now - lastClickTime >= 0.35 then
        lastClickTime = now
        pcall(function()
            local cam = workspace.CurrentCamera
            local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
            VirtualUser:CaptureController()
            VirtualUser:ClickButton1(Vector2.new(vp.X * 0.5, vp.Y * 0.5), cam.CFrame)
        end)
    end

    pcall(function()
        local modules = ReplicatedStorage:FindFirstChild("Modules")
        local net = modules and modules:FindFirstChild("Net")
        if net then
            local regAttack = net:FindFirstChild("RE/RegisterAttack")
            local regHit = net:FindFirstChild("RE/RegisterHit")
            if regAttack then regAttack:FireServer(0) end
            if regHit and mobList then
                local hits = {}
                for _, mob in ipairs(mobList) do
                    if isRealAliveMob(mob) then
                        local mRoot = mob:FindFirstChild("HumanoidRootPart")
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
--    NGHUNG HUB BY NGHUNG [PREMIUM] - BANANA CAT UI      --
--========================================================--
local guiParent = pcall(function() return CoreGui.Name end) and CoreGui or playerGui
for _, name in ipairs({ "NghungHubUI", "NghungHubV2", "NghungHubV3", "NghungHubV4", "NghungHubPremium", "NghungBananaHub", "NghungBananaHubV6", "NghungBananaHubV7" }) do
    local old = guiParent:FindFirstChild(name)
    if old then old:Destroy() end
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NghungBananaHubV7"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = guiParent

local BananaGold = Color3.fromRGB(255, 212, 71)
local BananaAmber = Color3.fromRGB(245, 158, 11)
local DarkBg = Color3.fromRGB(15, 16, 22)
local CardBg = Color3.fromRGB(24, 26, 35)
local SoftBorder = Color3.fromRGB(58, 52, 34)

local ToggleBubble = Instance.new("TextButton")
ToggleBubble.Size = UDim2.new(0, 48, 0, 48)
ToggleBubble.Position = UDim2.new(0, 14, 0.22, 0)
ToggleBubble.BackgroundColor3 = DarkBg
ToggleBubble.Text = "🍌"
ToggleBubble.TextSize = 22
ToggleBubble.Active = true
ToggleBubble.Draggable = true
ToggleBubble.Visible = false
ToggleBubble.Parent = ScreenGui
Instance.new("UICorner", ToggleBubble).CornerRadius = UDim.new(1, 0)
local bStroke = Instance.new("UIStroke", ToggleBubble)
bStroke.Color = BananaGold
bStroke.Thickness = 2

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 490, 0, 286)
Main.Position = UDim2.new(0.5, -245, 0.5, -143)
Main.BackgroundColor3 = DarkBg
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 14)

local bgGrad = Instance.new("UIGradient", Main)
bgGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(26, 24, 20)),
    ColorSequenceKeypoint.new(0.55, Color3.fromRGB(16, 17, 24)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 13, 19))
})
bgGrad.Rotation = 130

local mainStroke = Instance.new("UIStroke", Main)
mainStroke.Color = BananaGold
mainStroke.Thickness = 1.5
mainStroke.Transparency = 0.25

local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 42)
TopBar.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
TopBar.BackgroundTransparency = 0.1
TopBar.BorderSizePixel = 0
TopBar.Parent = Main
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 14)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -180, 0, 18)
Title.Position = UDim2.new(0, 14, 0, 6)
Title.BackgroundTransparency = 1
Title.Text = "🍌 NGHUNG HUB  •  BANANA EDITION"
Title.TextColor3 = BananaGold
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 13
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

local SubTitle = Instance.new("TextLabel")
SubTitle.Size = UDim2.new(1, -180, 0, 13)
SubTitle.Position = UDim2.new(0, 14, 0, 23)
SubTitle.BackgroundTransparency = 1
SubTitle.Text = "by Nghung  •  Blox Fruits Premium v7"
SubTitle.TextColor3 = Color3.fromRGB(168, 172, 190)
SubTitle.Font = Enum.Font.Gotham
SubTitle.TextSize = 10
SubTitle.TextXAlignment = Enum.TextXAlignment.Left
SubTitle.Parent = TopBar

local Badge = Instance.new("TextLabel")
Badge.Size = UDim2.new(0, 68, 0, 20)
Badge.Position = UDim2.new(1, -144, 0.5, -10)
Badge.BackgroundColor3 = BananaAmber
Badge.Text = "V7 FIX"
Badge.TextColor3 = Color3.fromRGB(16, 15, 12)
Badge.Font = Enum.Font.GothamBlack
Badge.TextSize = 10
Badge.Parent = TopBar
Instance.new("UICorner", Badge).CornerRadius = UDim.new(0, 6)

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 28, 0, 28)
MinBtn.Position = UDim2.new(1, -66, 0.5, -14)
MinBtn.BackgroundColor3 = Color3.fromRGB(36, 38, 50)
MinBtn.Text = "—"
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 11
MinBtn.Parent = TopBar
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 7)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -34, 0.5, -14)
CloseBtn.BackgroundColor3 = Color3.fromRGB(214, 65, 76)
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
    holdPosition()
    ScreenGui:Destroy()
end)

local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 124, 1, -78)
Sidebar.Position = UDim2.new(0, 10, 0, 50)
Sidebar.BackgroundColor3 = Color3.fromRGB(20, 22, 30)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 10)
local sLayout = Instance.new("UIListLayout", Sidebar)
sLayout.Padding = UDim.new(0, 6)
sLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
Instance.new("UIPadding", Sidebar).PaddingTop = UDim.new(0, 8)

local PageArea = Instance.new("Frame")
PageArea.Size = UDim2.new(1, -154, 1, -78)
PageArea.Position = UDim2.new(0, 144, 0, 50)
PageArea.BackgroundTransparency = 1
PageArea.Parent = Main

local StatusBar = Instance.new("TextLabel")
StatusBar.Size = UDim2.new(1, -20, 0, 22)
StatusBar.Position = UDim2.new(0, 10, 1, -25)
StatusBar.BackgroundColor3 = Color3.fromRGB(22, 24, 34)
StatusBar.TextColor3 = BananaGold
StatusBar.Font = Enum.Font.GothamMedium
StatusBar.TextSize = 11
StatusBar.Text = "Sẵn sàng..."
StatusBar.Parent = Main
Instance.new("UICorner", StatusBar).CornerRadius = UDim.new(0, 6)
local stStroke = Instance.new("UIStroke", StatusBar)
stStroke.Color = SoftBorder
stStroke.Thickness = 1

local pages, tabBtns = {}, {}

local function makeTab(name)
    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.ScrollBarImageColor3 = BananaGold
    page.CanvasSize = UDim2.new(0, 0, 0, 240)
    page.Visible = false
    page.Parent = PageArea
    Instance.new("UIListLayout", page).Padding = UDim.new(0, 7)

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -14, 0, 34)
    btn.BackgroundColor3 = Color3.fromRGB(30, 33, 45)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(205, 210, 225)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 12
    btn.Parent = Sidebar
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

    btn.MouseButton1Click:Connect(function()
        for _, p in pairs(pages) do p.Visible = false end
        for _, b in pairs(tabBtns) do
            b.BackgroundColor3 = Color3.fromRGB(30, 33, 45)
            b.TextColor3 = Color3.fromRGB(205, 210, 225)
        end
        page.Visible = true
        btn.BackgroundColor3 = BananaGold
        btn.TextColor3 = Color3.fromRGB(16, 15, 12)
    end)

    pages[name] = page
    tabBtns[name] = btn
    return page
end

local function makeToggle(parent, text, defaultVal, cb)
    local state = defaultVal
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -4, 0, 40)
    row.BackgroundColor3 = CardBg
    row.BorderSizePixel = 0
    row.Parent = parent
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)
    local rStroke = Instance.new("UIStroke", row)
    rStroke.Color = SoftBorder
    rStroke.Thickness = 1

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -74, 1, 0)
    lbl.Position = UDim2.new(0, 12, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(240, 242, 248)
    lbl.Font = Enum.Font.GothamMedium
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    local sw = Instance.new("TextButton")
    sw.Size = UDim2.new(0, 52, 0, 24)
    sw.Position = UDim2.new(1, -62, 0.5, -12)
    sw.BackgroundColor3 = state and BananaGold or Color3.fromRGB(54, 58, 74)
    sw.Text = state and "ON" or "OFF"
    sw.TextColor3 = state and Color3.fromRGB(16, 15, 12) or Color3.fromRGB(230, 235, 245)
    sw.Font = Enum.Font.GothamBold
    sw.TextSize = 11
    sw.Parent = row
    Instance.new("UICorner", sw).CornerRadius = UDim.new(0, 6)

    sw.MouseButton1Click:Connect(function()
        state = not state
        TweenService:Create(sw, TweenInfo.new(0.14), {
            BackgroundColor3 = state and BananaGold or Color3.fromRGB(54, 58, 74)
        }):Play()
        sw.Text = state and "ON" or "OFF"
        sw.TextColor3 = state and Color3.fromRGB(16, 15, 12) or Color3.fromRGB(230, 235, 245)
        cb(state)
    end)
end

local function makeCycleBtn(parent, prefix, options, currentIdx, cb)
    local idx = currentIdx
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -4, 0, 38)
    btn.BackgroundColor3 = Color3.fromRGB(28, 30, 42)
    btn.Text = prefix .. ": " .. tostring(options[idx]) .. "   ↻"
    btn.TextColor3 = BananaGold
    btn.Font = Enum.Font.GothamMedium
    btn.TextSize = 12
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
    local bSt = Instance.new("UIStroke", btn)
    bSt.Color = SoftBorder
    bSt.Thickness = 1

    btn.MouseButton1Click:Connect(function()
        idx = (idx % #options) + 1
        btn.Text = prefix .. ": " .. tostring(options[idx]) .. "   ↻"
        cb(options[idx])
    end)
end

local farmTab = makeTab("Auto Farm")
local combatTab = makeTab("Combat")
local statsTab = makeTab("Stats")

makeToggle(farmTab, "Auto Farm Level (Sea 1-3)", getgenv().NghungConfig.AutoFarm, function(v)
    getgenv().NghungConfig.AutoFarm = v
    if not v then holdPosition() end
end)
makeToggle(farmTab, "Auto Accept Quest", getgenv().NghungConfig.AutoAcceptQuest, function(v)
    getgenv().NghungConfig.AutoAcceptQuest = v
end)
makeToggle(farmTab, "Bring Mob (Khóa mặt đất)", getgenv().NghungConfig.BringMob, function(v)
    getgenv().NghungConfig.BringMob = v
end)

makeToggle(combatTab, "Fast Attack & Reach", getgenv().NghungConfig.FastAttack, function(v)
    getgenv().NghungConfig.FastAttack = v
end)
makeCycleBtn(combatTab, "Tầm đánh xa (Reach)", { 45, 65, 85, 105 }, 2, function(val)
    getgenv().NghungConfig.ReachRadius = val
end)
makeCycleBtn(combatTab, "Độ cao bay", { 7, 8.5, 11, 15 }, 2, function(val)
    getgenv().NghungConfig.FarmHeight = val
end)

makeToggle(statsTab, "Auto Stats", getgenv().NghungConfig.AutoStats, function(v)
    getgenv().NghungConfig.AutoStats = v
end)
makeCycleBtn(statsTab, "Ưu tiên điểm", { "Melee", "Defense", "Sword", "Gun", "Demon Fruit" }, 1, function(val)
    getgenv().NghungConfig.StatPriority = val
end)

pages["Auto Farm"].Visible = true
tabBtns["Auto Farm"].BackgroundColor3 = BananaGold
tabBtns["Auto Farm"].TextColor3 = Color3.fromRGB(16, 15, 12)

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
    while task.wait(0.18) do
        local seaNum, seaName = getCurrentSea()
        local level = getLevel()

        if not getgenv().NghungConfig.AutoFarm then
            activeMobList = {}
            StatusBar.Text = string.format("%s | Lv.%d | Points: %d | Tạm dừng", seaName, level, getStatPoints())
        else
            local q = getQuestData(level, seaNum)
            if not q then
                activeMobList = {}
                holdPosition()
                StatusBar.Text = string.format("%s | Lv.%d | Chưa có NV cho mốc này", seaName, level)
            else
                local hasQuest, isCompleted = getQuestProgressStatus()

                if getgenv().NghungConfig.AutoAcceptQuest and (not hasQuest or isCompleted) then
                    activeMobList = {}
                    StatusBar.Text = string.format("Lv.%d -> Nhận NV: %s (%s)", level, q.QuestName, q.Enemy)
                    moveTo(q.NPCPos + Vector3.new(0, 3, 0))
                    local char = player.Character
                    local root = char and char:FindFirstChild("HumanoidRootPart")
                    if root and (root.Position - q.NPCPos).Magnitude < 18 then
                        holdPosition()
                        local commF = getCommF()
                        if commF then
                            pcall(function()
                                commF:InvokeServer("StartQuest", q.QuestName, q.QuestIndex)
                            end)
                        end
                        task.wait(0.55)
                    end
                else
                    local char = player.Character
                    local root = char and char:FindFirstChild("HumanoidRootPart")
                    local target, mobList = findEnemies(q.Enemy, q.MobPos)
                    if target and isRealAliveMob(target) then
                        activeMobList = mobList
                        local mobPos = target.HumanoidRootPart.Position
                        bringMobs(mobList, mobPos, q.MobPos.Y)
                        local safeY = math.max(getGroundY(mobPos, q.MobPos.Y), q.MobPos.Y)
                        moveTo(Vector3.new(mobPos.X, safeY + getgenv().NghungConfig.FarmHeight, mobPos.Z))
                        equipWeapon(getgenv().NghungConfig.WeaponType)
                        StatusBar.Text = string.format("Lv.%d | %s (%d quái)", level, q.Enemy, #mobList)
                    else
                        activeMobList = {}
                        local waitPos = q.MobPos + Vector3.new(0, getgenv().NghungConfig.FarmHeight, 0)
                        if root and (root.Position - waitPos).Magnitude > 14 then
                            StatusBar.Text = "Đang tới bãi: " .. q.Enemy
                            moveTo(waitPos)
                        else
                            holdPosition()
                            StatusBar.Text = "Hết quái — Đứng im chờ spawn..."
                        end
                    end
                end
            end
        end
    end
end)

print("[Nghung Hub by Nghung - Banana Edition V7] Loaded!")
