-- Load WindUI from the official source
local WindUI = loadstring(game:HttpGet("https://footagesus.github.io/treehub-web/dist/main.lua"))()

-- Create the main window
local Window = WindUI:CreateWindow({
    Title = "aim.cc Private",
    Size = UDim2.new(0, 500, 0, 400),
    Center = true
})

-- Create tabs
local MainTab = Window:CreateTab("Main")
local MiscTab = Window:CreateTab("Misc")
local SettingsTab = Window:CreateTab("Settings")

-- ============================================
-- MAIN TAB
-- ============================================

-- Movement Section
local MovementSection = MainTab:CreateSection("Movement")

MovementSection:CreateToggle({
    Text = "Void (Lua)",
    Default = false,
    Callback = function(Value)
        Toggles.VoidLua = Value
    end
})

MovementSection:CreateToggle({
    Text = "Voidspam",
    Default = false,
    Callback = function(Value)
        Toggles.Voidspam = Value
    end
})

MovementSection:CreateSlider({
    Text = "Voidspam Speed",
    Default = 0.1,
    Min = 0.01,
    Max = 1,
    Decimals = 2,
    Callback = function(Value)
        Toggles.VoidspamSpeed = Value
    end
})

-- Orbit Section
local OrbitSection = MainTab:CreateSection("Orbit")

OrbitSection:CreateToggle({
    Text = "Enabled",
    Default = false,
    Callback = function(Value)
        Toggles.OrbitEnabled = Value
    end
})

OrbitSection:CreateSlider({
    Text = "Orbit Radius",
    Default = 7,
    Min = 0,
    Max = 1000,
    Callback = function(Value)
        Toggles.OrbitDistance = Value
    end
})

OrbitSection:CreateSlider({
    Text = "Speed",
    Default = 5,
    Min = 0,
    Max = 20,
    Callback = function(Value)
        Toggles.OrbitSpeed = Value
    end
})

-- Status Section
local StatusSection = MainTab:CreateSection("Status")

local StatusLabel = StatusSection:CreateLabel("Ragebot Status: Inactive")
local StatusDataLabel = StatusSection:CreateLabel("Status Data: None")
local UnsafeLabel = StatusSection:CreateLabel("Unsafe: false")
local FakeLabel = StatusSection:CreateLabel("Fake Position: Disabled")

-- Tool Info Section
local ToolSection = MainTab:CreateSection("Tool Info")

local ToolNameLabel = ToolSection:CreateLabel("Tool: None")
local ToolGunLabel = ToolSection:CreateLabel("Gun: No")
local ToolAmmoLabel = ToolSection:CreateLabel("Ammo: 0/0")
local ToolTypeLabel = ToolSection:CreateLabel("Type: Unknown")
local ToolHandleLabel = ToolSection:CreateLabel("Handle: None")

-- Player Data Section
local PlayerDataSection = MainTab:CreateSection("Player Data")

local PlayerNameLabel = PlayerDataSection:CreateLabel("Player: None")
local PlayerCrewLabel = PlayerDataSection:CreateLabel("Crew: None")
local PlayerWantedLabel = PlayerDataSection:CreateLabel("Wanted: 0")
local PlayerCurrencyLabel = PlayerDataSection:CreateLabel("Currency: 0")
local PlayerHealthLabel = PlayerDataSection:CreateLabel("Health: 100")
local PlayerArmorLabel = PlayerDataSection:CreateLabel("Armor: 0")

-- Player Status Section
local PlayerStatusSection = MainTab:CreateSection("Player Status")

local StatusDeadLabel = PlayerStatusSection:CreateLabel("Dead: No")
local StatusKOLabel = PlayerStatusSection:CreateLabel("K.O: No")
local StatusStompedLabel = PlayerStatusSection:CreateLabel("Stomped: No")
local StatusGrabbedLabel = PlayerStatusSection:CreateLabel("Grabbed: No")
local StatusReloadLabel = PlayerStatusSection:CreateLabel("Reloading: No")
local StatusAnonymousLabel = PlayerStatusSection:CreateLabel("Anonymous: No")
local StatusArmorLabel2 = PlayerStatusSection:CreateLabel("Armor: 0")

