--========================================================--
--   NGHUNG HUB | BLOX FRUITS AUTO FARM (LUA STANDARD)   --
--   Features: Modern UI, Auto Quest/Sea, Auto Stats,     --
--             Fast Attack, Tween Fly, Auto Equip         --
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
    task.wait(1)
    VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
end)

--========================================================--
--                    CONFIGURATION                       --
--========================================================--
getgenv().NghungConfig = {
    AutoFarm = false,
    AutoAcceptQuest = true,
    AutoStats = false,
    StatPriority = "Melee",      -- "Melee", "Defense", "Sword", "Gun", "Demon Fruit"
    StatAmount = 3,
    FastAttack = true,
    AttackDelay = 0.08,
    WeaponType = "Combat",       -- Tên tool trong Backpack (vd: "Combat", "Black Leg", "Dark Step"...)
    FarmHeight = 14,             -- Khoảng cách bay trên đầu quái
    TweenSpeed = 280,
    BringMob = false
}

--========================================================--
--                   HELPER FUNCTIONS                     --
--========================================================--
local function getCurrentSea()
    local id = game.PlaceId
    if id == 2753915549 then
        return 1, "Sea 1"
    elseif id == 4442272183 then
        return 2, "Sea 2"
    elseif id == 7449423635 then
        return 3, "Sea 3"
    end
    return 0, "Unknown"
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
    local questFrame = mainGui and mainGui:FindFirstChild("Quest")
    return questFrame and questFrame.Visible or false
end

local function equipWeapon(toolName)
    local character = player.Character
    local backpack = player:FindFirstChild("Backpack")
    if not character or not backpack then return end

    if character:FindFirstChild(toolName) then return end

    local tool = backpack:FindFirstChild(toolName)
    if not tool then
        -- Fallback: tự tìm tool Melee đầu tiên nếu không khớp tên
        for _, item in ipairs(backpack:GetChildren()) do
            if item:IsA("Tool") and (item.ToolTip == "Melee" or item.Name == "Combat") then
                tool = item
                break
            end
        end
    end

    if tool and tool:IsA("Tool") then
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid:EquipTool(tool)
        end
    end
end

-- Bảng nhiệm vụ theo Level và Sea (mở rộng dễ dàng)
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
--               TWEEN / FLY & COMBAT                     --
--========================================================--
local activeTween = nil

local function stopTween()
    if activeTween then
        activeTween:Cancel()
        activeTween = nil
    end
end

local function tweenToPosition(targetPos)
    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not root then return end

    stopTween()
    local distance = (root.Position - targetPos).Magnitude
    local speed = math.max(getgenv().NghungConfig.TweenSpeed, 50)
    local duration = math.clamp(distance / speed, 0.05, 20)

    activeTween = TweenService:Create(
        root,
        TweenInfo.new(duration, Enum.EasingStyle.Linear),
        { CFrame = CFrame.new(targetPos) }
    )
    activeTween:Play()
    activeTween.Completed:Wait()
end

-- Noclip nhẹ khi đang Auto Farm để không bị kẹt tường khi bay
RunService.Stepped:Connect(function()
    if getgenv().NghungConfig.AutoFarm then
        local char = player.Character
        if char then
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") and part.CanCollide then
                    part.CanCollide = false
                end
            end
        end
    end
end)

-- Tìm quái gần nhất theo tên
local function findNearestEnemy(enemyName)
    local enemies = workspace:FindFirstChild("Enemies")
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not enemies or not root then return nil end

    local closest, closestDist = nil, math.huge
    for _, mob in ipairs(enemies:GetChildren()) do
        if mob.Name == enemyName then
            local mobHum = mob:FindFirstChildOfClass("Humanoid")
            local mobRoot = mob:FindFirstChild("HumanoidRootPart")
            if mobHum and mobRoot and mobHum.Health > 0 then
                local dist = (root.Position - mobRoot.Position).Magnitude
                if dist < closestDist then
                    closestDist = dist
                    closest = mob
                end
            end
        end
    end
    return closest
end

-- Thực hiện đấm nhanh (VirtualUser + Tool Activate)
local function performAttack()
    local char = player.Character
    if not char then return end
    local tool = char:FindFirstChildOfClass("Tool")
    if tool then
        pcall(function()
            tool:Activate()
        end)
    end
    VirtualUser:CaptureController()
    VirtualUser:Button1Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
    task.wait(0.02)
    VirtualUser:Button1Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
end

--========================================================--
--                 MODERN UI (NGHUNG HUB)                 --
--========================================================--
-- Xóa UI cũ nếu đã chạy trước đó
local guiParent = pcall(function() return CoreGui.Name end) and CoreGui or playerGui
local oldGui = guiParent:FindFirstChild("NghungHubUI")
if oldGui then oldGui:Destroy() end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NghungHubUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = guiParent

