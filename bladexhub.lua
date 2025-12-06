local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")

local CombatFramework = require(LocalPlayer.PlayerScripts:WaitForChild("CombatFramework"))
local CombatFrameworkR = getupvalues(CombatFramework)[2]
local RigController = require(LocalPlayer.PlayerScripts.CombatFramework.RigController)
local RigControllerR = getupvalues(RigController)[2]

_G.Settings = {
    Main = {
        ["Auto Farm Level"] = false,
        ["Fast Auto Farm Level"] = false,
        ["Distance Mob Aura"] = 1000,
        ["Mob Aura"] = false,
        ["Auto New World"] = false,
        ["Auto Saber"] = false,
        ["Auto Pole"] = false,
        ["Auto Buy Ablility"] = false,
        ["Auto Third Sea"] = false,
        ["Auto Factory"] = false,
        ["Auto Factory Hop"] = false,
        ["Auto Bartilo Quest"] = false,
        ["Auto True Triple Katana"] = false,
        ["Auto Rengoku"] = false,
        ["Auto Swan Glasses"] = false,
        ["Auto Dark Coat"] = false,
        ["Auto Ectoplasm"] = false,
        ["Auto Buy Legendary Sword"] = false,
        ["Auto Buy Enchanment Haki"] = false,
        ["Auto Holy Torch"] = false,
        ["Auto Buddy Swords"] = false,
        ["Auto Farm Boss Hallow"] = false,
        ["Auto Rainbow Haki"] = false,
        ["Auto Elite Hunter"] = false,
        ["Auto Musketeer Hat"] = false,
        ["Auto Buddy Sword"] = false,
        ["Auto Farm Bone"] = false,
        ["Auto Ken-Haki V2"] = false,
        ["Auto Cavander"] = false,
        ["Auto Yama Sword"] = false,
        ["Auto Tushita Sword"] = false,
        ["Auto Serpent Bow"] = false,
        ["Auto Dark Dagger"] = false,
        ["Auto Cake Prince"] = false,
        ["Auto Dough V2"] = false,
        ["Auto Random Bone"] = false,
        ["Auto Fish Tail Sea 1"] = false,
        ["Auto Fish Tail Sea 3"] = false,
        ["Auto Magma Ore Sea 2"] = false,
        ["Auto Magma Ore Sea 1"] = false,
        ["Auto Mystic Droplet"] = false,
        ["Auto Dragon Scales"] = false,
    },
    FightingStyle = {
        ["Auto God Human"] = false,
        ["Auto Superhuman"] = false,
        ["Auto Electric Claw"] = false,
        ["Auto Death Step"] = false,
        ["Auto Fully Death Step"] = false,
        ["Auto SharkMan Karate"] = false,
        ["Auto Fully SharkMan Karate"] = false,
        ["Auto Dragon Talon"] = false,
    },
    Boss = {
        ["Auto All Boss"] = false,
        ["Auto Boss Select"] = false,
        ["Select Boss"] = {},
        ["Auto Quest"] = false,
    },
    Mastery = {
        ["Select Multi Sword"] = {},
        ["Farm Mastery SwordList"] = false,
        ["Auto Farm Fruit Mastery"] = false,
        ["Auto Farm Gun Mastery"] = false,
        ["Mob Health (%)"] = 15,
    },
    Configs = {
        ["Double Quest"] = false,
        ["Bypass TP"] = false,
        ["Select Team"] = {"Pirate"},
        ["Fast Attack"] = true,
        ["Fast Attack Type"] = {"Fast"},
        ["Select Weapon"] = {},
        ["Auto Haki"] = true,
        ["Distance Auto Farm"] = 20,
        ["Camera Shaker"] = false,
        ["Skill Z"] = true,
        ["Skill X"] = true,
        ["Skill C"] = true,
        ["Skill V"] = true,
        ["Show Hitbox"] = false,
        ["Bring Mob"] = true,
        ["Disabled Damage"] = false,
    },
    Stat = {
        ["Enabled Auto Stats"] = false,
        ["Auto Stats Kaitun"] = false,
        ["Select Stats"] = {"Melee"},
        ["Point Select"] = 3,
        ["Enabled Auto Redeem Code"] = false,
        ["Select Level Redeem Code"] = 1,
    },
    Misc = {
        ["No Soru Cooldown"] = false,
        ["No Dash Cooldown"] = false,
        ["Infinities Geppo"] = false,
        ["Infinities Energy"] = false,
        ["No Fog"] = false,
        ["Wall-TP"] = false,
        ["Fly"] = false,
        ["Fly Speed"] = 1,
        ["Auto Rejoin"] = true,
    },
    Teleport = {
        ["Teleport to Sea Beast"] = false,
    },
    Fruits = {
        ["Auto Buy Random Fruits"] = false,
        ["Auto Store Fruits"] = false,
        ["Select Devil Fruits"] = {},
        ["Auto Buy Devil Fruits Sniper"] = false,
    },
    Raids = {
        ["Auto Raids"] = false,
        ["Kill Aura"] = false,
        ["Auto Awakened"] = false,
        ["Auto Next Place"] = false,
        ["Select Raids"] = {},
    },
    Combat = {
        ["Fov Size"] = 200,
        ["Show Fov"] = false,
        ["Aimbot Skill"] = false,
    },
    HUD = {
        ["FPS"] = 60,
        ["LockFPS"] = true,
        ["Boost FPS Windows"] = false,
        ['White Screen'] = false,
    },
    ConfigsUI = {
        ColorUI = Color3.fromRGB(255, 0, 127),
    }
}