-- Target Info Section
local TargetSection = MainTab:CreateSection("Target Info")

local TargetTypeLabel = TargetSection:CreateLabel("Type: None")
local TargetNameLabel = TargetSection:CreateLabel("Target: None")
local TargetPartLabel = TargetSection:CreateLabel("Part: None")

-- Character Cache Section
local CharSection = MainTab:CreateSection("Character Cache")

local CharHeadLabel = CharSection:CreateLabel("Head: None")
local CharTorsoLabel = CharSection:CreateLabel("Torso: None")
local CharHRPLabel = CharSection:CreateLabel("HRP: None")
local CharHumanoidLabel = CharSection:CreateLabel("Humanoid: None")
local CharPartsLabel = CharSection:CreateLabel("Body Parts: 0")

-- Crew Info Section
local CrewSection = MainTab:CreateSection("Crew Info")

local CrewStatusLabel = CrewSection:CreateLabel("In Crew: Unknown")

-- Vehicle Info Section
local VehicleSection = MainTab:CreateSection("Vehicle Info")

local VehicleNameLabel = VehicleSection:CreateLabel("Vehicle: None")
local VehicleTypeLabel = VehicleSection:CreateLabel("Type: None")

-- ============================================
-- MISC TAB
-- ============================================

-- Combat Section
local CombatSection = MiscTab:CreateSection("Combat")

CombatSection:CreateToggle({
    Text = "Sling Bypass",
    Default = false,
    Callback = function(Value)
        Toggles.SlingBypass = Value
    end
})

CombatSection:CreateToggle({
    Text = "Anti Reload",
    Default = false,
    Callback = function(Value)
        Toggles.AntiReload = Value
    end
})

-- Ragebot Section
local RagebotSection = MiscTab:CreateSection("Ragebot")

RagebotSection:CreateToggle({
    Text = "Enable Ragebot",
    Default = false,
    Callback = function(Value)
        Toggles.RagebotEnabled = Value
    end
})

RagebotSection:CreateSlider({
    Text = "FOV",
    Default = 45,
    Min = 0,
    Max = 360,
    Callback = function(Value)
        Toggles.RagebotFOV = Value
    end
})

RagebotSection:CreateSlider({
    Text = "Smoothness",
    Default = 5,
    Min = 1,
    Max = 20,
    Callback = function(Value)
        Toggles.RagebotSmoothness = Value
    end
})

-- Fake Position Section
local FakeSection = MiscTab:CreateSection("Fake Position")

FakeSection:CreateToggle({
    Text = "Enable Fake Position",
    Default = false,
    Callback = function(Value)
        Toggles.FakePositionEnabled = Value
    end
})

-- Desync Section
local DesyncSection = MiscTab:CreateSection("Desync CFrame")

DesyncSection:CreateButton({
    Text = "Set Desync to Void",
    Callback = function()
        WindUI:Notify("Desync set to void", 3)
    end
})

DesyncSection:CreateButton({
    Text = "Clear Desync CFrame",
    Callback = function()
        WindUI:Notify("Desync cleared", 3)
    end
})

-- Auto Aim Section
local AutoAimSection = MiscTab:CreateSection("Auto Aim")

AutoAimSection:CreateToggle({
    Text = "Auto Aim",
    Default = false,
    Callback = function(Value)
        Toggles.AutoAimEnabled = Value
    end
})

AutoAimSection:CreateSlider({
    Text = "Sensitivity",
    Default = 5,
    Min = 1,
    Max = 10,
    Callback = function(Value)
        Toggles.AimSensitivity = Value
    end
})

-- ============================================
-- SETTINGS TAB
-- ============================================

local SettingsSection = SettingsTab:CreateSection("Settings")

SettingsSection:CreateButton({
    Text = "Save Config",
    Callback = function()
        WindUI:Notify("Config Saved!", 3)
    end
})

