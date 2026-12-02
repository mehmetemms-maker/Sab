-- Kontrol Paneli
-- Roblox Studio: StarterPlayer > StarterPlayerScripts > LocalScript
-- Bu script kendi Roblox Studio oyununuzda kullanilmak icindir.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local speed = 16
local antiRagdoll = false
local dragging = false

local gui = Instance.new("ScreenGui")
gui.Name = "KontrolPaneli"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local panel = Instance.new("Frame")
panel.Name = "Panel"
panel.Size = UDim2.fromOffset(340, 350)
panel.Position = UDim2.new(0.5, -170, 0.5, -175)
panel.BackgroundColor3 = Color3.fromRGB(20, 20, 22)
panel.BackgroundTransparency = 0.12
panel.Parent = gui

local panelCorner = Instance.new("UICorner")
panelCorner.CornerRadius = UDim.new(0, 18)
panelCorner.Parent = panel

local panelStroke = Instance.new("UIStroke")
panelStroke.Color = Color3.fromRGB(80, 90, 110)
panelStroke.Transparency = 0.5
panelStroke.Parent = panel

local function makeLabel(text, size, position)
    local label = Instance.new("TextLabel")
    label.Size = size
    label.Position = position
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(235, 240, 250)
    label.TextSize = 16
    label.Font = Enum.Font.GothamBold
    label.Parent = panel
    return label
end

makeLabel("KONTROL PANELİ", UDim2.new(1, -20, 0, 40), UDim2.fromOffset(10, 8))

local speedLabel = makeLabel("Hız: 16", UDim2.new(1, -30, 0, 40), UDim2.fromOffset(15, 60))

local slider = Instance.new("TextButton")
slider.Name = "SpeedSlider"
slider.Size = UDim2.new(1, -40, 0, 12)
slider.Position = UDim2.fromOffset(20, 115)
slider.BackgroundColor3 = Color3.fromRGB(65, 75, 95)
slider.Text = ""
slider.AutoButtonColor = false
slider.Parent = panel

local sliderCorner = Instance.new("UICorner")
sliderCorner.CornerRadius = UDim.new(1, 0)
sliderCorner.Parent = slider

local fill = Instance.new("Frame")
fill.Name = "Fill"
fill.Size = UDim2.new(0, 0, 1, 0)
fill.BackgroundColor3 = Color3.fromRGB(108, 140, 255)
fill.BorderSizePixel = 0
fill.Parent = slider

local fillCorner = Instance.new("UICorner")
fillCorner.CornerRadius = UDim.new(1, 0)
fillCorner.Parent = fill

local function setSpeed(value)
    speed = math.clamp(math.floor(value + 0.5), 16, 50)

    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid.WalkSpeed = speed
    end

    speedLabel.Text = "Hız: " .. speed
    fill.Size = UDim2.new((speed - 16) / 34, 0, 1, 0)
end

local function updateSlider(x)
    local width = slider.AbsoluteSize.X
    if width <= 0 then return end

    local percent = math.clamp((x - slider.AbsolutePosition.X) / width, 0, 1)
    setSpeed(16 + percent * 34)
end

slider.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        updateSlider(input.Position.X)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
        local x = input.Position.X
        if input.UserInputType == Enum.UserInputType.MouseMovement then
            x = UserInputService:GetMouseLocation().X
        end
        updateSlider(x)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

local function makeButton(text, x, width, y)
    local button = Instance.new("TextButton")
    button.Size = UDim2.fromOffset(width, 38)
    button.Position = UDim2.fromOffset(x, y or 145)
    button.BackgroundColor3 = Color3.fromRGB(40, 50, 68)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Text = text
    button.TextSize = 13
    button.Font = Enum.Font.GothamBold
    button.Parent = panel

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 9)
    corner.Parent = button
    return button
end

makeButton("Normal", 20, 95).Activated:Connect(function()
    setSpeed(16)
end)

makeButton("Orta", 122, 95).Activated:Connect(function()
    setSpeed(32)
end)

makeButton("Hızlı", 224, 95).Activated:Connect(function()
    setSpeed(50)
end)

local antiButton = makeButton("Anti ragdoll: KAPALI", 20, 300, 220)
antiButton.Size = UDim2.new(1, -40, 0, 45)

local function updateAntiRagdoll()
    antiButton.Text = "Anti ragdoll: " .. (antiRagdoll and "AÇIK" or "KAPALI")
    antiButton.BackgroundColor3 = antiRagdoll
        and Color3.fromRGB(70, 105, 190)
        or Color3.fromRGB(45, 55, 75)

    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, not antiRagdoll)
        humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, not antiRagdoll)
    end
end

antiButton.Activated:Connect(function()
    antiRagdoll = not antiRagdoll
    updateAntiRagdoll()
end)

local resetButton = makeButton("Varsayılana dön", 20, 300, 280)
resetButton.Size = UDim2.new(1, -40, 0, 38)
resetButton.Activated:Connect(function()
    setSpeed(16)
    antiRagdoll = false
    updateAntiRagdoll()
end)

player.CharacterAdded:Connect(function(character)
    local humanoid = character:WaitForChild("Humanoid")
    humanoid.WalkSpeed = speed
    updateAntiRagdoll()
end)

setSpeed(16)
updateAntiRagdoll()
