--========================================================--
--          NGHUNG HUB BY NGHUNG [PREMIUM] - V9           --
--   Fixed: Quest Loop-Back Bug (NPC <-> Mob), Safe Mode   --
--          Anti-Ban Humanizer & Translucent Glass UI     --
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
    SafeAntiBan = true,        -- Chế độ hạn chế ban mặc định BẬT
    AutoStats = false,
    StatPriority = "Melee",
    StatAmount = 3,
    FastAttack = true,
    BringMob = true,
    AttackCooldown = 0.14,     -- Nhịp đánh an toàn khi bật Safe Mode
    ReachRadius = 52,          -- Tầm đánh hợp lý tránh flag hitbox
    FarmHeight = 8.5,
    TweenSpeed = 240,          -- Tốc độ bay an toàn tránh flag teleport/speed
    WeaponType = "Combat",
    BringDistance = 220
}

-- Biến khóa chống lặp vòng lặp nhận nhiệm vụ
local lastQuestAcceptTime = 0
local localQuestAccepted = false
local acceptedQuestName = nil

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

-- Kiểm tra chính xác trạng thái nhiệm vụ (Chống lỗi UI delay gây lặp vòng lặp)
local function getQuestProgressStatus()
    local mainGui = playerGui:FindFirstChild("Main")
    local questFrame = mainGui and mainGui:FindFirstChild("Quest")

    if questFrame and questFrame:IsA("GuiObject") and questFrame.Visible then
        -- Nếu khung Quest đang hiện, reset cờ nhớ tạm vì server đã xác nhận
        localQuestAccepted = false

        local foundCounter = false
        local isCompleted = false

        for _, obj in ipairs(questFrame:GetDescendants()) do
            if obj:IsA("TextLabel") and obj.Visible and typeof(obj.Text) == "string" then
                local cur, req = string.match(obj.Text, "%((%d+)%s*/%s*(%d+)%)")
                if not cur then
                    cur, req = string.match(obj.Text, "(%d+)%s*/%s*(%d+)")
                end
                if cur and req then
                    foundCounter = true
                    local cNum = tonumber(cur) or 0
                    local rNum = tonumber(req) or 0
                    if rNum > 0 and cNum >= rNum then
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

    -- Nếu vừa gọi StartQuest trong vòng 8 giây qua nhưng UI chưa kịp cập nhật -> coi như ĐÃ NHẬN để không bay ngược lại NPC
    if localQuestAccepted and (os.clock() - lastQuestAcceptTime) < 8 then
        return true, false
    end

    localQuestAccepted = false
    return false, false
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