SettingsSection:CreateButton({
    Text = "Load Config",
    Callback = function()
        WindUI:Notify("Config Loaded!", 3)
    end
})

SettingsSection:CreateButton({
    Text = "Unload Script",
    Callback = function()
        Window:Destroy()
        WindUI:Notify("Unloaded!", 2)
    end
})

-- ============================================
-- TOGGLES & VARIABLES
-- ============================================
local Toggles = {
    VoidLua = false,
    Voidspam = false,
    VoidspamSpeed = 0.1,
    OrbitEnabled = false,
    OrbitDistance = 7,
    OrbitSpeed = 5,
    SlingBypass = false,
    AntiReload = false,
    RagebotEnabled = false,
    RagebotFOV = 45,
    RagebotSmoothness = 5,
    FakePositionEnabled = false,
    AutoAimEnabled = false,
    AimSensitivity = 5
}

local RS = game:GetService("RunService")
local P = game:GetService("Players")
local LP = P.LocalPlayer
local V = CFrame.new(9000, 9000, 9000)
local spamTick = false

-- ============================================
-- TOOL CACHE
-- ============================================
local ToolCache = {
    instance = nil,
    offset = nil,
    handle = nil,
    ammo = 0,
    ignores_spawn = false,
    gun = false,
    shotgun = false,
    max_ammo = 0,
    automatic = false,
    client = false
}

-- ============================================
-- HELPER FUNCTIONS
-- ============================================

local function getTool()
    if LP and LP.Character then
        return LP.Character:FindFirstChildOfClass("Tool")
    end
    return nil
end

local function getToolCache()
    local tool = getTool()
    
    if not tool then
        ToolCache.instance = nil
        ToolCache.offset = nil
        ToolCache.handle = nil
        ToolCache.ammo = 0
        ToolCache.ignores_spawn = false
        ToolCache.gun = false
        ToolCache.shotgun = false
        ToolCache.max_ammo = 0
        ToolCache.automatic = false
        ToolCache.client = false
        return ToolCache
    end
    
    ToolCache.instance = tool
    
    local handle = tool:FindFirstChild("Handle")
    ToolCache.handle = handle
    
    local offset = nil
    if handle then
        if handle:FindFirstChild("Offset") then
            offset = handle.Offset.Value
        elseif tool:FindFirstChild("Offset") then
            offset = tool.Offset.Value
        else
            offset = CFrame.new(0, 0, -2)
        end
    end
    ToolCache.offset = offset or CFrame.new(0, 0, -2)
    
    local isGun = false
    local isShotgun = false
    local isAutomatic = false
    local ignoresSpawn = false
    local isClient = true
    
    if tool:FindFirstChild("IsGun") then
        isGun = tool.IsGun.Value
    elseif tool.Name and (tool.Name:match("Gun") or tool.Name:match("Rifle") or tool.Name:match("Pistol") or tool.Name:match("Shotgun")) then
        isGun = true
    end
    
    if tool:FindFirstChild("IsShotgun") then
        isShotgun = tool.IsShotgun.Value
    elseif tool.Name and tool.Name:match("Shotgun") then
        isShotgun = true
    end
    
    if tool:FindFirstChild("Automatic") then
        isAutomatic = tool.Automatic.Value
    elseif tool:FindFirstChild("IsAutomatic") then
        isAutomatic = tool.IsAutomatic.Value
    end
    
    if tool:FindFirstChild("IgnoresSpawn") then
        ignoresSpawn = tool.IgnoresSpawn.Value
    elseif tool:FindFirstChild("IgnoreSpawn") then
        ignoresSpawn = tool.IgnoreSpawn.Value
    end
    
    if tool:FindFirstChild("Client") then
        isClient = tool.Client.Value
    end
    
    ToolCache.gun = isGun
    ToolCache.shotgun = isShotgun
    ToolCache.automatic = isAutomatic
    ToolCache.ignores_spawn = ignoresSpawn
    ToolCache.client = isClient
    
    local ammo = 0
    local maxAmmo = 0
    
    if tool:FindFirstChild("Ammo") then
        ammo = tool.Ammo.Value
    elseif tool:FindFirstChild("CurrentAmmo") then
        ammo = tool.CurrentAmmo.Value
    elseif tool:FindFirstChild("Bullets") then
        ammo = tool.Bullets.Value
    end
    
    if tool:FindFirstChild("MaxAmmo") then
        maxAmmo = tool.MaxAmmo.Value
    elseif tool:FindFirstChild("MaxBullets") then
        maxAmmo = tool.MaxBullets.Value
    elseif tool:FindFirstChild("ClipSize") then
        maxAmmo = tool.ClipSize.Value
    end
    
    ToolCache.ammo = ammo
    ToolCache.max_ammo = maxAmmo
    
    return ToolCache
