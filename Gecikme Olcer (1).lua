-- GECIKME OLCER
-- Traced scriptini calistirdiktan SONRA bunu calistir.
-- Her kod turunda olcer:
--   ilk part  -> son part   : kelimelerin gelis suresi (oyun ne kadar yavas soyledi)
--   son part  -> gonderim   : son kelimeden sonra kodun gonderilmesi
--   son part  -> PET        : ekranda pet (Spawned / You got) yazisinin cikmasi (saniye)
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
	Size = UDim2.fromOffset(320, 330), Position = UDim2.new(0, 12, 0.2, 0),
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
	Size = UDim2.new(1, -16, 0, 220), Position = UDim2.fromOffset(8, 62), BackgroundTransparency = 1,
	Text = "", Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = Color3.fromRGB(230, 230, 230),
	TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
}, panel)
local bCopy = mk("TextButton", {
	Size = UDim2.fromOffset(304, 30), Position = UDim2.fromOffset(8, 292), BackgroundColor3 = Color3.fromRGB(45, 45, 45),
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
local FAIL = { "base is full", "sold out", "out of stock", "already redeemed", "already used", "you have already", "invalid", "expired", "not valid", "too late", "request failed", "not enough" }
local WAIT_PET = 15 -- son partan sonra pet yazisini en fazla kac sn beklesin

local recs = {}   -- tamamlanan turlar
local round = nil -- su an gelen parcalar
local roundNo = 0
local pending = nil -- pet bekleyen tur

local function fmt(sec) return ("%.2f sn"):format(sec) end

local function render()
	local lines = {}
	for _, r in ipairs(recs) do
		local petTxt
		if r.pet then
			petTxt = ("PET GELDI: %s -> %s"):format(fmt(r.petAt - r.last), r.pet)
		elseif r.fail then
			petTxt = ("HATA YAZISI: %s -> %s"):format(fmt(r.failAt - r.last), r.fail)
		elseif r == pending then
			petTxt = "pet bekleniyor..."
		else
			petTxt = "pet yazisi gelmedi"
		end
		lines[#lines + 1] = ("#%d %d part | ilk->son: %s | son part->gonderim: %s\n    %s"):format(
			r.no, r.parts, fmt(r.last - r.first), fmt(r.sentAt - r.last), petTxt)
	end
	out.Text = table.concat(lines, "\n")
end

-- kutuya her yazilista (her part geldiginde Traced kutuyu gunceller)
box:GetPropertyChangedSignal("Text"):Connect(function()
	local txt = box.Text
	if txt == "" then return end
	local now = os.clock()
	if not round or now - round.last > 15 then
		round = { first = now, last = now, parts = 0 }
	end
	round.last = now
	round.parts += 1
	info.Text = ("Part geldi: %d  (%s)"):format(round.parts, txt:sub(1, 30))
end)

-- pet / hata yazisini oyunun arayuzunde ara (sadece bekleme suresince)
local petConns = {}
local function stopPetWatch()
	for _, c in ipairs(petConns) do pcall(function() c:Disconnect() end) end
	petConns = {}
end

local function checkPetText(t)
	local rec = pending
	if not rec or rec.pet or rec.fail then return end
	t = tostring(t or "")
	if t == "" then return end
	local clean = t:gsub("<[^>]*>", ""):gsub("%s+", " ")
	local low = clean:lower()
	local now = os.clock()
	for _, w in ipairs(FAIL) do
		if low:find(w, 1, true) then
			rec.fail, rec.failAt = clean:sub(1, 40), now
			info.Text = ("Hata yazisi geldi: %s"):format(fmt(now - rec.last))
			render()
			return
		end
	end
	if low:find("free spin", 1, true) then return end
	local name = clean:match("[Yy]ou [Gg]ot:?%s*(.-)%s*!*%s*$") or clean:match("^%s*(.-)%s+[Ss]pawned%s*!*%s*$")
	if name and name ~= "" and #name < 60 then
		rec.pet, rec.petAt = name, now
		info.Text = ("PET geldi: son partan %s sonra"):format(fmt(now - rec.last))
		render()
		stopPetWatch()
	end
end

local function startPetWatch(rec)
	stopPetWatch()
	pending = rec
	local function skip(o)
		return o:IsDescendantOf(traced) or o:IsDescendantOf(gui) or (o.Name == "DiscordTag") or o:FindFirstAncestor("TracedToast")
	end
	local function hook(o, checkNow)
		if o:IsA("TextLabel") and not skip(o) then
			if checkNow then checkPetText(o.Text) end
			petConns[#petConns + 1] = o:GetPropertyChangedSignal("Text"):Connect(function() checkPetText(o.Text) end)
		end
	end
	petConns[#petConns + 1] = pg.DescendantAdded:Connect(function(o) hook(o, true) end)
	for _, d in ipairs(pg:GetDescendants()) do hook(d, false) end
	task.delay(WAIT_PET, function()
		if pending == rec then
			pending = nil
			stopPetWatch()
			render()
		end
	end)
end

local function onStatus(text)
	local low = text:lower()
	local isResult = false
	for _, w in ipairs(RESULT_WORDS) do
		if low:find(w, 1, true) then isResult = true break end
	end
	if not isResult or not round then return end
	roundNo += 1
	local rec = { no = roundNo, first = round.first, last = round.last, parts = round.parts, sentAt = os.clock() }
	recs[#recs + 1] = rec
	while #recs > 4 do table.remove(recs, 1) end
	round = nil
	startPetWatch(rec)
	render()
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
	if clip and out.Text ~= "" then
		pcall(clip, out.Text)
		bCopy.Text = "KOPYALANDI!"
		task.wait(1)
		bCopy.Text = "SONUCLARI KOPYALA"
	end
end)
