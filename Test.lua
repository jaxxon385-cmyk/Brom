-- BRONX 3 | ULTIMATE CHEAT SCRIPT
-- Load in Delta Executor (PC/Mobile)
-- Features: Max Money, Teleport, Dupe Guns, Fly, Noclip, Speedrun, Aimbot, Silent Aim

-- Anti-Detection System
local function AntiKick()
    local mt = getrawmetatable(game)
    local oldNamecall = mt.__namecall
    local oldIndex = mt.__index
    
    setreadonly(mt, false)
    
    mt.__namecall = newcclosure(function(self, ...)
        local method = getnamecallmethod()
        if method == "Kick" or method == "kick" or method == "Ban" then
            return
        end
        return oldNamecall(self, ...)
    end)
    
    mt.__index = newcclosure(function(self, key)
        if key == "Kick" or key == "kick" then
            return function() end
        end
        return oldIndex(self, key)
    end)
    
    setreadonly(mt, true)
end

-- Start anti-kick
pcall(AntiKick)

-- Services
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- Script Toggle System (Spawns with script)
getgenv().BronxCheat = getgenv().BronxCheat or {}
getgenv().BronxCheat.Enabled = true

-- GUI Setup - 100000/100000 Premium
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Bronx3_Ultimate"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.DisplayOrder = 999

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 550, 0, 650)
MainFrame.Position = UDim2.new(0.5, -275, 0.5, -325)
MainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 20)
MainFrame.BackgroundTransparency = 0.02
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

-- Premium Gradient
local Gradient = Instance.new("UIGradient")
Gradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 20, 35)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(10, 10, 25)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(5, 5, 15))
})
Gradient.Parent = MainFrame

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 15)
UICorner.Parent = MainFrame

-- Glow Effect
local Glow = Instance.new("UIStroke")
Glow.Color = Color3.fromRGB(0, 200, 255)
Glow.Thickness = 2
Glow.Transparency = 0.3
Glow.Parent = MainFrame

-- Header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 55)
Header.BackgroundColor3 = Color3.fromRGB(0, 80, 120)
Header.BackgroundTransparency = 0.3
Header.Parent = MainFrame

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 15)
HeaderCorner.Parent = Header

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 1, 0)
Title.BackgroundTransparency = 1
Title.Text = "🏆 BRONX 3 | ULTIMATE"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBlack
Title.Parent = Header

-- Script Toggle Button (Spawns with script)
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 120, 0, 35)
ToggleBtn.Position = UDim2.new(1, -130, 0, 10)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
ToggleBtn.Text = "🟢 ON"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.TextScaled = true
ToggleBtn.Parent = Header

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(0, 8)
ToggleCorner.Parent = ToggleBtn

local ToggleStroke = Instance.new("UIStroke")
ToggleStroke.Color = Color3.fromRGB(255, 255, 255)
ToggleStroke.Thickness = 1
ToggleStroke.Transparency = 0.3
ToggleStroke.Parent = ToggleBtn

-- Money Display
local MoneyFrame = Instance.new("Frame")
MoneyFrame.Size = UDim2.new(1, -20, 0, 50)
MoneyFrame.Position = UDim2.new(0, 10, 0, 65)
MoneyFrame.BackgroundColor3 = Color3.fromRGB(0, 100, 50)
MoneyFrame.BackgroundTransparency = 0.2
MoneyFrame.Parent = MainFrame

local MoneyCorner = Instance.new("UICorner")
MoneyCorner.CornerRadius = UDim.new(0, 10)
MoneyCorner.Parent = MoneyFrame

local MoneyLabel = Instance.new("TextLabel")
MoneyLabel.Size = UDim2.new(1, 0, 1, 0)
MoneyLabel.BackgroundTransparency = 1
MoneyLabel.Text = "💰 $0"
MoneyLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
MoneyLabel.TextScaled = true
MoneyLabel.Font = Enum.Font.GothamBlack
MoneyLabel.Parent = MoneyFrame