_G.AutoFarmLevelReal = false
FastAttack = false
BringMobFarm = false
SelectWeapon = "Melee"
PosMon = nil
SetCFarme = 1
cooldownfastattack = tick()
tween = nil

local function loadWindUI()
    local success, windui = pcall(function()
        return loadstring(game:HttpGet("https://raw.githubusercontent.com/wally-rblx/WindUI/main/main.lua"))()
    end)
    if success then
        return windui
    else
        return nil
    end
end

local WindUI = loadWindUI()
if not WindUI then 
    warn("Failed to load WindUI Library")
    return 
end

local Window = WindUI:CreateWindow({
    Title = "BLADE X HUB",
    SubTitle = "By: snipe | Discord: https://discord.gg/D46Chf9znu",
    Size = UDim2.new(0, 500, 0, 450),
    Theme = "Dark"
})

local MainTab = Window:CreateTab("Main")
local SettingsTab = Window:CreateTab("Settings")
local FightingTab = Window:CreateTab("Fighting")
local BossTab = Window:CreateTab("Boss")
local RaidTab = Window:CreateTab("Raids")
local MiscTab = Window:CreateTab("Misc")

local AutoFarmSection = MainTab:CreateSection("Auto Farm")

local AutoFarmToggle = MainTab:CreateToggle({
    Title = "Auto Farm Level",
    Description = "Automatically farm enemies for leveling",
    Default = _G.Settings.Main["Auto Farm Level"],
    Callback = function(value)
        _G.Settings.Main["Auto Farm Level"] = value
        _G.AutoFarmLevelReal = value
        if not value then
            if tween then
                tween:Cancel()
            end
            if LocalPlayer.Character.HumanoidRootPart:FindFirstChild("BodyVelocity") then
                LocalPlayer.Character.HumanoidRootPart.BodyVelocity:Destroy()
            end
        else
            StartAutoFarm()
        end
        SaveSettings()
    end
})

local FastAutoFarmToggle = MainTab:CreateToggle({
    Title = "Fast Auto Farm Level",
    Description = "Faster farming mode",
    Default = _G.Settings.Main["Fast Auto Farm Level"],
    Callback = function(value)
        _G.Settings.Main["Fast Auto Farm Level"] = value
        SaveSettings()
    end
})

local FastAttackToggle = MainTab:CreateToggle({
    Title = "Fast Attack",
    Description = "Enable fast attack mode",
    Default = _G.Settings.Configs["Fast Attack"],
    Callback = function(value)
        _G.Settings.Configs["Fast Attack"] = value
        SaveSettings()
    end
})

local AttackTypeDropdown = MainTab:CreateDropdown({
    Title = "Attack Type",
    Description = "Select attack speed",
    Options = {"Fast", "Normal", "Slow"},
    Default = _G.Settings.Configs["Fast Attack Type"][1],
    Callback = function(value)
        _G.Settings.Configs["Fast Attack Type"] = {value}
        SaveSettings()
    end
})

local AutoHakiToggle = MainTab:CreateToggle({
    Title = "Auto Haki",
    Description = "Automatically use Buso Haki",
    Default = _G.Settings.Configs["Auto Haki"],
    Callback = function(value)
        _G.Settings.Configs["Auto Haki"] = value
        SaveSettings()
    end
})