-- Bảng nhiệm vụ theo từng mốc Level (Hỗ trợ cả tên quái Tiếng Việt & Tiếng Anh)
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
        else
            return { QuestName = "SnowQuest", QuestIndex = 2,
                     Enemies = { "Snowman", "Người Tuyết" },
                     NPCPos = Vector3.new(1389, 87, -1298), MobPos = Vector3.new(1201, 145, -1442) }
        end
    elseif seaNum == 2 then
        if level < 725 then
            return { QuestName = "Area1Quest", QuestIndex = 1,
                     Enemies = { "Raider", "Kẻ Cướp Bóc" },
                     NPCPos = Vector3.new(-427, 73, 1836), MobPos = Vector3.new(-746, 39, 2390) }
        else
            return { QuestName = "Area1Quest", QuestIndex = 2,
                     Enemies = { "Mercenary", "Lính Đánh Thuê" },
                     NPCPos = Vector3.new(-427, 73, 1836), MobPos = Vector3.new(-972, 73, 1419) }
        end
    elseif seaNum == 3 then
        if level < 1525 then
            return { QuestName = "PiratePortQuest", QuestIndex = 1,
                     Enemies = { "Pirate Millionaire" },
                     NPCPos = Vector3.new(-290, 44, 5580), MobPos = Vector3.new(-245, 47, 5584) }
        else
            return { QuestName = "PiratePortQuest", QuestIndex = 2,
                     Enemies = { "Pistol Billionaire" },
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
    if dist < 4.5 then
        stopTween()
        root.CFrame = CFrame.new(targetPos)
        root.AssemblyLinearVelocity = Vector3.zero
        return
    end

    if currentTween and currentGoalPos and (currentGoalPos - targetPos).Magnitude < 4.5 then
        return
    end

    stopTween()
    currentGoalPos = targetPos

    -- Khi bật Safe Anti-Ban, giới hạn tốc độ bay ở mức an toàn (<= 245 studs/s)
    local effectiveSpeed = getgenv().NghungConfig.SafeAntiBan
        and math.min(getgenv().NghungConfig.TweenSpeed, 245)
        or getgenv().NghungConfig.TweenSpeed

    local duration = math.clamp(dist / math.max(effectiveSpeed, 80), 0.08, 10)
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
--  FIX NHẬN DIỆN QUÁI + GOM & ĐÁNH AN TOÀN (ANTI-BAN)    --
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

local function matchMobName(mob, enemyPatterns)
    local nameLower = string.lower(mob.Name)
    local hum = mob:FindFirstChildOfClass("Humanoid")
    local dispLower = (hum and typeof(hum.DisplayName) == "string") and string.lower(hum.DisplayName) or ""

    for _, pat in ipairs(enemyPatterns) do
        local p = string.lower(pat)
        if string.find(nameLower, p, 1, true) or (dispLower ~= "" and string.find(dispLower, p, 1, true)) then
            return true
        end
    end
    return false
end

local function findEnemies(enemyPatterns, areaAnchorPos)
    local enemies = workspace:FindFirstChild("Enemies")
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not enemies or not root then return nil, {} end

    local list = {}
    local closest, closestDist = nil, math.huge
    local referencePos = areaAnchorPos or root.Position

    for _, mob in ipairs(enemies:GetChildren()) do
        if isRealAliveMob(mob) and matchMobName(mob, enemyPatterns) then
            local mRoot = mob:FindFirstChild("HumanoidRootPart")
            if (mRoot.Position - referencePos).Magnitude <= 650 then
                table.insert(list, mob)
                local d = (root.Position - mRoot.Position).Magnitude
                if d < closestDist then
                    closestDist = d
                    closest = mob
                end
            end
        end
    end

    if #list == 0 then
        for _, mob in ipairs(enemies:GetChildren()) do
            if isRealAliveMob(mob) then
                local mRoot = mob:FindFirstChild("HumanoidRootPart")
                if (mRoot.Position - referencePos).Magnitude <= 220 then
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

    -- Khi bật Safe Anti-Ban, thu hẹp bán kính hút quái lại để tránh nghi vấn kéo quái toàn bản đồ
    local maxPullDist = getgenv().NghungConfig.SafeAntiBan
        and math.min(getgenv().NghungConfig.BringDistance, 145)
        or getgenv().NghungConfig.BringDistance

    for idx, mob in ipairs(mobList) do
        if isRealAliveMob(mob) then
            local mRoot = mob:FindFirstChild("HumanoidRootPart")
            local hum = mob:FindFirstChildOfClass("Humanoid")
            if (mRoot.Position - anchorPos).Magnitude <= maxPullDist then
                local angle = (idx / total) * math.pi * 2
                local offset = Vector3.new(math.cos(angle) * 2.4, 0, math.sin(angle) * 2.4)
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
    if now - lastClickTime >= 0.38 then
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
                -- Khi bật Safe Anti-Ban, giới hạn tầm đánh & số mục tiêu mỗi gói tin để tránh packet flood
                local effectiveReach = getgenv().NghungConfig.SafeAntiBan
                    and math.min(getgenv().NghungConfig.ReachRadius, 52)
                    or getgenv().NghungConfig.ReachRadius
                local maxTargets = getgenv().NghungConfig.SafeAntiBan and 3 or 6

                local hits = {}
                for _, mob in ipairs(mobList) do
                    if #hits >= maxTargets then break end
                    if isRealAliveMob(mob) then
                        local mRoot = mob:FindFirstChild("HumanoidRootPart")
                        if (mRoot.Position - root.Position).Magnitude <= effectiveReach then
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
--    NGHUNG HUB V9 - FROSTED GLASS TRANSLUCENT UI        --
--========================================================--
local guiParent = pcall(function() return CoreGui.Name end) and CoreGui or playerGui
for _, name in ipairs({
    "NghungHubUI", "NghungHubV2", "NghungHubV3", "NghungHubV4",
    "NghungHubPremium", "NghungBananaHub", "NghungBananaHubV6",
    "NghungBananaHubV7", "NghungGlassHubV8", "NghungGlassHubV9"
}) do
    local old = guiParent:FindFirstChild(name)
    if old then old:Destroy() end
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NghungGlassHubV9"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = guiParent

local GlassBg = Color3.fromRGB(18, 20, 26)
local GlassPanel = Color3.fromRGB(28, 31, 40)
local Accent = Color3.fromRGB(110, 196, 255)
local AccentSoft = Color3.fromRGB(72, 145, 210)
local SafeGreen = Color3.fromRGB(82, 196, 130)
local TextMain = Color3.fromRGB(242, 245, 250)
local TextSub = Color3.fromRGB(165, 174, 190)
local StrokeCol = Color3.fromRGB(255, 255, 255)

local ToggleBubble = Instance.new("TextButton")
ToggleBubble.Size = UDim2.new(0, 42, 0, 42)
ToggleBubble.Position = UDim2.new(0, 14, 0.24, 0)
ToggleBubble.BackgroundColor3 = GlassBg
ToggleBubble.BackgroundTransparency = 0.28
ToggleBubble.Text = "NH"
ToggleBubble.TextColor3 = TextMain
ToggleBubble.Font = Enum.Font.GothamBold
ToggleBubble.TextSize = 13
ToggleBubble.Active = true
ToggleBubble.Draggable = true
ToggleBubble.Visible = false
ToggleBubble.Parent = ScreenGui
Instance.new("UICorner", ToggleBubble).CornerRadius = UDim.new(1, 0)
local bStroke = Instance.new("UIStroke", ToggleBubble)
bStroke.Color = StrokeCol
bStroke.Transparency = 0.72
bStroke.Thickness = 1

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 456, 0, 276)
Main.Position = UDim2.new(0.5, -228, 0.5, -138)
Main.BackgroundColor3 = GlassBg
Main.BackgroundTransparency = 0.34
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)

