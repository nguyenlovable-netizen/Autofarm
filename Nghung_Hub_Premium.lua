--========================================================--
--               Nghung Hub by Nghung [Premium]           --
--  Complete Upgrade: Toast Notification (Bottom-Right),  --
--  Fruit Names in Status + Collect Status,               --
--  Exact Quest Progress Check (Never Leave Unfinished),  --
--  Random Fruit, Find Fruit on Server/Respawn           --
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
    FindFruit = false,
    AutoRandomFruit = false,
    AttackCooldown = 0.08,
    ReachRadius = 70,
    FarmHeight = 8,
    TweenSpeed = 240,
    WeaponType = "Combat",
    BringDistance = 260
}

-- Quản lý nhiệm vụ chặt chẽ theo 3 trạng thái:
-- "YES"     : Đang có nhiệm vụ (đã đọc tiến độ cur/req hoặc xác nhận đang làm)
-- "NO"      : Chưa có nhiệm vụ (chưa nhận hoặc đã hoàn thành đủ số lượng)
-- "UNKNOWN" : Chưa thể kết luận chắc chắn (vừa bấm nhận NV hoặc UI đang cập nhật)
local questState = {
    Name = nil,
    Status = "NO",
    Completed = false,
    Cur = nil,
    Req = nil,
    AcceptRequestedAt = 0,
    LastConfirmedActiveAt = 0,
    LastVisibleProgressAt = 0,
    LastCompletedAt = 0,
    AwaitingAcceptConfirm = false,
    LastRawText = nil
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

--========================================================--
--         UI SETUP (POLISHED GLASS + BOTTOM-RIGHT TOAST) --
--========================================================--
local guiParent = pcall(function() return CoreGui.Name end) and CoreGui or playerGui
for _, name in ipairs({
    "NghungHubUI", "NghungHubV2", "NghungHubV3", "NghungHubV4",
    "NghungHubPremium", "NghungBananaHub", "NghungBananaHubV6",
    "NghungBananaHubV7", "NghungGlassHubV8", "NghungGlassHubV9", "NghungGlassHubV10"
}) do
    local old = guiParent:FindFirstChild(name)
    if old then old:Destroy() end
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NghungHubPremium"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = guiParent

local GlassBg = Color3.fromRGB(16, 19, 27)
local GlassPanel = Color3.fromRGB(26, 31, 43)
local Accent = Color3.fromRGB(92, 206, 255)
local AccentPurple = Color3.fromRGB(146, 128, 255)
local AccentSoft = Color3.fromRGB(58, 136, 208)
local TextMain = Color3.fromRGB(246, 249, 255)
local TextSub = Color3.fromRGB(164, 176, 198)
local StrokeCol = Color3.fromRGB(255, 255, 255)

-- Khung thông báo góc dưới bên phải kiểu Banana Hub (AVT + Tên script + Tiêu đề + Nội dung)
local ToastHolder = Instance.new("Frame")
ToastHolder.Size = UDim2.new(0, 310, 1, -20)
ToastHolder.Position = UDim2.new(1, -322, 0, 10)
ToastHolder.BackgroundTransparency = 1
ToastHolder.BorderSizePixel = 0
ToastHolder.Parent = ScreenGui

local toastLayout = Instance.new("UIListLayout", ToastHolder)
toastLayout.Padding = UDim.new(0, 8)
toastLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
toastLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom

local function getPlayerAvatarUrl()
    local ok, url = pcall(function()
        return Players:GetUserThumbnailAsync(player.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
    end)
    return (ok and url) or "rbxasset://textures/ui/GuiImagePlaceholder.png"
end

local cachedAvatarUrl = getPlayerAvatarUrl()

local NotifyYellow = Color3.fromRGB(255, 205, 40)
local NotifyMuted = Color3.fromRGB(150, 155, 168)

-- Thông báo kiểu pop-up góc dưới phải: trượt từ mép phải vào, thanh vàng đếm ngược ở cạnh dưới.
-- Đặt icon riêng: getgenv().NghungConfig.NotifyIcon = "rbxassetid://ID_ANH"
local function notifyBanner(titleText, bodyText, accentColor, duration)
    local dur = duration or 4.0

    -- Mặc định vàng; "tắt" -> xám; đỏ (lỗi/thất bại) -> giữ đỏ
    local col = NotifyYellow
    if accentColor == TextSub then
        col = NotifyMuted
    elseif accentColor and accentColor.R > 0.9 and accentColor.G < 0.6 then
        col = accentColor
    end

    -- Giữ tối đa 4 thông báo cùng lúc
    local olds = {}
    for _, c in ipairs(ToastHolder:GetChildren()) do
        if c:IsA("Frame") then table.insert(olds, c) end
    end
    while #olds >= 4 do
        table.remove(olds, 1):Destroy()
    end

    -- wrapper do UIListLayout quản lý vị trí; card bên trong mới được tween trượt
    local wrap = Instance.new("Frame")
    wrap.Size = UDim2.new(0, 304, 0, 74)
    wrap.BackgroundTransparency = 1
    wrap.BorderSizePixel = 0
    wrap.Parent = ToastHolder

    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, 0, 1, 0)
    card.Position = UDim2.new(0, 340, 0, 0)
    card.BackgroundColor3 = Color3.fromRGB(18, 18, 20)
    card.BackgroundTransparency = 0.1
    card.BorderSizePixel = 0
    card.Parent = wrap
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 8)

    local cStroke = Instance.new("UIStroke", card)
    cStroke.Color = col
    cStroke.Transparency = 0.55
    cStroke.Thickness = 1

    -- Icon bên trái
    local iconFrame = Instance.new("Frame")
    iconFrame.Size = UDim2.new(0, 46, 0, 46)
    iconFrame.Position = UDim2.new(0, 12, 0.5, -24)
    iconFrame.BackgroundColor3 = Color3.fromRGB(32, 32, 36)
    iconFrame.BorderSizePixel = 0
    iconFrame.Parent = card
    Instance.new("UICorner", iconFrame).CornerRadius = UDim.new(0, 8)
    local iconStroke = Instance.new("UIStroke", iconFrame)
    iconStroke.Color = col
    iconStroke.Transparency = 0.4
    iconStroke.Thickness = 1

    local customIcon = getgenv().NghungConfig and getgenv().NghungConfig.NotifyIcon
    if type(customIcon) == "string" and customIcon ~= "" then
        local img = Instance.new("ImageLabel")
        img.Size = UDim2.new(1, -4, 1, -4)
        img.Position = UDim2.new(0, 2, 0, 2)
        img.BackgroundTransparency = 1
        img.Image = customIcon
        img.Parent = iconFrame
        Instance.new("UICorner", img).CornerRadius = UDim.new(0, 7)
    else
        local emo = Instance.new("TextLabel")
        emo.Size = UDim2.new(1, 0, 1, 0)
        emo.BackgroundTransparency = 1
        emo.Text = "🍌"
        emo.TextSize = 26
        emo.Font = Enum.Font.GothamBold
        emo.TextColor3 = col
        emo.Parent = iconFrame
    end

    -- Tag tên hub (nhỏ, góc phải trên)
    local hubTag = Instance.new("TextLabel")
    hubTag.Size = UDim2.new(0, 90, 0, 12)
    hubTag.Position = UDim2.new(1, -98, 0, 7)
    hubTag.BackgroundTransparency = 1
    hubTag.Text = "NGHUNG HUB"
    hubTag.TextColor3 = NotifyMuted
    hubTag.Font = Enum.Font.GothamBold
    hubTag.TextSize = 8
    hubTag.TextXAlignment = Enum.TextXAlignment.Right
    hubTag.Parent = card

    -- Tiêu đề (đậm, vàng)
    local titleLbl = Instance.new("TextLabel")
    titleLbl.Size = UDim2.new(1, -150, 0, 18)
    titleLbl.Position = UDim2.new(0, 68, 0, 8)
    titleLbl.BackgroundTransparency = 1
    titleLbl.Text = tostring(titleText or "Notification")
    titleLbl.TextColor3 = col
    titleLbl.Font = Enum.Font.GothamBold
    titleLbl.TextSize = 13
    titleLbl.TextXAlignment = Enum.TextXAlignment.Left
    titleLbl.TextTruncate = Enum.TextTruncate.AtEnd
    titleLbl.Parent = card

    -- Nội dung (sans-serif, trắng/xám nhạt)
    local bodyLbl = Instance.new("TextLabel")
    bodyLbl.Size = UDim2.new(1, -80, 0, 32)
    bodyLbl.Position = UDim2.new(0, 68, 0, 28)
    bodyLbl.BackgroundTransparency = 1
    bodyLbl.Text = tostring(bodyText or "")
    bodyLbl.TextColor3 = Color3.fromRGB(226, 228, 234)
    bodyLbl.Font = Enum.Font.Gotham
    bodyLbl.TextSize = 11
    bodyLbl.TextWrapped = true
    bodyLbl.TextXAlignment = Enum.TextXAlignment.Left
    bodyLbl.TextYAlignment = Enum.TextYAlignment.Top
    bodyLbl.Parent = card

    -- Thanh tiến trình vàng chạy dọc cạnh dưới
    local progBg = Instance.new("Frame")
    progBg.Size = UDim2.new(1, -20, 0, 2)
    progBg.Position = UDim2.new(0, 10, 1, -5)
    progBg.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    progBg.BackgroundTransparency = 0.9
    progBg.BorderSizePixel = 0
    progBg.Parent = card

    local progFill = Instance.new("Frame")
    progFill.Size = UDim2.new(1, 0, 1, 0)
    progFill.BackgroundColor3 = col
    progFill.BorderSizePixel = 0
    progFill.Parent = progBg

    task.spawn(function()
        -- Trượt vào từ mép phải
        TweenService:Create(card, TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            Position = UDim2.new(0, 0, 0, 0)
        }):Play()
        TweenService:Create(progFill, TweenInfo.new(dur, Enum.EasingStyle.Linear), {
            Size = UDim2.new(0, 0, 1, 0)
        }):Play()
        task.wait(dur)
        if card and card.Parent then
            -- Trượt ngược ra mép phải rồi xóa
            local outTween = TweenService:Create(card, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
                Position = UDim2.new(0, 340, 0, 0)
            })
            outTween:Play()
            outTween.Completed:Wait()
        end
        if wrap and wrap.Parent then
            wrap:Destroy()
        end
    end)