local WeaponSection = MainTab:CreateSection("Weapon Settings")

local WeaponDropdown = MainTab:CreateDropdown({
    Title = "Select Weapon Type",
    Description = "Choose your preferred weapon type",
    Options = {"Melee", "Sword", "Fruit", "Gun"},
    Default = "Melee",
    Callback = function(value)
        SelectWeapon = value
        SaveSettings()
    end
})

local WorldSection = MainTab:CreateSection("World 1")

local AutoNewWorldToggle = MainTab:CreateToggle({
    Title = "Auto New World",
    Description = "Automatically go to New World",
    Default = _G.Settings.Main["Auto New World"],
    Callback = function(value)
        _G.Settings.Main["Auto New World"] = value
        SaveSettings()
    end
})

local AutoSaberToggle = MainTab:CreateToggle({
    Title = "Auto Saber",
    Description = "Auto farm Saber",
    Default = _G.Settings.Main["Auto Saber"],
    Callback = function(value)
        _G.Settings.Main["Auto Saber"] = value
        SaveSettings()
    end
})

local AutoPoleToggle = MainTab:CreateToggle({
    Title = "Auto Pole",
    Description = "Auto farm Pole",
    Default = _G.Settings.Main["Auto Pole"],
    Callback = function(value)
        _G.Settings.Main["Auto Pole"] = value
        SaveSettings()
    end
})

local World2Section = MainTab:CreateSection("World 2")

local AutoThirdSeaToggle = MainTab:CreateToggle({
    Title = "Auto Third Sea",
    Description = "Automatically go to Third Sea",
    Default = _G.Settings.Main["Auto Third Sea"],
    Callback = function(value)
        _G.Settings.Main["Auto Third Sea"] = value
        SaveSettings()
    end
})

local AutoFactoryToggle = MainTab:CreateToggle({
    Title = "Auto Factory",
    Description = "Auto farm Factory",
    Default = _G.Settings.Main["Auto Factory"],
    Callback = function(value)
        _G.Settings.Main["Auto Factory"] = value
        SaveSettings()
    end
})

local AutoRengokuToggle = MainTab:CreateToggle({
    Title = "Auto Rengoku",
    Description = "Auto farm Rengoku sword",
    Default = _G.Settings.Main["Auto Rengoku"],
    Callback = function(value)
        _G.Settings.Main["Auto Rengoku"] = value
        SaveSettings()
    end
})

local FightingSection = FightingTab:CreateSection("Fighting Styles")

local AutoSuperhumanToggle = FightingTab:CreateToggle({
    Title = "Auto Superhuman",
    Description = "Auto farm Superhuman",
    Default = _G.Settings.FightingStyle["Auto Superhuman"],
    Callback = function(value)
        _G.Settings.FightingStyle["Auto Superhuman"] = value
        SaveSettings()
    end
})

local AutoElectricClawToggle = FightingTab:CreateToggle({
    Title = "Auto Electric Claw",
    Description = "Auto farm Electric Claw",
    Default = _G.Settings.FightingStyle["Auto Electric Claw"],
    Callback = function(value)
        _G.Settings.FightingStyle["Auto Electric Claw"] = value
        SaveSettings()
    end
})

local AutoDeathStepToggle = FightingTab:CreateToggle({
    Title = "Auto Death Step",
    Description = "Auto farm Death Step",
    Default = _G.Settings.FightingStyle["Auto Death Step"],
    Callback = function(value)
        _G.Settings.FightingStyle["Auto Death Step"] = value
        SaveSettings()
    end
})

local AutoDragonTalonToggle = FightingTab:CreateToggle({
    Title = "Auto Dragon Talon",
    Description = "Auto farm Dragon Talon",
    Default = _G.Settings.FightingStyle["Auto Dragon Talon"],
    Callback = function(value)
        _G.Settings.FightingStyle["Auto Dragon Talon"] = value
        SaveSettings()
    end
})

local AutoGodHumanToggle = FightingTab:CreateToggle({
    Title = "Auto God Human",
    Description = "Auto farm God Human",
    Default = _G.Settings.FightingStyle["Auto God Human"],
    Callback = function(value)
        _G.Settings.FightingStyle["Auto God Human"] = value
        SaveSettings()
    end
})

local BossSection = BossTab:CreateSection("Boss Farm")

