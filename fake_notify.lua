-- FAKE NOTIFY (extracted from the uploaded script: UI + send logic only)
-- Local/client-side only: it fires the announcement remote's OnClientEvent on YOUR client.

local Players          = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService     = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

------------------------------------------------------------------ theme
local C = {
	bg = Color3.fromRGB(6, 6, 10),
	panel = Color3.fromRGB(16, 15, 21),
	panel2 = Color3.fromRGB(32, 28, 42),
	line = Color3.fromRGB(42, 35, 52),
	acc = Color3.fromRGB(235, 90, 175),
	acc2 = Color3.fromRGB(160, 50, 110),
	accHi = Color3.fromRGB(255, 130, 210),
	txt = Color3.fromRGB(240, 240, 255),
	sub = Color3.fromRGB(160, 175, 195),
	ok = Color3.fromRGB(55, 195, 105),
	err = Color3.fromRGB(205, 50, 50),
	input = Color3.fromRGB(11, 10, 15),
}
local F_MED, F_BOLD, F_BLACK = Enum.Font.GothamMedium, Enum.Font.GothamBold, Enum.Font.GothamBlack

------------------------------------------------------------------ helpers
local function new(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props or {}) do o[k] = v end
	if parent then o.Parent = parent end
	return o
end
local function corner(p, r) new("UICorner", { CornerRadius = UDim.new(0, r or 8) }, p) end
local function stroke(p, col, th, tr)
	return new("UIStroke", { Color = col or C.line, Thickness = th or 1, Transparency = tr or 0 }, p)
end
local function tween(o, t, props) TweenService:Create(o, TweenInfo.new(t, Enum.EasingStyle.Quad), props):Play() end
local function gradient(p, c1, c2, rot)
	return new("UIGradient", { Color = ColorSequence.new(c1, c2), Rotation = rot or 90 }, p)
end
local function label(text, size, col, font, align, parent)
	return new("TextLabel", {
		BackgroundTransparency = 1, Text = text, Font = font or F_MED, TextSize = size or 12,
		TextColor3 = col or C.txt, TextXAlignment = align or Enum.TextXAlignment.Left,
	}, parent)
end
local function drag(handle, target)
	local dragging, startPos, startFrame
	handle.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging, startPos, startFrame = true, i.Position, target.Position
			i.Changed:Connect(function()
				if i.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)
	UserInputService.InputChanged:Connect(function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = i.Position - startPos
			target.Position = UDim2.new(startFrame.X.Scale, startFrame.X.Offset + d.X, startFrame.Y.Scale, startFrame.Y.Offset + d.Y)
		end
	end)
end
local function button(text, parent)
	local b = new("TextButton", {
		BackgroundColor3 = C.panel2, Text = text, Font = F_BOLD, TextSize = 12,
		TextColor3 = C.txt, AutoButtonColor = false, BorderSizePixel = 0,
	}, parent)
	corner(b, 8)
	local s = stroke(b, C.line, 1, 0.2)
	b.MouseEnter:Connect(function()
		tween(b, 0.12, { BackgroundColor3 = C.panel }); tween(s, 0.12, { Color = C.acc, Transparency = 0 })
	end)
	b.MouseLeave:Connect(function()
		tween(b, 0.12, { BackgroundColor3 = C.panel2 }); tween(s, 0.12, { Color = C.line, Transparency = 0.2 })
	end)
	return b
end
local function accentButton(text, parent)
	local b = new("TextButton", {
		BackgroundColor3 = C.acc, Text = text, Font = F_BLACK, TextSize = 13,
		TextColor3 = Color3.new(1, 1, 1), AutoButtonColor = false, BorderSizePixel = 0,
	}, parent)
	corner(b, 8); gradient(b, C.acc, C.acc2, 90)
	b.MouseEnter:Connect(function() tween(b, 0.12, { BackgroundColor3 = C.accHi }) end)
	b.MouseLeave:Connect(function() tween(b, 0.12, { BackgroundColor3 = C.acc }) end)
	return b
end

------------------------------------------------------------------ remote lookup
-- The original script grabs the announcement RemoteEvent from the game's
-- NotificationController. Set FAKE_REMOTE yourself if this lookup finds nothing.
local FAKE_REMOTE = nil
local function findRemote()
	if FAKE_REMOTE then return FAKE_REMOTE end
	local ok, mod = pcall(function()
		return require(ReplicatedStorage:FindFirstChild("Controllers"):FindFirstChild("NotificationController", true))
	end)
	if ok and type(mod) == "table" and type(mod.Start) == "function" and debug and debug.getupvalues then
		for _, v in ipairs(debug.getupvalues(mod.Start)) do
			if typeof(v) == "Instance" and (v:IsA("RemoteEvent") or v:IsA("UnreliableRemoteEvent")) then
				return v
			end
		end
	end
end

------------------------------------------------------------------ UI
local parentGui = (gethui and gethui()) or Players.LocalPlayer:WaitForChild("PlayerGui")
local old = parentGui:FindFirstChild("FakeNotify")
if old then old:Destroy() end
local gui = new("ScreenGui", { Name = "FakeNotify", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 250 }, parentGui)