end

--========================================================--
--         QUEST SCANNER & STRICT PROGRESS ENGINE         --
--========================================================--
-- Trích xuất tiến độ nhiệm vụ dạng a/b từ một container UI
local function extractQuestProgress(container)
    if not container or not container:IsA("GuiObject") then
        return nil, nil, nil
    end

    local bestCur, bestReq, bestText = nil, nil, nil
    local bestScore = -1

    for _, obj in ipairs(container:GetDescendants()) do
        if obj:IsA("TextLabel") and obj.Visible and typeof(obj.Text) == "string" then
            local txt = obj.Text
            local cur, req = string.match(txt, "%((%d+)%s*/%s*(%d+)%)")
            if not cur then
                cur, req = string.match(txt, "(%d+)%s*/%s*(%d+)")
            end
            if cur and req then
                local cNum = tonumber(cur)
                local rNum = tonumber(req)
                if cNum and rNum and rNum > 0 and rNum <= 100 and cNum <= rNum then
                    local lower = string.lower(txt)
                    local parentName = obj.Parent and string.lower(obj.Parent.Name) or ""
                    local score = 1

                    if string.find(lower, "quest", 1, true)
                        or string.find(lower, "nhiệm vụ", 1, true)
                        or string.find(lower, "defeat", 1, true)
                        or string.find(lower, "đánh bại", 1, true)
                        or string.find(lower, "kill", 1, true)
                        or string.find(parentName, "quest", 1, true) then
                        score = 10
                    end

                    if not string.find(lower, "máu", 1, true)
                        and not string.find(lower, "năng lượng", 1, true)
                        and not string.find(lower, "exp", 1, true)
                        and score > bestScore then
                        bestScore = score
                        bestCur = cNum
                        bestReq = rNum
                        bestText = txt
                    end
                end
            end
        end
    end

    return bestCur, bestReq, bestText
end