local mainStroke = Instance.new("UIStroke", Main)
mainStroke.Color = StrokeCol
mainStroke.Transparency = 0.76
mainStroke.Thickness = 1

local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 36)
TopBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TopBar.BackgroundTransparency = 0.94
TopBar.BorderSizePixel = 0
TopBar.Parent = Main
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 12)

local divider = Instance.new("Frame")
divider.Size = UDim2.new(1, -24, 0, 1)
divider.Position = UDim2.new(0, 12, 1, -1)
divider.BackgroundColor3 = StrokeCol
divider.BackgroundTransparency = 0.85
divider.BorderSizePixel = 0
divider.Parent = TopBar

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -120, 1, 0)
Title.Position = UDim2.new(0, 14, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "nghung hub  |  v9"
Title.TextColor3 = TextMain
Title.Font = Enum.Font.GothamSemibold
Title.TextSize = 13
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 24, 0, 24)
MinBtn.Position = UDim2.new(1, -56, 0.5, -12)
MinBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
MinBtn.BackgroundTransparency = 0.88
MinBtn.Text = "–"
MinBtn.TextColor3 = TextMain
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 12
MinBtn.Parent = TopBar
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 6)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 24, 0, 24)
CloseBtn.Position = UDim2.new(1, -28, 0.5, -12)
CloseBtn.BackgroundColor3 = Color3.fromRGB(235, 87, 87)
CloseBtn.BackgroundTransparency = 0.35
CloseBtn.Text = "×"
CloseBtn.TextColor3 = TextMain
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 14
CloseBtn.Parent = TopBar
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 6)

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
Sidebar.Size = UDim2.new(0, 112, 1, -72)
Sidebar.Position = UDim2.new(0, 10, 0, 44)
Sidebar.BackgroundColor3 = GlassPanel
Sidebar.BackgroundTransparency = 0.48
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 9)
local sStroke = Instance.new("UIStroke", Sidebar)
sStroke.Color = StrokeCol
sStroke.Transparency = 0.84
sStroke.Thickness = 1