-- Main Frame (Glass Dark Theme)
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 460, 0, 310)
MainFrame.Position = UDim2.new(0.5, -230, 0.5, -155)
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 20, 28)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(90, 140, 255)
MainStroke.Thickness = 1.5
MainStroke.Transparency = 0.45
MainStroke.Parent = MainFrame

-- Top Header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 42)
Header.BackgroundColor3 = Color3.fromRGB(24, 27, 38)
Header.BorderSizePixel = 0
Header.Parent = MainFrame

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 12)
HeaderCorner.Parent = Header

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -100, 1, 0)
TitleLabel.Position = UDim2.new(0, 16, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "NGHUNG HUB  •  BLOX FRUITS"
TitleLabel.TextColor3 = Color3.fromRGB(235, 240, 255)
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 14
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = Header

-- Minimize Button
local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 30, 0, 30)
MinBtn.Position = UDim2.new(1, -72, 0.5, -15)
MinBtn.BackgroundColor3 = Color3.fromRGB(40, 45, 62)
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 16
MinBtn.Parent = Header
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 8)

-- Close Button
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -36, 0.5, -15)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 65, 75)
CloseBtn.Text = "×"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 16
CloseBtn.Parent = Header
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 8)

CloseBtn.MouseButton1Click:Connect(function()
    getgenv().NghungConfig.AutoFarm = false
    getgenv().NghungConfig.AutoStats = false
    stopTween()
    ScreenGui:Destroy()
end)

-- Container
local Content = Instance.new("ScrollingFrame")
Content.Size = UDim2.new(1, -24, 1, -86)
Content.Position = UDim2.new(0, 12, 0, 50)
Content.BackgroundTransparency = 1
Content.BorderSizePixel = 0
Content.ScrollBarThickness = 4
Content.ScrollBarImageColor3 = Color3.fromRGB(90, 140, 255)
Content.CanvasSize = UDim2.new(0, 0, 0, 330)
Content.Parent = MainFrame

local ListLayout = Instance.new("UIListLayout")
ListLayout.Padding = UDim.new(0, 8)
ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
ListLayout.Parent = Content

-- Status Bar
local StatusBar = Instance.new("TextLabel")
StatusBar.Size = UDim2.new(1, -24, 0, 26)
StatusBar.Position = UDim2.new(0, 12, 1, -30)
StatusBar.BackgroundColor3 = Color3.fromRGB(24, 27, 38)
StatusBar.TextColor3 = Color3.fromRGB(160, 185, 230)
StatusBar.Font = Enum.Font.Gotham
StatusBar.TextSize = 12
StatusBar.Text = "Status: Sẵn sàng"
StatusBar.Parent = MainFrame
Instance.new("UICorner", StatusBar).CornerRadius = UDim.new(0, 6)

-- UI Builder: Toggle Button
local function createToggle(text, defaultState, callback)
    local state = defaultState
    local Row = Instance.new("Frame")
    Row.Size = UDim2.new(1, -6, 0, 40)
    Row.BackgroundColor3 = Color3.fromRGB(26, 30, 42)
    Row.BorderSizePixel = 0
    Row.Parent = Content
    Instance.new("UICorner", Row).CornerRadius = UDim.new(0, 8)

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -80, 1, 0)
    Label.Position = UDim2.new(0, 12, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = text
    Label.TextColor3 = Color3.fromRGB(225, 232, 245)
    Label.Font = Enum.Font.GothamMedium
    Label.TextSize = 13
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Row

    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(0, 56, 0, 26)
    Btn.Position = UDim2.new(1, -66, 0.5, -13)
    Btn.BackgroundColor3 = state and Color3.fromRGB(65, 165, 105) or Color3.fromRGB(58, 64, 82)
    Btn.Text = state and "ON" or "OFF"
    Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Btn.Font = Enum.Font.GothamBold
    Btn.TextSize = 11
    Btn.Parent = Row
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)

    Btn.MouseButton1Click:Connect(function()
        state = not state
        TweenService:Create(Btn, TweenInfo.new(0.15), {
            BackgroundColor3 = state and Color3.fromRGB(65, 165, 105) or Color3.fromRGB(58, 64, 82)
        }):Play()
        Btn.Text = state and "ON" or "OFF"
        callback(state)
    end)
end

-- Create Controls
createToggle("Auto Farm Level (Bay nhận Q + Đánh quái)", getgenv().NghungConfig.AutoFarm, function(v)
    getgenv().NghungConfig.AutoFarm = v
    if not v then stopTween() end
end)

createToggle("Auto Stats: Melee (Tự cộng điểm đấm)", getgenv().NghungConfig.AutoStats, function(v)
    getgenv().NghungConfig.AutoStats = v
end)