-- Quét toàn bộ khung nhiệm vụ trong PlayerGui (kể cả khi tên frame/label đổi theo ngôn ngữ)
local function scanQuestGui()
    local rootsToCheck = {}

    local questContainer = playerGui:FindFirstChild("QuestContainer")
    if questContainer then
        table.insert(rootsToCheck, questContainer)
    end

    local mainGui = playerGui:FindFirstChild("Main")
    if mainGui then
        local questFrame = mainGui:FindFirstChild("Quest")
        if questFrame then
            table.insert(rootsToCheck, questFrame)
        end
        for _, child in ipairs(mainGui:GetChildren()) do
            if child ~= questFrame and child:IsA("GuiObject") and string.find(string.lower(child.Name), "quest", 1, true) then
                table.insert(rootsToCheck, child)
            end
        end
    end

    for _, guiChild in ipairs(playerGui:GetChildren()) do
        if guiChild ~= questContainer and guiChild ~= mainGui and guiChild:IsA("GuiObject") then
            local nLower = string.lower(guiChild.Name)
            if string.find(nLower, "quest", 1, true) or string.find(nLower, "nhiem", 1, true) then
                table.insert(rootsToCheck, guiChild)
            end
        end
    end

    local anyVisibleFrame = false
    for _, rootObj in ipairs(rootsToCheck) do
        if rootObj:IsA("GuiObject") and rootObj.Visible then
            anyVisibleFrame = true
            local cur, req, rawTxt = extractQuestProgress(rootObj)
            if cur and req then
                return "PROGRESS", cur, req, rawTxt
            end
        end
    end

    -- Quét dự phòng toàn PlayerGui nếu game đặt khung nhiệm vụ ở tên khác
    if not anyVisibleFrame then
        for _, obj in ipairs(playerGui:GetDescendants()) do
            if obj:IsA("TextLabel") and obj.Visible and typeof(obj.Text) == "string" then
                local txt = obj.Text
                local cur, req = string.match(txt, "%((%d+)%s*/%s*(%d+)%)")
                if not cur then
                    cur, req = string.match(txt, "(%d+)%s*/%s*(%d+)")
                end
                if cur and req then
                    local cNum, rNum = tonumber(cur), tonumber(req)
                    local lower = string.lower(txt)
                    if cNum and rNum and rNum > 0 and rNum <= 100 and cNum <= rNum
                        and (string.find(lower, "đánh bại", 1, true) or string.find(lower, "defeat", 1, true) or string.find(lower, "nhiệm vụ", 1, true) or string.find(lower, "quest", 1, true)) then
                        return "PROGRESS", cNum, rNum, txt
                    end
                end
            end
        end
    end

    if anyVisibleFrame then
        return "VISIBLE_NO_PROGRESS", nil, nil, nil
    end

    return "HIDDEN", nil, nil, nil
end

local function resetQuestState(newName)
    questState.Name = newName
    questState.Status = "NO"
    questState.Completed = false
    questState.Cur = nil
    questState.Req = nil
    questState.AcceptRequestedAt = 0
    questState.LastConfirmedActiveAt = 0
    questState.LastVisibleProgressAt = 0
    questState.LastCompletedAt = 0
    questState.AwaitingAcceptConfirm = false
    questState.LastRawText = nil
    questState.HiddenSince = nil
end

local function markQuestAcceptRequested(questName)
    if questState.Name ~= questName then
        resetQuestState(questName)
    end
    questState.AcceptRequestedAt = os.clock()
    questState.AwaitingAcceptConfirm = true
    questState.HiddenSince = nil
    questState.Status = "UNKNOWN"
end

-- YES: khung NV đang hiện | NO: khung ẩn đủ lâu | UNKNOWN: chưa chắc, không về NPC
local function evaluateQuestComplete(expectedQuestName)
    local now = os.clock()

    if questState.Name ~= expectedQuestName then
        local keepHidden = questState.HiddenSince
        resetQuestState(expectedQuestName)
        questState.HiddenSince = keepHidden
    end

    local mainGui = playerGui:FindFirstChild("Main")
    local frame = mainGui and mainGui:FindFirstChild("Quest")

    -- Không tìm thấy khung: chưa biết
    if not frame then
        questState.HiddenSince = nil
        questState.Status = "UNKNOWN"
        return "UNKNOWN", false, questState.Cur, questState.Req
    end

    if frame.Visible then
        questState.HiddenSince = nil
        questState.AwaitingAcceptConfirm = false
        -- Số tiến độ chỉ để hiển thị, không dùng để quyết định đã xong
        local cur, req = extractQuestProgress(frame)
        if cur then
            questState.Cur, questState.Req = cur, req
        end
        questState.Status = "YES"
        return "YES", false, questState.Cur, questState.Req
    end

    -- Vừa bấm nhận: chờ UI tối đa 6 giây
    if questState.AwaitingAcceptConfirm and (now - questState.AcceptRequestedAt) < 6 then
        questState.Status = "UNKNOWN"
        return "UNKNOWN", false, nil, nil
    end

    -- Ẩn liên tục 2 giây mới coi là hết NV, tránh UI chớp
    questState.HiddenSince = questState.HiddenSince or now
    if (now - questState.HiddenSince) < 2 then
        questState.Status = "UNKNOWN"
        return "UNKNOWN", false, questState.Cur, questState.Req
    end

    questState.AwaitingAcceptConfirm = false
    questState.Cur, questState.Req = nil, nil
    questState.Status = "NO"
    return "NO", false, nil, nil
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

--========================================================--
--         FRUIT SCANNER (SERVER & RESPAWN) + RANDOM       --
--========================================================--
local function cleanFruitName(rawName)
    local s = tostring(rawName or "Fruit")
    s = string.gsub(s, "%s*Fruit%s*$", "")
    s = string.gsub(s, "^%s+", "")
    s = string.gsub(s, "%s+$", "")
    return s ~= "" and s or tostring(rawName)
end

local function isFruitObject(obj)
    if not obj then return false end
    if obj:IsA("Tool") then
        if string.find(string.lower(obj.Name), "fruit", 1, true) then
            return true
        end
        if obj:FindFirstChild("Handle") and (obj:FindFirstChild("EatRemote") or obj:FindFirstChild("Fruit") or string.find(string.lower(obj.Name), "nomi")) then
            return true
        end
    elseif obj:IsA("Model") then
        local hasHandle = obj:FindFirstChild("Handle") or obj:FindFirstChildWhichIsA("BasePart")
        if hasHandle and (string.find(string.lower(obj.Name), "fruit", 1, true) or obj:FindFirstChild("Fruit") or obj:FindFirstChildWhichIsA("ClickDetector") or obj:FindFirstChildWhichIsA("ProximityPrompt")) then
            return true
        end
    end
    return false
end

local function getFruitAnchorPos(fruitObj)
    if not fruitObj then return nil end
    if fruitObj:IsA("BasePart") then
        return fruitObj.Position
    end
    local part = fruitObj:FindFirstChild("Handle") or fruitObj:FindFirstChildWhichIsA("BasePart")
    return part and part.Position or nil
end

