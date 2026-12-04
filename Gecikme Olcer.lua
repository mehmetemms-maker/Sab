-- GECIKME OLCER
-- Traced scriptini calistirdiktan SONRA bunu calistir.
-- Her kod turunda olcer:
--   ilk part  -> son part   : kelimelerin gelis suresi (oyun ne kadar yavas soyledi)
--   son part  -> sonuc      : son kelimeden sonra kodun gonderilip sunucu cevabinin gelmesi (saniye)
-- Traced arayuzundeki kutuya ve durum satirina bakarak calisir, Traced'e dokunmaz.

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local lp = Players.LocalPlayer
local pg = lp:WaitForChild("PlayerGui")
local hui = (gethui and gethui()) or pg
local clip = setclipboard or toclipboard or (syn and syn.write_clipboard)

local old = hui:FindFirstChild("LatencyGui")
if old then old:Destroy() end

local function mk(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props) do o[k] = v end
	o.Parent = parent
	return o
end

local gui = mk("ScreenGui", { Name = "LatencyGui", ResetOnSpawn = false, DisplayOrder = 999 }, hui)
local panel = mk("Frame", {
	Size = UDim2.fromOffset(300, 300), Position = UDim2.new(0, 12, 0.2, 0),
	BackgroundColor3 = Color3.fromRGB(20, 20, 20), BackgroundTransparency = 0.1, BorderSizePixel = 0, Active = true,
}, gui)
mk("UICorner", { CornerRadius = UDim.new(0, 10) }, panel)
local title = mk("TextLabel", {
	Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1, Text = "GECIKME OLCER (surukle)",
	Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = Color3.new(1, 1, 1),
}, panel)
local info = mk("TextLabel", {
	Size = UDim2.new(1, -16, 0, 30), Position = UDim2.fromOffset(8, 28), BackgroundTransparency = 1,
	Text = "Bekleniyor... Traced'te LISTEN ac ve kod bekle.", Font = Enum.Font.Gotham, TextSize = 11,
	TextColor3 = Color3.fromRGB(120, 255, 140), TextWrapped = true,
	TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
}, panel)
local out = mk("TextLabel", {
	Size = UDim2.new(1, -16, 0, 190), Position = UDim2.fromOffset(8, 62), BackgroundTransparency = 1,
	Text = "", Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = Color3.fromRGB(230, 230, 230),
	TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
}, panel)
local bCopy = mk("TextButton", {
	Size = UDim2.fromOffset(284, 30), Position = UDim2.fromOffset(8, 262), BackgroundColor3 = Color3.fromRGB(45, 45, 45),
	BorderSizePixel = 0, Text = "SONUCLARI KOPYALA", Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = Color3.new(1, 1, 1),
}, panel)
mk("UICorner", { CornerRadius = UDim.new(0, 8) }, bCopy)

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

-- Traced arayuzunu bul
local traced = hui:FindFirstChild("Traced") or pg:FindFirstChild("Traced")
if not traced then
	info.Text = "Traced arayuzu bulunamadi. Once Traced scriptini calistir."
	info.TextColor3 = Color3.fromRGB(255, 120, 120)
	return
end

local box
for _, d in ipairs(traced:GetDescendants()) do
	if d:IsA("TextBox") then box = d break end
end
if not box then
	info.Text = "Traced kod kutusu bulunamadi."
	info.TextColor3 = Color3.fromRGB(255, 120, 120)
	return
end

local RESULT_WORDS = { "claimed", "sent:", "rejected", "failed to send", "already sending" }
local lines = {}
local round = nil -- { first = t, last = t, parts = n, text = "" }
local roundNo = 0

local function fmt(sec) return ("%.2f sn"):format(sec) end

local function addLine(s)
	lines[#lines + 1] = s
	while #lines > 8 do table.remove(lines, 1) end
	out.Text = table.concat(lines, "\n")
end

-- kutuya her yazilista (her part geldiginde Traced kutuyu gunceller)
box:GetPropertyChangedSignal("Text"):Connect(function()
	local txt = box.Text
	if txt == "" then return end
	local now = os.clock()
	if not round or now - round.last > 15 then
		round = { first = now, last = now, parts = 0, text = txt }
	end
	round.last = now
	round.parts += 1
	round.text = txt
	info.Text = ("Part geldi: %d  (%s)"):format(round.parts, txt:sub(1, 30))
end)

local function onStatus(text)
	local low = text:lower()
	local isResult = false
	for _, w in ipairs(RESULT_WORDS) do
		if low:find(w, 1, true) then isResult = true break end
	end
	if not isResult or not round then return end
	local now = os.clock()
	roundNo += 1
	local verdict = low:find("claimed", 1, true) and "ALINDI" or (low:find("rejected", 1, true) and "REDDEDILDI") or "GONDERILDI"
	addLine(("#%d %s | %d part | ilk->son part: %s | SON PART -> SONUC: %s"):format(
		roundNo, verdict, round.parts, fmt(round.last - round.first), fmt(now - round.last)))
	info.Text = ("Son tur: son partan sonuca %s"):format(fmt(now - round.last))
	round = nil
end

local hooked = {}
local function hookLabel(l)
	if hooked[l] or not l:IsA("TextLabel") then return end
	hooked[l] = true
	l:GetPropertyChangedSignal("Text"):Connect(function()
		if l.Text ~= "" then onStatus(l.Text) end
	end)
end
for _, d in ipairs(traced:GetDescendants()) do hookLabel(d) end
traced.DescendantAdded:Connect(hookLabel)

bCopy.MouseButton1Click:Connect(function()
	if clip and #lines > 0 then
		pcall(clip, table.concat(lines, "\n"))
		bCopy.Text = "KOPYALANDI!"
		task.wait(1)
		bCopy.Text = "SONUCLARI KOPYALA"
	end
end)