-- Toggle System
local function CreateToggle(parent, name, default, yPos, icon)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -20, 0, 45)
    frame.Position = UDim2.new(0, 10, 0, yPos)
    frame.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
    frame.BackgroundTransparency = 0.1
    frame.Parent = parent
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = frame
    
    local iconLabel = Instance.new("TextLabel")
    iconLabel.Size = UDim2.new(0, 35, 0, 35)
    iconLabel.Position = UDim2.new(0, 5, 0.5, -17)
    iconLabel.BackgroundTransparency = 1
    iconLabel.Text = icon or "⚙️"
    iconLabel.TextScaled = true
    iconLabel.Font = Enum.Font.GothamBlack
    iconLabel.Parent = frame
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.7, 0, 1, 0)
    label.Position = UDim2.new(0, 45, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Font = Enum.Font.GothamBold
    label.TextScaled = true
    label.Parent = frame
    
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0, 65, 0, 30)
    button.Position = UDim2.new(0.8, 0, 0.5, -15)
    button.BackgroundColor3 = default and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(200, 0, 0)
    button.Text = default and "✓ ON" or "✗ OFF"
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Font = Enum.Font.GothamBold
    button.TextScaled = true
    button.Parent = frame
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 6)
    btnCorner.Parent = button
    
    local state = default
    button.MouseButton1Click:Connect(function()
        state = not state
        button.BackgroundColor3 = state and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(200, 0, 0)
        button.Text = state and "✓ ON" or "✗ OFF"
    end)
    
    return { GetState = function() return state end }
end

-- Create Toggles
local maxMoneyToggle = CreateToggle(MainFrame, "MAX MONEY", false, 125, "💰")
local teleportToggle = CreateToggle(MainFrame, "TELEPORT MENU", false, 180, "📍")
local dupeToggle = CreateToggle(MainFrame, "DUPE GUNS", false, 235, "🔫")
local flyToggle = CreateToggle(MainFrame, "FLY", false, 290, "🕊️")
local noclipToggle = CreateToggle(MainFrame, "NOCLIP", false, 345, "👻")
local speedToggle = CreateToggle(MainFrame, "SPEEDRUN (10x)", false, 400, "⚡")
local aimbotToggle = CreateToggle(MainFrame, "AIMBOT", false, 455, "🎯")
local silentAimToggle = CreateToggle(MainFrame, "SILENT AIM", false, 510, "💀")

-- Teleport Locations
local TeleportFrame = Instance.new("Frame")
TeleportFrame.Size = UDim2.new(1, -20, 0, 80)
TeleportFrame.Position = UDim2.new(0, 10, 0, 565)
TeleportFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
TeleportFrame.BackgroundTransparency = 0.1
TeleportFrame.Visible = false
TeleportFrame.Parent = MainFrame

local TeleportCorner = Instance.new("UICorner")
TeleportCorner.CornerRadius = UDim.new(0, 8)
TeleportCorner.Parent = TeleportFrame

-- Teleport Buttons
local Locations = {
    {Name = "Spawn", Pos = Vector3.new(0, 50, 0)},
    {Name = "Shop", Pos = Vector3.new(100, 50, 100)},
    {Name = "Arena", Pos = Vector3.new(-100, 50, -100)}
}

for i, loc in ipairs(Locations) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.3, -5, 0, 30)
    btn.Position = UDim2.new((i-1) * 0.35, 5, 0, 10)
    btn.BackgroundColor3 = Color3.fromRGB(0, 120, 200)
    btn.Text = loc.Name
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextScaled = true
    btn.Parent = TeleportFrame
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 6)
    btnCorner.Parent = btn
    
    btn.MouseButton1Click:Connect(function()
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(loc.Pos)
        end
    end)
end

-- Status
local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, -20, 0, 30)
StatusLabel.Position = UDim2.new(0, 10, 0, 610)
StatusLabel.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
StatusLabel.Text = "⚡ Status: Ready"
StatusLabel.TextColor3 = Color3.fromRGB(0, 255, 100)
StatusLabel.Font = Enum.Font.GothamBold
StatusLabel.TextScaled = true
StatusLabel.Parent = MainFrame

-- Close Button
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 35, 0, 35)
CloseBtn.Position = UDim2.new(1, -45, 0, 10)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBlack
CloseBtn.TextScaled = true
CloseBtn.Parent = MainFrame

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 8)
CloseCorner.Parent = CloseBtn

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
    getgenv().BronxCheat.Enabled = false
end)

ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- Script Toggle Function
ToggleBtn.MouseButton1Click:Connect(function()
    getgenv().BronxCheat.Enabled = not getgenv().BronxCheat.Enabled
    ToggleBtn.BackgroundColor3 = getgenv().BronxCheat.Enabled and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(200, 0, 0)
    ToggleBtn.Text = getgenv().BronxCheat.Enabled and "🟢 ON" or "🔴 OFF"
end)

-- Max Money
local function MaxMoney()
    while maxMoneyToggle.GetState() and getgenv().BronxCheat.Enabled do
        local ls = LocalPlayer:FindFirstChild("leaderstats")
        if ls then
            for _, v in ipairs(ls:GetChildren()) do
                if v:IsA("IntValue") and (v.Name:lower():find("money") or v.Name:lower():find("cash")) then
                    v.Value = 999999999
                end
            end
        end
        wait(0.5)
    end
