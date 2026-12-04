-- HIZ TESTI: FPS / kare suresi olcer, Traced arayuzunu ve Discord yazisini ac-kapa yaparak karsilastirir.
-- Kullanim: once Traced scriptini calistir, sonra bunu calistir.

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Stats = game:GetService("Stats")
local lp = Players.LocalPlayer
local pg = lp:WaitForChild("PlayerGui")
local hui = (gethui and gethui()) or pg
local clip = setclipboard or toclipboard or (syn and syn.write_clipboard)

local old = hui:FindFirstChild("SpeedTestGui")
if old then old:Destroy() end

local function mk(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props) do o[k] = v end
	o.Parent = parent
	return o
end

local gui = mk("ScreenGui", { Name = "SpeedTestGui", ResetOnSpawn = false, DisplayOrder = 999 }, hui)
local panel = mk("Frame", {
	Size = UDim2.fromOffset(270, 330), Position = UDim2.new(0, 12, 0.25, 0),
	BackgroundColor3 = Color3.fromRGB(20, 20, 20), BackgroundTransparency = 0.1, BorderSizePixel = 0, Active = true,
}, gui)
mk("UICorner", { CornerRadius = UDim.new(0, 10) }, panel)

local title = mk("TextLabel", {
	Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1, Text = "HIZ TESTI (surukle)",
	Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = Color3.new(1, 1, 1),
}, panel)

local live = mk("TextLabel", {
	Size = UDim2.new(1, -16, 0, 34), Position = UDim2.fromOffset(8, 30), BackgroundTransparency = 1,
	Text = "FPS: -", Font = Enum.Font.GothamBold, TextSize = 14, TextColor3 = Color3.fromRGB(120, 255, 140),
	TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
}, panel)

local function button(text, y, w, x)
	local b = mk("TextButton", {
		Size = UDim2.fromOffset(w or 254, 30), Position = UDim2.fromOffset(x or 8, y),
		BackgroundColor3 = Color3.fromRGB(45, 45, 45), BorderSizePixel = 0, AutoButtonColor = true,
		Text = text, Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = Color3.new(1, 1, 1),
	}, panel)
	mk("UICorner", { CornerRadius = UDim.new(0, 8) }, b)
	return b
end

local bTraced = button("Traced arayuz: ACIK", 68, 124, 8)
local bTag = button("Discord yazisi: ACIK", 68, 124, 138)
local bTest = button("TEST BASLAT (10 sn)", 102)
local bCopy = button("SONUCLARI KOPYALA", 136)

local results = mk("TextLabel", {
	Size = UDim2.new(1, -16, 0, 150), Position = UDim2.fromOffset(8, 172), BackgroundTransparency = 1,
	Text = "Sonuclar burada gorunur.", Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = Color3.fromRGB(220, 220, 220),
	TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, TextWrapped = true,
}, panel)

-- surukleme
do
	local dragging, startPos, startUi
	title.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging, startPos, startUi = true, i.Position, panel.Position
			i.Changed:Connect(function()
				if i.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)
	UIS.InputChanged:Connect(function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = i.Position - startPos
			panel.Position = UDim2.new(startUi.X.Scale, startUi.X.Offset + d.X, startUi.Y.Scale, startUi.Y.Offset + d.Y)
		end
	end)
end

local function getTraced() return hui:FindFirstChild("Traced") or pg:FindFirstChild("Traced") end
local function getTag() return pg:FindFirstChild("DiscordTag") end

local function stateText()
	local t, d = getTraced(), getTag()
	return ("Traced:%s Discord:%s"):format(t and (t.Enabled and "ACIK" or "KAPALI") or "yok", d and (d.Enabled and "ACIK" or "KAPALI") or "yok")
end

local function refreshButtons()
	local t, d = getTraced(), getTag()
	bTraced.Text = "Traced arayuz: " .. (t and (t.Enabled and "ACIK" or "KAPALI") or "yok")
	bTag.Text = "Discord yazisi: " .. (d and (d.Enabled and "ACIK" or "KAPALI") or "yok")
end

bTraced.MouseButton1Click:Connect(function()
	local t = getTraced()
	if t then t.Enabled = not t.Enabled end
	refreshButtons()
end)
bTag.MouseButton1Click:Connect(function()
	local d = getTag()
	if d then d.Enabled = not d.Enabled end
	refreshButtons()
end)
refreshButtons()

-- olcum
local samples, testing = {}, false
local frames, acc, lastFps = 0, 0, 0
local lines = {}

local function ping()
	local ok, v = pcall(function() return Stats.Network.ServerStatsItem["Data Ping"]:GetValue() end)
	return ok and math.floor(v) or -1
end

RunService.Heartbeat:Connect(function(dt)
	frames += 1
	acc += dt
	if testing then samples[#samples + 1] = dt end
	if acc >= 0.5 then
		lastFps = frames / acc
		live.Text = ("FPS: %d   kare: %.1f ms   ping: %d ms"):format(math.floor(lastFps + 0.5), (acc / frames) * 1000, ping())
		frames, acc = 0, 0
	end
end)

local function finishTest()
	testing = false
	local n = #samples
	if n < 5 then
		lines[#lines + 1] = "Test basarisiz (yeterli kare yok)"
	else
		local sum, maxdt = 0, 0
		for _, v in ipairs(samples) do
			sum += v
			if v > maxdt then maxdt = v end
		end
		local sorted = table.clone(samples)
		table.sort(sorted, function(a, b) return a > b end)
		local k = math.max(1, math.floor(n * 0.01))
		local worst = 0
		for i = 1, k do worst += sorted[i] end
		worst /= k
		lines[#lines + 1] = ("%s\n  ort FPS %d | en kotu %%1 FPS %d | en uzun kare %d ms"):format(
			stateText(), math.floor(n / sum + 0.5), math.floor(1 / worst + 0.5), math.floor(maxdt * 1000 + 0.5))
	end
	while #lines > 6 do table.remove(lines, 1) end
	results.Text = table.concat(lines, "\n")
	bTest.Text = "TEST BASLAT (10 sn)"
end

bTest.MouseButton1Click:Connect(function()
	if testing then return end
	samples = {}
	testing = true
	task.spawn(function()
		for s = 10, 1, -1 do
			bTest.Text = ("TEST... %d sn (kameraya dokunma)"):format(s)
			task.wait(1)
		end
		finishTest()
	end)
end)

bCopy.MouseButton1Click:Connect(function()
	local txt = table.concat(lines, "\n")
	if clip and txt ~= "" then
		pcall(clip, txt)
		bCopy.Text = "KOPYALANDI!"
		task.wait(1)
		bCopy.Text = "SONUCLARI KOPYALA"
	end
end)