local sLayout = Instance.new("UIListLayout", Sidebar)
sLayout.Padding = UDim.new(0, 5)
sLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
Instance.new("UIPadding", Sidebar).PaddingTop = UDim.new(0, 7)

local PageArea = Instance.new("Frame")
PageArea.Size = UDim2.new(1, -138, 1, -72)
PageArea.Position = UDim2.new(0, 128, 0, 44)
PageArea.BackgroundTransparency = 1
PageArea.Parent = Main

local StatusBar = Instance.new("TextLabel")
StatusBar.Size = UDim2.new(1, -20, 0, 20)
StatusBar.Position = UDim2.new(0, 10, 1, -24)
StatusBar.BackgroundColor3 = GlassPanel
StatusBar.BackgroundTransparency = 0.45
StatusBar.TextColor3 = TextSub
StatusBar.Font = Enum.Font.Gotham
StatusBar.TextSize = 11
StatusBar.Text = "  Sẵn sàng"
StatusBar.TextXAlignment = Enum.TextXAlignment.Left
StatusBar.Parent = Main
Instance.new("UICorner", StatusBar).CornerRadius = UDim.new(0, 6)
local stStroke = Instance.new("UIStroke", StatusBar)
stStroke.Color = StrokeCol
stStroke.Transparency = 0.84
stStroke.Thickness = 1

local pages, tabBtns = {}, {}

local function makeTab(name)
    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 2
    page.ScrollBarImageColor3 = Accent
    page.CanvasSize = UDim2.new(0, 0, 0, 220)
    page.Visible = false
    page.Parent = PageArea
    Instance.new("UIListLayout", page).Padding = UDim.new(0, 6)

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -12, 0, 31)
    btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    btn.BackgroundTransparency = 0.92
    btn.Text = name
    btn.TextColor3 = TextSub
    btn.Font = Enum.Font.GothamMedium
    btn.TextSize = 12
    btn.Parent = Sidebar
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)

    btn.MouseButton1Click:Connect(function()
        for _, p in pairs(pages) do p.Visible = false end
        for _, b in pairs(tabBtns) do
            b.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            b.BackgroundTransparency = 0.92
            b.TextColor3 = TextSub
        end
        page.Visible = true
        btn.BackgroundColor3 = AccentSoft
        btn.BackgroundTransparency = 0.35
        btn.TextColor3 = TextMain
    end)

    pages[name] = page
    tabBtns[name] = btn
    return page
end

local function makeToggle(parent, text, defaultVal, activeColor, cb)
    local state = defaultVal
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -2, 0, 36)
    row.BackgroundColor3 = GlassPanel
    row.BackgroundTransparency = 0.45
    row.BorderSizePixel = 0
    row.Parent = parent
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)
    local rStroke = Instance.new("UIStroke", row)
    rStroke.Color = StrokeCol
    rStroke.Transparency = 0.85
    rStroke.Thickness = 1

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -64, 1, 0)
    lbl.Position = UDim2.new(0, 11, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = TextMain
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    local pill = Instance.new("TextButton")
    pill.Size = UDim2.new(0, 42, 0, 20)
    pill.Position = UDim2.new(1, -50, 0.5, -10)
    pill.BackgroundColor3 = state and (activeColor or AccentSoft) or Color3.fromRGB(255, 255, 255)
    pill.BackgroundTransparency = state and 0.25 or 0.82
    pill.Text = ""
    pill.Parent = row
    Instance.new("UICorner", pill).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 14, 0, 14)
    knob.Position = state and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7)
    knob.BackgroundColor3 = TextMain
    knob.BorderSizePixel = 0
    knob.Parent = pill
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    pill.MouseButton1Click:Connect(function()
        state = not state
        TweenService:Create(pill, TweenInfo.new(0.16), {
            BackgroundColor3 = state and (activeColor or AccentSoft) or Color3.fromRGB(255, 255, 255),
            BackgroundTransparency = state and 0.25 or 0.82
        }):Play()
        TweenService:Create(knob, TweenInfo.new(0.16), {
            Position = state and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7)
        }):Play()
        cb(state)
    end)