end

-- Dupe Guns
local function DupeGuns()
    while dupeToggle.GetState() and getgenv().BronxCheat.Enabled do
        if LocalPlayer.Character then
            for _, tool in ipairs(LocalPlayer.Backpack:GetChildren()) do
                if tool:IsA("Tool") then
                    local clone = tool:Clone()
                    clone.Parent = LocalPlayer.Backpack
                end
            end
        end
        wait(2)
    end
end

-- Fly
local flying = false
local flyToggleState = false

local function Fly()
    flyToggleState = flyToggle.GetState()
    if not LocalPlayer.Character then return end
    
    local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    local hum = LocalPlayer.Character:FindFirstChild("Humanoid")
    if not hrp or not hum then return end
    
    if flyToggleState and not flying then
        flying = true
        hum.PlatformStand = true
        
        RunService.RenderStepped:Connect(function()
            if not flyToggleState or not getgenv().BronxCheat.Enabled then
                flying = false
                hum.PlatformStand = false
                return
            end
            
            local speed = 50
            local move = Vector3.new()
            
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then move = move + Camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then move = move - Camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then move = move - Camera.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then move = move + Camera.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move = move + Vector3.new(0, 1, 0) end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then move = move - Vector3.new(0, 1, 0) end
            
            hrp.Velocity = move * speed
        end)
    elseif not flyToggleState and flying then
        flying = false
        hum.PlatformStand = false
    end
end

-- Noclip
local function Noclip()
    while noclipToggle.GetState() and getgenv().BronxCheat.Enabled do
        if LocalPlayer.Character then
            for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
        end
        wait(0.1)
    end
end

-- Speedrun (10x Speed)
local function Speedrun()
    while speedToggle.GetState() and getgenv().BronxCheat.Enabled do
        if LocalPlayer.Character then
            local hum = LocalPlayer.Character:FindFirstChild("Humanoid")
            if hum then
                hum.WalkSpeed = 160
                hum.JumpPower = 100
            end
        end
        wait(0.5)
    end
end

-- Aimbot
local function GetClosestTarget()
    local closest = nil
    local shortestDist = math.huge
    
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Head") then
            local headPos = player.Character.Head.Position
            local screenPos, onScreen = Camera:WorldToScreenPoint(headPos)
            local dist = (headPos - Camera.CFrame.Position).Magnitude
            
            if onScreen and dist < 500 then
                local mousePos = UserInputService:GetMouseLocation()
                local screenDist = (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
                
                if screenDist < 300 and screenDist < shortestDist then
                    shortestDist = screenDist
                    closest = player.Character.Head
                end
            end
        end
    end
    return closest
end

-- Silent Aim
local function SilentAim()
    while silentAimToggle.GetState() and getgenv().BronxCheat.Enabled do
        local target = GetClosestTarget()
        if target then
            -- Simulate mouse position at target head
            local screenPos = Camera:WorldToScreenPoint(target.Position)
            VirtualInputManager:SendMouseButtonEvent(screenPos.X, screenPos.Y, 0, true, game, 1)
            VirtualInputManager:SendMouseButtonEvent(screenPos.X, screenPos.Y, 0, false, game, 1)
        end
        wait(0.1)
    end
end

-- Main Render Loop
RunService.RenderStepped:Connect(function()
    if not getgenv().BronxCheat.Enabled then return end
    
    -- Aimbot
    if aimbotToggle.GetState() then
        local target = GetClosestTarget()
        if target then
            Camera.CFrame = CFrame.new(Camera.CFrame.Position, target.Position)
        end
    end
    
    -- Fly check
    if flyToggle.GetState() ~= flyToggleState then
        Fly()
    end
    
    -- Teleport menu visibility
    TeleportFrame.Visible = teleportToggle.GetState()
end)

-- Feature Threads
task.spawn(function()
    while true do
        pcall(function()
            if maxMoneyToggle.GetState() then MaxMoney() end
            if dupeToggle.GetState() then DupeGuns() end
            if noclipToggle.GetState() then Noclip() end
            if speedToggle.GetState() then Speedrun() end
            if silentAimToggle.GetState() then SilentAim() end
        end)
        wait(0.1)
    end
end)

-- Notification
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "🏆 Bronx 3 Ultimate",
    Text = "Loaded! Toggle script with button in GUI.",
    Duration = 5
})