local AutoAllBossToggle = BossTab:CreateToggle({
    Title = "Auto All Boss",
    Description = "Auto farm all bosses",
    Default = _G.Settings.Boss["Auto All Boss"],
    Callback = function(value)
        _G.Settings.Boss["Auto All Boss"] = value
        SaveSettings()
    end
})

local AutoBossSelectToggle = BossTab:CreateToggle({
    Title = "Auto Boss Select",
    Description = "Auto farm selected boss",
    Default = _G.Settings.Boss["Auto Boss Select"],
    Callback = function(value)
        _G.Settings.Boss["Auto Boss Select"] = value
        SaveSettings()
    end
})

local RaidSection = RaidTab:CreateSection("Raids")

local AutoRaidsToggle = RaidTab:CreateToggle({
    Title = "Auto Raids",
    Description = "Auto farm raids",
    Default = _G.Settings.Raids["Auto Raids"],
    Callback = function(value)
        _G.Settings.Raids["Auto Raids"] = value
        SaveSettings()
    end
})

local KillAuraToggle = RaidTab:CreateToggle({
    Title = "Kill Aura",
    Description = "Enable kill aura in raids",
    Default = _G.Settings.Raids["Kill Aura"],
    Callback = function(value)
        _G.Settings.Raids["Kill Aura"] = value
        SaveSettings()
    end
})

local AutoAwakenedToggle = RaidTab:CreateToggle({
    Title = "Auto Awakened",
    Description = "Auto awakened fruits",
    Default = _G.Settings.Raids["Auto Awakened"],
    Callback = function(value)
        _G.Settings.Raids["Auto Awakened"] = value
        SaveSettings()
    end
})

local FruitSection = MiscTab:CreateSection("Devil Fruits")

local AutoBuyFruitToggle = MiscTab:CreateToggle({
    Title = "Auto Buy Random Fruits",
    Description = "Auto buy random devil fruits",
    Default = _G.Settings.Fruits["Auto Buy Random Fruits"],
    Callback = function(value)
        _G.Settings.Fruits["Auto Buy Random Fruits"] = value
        SaveSettings()
    end
})

local AutoStoreFruitToggle = MiscTab:CreateToggle({
    Title = "Auto Store Fruits",
    Description = "Auto store devil fruits",
    Default = _G.Settings.Fruits["Auto Store Fruits"],
    Callback = function(value)
        _G.Settings.Fruits["Auto Store Fruits"] = value
        SaveSettings()
    end
})

local AutoFruitSniperToggle = MiscTab:CreateToggle({
    Title = "Auto Buy Fruit Sniper",
    Description = "Auto snipe devil fruits",
    Default = _G.Settings.Fruits["Auto Buy Devil Fruits Sniper"],
    Callback = function(value)
        _G.Settings.Fruits["Auto Buy Devil Fruits Sniper"] = value
        SaveSettings()
    end
})

local MiscSection = MiscTab:CreateSection("Miscellaneous")

local NoSoruCooldownToggle = MiscTab:CreateToggle({
    Title = "No Soru Cooldown",
    Description = "Remove Soru cooldown",
    Default = _G.Settings.Misc["No Soru Cooldown"],
    Callback = function(value)
        _G.Settings.Misc["No Soru Cooldown"] = value
        SaveSettings()
    end
})

local NoDashCooldownToggle = MiscTab:CreateToggle({
    Title = "No Dash Cooldown",
    Description = "Remove Dash cooldown",
    Default = _G.Settings.Misc["No Dash Cooldown"],
    Callback = function(value)
        _G.Settings.Misc["No Dash Cooldown"] = value
        SaveSettings()
    end
})

local FlyToggle = MiscTab:CreateToggle({
    Title = "Fly",
    Description = "Enable flying",
    Default = _G.Settings.Misc["Fly"],
    Callback = function(value)
        _G.Settings.Misc["Fly"] = value
        SaveSettings()
    end
})

local FlySpeedSlider = MiscTab:CreateSlider({
    Title = "Fly Speed",
    Description = "Adjust flying speed",
    Default = _G.Settings.Misc["Fly Speed"],
    Min = 1,
    Max = 100,
    Callback = function(value)
        _G.Settings.Misc["Fly Speed"] = value
        SaveSettings()
    end
})

local AutoRejoinToggle = MiscTab:CreateToggle({
    Title = "Auto Rejoin",
    Description = "Auto rejoin when kicked",
    Default = _G.Settings.Misc["Auto Rejoin"],
    Callback = function(value)
        _G.Settings.Misc["Auto Rejoin"] = value
        SaveSettings()
    end
})

