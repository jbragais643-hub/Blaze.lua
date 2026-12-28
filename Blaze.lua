
-- BLAZE 🔥 HUB V1.0
-- FIRE EDITION
-- For your own Roblox game
-- Place in StarterPlayerScripts as a LocalScript

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "BlazeHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- COLORS
local BLACK = Color3.fromRGB(20, 12, 10)
local RED = Color3.fromRGB(190, 35, 15)
local ORANGE = Color3.fromRGB(255, 105, 15)
local YELLOW = Color3.fromRGB(255, 190, 45)
local WHITE = Color3.fromRGB(255, 245, 230)

-- MAIN PANEL
local panel = Instance.new("Frame")
panel.Name = "MainPanel"
panel.Size = UDim2.fromOffset(270, 430)
panel.Position = UDim2.new(0.5, -135, 0.5, -215)
panel.BackgroundColor3 = BLACK
panel.Visible = false
panel.Parent = gui

Instance.new("UICorner", panel).CornerRadius =
    UDim.new(0, 14)

local border = Instance.new("UIStroke")
border.Color = ORANGE
border.Thickness = 2
border.Parent = panel

-- TITLE
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 48)
title.BackgroundColor3 = RED
title.Text = "🔥 BLAZE HUB V1.0 🔥"
title.TextColor3 = WHITE
title.TextSize = 21
title.Font = Enum.Font.GothamBold
title.Parent = panel

Instance.new("UICorner", title).CornerRadius =
    UDim.new(0, 12)

-- FIRE LAUNCHER
local fire = Instance.new("TextButton")
fire.Name = "FireLauncher"
fire.Size = UDim2.fromOffset(62, 62)
fire.Position = UDim2.new(0, 20, 0.5, -31)
fire.BackgroundColor3 = RED
fire.Text = "🔥"
fire.TextSize = 36
fire.Parent = gui

Instance.new("UICorner", fire).CornerRadius =
    UDim.new(1, 0)

local fireBorder = Instance.new("UIStroke")
fireBorder.Color = YELLOW
fireBorder.Thickness = 2
fireBorder.Parent = fire

-- FEATURE LIST
local features = {
    "Infinite Jump",
    "Super Speed 100",
    "Auto Eat",
    "Auto Heal",
    "Anti-Fall",
    "Anti-Drown",
    "Noclip",
    "Kill Aura",
    "Auto Kill",
    "Teleport",
    "Last Death Teleport"
}

local states = {}

for i, name in ipairs(features) do
    states[name] = false

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -20, 0, 29)
    button.Position = UDim2.new(0, 10, 0, 58 + (i-1)*32)
    button.BackgroundColor3 = RED
    button.TextColor3 = WHITE
    button.TextSize = 13
    button.Font = Enum.Font.GothamBold
    button.Text = name .. " : OFF"
    button.Parent = panel

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 7)

    button.Activated:Connect(function()
        states[name] = not states[name]

        button.Text = name ..
            (states[name] and " : ON" or " : OFF")

        button.BackgroundColor3 =
            states[name] and ORANGE or RED
    end)
end

-- OPEN / CLOSE
fire.Activated:Connect(function()
    panel.Visible = not panel.Visible
end)

-- DRAGGABLE FIRE BUTTON
local dragging = false
local dragStart
local startPosition
local moved = false

fire.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        moved = false
        dragStart = input.Position
        startPosition = fire.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local delta = input.Position - dragStart

        if delta.Magnitude > 8 then
            moved = true

            fire.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

print("🔥 BLAZE HUB V1.0 LOADED")
