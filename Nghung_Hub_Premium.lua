--========================================================--
--               Nghung Hub by Nghung [Premium]           --
--   Fixed: Island Portal/NPC Teleport (Skypiea, Sea 2/3),--
--          Anti-Rubberband Tween, Locked Quest State     --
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
    ReachRadius = 70,
    FarmHeight = 8,
    TweenSpeed = 240, -- Tốc độ chuẩn chống rubberband kéo ngược lại đảo cũ
    WeaponType = "Combat",
    BringDistance = 260
}

-- Khóa trạng thái nhiệm vụ: một khi đã nhận thì khóa cứng cho đến khi hoàn thành hoặc hủy thực sự
local questState = {
    LockedActive = false,
    QuestName = nil,
    AcceptedAt = 0,
    LastSeenVisibleAt = 0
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

-- Kiểm tra chính xác trạng thái nhiệm vụ (Chống lỗi tự nhảy về nhận NV khi đang đánh quái)
local function getQuestProgressStatus(expectedQuestName)
    local now = os.clock()
    local mainGui = playerGui:FindFirstChild("Main")
    local questFrame = mainGui and mainGui:FindFirstChild("Quest")

    if questFrame and questFrame:IsA("GuiObject") and questFrame.Visible then
        questState.LockedActive = true
        questState.QuestName = expectedQuestName
        questState.LastSeenVisibleAt = now

        for _, obj in ipairs(questFrame:GetDescendants()) do
            if obj:IsA("TextLabel") and obj.Visible and typeof(obj.Text) == "string" then
                local cur, req = string.match(obj.Text, "%((%d+)%s*/%s*(%d+)%)")
                if not cur then
                    cur, req = string.match(obj.Text, "(%d+)%s*/%s*(%d+)")
                end
                if cur and req then
                    local cNum = tonumber(cur) or 0
                    local rNum = tonumber(req) or 0
                    if rNum > 0 and cNum >= rNum then
                        -- Đã hoàn thành đủ số lượng -> mở khóa để đi nhận nhiệm vụ mới
                        questState.LockedActive = false
                        return true, true
                    end
                    return true, false
                end
            end
        end
        return true, false
    end

    -- Nếu đang trong thời gian chờ server cập nhật UI (12s sau khi bấm nhận) hoặc UI vừa nháy ẩn tạm thời -> vẫn giữ trạng thái ĐANG LÀM NV
    if questState.LockedActive and questState.QuestName == expectedQuestName then
        if (now - questState.AcceptedAt) < 12 or (now - questState.LastSeenVisibleAt) < 3.5 then
            return true, false
        end
    end

    questState.LockedActive = false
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

-- Bảng nhiệm vụ theo mốc Level + Đánh dấu vùng đảo (Zone) để dùng Cổng/NPC dịch chuyển
local function getQuestData(level, seaNum)
    if seaNum == 1 then
        if level < 10 then
            return { QuestName = "BanditQuest1", QuestIndex = 1, Zone = "Starter",
                     Enemies = { "Bandit", "Băng Cướp" },
                     NPCPos = Vector3.new(1059, 16, 1544), MobPos = Vector3.new(1145, 17, 1630) }
        elseif level < 15 then
            return { QuestName = "JungleQuest", QuestIndex = 1, Zone = "Jungle",
                     Enemies = { "Monkey", "Khỉ" },
                     NPCPos = Vector3.new(-1598, 37, 153), MobPos = Vector3.new(-1490, 40, 40) }
        elseif level < 30 then
            return { QuestName = "JungleQuest", QuestIndex = 2, Zone = "Jungle",
                     Enemies = { "Gorilla", "Khỉ Đột" },
                     NPCPos = Vector3.new(-1598, 37, 153), MobPos = Vector3.new(-1237, 6, -486) }
        elseif level < 40 then
            return { QuestName = "BuggyQuest1", QuestIndex = 1, Zone = "PirateVillage",
                     Enemies = { "Pirate", "Hải Tặc" },
                     NPCPos = Vector3.new(-1141, 4, 3831), MobPos = Vector3.new(-1202, 4, 3915) }
        elseif level < 60 then
            return { QuestName = "BuggyQuest1", QuestIndex = 2, Zone = "PirateVillage",
                     Enemies = { "Brute", "Tên Hung Bạo", "Kẻ Hung Bạo" },
                     NPCPos = Vector3.new(-1141, 4, 3831), MobPos = Vector3.new(-1145, 14, 4350) }
        elseif level < 75 then
            return { QuestName = "DesertQuest", QuestIndex = 1, Zone = "Desert",
                     Enemies = { "Desert Bandit", "Cướp Sa Mạc" },
                     NPCPos = Vector3.new(894, 6, 4392), MobPos = Vector3.new(932, 7, 4484) }
        elseif level < 90 then
            return { QuestName = "DesertQuest", QuestIndex = 2, Zone = "Desert",
                     Enemies = { "Desert Officer", "Sĩ Quan Sa Mạc" },
                     NPCPos = Vector3.new(894, 6, 4392), MobPos = Vector3.new(1572, 10, 4373) }
        elseif level < 100 then
            return { QuestName = "SnowQuest", QuestIndex = 1, Zone = "Snow",
                     Enemies = { "Snow Bandit", "Cướp Tuyết" },
                     NPCPos = Vector3.new(1389, 87, -1298), MobPos = Vector3.new(1354, 87, -1447) }
        elseif level < 120 then
            return { QuestName = "SnowQuest", QuestIndex = 2, Zone = "Snow",
                     Enemies = { "Snowman", "Người Tuyết" },
                     NPCPos = Vector3.new(1389, 87, -1298), MobPos = Vector3.new(1201, 145, -1442) }
        elseif level < 150 then
            return { QuestName = "MarineQuest2", QuestIndex = 1, Zone = "MarineFord",
                     Enemies = { "Chief Petty Officer", "Hạ Sĩ Quan" },
                     NPCPos = Vector3.new(-5039, 29, 4324), MobPos = Vector3.new(-4881, 23, 4273) }
        elseif level < 175 then
            return { QuestName = "SkyQuest", QuestIndex = 1, Zone = "SkyLow",
                     Enemies = { "Sky Bandit", "Cướp Bầu Trời" },
                     NPCPos = Vector3.new(-4839, 718, -2619), MobPos = Vector3.new(-4953, 296, -2899) }
        elseif level < 190 then
            return { QuestName = "SkyQuest", QuestIndex = 2, Zone = "SkyLow",
                     Enemies = { "Dark Master", "Bậc Thầy Bóng Tối" },
                     NPCPos = Vector3.new(-4839, 718, -2619), MobPos = Vector3.new(-5259, 391, -2229) }
        elseif level < 210 then
            return { QuestName = "PrisonerQuest", QuestIndex = 1, Zone = "Prison",
                     Enemies = { "Prisoner", "Tù Nhân" },
                     NPCPos = Vector3.new(5308, 2, 475), MobPos = Vector3.new(5098, 2, 474) }
        elseif level < 250 then
            return { QuestName = "PrisonerQuest", QuestIndex = 2, Zone = "Prison",
                     Enemies = { "Dangerous Prisoner", "Tù Nhân Nguy Hiểm" },
                     NPCPos = Vector3.new(5308, 2, 475), MobPos = Vector3.new(5654, 15, 866) }
        elseif level < 275 then
            return { QuestName = "ColosseumQuest", QuestIndex = 1, Zone = "Colosseum",
                     Enemies = { "Toga Warrior", "Chiến Binh Toga" },
                     NPCPos = Vector3.new(-1580, 7, -2986), MobPos = Vector3.new(-1820, 51, -2740) }
        elseif level < 300 then
            return { QuestName = "ColosseumQuest", QuestIndex = 2, Zone = "Colosseum",
                     Enemies = { "Gladiator", "Đấu Sĩ" },
                     NPCPos = Vector3.new(-1580, 7, -2986), MobPos = Vector3.new(-1292, 56, -3339) }
        elseif level < 325 then
            return { QuestName = "MagmaQuest", QuestIndex = 1, Zone = "Magma",
                     Enemies = { "Military Soldier", "Binh Lính Quân Đội" },
                     NPCPos = Vector3.new(-5313, 12, 8515), MobPos = Vector3.new(-5411, 11, 8454) }
        elseif level < 375 then
            return { QuestName = "MagmaQuest", QuestIndex = 2, Zone = "Magma",
                     Enemies = { "Military Spy", "Điệp Viên Quân Đội" },
                     NPCPos = Vector3.new(-5313, 12, 8515), MobPos = Vector3.new(-5802, 86, 8828) }
        elseif level < 400 then
            return { QuestName = "FishmanQuest", QuestIndex = 1, Zone = "Underwater",
                     Enemies = { "Fishman Warrior", "Chiến Binh Người Cá" },
                     NPCPos = Vector3.new(61122, 18, 1569), MobPos = Vector3.new(60878, 18, 1543) }
        elseif level < 450 then
            return { QuestName = "FishmanQuest", QuestIndex = 2, Zone = "Underwater",
                     Enemies = { "Fishman Commando", "Đặc Công Người Cá" },
                     NPCPos = Vector3.new(61122, 18, 1569), MobPos = Vector3.new(61922, 18, 1493) }
        elseif level < 475 then
            return { QuestName = "SkyExp1Quest", QuestIndex = 1, Zone = "SkyMid",
                     Enemies = { "God's Guard", "Cận Vệ Của Chúa" },
                     NPCPos = Vector3.new(-4721, 843, -1949), MobPos = Vector3.new(-4710, 845, -1927) }
        elseif level < 525 then
            return { QuestName = "SkyExp1Quest", QuestIndex = 2, Zone = "SkyMid",
                     Enemies = { "Shanda" },
                     NPCPos = Vector3.new(-7859, 5544, -381), MobPos = Vector3.new(-7678, 5566, -497) }
        elseif level < 550 then
            return { QuestName = "SkyExp2Quest", QuestIndex = 1, Zone = "SkyHigh",
                     Enemies = { "Royal Squad", "Đội Hoàng Gia" },
                     NPCPos = Vector3.new(-7906, 5635, -1411), MobPos = Vector3.new(-7624, 5637, -1465) }
        elseif level < 625 then
            return { QuestName = "SkyExp2Quest", QuestIndex = 2, Zone = "SkyHigh",
                     Enemies = { "Royal Soldier", "Lính Hoàng Gia" },
                     NPCPos = Vector3.new(-7906, 5635, -1411), MobPos = Vector3.new(-7836, 5645, -1790) }
        elseif level < 650 then
            return { QuestName = "FountainQuest", QuestIndex = 1, Zone = "Fountain",
                     Enemies = { "Galley Pirate", "Hải Tặc Galley" },
                     NPCPos = Vector3.new(5259, 37, 4050), MobPos = Vector3.new(5551, 78, 3930) }
        else
            return { QuestName = "FountainQuest", QuestIndex = 2, Zone = "Fountain",
                     Enemies = { "Galley Captain", "Thuyền Trưởng Galley" },
                     NPCPos = Vector3.new(5259, 37, 4050), MobPos = Vector3.new(5677, 92, 4966) }
        end
    elseif seaNum == 2 then
        if level < 725 then
            return { QuestName = "Area1Quest", QuestIndex = 1, Zone = "KingdomOfRose",
                     Enemies = { "Raider", "Kẻ Cướp Bóc" },
                     NPCPos = Vector3.new(-427, 73, 1836), MobPos = Vector3.new(-746, 39, 2390) }
        elseif level < 775 then
            return { QuestName = "Area1Quest", QuestIndex = 2, Zone = "KingdomOfRose",
                     Enemies = { "Mercenary", "Lính Đánh Thuê" },
                     NPCPos = Vector3.new(-427, 73, 1836), MobPos = Vector3.new(-972, 73, 1419) }
        elseif level < 800 then
            return { QuestName = "Area2Quest", QuestIndex = 1, Zone = "KingdomOfRose",
                     Enemies = { "Swan Pirate", "Hải Tặc Swan" },
                     NPCPos = Vector3.new(632, 73, 918), MobPos = Vector3.new(878, 122, 1235) }
        elseif level < 875 then
            return { QuestName = "Area2Quest", QuestIndex = 2, Zone = "KingdomOfRose",
                     Enemies = { "Factory Staff", "Nhân Viên Nhà Máy" },
                     NPCPos = Vector3.new(632, 73, 918), MobPos = Vector3.new(295, 73, -56) }
        elseif level < 900 then
            return { QuestName = "MarineQuest3", QuestIndex = 1, Zone = "GreenZone",
                     Enemies = { "Marine Lieutenant", "Trung Úy Hải Quân" },
                     NPCPos = Vector3.new(-2442, 73, -3219), MobPos = Vector3.new(-2821, 73, -3039) }
        elseif level < 950 then
            return { QuestName = "MarineQuest3", QuestIndex = 2, Zone = "GreenZone",
                     Enemies = { "Marine Captain", "Thuyền Trưởng Hải Quân" },
                     NPCPos = Vector3.new(-2442, 73, -3219), MobPos = Vector3.new(-1861, 73, -3254) }
        elseif level < 975 then
            return { QuestName = "ZombieQuest", QuestIndex = 1, Zone = "Graveyard",
                     Enemies = { "Zombie" },
                     NPCPos = Vector3.new(-5497, 47, -795), MobPos = Vector3.new(-5657, 78, -928) }
        elseif level < 1000 then
            return { QuestName = "ZombieQuest", QuestIndex = 2, Zone = "Graveyard",
                     Enemies = { "Vampire", "Ma Cà Rồng" },
                     NPCPos = Vector3.new(-5497, 47, -795), MobPos = Vector3.new(-6037, 32, -1340) }
        elseif level < 1050 then
            return { QuestName = "SnowMountainQuest", QuestIndex = 1, Zone = "SnowMountain",
                     Enemies = { "Snow Trooper", "Lính Tuyết" },
                     NPCPos = Vector3.new(609, 401, -5372), MobPos = Vector3.new(549, 427, -5563) }
        elseif level < 1100 then
            return { QuestName = "SnowMountainQuest", QuestIndex = 2, Zone = "SnowMountain",
                     Enemies = { "Winter Warrior", "Chiến Binh Mùa Đông" },
                     NPCPos = Vector3.new(609, 401, -5372), MobPos = Vector3.new(1142, 475, -5180) }
        elseif level < 1125 then
            return { QuestName = "IceSideQuest", QuestIndex = 1, Zone = "HotAndCold",
                     Enemies = { "Lab Subordinate", "Thuộc Hạ Phòng Thí Nghiệm" },
                     NPCPos = Vector3.new(-6064, 15, -4902), MobPos = Vector3.new(-5707, 15, -4513) }
        elseif level < 1175 then
            return { QuestName = "IceSideQuest", QuestIndex = 2, Zone = "HotAndCold",
                     Enemies = { "Horned Warrior", "Chiến Binh Có Sừng" },
                     NPCPos = Vector3.new(-6064, 15, -4902), MobPos = Vector3.new(-6341, 15, -5723) }
        elseif level < 1200 then
            return { QuestName = "FireSideQuest", QuestIndex = 1, Zone = "HotAndCold",
                     Enemies = { "Magma Ninja", "Ninja Dung Nham" },
                     NPCPos = Vector3.new(-5428, 15, -5299), MobPos = Vector3.new(-5449, 76, -5808) }
        elseif level < 1250 then
            return { QuestName = "FireSideQuest", QuestIndex = 2, Zone = "HotAndCold",
                     Enemies = { "Lava Pirate", "Hải Tặc Dung Nham" },
                     NPCPos = Vector3.new(-5428, 15, -5299), MobPos = Vector3.new(-5213, 49, -4701) }
        elseif level < 1275 then
            return { QuestName = "ShipQuest1", QuestIndex = 1, Zone = "CursedShip",
                     Enemies = { "Ship Deckhand", "Thủy Thủ Tàu" },
                     NPCPos = Vector3.new(1037, 125, 32911), MobPos = Vector3.new(1212, 150, 33059) }
        elseif level < 1300 then
            return { QuestName = "ShipQuest1", QuestIndex = 2, Zone = "CursedShip",
                     Enemies = { "Ship Engineer", "Kỹ Sư Tàu" },
                     NPCPos = Vector3.new(1037, 125, 32911), MobPos = Vector3.new(919, 43, 32777) }
        elseif level < 1325 then
            return { QuestName = "ShipQuest2", QuestIndex = 1, Zone = "CursedShip",
                     Enemies = { "Ship Steward", "Quản Gia Tàu" },
                     NPCPos = Vector3.new(968, 125, 33244), MobPos = Vector3.new(919, 129, 33436) }
        elseif level < 1350 then
            return { QuestName = "ShipQuest2", QuestIndex = 2, Zone = "CursedShip",
                     Enemies = { "Ship Officer", "Sĩ Quan Tàu" },
                     NPCPos = Vector3.new(968, 125, 33244), MobPos = Vector3.new(1036, 181, 33315) }
        elseif level < 1375 then
            return { QuestName = "FrostQuest", QuestIndex = 1, Zone = "IceCastle",
                     Enemies = { "Arctic Warrior", "Chiến Binh Bắc Cực" },
                     NPCPos = Vector3.new(5667, 26, -6486), MobPos = Vector3.new(5966, 77, -6179) }
        elseif level < 1425 then
            return { QuestName = "FrostQuest", QuestIndex = 2, Zone = "IceCastle",
                     Enemies = { "Snow Lurker", "Kẻ Rình Rập Tuyết" },
                     NPCPos = Vector3.new(5667, 26, -6486), MobPos = Vector3.new(5407, 69, -6880) }
        elseif level < 1450 then
            return { QuestName = "ForgottenQuest", QuestIndex = 1, Zone = "ForgottenIsland",
                     Enemies = { "Sea Soldier", "Lính Biển" },
                     NPCPos = Vector3.new(-3054, 235, -10142), MobPos = Vector3.new(-3028, 64, -9775) }
        else
            return { QuestName = "ForgottenQuest", QuestIndex = 2, Zone = "ForgottenIsland",
                     Enemies = { "Water Fighter", "Võ Sĩ Nước" },
                     NPCPos = Vector3.new(-3054, 235, -10142), MobPos = Vector3.new(-3352, 285, -10534) }
        end
    elseif seaNum == 3 then
        if level < 1525 then
            return { QuestName = "PiratePortQuest", QuestIndex = 1, Zone = "PortTown",
                     Enemies = { "Pirate Millionaire" },
                     NPCPos = Vector3.new(-290, 44, 5580), MobPos = Vector3.new(-245, 47, 5584) }
        elseif level < 1575 then
            return { QuestName = "PiratePortQuest", QuestIndex = 2, Zone = "PortTown",
                     Enemies = { "Pistol Billionaire" },
                     NPCPos = Vector3.new(-290, 44, 5580), MobPos = Vector3.new(-187, 86, 6013) }
        elseif level < 1600 then
            return { QuestName = "AmazonQuest", QuestIndex = 1, Zone = "HydraIsland",
                     Enemies = { "Dragon Crew Warrior" },
                     NPCPos = Vector3.new(5832, 51, -1101), MobPos = Vector3.new(6141, 51, -1340) }
        elseif level < 1625 then
            return { QuestName = "AmazonQuest", QuestIndex = 2, Zone = "HydraIsland",
                     Enemies = { "Dragon Crew Archer" },
                     NPCPos = Vector3.new(5832, 51, -1101), MobPos = Vector3.new(6616, 441, 449) }
        elseif level < 1650 then
            return { QuestName = "AmazonQuest2", QuestIndex = 1, Zone = "HydraIsland",
                     Enemies = { "Female Islander" },
                     NPCPos = Vector3.new(5446, 601, 749), MobPos = Vector3.new(4685, 735, 815) }
        elseif level < 1700 then
            return { QuestName = "AmazonQuest2", QuestIndex = 2, Zone = "HydraIsland",
                     Enemies = { "Giant Islander" },
                     NPCPos = Vector3.new(5446, 601, 749), MobPos = Vector3.new(4729, 590, -36) }
        elseif level < 1725 then
            return { QuestName = "MarineTreeIsland", QuestIndex = 1, Zone = "GreatTree",
                     Enemies = { "Marine Commodore" },
                     NPCPos = Vector3.new(2180, 28, -6740), MobPos = Vector3.new(2286, 73, -7158) }
        elseif level < 1775 then
            return { QuestName = "MarineTreeIsland", QuestIndex = 2, Zone = "GreatTree",
                     Enemies = { "Marine Rear Admiral" },
                     NPCPos = Vector3.new(2180, 28, -6740), MobPos = Vector3.new(3656, 160, -7001) }
        elseif level < 1800 then
            return { QuestName = "DeepForestIsland3", QuestIndex = 1, Zone = "FloatingTurtle",
                     Enemies = { "Fishman Raider" },
                     NPCPos = Vector3.new(-10581, 330, -8761), MobPos = Vector3.new(-10407, 331, -8368) }
        elseif level < 1825 then
            return { QuestName = "DeepForestIsland3", QuestIndex = 2, Zone = "FloatingTurtle",
                     Enemies = { "Fishman Captain" },
                     NPCPos = Vector3.new(-10581, 330, -8761), MobPos = Vector3.new(-10994, 352, -9002) }
        elseif level < 1850 then
            return { QuestName = "DeepForestIsland", QuestIndex = 1, Zone = "FloatingTurtle",
                     Enemies = { "Forest Pirate" },
                     NPCPos = Vector3.new(-13234, 331, -7625), MobPos = Vector3.new(-13274, 332, -7769) }
        elseif level < 1900 then
            return { QuestName = "DeepForestIsland", QuestIndex = 2, Zone = "FloatingTurtle",
                     Enemies = { "Mythological Pirate" },
                     NPCPos = Vector3.new(-13234, 331, -7625), MobPos = Vector3.new(-13680, 501, -6991) }
        elseif level < 1925 then
            return { QuestName = "DeepForestIsland2", QuestIndex = 1, Zone = "FloatingTurtle",
                     Enemies = { "Jungle Pirate" },
                     NPCPos = Vector3.new(-12680, 388, -9902), MobPos = Vector3.new(-12256, 331, -10485) }
        elseif level < 1975 then
            return { QuestName = "DeepForestIsland2", QuestIndex = 2, Zone = "FloatingTurtle",
                     Enemies = { "Musketeer Pirate" },
                     NPCPos = Vector3.new(-12680, 388, -9902), MobPos = Vector3.new(-13457, 391, -9859) }
        elseif level < 2000 then
            return { QuestName = "HauntedQuest1", QuestIndex = 1, Zone = "HauntedCastle",
                     Enemies = { "Reborn Skeleton" },
                     NPCPos = Vector3.new(-9479, 141, 5566), MobPos = Vector3.new(-8763, 165, 6159) }
        elseif level < 2025 then
            return { QuestName = "HauntedQuest1", QuestIndex = 2, Zone = "HauntedCastle",
                     Enemies = { "Living Zombie" },
                     NPCPos = Vector3.new(-9479, 141, 5566), MobPos = Vector3.new(-10144, 138, 5838) }
        elseif level < 2050 then
            return { QuestName = "HauntedQuest2", QuestIndex = 1, Zone = "HauntedCastle",
                     Enemies = { "Demonic Soul" },
                     NPCPos = Vector3.new(-9516, 172, 6078), MobPos = Vector3.new(-9505, 172, 6158) }
        elseif level < 2075 then
            return { QuestName = "HauntedQuest2", QuestIndex = 2, Zone = "HauntedCastle",
                     Enemies = { "Posessed Mummy" },
                     NPCPos = Vector3.new(-9516, 172, 6078), MobPos = Vector3.new(-9582, 6, 6205) }
        elseif level < 2100 then
            return { QuestName = "NutsIslandQuest", QuestIndex = 1, Zone = "PeanutLand",
                     Enemies = { "Peanut Scout" },
                     NPCPos = Vector3.new(-2104, 38, -10194), MobPos = Vector3.new(-2143, 47, -10029) }
        elseif level < 2125 then
            return { QuestName = "NutsIslandQuest", QuestIndex = 2, Zone = "PeanutLand",
                     Enemies = { "Peanut President" },
                     NPCPos = Vector3.new(-2104, 38, -10194), MobPos = Vector3.new(-1859, 38, -10422) }
        elseif level < 2150 then
            return { QuestName = "IceCreamIslandQuest", QuestIndex = 1, Zone = "IceCreamLand",
                     Enemies = { "Ice Cream Chef" },
                     NPCPos = Vector3.new(-820, 65, -10965), MobPos = Vector3.new(-872, 65, -10919) }
        elseif level < 2200 then
            return { QuestName = "IceCreamIslandQuest", QuestIndex = 2, Zone = "IceCreamLand",
                     Enemies = { "Ice Cream Commander" },
                     NPCPos = Vector3.new(-820, 65, -10965), MobPos = Vector3.new(-558, 112, -11290) }
        elseif level < 2225 then
            return { QuestName = "CakeQuest1", QuestIndex = 1, Zone = "CakeLand",
                     Enemies = { "Cookie Crafter" },
                     NPCPos = Vector3.new(-2021, 37, -12028), MobPos = Vector3.new(-2374, 37, -12125) }
        elseif level < 2250 then
            return { QuestName = "CakeQuest1", QuestIndex = 2, Zone = "CakeLand",
                     Enemies = { "Cake Guard" },
                     NPCPos = Vector3.new(-2021, 37, -12028), MobPos = Vector3.new(-1598, 43, -12244) }
        elseif level < 2275 then
            return { QuestName = "CakeQuest2", QuestIndex = 1, Zone = "CakeLand",
                     Enemies = { "Baking Staff" },
                     NPCPos = Vector3.new(-1927, 37, -12842), MobPos = Vector3.new(-1887, 77, -12998) }
        elseif level < 2300 then
            return { QuestName = "CakeQuest2", QuestIndex = 2, Zone = "CakeLand",
                     Enemies = { "Head Baker" },
                     NPCPos = Vector3.new(-1927, 37, -12842), MobPos = Vector3.new(-2216, 82, -12869) }
        elseif level < 2325 then
            return { QuestName = "ChocQuest1", QuestIndex = 1, Zone = "ChocolateLand",
                     Enemies = { "Cocoa Warrior" },
                     NPCPos = Vector3.new(233, 29, -12201), MobPos = Vector3.new(-21, 80, -12352) }
        elseif level < 2350 then
            return { QuestName = "ChocQuest1", QuestIndex = 2, Zone = "ChocolateLand",
                     Enemies = { "Chocolate Bar Battler" },
                     NPCPos = Vector3.new(233, 29, -12201), MobPos = Vector3.new(582, 77, -12463) }
        elseif level < 2375 then
            return { QuestName = "ChocQuest2", QuestIndex = 1, Zone = "ChocolateLand",
                     Enemies = { "Sweet Thief" },
                     NPCPos = Vector3.new(150, 30, -12774), MobPos = Vector3.new(165, 76, -12600) }
        elseif level < 2400 then
            return { QuestName = "ChocQuest2", QuestIndex = 2, Zone = "ChocolateLand",
                     Enemies = { "Candy Rebel" },
                     NPCPos = Vector3.new(150, 30, -12774), MobPos = Vector3.new(134, 77, -12876) }
        elseif level < 2425 then
            return { QuestName = "CandyQuest1", QuestIndex = 1, Zone = "CandyCane",
                     Enemies = { "Candy Pirate" },
                     NPCPos = Vector3.new(-1150, 20, -14446), MobPos = Vector3.new(-1310, 20, -14500) }
        elseif level < 2450 then
            return { QuestName = "CandyQuest1", QuestIndex = 2, Zone = "CandyCane",
                     Enemies = { "Snow Demon" },
                     NPCPos = Vector3.new(-1150, 20, -14446), MobPos = Vector3.new(-880, 20, -14500) }
        elseif level < 2475 then
            return { QuestName = "TikiQuest1", QuestIndex = 1, Zone = "TikiOutpost",
                     Enemies = { "Isle Outlaw" },
                     NPCPos = Vector3.new(-16547, 55, -173), MobPos = Vector3.new(-16442, 116, -264) }
        elseif level < 2500 then
            return { QuestName = "TikiQuest1", QuestIndex = 2, Zone = "TikiOutpost",
                     Enemies = { "Island Boy" },
                     NPCPos = Vector3.new(-16547, 55, -173), MobPos = Vector3.new(-16901, 84, -192) }
        elseif level < 2525 then
            return { QuestName = "TikiQuest2", QuestIndex = 1, Zone = "TikiOutpost",
                     Enemies = { "Sun-kissed Warrior" },
                     NPCPos = Vector3.new(-16539, 55, 1051), MobPos = Vector3.new(-16349, 86, 1004) }
        else
            return { QuestName = "TikiQuest2", QuestIndex = 2, Zone = "TikiOutpost",
                     Enemies = { "Isle Champion" },
                     NPCPos = Vector3.new(-16539, 55, 1051), MobPos = Vector3.new(-16634, 85, 1106) }
        end
    end
    return nil
end

--========================================================--
--   CHỐNG GIẬT LÙI (ANTI-RUBBERBAND) + CỔNG/NPC DỊCH CHUYỂN --
--========================================================--
local currentTween = nil
local currentGoalPos = nil
local lastPositionCheckTime = 0
local lastCheckedPos = nil
local rubberbandCount = 0
local lastTeleportTry = 0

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

-- Kiểm tra & sử dụng Cổng dịch chuyển / NPC dịch chuyển cho các đảo đặc biệt
local function handleSpecialIslandTravel(targetPos, seaNum)
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return false end

    local now = os.clock()
    local commF = getCommF()
    local myPos = root.Position

    if seaNum == 1 then
        -- 1. Lên Upper Yard / Sky Island cao (Y > 3500) bằng cổng dịch chuyển tại Skypiea
        if targetPos.Y > 3500 and myPos.Y < 2500 then
            local portalEntrance = Vector3.new(-4607, 872, -1667)
            if (myPos - portalEntrance).Magnitude > 14 then
                StatusBar.Text = "  Bay tới cổng dịch chuyển Skypiea..."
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

        -- 2. Xuống từ Skypiea cao (Y > 3500) về biển (Y < 2000) qua cổng xuống
        if targetPos.Y < 2000 and myPos.Y > 3500 then
            local portalExit = Vector3.new(-7894, 5547, -380)
            if (myPos - portalExit).Magnitude > 14 then
                StatusBar.Text = "  Tới cổng rời đảo trên mây..."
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

        -- 3. Vào Đảo Người Cá (Fishman Island: X > 50000) bằng xoáy nước (Whirlpool)
        if targetPos.X > 50000 and myPos.X < 40000 then
            local whirlpoolPos = Vector3.new(3864, 5, -1926)
            if (myPos - whirlpoolPos).Magnitude > 15 then
                StatusBar.Text = "  Di chuyển tới xoáy nước Đảo Người Cá..."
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

        -- 4. Rời Đảo Người Cá (X > 50000) ra ngoài biển (X < 40000) qua cổng thoát
        if targetPos.X < 40000 and myPos.X > 50000 then
            local fishmanExit = Vector3.new(61163, 11, 1819)
            if (myPos - fishmanExit).Magnitude > 15 then
                StatusBar.Text = "  Tới cổng thoát Đảo Người Cá..."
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
        -- 5. Vào Cursed Ship (Z > 25000) qua cổng dịch chuyển tại Graveyard
        if targetPos.Z > 25000 and myPos.Z < 15000 then
            local shipEntrance = Vector3.new(-6508, 89, -132)
            if (myPos - shipEntrance).Magnitude > 14 then
                StatusBar.Text = "  Bay tới cổng lên Cursed Ship..."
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

        -- 6. Rời Cursed Ship (Z > 25000) về đất liền (Z < 15000)
        if targetPos.Z < 15000 and myPos.Z > 25000 then
            local shipExit = Vector3.new(923, 126, 32852)
            if (myPos - shipExit).Magnitude > 14 then
                StatusBar.Text = "  Tới cổng rời Cursed Ship..."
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
        -- 7. Dịch chuyển qua lại giữa Hydra Island & Floating Turtle / Castle on the Sea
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

local function moveTo(targetPos, seaNum)
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end

    -- Ưu tiên kiểm tra cổng/NPC dịch chuyển nếu phải đi qua đảo đặc biệt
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
        rubberbandCount = 0
        return
    end

    -- Phát hiện nếu bị server kéo giật ngược lại (rubberband) khi bay qua biển
    local now = os.clock()
    if lastCheckedPos and (now - lastPositionCheckTime) >= 0.9 then
        local movedDist = (root.Position - lastCheckedPos).Magnitude
        if currentTween and dist > 60 and movedDist < 12 then
            rubberbandCount = rubberbandCount + 1
            stopTween()
            -- Nâng độ cao lên Y = 110 để tránh va phải vách núi/đảo ngầm dưới biển gây giật lùi
            root.CFrame = CFrame.new(root.Position.X, math.max(root.Position.Y, 110), root.Position.Z)
            root.AssemblyLinearVelocity = Vector3.zero
        else
            rubberbandCount = 0
        end
        lastCheckedPos = root.Position
        lastPositionCheckTime = now
    elseif not lastCheckedPos then
        lastCheckedPos = root.Position
        lastPositionCheckTime = now
    end

    if currentTween and currentGoalPos and (currentGoalPos - targetPos).Magnitude < 5 then
        return
    end

    stopTween()
    currentGoalPos = targetPos

    -- Nếu đang bay đường dài giữa các đảo (dist > 350), giữ độ cao tối thiểu Y = 95 để không kẹt vào địa hình biển
    local flightPos = targetPos
    if dist > 350 and targetPos.Y < 95 and root.Position.Y < 2000 then
        flightPos = Vector3.new(targetPos.X, 95, targetPos.Z)
    end

    -- Nếu vừa bị giật ngược, tự động hạ tốc độ bay xuống 180 để server chấp nhận tọa độ mượt mà
    local speed = rubberbandCount > 0 and 180 or getgenv().NghungConfig.TweenSpeed
    local duration = math.clamp((root.Position - flightPos).Magnitude / math.max(speed, 80), 0.08, 18)

    currentTween = TweenService:Create(
        root,
        TweenInfo.new(duration, Enum.EasingStyle.Linear),
        { CFrame = CFrame.new(flightPos) }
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
--         NHẬN DIỆN QUÁI + GOM & ĐÁNH CHUẨN XÁC          --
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

local function bringMobs(mobList, fixedCenter, fallbackGroundY)
    if not getgenv().NghungConfig.BringMob then return end
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end

    pcall(function()
        if sethiddenproperty then
            sethiddenproperty(player, "SimulationRadius", math.huge)
        end
    end)

    local safeY = math.max(getGroundY(fixedCenter, fallbackGroundY), fallbackGroundY)

    for _, mob in ipairs(mobList) do
        if isRealAliveMob(mob) then
            local mRoot = mob:FindFirstChild("HumanoidRootPart")
            local distToCenter = (mRoot.Position - fixedCenter).Magnitude
            if distToCenter > 4 and distToCenter <= getgenv().NghungConfig.BringDistance then
                local hasOwnership = true
                if typeof(isnetworkowner) == "function" then
                    local ok, owned = pcall(isnetworkowner, mRoot)
                    if ok then
                        hasOwnership = owned
                    end
                end

                if hasOwnership then
                    pcall(function()
                        mRoot.CFrame = CFrame.new(fixedCenter.X, safeY, fixedCenter.Z)
                        mRoot.AssemblyLinearVelocity = Vector3.zero
                        mRoot.CanCollide = false
                    end)
                end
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
--         Nghung Hub by Nghung [Premium] - UI            --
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

local GlassBg = Color3.fromRGB(18, 20, 26)
local GlassPanel = Color3.fromRGB(28, 31, 40)
local Accent = Color3.fromRGB(110, 196, 255)
local AccentSoft = Color3.fromRGB(72, 145, 210)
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
Main.Size = UDim2.new(0, 456, 0, 268)
Main.Position = UDim2.new(0.5, -228, 0.5, -134)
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
Title.Size = UDim2.new(1, -80, 1, 0)
Title.Position = UDim2.new(0, 14, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "Nghung Hub by Nghung [Premium]"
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
    page.CanvasSize = UDim2.new(0, 0, 0, 210)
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

local function makeToggle(parent, text, defaultVal, cb)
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
    pill.BackgroundColor3 = state and AccentSoft or Color3.fromRGB(255, 255, 255)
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
            BackgroundColor3 = state and AccentSoft or Color3.fromRGB(255, 255, 255),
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

makeToggle(farmTab, "Auto Farm Level", getgenv().NghungConfig.AutoFarm, function(v)
    getgenv().NghungConfig.AutoFarm = v
    if not v then
        holdPosition()
    end
end)
makeToggle(farmTab, "Auto Accept Quest", getgenv().NghungConfig.AutoAcceptQuest, function(v)
    getgenv().NghungConfig.AutoAcceptQuest = v
end)
makeToggle(farmTab, "Bring Mob", getgenv().NghungConfig.BringMob, function(v)
    getgenv().NghungConfig.BringMob = v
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
tabBtns["Farm"].BackgroundTransparency = 0.35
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

local activeMobList = {}
local primaryMob = nil

task.spawn(function()
    while task.wait(getgenv().NghungConfig.AttackCooldown) do
        if getgenv().NghungConfig.AutoFarm and getgenv().NghungConfig.FastAttack and #activeMobList > 0 then
            doFastAttack(activeMobList, primaryMob)
        end
    end
end)

task.spawn(function()
    while task.wait(0.15) do
        local seaNum, seaName = getCurrentSea()
        local level = getLevel()

        if not getgenv().NghungConfig.AutoFarm then
            activeMobList = {}
            primaryMob = nil
            StatusBar.Text = string.format("  %s  •  Lv.%d  •  Pts: %d  •  Tạm dừng", seaName, level, getStatPoints())
        else
            local q = getQuestData(level, seaNum)
            if not q then
                activeMobList = {}
                primaryMob = nil
                holdPosition()
                StatusBar.Text = string.format("  %s  •  Lv.%d  •  Chưa hỗ trợ mốc này", seaName, level)
            else
                if questState.QuestName ~= q.QuestName then
                    questState.LockedActive = false
                    questState.QuestName = q.QuestName
                    questState.AcceptedAt = 0
                end

                local hasQuest, isCompleted = getQuestProgressStatus(q.QuestName)

                if getgenv().NghungConfig.AutoAcceptQuest and (not hasQuest or isCompleted) then
                    activeMobList = {}
                    primaryMob = nil
                    StatusBar.Text = string.format("  Lv.%d  •  Nhận NV: %s", level, q.QuestName)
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
                        end
                        questState.LockedActive = true
                        questState.QuestName = q.QuestName
                        questState.AcceptedAt = os.clock()
                        task.wait(0.35)
                        moveTo(q.MobPos + Vector3.new(0, getgenv().NghungConfig.FarmHeight, 0), seaNum)
                    end
                else
                    local char = player.Character
                    local root = char and char:FindFirstChild("HumanoidRootPart")
                    local target, mobList = findEnemies(q.Enemies, q.MobPos)
                    if target and isRealAliveMob(target) then
                        primaryMob = target
                        activeMobList = mobList
                        local realTargetPos = target.HumanoidRootPart.Position
                        bringMobs(mobList, realTargetPos, q.MobPos.Y)
                        local safeY = math.max(getGroundY(realTargetPos, q.MobPos.Y), q.MobPos.Y)
                        moveTo(Vector3.new(realTargetPos.X, safeY + getgenv().NghungConfig.FarmHeight, realTargetPos.Z), seaNum)
                        equipWeapon(getgenv().NghungConfig.WeaponType)
                        StatusBar.Text = string.format("  Lv.%d  •  Farm %s (%d)", level, q.Enemies[1], #mobList)
                    else
                        primaryMob = nil
                        activeMobList = {}
                        local waitPos = q.MobPos + Vector3.new(0, getgenv().NghungConfig.FarmHeight, 0)
                        if root and (root.Position - waitPos).Magnitude > 14 then
                            StatusBar.Text = "  Di chuyển tới bãi " .. q.Enemies[1]
                            moveTo(waitPos, seaNum)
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

print("[Nghung Hub by Nghung [Premium]] loaded")