local InfiniteEnergyToggle = MiscTab:CreateToggle({
    Title = "Infinite Energy",
    Description = "Unlimited energy",
    Default = _G.Settings.Misc["Infinities Energy"],
    Callback = function(value)
        _G.Settings.Misc["Infinities Energy"] = value
        SaveSettings()
    end
})

local InfiniteGeppoToggle = MiscTab:CreateToggle({
    Title = "Infinite Geppo",
    Description = "Unlimited geppo",
    Default = _G.Settings.Misc["Infinities Geppo"],
    Callback = function(value)
        _G.Settings.Misc["Infinities Geppo"] = value
        SaveSettings()
    end
})

local GeneralSection = SettingsTab:CreateSection("General Settings")

local DistanceSlider = SettingsTab:CreateSlider({
    Title = "Farm Distance",
    Description = "Distance to maintain from enemies",
    Default = _G.Settings.Configs["Distance Auto Farm"],
    Min = 10,
    Max = 100,
    Callback = function(value)
        _G.Settings.Configs["Distance Auto Farm"] = value
        SaveSettings()
    end
})

local BringMobToggle = SettingsTab:CreateToggle({
    Title = "Bring Mobs",
    Description = "Bring enemies closer for farming",
    Default = _G.Settings.Configs["Bring Mob"],
    Callback = function(value)
        _G.Settings.Configs["Bring Mob"] = value
        SaveSettings()
    end
})

local BypassTPToggle = SettingsTab:CreateToggle({
    Title = "Bypass TP",
    Description = "Bypass teleport restrictions",
    Default = _G.Settings.Configs["Bypass TP"],
    Callback = function(value)
        _G.Settings.Configs["Bypass TP"] = value
        SaveSettings()
    end
})

local TeamDropdown = SettingsTab:CreateDropdown({
    Title = "Select Team",
    Description = "Choose your team",
    Options = {"Pirate", "Marine"},
    Default = _G.Settings.Configs["Select Team"][1],
    Callback = function(value)
        _G.Settings.Configs["Select Team"] = {value}
        SaveSettings()
    end
})

local DoubleQuestToggle = SettingsTab:CreateToggle({
    Title = "Double Quest",
    Description = "Accept double quests",
    Default = _G.Settings.Configs["Double Quest"],
    Callback = function(value)
        _G.Settings.Configs["Double Quest"] = value
        SaveSettings()
    end
})

local SkillZToggle = SettingsTab:CreateToggle({
    Title = "Skill Z",
    Description = "Use Skill Z",
    Default = _G.Settings.Configs["Skill Z"],
    Callback = function(value)
        _G.Settings.Configs["Skill Z"] = value
        SaveSettings()
    end
})

local SkillXToggle = SettingsTab:CreateToggle({
    Title = "Skill X",
    Description = "Use Skill X",
    Default = _G.Settings.Configs["Skill X"],
    Callback = function(value)
        _G.Settings.Configs["Skill X"] = value
        SaveSettings()
    end
})

local SkillCToggle = SettingsTab:CreateToggle({
    Title = "Skill C",
    Description = "Use Skill C",
    Default = _G.Settings.Configs["Skill C"],
    Callback = function(value)
        _G.Settings.Configs["Skill C"] = value
        SaveSettings()
    end
})

local SkillVToggle = SettingsTab:CreateToggle({
    Title = "Skill V",
    Description = "Use Skill V",
    Default = _G.Settings.Configs["Skill V"],
    Callback = function(value)
        _G.Settings.Configs["Skill V"] = value
        SaveSettings()
    end
})

local SaveButton = SettingsTab:CreateButton({
    Title = "Save Settings",
    Description = "Save current configuration",
    Callback = function()
        SaveSettings()
        WindUI:Notification({
            Title = "BLADE X HUB",
            Description = "Settings saved successfully!",
            Duration = 3
        })
    end
})

local LoadButton = SettingsTab:CreateButton({
    Title = "Load Settings",
    Description = "Load saved configuration",
    Callback = function()
        LoadSettings()
        WindUI:Notification({
            Title = "BLADE X HUB",
            Description = "Settings loaded successfully!",
            Duration = 3
        })
    end
})

function SaveSettings()
    if writefile and isfile then
        if not isfolder("BLADE_X_HUB") then
            makefolder("BLADE_X_HUB")
        end
        writefile("BLADE_X_HUB/Settings.json", HttpService:JSONEncode(_G.Settings))
    end