end

local function makeCycleBtn(parent, prefix, options, currentIdx, cb)
    local idx = currentIdx
    local row = Instance.new("TextButton")
    row.Size = UDim2.new(1, -2, 0, 35)
    row.BackgroundColor3 = GlassPanel
    row.BackgroundTransparency = 0.45
    row.Text = ""
    row.Parent = parent
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)
    local bSt = Instance.new("UIStroke", row)
    bSt.Color = StrokeCol
    bSt.Transparency = 0.85
    bSt.Thickness = 1

    local leftLbl = Instance.new("TextLabel")
    leftLbl.Size = UDim2.new(0.62, 0, 1, 0)
    leftLbl.Position = UDim2.new(0, 11, 0, 0)
    leftLbl.BackgroundTransparency = 1
    leftLbl.Text = prefix
    leftLbl.TextColor3 = TextMain
    leftLbl.Font = Enum.Font.Gotham
    leftLbl.TextSize = 12
    leftLbl.TextXAlignment = Enum.TextXAlignment.Left
    leftLbl.Parent = row

    local valLbl = Instance.new("TextLabel")
    valLbl.Size = UDim2.new(0.35, -10, 1, 0)
    valLbl.Position = UDim2.new(0.65, 0, 0, 0)
    valLbl.BackgroundTransparency = 1
    valLbl.Text = tostring(options[idx])
    valLbl.TextColor3 = Accent
    valLbl.Font = Enum.Font.GothamSemibold
    valLbl.TextSize = 12
    valLbl.TextXAlignment = Enum.TextXAlignment.Right
    valLbl.Parent = row

    row.MouseButton1Click:Connect(function()
        idx = (idx % #options) + 1
        valLbl.Text = tostring(options[idx])
        cb(options[idx])
    end)
end

local farmTab = makeTab("Farm")
local combatTab = makeTab("Combat")
local statsTab = makeTab("Stats")

makeToggle(farmTab, "Auto Farm Level", getgenv().NghungConfig.AutoFarm, AccentSoft, function(v)
    getgenv().NghungConfig.AutoFarm = v
    if not v then
        localQuestAccepted = false
        holdPosition()
    end
end)
makeToggle(farmTab, "Auto Accept Quest", getgenv().NghungConfig.AutoAcceptQuest, AccentSoft, function(v)
    getgenv().NghungConfig.AutoAcceptQuest = v
end)
makeToggle(farmTab, "Safe Anti-Ban Mode", getgenv().NghungConfig.SafeAntiBan, SafeGreen, function(v)
    getgenv().NghungConfig.SafeAntiBan = v
end)
makeToggle(farmTab, "Bring Mob", getgenv().NghungConfig.BringMob, AccentSoft, function(v)
    getgenv().NghungConfig.BringMob = v
end)

makeToggle(combatTab, "Fast Attack", getgenv().NghungConfig.FastAttack, AccentSoft, function(v)
    getgenv().NghungConfig.FastAttack = v
end)
makeCycleBtn(combatTab, "Reach Radius", { 45, 52, 65, 85 }, 2, function(val)
    getgenv().NghungConfig.ReachRadius = val
end)
makeCycleBtn(combatTab, "Farm Height", { 7, 8.5, 11, 15 }, 2, function(val)
    getgenv().NghungConfig.FarmHeight = val
end)

makeToggle(statsTab, "Auto Stats", getgenv().NghungConfig.AutoStats, AccentSoft, function(v)
    getgenv().NghungConfig.AutoStats = v
end)
makeCycleBtn(statsTab, "Stat Priority", { "Melee", "Defense", "Sword", "Gun", "Demon Fruit" }, 1, function(val)
    getgenv().NghungConfig.StatPriority = val
end)

pages["Farm"].Visible = true
tabBtns["Farm"].BackgroundColor3 = AccentSoft
tabBtns["Farm"].BackgroundTransparency = 0.35
tabBtns["Farm"].TextColor3 = TextMain

--========================================================--
--                   AUTOMATION LOOPS                     --
--========================================================--
task.spawn(function()
    while task.wait(0.85) do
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
    while true do
        local baseCd = getgenv().NghungConfig.SafeAntiBan
            and math.max(getgenv().NghungConfig.AttackCooldown, 0.14)
            or getgenv().NghungConfig.AttackCooldown
        -- Thêm độ lệch ngẫu nhiên nhỏ (jitter) khi bật Safe Mode để nhịp đánh tự nhiên như người
        local jitter = getgenv().NghungConfig.SafeAntiBan and (math.random(0, 45) / 1000) or 0
        task.wait(baseCd + jitter)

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
            StatusBar.Text = string.format("  %s  •  Lv.%d  •  Pts: %d  •  Tạm dừng", seaName, level, getStatPoints())
        else
            local q = getQuestData(level, seaNum)
            if not q then
                activeMobList = {}
                holdPosition()
                StatusBar.Text = string.format("  %s  •  Lv.%d  •  Chưa hỗ trợ mốc này", seaName, level)
            else
                -- Nếu đã lên cấp đổi sang nhiệm vụ mới thì mở khóa cờ nhận nhiệm vụ
                if acceptedQuestName ~= q.QuestName then
                    localQuestAccepted = false
                end

                local hasQuest, isCompleted = getQuestProgressStatus()

                if getgenv().NghungConfig.AutoAcceptQuest and (not hasQuest or isCompleted) then
                    activeMobList = {}
                    StatusBar.Text = string.format("  Lv.%d  •  Nhận NV: %s", level, q.QuestName)
                    moveTo(q.NPCPos + Vector3.new(0, 3, 0))
                    local char = player.Character
                    local root = char and char:FindFirstChild("HumanoidRootPart")
                    if root and (root.Position - q.NPCPos).Magnitude < 18 then
                        holdPosition()
                        -- Nghỉ ngắn tự nhiên trước khi tương tác NPC khi bật Safe Mode
                        if getgenv().NghungConfig.SafeAntiBan then
                            task.wait(0.25 + (math.random(0, 20) / 100))
                        end
                        local commF = getCommF()
                        if commF then
                            pcall(function()
                                commF:InvokeServer("StartQuest", q.QuestName, q.QuestIndex)
                            end)
                        end
                        -- Đánh dấu đã nhận NV ngay lập tức để khóa vòng lặp quay lại NPC
                        localQuestAccepted = true
                        acceptedQuestName = q.QuestName
                        lastQuestAcceptTime = os.clock()
                        task.wait(0.4)
                        moveTo(q.MobPos + Vector3.new(0, getgenv().NghungConfig.FarmHeight, 0))
                    end
                else
                    local char = player.Character
                    local root = char and char:FindFirstChild("HumanoidRootPart")
                    local target, mobList = findEnemies(q.Enemies, q.MobPos)
                    if target and isRealAliveMob(target) then
                        activeMobList = mobList
                        local mobPos = target.HumanoidRootPart.Position
                        bringMobs(mobList, mobPos, q.MobPos.Y)
                        local safeY = math.max(getGroundY(mobPos, q.MobPos.Y), q.MobPos.Y)
                        moveTo(Vector3.new(mobPos.X, safeY + getgenv().NghungConfig.FarmHeight, mobPos.Z))
                        equipWeapon(getgenv().NghungConfig.WeaponType)
                        local safeTag = getgenv().NghungConfig.SafeAntiBan and "  •  Safe" or ""
                        StatusBar.Text = string.format("  Lv.%d  •  Farm %s (%d)%s", level, q.Enemies[1], #mobList, safeTag)
                    else
                        activeMobList = {}
                        local waitPos = q.MobPos + Vector3.new(0, getgenv().NghungConfig.FarmHeight, 0)
                        if root and (root.Position - waitPos).Magnitude > 14 then
                            StatusBar.Text = "  Di chuyển tới bãi " .. q.Enemies[1]
                            moveTo(waitPos)
                        else
                            holdPosition()
                            StatusBar.Text = "  Chờ quái hồi sinh..."
                        end
                    end
                end
            end
        end
    end
end)

print("[nghung hub | v9 safe glass] loaded")