local function findSpawnedFruits()
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local refPos = root and root.Position or Vector3.zero

    local bestFruit = nil
    local bestPos = nil
    local bestDist = math.huge
    local fruitNames = {}

    for _, obj in ipairs(workspace:GetDescendants()) do
        if isFruitObject(obj) and not obj:IsDescendantOf(char or workspace) then
            local pos = getFruitAnchorPos(obj)
            if pos and pos.Y > -500 then
                table.insert(fruitNames, cleanFruitName(obj.Name))
                local d = (pos - refPos).Magnitude
                if d < bestDist then
                    bestDist = d
                    bestFruit = obj
                    bestPos = pos
                end
            end
        end
    end

    return bestFruit, bestPos, fruitNames
end

local function collectFruit(fruitObj, fruitPos, seaNum)
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not fruitObj or not fruitPos or not root then return end

    moveTo(fruitPos + Vector3.new(0, 2.5, 0), seaNum)

    if (root.Position - fruitPos).Magnitude <= 14 then
        holdPosition()
        pcall(function()
            root.CFrame = CFrame.new(fruitPos + Vector3.new(0, 1, 0))
        end)
        for _, desc in ipairs(fruitObj:GetDescendants()) do
            if desc:IsA("ClickDetector") then
                pcall(function()
                    fireclickdetector(desc)
                end)
            elseif desc:IsA("ProximityPrompt") then
                pcall(function()
                    fireproximityprompt(desc)
                end)
            end
        end
    end
end

local function tryRandomFruit()
    local commF = getCommF()
    if not commF then
        return false, "Không tìm thấy Remote (CommF_)"
    end

    local ok, res = pcall(function()
        return commF:InvokeServer("Cousin", "Buy")
    end)

    if not ok then
        return false, "Lỗi kết nối server hoặc chưa đủ điều kiện quay trái"
    end

    if res == false or res == nil then
        return false, "Chưa đủ tiền (Beli) hoặc chưa hết thời gian hồi quay trái"
    end

    local resStr = tostring(res)
    local lower = string.lower(resStr)
    if string.find(lower, "wait", 1, true) or string.find(lower, "cooldown", 1, true) or string.find(lower, "time", 1, true) then
        return false, "Chưa hết thời gian chờ quay trái"
    end
    if string.find(lower, "beli", 1, true) or string.find(lower, "money", 1, true) or string.find(lower, "afford", 1, true) then
        return false, "Chưa đủ tiền Beli để quay trái"
    end
    if string.find(lower, "level", 1, true) then
        return false, "Chưa đủ cấp độ để quay trái"
    end

    return true, "Nhận được trái: " .. cleanFruitName(resStr)
end

--========================================================--
--                  QUEST DATABASE (SEA 1-3)              --
--========================================================--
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

--========================================================--
--         DI CHUYỂN TRỰC TIẾP & BÁM BÃI QUÁI             --
--========================================================--
local currentTween = nil
local currentGoalPos = nil
local lastTeleportTry = 0

function stopTween()
    currentGoalPos = nil
    if currentTween then
        pcall(function()
            currentTween:Cancel()
        end)
        currentTween = nil
    end
end

function holdPosition()
    stopTween()
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if root then
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
    end
end

local function handleSpecialIslandTravel(targetPos, seaNum)
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return false end

    local now = os.clock()
    local commF = getCommF()
    local myPos = root.Position

    if seaNum == 1 then
        if targetPos.Y > 3500 and myPos.Y < 2500 then
            local portalEntrance = Vector3.new(-4607, 872, -1667)
            if (myPos - portalEntrance).Magnitude > 14 then
                return false, portalEntrance
            else
                holdPosition()
                if commF and (now - lastTeleportTry) > 1.2 then
                    lastTeleportTry = now
                    pcall(function()
                        commF:InvokeServer("requestEntrance", Vector3.new(-7894, 5547, -380))
                    end)
                end
                return true
            end
        end

        if targetPos.Y < 2000 and myPos.Y > 3500 then
            local portalExit = Vector3.new(-7894, 5547, -380)
            if (myPos - portalExit).Magnitude > 14 then
                return false, portalExit
            else
                holdPosition()
                if commF and (now - lastTeleportTry) > 1.2 then
                    lastTeleportTry = now
                    pcall(function()
                        commF:InvokeServer("requestEntrance", Vector3.new(-4607, 874, -1667))
                    end)
                end
                return true
            end
        end

        if targetPos.X > 50000 and myPos.X < 40000 then
            local whirlpoolPos = Vector3.new(3864, 5, -1926)
            if (myPos - whirlpoolPos).Magnitude > 15 then
                return false, whirlpoolPos
            else
                holdPosition()
                if commF and (now - lastTeleportTry) > 1.2 then
                    lastTeleportTry = now
                    pcall(function()
                        commF:InvokeServer("requestEntrance", Vector3.new(61163, 11, 1819))
                    end)
                end
                return true
            end
        end

        if targetPos.X < 40000 and myPos.X > 50000 then
            local fishmanExit = Vector3.new(61163, 11, 1819)
            if (myPos - fishmanExit).Magnitude > 15 then
                return false, fishmanExit
            else
                holdPosition()
                if commF and (now - lastTeleportTry) > 1.2 then
                    lastTeleportTry = now
                    pcall(function()
                        commF:InvokeServer("requestEntrance", Vector3.new(3864, 6, -1926))
                    end)
                end
                return true
            end
        end

    elseif seaNum == 2 then
        if targetPos.Z > 25000 and myPos.Z < 15000 then
            local shipEntrance = Vector3.new(-6508, 89, -132)
            if (myPos - shipEntrance).Magnitude > 14 then
                return false, shipEntrance
            else
                holdPosition()
                if commF and (now - lastTeleportTry) > 1.2 then
                    lastTeleportTry = now
                    pcall(function()
                        commF:InvokeServer("requestEntrance", Vector3.new(923, 126, 32852))
                    end)
                end
                return true
            end
        end

        if targetPos.Z < 15000 and myPos.Z > 25000 then
            local shipExit = Vector3.new(923, 126, 32852)
            if (myPos - shipExit).Magnitude > 14 then
                return false, shipExit
            else
                holdPosition()
                if commF and (now - lastTeleportTry) > 1.2 then
                    lastTeleportTry = now
                    pcall(function()
                        commF:InvokeServer("requestEntrance", Vector3.new(-6508, 89, -132))
                    end)
                end
                return true
            end
        end

    elseif seaNum == 3 then
        local isTargetHydra = (targetPos - Vector3.new(5749, 611, -276)).Magnitude < 2200
        local isMyHydra = (myPos - Vector3.new(5749, 611, -276)).Magnitude < 2200
        if isTargetHydra and not isMyHydra and (myPos - targetPos).Magnitude > 3500 then
            if commF and (now - lastTeleportTry) > 2 then
                lastTeleportTry = now
                pcall(function()
                    commF:InvokeServer("requestEntrance", Vector3.new(5749, 611, -276))
                end)
                return true
            end
        end
    end

    return false, nil