end

function LoadSettings()
    if readfile and isfile then
        if isfile("BLADE_X_HUB/Settings.json") then
            local data = HttpService:JSONDecode(readfile("BLADE_X_HUB/Settings.json"))
            for i, v in pairs(data) do
                _G.Settings[i] = v
            end
        end
    end
end

function getAllBladeHits(Sizes)
    local Hits = {}
    local Client = LocalPlayer
    local Enemies = Workspace.Enemies:GetChildren()
    for i = 1, #Enemies do
        local v = Enemies[i]
        local Human = v:FindFirstChildOfClass("Humanoid")
        if Human and Human.RootPart and Human.Health > 0 and Client:DistanceFromCharacter(Human.RootPart.Position) < Sizes + 5 then
            table.insert(Hits, Human.RootPart)
        end
    end
    return Hits
end

function AttackFunction()
    local ac = CombatFrameworkR.activeController
    if ac and ac.equipped then
        for indexincrement = 1, 1 do
            local bladehit = getAllBladeHits(60)
            if #bladehit > 0 then
                local AcAttack8 = debug.getupvalue(ac.attack, 5)
                local AcAttack9 = debug.getupvalue(ac.attack, 6)
                local AcAttack7 = debug.getupvalue(ac.attack, 4)
                local AcAttack10 = debug.getupvalue(ac.attack, 7)
                local NumberAc12 = (AcAttack8 * 798405 + AcAttack7 * 727595) % AcAttack9
                local NumberAc13 = AcAttack7 * 798405
                (function()
                    NumberAc12 = (NumberAc12 * AcAttack9 + NumberAc13) % 1099511627776
                    AcAttack8 = math.floor(NumberAc12 / AcAttack9)
                    AcAttack7 = NumberAc12 - AcAttack8 * AcAttack9
                end)()
                AcAttack10 = AcAttack10 + 1
                debug.setupvalue(ac.attack, 5, AcAttack8)
                debug.setupvalue(ac.attack, 6, AcAttack9)
                debug.setupvalue(ac.attack, 4, AcAttack7)
                debug.setupvalue(ac.attack, 7, AcAttack10)
                for k, v in pairs(ac.animator.anims.basic) do
                    v:Play(0.01, 0.01, 0.01)
                end
                if LocalPlayer.Character:FindFirstChildOfClass("Tool") and ac.blades and ac.blades[1] then
                    game:GetService("ReplicatedStorage").RigControllerEvent:FireServer("weaponChange", tostring(CurrentWeapon()))
                    game.ReplicatedStorage.Remotes.Validator:FireServer(math.floor(NumberAc12 / 1099511627776 * 16777215), AcAttack10)
                    game:GetService("ReplicatedStorage").RigControllerEvent:FireServer("hit", bladehit, 2, "")
                end
            end
        end
    end
end

function CurrentWeapon()
    local ac = CombatFrameworkR.activeController
    local ret = ac.blades[1]
    if not ret then
        return LocalPlayer.Character:FindFirstChildOfClass("Tool").Name
    end
    pcall(function()
        while ret.Parent ~= LocalPlayer.Character do
            ret = ret.Parent
        end
    end)
    if not ret then
        return LocalPlayer.Character:FindFirstChildOfClass("Tool").Name
    end
    return ret
end

function EquipWeapon(ToolName)
    if ToolName and LocalPlayer.Backpack:FindFirstChild(ToolName) then
        local tool = LocalPlayer.Backpack:FindFirstChild(ToolName)
        wait(0.1)
        LocalPlayer.Character.Humanoid:EquipTool(tool)
    end
end

