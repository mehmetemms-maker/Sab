-- TEK SCRIPT (normal Script) -> ServerScriptService
-- Sunucuda: ayar kaydı. İstemci kısmını her oyuncuya kendini kopyalayıp
-- oyuncunun PlayerGui'sine koyarak çalıştırır. Başka bir şey eklemene gerek yok.
local RunService = game:GetService("RunService")

if RunService:IsServer() then
	-- ===== SUNUCU KISMI =====
	local Players = game:GetService("Players")
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local DataStoreService = game:GetService("DataStoreService")
	
	-- AYARLAR
	local MIN_SPEED, MAX_SPEED, DEFAULT_SPEED = 10, 50, 16
	
	local store = DataStoreService:GetDataStore("PlayerSettings_v1")
	
	local saveRemote = Instance.new("RemoteEvent")
	saveRemote.Name = "SaveSettings"
	saveRemote.Parent = ReplicatedStorage
	
	local settings = {}
	local dirty = {}
	
	local function clampSpeed(n)
		return math.clamp(math.floor(n + 0.5), MIN_SPEED, MAX_SPEED)
	end
	
	local function publish(player)
		local s = settings[player]
		if not s then return end
		player:SetAttribute("Speed", s.Speed)
		player:SetAttribute("AntiRagdoll", s.AntiRagdoll)
	end
	
	local function save(player)
		local s = settings[player]
		if not s then return end
		local ok, err = pcall(function()
			store:SetAsync(tostring(player.UserId), s)
		end)
		if ok then
			dirty[player] = nil
		else
			warn("Kaydedilemedi:", err)
		end
	end
	
	local function giveClient(player)
		local copy = script:Clone()
		copy.Name = "SpeedPanelClient"
		copy.RunContext = Enum.RunContext.Client
		copy.Parent = player:WaitForChild("PlayerGui")
	end

	local function onPlayerAdded(player)
		task.spawn(giveClient, player)
		local data
		local ok, err = pcall(function()
			data = store:GetAsync(tostring(player.UserId))
		end)
		if not ok then warn("Yüklenemedi:", err) end
	
		data = type(data) == "table" and data or {}
		settings[player] = {
			Speed = clampSpeed(tonumber(data.Speed) or DEFAULT_SPEED),
			AntiRagdoll = data.AntiRagdoll ~= false,
		}
		publish(player)
		player:SetAttribute("SettingsLoaded", true)
	end
	
	saveRemote.OnServerEvent:Connect(function(player, speed, antiRagdoll)
		local s = settings[player]
		if not s then return end
		if type(speed) == "number" and speed == speed then
			s.Speed = clampSpeed(speed)
		end
		if type(antiRagdoll) == "boolean" then
			s.AntiRagdoll = antiRagdoll
		end
		dirty[player] = true
		publish(player)
	end)
	
	Players.PlayerAdded:Connect(onPlayerAdded)
	for _, p in ipairs(Players:GetPlayers()) do
		task.spawn(onPlayerAdded, p)
	end
	
	-- Değişenleri 30 sn'de bir kaydet
	task.spawn(function()
		while true do
			task.wait(30)
			for player in pairs(dirty) do
				save(player)
			end
		end
	end)
	
	
	Players.PlayerRemoving:Connect(function(player)
		save(player)
		settings[player] = nil
		dirty[player] = nil
	end)
	
	game:BindToClose(function()
		for _, player in ipairs(Players:GetPlayers()) do
			save(player)
		end
	end)
	
	return
end

-- ===== İSTEMCİ KISMI =====
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer

-- Resmi Creator Hub'a Decal olarak yükle, ID'yi buraya yaz
local BG_ID = "rbxassetid://BURAYA_ID"

local MIN_SPEED, MAX_SPEED = 10, 50

local saveRemote = ReplicatedStorage:WaitForChild("SaveSettings")

local speed = 16
local antiRagdoll = true
local humanoid, rootPart

local BAD_STATES = {
	[Enum.HumanoidStateType.Ragdoll] = true,
	[Enum.HumanoidStateType.FallingDown] = true,
	[Enum.HumanoidStateType.PlatformStanding] = true,
}

local function save()
	saveRemote:FireServer(speed, antiRagdoll)
end

-- Köşeleri yuvarlat
local function round(obj, radius)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, radius)
	c.Parent = obj
end

-- Arayüz
local gui = Instance.new("ScreenGui")
gui.Name = "SpeedGui"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local panel = Instance.new("ImageLabel")
panel.Size = UDim2.new(0, 220, 0, 125)
panel.Position = UDim2.new(0, 10, 0.5, -62)
panel.Image = BG_ID
panel.ScaleType = Enum.ScaleType.Crop
panel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
panel.BorderSizePixel = 0
panel.Active = true
panel.Draggable = true
panel.Parent = gui
round(panel, 16)