end

local function getDataCache(player)
    if not player or not player.Character then
        return nil
    end
    
    local char = player.Character
    if not char then
        return nil
    end
    
    local cache = {
        Crew = "",
        Wanted = 0,
        Currency = 0,
        MuscleInformation = 0,
        Level = 0,
        Health = 100,
        Armor = 0
    }
    
    if char:FindFirstChild("Crew") then
        cache.Crew = char.Crew.Value or ""
    elseif char:FindFirstChild("Team") then
        cache.Crew = char.Team.Value or ""
    elseif char:FindFirstChild("Gang") then
        cache.Crew = char.Gang.Value or ""
    end
    
    if char:FindFirstChild("Wanted") then
        cache.Wanted = char.Wanted.Value or 0
    elseif char:FindFirstChild("WantedLevel") then
        cache.Wanted = char.WantedLevel.Value or 0
    elseif char:FindFirstChild("Bounty") then
        cache.Wanted = char.Bounty.Value or 0
    end
    
    if char:FindFirstChild("Currency") then
        cache.Currency = char.Currency.Value or 0
    elseif char:FindFirstChild("Money") then
        cache.Currency = char.Money.Value or 0
    elseif char:FindFirstChild("Cash") then
        cache.Currency = char.Cash.Value or 0
    end
    
    if char:FindFirstChild("Muscle") then
        cache.MuscleInformation = char.Muscle.Value or 0
    elseif char:FindFirstChild("Size") then
        cache.MuscleInformation = char.Size.Value or 0
    end
    
    if char:FindFirstChild("Level") then
        cache.Level = char.Level.Value or 0
    end
    
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if humanoid then
        cache.Health = humanoid.Health or 100
    end
    
    if char:FindFirstChild("Armor") then
        cache.Armor = char.Armor.Value or 0
    end
    
    return cache
end

local function getStatusCache(player)
    if not player or not player.Character then
        return nil
    end
    
    local char = player.Character
    if not char then
        return nil
    end
    
    local cache = {
        MousePos = Vector3.new(0, 0, 0),
        FireArmor = 0,
        Armor = 0,
        Dead = false,
        Defense = 0,
        Anonymous = false,
        Reload = false,
        K_O = false,
        SDeath = false,
        Grabbed = false,
        InVehicle = false
    }
    
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    
    if char:FindFirstChild("FireArmor") then
        cache.FireArmor = char.FireArmor.Value or 0
    end
    
    if char:FindFirstChild("Armor") then
        cache.Armor = char.Armor.Value or 0
    end
    
    if char:FindFirstChild("Defense") then
        cache.Defense = char.Defense.Value or 0
    end
    
    if char:FindFirstChild("Anonymous") then
        cache.Anonymous = char.Anonymous.Value or false
    elseif char:FindFirstChild("Masked") then
        cache.Anonymous = char.Masked.Value or false
    end
    
    if char:FindFirstChild("Reload") then
        cache.Reload = char.Reload.Value or false
    elseif char:FindFirstChild("IsReloading") then
        cache.Reload = char.IsReloading.Value or false
    end
    
    if char:FindFirstChild("KO") then
        cache.K_O = char.KO.Value or false
    elseif char:FindFirstChild("Knocked") then
        cache.K_O = char.Knocked.Value or false
    end
    
    if char:FindFirstChild("SDeath") then
        cache.SDeath = char.SDeath.Value or false
    elseif char:FindFirstChild("Stomped") then
        cache.SDeath = char.Stomped.Value or false
    end
    
    if char:FindFirstChild("Grabbed") then
        cache.Grabbed = char.Grabbed.Value or false
    elseif char:FindFirstChild("Carried") then
        cache.Grabbed = char.Carried.Value or false
    end
    
    cache.Dead = false
    if humanoid then
        cache.Dead = humanoid.Health <= 0
    end
    
    cache.InVehicle = false
    if char:FindFirstChild("Seat") then
        cache.InVehicle = true
    end
    
    return cache