end

function moveTo(targetPos, seaNum)
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end

    if seaNum then
        local handled, waypoint = handleSpecialIslandTravel(targetPos, seaNum)
        if handled then
            return
        elseif waypoint then
            targetPos = waypoint
        end
    end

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

    local speed = math.max(getgenv().NghungConfig.TweenSpeed, 120)
    local duration = math.clamp(dist / speed, 0.05, 14)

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
    if getgenv().NghungConfig.AutoFarm or getgenv().NghungConfig.FindFruit then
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
--         NHẬN DIỆN QUÁI + GOM & ĐÁNH TRỰC TIẾP          --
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
            if (mRoot.Position - referencePos).Magnitude <= 900 then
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
                if (mRoot.Position - referencePos).Magnitude <= 260 then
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

local function bringMobs(mobList, fixedCenter)
    if not getgenv().NghungConfig.BringMob then return end
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end

    pcall(function()
        if sethiddenproperty then
            sethiddenproperty(player, "SimulationRadius", math.huge)
        end
    end)

    for _, mob in ipairs(mobList) do
        if isRealAliveMob(mob) then
            local mRoot = mob:FindFirstChild("HumanoidRootPart")
            local distToCenter = (mRoot.Position - fixedCenter).Magnitude
            if distToCenter > 3 and distToCenter <= getgenv().NghungConfig.BringDistance then
                pcall(function()
                    mRoot.CFrame = CFrame.new(fixedCenter.X, fixedCenter.Y, fixedCenter.Z)
                    mRoot.AssemblyLinearVelocity = Vector3.zero
                    mRoot.CanCollide = false
                end)
            end
        end
    end
end

local function doFastAttack(mobList, primaryTarget)
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not char or not root then return end

    local tool = equipWeapon(getgenv().NghungConfig.WeaponType)
    if not tool then return end

    pcall(function()
        tool:Activate()
    end)

    pcall(function()
        local cam = workspace.CurrentCamera
        local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
        VirtualUser:CaptureController()
        VirtualUser:ClickButton1(Vector2.new(vp.X * 0.5, vp.Y * 0.5), cam.CFrame)
    end)

    pcall(function()
        local modules = ReplicatedStorage:FindFirstChild("Modules")
        local net = modules and modules:FindFirstChild("Net")
        if net then
            local regAttack = net:FindFirstChild("RE/RegisterAttack")
            local regHit = net:FindFirstChild("RE/RegisterHit")
            if regAttack then
                regAttack:FireServer(0)
            end
            if regHit then
                local hits = {}
                if primaryTarget and isRealAliveMob(primaryTarget) then
                    local pRoot = primaryTarget:FindFirstChild("HumanoidRootPart")
                    if (pRoot.Position - root.Position).Magnitude <= getgenv().NghungConfig.ReachRadius then
                        table.insert(hits, { primaryTarget, pRoot })
                    end
                end

                if mobList then
                    for _, mob in ipairs(mobList) do
                        if mob ~= primaryTarget and isRealAliveMob(mob) then
                            local mRoot = mob:FindFirstChild("HumanoidRootPart")
                            if (mRoot.Position - root.Position).Magnitude <= getgenv().NghungConfig.ReachRadius then
                                table.insert(hits, { mob, mRoot })
                            end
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
--      Nghung Hub by Nghung [Premium] - POLISHED UI      --
--========================================================--
local ToggleBubble = Instance.new("TextButton")
ToggleBubble.Size = UDim2.new(0, 44, 0, 44)
ToggleBubble.Position = UDim2.new(0, 14, 0.24, 0)
ToggleBubble.BackgroundColor3 = GlassBg
ToggleBubble.BackgroundTransparency = 0.2
ToggleBubble.Text = "NH"
ToggleBubble.TextColor3 = Accent
ToggleBubble.Font = Enum.Font.GothamBold
ToggleBubble.TextSize = 14
ToggleBubble.Active = true
ToggleBubble.Draggable = true
ToggleBubble.Visible = false
ToggleBubble.Parent = ScreenGui
Instance.new("UICorner", ToggleBubble).CornerRadius = UDim.new(1, 0)
local bStroke = Instance.new("UIStroke", ToggleBubble)
bStroke.Color = Accent
bStroke.Transparency = 0.35
bStroke.Thickness = 1.5

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 474, 0, 286)
Main.Position = UDim2.new(0.5, -237, 0.5, -143)
Main.BackgroundColor3 = GlassBg
Main.BackgroundTransparency = 0.26
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 14)

local mainGrad = Instance.new("UIGradient", Main)
mainGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(24, 30, 46)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(14, 17, 26))
})
mainGrad.Rotation = 135

local mainStroke = Instance.new("UIStroke", Main)
mainStroke.Color = StrokeCol
mainStroke.Transparency = 0.72
mainStroke.Thickness = 1.2

local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 38)
TopBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TopBar.BackgroundTransparency = 0.94
TopBar.BorderSizePixel = 0
TopBar.Parent = Main
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 14)

local accentStrip = Instance.new("Frame")
accentStrip.Size = UDim2.new(0, 4, 0, 18)
accentStrip.Position = UDim2.new(0, 12, 0.5, -9)
accentStrip.BackgroundColor3 = Accent
accentStrip.BorderSizePixel = 0
accentStrip.Parent = TopBar
Instance.new("UICorner", accentStrip).CornerRadius = UDim.new(1, 0)

local divider = Instance.new("Frame")
divider.Size = UDim2.new(1, -24, 0, 1)
divider.Position = UDim2.new(0, 12, 1, -1)
divider.BackgroundColor3 = StrokeCol
divider.BackgroundTransparency = 0.85
divider.BorderSizePixel = 0
divider.Parent = TopBar

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -96, 1, 0)
Title.Position = UDim2.new(0, 24, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "Nghung Hub by Nghung [Premium]"
Title.TextColor3 = TextMain
Title.Font = Enum.Font.GothamBold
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
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 7)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 24, 0, 24)
CloseBtn.Position = UDim2.new(1, -28, 0.5, -12)
CloseBtn.BackgroundColor3 = Color3.fromRGB(238, 86, 98)
CloseBtn.BackgroundTransparency = 0.25
CloseBtn.Text = "×"
CloseBtn.TextColor3 = TextMain
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 14
CloseBtn.Parent = TopBar
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 7)