-- window
local win = new("Frame", {
	Name = "Test", Size = UDim2.fromOffset(300, 178), Position = UDim2.new(0.5, -150, 0.5, -89),
	BackgroundColor3 = C.bg, BorderSizePixel = 0, Active = true, ClipsDescendants = true,
}, gui)
corner(win, 14); gradient(win, Color3.fromRGB(20, 15, 21), Color3.fromRGB(6, 6, 10), 90); stroke(win, C.acc, 1.5, 0.45)

-- title bar
local bar = new("Frame", { Size = UDim2.new(1, 0, 0, 44), BackgroundColor3 = C.panel, BorderSizePixel = 0 }, win)
corner(bar, 14)
new("Frame", { Size = UDim2.new(1, 0, 0, 14), Position = UDim2.new(0, 0, 1, -14), BackgroundColor3 = C.panel, BorderSizePixel = 0 }, bar)
local icon = new("ImageLabel", {
	Size = UDim2.fromOffset(24, 24), Position = UDim2.new(0, 12, 0.5, -12), BackgroundColor3 = C.panel2,
	BorderSizePixel = 0, Image = "rbxthumb://type=Asset&id=124491981850461&w=150&h=150",
}, bar)
corner(icon, 12); stroke(icon, C.acc, 1.5, 0.2)
local title = label("FAKE NOTIFY", 14, C.txt, F_BLACK, Enum.TextXAlignment.Left, bar)
title.Size = UDim2.new(1, -80, 1, 0); title.Position = UDim2.fromOffset(44, 0)
drag(bar, win)

local closeBtn = button("X", bar)
closeBtn.Size = UDim2.fromOffset(22, 22); closeBtn.Position = UDim2.new(1, -28, 0.5, -11); closeBtn.TextSize = 12
closeBtn.MouseButton1Click:Connect(function() win.Visible = false end)

-- body
local body = new("Frame", { Size = UDim2.new(1, -24, 1, -58), Position = UDim2.fromOffset(12, 50), BackgroundTransparency = 1 }, win)
new("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, body)

-- message card
local card = new("Frame", { Size = UDim2.new(1, 0, 0, 54), BackgroundColor3 = C.panel, BorderSizePixel = 0, LayoutOrder = 1 }, body)
corner(card, 9); stroke(card, C.line, 1, 0.3)
local msgLbl = label("MESSAGE", 9, C.acc, F_BLACK, Enum.TextXAlignment.Left, card)
msgLbl.Size = UDim2.new(1, -16, 0, 12); msgLbl.Position = UDim2.fromOffset(11, 6)
local box = new("TextBox", {
	Size = UDim2.new(1, -18, 0, 26), Position = UDim2.fromOffset(9, 20), BackgroundColor3 = C.input,
	Text = "", PlaceholderText = "type a fake announcement...", PlaceholderColor3 = C.sub,
	Font = F_BLACK, TextSize = 12, TextColor3 = C.txt, ClearTextOnFocus = false,
	BorderSizePixel = 0, TextXAlignment = Enum.TextXAlignment.Left,
}, card)
corner(box, 7)
local boxStroke = stroke(box, C.line, 1.2, 0.25)
new("UIPadding", { PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 9) }, box)
box.Focused:Connect(function() tween(boxStroke, 0.12, { Color = C.acc, Transparency = 0 }) end)
box.FocusLost:Connect(function() tween(boxStroke, 0.12, { Color = C.line, Transparency = 0.25 }) end)

-- buttons row
local row = new("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, LayoutOrder = 2 }, body)
local testCode = button("TEST CODE", row)
testCode.Size = UDim2.new(0.4, -4, 1, 0)
local send = accentButton("SEND", row)
send.Size = UDim2.new(0.6, -4, 1, 0); send.Position = UDim2.new(0.4, 4, 0, 0)

-- status line
local status = label("", 10, C.sub, F_MED, Enum.TextXAlignment.Left, body)
status.Size = UDim2.new(1, -4, 0, 14); status.LayoutOrder = 3

------------------------------------------------------------------ logic
local function fire(text)
	text = (text or ""):gsub("^%s+", ""):gsub("%s+$", "")
	if text == "" then
		status.Text, status.TextColor3 = "nothing to send", C.err
		return
	end
	local remote = findRemote()
	if not (remote and typeof(firesignal) == "function") then
		status.Text, status.TextColor3 = "remote/firesignal not found", C.err
		return
	end
	-- same arguments the original uses: (message, nil, nil, "Top", 2678001507)
	local ok = pcall(firesignal, remote.OnClientEvent, text, nil, nil, "Top", 2678001507)
	status.Text = ok and ("fired: " .. text) or "firesignal failed"
	status.TextColor3 = ok and C.ok or C.err
end

send.MouseButton1Click:Connect(function()
	fire(box.Text); box.Text = ""; box:CaptureFocus()
end)
box.FocusLost:Connect(function(enter)
	if enter then fire(box.Text); box.Text = ""; box:CaptureFocus() end
end)
testCode.MouseButton1Click:Connect(function()
	fire("TESTCODE" .. tostring(math.random(1000, 9999)))
end)