end

local function getCharacterCache(player)
    if not player or not player.Character then
        return nil
    end
    
    local char = player.Character
    if not char then
        return nil
    end
    
    local cache = {
        Character = char,
        Humanoid = char:FindFirstChildOfClass("Humanoid"),
        HumanoidRootPart = char:FindFirstChild("HumanoidRootPart"),
        Head = char:FindFirstChild("Head"),
        Torso = char:FindFirstChild("Torso"),
        UpperTorso = char:FindFirstChild("UpperTorso"),
        LowerTorso = char:FindFirstChild("LowerTorso"),
        LeftArm = char:FindFirstChild("LeftArm"),
        RightArm = char:FindFirstChild("RightArm"),
        LeftLeg = char:FindFirstChild("LeftLeg"),
        RightLeg = char:FindFirstChild("RightLeg"),
        BodyParts = {}
    }
    
    local partNames = {"Head", "Torso", "UpperTorso", "LowerTorso", "LeftArm", "RightArm", "LeftLeg", "RightLeg", "HumanoidRootPart"}
    for _, name in ipairs(partNames) do
        local part = char:FindFirstChild(name)
        if part then
            cache.BodyParts[name] = part
        end
    end
    
    return cache
end

local function getCurrentVehicle()
    if not LP or not LP.Character then
        return nil
    end
    
    local seat = LP.Character:FindFirstChildOfClass("Seat")
    if seat then
        local vehicle = seat.Parent
        if vehicle and vehicle:IsA("Model") then
            if vehicle:FindFirstChild("Wheel") or vehicle:FindFirstChild("VehicleSeat") or vehicle:FindFirstChildOfClass("VehicleSeat") then
                return vehicle
            end
        end
    end
    
    for _, child in ipairs(LP.Character:GetChildren()) do
        if child:IsA("Seat") or child:IsA("VehicleSeat") then
            local parent = child.Parent
            if parent and parent ~= LP.Character and parent:IsA("Model") then
                if parent:FindFirstChild("Wheel") or parent:FindFirstChild("VehicleSeat") or parent:FindFirstChildOfClass("VehicleSeat") then
                    return parent
                end
            end
        end
    end
    
    return nil
end

local function isCrew(player, target)
    if not player or not target then
        return false
    end
    
    if player == target then
        return true
    end
    
    local playerData = getDataCache(player)
    local targetData = getDataCache(target)
    
    if playerData and targetData then
        if playerData.Crew and targetData.Crew and playerData.Crew ~= "" and targetData.Crew ~= "" then
            if playerData.Crew == targetData.Crew then
                return true
            end
        end
    end
    
    if player.Team and target.Team and player.Team == target.Team then
        return true
    end
    
    return false
end

local function getClosestPlayer()
    if not LP or not LP.Character then
        return nil
    end
    
    local closest, dist = nil, math.huge
    for _, v in pairs(P:GetPlayers()) do
        if v ~= LP and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
            if isCrew(LP, v) then
                continue
            end
            
            local hrp = v.Character:FindFirstChild("HumanoidRootPart")
            if not hrp then
                continue
            end
            
            local magnitude = (LP.Character.HumanoidRootPart.Position - hrp.Position).Magnitude
            if magnitude < dist then
                dist = magnitude
                closest = hrp
            end
        end
    end
    return closest
end