MinBtn.MouseButton1Click:Connect(function()
    TweenService:Create(Main, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        BackgroundTransparency = 1
    }):Play()
    task.wait(0.12)
    Main.Visible = false
    ToggleBubble.Visible = true
end)
ToggleBubble.MouseButton1Click:Connect(function()
    Main.Visible = true
    ToggleBubble.Visible = false
    TweenService:Create(Main, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        BackgroundTransparency = 0.26
    }):Play()
end)
CloseBtn.MouseButton1Click:Connect(function()
    getgenv().NghungConfig.AutoFarm = false
    getgenv().NghungConfig.AutoStats = false
    getgenv().NghungConfig.FindFruit = false
    getgenv().NghungConfig.AutoRandomFruit = false
    holdPosition()
    ScreenGui:Destroy()
end)

local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 118, 1, -76)
Sidebar.Position = UDim2.new(0, 10, 0, 46)
Sidebar.BackgroundColor3 = GlassPanel
Sidebar.BackgroundTransparency = 0.45
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 10)
local sStroke = Instance.new("UIStroke", Sidebar)
sStroke.Color = StrokeCol
sStroke.Transparency = 0.84
sStroke.Thickness = 1

local sLayout = Instance.new("UIListLayout", Sidebar)
sLayout.Padding = UDim.new(0, 6)
sLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
Instance.new("UIPadding", Sidebar).PaddingTop = UDim.new(0, 8)

local PageArea = Instance.new("Frame")
PageArea.Size = UDim2.new(1, -144, 1, -76)
PageArea.Position = UDim2.new(0, 134, 0, 46)
PageArea.BackgroundTransparency = 1
PageArea.Parent = Main

local StatusBar = Instance.new("TextLabel")
StatusBar.Size = UDim2.new(1, -20, 0, 22)
StatusBar.Position = UDim2.new(0, 10, 1, -26)
StatusBar.BackgroundColor3 = GlassPanel
StatusBar.BackgroundTransparency = 0.42
StatusBar.TextColor3 = Accent
StatusBar.Font = Enum.Font.GothamMedium
StatusBar.TextSize = 11
StatusBar.Text = "  Sẵn sàng"
StatusBar.TextXAlignment = Enum.TextXAlignment.Left
StatusBar.TextTruncate = Enum.TextTruncate.AtEnd
StatusBar.Parent = Main
Instance.new("UICorner", StatusBar).CornerRadius = UDim.new(0, 7)
local stStroke = Instance.new("UIStroke", StatusBar)
stStroke.Color = StrokeCol
stStroke.Transparency = 0.82
stStroke.Thickness = 1

local pages, tabBtns = {}, {}

local function makeTab(name)
    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 2
    page.ScrollBarImageColor3 = Accent
    page.CanvasSize = UDim2.new(0, 0, 0, 225)
    page.Visible = false
    page.Parent = PageArea
    Instance.new("UIListLayout", page).Padding = UDim.new(0, 6)

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -12, 0, 32)
    btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    btn.BackgroundTransparency = 0.92
    btn.Text = name
    btn.TextColor3 = TextSub
    btn.Font = Enum.Font.GothamMedium
    btn.TextSize = 12
    btn.Parent = Sidebar
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

    btn.MouseButton1Click:Connect(function()
        for _, p in pairs(pages) do p.Visible = false end
        for _, b in pairs(tabBtns) do
            TweenService:Create(b, TweenInfo.new(0.14), {
                BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                BackgroundTransparency = 0.92,
                TextColor3 = TextSub
            }):Play()
        end
        page.Visible = true
        TweenService:Create(btn, TweenInfo.new(0.16), {
            BackgroundColor3 = AccentSoft,
            BackgroundTransparency = 0.28,
            TextColor3 = TextMain
        }):Play()
    end)

    pages[name] = page
    tabBtns[name] = btn
    return page
end

local function makeToggle(parent, text, defaultVal, cb)
    local state = defaultVal
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -2, 0, 36)
    row.BackgroundColor3 = GlassPanel
    row.BackgroundTransparency = 0.44
    row.BorderSizePixel = 0
    row.Parent = parent
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 9)
    local rStroke = Instance.new("UIStroke", row)
    rStroke.Color = StrokeCol
    rStroke.Transparency = 0.85
    rStroke.Thickness = 1

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -64, 1, 0)
    lbl.Position = UDim2.new(0, 12, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = TextMain
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    local pill = Instance.new("TextButton")
    pill.Size = UDim2.new(0, 44, 0, 22)
    pill.Position = UDim2.new(1, -52, 0.5, -11)
    pill.BackgroundColor3 = state and AccentSoft or Color3.fromRGB(255, 255, 255)
    pill.BackgroundTransparency = state and 0.2 or 0.82
    pill.Text = ""
    pill.Parent = row
    Instance.new("UICorner", pill).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.Position = state and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
    knob.BackgroundColor3 = TextMain
    knob.BorderSizePixel = 0
    knob.Parent = pill
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    pill.MouseButton1Click:Connect(function()
        state = not state
        TweenService:Create(pill, TweenInfo.new(0.16), {
            BackgroundColor3 = state and AccentSoft or Color3.fromRGB(255, 255, 255),
            BackgroundTransparency = state and 0.2 or 0.82
        }):Play()
        TweenService:Create(knob, TweenInfo.new(0.16), {
            Position = state and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
        }):Play()
        TweenService:Create(rStroke, TweenInfo.new(0.16), {
            Color = state and Accent or StrokeCol,
            Transparency = state and 0.55 or 0.85
        }):Play()
        cb(state)
    end)
end

local function makeCycleBtn(parent, prefix, options, currentIdx, cb)
    local idx = currentIdx
    local row = Instance.new("TextButton")
    row.Size = UDim2.new(1, -2, 0, 35)
    row.BackgroundColor3 = GlassPanel
    row.BackgroundTransparency = 0.44
    row.Text = ""
    row.Parent = parent
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 9)
    local bSt = Instance.new("UIStroke", row)
    bSt.Color = StrokeCol
    bSt.Transparency = 0.85
    bSt.Thickness = 1

    local leftLbl = Instance.new("TextLabel")
    leftLbl.Size = UDim2.new(0.60, 0, 1, 0)
    leftLbl.Position = UDim2.new(0, 12, 0, 0)
    leftLbl.BackgroundTransparency = 1
    leftLbl.Text = prefix
    leftLbl.TextColor3 = TextMain
    leftLbl.Font = Enum.Font.Gotham
    leftLbl.TextSize = 12
    leftLbl.TextXAlignment = Enum.TextXAlignment.Left
    leftLbl.Parent = row

    local valLbl = Instance.new("TextLabel")
    valLbl.Size = UDim2.new(0.37, -10, 1, 0)
    valLbl.Position = UDim2.new(0.63, 0, 0, 0)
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