createToggle("Fast Attack (Đấm nhanh)", getgenv().NghungConfig.FastAttack, function(v)
    getgenv().NghungConfig.FastAttack = v
end)

createToggle("Auto Accept Quest (Tự nhận nhiệm vụ)", getgenv().NghungConfig.AutoAcceptQuest, function(v)
    getgenv().NghungConfig.AutoAcceptQuest = v
end)

-- Stat Selector Row
local statList = { "Melee", "Defense", "Sword", "Gun", "Demon Fruit" }
local currentStatIdx = 1
local StatBtn = Instance.new("TextButton")
StatBtn.Size = UDim2.new(1, -6, 0, 38)
StatBtn.BackgroundColor3 = Color3.fromRGB(32, 38, 56)
StatBtn.Text = "Ưu tiên cộng điểm: Melee (bấm để đổi)"
StatBtn.TextColor3 = Color3.fromRGB(190, 210, 255)
StatBtn.Font = Enum.Font.GothamMedium
StatBtn.TextSize = 12
StatBtn.Parent = Content
Instance.new("UICorner", StatBtn).CornerRadius = UDim.new(0, 8)

StatBtn.MouseButton1Click:Connect(function()
    currentStatIdx = (currentStatIdx % #statList) + 1
    local selected = statList[currentStatIdx]
    getgenv().NghungConfig.StatPriority = selected
    StatBtn.Text = "Ưu tiên cộng điểm: " .. selected .. " (bấm để đổi)"
end)

-- Minimize Toggle
local isMinimized = false
MinBtn.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    Content.Visible = not isMinimized
    StatusBar.Visible = not isMinimized
    TweenService:Create(MainFrame, TweenInfo.new(0.2), {
        Size = isMinimized and UDim2.new(0, 460, 0, 42) or UDim2.new(0, 460, 0, 310)
    }):Play()
    MinBtn.Text = isMinimized and "+" or "-"
end)

--========================================================--
--                   MAIN AUTOMATION                      --
--========================================================--
-- Loop 1: Auto Stats
task.spawn(function()
    while task.wait(0.8) do
        if getgenv().NghungConfig.AutoStats then
            local points = getStatPoints()
            local commF = getCommF()
            if points > 0 and commF then
                local addAmt = math.min(points, getgenv().NghungConfig.StatAmount)
                pcall(function()
                    commF:InvokeServer("AddPoint", getgenv().NghungConfig.StatPriority, addAmt)
                end)
            end
        end
    end
end)

-- Loop 2: Auto Farm Level + Quest + Tween Fly
task.spawn(function()
    while task.wait(0.25) do
        local seaNum, seaName = getCurrentSea()
        local level = getLevel()
        StatusBar.Text = string.format("%s | Lv.%d | Points: %d | %s",
            seaName, level, getStatPoints(),
            getgenv().NghungConfig.AutoFarm and "Đang Farm..." or "Tạm dừng")

        if getgenv().NghungConfig.AutoFarm then
            local qData = getQuestData(level, seaNum)
            equipWeapon(getgenv().NghungConfig.WeaponType)

            if qData then
                if getgenv().NghungConfig.AutoAcceptQuest and not hasActiveQuest() then
                    StatusBar.Text = "Đang bay tới nhận nhiệm vụ: " .. qData.QuestName
                    tweenToPosition(qData.NPCPos + Vector3.new(0, 3, 0))
                    local commF = getCommF()
                    if commF then
                        pcall(function()
                            commF:InvokeServer("StartQuest", qData.QuestName, qData.QuestIndex)
                        end)
                    end
                    task.wait(0.4)
                else
                    local enemy = findNearestEnemy(qData.Enemy)
                    if enemy and enemy:FindFirstChild("HumanoidRootPart") then
                        local mobPos = enemy.HumanoidRootPart.Position
                        StatusBar.Text = "Đang đánh: " .. qData.Enemy
                        tweenToPosition(mobPos + Vector3.new(0, getgenv().NghungConfig.FarmHeight, 0))
                        if getgenv().NghungConfig.FastAttack then
                            performAttack()
                            task.wait(getgenv().NghungConfig.AttackDelay)
                        end
                    else
                        StatusBar.Text = "Đang chờ quái: " .. qData.Enemy
                        tweenToPosition(qData.MobPos + Vector3.new(0, getgenv().NghungConfig.FarmHeight, 0))
                    end
                end
            else
                StatusBar.Text = "Không tìm thấy nhiệm vụ cho Sea hiện tại."
            end
        end
    end
end)

print("[NGHUNG HUB] Đã tải thành công! Sea:", select(2, getCurrentSea()), "| Level:", getLevel())