-- ============================================
-- UPDATE FUNCTION
-- ============================================
local function updateStatusDisplay()
    -- Ragebot Status
    local status = "inactive"
    local data = nil
    
    if Toggles.RagebotEnabled then
        local target = getClosestPlayer()
        if target then
            status = "killing"
            data = target
        else
            status = "no target"
        end
    end
    
    local statusText = status:gsub("^%l", string.upper)
    if StatusLabel then
        StatusLabel:SetText("Ragebot Status: " .. statusText)
    end
    
    if StatusDataLabel then
        if data then
            local targetPlayer = P:GetPlayerFromCharacter(data.Parent)
            StatusDataLabel:SetText("Status Data: " .. (targetPlayer and targetPlayer.Name or "Unknown"))
        else
            StatusDataLabel:SetText("Status Data: None")
        end
    end
    
    if UnsafeLabel then
        local unsafe = Toggles.VoidLua or Toggles.Voidspam or false
        UnsafeLabel:SetText("Unsafe: " .. tostring(unsafe))
    end
    
    if FakeLabel then
        local fakeStatus = Toggles.FakePositionEnabled and "Enabled" or "Disabled"
        FakeLabel:SetText("Fake Position: " .. fakeStatus)
    end
    
    -- Update tool info
    local tool = getTool()
    local cache = getToolCache()
    
    if ToolNameLabel then
        if tool then
            ToolNameLabel:SetText("Tool: " .. (tool.Name or "Unknown"))
        else
            ToolNameLabel:SetText("Tool: None")
        end
    end
    
    if ToolGunLabel then
        if cache.gun then
            ToolGunLabel:SetText("Gun: Yes")
        else
            ToolGunLabel:SetText("Gun: No")
        end
    end
    
    if ToolAmmoLabel then
        ToolAmmoLabel:SetText(string.format("Ammo: %d/%d", cache.ammo or 0, cache.max_ammo or 0))
    end
    
    if ToolTypeLabel then
        local typeStr = "Unknown"
        if cache.gun and cache.shotgun then
            typeStr = "Shotgun"
        elseif cache.gun and cache.automatic then
            typeStr = "Automatic Rifle"
        elseif cache.gun then
            typeStr = "Pistol/Rifle"
        end
        ToolTypeLabel:SetText("Type: " .. typeStr)
    end
    
    if ToolHandleLabel then
        if cache.handle then
            ToolHandleLabel:SetText("Handle: " .. (cache.handle.Name or "Unknown"))
        else
            ToolHandleLabel:SetText("Handle: None")
        end
    end
    
    -- Update player data
    if LP then
        local dataCache = getDataCache(LP)
        if dataCache then
            if PlayerNameLabel then
                PlayerNameLabel:SetText("Player: " .. (LP.Name or "Unknown"))
            end
            
            if PlayerCrewLabel then
                if dataCache.Crew and dataCache.Crew ~= "" then
                    PlayerCrewLabel:SetText("Crew: " .. dataCache.Crew)
                else
                    PlayerCrewLabel:SetText("Crew: None")
                end
            end
            
            if PlayerWantedLabel then
                PlayerWantedLabel:SetText("Wanted: " .. (dataCache.Wanted or 0))
            end
            
            if PlayerCurrencyLabel then
                PlayerCurrencyLabel:SetText("Currency: $" .. (dataCache.Currency or 0))
            end
            
            if PlayerHealthLabel then
                PlayerHealthLabel:SetText("Health: " .. (dataCache.Health or 100))
            end
            
            if PlayerArmorLabel then
                PlayerArmorLabel:SetText("Armor: " .. (dataCache.Armor or 0))
            end
        end
    end
    
    -- Update player status
    if LP then
        local statusCache = getStatusCache(LP)
        if statusCache then
            if StatusDeadLabel then
                StatusDeadLabel:SetText("Dead: " .. (statusCache.Dead and "Yes" or "No"))
            end
            if StatusKOLabel then
                StatusKOLabel:SetText("K.O: " .. (statusCache.K_O and "Yes" or "No"))
            end
            if StatusStompedLabel then
                StatusStompedLabel:SetText("Stomped: " .. (statusCache.SDeath and "Yes" or "No"))
            end
            if StatusGrabbedLabel then
                StatusGrabbedLabel:SetText("Grabbed: " .. (statusCache.Grabbed and "Yes" or "No"))
            end
            if StatusReloadLabel then
                StatusReloadLabel:SetText("Reloading: " .. (statusCache.Reload and "Yes" or "No"))
            end
            if StatusAnonymousLabel then
                StatusAnonymousLabel:SetText("Anonymous: " .. (statusCache.Anonymous and "Yes" or "No"))
            end
            if StatusArmorLabel2 then
                StatusArmorLabel2:SetText("Armor: " .. (statusCache.Armor or 0))
            end
        end
    end
    
    -- Update target info
    local target = getClosestPlayer()
    if TargetNameLabel then
        if target then
            local targetPlayer = P:GetPlayerFromCharacter(target.Parent)
            TargetNameLabel:SetText("Target: " .. (targetPlayer and targetPlayer.Name or "Unknown"))
        else
            TargetNameLabel:SetText("Target: None")
        end
    end
    
    if TargetPartLabel then
        if target then
            TargetPartLabel:SetText("Part: " .. (target.Name or "Unknown"))
        else
            TargetPartLabel:SetText("Part: None")
        end
    end
    
    if TargetTypeLabel then
        TargetTypeLabel:SetText("Type: " .. (Toggles.RagebotEnabled and "Ragebot" or "None"))
    end
    
    -- Update character cache
    if LP then
        local charCache = getCharacterCache(LP)
        if charCache then
            if CharHeadLabel then
                CharHeadLabel:SetText("Head: " .. (charCache.Head and charCache.Head.Name or "None"))
            end
            if CharTorsoLabel then
                CharTorsoLabel:SetText("Torso: " .. (charCache.Torso and charCache.Torso.Name or charCache.UpperTorso and charCache.UpperTorso.Name or "None"))
            end
            if CharHRPLabel then
                CharHRPLabel:SetText("HRP: " .. (charCache.HumanoidRootPart and charCache.HumanoidRootPart.Name or "None"))
            end
            if CharHumanoidLabel then
                CharHumanoidLabel:SetText("Humanoid: " .. (charCache.Humanoid and charCache.Humanoid.ClassName or "None"))
            end
            
            if CharPartsLabel then
                local count = 0
                if charCache.BodyParts then
                    for _ in pairs(charCache.BodyParts) do
                        count = count + 1
                    end
                end
                CharPartsLabel:SetText("Body Parts: " .. count)
            end
        end
    end
    
    -- Update crew info
    if LP then
        local randomPlayer = nil
        for _, v in pairs(P:GetPlayers()) do
            if v ~= LP then
                randomPlayer = v
                break
            end
        end
        
        if CrewStatusLabel then
            if randomPlayer then
                local crew = isCrew(LP, randomPlayer)
                CrewStatusLabel:SetText("In Crew with " .. (randomPlayer.Name or "Unknown") .. ": " .. tostring(crew))
            else
                CrewStatusLabel:SetText("In Crew: No other players")
            end
        end
    end
    
    -- Update vehicle info
    local vehicle = getCurrentVehicle()
    if VehicleNameLabel then
        if vehicle then
            VehicleNameLabel:SetText("Vehicle: " .. (vehicle.Name or "Unknown"))
        else
            VehicleNameLabel:SetText("Vehicle: None")
        end
    end
    
    if VehicleTypeLabel then
        if vehicle then
            local typeStr = "Unknown"
            if vehicle:FindFirstChild("Wheel") or vehicle:FindFirstChild("Tire") then
                typeStr = "Car/Truck"
            elseif vehicle:FindFirstChild("VehicleSeat") then
                typeStr = "Vehicle"
            end
            if vehicle.Name and (vehicle.Name:match("Boat") or vehicle.Name:match("Ship")) then
                typeStr = "Boat"
            elseif vehicle.Name and (vehicle.Name:match("Heli") or vehicle.Name:match("Helicopter")) then
                typeStr = "Helicopter"
            elseif vehicle.Name and (vehicle.Name:match("Plane") or vehicle.Name:match("Jet")) then
                typeStr = "Aircraft"
            end
            VehicleTypeLabel:SetText("Type: " .. typeStr)
        else
            VehicleTypeLabel:SetText("Type: None")
        end
    end