local function makeActionBtn(parent, labelText, accentCol, cb)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -2, 0, 35)
    btn.BackgroundColor3 = accentCol or AccentSoft
    btn.BackgroundTransparency = 0.32
    btn.Text = labelText
    btn.TextColor3 = TextMain
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 12
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 9)
    local st = Instance.new("UIStroke", btn)
    st.Color = accentCol or Accent
    st.Transparency = 0.55
    st.Thickness = 1

    btn.MouseButton1Click:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.08), { BackgroundTransparency = 0.1 }):Play()
        task.wait(0.08)
        TweenService:Create(btn, TweenInfo.new(0.14), { BackgroundTransparency = 0.32 }):Play()
        cb(btn)
    end)
    return btn
end

local farmTab = makeTab("Farm")
local fruitTab = makeTab("Fruit")
local combatTab = makeTab("Combat")
local statsTab = makeTab("Stats")

makeToggle(farmTab, "Auto Farm Level", getgenv().NghungConfig.AutoFarm, function(v)
    getgenv().NghungConfig.AutoFarm = v
    notifyBanner("Auto Farm Level", v and "Đã bật tự động làm nhiệm vụ và đánh quái." or "Đã tắt Auto Farm Level.", v and Accent or TextSub, 3.0)
    if not v and not getgenv().NghungConfig.FindFruit then
        holdPosition()
    end
end)
makeToggle(farmTab, "Auto Accept Quest", getgenv().NghungConfig.AutoAcceptQuest, function(v)
    getgenv().NghungConfig.AutoAcceptQuest = v
end)
makeToggle(farmTab, "Bring Mob", getgenv().NghungConfig.BringMob, function(v)
    getgenv().NghungConfig.BringMob = v
end)

makeToggle(fruitTab, "Find Fruit (Server/Respawn)", getgenv().NghungConfig.FindFruit, function(v)
    getgenv().NghungConfig.FindFruit = v
    if v then
        notifyBanner("Find Fruit", "Đang quét trái trong server và theo dõi trái respawn.", Accent, 3.5)
    else
        notifyBanner("Find Fruit", "Đã tắt chế độ tìm và nhặt trái.", TextSub, 3.0)
        if not getgenv().NghungConfig.AutoFarm then
            holdPosition()
        end
    end
end)
makeToggle(fruitTab, "Auto Random Fruit", getgenv().NghungConfig.AutoRandomFruit, function(v)
    getgenv().NghungConfig.AutoRandomFruit = v
    notifyBanner("Auto Random Fruit", v and "Đã bật tự động quay trái định kỳ." or "Đã tắt tự động quay trái.", AccentPurple, 3.0)
end)
makeActionBtn(fruitTab, "Random Fruit Ngay", AccentPurple, function(btn)
    local ok, msg = tryRandomFruit()
    StatusBar.Text = "  Random Fruit: " .. msg
    if ok then
        notifyBanner("Random Fruit Thành Công", msg, Accent, 4.5)
    else
        notifyBanner("Random Fruit Thất Bại", msg, Color3.fromRGB(255, 112, 125), 4.5)
    end
end)

makeToggle(combatTab, "Fast Attack", getgenv().NghungConfig.FastAttack, function(v)
    getgenv().NghungConfig.FastAttack = v
end)
makeCycleBtn(combatTab, "Reach Radius", { 50, 70, 90, 110 }, 2, function(val)
    getgenv().NghungConfig.ReachRadius = val
end)
makeCycleBtn(combatTab, "Farm Height", { 6.5, 8, 10, 13 }, 2, function(val)
    getgenv().NghungConfig.FarmHeight = val
end)

makeToggle(statsTab, "Auto Stats", getgenv().NghungConfig.AutoStats, function(v)
    getgenv().NghungConfig.AutoStats = v
end)
makeCycleBtn(statsTab, "Stat Priority", { "Melee", "Defense", "Sword", "Gun", "Demon Fruit" }, 1, function(val)
    getgenv().NghungConfig.StatPriority = val
end)

pages["Farm"].Visible = true
tabBtns["Farm"].BackgroundColor3 = AccentSoft
tabBtns["Farm"].BackgroundTransparency = 0.28
tabBtns["Farm"].TextColor3 = TextMain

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

task.spawn(function()
    while task.wait(12) do
        if getgenv().NghungConfig.AutoRandomFruit then
            local ok, msg = tryRandomFruit()
            if ok then
                StatusBar.Text = "  Auto Random Fruit: " .. msg
                notifyBanner("Auto Random Fruit", msg, Accent, 4.5)
            end
        end
    end
end)

local activeMobList = {}
local primaryMob = nil

task.spawn(function()
    while task.wait(getgenv().NghungConfig.AttackCooldown) do
        if getgenv().NghungConfig.AutoFarm and getgenv().NghungConfig.FastAttack and #activeMobList > 0 then
            doFastAttack(activeMobList, primaryMob)
        end
    end
end)

-- Theo dõi trái spawn mới theo thời gian thực khi server / đảo respawn trái
local lastFruitSpawnScan = 0
local cachedFruit, cachedFruitPos, cachedFruitNames = nil, nil, {}
local lastNotifiedFruitSig = ""

workspace.DescendantAdded:Connect(function(obj)
    if getgenv().NghungConfig.FindFruit and isFruitObject(obj) then
        lastFruitSpawnScan = 0
    end
end)