-- "Hız" yazısı: basınca yazma kutusu açılır
local speedLabel = Instance.new("TextButton")
speedLabel.Size = UDim2.new(0.8, 0, 0, 40)
speedLabel.Position = UDim2.new(0.1, 0, 0, 12)
speedLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
speedLabel.BackgroundTransparency = 0.4
speedLabel.BorderSizePixel = 0
speedLabel.TextColor3 = Color3.new(1, 1, 1)
speedLabel.TextScaled = true
speedLabel.Font = Enum.Font.GothamBold
speedLabel.Parent = panel
round(speedLabel, 10)

local box = Instance.new("TextBox")
box.Size = speedLabel.Size
box.Position = speedLabel.Position
box.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
box.BackgroundTransparency = 0.2
box.BorderSizePixel = 0
box.TextColor3 = Color3.new(1, 1, 1)
box.PlaceholderColor3 = Color3.fromRGB(180, 180, 180)
box.PlaceholderText = MIN_SPEED .. " - " .. MAX_SPEED
box.Text = ""
box.TextScaled = true
box.Font = Enum.Font.Gotham
box.ClearTextOnFocus = true
box.Visible = false
box.Parent = panel
round(box, 10)

local toggle = Instance.new("TextButton")
toggle.Size = UDim2.new(0.8, 0, 0, 40)
toggle.Position = UDim2.new(0.1, 0, 0, 68)
toggle.BorderSizePixel = 0
toggle.TextColor3 = Color3.new(1, 1, 1)
toggle.TextScaled = true
toggle.Font = Enum.Font.GothamBold
toggle.Parent = panel
round(toggle, 10)

local function refreshUI()
	speedLabel.Text = "Hız: " .. speed
	if antiRagdoll then
		toggle.Text = "Anti-Ragdoll: AÇIK"
		toggle.BackgroundColor3 = Color3.fromRGB(40, 140, 60)
	else
		toggle.Text = "Anti-Ragdoll: KAPALI"
		toggle.BackgroundColor3 = Color3.fromRGB(150, 40, 40)
	end
end

local function applySpeed()
	if humanoid then
		humanoid.WalkSpeed = speed
	end
end

local function applyAntiRagdoll()
	if not humanoid then return end
	for state in pairs(BAD_STATES) do
		humanoid:SetStateEnabled(state, not antiRagdoll)
	end
	if antiRagdoll and humanoid.PlatformStand then
		humanoid.PlatformStand = false
	end
end

speedLabel.MouseButton1Click:Connect(function()
	speedLabel.Visible = false
	box.Visible = true
	box:CaptureFocus()
end)

box.FocusLost:Connect(function()
	local n = tonumber(box.Text)
	if n then
		speed = math.clamp(math.floor(n + 0.5), MIN_SPEED, MAX_SPEED)
		applySpeed()
		save()
	end
	box.Text = ""
	box.Visible = false
	speedLabel.Visible = true
	refreshUI()
end)

toggle.MouseButton1Click:Connect(function()
	antiRagdoll = not antiRagdoll
	refreshUI()
	applyAntiRagdoll()
	save()
end)

refreshUI()

-- Kayıtlı ayarları yükle (arayüz zaten ekranda)
task.spawn(function()
	local waited = 0
	while not player:GetAttribute("SettingsLoaded") and waited < 15 do
		waited += task.wait(0.2)
	end
	if player:GetAttribute("SettingsLoaded") then
		speed = math.clamp(tonumber(player:GetAttribute("Speed")) or 16, MIN_SPEED, MAX_SPEED)
		antiRagdoll = player:GetAttribute("AntiRagdoll") ~= false
		refreshUI()
		applySpeed()
		applyAntiRagdoll()
	end
end)

local function setup(character)
	humanoid = character:WaitForChild("Humanoid")
	rootPart = character:WaitForChild("HumanoidRootPart")

	humanoid.StateChanged:Connect(function(_, new)
		if antiRagdoll and BAD_STATES[new] then
			humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
			humanoid.PlatformStand = false
			rootPart.AssemblyAngularVelocity = Vector3.zero
		end
	end)

	humanoid:GetPropertyChangedSignal("PlatformStand"):Connect(function()
		if antiRagdoll and humanoid.PlatformStand then
			humanoid.PlatformStand = false
		end
	end)

	character.DescendantAdded:Connect(function(d)
		if antiRagdoll and d:IsA("BallSocketConstraint") then
			task.defer(function()
				d:Destroy()
				humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
			end)
		end
	end)

	applyAntiRagdoll()
	applySpeed()
end

if player.Character then setup(player.Character) end
player.CharacterAdded:Connect(setup)