end

-- ============================================
-- MAIN LOOP
-- ============================================
RS.Heartbeat:Connect(function()
    -- Sling bypass
    if Toggles.SlingBypass then
        for _, v in pairs(P:GetPlayers()) do
            if v ~= LP and v.Character then
                local hrp = v.Character:FindFirstChild("HumanoidRootPart")
                if hrp then
                    hrp.CFrame = V
                    hrp.AssemblyLinearVelocity = Vector3.zero
                    hrp.AssemblyAngularVelocity = Vector3.zero
                end
            end
        end
    end

    if LP and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then
        local hrp = LP.Character.HumanoidRootPart
        
        -- Orbit
        if Toggles.OrbitEnabled then
            local target = getClosestPlayer()
            if target then
                local radius = Toggles.OrbitDistance or 7
                local speed = Toggles.OrbitSpeed or 5
                local angle = tick() * speed
                local offset = Vector3.new(math.cos(angle) * radius, 0, math.sin(angle) * radius)
                hrp.CFrame = CFrame.new(target.Position + offset)
            end
        end
        
        -- Void
        if Toggles.VoidLua then
            hrp.CFrame = hrp.CFrame * CFrame.new(0, math.huge, 0)
        end

        -- Voidspam
        if Toggles.Voidspam then
            spamTick = not spamTick
            local height = spamTick and math.huge or 1000000000000000
            hrp.CFrame = hrp.CFrame * CFrame.new(0, height, 0)
            local waitTime = Toggles.VoidspamSpeed or 0.1
            task.wait(waitTime)
        end

        -- Anti Reload
        if Toggles.AntiReload then
            for _, v in pairs(LP.Character:GetChildren()) do
                if v:IsA("Tool") and v:FindFirstChild("Reload") then
                    v.Reload:Destroy()
                end
            end
        end
        
        -- Ragebot
        if Toggles.RagebotEnabled then
            local target = getClosestPlayer()
            if target then
                local fov = Toggles.RagebotFOV or 45
                local smoothness = Toggles.RagebotSmoothness or 5
                
                local direction = (target.Position - hrp.Position).Unit
                local currentDirection = hrp.CFrame.LookVector
                local angle = math.deg(math.acos(currentDirection:Dot(direction)))
                
                if angle <= fov then
                    local currentCFrame = hrp.CFrame
                    local targetCFrame = CFrame.new(currentCFrame.Position, target.Position)
                    local smoothed = currentCFrame:lerp(targetCFrame, 1 / smoothness)
                    hrp.CFrame = smoothed
                end
            end
        end
        
        -- Auto Aim
        if Toggles.AutoAimEnabled then
            local target = getClosestPlayer()
            if target then
                local sensitivity = Toggles.AimSensitivity or 5
                local currentCFrame = hrp.CFrame
                local targetCFrame = CFrame.new(currentCFrame.Position, target.Position)
                hrp.CFrame = targetCFrame:lerp(currentCFrame, 1 / sensitivity)
            end
        end
        
        -- Update status display
        updateStatusDisplay()
    end
end)

-- Show window
Window:Show()

-- Notify loaded
WindUI:Notify("aim.cc Private loaded!", 3)

-- Return API for external use
local API = {
    getTool = getTool,
    getToolCache = getToolCache,
    getDataCache = getDataCache,
    getStatusCache = getStatusCache,
    getCharacterCache = getCharacterCache,
    getCurrentVehicle = getCurrentVehicle,
    isCrew = isCrew,
    getClosestPlayer = getClosestPlayer,
    Toggles = Toggles,
    Window = Window
}

return API