--// Helicity Hub v1.4 🌪
--// Key: HelictyScript

local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

local Window = Rayfield:CreateWindow({
    Name = "🎮 Helicity Hub",
    LoadingTitle = "Helicity",
    LoadingSubtitle = "Storm Utility Hub",
    ConfigurationSaving = {Enabled=false},
    KeySystem = true,
    KeySettings = {
        Title = "Helicity Hub",
        Subtitle = "Enter Key",
        Note = "key: HelicityScript",
        FileName = "HelicityKey",
        SaveKey = false,
        GrabKeyFromSite = false,
        Key = {"HelicityScript"}
    }
})

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Player = Players.LocalPlayer

------------------------------------------------
-- FLAGS
------------------------------------------------
local AnchorEnabled=false
local AnchorFrozen=false
local AnchorKey=Enum.KeyCode.X
local TreesEnabled=false
local AutoTP=false
local FullBright=false
local NoFog=false

------------------------------------------------
-- UTIL
------------------------------------------------
local function Root()
    local c=Player.Character
    if c and c:FindFirstChild("HumanoidRootPart") then
        return c.HumanoidRootPart
    end
end

------------------------------------------------
-- TP TOOL
------------------------------------------------
local function GiveTP()
    local bp=Player:WaitForChild("Backpack")
    if bp:FindFirstChild("TPTool") then return end

    local t=Instance.new("Tool")
    t.Name="TPTool"
    t.RequiresHandle=false
    t.Parent=bp

    t.Activated:Connect(function()
        local m=Player:GetMouse()
        if m.Hit then
            local r=Root()
            if r then
                r.CFrame=m.Hit+Vector3.new(0,3,0)
            end
        end
    end)
end

Player.CharacterAdded:Connect(function()
    task.wait(1)
    if AutoTP then GiveTP() end
end)

------------------------------------------------
-- TREES
------------------------------------------------
task.spawn(function()
    while true do
        if TreesEnabled then
            local m=workspace:FindFirstChild("Map")
            if m and m:FindFirstChild("Trees") then
                m.Trees:Destroy()
            end
        end
        task.wait(3)
    end
end)

------------------------------------------------
-- ANCHOR
------------------------------------------------
local function Freeze()
    local r = Root()
    local vehicle = nil

    if Player.Character and Player.Character:FindFirstChild("Humanoid") then
        local seat = Player.Character.Humanoid.SeatPart
        if seat then
            vehicle = seat:FindFirstAncestorWhichIsA("Model")
        end
    end

    if vehicle and vehicle.PrimaryPart then
        pcall(function()
            vehicle.PrimaryPart.Anchored = true
            AnchorFrozen = true
        end)
        return
    end

    if r and r:IsA("BasePart") then
        pcall(function()
            r.Anchored = true
            AnchorFrozen = true
        end)
    end
end

local function Unfreeze()
    local r = Root()
    local vehicle = nil

    if Player.Character and Player.Character:FindFirstChild("Humanoid") then
        local seat = Player.Character.Humanoid.SeatPart
        if seat then
            vehicle = seat:FindFirstAncestorWhichIsA("Model")
        end
    end

    if vehicle and vehicle.PrimaryPart then
        pcall(function()
            vehicle.PrimaryPart.Anchored = false
            AnchorFrozen = false
        end)
        return
    end

    if r and r:IsA("BasePart") then
        pcall(function()
            r.Anchored = false
            AnchorFrozen = false
        end)
    end
end

Player.CharacterAdded:Connect(function()
    task.wait(1)
    Unfreeze()
end)

UIS.InputBegan:Connect(function(i, g)
    if g then return end
    if AnchorEnabled and i.KeyCode == AnchorKey then
        pcall(function()
            if AnchorFrozen then
                Unfreeze()
            else
                Freeze()
            end
        end)
    end
end)

------------------------------------------------
-- FULLBRIGHT + NOFOG
------------------------------------------------
RunService.RenderStepped:Connect(function()
    if FullBright then
        Lighting.Brightness=2
        Lighting.ClockTime=14
        Lighting.GlobalShadows=false
    end
    if NoFog then
        Lighting.FogEnd=100000
        Lighting.FogStart=0
    end
end)

------------------------------------------------
-- TABS
------------------------------------------------
local AnchorTab=Window:CreateTab("🧲 Anchor",4483362458)
local ToolsTab=Window:CreateTab("🛠 Tools",4483362458)
local PlayerTab=Window:CreateTab("🧍 Player",4483362458)
local TreesTab=Window:CreateTab("🌳 Trees",4483362458)
-- ServerTab został usunięty

------------------------------------------------
-- UI
------------------------------------------------
AnchorTab:CreateToggle({Name="Enable Anchor",CurrentValue=false,Callback=function(v)AnchorEnabled=v if not v then Unfreeze() end end})
AnchorTab:CreateKeybind({Name="Anchor Key",CurrentKeybind="X",HoldToInteract=false,Callback=function(k)AnchorKey=Enum.KeyCode[k] end})
AnchorTab:CreateParagraph({Title="Note",Content="When in a vehicle, the vehicle is also anchored."})

ToolsTab:CreateButton({Name="Give TP Tool",Callback=GiveTP})
ToolsTab:CreateToggle({Name="Auto TP Tool",CurrentValue=false,Callback=function(v)AutoTP=v if v then GiveTP() end end})

PlayerTab:CreateSlider({Name="WalkSpeed",Range={16,200},CurrentValue=16,Callback=function(v)local h=Player.Character and Player.Character:FindFirstChild("Humanoid") if h then h.WalkSpeed=v end end})
PlayerTab:CreateSlider({Name="JumpPower",Range={50,200},CurrentValue=50,Callback=function(v)local h=Player.Character and Player.Character:FindFirstChild("Humanoid") if h then h.JumpPower=v end end})
PlayerTab:CreateToggle({Name="No Fog",CurrentValue=false,Callback=function(v)NoFog=v end})
PlayerTab:CreateToggle({Name="FullBright",CurrentValue=false,Callback=function(v)FullBright=v end})
PlayerTab:CreateButton({Name="Infinite Yield",Callback=function()loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()end})

TreesTab:CreateToggle({Name="Remove All Trees",CurrentValue=false,Callback=function(v)TreesEnabled=v end})
TreesTab:CreateParagraph({Title="Note",Content="This option removes ALMOST EVERY tree from the map to reduce lag! Lag reduction is not guaranteed."})