task.spawn(function()
    while task.wait(0.12) do
        local seaNum, seaName = getCurrentSea()
        local level = getLevel()

        -- Quét danh sách trái hiện có trong server/đảo
        if (os.clock() - lastFruitSpawnScan) > 0.6 then
            lastFruitSpawnScan = os.clock()
            cachedFruit, cachedFruitPos, cachedFruitNames = findSpawnedFruits()
            local sig = table.concat(cachedFruitNames, ", ")
            if #cachedFruitNames > 0 and sig ~= lastNotifiedFruitSig then
                lastNotifiedFruitSig = sig
                notifyBanner("Phát Hiện Trái Ác Quỷ", "Có trái: " .. sig, Accent, 4.5)
            elseif #cachedFruitNames == 0 then
                lastNotifiedFruitSig = ""
            end
        end

        local fruitListText = (#cachedFruitNames > 0) and (" • Trái: " .. table.concat(cachedFruitNames, ", ")) or ""

        -- Nếu bật Find Fruit và có trái spawn: đi nhặt và báo rõ trong status + thông báo
        if getgenv().NghungConfig.FindFruit and cachedFruit and cachedFruitPos then
            activeMobList = {}
            primaryMob = nil
            local currentFruitName = cleanFruitName(cachedFruit.Name)
            collectFruit(cachedFruit, cachedFruitPos, seaNum)
            StatusBar.Text = string.format("  %s • Đang đi nhặt: %s%s", seaName, currentFruitName, fruitListText)
            continue
        end

        if not getgenv().NghungConfig.AutoFarm then
            activeMobList = {}
            primaryMob = nil
            if getgenv().NghungConfig.FindFruit then
                StatusBar.Text = string.format("  %s • Chờ trái spawn/respawn%s", seaName, fruitListText)
            else
                StatusBar.Text = string.format("  %s • Lv.%d • Pts: %d%s", seaName, level, getStatPoints(), fruitListText)
            end
        else
            -- Đang có NV đã nhận thì GIỮ NV đó (không đổi quái khi lên cấp giữa chừng)
            local q = questState.Locked or getQuestData(level, seaNum)
            if not q then
                activeMobList = {}
                primaryMob = nil
                holdPosition()
                StatusBar.Text = string.format("  %s • Lv.%d • Chưa hỗ trợ mốc này%s", seaName, level, fruitListText)
            else
                local qStatus, isDone, curCount, reqCount = evaluateQuestComplete(q.QuestName)

                -- Hết NV thật sự (khung ẩn >= 2s): bỏ khóa, chọn NV mới theo level hiện tại
                if qStatus == "NO" and questState.Locked then
                    questState.Locked = nil
                    q = getQuestData(level, seaNum) or q
                end

                -- Báo khi trạng thái NV đổi (không báo khi UNKNOWN) để biết lý do đi nhận / đang làm
                if qStatus ~= "UNKNOWN" and qStatus ~= questState.LastNote then
                    questState.LastNote = qStatus
                    if qStatus == "YES" then
                        local prog = (reqCount and reqCount > 0) and string.format(" [%d/%d]", curCount or 0, reqCount) or ""
                        notifyBanner("Đang làm nhiệm vụ", q.QuestName .. prog, nil, 3.0)
                    else
                        notifyBanner("Khung nhiệm vụ đã ẩn", "Không còn NV, đi nhận: " .. q.QuestName, nil, 3.0)
                    end
                end

                -- Chỉ đi nhận NV mới khi:
                -- + AutoAcceptQuest bật
                -- + Trạng thái là "NO" (chưa có NV hoặc đã hoàn thành đủ số lượng trước đó)
                -- + Không rời bãi về NPC khi đang làm dở (isDone == false) hoặc đang "UNKNOWN"
                local needQuest = getgenv().NghungConfig.AutoAcceptQuest
                    and ((qStatus == "NO") or (qStatus == "YES" and isDone))

                if needQuest then
                    activeMobList = {}
                    primaryMob = nil
                    StatusBar.Text = string.format("  Lv.%d • Nhận NV: %s%s", level, q.QuestName, fruitListText)
                    moveTo(q.NPCPos + Vector3.new(0, 3, 0), seaNum)

                    local char = player.Character
                    local root = char and char:FindFirstChild("HumanoidRootPart")
                    if root and (root.Position - q.NPCPos).Magnitude < 18 then
                        holdPosition()
                        local commF = getCommF()
                        if commF then
                            pcall(function()
                                commF:InvokeServer("StartQuest", q.QuestName, q.QuestIndex)
                            end)
                            questState.Locked = q
                            markQuestAcceptRequested(q.QuestName)
                            notifyBanner("Nhận nhiệm vụ", "Đã gửi lệnh nhận: " .. q.QuestName, nil, 2.5)
                            task.wait(0.2)
                            moveTo(q.MobPos + Vector3.new(0, getgenv().NghungConfig.FarmHeight, 0), seaNum)
                        end
                    end
                else
                    local char = player.Character
                    local root = char and char:FindFirstChild("HumanoidRootPart")
                    local target, mobList = findEnemies(q.Enemies, q.MobPos)

                    local stateTag = ""
                    if reqCount and reqCount > 0 then
                        stateTag = string.format(" [%d/%d]", curCount or 0, reqCount)
                    elseif qStatus == "UNKNOWN" then
                        stateTag = " [CHK]"
                    elseif qStatus == "YES" then
                        stateTag = " [NV]"
                    end

                    if target and isRealAliveMob(target) then
                        primaryMob = target
                        activeMobList = mobList
                        local realTargetPos = target.HumanoidRootPart.Position
                        bringMobs(mobList, realTargetPos)
                        moveTo(Vector3.new(realTargetPos.X, realTargetPos.Y + getgenv().NghungConfig.FarmHeight, realTargetPos.Z), seaNum)
                        equipWeapon(getgenv().NghungConfig.WeaponType)
                        if root and (root.Position - realTargetPos).Magnitude <= getgenv().NghungConfig.ReachRadius then
                            doFastAttack(mobList, primaryMob)
                        end
                        StatusBar.Text = string.format("  Lv.%d • %s%s (%d)%s", level, q.Enemies[1], stateTag, #mobList, fruitListText)
                    else
                        primaryMob = nil
                        activeMobList = {}
                        local waitPos = q.MobPos + Vector3.new(0, getgenv().NghungConfig.FarmHeight, 0)
                        if root and (root.Position - waitPos).Magnitude > 12 then
                            StatusBar.Text = string.format("  Tới bãi %s%s%s", q.Enemies[1], stateTag, fruitListText)
                            moveTo(waitPos, seaNum)
                        else
                            holdPosition()
                            StatusBar.Text = string.format("  Chờ quái%s...%s", stateTag, fruitListText)
                        end
                    end
                end
            end
        end
    end
end)

task.delay(0.6, function()
    notifyBanner("Đã Tải Xong", "Chào " .. player.Name .. ", sẵn sàng sử dụng.", Accent, 3.5)
end)

print("[Nghung Hub by Nghung [Premium]] loaded")