function toTarget(pos)
    if not pos or not LocalPlayer.Character or not LocalPlayer.Character.HumanoidRootPart then
        return
    end
    
    local Distance = (pos.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
    local Speed = 300
    
    if _G.Settings.Configs["Bypass TP"] and Distance > 3000 then
        LocalPlayer.Character.HumanoidRootPart.CFrame = pos
        return
    end
    
    local tween_s = TweenService
    local info = TweenInfo.new(Distance / Speed, Enum.EasingStyle.Linear)
    local tween, err = pcall(function()
        tween = tween_s:Create(LocalPlayer.Character.HumanoidRootPart, info, {CFrame = pos})
        tween:Play()
    end)
end

function StartAutoFarm()
    spawn(function()
        while _G.AutoFarmLevelReal do
            task.wait()
            local Enemies = Workspace.Enemies:GetChildren()
            local closestEnemy = nil
            local closestDistance = math.huge
            
            for _, enemy in pairs(Enemies) do
                if enemy:FindFirstChild("Humanoid") and enemy.Humanoid.Health > 0 and enemy:FindFirstChild("HumanoidRootPart") then
                    local distance = (LocalPlayer.Character.HumanoidRootPart.Position - enemy.HumanoidRootPart.Position).Magnitude
                    if distance < closestDistance then
                        closestDistance = distance
                        closestEnemy = enemy
                    end
                end
            end
            
            if closestEnemy then
                local weaponName = ""
                if SelectWeapon == "Melee" then
                    for _, v in pairs(LocalPlayer.Backpack:GetChildren()) do
                        if v.ToolTip == "Melee" then
                            weaponName = v.Name
                            break
                        end
                    end
                elseif SelectWeapon == "Sword" then
                    for _, v in pairs(LocalPlayer.Backpack:GetChildren()) do
                        if v.ToolTip == "Sword" then
                            weaponName = v.Name
                            break
                        end
                    end
                elseif SelectWeapon == "Fruit" then
                    for _, v in pairs(LocalPlayer.Backpack:GetChildren()) do
                        if v.ToolTip == "Blox Fruit" then
                            weaponName = v.Name
                            break
                        end
                    end
                end
                
                if weaponName ~= "" then
                    EquipWeapon(weaponName)
                end
                
                toTarget(closestEnemy.HumanoidRootPart.CFrame * CFrame.new(0, 5, _G.Settings.Configs["Distance Auto Farm"]))
            end
        end
    end)
end

spawn(function()
    while task.wait(0.1) do
        local ac = CombatFrameworkR.activeController
        if ac and ac.equipped then
            if _G.Settings.Configs["Fast Attack"] then
                AttackFunction()
                if _G.Settings.Configs["Fast Attack Type"][1] == "Normal" then
                    if tick() - cooldownfastattack > 0.9 then
                        wait(0.1)
                        cooldownfastattack = tick()
                    end
                elseif _G.Settings.Configs["Fast Attack Type"][1] == "Fast" then
                    if tick() - cooldownfastattack > 1.5 then
                        wait(0.01)
                        cooldownfastattack = tick()
                    end
                elseif _G.Settings.Configs["Fast Attack Type"][1] == "Slow" then
                    if tick() - cooldownfastattack > 0.3 then
                        wait(0.7)
                        cooldownfastattack = tick()
                    end
                end
            end
        end
    end
end)

spawn(function()
    while task.wait(1) do
        if _G.Settings.Configs["Auto Haki"] then
            if not LocalPlayer.Character:FindFirstChild("HasBuso") then
                ReplicatedStorage.Remotes.CommF_:InvokeServer("Buso")
            end
        end
    end
end)

spawn(function()
    while task.wait(0.5) do
        if SelectWeapon == "Melee" then
            for _, v in pairs(LocalPlayer.Backpack:GetChildren()) do
                if v.ToolTip == "Melee" then
                    if LocalPlayer.Backpack:FindFirstChild(tostring(v.Name)) then
                        _G.Settings.Configs["Select Weapon"] = {v.Name}
                        break
                    end
                end
            end
        elseif SelectWeapon == "Sword" then
            for _, v in pairs(LocalPlayer.Backpack:GetChildren()) do
                if v.ToolTip == "Sword" then
                    if LocalPlayer.Backpack:FindFirstChild(tostring(v.Name)) then
                        _G.Settings.Configs["Select Weapon"] = {v.Name}
                        break
                    end
                end
            end
        elseif SelectWeapon == "Fruit" then
            for _, v in pairs(LocalPlayer.Backpack:GetChildren()) do
                if v.ToolTip == "Blox Fruit" then
                    if LocalPlayer.Backpack:FindFirstChild(tostring(v.Name)) then
                        _G.Settings.Configs["Select Weapon"] = {v.Name}
                        break
                    end
                end
            end
        end
    end
end)

LoadSettings()
WindUI:Notification({
    Title = "BLADE X HUB",
    Description = "Script loaded successfully!",
    Duration = 5
})

print("BLADE X HUB loaded successfully!")
print("Created by: snipe")
print("Discord: https://discord.gg/D46Chf9znu")