local sliced85, sliced86, localPlayer, sliced87, net, sliced88, sliced89, keyboardEnabled, flag18
local slicedfn29, sliced91, tbl18, flag20, autoRedeem, autoType
local slicedn33, listenKey, g, tbl19, sliced93, sliced94
local flag22, autoListen, sliced96, slicedfn30, slicedfn31, slicedfn32, slicedfn33, slicedfn34, slicedfn35
local slicedfn36, slicedfn37, slicedfn38, slicedfn39, slicedfn40, slicedfn41, tbl21, gothamMedium, gothamBold
local gothamBlack, slicedfn42, slicedfn43, slicedfn44, slicedfn45, slicedfn46, slicedfn47, slicedfn48, slicedfn49, ScreenGui
local Main, Frame, sliced99, slicedfn50, TextBox, sliced100
local clear, redeem, slicedfn51, listen, Frame2, Frame3, TextButton
local sliced108
do
local visible, Settings, words
do
local Frame6
do do
local sliced109
do do
local getupvalues_, getconnections_, setupvalue_
do do
local writeClipboard
do do
local slicedfn53 = cloneref or function(arg)
return arg
end
local sliced110 = slicedfn53(game:GetService("Players"))
sliced85 = slicedfn53(game:GetService("ReplicatedStorage"))
sliced86 = slicedfn53(game:GetService("UserInputService"))
sliced109 = slicedfn53(game:GetService("TweenService"))
localPlayer = sliced110.LocalPlayer
sliced87 = localPlayer:WaitForChild("PlayerGui")
net = sliced85:WaitForChild("Packages"):WaitForChild("Net")
sliced88 = slicedfn53(game:GetService("RunService"))
end do
sliced89 = localPlayer
getupvalues_ = debug and debug.getupvalues or getupvalues
do
local sliced110 = getconnections
if sliced110 then
getconnections_ = sliced110
else
getconnections_ = debug and debug.getconnections
end end
end
setupvalue_ = debug and debug.setupvalue or setupvalue
do
local sliced110 = setclipboard or toclipboard
if sliced110 then
writeClipboard = sliced110
else
writeClipboard = syn and syn.write_clipboard
end end
end do
keyboardEnabled = sliced86.KeyboardEnabled
flag18 = sliced86.TouchEnabled and not keyboardEnabled
slicedfn29 = function()
if not flag18 then
return 1
end
local currentCamera = workspace.CurrentCamera
currentCamera = currentCamera and currentCamera.ViewportSize.Y or 600
return math.clamp(currentCamera * 0.88 / 340, 0.5, 1.3)
end
sliced91 = slicedfn29()
do
local tbl23 = {}
if readfile and isfile then
local ok, result = pcall(function()
if isfile("redeemer_settings.txt") then
return readfile("redeemer_settings.txt")
end end)
if ok and type(result) == "string" then
for match in result:gmatch("[^\n]+") do
local match2, sliced110 = match:match("^(%w+)=(.*)$")
if match2 then
tbl23[match2] = sliced110
end end
end end
_G.__RdmCfgBool = function(arg, arg2)
local sliced110 = tbl23[arg]
if sliced110 == "1" then
return true
end
if sliced110 == "0" then
return false
end
return arg2
end
_G.__RdmCfgStr = function(arg, arg2)
local sliced110 = tbl23[arg]
local sliced111 = "string"
return type(sliced110) == sliced111 and sliced110 ~= "" and sliced110 or arg2
end
_G.__RdmCfgSet = function(arg, arg2)
tbl23[arg] = type(arg2) == "boolean" and (arg2 and "1" or "0") or tostring(arg2)
if not writefile then
return
end
local tbl24 = {}
for k, sliced110 in pairs(tbl23) do
tbl24[#tbl24 + 1] = k .. "=" .. tostring(sliced110)
end
table.sort(tbl24)
pcall(writefile, "redeemer_settings.txt", table.concat(tbl24, "\n"))
end end
end do
tbl18 = { listenKey = Enum.KeyCode.F, }
tbl18.uiSize = math.clamp((tonumber(_G.__RdmCfgStr("uiSize", "100")) or 100) / 100, 0.5, 1)
tbl18.uiLock = _G.__RdmCfgBool("uiLock", false)
tbl18.conns = {}
flag20 = false
autoRedeem = true
autoType = true
slicedn33 = math.clamp(tonumber(_G.__RdmCfgStr("words", "1")) or 1, 1, 4)
listenKey = tbl18.listenKey
g = Enum.KeyCode.G
tbl19 = {}
sliced93 = nil
sliced94 = nil
flag22 = false
autoListen = _G.__RdmCfgBool("autoListen", true)
sliced96 = true
slicedfn30 = nil
slicedfn31 = nil
slicedfn32 = nil
slicedfn33 = function(arg)
if type(arg) ~= "string" then
return tostring(arg)
end
return (arg:gsub("<[^>]->", ""))
end
slicedfn34 = function(arg)
return (arg or ""):gsub("^%s+", ""):gsub("%s+$", "")
end
slicedfn35 = function(arg)
if not writeClipboard then
return false
end
return (pcall(writeClipboard, arg))
end
slicedfn36 = function(arg)
local tbl23 = {}
for match in arg:gmatch("[%w_]+") do
tbl23[#tbl23 + 1] = match
end
return tbl23
end
slicedfn37 = function(arg)
local sliced110 = nil
for match in arg:gmatch("[%w_]+") do
if #match >= 4 and match:match("%a") and (match:match("%u") or match:match("%d")) then
sliced110 = match
end end
if sliced110 then
return sliced110
end
for match in arg:gmatch("[%w_]+") do
if #match >= 4 then
return match
end end
end do
local tbl23 = {
leads = { "use", "using", "redeem", "type", "enter", "claim", "with", "grab", "got", "here is", "heres", "here's", "there is", "theres", "there's", },
articles = { "", "the%s+", "a%s+", "an%s+", "this%s+", "your%s+", "new%s+", },
patterns = { "code%s+is", "codes?%s+are", "code%s+for", "code%s+to%s+use", "code%s*[:%-]", "new%s+code", "free%s+code", "secret%s+code", "working%s+code", "another%s+code", },
}
for _, lead in ipairs(tbl23.leads) do
local str8 = lead:gsub("%s+", "%%s+")
for _, article in ipairs(tbl23.articles) do
tbl23.patterns[#tbl23.patterns + 1] = str8 .. "%s+" .. article .. "code"
end end
tbl23.names = { "sammy" }
local function slicedfn53(arg)
for match, match2 in arg:gmatch("()([%w_]+)") do
if #match2 >= 4 and match2:match("%a") and (match2:match("%u") or match2:match("%d")) then
return arg:sub(match)
end end
end
slicedfn38 = function(arg)
local str8 = arg:lower()
local sliced110 = nil
local sliced111 = nil
local function slicedfn54(arg2, arg3, arg4)
local slicedn35 = 1
while true do
local ok, result, result2 = pcall(string.find, str8, arg2, slicedn35, arg3)
if not (not ok or not result) then
if not sliced110 or result2 > sliced110 then
sliced110 = result2
sliced111 = arg4
end
slicedn35 = result2 + 1
continue
end
break
end end
for _, pattern in ipairs(tbl23.patterns) do
slicedfn54(pattern, false, false)
end
if str8:find("code") then
for _, name in ipairs(tbl23.names) do
local sliced112 = true
slicedfn54(name:lower(), sliced112, true)
end end
if not sliced110 then
return nil
end
local str9 = arg:sub(sliced110 + 1)
local sliced112 = slicedfn53(str9)
if sliced111 then
return sliced112
end
return sliced112 or ""
end end
end end
do
local function slicedfn53(arg)
if not getupvalues_ then
return {}
end
local ok, result = pcall(getupvalues_, arg)
local tbl23 = {}
if ok and result then
for _, sliced110 in pairs(result) do
if typeof(sliced110) == "Instance" and (sliced110:IsA("RemoteEvent") or sliced110:IsA("RemoteFunction") or sliced110:IsA("UnreliableRemoteEvent")) and sliced110.Parent == net then
table.insert(tbl23, sliced110)
end end
end
return tbl23
end
slicedfn39 = function()
local ok, result = pcall(function()
return require(sliced85.Controllers:FindFirstChild("NotificationController", true))
end)
if ok then
local sliced110 = "table"
ok = type(result) == sliced110
end
if ok then
local sliced110 = "function"
ok = type(result.Start) == sliced110
end
if ok then
return slicedfn53(result.Start)[1]
end end
end end
do
local slicedfn53, slicedfn54
do
slicedfn53 = function()
local cached = tbl18.box
if cached and cached.Parent then
return cached
end
local codes = sliced87:FindFirstChild("Codes")
if not codes then
return nil
end
local sliced110 = (codes:FindFirstChild("Codes") or codes):FindFirstChild("Main")
sliced110 = sliced110 and sliced110:FindFirstChild("TextBox")
if sliced110 and sliced110:IsA("TextBox") then
tbl18.box = sliced110
return sliced110
end
for _, descendant in ipairs(codes:GetDescendants()) do
if descendant:IsA("TextBox") then
tbl18.box = descendant
return descendant
end end
end do
local function slicedfn55()
local codes = sliced87:FindFirstChild("Codes")
if not codes then
return nil
end
local codes2 = codes:FindFirstChild("Codes") or codes
local confirm = (codes2:FindFirstChild("Main") or codes2):FindFirstChild("Confirm")
if confirm and (confirm:IsA("ImageButton") or confirm:IsA("TextButton")) then
return confirm
end
local sliced110 = nil
for _, descendant in ipairs(codes:GetDescendants()) do
if descendant:IsA("ImageButton") or descendant:IsA("TextButton") then
local str8 = descendant.Name:lower()
if str8:find("confirm") or str8:find("submit") or str8:find("redeem") or str8:find("enter") then
return descendant
end
sliced110 = sliced110 or descendant
end end
return sliced110
end
local slicedfn56 = nil
slicedfn56 = function(arg, arg2)
if not (arg and setupvalue_ and getupvalues_) then
return
end
arg2 = arg2 or 1
local ok, result = pcall(getupvalues_, arg)
if ok and type(result) == "table" then
for k, sliced110 in pairs(result) do
local sliced111 = "boolean"
if type(sliced110) == sliced111 then
pcall(setupvalue_, arg, k, false)
else
local sliced112 = "function"
if type(sliced110) == sliced112 and arg2 > 0 then
slicedfn56(sliced110, arg2 - 1)
end end
end end
end
local function slicedfn57(arg, ...)
if not getconnections_ then
return false
end
local ok, result = pcall(getconnections_, arg)
local flag23 = not ok
if not flag23 then
local sliced110 = "table"
flag23 = type(result) ~= sliced110
end
if flag23 or #result == 0 then
return false
end
local sliced110 = table.pack(...)
local sliced111, sliced112, sliced113 = ipairs(result)
local flag24 = false
for _, sliced114 in sliced111, sliced112, sliced113 do
if sliced114.Enabled ~= false then
local function_ = nil
pcall(function()
function_ = sliced114.Function
end)
-- (kick fix) debounce bypass kapatildi
local ok2
if function_ then
ok2 = pcall(task.spawn, function_, table.unpack(sliced110, 1, sliced110.n))
else
ok2 = pcall(function()
sliced114:Fire(table.unpack(sliced110, 1, sliced110.n))
end) end
flag24 = flag24 or ok2
end end
return flag24
end
slicedfn40 = function(text)
if type(text) ~= "string" or text == "" then
return
end
local sliced110 = slicedfn53()
if not sliced110 then
return
end
pcall(function()
if sliced110.Text ~= text then
sliced110.Text = text
end end)
end
slicedfn54 = function(text)
if not getconnections_ then
return false, "no getconnections"
end
local sliced110 = slicedfn53()
if not sliced110 then
return false, "code box not found"
end
pcall(function()
sliced110.Text = text
sliced110.Active = true
sliced110.Selectable = true
end)
local sliced111 = slicedfn55()
local flag23 = false
if sliced111 then
local flag24 = slicedfn57(sliced111.MouseButton1Click)
flag24 = flag24 or false
flag23 = slicedfn57(sliced111.Activated) or flag24
end
if not flag23 then
flag23 = slicedfn57(sliced110.FocusLost, true) or flag23
end
return flag23, flag23 and "submitted" or "no submit control"
end end
end do
local function slicedfn55(text)
local sliced110 = slicedfn53()
if not sliced110 then
return false, "code box not found"
end
if not pcall(function()
sliced110.Text = text
sliced110:CaptureFocus()
end) then
return false, "focus failed"
end
task.wait(0.1)
local ok = pcall(function()
sliced110:ReleaseFocus(true)
end)
return ok, ok and "submitted" or "release failed"
end
slicedfn41 = function(arg)
local sliced110, sliced111 = slicedfn54(arg)
if sliced110 then
return true, sliced111
end
if getconnections_ then
return false, sliced111
end
return slicedfn55(arg)
end end
end end
end
local sliced110
do do
tbl21 = {
bg = Color3.fromRGB(14, 14, 14),
panel = Color3.fromRGB(22, 22, 22),
panel2 = Color3.fromRGB(32, 32, 32),
line = Color3.fromRGB(52, 52, 52),
acc = Color3.fromRGB(235, 235, 235),
acc2 = Color3.fromRGB(150, 150, 150),
accHi = Color3.fromRGB(255, 255, 255),
txt = Color3.fromRGB(240, 240, 240),
sub = Color3.fromRGB(150, 150, 150),
ok = Color3.fromRGB(52, 211, 153),
err = Color3.fromRGB(248, 90, 100),
warn = Color3.fromRGB(251, 191, 36),
input = Color3.fromRGB(10, 10, 10),
dark = Color3.fromRGB(6, 6, 6),
}
gothamMedium = Enum.Font.GothamMedium
gothamBold = Enum.Font.GothamBold
gothamBlack = Enum.Font.GothamBlack
slicedfn42 = function(arg, arg2, parent)
local instance = Instance.new(arg)
local sliced111 = pairs
local tbl23 = arg2 or {}
for k, sliced112 in sliced111(tbl23) do
instance[k] = sliced112
end
if parent then
instance.Parent = parent
end
return instance
end
slicedfn43 = function(arg, arg2)
slicedfn42("UICorner", { CornerRadius = UDim.new(0, arg2 or 8) }, arg)
end
slicedfn44 = function(arg, arg2, arg3, arg4)
return slicedfn42("UIStroke", { Color = arg2 or tbl21.line, Thickness = arg3 or 1, Transparency = arg4 or 0 }, arg)
end
slicedfn45 = function(arg, arg2, arg3, arg4)
sliced109:Create(arg, TweenInfo.new(arg2, arg4 or Enum.EasingStyle.Quad), arg3):Play()
end do
local function slicedfn53(arg, arg2, arg3, arg4)
return slicedfn42("UIGradient", { Color = ColorSequence.new(arg2, arg3), Rotation = arg4 or 90 }, arg)
end
slicedfn46 = function(arg, arg2, arg3, arg4, arg5, arg6)
return slicedfn42("TextLabel", { BackgroundTransparency = 1, Text = arg, Font = arg4 or gothamMedium, TextSize = arg2 or 12, TextColor3 = arg3 or tbl21.txt, TextXAlignment = arg5 or Enum.TextXAlignment.Left, }, arg6)
end
local function slicedfn54(arg, arg2)
local flag23 = nil
local sliced111 = nil
local sliced112 = nil
arg.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
local position = input.Position
local position2 = arg2.Position
flag23 = true
sliced111 = position
sliced112 = position2
input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then
flag23 = false
end end)
end end)
tbl18.conns[#tbl18.conns + 1] = sliced86.InputChanged:Connect(function(input)
if flag23 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
local slicedn35 = input.Position - sliced111
arg2.Position = UDim2.new(sliced112.X.Scale, sliced112.X.Offset + slicedn35.X, sliced112.Y.Scale, sliced112.Y.Offset + slicedn35.Y)
end end)
end
slicedfn47 = function(arg, arg2, arg3, arg4)
local sliced111 = slicedfn42("Frame", { Name = arg, Size = UDim2.fromOffset(arg2, arg3), BackgroundColor3 = tbl21.bg, BorderSizePixel = 0, Active = true, ClipsDescendants = true, })
slicedfn43(sliced111, 14)
slicedfn53(sliced111, Color3.fromRGB(16, 19, 32), Color3.fromRGB(8, 9, 14), 90)
slicedfn44(sliced111, tbl21.acc, 1.5, 0.45)
if flag18 then
slicedfn42("UIScale", { Name = "WinScale", Scale = sliced91 }, sliced111)
end
local Frame7 = slicedfn42("Frame", { Name = "Header", Size = UDim2.new(1, 0, 0, 44), BackgroundColor3 = tbl21.panel, BorderSizePixel = 0 }, sliced111)
slicedfn43(Frame7, 14)
slicedfn42("Frame", { Size = UDim2.new(1, 0, 0, 14), Position = UDim2.new(0, 0, 1, -14), BackgroundColor3 = tbl21.panel, BorderSizePixel = 0, }, Frame7)
local ImageLabel = slicedfn42("ImageLabel", { Size = UDim2.fromOffset(24, 24), Position = UDim2.new(0, 12, 0.5, -12), BackgroundColor3 = tbl21.acc, BorderSizePixel = 0, Image = "", }, Frame7)
slicedfn43(ImageLabel, 12)
slicedfn44(ImageLabel, tbl21.acc, 1.5, 0.2)
local sliced112 = slicedfn46(arg4, 14, tbl21.txt, gothamBlack, Enum.TextXAlignment.Left, Frame7)
sliced112.Size = UDim2.new(1, -80, 1, 0)
sliced112.Position = UDim2.fromOffset(44, 0)
slicedfn54(Frame7, sliced111)
return sliced111, Frame7, ImageLabel, sliced112
end
slicedfn48 = function(arg, arg2)
local TextButton2 = slicedfn42("TextButton", { BackgroundColor3 = tbl21.panel2, Text = arg, Font = gothamBold, TextSize = 12, TextColor3 = tbl21.txt, AutoButtonColor = false, BorderSizePixel = 0, }, arg2)
slicedfn43(TextButton2, 8)
local sliced111 = slicedfn44(TextButton2, tbl21.line, 1, 0.2)
TextButton2.MouseEnter:Connect(function()
slicedfn45(TextButton2, 0.12, { BackgroundColor3 = tbl21.panel })
slicedfn45(sliced111, 0.12, { Color = tbl21.acc, Transparency = 0 })
end)
TextButton2.MouseLeave:Connect(function()
slicedfn45(TextButton2, 0.12, { BackgroundColor3 = tbl21.panel2 })
slicedfn45(sliced111, 0.12, { Color = tbl21.line, Transparency = 0.2 })
end)
return TextButton2
end
slicedfn49 = function(arg, arg2)
local TextButton2 = slicedfn42("TextButton", { BackgroundColor3 = tbl21.acc, Text = arg, Font = gothamBlack, TextSize = 13, TextColor3 = Color3.fromRGB(255, 255, 255), AutoButtonColor = false, BorderSizePixel = 0, }, arg2)
slicedfn43(TextButton2, 8)
slicedfn53(TextButton2, tbl21.acc, tbl21.acc2, 90)
TextButton2.MouseEnter:Connect(function()
slicedfn45(TextButton2, 0.12, { BackgroundColor3 = tbl21.accHi })
end)
TextButton2.MouseLeave:Connect(function()
slicedfn45(TextButton2, 0.12, { BackgroundColor3 = tbl21.acc })
end)
return TextButton2
end end
end do
local hui = gethui and gethui() or sliced87
local traced = hui:FindFirstChild("Traced")
if traced then
traced:Destroy()
end
ScreenGui = slicedfn42("ScreenGui", { Name = "Traced", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 250, }, hui)
end do
local sliced111, sliced112
Main, sliced110, sliced111, sliced112 = slicedfn47("Main", 320, 330, "TRACED")
Main.Position = UDim2.new(1, -344, 0.5, -165)
if flag18 then
Main.Position = UDim2.new(1, -math.floor(320 * sliced91) - 8, 0.5, -math.floor(330 * sliced91 / 2))
end
Main.Parent = ScreenGui
sliced112.Size = UDim2.new(1, -262, 1, 0)
end end
do
Frame = slicedfn42("Frame", { Size = UDim2.fromOffset(8, 8), Position = UDim2.new(1, -212, 0.5, -4), BackgroundColor3 = tbl21.sub, BorderSizePixel = 0, Visible = false, }, sliced110)
slicedfn43(Frame, 4)
Settings = slicedfn48("Settings", sliced110)
Settings.Size = UDim2.fromOffset(38, 22)
Settings.Position = UDim2.new(1, -71, 0.5, -11)
Settings.TextSize = 8
do
local sliced111 = slicedfn48("", sliced110)
sliced111.Size = UDim2.fromOffset(22, 22)
sliced111.Position = UDim2.new(1, -28, 0.5, -11)
slicedfn43(slicedfn42("Frame", { Size = UDim2.fromOffset(10, 2), Position = UDim2.new(0.5, -5, 0.5, -1), BackgroundColor3 = tbl21.txt, BorderSizePixel = 0, }, sliced111), 1)
local sliced112 = slicedfn42("Frame", { Size = UDim2.fromOffset(2, 10), Position = UDim2.new(0.5, -1, 0.5, -5), BackgroundColor3 = tbl21.txt, BorderSizePixel = 0, Visible = false, }, sliced111)
slicedfn43(sliced112, 1)
visible = false
sliced111.MouseButton1Click:Connect(function()
visible = not visible
sliced112.Visible = visible
slicedfn45(Main, 0.25, { Size = UDim2.fromOffset(320, 330) })
end) end
end end
Frame6 = slicedfn42("Frame", { Name = "OldContent", Size = UDim2.new(1, -20, 1, -54), Position = UDim2.fromOffset(10, 48), BackgroundTransparency = 1, }, Main)
slicedfn42("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder, }, Frame6)
do
local Frame7 = slicedfn42("Frame", { Size = UDim2.new(1, 0, 0, 32), BackgroundColor3 = tbl21.panel, BorderSizePixel = 0, LayoutOrder = 1, }, Frame6)
slicedfn43(Frame7, 9)
slicedfn44(Frame7, tbl21.line, 1, 0.3)
local Frame8 = slicedfn42("Frame", { Size = UDim2.fromOffset(8, 8), Position = UDim2.new(0, 12, 0.5, -4), BackgroundColor3 = tbl21.sub, BorderSizePixel = 0, }, Frame7)
slicedfn43(Frame8, 4)
sliced99 = slicedfn46("starting...", 12, tbl21.txt, gothamBold, Enum.TextXAlignment.Left, Frame7)
sliced99.Size = UDim2.new(1, -32, 1, 0)
sliced99.Position = UDim2.fromOffset(28, 0)
sliced99.TextTruncate = Enum.TextTruncate.AtEnd
slicedfn50 = function(text, arg)
sliced99.Text = text
local ok = arg == "ok" and tbl21.ok or arg == "err" and tbl21.err or arg == "busy" and tbl21.acc or arg == "wait" and tbl21.warn or tbl21.txt
sliced99.TextColor3 = ok
Frame8.BackgroundColor3 = ok
end end
end do
do do
do
local sliced109 = slicedfn42("Frame", { Size = UDim2.new(1, 0, 0, 50), BackgroundColor3 = tbl21.panel, BorderSizePixel = 0, LayoutOrder = 2, }, Frame6)
slicedfn43(sliced109, 9)
slicedfn44(sliced109, tbl21.line, 1, 0.3)
local sliced110 = slicedfn46("CODE", 9, tbl21.acc, gothamBlack, Enum.TextXAlignment.Left, sliced109)
sliced110.Size = UDim2.new(1, -16, 0, 11)
sliced110.Position = UDim2.fromOffset(11, 5)
TextBox = slicedfn42("TextBox", { Size = UDim2.new(1, -18, 0, 26), Position = UDim2.fromOffset(9, 18), BackgroundColor3 = tbl21.input, Text = "", PlaceholderText = "type or snipe a code...", PlaceholderColor3 = tbl21.sub, Font = gothamBlack, TextSize = 14, TextColor3 = tbl21.txt, ClearTextOnFocus = false, BorderSizePixel = 0, TextXAlignment = Enum.TextXAlignment.Left, }, sliced109)
end do
slicedfn43(TextBox, 7)
do
local sliced109 = slicedfn44(TextBox, tbl21.line, 1.2, 0.25)
slicedfn42("UIPadding", { PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 9), }, TextBox)
TextBox.Focused:Connect(function()
slicedfn45(sliced109, 0.12, { Color = tbl21.acc, Transparency = 0 })
end)
TextBox.FocusLost:Connect(function()
slicedfn45(sliced109, 0.12, { Color = tbl21.line, Transparency = 0.25 })
end) end
end do
local sliced109 = slicedfn42("Frame", { Size = UDim2.new(1, 0, 0, 33), BackgroundTransparency = 1, LayoutOrder = 3, }, Frame6)
slicedfn42("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, }, sliced109)
sliced100 = slicedfn48("COPY", sliced109)
sliced100.Size = UDim2.new(0.33333333333333331, -4, 1, 0)
sliced100.LayoutOrder = 1
clear = slicedfn48("CLEAR", sliced109)
clear.Size = UDim2.new(0.33333333333333331, -4, 1, 0)
clear.LayoutOrder = 2
redeem = slicedfn49("REDEEM", sliced109)
end end
do
local slicedfn53
do
redeem.Size = UDim2.new(0.33333333333333331, -4, 1, 0)
redeem.LayoutOrder = 3
redeem.TextColor3 = Color3.fromRGB(0, 0, 0)
slicedfn51 = function(arg, arg2, arg3, arg4, arg5)
local Frame7 = slicedfn42("Frame", { Size = UDim2.new(1, 0, 0, 31), BackgroundColor3 = tbl21.panel, BorderSizePixel = 0, LayoutOrder = arg2, }, arg)
slicedfn43(Frame7, 8)
slicedfn44(Frame7, tbl21.line, 1, 0.3)
local sliced109 = slicedfn46(arg3, 11, tbl21.sub, gothamBold, Enum.TextXAlignment.Left, Frame7)
sliced109.Size = UDim2.new(1, -56, 1, 0)
sliced109.Position = UDim2.fromOffset(12, 0)
sliced109.TextTruncate = Enum.TextTruncate.AtEnd
local Frame8 = slicedfn42("Frame", { Size = UDim2.fromOffset(36, 18), Position = UDim2.new(1, -44, 0.5, -9), BackgroundColor3 = tbl21.line, BorderSizePixel = 0, }, Frame7)
slicedfn43(Frame8, 9)
local Frame9 = slicedfn42("Frame", { Size = UDim2.fromOffset(14, 14), Position = UDim2.new(0, 2, 0.5, -7), BackgroundColor3 = tbl21.txt, BorderSizePixel = 0, }, Frame8)
slicedfn43(Frame9, 7)
local sliced110 = slicedfn42("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "" }, Frame7)
local flag23 = arg4
local function slicedfn54()
slicedfn45(Frame8, 0.16, { BackgroundColor3 = flag23 and tbl21.acc or tbl21.line })
slicedfn45(Frame9, 0.16, { Position = UDim2.new(0, flag23 and 20 or 2, 0.5, -7) }, Enum.EasingStyle.Back)
slicedfn45(sliced109, 0.16, { TextColor3 = flag23 and tbl21.txt or tbl21.sub })
end
slicedfn54()
sliced110.MouseButton1Click:Connect(function()
flag23 = not flag23
slicedfn54()
if arg5 then
arg5(flag23)
end end)
return Frame7
end
slicedfn53 = function(arg, arg2, arg3, arg4)
return slicedfn51(Frame6, arg, arg2, arg3, arg4)
end do
local Frame7 = slicedfn42("Frame", { Size = UDim2.new(1, 0, 0, 31), BackgroundColor3 = tbl21.panel, BorderSizePixel = 0, LayoutOrder = 4, }, Frame6)
slicedfn43(Frame7, 8)
slicedfn44(Frame7, tbl21.line, 1, 0.3)
listen = slicedfn46("LISTEN", 11, tbl21.sub, gothamBold, Enum.TextXAlignment.Left, Frame7)
listen.Size = UDim2.new(1, -56, 1, 0)
listen.Position = UDim2.fromOffset(12, 0)
Frame2 = slicedfn42("Frame", { Size = UDim2.fromOffset(36, 18), Position = UDim2.new(1, -44, 0.5, -9), BackgroundColor3 = tbl21.line, BorderSizePixel = 0, }, Frame7)
slicedfn43(Frame2, 9)
Frame3 = slicedfn42("Frame", { Size = UDim2.fromOffset(14, 14), Position = UDim2.new(0, 2, 0.5, -7), BackgroundColor3 = tbl21.txt, BorderSizePixel = 0, }, Frame2)
slicedfn43(Frame3, 7)
TextButton = slicedfn42("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", }, Frame7)
end end
slicedfn53(7, "AUTO REDEEM", autoRedeem, function(arg)
autoRedeem = arg
_G.__RdmCfgSet("autoRedeem", arg)
end)
slicedfn53(8, "AUTO TYPE", autoType, function(arg)
autoType = arg
_G.__RdmCfgSet("autoType", arg)
end)
end do
local function slicedfn53(arg, arg2, arg3, arg4, arg5)
local Frame7 = slicedfn42("Frame", { Size = UDim2.new(1, 0, 0, 31), BackgroundColor3 = tbl21.panel, BorderSizePixel = 0, LayoutOrder = arg, }, Frame6)
slicedfn43(Frame7, 8)
slicedfn44(Frame7, tbl21.line, 1, 0.3)
local sliced109 = slicedfn46(arg2, 11, tbl21.sub, gothamBold, Enum.TextXAlignment.Left, Frame7)
sliced109.Size = UDim2.fromOffset(56, 31)
sliced109.Position = UDim2.fromOffset(11, 0)
local sliced110 = slicedfn42("Frame", { Size = UDim2.fromOffset(168, 23), Position = UDim2.new(1, -177, 0.5, -11.5), BackgroundColor3 = tbl21.input, BorderSizePixel = 0, }, Frame7)
slicedfn43(sliced110, 7)
local tbl23 = {}
local function slicedfn54(arg6)
for k, sliced111 in pairs(tbl23) do
local flag23 = k == arg6
slicedfn45(sliced111, 0.12, { BackgroundColor3 = flag23 and tbl21.acc or tbl21.input })
sliced111.TextColor3 = flag23 and Color3.fromRGB(255, 255, 255) or tbl21.sub
end
if arg5 then
arg5(arg6)
end end
for i, sliced111 in ipairs(arg3) do
local flag23 = type(sliced111) == "table" and sliced111[1] or sliced111
local flag24 = type(sliced111) == "table" and sliced111[2] or sliced111
local TextButton2 = slicedfn42("TextButton", { Size = UDim2.new(1 / #arg3, -2, 1, -2), Position = UDim2.new((i - 1) / #arg3, 1, 0, 1), BackgroundColor3 = tbl21.input, Text = flag24, Font = gothamBold, TextSize = flag24:find("\n") and 8 or 10, TextColor3 = tbl21.sub, AutoButtonColor = false, BorderSizePixel = 0, }, sliced110)
slicedfn43(TextButton2, 6)
tbl23[flag23] = TextButton2
TextButton2.MouseButton1Click:Connect(function()
slicedfn54(flag23)
end) end
slicedfn54(arg4)
return Frame7, slicedfn54
end
words = slicedfn53(11, "WORDS", { "1", "2", "3", "4" }, tostring(slicedn33), function(arg)
slicedn33 = tonumber(arg) or 1
_G.__RdmCfgSet("words", slicedn33)
tbl19 = {}
if flag20 then
slicedfn50(("listening... 0/%d"):format(slicedn33), "wait")
end end)
end
end do
do do
end end
end end
end do
local Settings2
do do
end do
local sliced109
Settings2, sliced109 = slicedfn47("Settings", 300, flag18 and 316 or 280, "SETTINGS")
Settings2.Visible = false
Settings2.Parent = ScreenGui
local sliced110 = slicedfn48("X", sliced109)
sliced110.Size = UDim2.fromOffset(22, 22)
sliced110.Position = UDim2.new(1, -28, 0.5, -11)
sliced110.TextSize = 12
sliced110.MouseButton1Click:Connect(function()
Settings2.Visible = false
end) end
end
local Frame6
do
Frame6 = slicedfn42("Frame", { Size = UDim2.new(1, -20, 1, -60), Position = UDim2.fromOffset(10, 50), BackgroundTransparency = 1, BorderSizePixel = 0, }, Settings2)
slicedfn42("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder, }, Frame6)
slicedfn51(Frame6, 1, "AUTO LISTEN", autoListen, function(arg)
autoListen = arg
_G.__RdmCfgSet("autoListen", arg)
end)
end
do
local Frame7
do
Frame7 = slicedfn42("Frame", { Size = UDim2.new(1, 0, 0, 31), BackgroundColor3 = tbl21.panel, BorderSizePixel = 0, LayoutOrder = 6, }, Frame6)
slicedfn43(Frame7, 8)
slicedfn44(Frame7, tbl21.line, 1, 0.3)
do
local autoBuy = slicedfn46("AUTO BUY", 11, tbl21.sub, gothamBold, Enum.TextXAlignment.Left, Frame7)
autoBuy.Size = UDim2.new(1, -70, 1, 0)
autoBuy.Position = UDim2.fromOffset(12, 0)
end end
local open = slicedfn48("OPEN", Frame7)
open.Size = UDim2.fromOffset(52, 22)
open.Position = UDim2.new(1, -60, 0.5, -11)
open.TextSize = 10
open.MouseButton1Click:Connect(function()
Settings2.Visible = false
if slicedfn31 then
slicedfn31()
end end)
end do
local function slicedfn54()
if flag18 then
Settings2.Position = UDim2.new(0.5, -math.floor(Settings2.AbsoluteSize.X / 2), 0.5, -math.floor(Settings2.AbsoluteSize.Y / 2))
else
local position = Main.Position
Settings2.Position = UDim2.new(position.X.Scale, position.X.Offset - Settings2.AbsoluteSize.X - 10, position.Y.Scale, position.Y.Offset)
end
Settings2.Visible = true
end
sliced108 = slicedfn54
Settings.MouseButton1Click:Connect(function()
if not Settings2.Visible then
slicedfn54()
return
end
Settings2.Visible = false
end) end
end
end
local slicedfn52, slicedfn53, tbl22
slicedfn53 = function() end
local slicedfn54
do do
local anchorOn = false
local function applyAnchor()
local character = sliced89.Character
local root = character and character:FindFirstChild("HumanoidRootPart")
if root then
pcall(function()
root.Anchored = anchorOn
if anchorOn then
root.AssemblyLinearVelocity = Vector3.zero
root.AssemblyAngularVelocity = Vector3.zero
end end)
end end
_G.__TX_anchor = function(on)
anchorOn = on and true or false
applyAnchor()
end
sliced89.CharacterAdded:Connect(function()
task.wait(1)
if anchorOn then
applyAnchor()
end end)
end do
do
local active = false
local conn = nil
local prompts = {}
local function setAutoBuy(on)
active = on and true or false
if conn then
pcall(function()
conn:Disconnect()
end)
conn = nil
end
if active then
prompts = {}
for _, d in ipairs(workspace:GetDescendants()) do
if d:IsA("ProximityPrompt") then
prompts[d] = true
end end
local added = workspace.DescendantAdded:Connect(function(d)
if active and d:IsA("ProximityPrompt") then
prompts[d] = true
end end)
local stepped = sliced88.Stepped:Connect(function()
for prompt in pairs(prompts) do
if prompt.Parent then
prompt.HoldDuration = 0
prompt:InputHoldBegin()
prompt:InputHoldEnd()
else
prompts[prompt] = nil
end end
end)
conn = {
Disconnect = function()
added:Disconnect()
stepped:Disconnect()
end,
}
end
end
_G.__TX_autoBuy = setAutoBuy
slicedfn32 = function()
setAutoBuy(false)
end
end
end do
local str8, slicedn35
do
str8 = ""
slicedn35 = 0
do
local function slicedfn55(descendant)
task.defer(function()
if not descendant.Parent then
return
end
local descendants = descendant:IsA("TextLabel") and { descendant } or descendant:GetDescendants()
for _, descendant2 in ipairs(descendants) do
if descendant2:IsA("TextLabel") and descendant2.Text ~= "" then
local str9 = slicedfn33(descendant2.Text):lower()
local now2 = os.clock()
str8 = str9
slicedn35 = now2
return
end end
end) end
local function slicedfn56(arg)
if not arg then
return
end
arg.DescendantAdded:Connect(slicedfn55)
for _, descendant in ipairs(arg:GetDescendants()) do
if descendant:IsA("TextLabel") then
descendant:GetPropertyChangedSignal("Text"):Connect(function()
if descendant.Text ~= "" then
local str9 = slicedfn33(descendant.Text):lower()
local now2 = os.clock()
str8 = str9
slicedn35 = now2
end end)
end end
end
slicedfn56(sliced87:FindFirstChild("Notification"))
slicedfn56(sliced87:FindFirstChild("Notifications"))
slicedfn56(sliced87:FindFirstChild("Announcement"))
end end
do
local tbl23 = { "base is full", "sold out", "out of stock", "already redeemed", "already used", "code redeemed", "you have already", }
slicedfn54 = function(arg)
if slicedn35 <= (arg or 0) then
return nil
end
if os.clock() - slicedn35 > 3 then
return nil
end
for _, sliced109 in ipairs(tbl23) do
if str8:find(sliced109, 1, true) then
return sliced109
end end
end end
end end
local slicedfn55, slicedfn56, slicedfn57, slicedfn58, slicedfn59, slicedfn60, slicedfn61, slicedfn62, slicedfn63, slicedfn64
do do
slicedfn55 = function(arg, arg2)
local sliced109 = slicedfn34(arg)
if sliced109 == "" then
slicedfn50("nothing to redeem", "err")
return false, false
end
local now = os.clock()
if tbl18.lastCode == sliced109 and (tbl18.busy or now - (tbl18.lastAt or -100) < 3) then
if not arg2 then
slicedfn50("already sending - wait a moment", "wait")
end
return false, false
end
-- (kick fix) hiz siniri: 1 saniyede en fazla MAX_PER_SEC gonderim
do
local MAX_PER_SEC = 3
local q = tbl18.sendLog or {}
tbl18.sendLog = q
local n = os.clock()
while #q > 0 and n - q[1] > 1 do
table.remove(q, 1)
end
if #q >= MAX_PER_SEC then
local w = 1 - (n - q[1])
if w > 0 then
task.wait(w)
end
n = os.clock()
while #q > 0 and n - q[1] > 1 do
table.remove(q, 1)
end
end
q[#q + 1] = os.clock()
end
tbl18.busy = true
tbl18.lastCode = sliced109
tbl18.lastAt = now
arg2 = arg2 and arg2 .. " " or ""
local okc, sliced110, sliced111 = pcall(slicedfn41, sliced109)
tbl18.busy = false
local tms = tbl18.t0 and (" (" .. math.floor((os.clock() - tbl18.t0) * 1000) .. " ms)") or ""
if not okc then
sliced110, sliced111 = false, nil
end
local flag23 = sliced110 and type(sliced111) == "table"
if flag23 and (sliced111.success or sliced111.Success) and true then
tbl18.lastAt = os.clock() + 27
slicedfn50(("Code claimed: %s%s"):format(sliced109, tms), "ok")
elseif flag23 then
slicedfn50(("%srejected: %s"):format(arg2, sliced109), "err")
elseif sliced110 then
slicedfn50(("%ssent: %s%s"):format(arg2, sliced109, tms), "busy")
else
slicedfn50(("%sfailed to send: %s"):format(arg2, sliced109), "err")
end
return sliced110, flag23
end
slicedfn52 = function(text)
TextBox.Text = text
slicedfn55(text)
end do
redeem.MouseButton1Click:Connect(function()
redeem.Text = "..."
slicedfn55(TextBox.Text)
redeem.Text = "REDEEM"
end)
TextBox.FocusLost:Connect(function(enterPressed)
if enterPressed then
slicedfn55(TextBox.Text)
end end)
sliced100.MouseButton1Click:Connect(function()
local copied = slicedfn34(TextBox.Text)
if copied == "" then
slicedfn50("nothing to copy", "err")
return
end
local sliced109 = slicedfn35(copied)
slicedfn50(sliced109 and "copied: " .. copied or "copy failed", sliced109 and "ok" or "err")
end)
clear.MouseButton1Click:Connect(function()
TextBox.Text = ""
sliced93 = nil
tbl19 = {}
slicedfn50(flag20 and "listening... (cleared)" or "cleared", flag20 and "wait" or "idle")
end)
slicedfn57 = function(text)
sliced93 = text
TextBox.Text = text
end
slicedfn59 = function()
if not keyboardEnabled then
return "idle - tap LISTEN to start"
end
return listenKey and "idle - press " .. listenKey.Name .. " to listen" or "idle - no listen key bound"
end
slicedfn60 = function(arg, quiet)
flag20 = arg
slicedfn45(Frame2, 0.16, { BackgroundColor3 = arg and tbl21.acc or tbl21.line })
slicedfn45(Frame3, 0.16, { Position = UDim2.new(0, arg and 20 or 2, 0.5, -7) }, Enum.EasingStyle.Back)
slicedfn45(listen, 0.16, { TextColor3 = arg and tbl21.txt or tbl21.sub })
if arg then
tbl19 = {}
slicedfn50(("listening... 0/%d"):format(slicedn33), "wait")
else
if not quiet then
slicedfn50(slicedfn59(), "idle")
end
end end
end end
do
slicedfn61 = function(arg)
tbl18.cool = os.clock() + 0.4
if autoType then
slicedfn57(arg)
end
if autoRedeem then
slicedfn55(arg, "[FULL]")
else
slicedfn50("captured: " .. arg .. " (auto-redeem off)", "ok")
end end
slicedfn63 = function()
if flag20 then
slicedfn60(false)
else
slicedfn60(true)
end end
end
TextButton.MouseButton1Click:Connect(slicedfn63)
TextBox:GetPropertyChangedSignal("Text"):Connect(function()
if flag20 and TextBox.Text ~= sliced93 then
tbl19 = {}
end end)
tbl18.positions = { Top = true, Bottom = true, Center = true, Middle = true, Left = true, Right = true, TopRight = true, TopLeft = true, BottomRight = true, BottomLeft = true, }
do
local function slicedfn65(arg)
return slicedfn33(tostring(arg or "")):lower():gsub("[^%w]", "")
end
local tbl23 = {
phrases = {
"code is",
"use code",
"font color",
"fontcolour",
"fontcolor",
"font colour",
"sammy has activated bubblegum machine",
"sammy activated 2x luck",
"sammy activated 6x luck",
"sammy activated 8x luck",
"sammy activated 10x luck",
"sammy activated 12x luck",
"sammy activated 15x luck",
"sammy activated 20x luck",
"sammy activated 25x luck",
"sammy activated 30x luck",
"sammy activated 35x luck",
"sammy activated",
"coins shop",
"brainrot trader",
"robux shop",
"robuxshop",
"spin wheel",
"spinwheel",
"trade plaza",
"tradeplaza",
"event has started",
"eventhasstarted",
"allowfriends",
"setcreatorid",
"to buy this",
"tobuythis",
"your base is already locked",
"your base is full",
"request failed",
"you locked your base for",
"you got a free spin",
"broke into your base",
"someone is stealing",
"trade has been completed",
"tradehasbeencompleted",
"event has been activated",
"has been activated",
"has activated",
"base is already locked",
"you locked your base",
"you have locked your base",
"locked your base",
"brainrot express has arrived",
"brainrot express has arrv",
"brainrot express leaving in",
},
prefixes = { "sammy:", "spydersammy:" },
compact = {},
}
local tbl24 = {}
for _, phrase in ipairs(tbl23.phrases) do
local sliced109 = slicedfn65(phrase)
if sliced109 ~= "" and not tbl24[sliced109] then
tbl24[sliced109] = true
tbl23.compact[#tbl23.compact + 1] = { phrase = phrase, compact = sliced109 }
end end
slicedfn64 = function(arg)
if not sliced96 or not flag20 then
return false
end
local str8 = slicedfn33(tostring(arg or "")):lower()
local str9 = str8:gsub("%s+", "")
for _, prefixe in ipairs(tbl23.prefixes) do
if str9:find(prefixe, 1, true) then
return true, prefixe
end end
local sliced109 = slicedfn65(str8)
for _, sliced110 in ipairs(tbl23.compact) do
if sliced109:find(sliced110.compact, 1, true) then
return true, sliced110.phrase
end end
return false
end end
end do
do
local function slicedfn65(...)
local sliced109 = table.pack(...)
if sliced109.n == 0 or typeof(sliced109[1]) ~= "string" then
return false
end
if sliced96 then
return sliced109[4] == "Top"
end
for i = 2, sliced109.n do
local sliced110 = sliced109[i]
if typeof(sliced110) == "string" and (sliced110:find("Sounds%.") or sliced110:find("rbxassetid") or tbl18.positions[sliced110]) then
return true
end end
return false
end
slicedfn30 = function(...)
local sliced109 = table.pack(...)
if not slicedfn65(...) then
return
end
local sliced110 = slicedfn33(tostring(sliced109[1] or ""))
if sliced110 ~= "" then
if slicedfn64(sliced110) then
return
end
local nowm = os.clock()
if tbl18.lastMsg == sliced110 and nowm - (tbl18.lastMsgAt or -100) < 0.5 then
return
end
tbl18.lastMsg = sliced110
tbl18.lastMsgAt = nowm
local sliced111 = slicedfn37(sliced110)
local sliced112
if autoListen and not flag20 and os.clock() >= (tbl18.cool or 0) then
sliced112 = slicedfn38(sliced110)
if sliced112 then
slicedfn60(true)
if sliced112 == "" then
slicedfn50("trigger heard - waiting for the code...", "busy")
slicedfn53(sliced110, sliced111)
return
end else
sliced112 = sliced110
end else
sliced112 = sliced110
end
if flag20 then
for _, sliced113 in ipairs(slicedfn36(sliced112)) do
tbl19[#tbl19 + 1] = sliced113
end
local sliced113 = slicedn33
local tbl23 = {}
for i = 1, math.min(#tbl19, sliced113) do
tbl23[i] = tbl19[i]
end
local str8 = table.concat(tbl23)
if sliced113 <= #tbl19 then
tbl19 = {}
flag20 = false
slicedfn61(str8)
slicedfn60(false, true)
sliced111 = str8
else
slicedfn57(str8)
slicedfn40(str8)
slicedfn50(("listening... %d/%d"):format(#tbl19, sliced113), "wait")
end
end
slicedfn53(sliced110, sliced111)
return
end end
end end
if getgenv and getgenv().StopTraced then
pcall(getgenv().StopTraced)
end do
local tbl23 = {}
local sliced109 = nil
local slicedn35 = 0
local function slicedfn65(...)
if typeof((...)) ~= "string" then
return
end
if sliced96 and select(4, ...) ~= "Top" then
return
end
tbl18.t0 = os.clock()
local sliced110 = table.pack(...)
local str8 = tostring(...)
local now2 = os.clock()
if str8 == sliced109 and now2 - slicedn35 < 0.25 then
return
end
sliced109 = str8
slicedn35 = now2
pcall(slicedfn30, table.unpack(sliced110, 1, sliced110.n))
end
sliced94 = slicedfn39()
if sliced94 then
Frame.BackgroundColor3 = tbl21.ok
tbl23[#tbl23 + 1] = sliced94.OnClientEvent:Connect(slicedfn65)
else do
local slicedn36 = 0
for _, child in ipairs(net:GetChildren()) do
if child:IsA("RemoteEvent") or child:IsA("UnreliableRemoteEvent") then
slicedn36 += 1
tbl23[#tbl23 + 1] = child.OnClientEvent:Connect(slicedfn65)
if not (slicedn36 >= 400) then
continue
end else
continue
end
break
end
tbl23[#tbl23 + 1] = net.ChildAdded:Connect(function(child)
if child:IsA("RemoteEvent") or child:IsA("UnreliableRemoteEvent") then
tbl23[#tbl23 + 1] = child.OnClientEvent:Connect(slicedfn65)
end end)
flag22 = slicedn36 > 0
end
local warn_ = flag22 and tbl21.warn or tbl21.err
Frame.BackgroundColor3 = warn_
end
if flag18 then
local currentCamera = workspace.CurrentCamera
local function refit()
sliced91 = slicedfn29()
local eff = sliced91 * (tbl18.uiSize or 1)
for _, descendant in ipairs(ScreenGui:GetDescendants()) do
if descendant:IsA("UIScale") and descendant.Name == "WinScale" then
descendant.Scale = eff
end end
local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(0, 0)
local ap, asz = Main.AbsolutePosition, Main.AbsoluteSize
local offscreen = vp.X > 0 and (ap.X + asz.X < 40 or ap.Y + asz.Y < 40 or ap.X > vp.X - 40 or ap.Y > vp.Y - 40)
if not tbl18.placed or offscreen then
tbl18.placed = true
Main.Position = UDim2.new(1, -math.floor(320 * eff) - 8, 0.5, -math.floor(330 * eff / 2))
end
end
if currentCamera then
tbl18.conns[#tbl18.conns + 1] = currentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(refit)
end
tbl18.refit = refit
refit()
end
tbl18.conns[#tbl18.conns + 1] = sliced86.InputBegan:Connect(function(input, gameProcessed)
local userInputType = input.UserInputType
if not (userInputType == Enum.UserInputType.Keyboard or userInputType == Enum.UserInputType.Gamepad1) then
return
end
if gameProcessed then
return
end
if listenKey and input.KeyCode == listenKey then
slicedfn63()
end
if g and input.KeyCode == g then
slicedfn55(TextBox.Text)
end end)
if getgenv then
getgenv().TracedAnnounce = function(...)
slicedfn30(...)
end
getgenv().TracedStatus = function()
return sliced99.Text
end
getgenv().StopTraced = function()
flag20 = false
if slicedfn32 then
pcall(slicedfn32)
end
for _, sliced110 in ipairs(tbl23) do
pcall(function()
sliced110:Disconnect()
end) end
tbl23 = {}
for _, c in ipairs(tbl18.conns) do
pcall(function()
c:Disconnect()
end) end
tbl18.conns = {}
if ScreenGui then
ScreenGui:Destroy()
end end
end end
;(function()
local BG_IMAGE = ""
local BG_B64 = [==[/9j/4AAQSkZJRgABAQAAAQABAAD/2wBDAAYEBAUEBAYFBQUGBgYHCQ4JCQgICRINDQoOFRIWFhUSFBQXGiEcFxgfGRQUHScdHyIjJSUlFhwpLCgkKyEkJST/2wBDAQYGBgkICREJCREkGBQYJCQkJCQkJCQkJCQkJCQkJCQkJCQkJCQkJCQkJCQkJCQkJCQkJCQkJCQkJCQkJCQkJCT/wAARCAKUAoADASIAAhEBAxEB/8QAHAAAAQUBAQEAAAAAAAAAAAAABAECAwUGAAcI/8QAPxAAAgEDAwMCBAQFAwQBAwUBAQIDAAQREiExBUFRE2EGInGBFDJCkSNSobHBFdHhJDNi8IIHcvEWQ1OSsjT/xAAYAQEBAQEBAAAAAAAAAAAAAAAAAQIDBP/EACARAQEBAQEBAQACAwEAAAAAAAABEQISITEDQRMyUWH/2gAMAwEAAhEDEQA/AMEg2qQDahEn96mSYGoJwu1KBikVgRT9NBy1IKYARTxQSAA0ukGmKakBortFdopwp2KCEpTCMUUVFNMYNAKRTCKJMftTDHQDmuxUxiJ7U0xkURERTCDU+ik057VRDiuqXR7V2j2oGZpQafoPik0nxQcDinA03BpQM0C6jShjXAUumgUMTTsmmgEU7B8UDhTxTADUiiinKcVKGzTFSnhDUoUKDThHSqhqVUNFiMRinCOpQvtTglRUYjp6x1IEp6pQRiMVIsYqRUp4SoI1jFPCCpAvtTglAwIPFRzWwdTgDNFBcCkxQUksGCQRihniFX9xbCVcjmq2WEq2CK1KlisaPHFNKYo9os1G0XtVQHilAqYxe1IYzREeK4x5pxUiuB9qojMe9JoqbIpcCgGK4rsUQUBqNkxUDQBTgBTSMUoNApAqMgU522xUJc0CsBTc1xJNNzQLmlFNzXA0EygEU8IpFQgkVIG2qVpzoKhbAp0kxFQPJkZoqOZ8cUDJIc1PO3y5oNzvRkx2J70kTFHzSH61E0unirg1vSup+jagLM8citlTnbHg0MvU5La6Dq2HRtY32rN/i5OM7VLDcFyNRyfJrN5X09IkvVuYV1PGZWUMyoeKqbpSd6y/4+SEqVkZSvBB4rSdF6pD1ZfQlIW6wSABs4Hce/tWcxrdAybE0n4lgukbVY3vT3jJIAI9qq2jKtuD+1UNkkbIOanhmLrvUQTPanpG2raiYz4kYd6kWdh3qDNJmuuOWrGK6PmjI7sbZqjEhHepUudJ3NTF1okmR+DUoUHg1Rw3QY7HBoyK4cVLFlWQTFOCnxQ8V2DzRSyBqilAp1cMGnhQe1Agp2M0un2pdJoGaBSenUumnBaAf0vauMOe1E6Pal0e1TQGYPamG39qP0HxXelntVFd6PtXel7VY+h7Unoe1NMV/pe1J6XtVh+G9qT8P7VTFeYiO1d6Zqw/De1J+GNEAiOnCM0Z+HPiuEBzxQCiOniL2okQmniE0Aoh9qesJ8UWsHtUiw+1FwIsR8VKsR8UUsPtTxD7VLVDLHjtUix+1TiGnekamqg9OnBKn9I0oiNBEqe1PVKkEZp4Q1AxUp6x5p6pUqLQRCGniI+KnQZqZUzRrAyx45FKYA3bFGLD7VKsIzuKLiqe3ZeBQs9trG4wa0f4VZF96HlsdIwRn3FVLGVkgZGwwxUZiz2q9u7PA4JFVjwsrYqys2AWi9qYYz4qwMRPammD2pqYrjFUbwmrM2xPApptT4ppioaNhTd1q1a19qie09qupgHXmuNENbEdqiaIiqiGmkb81K0dMMZ7UEbLnzTdNS6GpPTNBHppNGalEZqQRmosgb0vY03RRnpU1otuKaYGwaXJp7IRTNJqNGsobkVDJEQOKJ0VHKxWIHTnnNBWTggYoNic1YSfxM4HFBumls4qsApnIqHPmjLmIMuoUEw7VRzDI2NNVzGc5qJywJwaQPnY1AU04YbmiOnX72F5Dcxn5omDD/33G1V2KchIYGpVemXt58vy7AjI+h3qkkumL77io7G5aXpkOtizICmT4B2oOedQdjWW9X8FtFKmVfjkeKlMEaHSoz5NVvRLxcTatR4+1Tf6skczFlDAjgHFQ1jRcCnesDVQJ/enrckd813cFmZB4pPUoJbomlE+aKNExU5FF23Ugh0yDI81Uermk1mmDVwXKSDKMDRcU+O5rFrcSJuhKn60fa9bmjwso9Rfrg1mxda+O5BohJs1nrbqtvMAFlw38rbGrCOfjepYsq3WTNSqc1WRz+9FRTVFGAKaf6YPFQxyZ3ohKmhPSNKY2HapkNSqM1FwJoPelCUYEBpfw6mroE0U4R0ULc9jXegwpqhvT+lO9GpxF7GlCU0D+jXehRYSlCUAfoe1d6HtRojzXenQB+h7UvoY7UZ6dL6dNAgipwixRQi3704RU0DCOpFj2qYR4pQlBF6dOEVTLHUixVAOId6UQ0YIfanLBnsaLgQQU4Qe1GCD2qQQUXAQt6etsaOWCpEgoK9YGqZITR6wf+IqVbbPagCSI0SkIPNELbYqZIAKKHEGeKetuT2BFFqmKkVVB3oK+TpCTqcDFU198PzwksE1r5Ub1sYStEekkgANB5g9m6k5QjFRmA+K9Lm6LbXGdSAk98VWXHwijZaJsGiYxAhI7U4Q57CtJJ8PS27YdR9a7/QcjY71VxmjajxUT2tah/h6bHynNV9z02aBsSRkDzUTFA9r7CoHs89quJISDjFM9HParqYoms9+DTDZ4q+a2z2pjWme1NTFD+FNd+GPiro2DE7CnR9POfy00xSC0bxTxaHHFaOHp6tgFcZotOgSSjESavapq4yX4U+1cbTI4q/uOmtE5VlxioDa6e1XVxQS2ntQxtyDWkkt1A3oKaFRmmpirENP/BB0IG6nt4NFenU0cZ22rOmM3c2JhLHsKqLh9Bx3rcdQtoGs7iXGHEZP1rz26djIzN3Na5Z6hfV5GNqgki7imGTFPjfIrbIZ0qIx6aNlUHO9R6KgH3pe1S6VPtUi2yvwRn3oDrS+9Ox9LuSTQzTZO9MMbRLhhzxUDNioura1uDFbMQcamoOa6YkmkeQpCq+1Bs+qmGqYNinhzSaT4pdPtXRg9Xp4c1CAacBmgnEnvThJ71BilGRQEBx5p2RUAJpwJoJgcVNFe3EGySsB4zkUMuadQWkHXriM/MFYftVna/EUbkB1ZDWZFPG9TF1vbbqCSDKOCKsYbnPevN4biSJsq5HsKtbTr1xFs3zj35rN5JW/jmB22ohG96yNr8RxMMOxU+4q1t+tQOBiVD96zlb1eg1ICaAhvUkAw1FJKG3BqIIUkGpVbPahfVx3FSJOvmiigoPau9MHtTY3B4NSqaKaIQa70fAqQGlBoIvS9qT0/ap6WghEftTvTqTAp2BQRBKXQKkwK7agZ6YpRGKeMV1BwjFSqgFMBxTwaKlVRUiqOKhDGnBiKKICrUiqtDqx808NmgIVVp6qtDqx81MhNBMoA5p2sCo9zShd6Kl9UY4pfXxTAtOEdA78QfFcZya4R+1OEftQLHOy0ZFejHNCiIEVG8RUZFBbx3Y5zU6XKnxWfSV1PNER3B4zRMXmY5NiFNO/DxH9AqpjnOeasbefUAKqWHPZoR8oxQ7WiyHS6gj3FHhga7TvmrjM6rM9T+H4WJeFdB7r2NU8vR2RuM1u5YVlGOKHbp0Z3JzUxqdRhz04jtTfwG/FbGXpi9qDfpozUamM6tgD2qQWGMbVeLY74UGjrfpA2ZzRNxS2XQ3lAOnYnmrpunx2dqxU/MBktVkiCNQABgVl/ibq0q3JsVIVNiTnnIzvSpLtU9+Iw7sWUKN9R2FZ6+6tBCSseSe5NV/V+um6uGMZIhT5Yxnx+r6ms7Lcs7Es2STTF1oP9R9ckcCmgFzuaq7N8Gri1AdgMc1Kfqe16e07BVGSaKaOBIpk1AEDIbzirK3hEdqVUjXICoxWbvlkglaKQaSuxGazGqDvb4QaUZdQkyGH/jxWM6jHGHYJ5zjxWk6mrNKjDgLj+pP+ayt0GEhznYmunLl0r5djT4ztTZN2rlOK0yfIdqZ6mBvT9jTGjBoGM3g1JE/Y0wW+/NEwwAc1KqJ2PBJNRhdbgYqeWM5yBSRIVJbG9NXCXDULRhjzyKY0WO1NTFT6dd6dT6a4rtXRgPoNcEqYrTSKBoWlxS12aDsUuK6uopy7U6o9VcGoiUUoNRhhS6hQTZp4aoNYpwkFAQHp6yEcGhlcVIrCgOh6hcwEFJXH0NWVt8UXkJAcK4+m9UYbNPGM5pYa2Vp8XwOQJg0Z7ntVpB1q1uPyTIfvXnX0p4JArPlZXpsV4BurZFGQ3ynYmvLEuJk/LK6/RiKKh6vfRY03UpA7E5/vU8Nenqa3CnvmpBIK85tvi29jwJAknvxVpbfGCts8LfZqnmnptQ1OBrOQfE1pIQDIUPhxijo+rQP+WZG+hqYssq2zS596AS9RuGFSC4DDaoovUK4sKG9UV3qUBGseaUPQ2s0okxQFaqUNjvQyyZp2ugLDinq480FqNcHNF1YBx5qRWHmq0SEVKtxihqyU1OlViXVER3QourBBmpVAoOK4HmpvxKjgihokACpFAoRbkE9qJikVu9AQIxTWXFSBgO9NcjGaKRSKcwDLxUOsCpVcEURC0YqMrg7UQxzUbLRXRsc0bbyYxQSqc0THkYoizjmohW1VXQkmjohitRnqJK7FdXVWHYFRvAr81JSGi6ijt1jbI3qaohIy6jJpVR3oWe/jcsiFmwCfkGc1m3D9O6r1D/TrKScIHZRspOMmvMerXs10Ly6lI1OjkkbDJ2rSdW6nE8TwyTr6hPzLqzj2rE9Zvo2haBTsG3PnFZ3W5zjMyAliN6HaMhtxRLODJtRcUCzJsN61qIbNDqGKvrUrDpH62/oKCtbXQ2WGwqVSzys/Hj6VitRfxXCKgXOAud81neo3CyPkHfjNEPNqRkU42xQMto5UPg6Sakioo4WnyMajgkCs91a3VYWnUYDEYFbPpsQR1O+RUfxJ8M2k3TZLuIvC6Nq0IuVJO32Fal+s3l5awOTtUbHFWctmwcrvtQs1oy7101zwKrmpQc00QnPBqVYWoOUtUyBm74qSK3JHBp/oPnZTWdajio0jNN0bbCiobN2O4OKmNqxGFG9RVd6ZJoi3sGnbCoWPfFEralDliKNguljX00IUd8d6UYjUK7IqHXXa/euzkm5pNIqP1cd6cJc0C6RXaK4ODzS5FA3TSYp+oV21MNMxSYp9JnFAmDXYNOzXUDcGu3807auqo4MRvThMRTDSUE63BFPFzQtdnFAaLkeakFyKrtVLroizE6+aeJQeDVUH25p4nI4NBZ+oKcJcVWC4I5NPFzmmLq7in1Ab70VBdNEw329qoI7vSeftR9vdxSgDVpPephrUW12+MqxI+tW1p1DOAxwfesla3BibyvcVcQTJIAQ1ZvLcrURzhwCDUqvVBFK640uaJS7lH6v3FYsalXAeuLiq0XchG5zSm5c0VYrKBUqyg1UCWQ96mSdxUFqGzS5oGO5olJtQoJsZpQtMVqeGoJF5qZDg1ADTw1ASr4p4cnvQqtUgbG9FEK580RHOVI3NBCQU4S4NFXKXYI3qQXIIx2qkFwRwakjuTnegtfUFPjfPFARz5ouFxtQFquaX0iaSN1olGUighjhJNT+gQM1JHpqcAEbUEduhFGqMVFEmDU9ajHVdXV1dVZdXd66u70FN8SzPBao+V9IN8yk41nsKxPU/i6bLpBIEULuVABJxuPpW7+Jent1LpE8Mf/dUeonuw3x9+K8VudSMw8is2N80/wDGMz5JO/NVt1cGV2yc5NPWRg+PNV8xYSH60NO4JNWnT2xiqpd8VaWIxilWLhY8qxA/SaAhuNwOxo7LCFgP1DFVDo0T6KwtGouqTGR5zVk9qxscp8xDZIHiq2xiaRxV5Jm1gbBAYgADx7/tUrUithzC24INQ9bvGe2WJHIOclAeRUkZaUnJqn6ozRXkpfgcDyMUn6VU38Pz6xjfGTQckAkXTyfNGzyfiN8YqNAFOM1tzoJOmDGWOBU4sdQJRDgd8UfHEr1edPigEGmRdn2P+9S0kZyG0VY2cjjapEtlAMkhCqO54o27gNtK6n8ud/8AeqPqF6Wchfyjik+r+LmEQNGzK6t9KFklRSRxVNb9QeJ8ncHY70VKzOdt80TXTSHfeh/UOc5qVo2Ay+w81HhP5qoxvqV2uh/UpfU967OQjXXa6g9T3pQ4oJw+KX1PeoQwrtXvQT+pS+pQ+a7WaqCPUrvUofX712v3oCPUrvUofX712v3oCPVpddDa671fegJ9Sk15ob1K71KAnXXa6H9SlDGqifXXa6g1GnAmgm112s1EDmnZNESa6UPUdKKCUPT1kINRA04HNAZBfTQ8PkeDVjbdYwRk6D/SqMHFPDGrhrYWvWmGN9Qq5t71JwCrD6d686Sd4yCrkUdb9XkjIO+R3BrN5anT0OOYHmiAQRkVjbL4i1EK5wfer+06ismM43rF5blWyOM1OhHmgRKrDY09JiKysqwGO1PU4oFLnB3qdZ9QqVRqyVIsvvQHqe9KJCDzUNWIk96UyY8UEspqQSZoon1vel9cmhddODUBHrNTxKTQuvHelD4oDBKaeLjBx3oVJPPFSZRhkEZ7jxQFLeae1FR9RULq3xnmqzBNOVSpz9jQXCdSHmiouo+TVBoIPJom2SWSTRGru2M4Xkf7UVpIb0Yzn96OtrkSNgEE+1Z8XsNmdMYV5xzJyqn28n3qRetTOCC3PgDJ+9Bpluo9WAfvRIIPBrJxdQ3q1sepqSFY7mrqWLeuqOOZH4OakrTDq6uoae9SGdYiRuMn2oZqdq85+OvhqGN/9QtE0qzYljHAJ4YeMntXoL3CaCQaoOtIk9vJ6mCBhlBOAW7f1rNrcjyuXp6x/n/NzjvVZ1C09AB8g6jtirW4eRZHEhy2d885qGeMXEDKdyvzCmmKWJSe1Wdo6qQpIzQdwPw4CYwxGftUdvMyvkmlF/NdkYRMeagGkuWddzQ0chkYGj0i1KrY71lpZdOjUfMBjFNvGdmIH6jk0RYwFpAib7DNafonw7DcTf8AVMuoblBz9/Fc7frefGRtrKTSSEbNC9fsIms/UZR6ikLkcge9ep9U6dZWnSruG3MVvI8LYYnsOa8vnniuY5UnYqsg5AzjxV/tmXWMmDaJG8Cgo5GBHitRNa2i5VCz52OVxVTP04o2FUkdiBW5WbDbafB5q0t5jIFHiqyO2ZTjBq0sbcx6VYbscVKsP6iBKCG7qKyd8qocDzWov2ysuDkgYFZm6hZ23Bq8p0AC5ORVsrhbdHB+bGPpQCW58GjVjOhVxt3qogknLAg8VCqktkcUY9oTuo2oqxsBJLGp/UdNDHlXqGl9Q1FS13ckvqGu9Q1GvNOoJBKa71TUea7NESidqX1jUIOKdmgl9X2pfUqEUtVEuuu1mmDalzQP1GuBJptOG1AtdXUoFAoFPFIKUCiHClFIKUUDhtTs00UoqhwpRSClFA4cU4U0GnCqhaeKbinUQtOFNFOFA4MRU8dxIv5XZfoagpw5qLoxOoXK8Ty//wBjR9p8Q3tswJkMijlXOc1TilBpkNrbQfE9nIo1F0P8pGcfeiU65bnGlmYfTFYRWP0ou2vGiYassvip5jU7eiQXaSqCDnNEhqyXTupxkAB8jwdiK0NreJIuxB+9c7y3KsAakUmh0lUjmpBMo71nGtTjems2mo/WAqN5s0xdSmQ5p6y70LkmpF274+tMTRqPvkEiiEmlDArIwP1oKENIcRq0h/8AEZxRaNFCP4n8ST+VHAVR7sOT9KYujIUNxsiD1AMlRwR5Hj6UQtqzADXAG7qZlBqv/FK4EcaBFznBOosfc0+MuSFVCSeBUqrJbaMLrnkjCZwND6mYjxj/ADUVxeMUMMSCGHORGvf3Y8k/Wo0kGyjBCjGf7n9/7V0yqQMc1FiH1PrTkmINRuhBpuDRRqTnsaJhuWRiw/N29veqxM0VDvQXdn1B0Iwxq/srz1gFO+1Za2hZiMVpenIyoNQG3tVidQexAGTWW+IeoJF1ONUK61UaiPfsa0F9P6MWScCvM+u9R9XrE7hhgtjI74pU5a+DqAkTmhOpXWUX5sDO+KprHqHyAZpt9falKg1ltkOoAw3DRlixUkaj+o+ansJkiBkZQ2ATg/So+qLruM8E7/WgJ5wsDqCRkYrTFV95OZ7hn7cD6Usa5OagQFmqwtoCWG2aUguxhZ2G3etKOn+hYpI+My7gdwKE6VZGSVIwMZ3zirr4jjW0BkzpVI1j05/VjeuVrpJhnTb2O3IGFGx398bVN0/4ni6JZyXEyeoWkG2d8n/0nNY+O8LwhdXzu2T7Cir6D1umshYhlIbP9CP61PK6t+ofH/4u5YxgmIkjD/rXwR2HtWcur23eY6AwUnYE1n5pRBMUD6qKt39Qjfcb1vzGdGSSxQSHKlu43qCTqDyEAYUA5AFA3Vw+sk55qOF9bZzVxLWx6BJHdl47iKORShOSN8+xq1i+ForiQtBchBjZXG+frWW6Tfm0kVkO4I5rY2nUwH155GcVy6tjpIyt70S8tpnSWFxk8gbGgm6SSpBUhs9+9b+86gs7gHBjIGR2p8cVrHZzXMkCEhSI9QyM0ndh5ebjozlgAn7VP/o8kY+ZAPrVk0zepueTWjsOo2hsik6gyggBsZ2rV6qeYyVv0CSZhqQqv8w3FGWvQxrDJhQn82+48+K23SounTyaPUI1DJ1bYq4j+HundQinkhKj1AVdu4rM6tuLZI+LKWurq9rylFKKaKcKIWurq6iOpRSUooHClFIKUVUpaUVwpaDqfTactEKKUV1cKBacOKbSiqHilpgO9PpiFBpw5pK4UDxSimilFU08UopopRRElOpq06gVacKaKcKB1OHNNpwoHZpRSCloHinimLT6okVsYNG2/UJoMYYlfBoAVIppi601l1oOQCxU+GNXMN2soznBrCIcUbbX88BwshA996xeGp02gm96cJRVDZ9XMmBIBnyKsobzBDxtgjgjtWbzjWrO3fXIBhdIyWJOyr3J8USl36Py25KjO7lRrb6+PpVV+NkkGkv8uc4AAyfJxUiTVnFlWb3csq6Xldl/lzt+1NEnvQiy5p4fNTGtGLLRkM5jiILEB9uew5/c7fY1WQ5dsAhQASSeFAGSaIeRSQFyFUBVz4/93phqwSYZzRCyhqqUl3xmiUl8VmxqVYYDVwhDZxyO1RwZYEswRRy2Mn7DuaMikz8sWUX6/MfqaNIUtyeBn6UXb2xJx3+lEJDOcESsfHzVa9PsvUbLDDc5HBoal6bYbAmrdEEa006YEABpplAO+9GLdB9aAfp8xOcqNQI85/tXkd8WW7lV8hlcg/XNetdQkBjYMupWBDD2Neade6bNHdyTGPCSHOobiihbedl71O0uvk0CisDjFLdTG1tXkAy2MLnzUNAdVkZLjGR5x4qkuZTIdINEXMryS6y5bV3NDRwEyHuM1pNS2sJJGBV7aW6xgM/7UNZW6qpdtKqoyzHgCi57+zgtjcCaORQBhVOGYngY7VmtReWXU4rBfxDxqWX8q+fas11vqU7sWLEtJlix7k0CevSzNh0BUZwBtilmu4riErIxAzqGazOVvRlnOEYM5xireXq6v06ZRGuQNWonJG9Z2UqpARsqRnNLPK34NwudyAfpVsTVbcXHqzMRsM5FFWU+kiqx9Ws1JHJprViStA1uL1fkA1/3qAdPkikwylT70Hb9Q0d8Ub/rGpQGJY8b1mxdGW8Ok5Jq3tbkqANXFZyK8d2wKsLe4+XJOKxY3Kvnux8mDRZuTPa+lk+w96p7VWuCNIyTuKs7OKQNgdv6VixqKmZCHzg0RbBiKsr+zSKCN2xrfcew8mhraKmmD+n6gwxnIr0H4ctWis2kc5EuCB4FYTprIkwJXVj+lehdElMtkpJHPHtTj/ZP5P8AV8L11dXV7nl1wpwpopwoha6urqDqdSUtAopRXVwqoctOpop1EdSrSYpQKB4paRaWg6lFJSirA4U6m1wqpp9KOKQUooFFOFNFOFEOFKK4cU4CgctOpop1By808Uwc0+mB1OHNNFPFMDhS0gruasgetOpg2p1BIKeKjWpBWg9akQ4NRDmnrUwFRS6aLgvShFVq1Kp81LCVfQ3iuBhvtRcd2BjNZxJCODRKXLD9VZvLU6aaK5VyKnD74rOW12VcZNXMNyoiEsi6lOyKeHPk+w/rx5rNjcqyST04QQfnl3/+A4/c7/8AxqRW1VXrcNK5ZmyT3wP8USkuBtWWtGxneikOKCtzq3otTgVmrKnjbf7VZWW5B8VUqcmrOzPFZxrV9ZgkCtBax+jDqOxqk6ahyDyxxgeKu5iIofTyS3JNEtQPNrkzTbmXCL2bFMjX59R+uKjvAW3qKiE4fKsciq3qForxSJkYccVIWZW5qK7LlMg1VigfpITJKkY3z7VS9WEXo+mDqV9WnHscZrXQzaiQ2544qp+J7O3Fk18E0SQ4BA2VgT481CsNJaEfSnQQ4bGKr55ZJJyzMTvtk7irC3nKQmQ76Bn9qrJnWLlUhEcchwhPqDy2Nv8ANZ1p2Y5JyaJup2kV1b8xYN/Q0CUJrUiWpo7gqakE5J70KsZzU8cTVKSjIg8zDG1WESxQxOZQGUjGPNCW2mNMseKSaf1DntWWgk8KM2UXSD2oK8b08KKuEQNv4qov/nmJA2FWJQaytRlrqYEmhFjJbGKs7WAnGM0pBdphTvRgcjimQ2bc6TRItyOVNYtdJFn0S7eCdHHKnIzWyga19EzqnzucaTxn/asTYBU2IOc1qYHWaAKXCHlT74rl06QN1iVpp/U1Aqw2A7CgoHYMBvRktu0zgLk422FF2vSyrKWU6uwIxWd+Kl6ZA7yrgZzXovS7Y2toiEfMRk1QfD3TS8mt0+UHJONj7VqxttXT+KbfTl/L1/T4GzXUlLXseaOFOpAKWgWkpa6hS0tIKdirELSikFLQOWlpBS0Qo3p2KaBin0HClpBSig7FKBXUoqoWlG9JSrVQ4bCnCkpaBRSgUi808bUCiniminAbUC06kxS1RwFPFNFPAoFFPB7U0Uo5oHg0q800Uo2qwPpQKQb04CkSHrTwaYKeKBw5py800Cngb0DhUoqMVIKqnqakU71GtSLzRE0ec81YwzMIlU76ScHvg9vpVfHzRMbHYVmxpaW8h80ajmg4ECiiVNc66RZWMnY1YZAAqlhYgjBqyicsBms2NQVFu21W1gMDVtzgZ8/+/wB6qoFyaubBSxUfYCstNL0VdUgOP3o2Vi8xGdt6js4xZW3qNsx2UUy3kDO5Y7MNOfc1A2SYIfl4JOT5qOSdXGKiulKPoPbNDkmopkw+bIpNIdMHmpgM81IsW9FjPdWnj6RaS3km6pgKucamPArHdS+Jx1Xp5gnhRHDhgY+CB9a1f/1EtHbo9tob5fxHzDG5Ok4rziS1aLYgcZpEtodgC5I70VbkFSjflbY1AUOqp4V4qpAl301oiWI+Xz2qvDIWwN6N65eOzLaKSI03IHc4qtRSN81YyIDop4pwmB2AoViafCG3JGwGaKLLfw9ue9MBJOKCSZ/UJzVjaxl2BNZqwfYWzSHGM52oDqfTxFdMiDIHPsavrUiK3kKnDY2ND+g9y+SuWPNZ1rNUVvZam4rR9I6MZiWOFQbszHAUeSe1T23RH9RQE1M5wANzmqD4p6+z3EvSoVQWtvLhmHMjqMHPkA8D2pfvyLJJ+vQrHoFtc2yTwXEc8Lj5ZIzqU/ekvPh93OIoNW2xjXasB8MfFl70W4X0X1QE5kgY/K4/wfevROifFa9YuGQW7QEAuvz6th2O3Ncepea6Syq1eiyRN80brg9xRUVrKzqkYJPGK00nULeRD62HZRnSDmobKW1vsRDEEhO38rfWsemvg/oPTLaFtbM0ki4GogYB8AVcyQxyy/xIh/8Adim2FlFCQiMGcDJ34qzigC7tuac8XpnruQ6GNUjCooUeBT84ruOKwHx18WTWcktvDcNbwxHSzIfnduSB9K9WzmPPJbXyLSiupRXociilpBS1FdXYrhTgKI4CnUmKWqOpwFIBTqI6lArhSigWnUmKdig6uFdXCqFpRXClFVCgZFKo3rhSgUKUc07FNpwohQMHangUgFOFBwp44po5pwqh1LikFOxQKBmnUg4pRQLil96SnVUKKcBTRTxSKVaetNFPGwohwFOFNFOHageBT1FNFPUUDlUVIFpq1IvNA5RT1GKRRmpFFUPWirWMyyqo81HbRerIF7d6vre3iXDqoVsdqxem5CKpA4qRVNSCPNPiiOrFY1s6BCTnFWMIxiooo9Ixip0HgVmtQbbrV/0SEyTrnYZyTVNZIhAZtQAIyOM/etD0YFp0AwBngVlVz1RyrqoOABtQsWXf0084H+9E9SjaS5AQE7jOBxQwmW0Z1HzM2dT+M+P96ip+oqGVXG/Iz9KrzRInRYxFL8xJ3Gfy/wDNQTp6bLpbUGGV23NRTohmjI4s42ojp1hoj1TxguTsD2FTLbNrJCgDNMNCXPTLfqVq9pdR64pOfOfI9xXnHX/gy96ZM50GeDlJFU4+/g16wqEHFJLNHEdMjAalJ34OOaJrwdulSAklR9qdDZFJASON9+K2nVOgw3sq3PTJ4fw0gLJC76CP39/ODVYnQr2J8yLhRtk8Z/zTWsYLq9gyTNOfyscb8g+DVcyafl71veudJM9qQCXeIhiR3FZRrFvUIKnUDjjkVZWbFYluzHg/tRrWphtQcHLg5OOBR8dmdguc0QsLhTFINux8VNMZmO3bX7Vb2yaQMCnmHSWUpuKF6lObOAjOHcFQPbuf8D70/T8TXXWLeyPpbzOPzBTsp8E+faksfiVGlHqwBUPdDuKyzNqJwMU+DIcVbyemr+J/iUW9sbKxlb1Jf+5INiqA8D3PnxWHLszbkk571aXsZnXWdyOc1WhCGFOfh1bVj09CcNW4+GLqO0czlhqSNivg7Yx/WsPZyemauYL5YFGgDfkHxXPqa1zcehW8nrfxFlU6tsg8nxRMNtJ6hC899688t+syJKAjYXIOBWt6ffurrcBzl9zjzXG812nUr0Hpl4trGiu+ZGYLkb/vWhivoZDgOM15ivWEjKiZ4kiY4JdjqJ9iOKvbT4m6ZaFLd5XdyQPUVdS4/wBqzz11ynXE6bCW6X8q7+9ePf8A1Zt/w3UwFY/xYzIdt9zvXpM8zP0q5vbadCRC7RvnKggGvEer3cs2pZneRt93YnG+e/vXXnq9XaxknyPFaWlpa9rykFLXV1QcKcK5eKUVR1OrqVaJSjmlFdilAxQKK6lFLQJTq6uoOFLXUorSOFKK4UtAopa4cU6iEHFSCmrzTxQLThSClFUOApRSAU7FAq06kXanig4UtcKUVocBmngUgpRUQqin4FNWnig4U8cUgG1OHFAop45FNUVIKBRzT1pq08UD1qRaYtPWglWpAKYtTIuTQG9MT+Ixx2q8gGQP2qt6ZavKCRgAnGa0VvZCHSQSR71y6rryg9B13I2pVQrIpqyMQMeTUEkagZ7is61hVUkA0XbIrjB5oeLdfpRtuh0/lHNFEwIQ2kd61Pw/aESeo3CjNA9N6dGzR6tepsEKPzN7+wrVRRLFFoVVRgOAayqu6rciFWCgNIQeeFHj61VJORKzErsNSvj8u3b/AN5pb8yM5XckE/vVbcTBUWMN+XOfc/7UXExlYT6SS55AB3Jq4sCDeRJJj+GN/wD7ucfbNZkXDqSQ5GRg48Va2V0XAmB+bV8+OQ3n7/3qK2K8b80tB2d56se/PFGA7UZsdiq7rtnJfdLuLeAAyuuFycdx37bVY11VHmd70K76a728hYxDBBAJVs++O1SyJ1O2tC0q3KRL+pgflHG/gV6ORkVnPiH4dmvZxfWL6LoDSwJwGH+/9DWbG50x3remQsqas++4+lCz9GE7Zjh+VtwRwPf2+lGR2UgnZZs68755z3q6tOmRXMQhmQsjeNiPcVhvGYh6ekY0KYpH9iKVulxz/Ky6D2k2wp8e9a8/AqCMvDdMX5XUuB98UBH8LdQlldZbbDJw2Rg/Q1fqbGHuekyR3wBjcLgnJ/VjvWN6rPDc3Uhyd+4Ow9h7V6XfaY79F9VsAtAwOdII52+tea9TsDb3L4GwP7VrlnpUGPDHxREEOd6d6W+akDiIVazErwFoSFO5PFVrWxEmDVlFIJCBT7iAoVfkVNaAekYxmlRiWxmiVjE5wdhRFtYosuJVH1zU0Qw25Vg++T2xRF31GcBYiWVV7Daor7qiQPptij85crn9qqmvHlkLSMWzTNX8XNv1b0SdWoq2xGeauul9V9XCZOgndf8AaskiFsEcGrfpq+kckjbes9crK9RTqTdL+GLnEhlFydCrjITbcn3O1eX9XeQlmH6u9atuqyT9Jltkxhypb2xWZ6t1C1tIfQeF5pW+YhWwFHYHz9Kzw1XkddXVwr1vI4CnAVwFKBVHAU4CuFKOKJS4FKK7FKBQKBSgVwFKBQdilrq7FAtdXUuK0jhS4rtqWgTFOG9KBSgYojgNqeAMUgG1PAGKDgMU4UlKBVgWlAOa4DenYoFApVBpBTxxQdzSjauApRVDhzSiuUU7FEcBTwKQCnUCgUorgNqcooFApQK7FOUUCrTwKQCnqKBQKcAc1wFOUb0DhUgFMAqQCgkXtRtuAU35oNRRELFTSquOjSCO49JjgPwT2NadW+TBFZ7pdnHNbetv6msgeMeKuI3aNArdhXHqOvIt5PlCg7mg5Hdm0nalWYKWJPNPjUzSasd6mNCLaIEA+krdt8kmtHBaraHR6Km6OBojj1CM+Buct58V3SLGO2t/xssoiGCsbldXz+QO+PNNk6ilvmOyUoGGDMfzt5+g/vVVeW062DBCVedvmlI3099Oe58mibK/LTZJzqP96zMErFWAypK7t2QHmrPp0uZlPbIrNE3XR6crqDtnOKzkzE1pviBD6rN2wDWaYZJFZWIVUkgDerm2jNqpQ4LtgMP5QDx9f7UNZQ4Jlxuvyr/93n7f7UUkWnAHaouLfp+M7tjeroMNIwc1nrZWyMHFW8EcjAapBp9qQsGK2rccU6mDSowtNaQDbNa1lLXGmocinUQPJZQSnLwRk5znTUcXTlgfKOwXJOk0ZXVLNWWxw4obqF0LKznuWO0SF+M8CiaZKqujKyhlIwVIzmqjx5pJbm8kE6j1Nbz4AxkkdvuaxV3e/ipH9VACeMdvrXoHxFKvThc3aRtGxkZYVkOojOf6c/sK84miMkxYZ3OazHSh5EXtQkwOeKMnjYPgCo2iLDjejKK0B1iibq/EURWRtKDsBuT4p8VuYQS6kHG1VPWf+6u/C8Un2luHJ1iJG2tzz3f/AIoxusCeFhGvpt2yc581nBn3qaB6t5T0lbUftSpGzcCpY1BBJIqWOaGI5KlvoaipIEcLwaMt2cMBk0TYTWl0NBxC3bUdj96N/ARx4YMCD3ByKzWpBPTpDHs26nmqv4ptVcmVRg459qsYJNTaFXbtigPimcC0SLO5Jb9qzP1q/jyYLTgK7FOxXreUmKUCuxSgUHAU4DauApaI7FOxXYpaDhS1wFLiqEpRXYpQKI7FLiupRvVCYpyjNdinLRCgUoXNKFFOAxQdppwFdilpgTFKBvSgU7FUIBTgM0lOG1BwGDThXCnAVR2KcBiuAzTtIojgKeBvXY2pQKoXFOFcBtTlG1QdinCupQKDqeopAKcBQOAp4FIBTgKBQKeKQCnDegcoqRRTFFPFBMozUoFRIamUZqi06XcPABhzjnT2q0a5Zt81QW7kHFWtrqlwMbVzsdOaOgQynYb1pei9PTQ1zOM28OC5/mY8IPJP9KF6JbRQW899coHigUKqPw8h/KPfuT7UXb9Wlu7gz3LAwWaGYRqAq54UADbckVhoZ12/13bwAKkdufSRF4AHNVsMw1sxyQBwOaDuLh5WEkjanf8AORzq7k/WprFScyZwfyqO4Pc/t/ejUWephhdsDx3Pc/4qy6cfnX61WxocAYq56bD/ABEHcsKxrSz60ge3Ru5Ws0Y/mzitd1GL1rYFeFyKzkkBVtxtUIfAmI4yB+XKkf5oqOPPao7RdIY+RpH+f8UdEu1RqESLGOaIR3XYE0qrkVIkeaiuEsjbZqSNWJyakjiGBtUwAHarGdhYxgU+mg4Ap1aYrq6upCcbmgU7UNcXaRA4Iziobu8+UhTt5qolnLHc1m9Nzj/rK/GVq10pZtRGpjkduP8AmsLfWht5WjReMfMeTXqV6qTAowyCMEVleu9HaCF3HzI2yvjdRjg1nWrGBmOg/McmlgwzA0Td2TZAA35NBvNDYuFlfDDfSN/3qsjru4ja1CO6GUfKuDuR71luoSRyS7PqIGDjzXXVyzzySKSAxJ/egW3fVWpGbUUkmk4FJHJvSyJk5xXRJjmtMiNZCHemoxNOCltgDRtrYO+NtjWa3DLctkAVp+kyqts4l1FdQ47ULadDdiDtjuT2q0awb0VihB23O3PvXO1uJlkt11LHlQv5nNYvrF5Nd3Ll21AEqo7KM1a9S6lbwM1o9yAwwXZfmXPgkf4qouRGnzO+3II3zVkTqsXilAp2ml016XnNApQKcBSiiEApcClxmlxQJS4rq6g4UtcKUVYjsV2DS0oqhMUoFLS4ojgKeorhThQKBtS1wrqQKKWkFOxVC4pwpANqUUHYp4FIvNOojhTwNqQc04VVKop2KRaeBVRwFOArgKUVAqjNOAxTRUgGaDgKeFxTo481KUHihiHFPC0ujFOAoYQCnha4LmnAUHAU8LXBafjFAgFPArhTwMDOaocooiJfIJFd+GmjiWWSKWOJsYdkIU/ej7Hp815j0bJ5gf1oCBjzq/KB9aWrjraOEYLRytvufUAwPbbn61q7Oxt+mwwJLateXtyvqrA7lFiTtqxySNzwAKrbW3sumv61zcW146DK20LFwzdtb4ACg84znipri7leymupJNc96yozf+AB1cdiQB9FxWK3Is+o9V/FfwLaNPwSIpiigGzyMMZGTknIbnsp80lvIljZNJOvqG8GmOPOxiDZMn9ML7gmqvpkMN2ji6YrBCfxDEdwMAr9SMYPYipL2ae/v5AxSM9hj5I4wNsf+IXGPNZxokiPHctofUT8yvkAOpGQd/I/zVvbnQqKMb5bO30xVbrQSZ0kAKFAPIAGBn3/AN6nSb0+/O9ZrUXcN0NQV1+4rR9DCyTZOdvy/U1i7e41OABk1tvhvVp1PgEn98CueNasoZ8yFG/K22O1V3Urf0XI39jTpZtExC+af1gsMEHZgNu1QCIVDAL+UKAP60bCMiqpJMsMbDkDx7VZ2b5Hmo2LVcAUL1Prdr0URCdZXkmJEcca5LEf2+tAfEXxRb9DtS8RhuLj1PSERf8AK2M7/wBK836t16/6/f5EmhpUVCOFQAfN9FG5P/NEta+X48upl9SO5t7WMZOPSySvZvmI25/bbNV8HxzLc3iyw9WmLy7gFR6KZ4XQdyPO4IzWI6hPFHZGAXAeJ3bBXlwAMFs9+du3bagenXXpSZJbB8Hgea1jL0W2+POrJ1D1Li5R4ywzGqaU2P5d91+vNaU/Htv6iRySW8LMVyA5YgZ54xgj9q8wXr5ilhVCQB/3GQAFz3Pv9DVtZ9RvpJFkhkikhb8qlFAB8YxyO1Z+mR7FbXUN3Cs9vMk0TfldGBBoa9n0nSG28Vlvgnq8Qu5bIOrCbL406CrjnIxjfyPFaLqEbkEqpJ48DFLSTKr7mbnegWm7UOnWLG7kuFguldoG0sMYLb4yueRVdZfEFvdXs8MwjgjCkW7fqyM/M5J3yOwG1Zx01bFd8nmq6/K/xfWOiBV/iFtgBzvUvU76O2t5YxdwQ3Jjb0ldxqLY22Neb9Y6hd3ltHHJNIUQnUueT5P9vtSFdd39vJO6QzKw3CheP3rK9QQl9RY57/WjlzHJq32oK+XJzqyK3HOggoKnJ3potiy5FKqEkAVK0Dqa1rIb0R5p4ts8VLHBk71OYtP5alq4S2tsYLCrqzh3GAMVWQIxNTXfVJrJ/RtnCFQCz6QST43rFajSLcizt5J5AumJS2/BPYfesPe/EHUblHiku5gjZ1oGwGJ5z/txRr9TvL6H07m4Z0BL4OAAcc1m7iTLHTxWueTqmSzFmJNNe4LoF1HbgUO5Jam10xz1BilwaXFLW3PSClrq4DNB1dilApcUDadS4pcUCVwp2K4LViEpQKcBS4qoTFLinBdqdigQLTgMUuKULQNpQKcFpwFIGgU6lArsVR3alWuC08CqEFKKXFOC0CgbUoFcMU8CgVRThSAU8DamoQDenha4DFSxxkjONqaQ1Yz4NSRx78VIBgUqVNVPGoA4rmWkU07NQR6acImyAQRkZ38VPGimn6QKB8dvCIxqxmueKMn5VwPalXiuz2FBH6YUginyKpTON6a7HgUVbWcsyxvpAidimonuO3sfFNIDC9qntrVpv4jqyWqE+pJjsNyB7nj71obT4ZgmlDvqEQG6EnLGpr34dttCiP1EEakKc50754771P8AJG/FUKX86XMlwjFGk/MvIx2XB2IAwBUsl7cXbfx55JPZidI+i8D9qkXoV2Io3Jhw3bO6mjLTojRyYulR9Q+QK3J96t6hJUNt/FkRGJC57fTgf2qysYJ+pu4SItlQqqg+SNRxkngDnJ9/NGWfRYzNEYxoZnBVu4POftimdWv2aSW3QmO3RiscKbIB9O5PJJ81n1rWYbcSQQQtYWkwmAR5JbhRgPIFJUL/AOC4I9ySaj9UmAyIuCGWMnyhGoKfup/tQVvIYpA+kNjse47j9qNSJIYkiUlvV1lCTyvCZ/r96WkPjlV8did9+aKihMh52oRIwdh/aiYldSNzWGosbC2bWNs1uehRGKBpCMBAT96yPTFkLgZGOST2rY2zhOmuwGldlX/JrNrQRmDzk5AUHJNWgjjvlyw20Aj+3+KoS40yZYDYHHfOathfQ9IsTcXZYRrCZGZU2ABz+++wqBhsY42wB3qaOJY/mAxp3J7bb1TR/GVkyPNeRGyOcxxs2p2Huo4OMH7jvVj1rqsXS+gSdRjBlDJ8pXAOD3x7ZrK68k+JHjn6zMlqJJPWl15b88jNwMewOMUFczQdItXiVke6ZQraWDBfI22wO/k1JYRPLcyX87MkUKtmTy+Ngvlu+3Hes5NN60zsBgMSQAMbdq3IzadNM04GTkj+1Og+WmJGTwKkxorbIrMcm4yG96OsHkjmUhiNx7j9qAt11MPere3g+UtkDbknGPeuVbi7sOtSpcCRBEjof4ckhyynsfH2qyvuv3FraXFss5mmuF0ssjDEY5yBk5Pv71lE6pJBI8NoAMgj1gQSR5z2HvTo+pRxFbe6uIGnxmRZXYYz+kEfl+lZyrp1p60FwzIMMylSFOCAece9ERSPazRywjRIm4wM4/ehZeplZFiiTTO+yhV1Z9gf809epxw/xL1yrr+kbk49qYur+66JJ1q9W5S7hW4aOPWszBdZVf0+RjmqTrXw1e2DSO9u4jAyXX5l0k7HUNsUHcdYtbnBW8lQK2rGMYPsPIqTpHVGgl9FLmSW2YFGViQpU7MCueCP96RKynVpWjYImdxn+tVZZ2bDHNaLqvTzb3U1u4Lei5VWPcdj9xg1StCxk/LtWpURrHggiiXAkQY571ItsVUE4/eufCRk4FAISdWldhU8bR/qIocMSWyN8bVDE2H3zUFzFoOMEAf4qmv7lZ7l3RdOdvqPNW8Azau/8orOyFi+1WFSzEi10gke3mq10IzmrVFDREPtVdI27VqM0G8eTnFRtHU75PFMIreshcUuKXFcBWmHAUoFKBS4oG4pwG1KBS6aBtOA3p2mlxRDcVwFPxvShaqGhadpp+g0umqGhdqdppwG1OxQM00oGKdppcUDRSgU4ClAqhoFLinYpdIqhAN6dilxSgUQgFOApQKUCikAp4GDXAU4Cg4U8DNcoycVOkBBGayhUg4zg1YQxKEA2occiiY3wKmtQyaEKNqFxijnYNzQ0q4bagRKeoJpFGKk1VUSR8VKI8jOaij3ojB07D70UxFJOM1IExSRDG5qRjQRlRRnTr+K0SSKeNnjd1bb9OOT/agmao870zVnxvba+idVeNxKp4IPNFXEqmMk8ttisX0S6W3u11voRvPGa1burbndTvqBrh1y6zrUv4VViLbbbjNdFHGg9VslicBsbComuMgDO1OhbLA6se2ay0s4AZA7xhifSZRhScceO5Gf2rO9RQy3UrkAamyMcVcFtIUJtpyef1Hv9aDngMgUD8wGPrWualin9JlbFWQ6bNPZxOwA0HSB/wCBOc/QMf610XT2eYA4PnfsKu49Khl1YXAX3wBtWr0kgK2sAsrHLSHG7c70R6CiYqCCV5x2NdHdFBpUkZO+KN9CWdXnijBX8zb7ms2tSCenwZcZFaPqBKLFaRjZE+YZ5Y1T9ChaedQW2G+9aeTpcc98ly7E6SG0Y/UODUAfSOkuG/EXSkEH5IyP6msT174h6cXkS29Uq5MZnlBb8zFiAncDAyTudh5r02ZvTieTBOlScDk7Z/evCuuyrrEJIBVjINtwGHBPfAC7/XzRBsscUl4JzOkqTnWGXO2+TkHjG5q365d3V10eKwAbTIToAUxi3jXB1HO2cnv5xzis30WE3F1FrUMokCBD+tudP9OeBRHxF1e6gRLKSeQyrqaUADRqLZGCOwXYfXzSRaqOryyBvRjK29sitHDETpbSeWI5yd8581QpF8+9FaWmcY3J5z3ohbQowyMGtT4zSwQKqb4qCePfai5vlUAUN8q5dzhVBJJqpiW2jO2RTuq9RkhUW0YIVk+ZvJyOPtt96EPVHi1fw0iAOzMeajlkluxmWWKT+Uq2cVnGtNkvGsbePAYyNhiGHyk9ifOOw4zvVRJdSSOWkZmZiSWJ3P1pbuYz3DOe5/YUO7YOK1Izq0t+rXENt6azMoGwAPFc9y8qF2cOw3Oe9VOo1NAxwRnnmmRZRKylnyBg57VddHkWNyZXCLyTzj7VQI3ptvvRkUp1Aod6x1GuW+mgtOtMsUOTdaQkak/LIBwATw3t3rM31iLWV1aN1dDgqwwVPg5onpNw6SwTDdkZW+4Of8Vq7u4i+IJJf9SVDLL+W4wA0ZAwDt+nyD2rnrTzqQ54BzTJ4GKAnAq2u+nvZySJMmh0OCD2+lVbRtJqBJI7VdTADskZxnJ9qaqAtkCiDZZb8tEx9ObAODV0w6wy4aLkNtiqy4sTbzMrgeQfINaLp1iUmXOxPH7VS38UiSlXzldjmpL9WwIIsggUFLaEE5WjkJ1DeiHQFckb1rWcURtWOwWmyQpCoLc1auMAlQM1T3shZznzxVlZqv3pcGpBC1L6ZHIrs5mBTS4qQYFJjPFA0CnYpQtLpoyQCl00oFPxQNC71NGgXemAU4EjvVRMwUjaoCMGnZrgtUIBTsUoFdigTFKKULShaISlxT1jzT/SNNEWKXFSenXCM54q/oaBk08LvTljNP8ATPilEen2pcGpQntShCTxTRGq5OKnWAbZbc0+OAZ+bIopIIwMjJI7mpa1IiS3CjOCcd6fgnapPXYIUXbPemDkZqByRYGTTuKRnzgDilVCd6gUDPNc61Kse2aUqNPFWKHA9qXnYc1KuKItoVPzHBB2FDHQW5GnVyaLcBVxSICXUAEnHFWj/DV8yq0bRSahsACu/jcbH+lZ1qRS4JbCgk54AyTRVn0xrrIdzGSDpGOTj37Ud0awT1DJdLpUOUKvsARnY++cftWjhihVg0ECMNZcsF+UZGODuQPHms3vGpyxNz0m6trn8M4Rn0hgVbYip2+H7hVGk6m2B22z9Qewrb3FlHMpTS8j7EswAwBwB+5P3qN4PlJ0Lxyux+ntU/yU8MEsDW1z6cmAVO57EeatrXqJhT0mOYxxvxUnVLIz3RIXQqgDjc0BJaSQnTIhU9s961upmfiyF2rkYP2q7tLyBogwMYIHBO9ZW3GkFj3qQONQOKliytUtys77EBfIFS6BgYNVNjcK6DSCMbYNHeqCue9YsblEqQMjzz70PcSbgCmev70xt23pCi7OEzSD3NbXoFiE/MPlZdJrK9JGJVNb7p65iUKMealIbBYxWTySKuT3UceBR0Megu5PzMc7U8xjIPfOay3xd8Tt04xdNt4GkuLrOSzhViQZyxOduM79qqfoT4o+K55bx+ldLmhhERIurmTcKAPmH0A5PJOAN68++IY7SS5WezfOoaZI9OkKRgAgZJGQM4PFG9a6u6wJZdPysZJkJQqAO2WYck7sT2yAOKqlNvJHiNXVhyOx9x4ouH9LmS3uYJHj1LFC8hQsQD8pOT9wNqgIkvrF3m+cxYRJW2znJC++NzT7GN3vBHGCWeORQoGS3y8VN1aPULexQiOKGMkjjf8AUxHvjaqimVlifEeGanrcQ+oQ8y6/Gaqru5ZGYRApGchfJHvUVvC0sZlaRY486d9yx74FaRbXdyqHSuHbnGdhVHfXkroVbYMc8EAj70Q90lpbxupOXBYrkjVvtkjtxsOfvVVPcPOwL9qSJTdZ2344p8TlWDDmo9FEQx8VaFEJds4xnehSpLH61bsAICq/mO1ApCc7jYVAMyaRmpIsFTg4pt02MKvFQRyaAfeqJnlw21EWd2FbDAYqtLU5HwRUsNbfo0q6tORv+UeTWssYHkQMVxXltpfMrjLHY+a1lr8STgQ+jO6iNQBv/fzXDrl256arqvR1v7VSoZrhcKv/AJL2FZm66LPbyFHiaNu4cYIq26b8SyyziO5dWVtg2ACv7citBdzQ39rHBL8/pjC43IrO41jAfhAn5t/pTpg0ZHp/l9xWkn6EwyUIcDfbkUHddOZYBlDsdqamKu0JaVSAcg5xmh+udPPqFuckkHyKNRGhYkijLqP8RbIx3OKaYw34fTLip54yiAmrV+nK8msY25obqMICLjt2rcrOKOVjHFI/fgVRTAsSTzWilgLoRVXcWTqfymt8sWK5ZDTjJmmYrgM12ci53pRSaaeqZohAM04LtUgjGKeItuaGIce1OCVMqqOTXMFHBoI9FPVK7mnCrErglSJEG2yBTUBY4AyaOsLM3DsxOAmDp/m34qW4SDLboEU7J8sgXWELa/lyR5qQfDMLE6rh0xk4IBJHt71pbaBAscKJshUlydmwM4A8Z7+1EQ2XpAFhx3rl7rr5jA9R6TN02fQ51od1kxsw/wB6FCYr0HqdulxaTW4GTICPYHzWOvumTWL4ch0/mFdOe9Y65BKKfiniPzTwgrWs4hC71LHHmpFjxzUgwO1TSQwRLS6d6lBGOKRsA5zRcRldWBUqqEFNByQPNTNEujZt6GGxrrffiiGgbT8u2N6jthp580W0gA+1FwEI2Y1xjIO9TpgU1vmNExFoouNPlqILVxYdDnu4VkWRVLgsqsN2AOCfr7UtWRWsdO1M0uylwpKjJJzWg6l8Kv0/pAvpZZFl1IpjIBB1Hz2ND/D8D/jUkKB442GtT3BOMfvWfSzkd0n4Y0kyyN6lxHuAV+RHG+D/ADDel+IulvBKl3HEghKKrtqGdXlh/TNa/p1m1vAdZ0lPzdyzEk/5FCdVsfWRo9WppNO3cYOQMfWufr66efjPdG6aQrPIjiVioIK8ITyK3rRpFH6mpRsACSMVQ2M34SCWcKNUxLKDyNzt9t6ItENzMRKSUCgQjOw23296lurIrI7EW14VkLNbyM8sZXfLMfPtvV7JGsUQYKgfSI0Vd9qQQRlyNlAOf96WZElkLMM/y78e9RUYjZAzFjk55OdqiK4BBA1k5yDzRgeMAKUA+lCTyBSWA2oK++iEgAXdo+SN6ruoBAoDKSFOx8VdRpoj+fJ1HJNB3Vt6o5wCCDVlSxnHy74jQj2FLHbuxywI+tWa2624YEZJ7ntUDnfaukrGJIm0AAdqIWUtQ0SFhnFTIMGoCo2p8Y1uKHBo+xtpJXGEY532HapVi46RblpVwM78VvunxCKADGKzfR7BgQdDbHfatZGMKKzGqUjevHfiRIbrqvUEtXmWNZlaWRuW3OrB+o49q9iNeK/Ft8D1S6t4XUxmZ2fSMBmzt+2P71pmM9f3rTzfKziNBpGo8jyfJPmp7Xp/UGhWWO2JR2VQ7OFAJ4B7jPP0plnYxzyu85PoQoZpQpGWUEfKPckgfeusrt5Lma8mmMUZbVJhyodjwuRvjHP/AIj6VVXVjE9q+hLaYokgFxdOAmvSc6E74yOO/eqRtTG8nckM2ELdwDktj7DFR9R+Ippsx2zsqk7vjSWHAAA/KPbn3oaOd/8ASppJG+R5CFzkaiUIOPP9qhqjupnnmLFQvYKOFHj7VI4KWUBIIDNIRnuMjeoXX5siip112cTfyZGPA7VtkJcNrgiG2oDSceBxQ6w53qRjpGKhM2+21VEoTTUykKtDRsZDg1JPIETSDnagFu7s+rmNiAvvzTR1BmGHxk9xQ0m596i71Ae5V0yDUYi1bioI5Cpo6xHqSBezZFKBXTFMXmjpoVocxhainxdqtrRSCrK2fIqnjbTzVhZTKGxq3NY6ajQ250sJBzV/0nqqxXIaZfUT9SaiA37Vm4GIXep45GWQN2rlY6xu2uwJsoQF7H2qaKVJwY5EU6v61R9D6kouIWfjSUBIzuRjcVZqSkp3HORjtXOzG4ivujR4Lxbg/wBKrDbsI2iPbcVqI3y4XGRTL7orFfViBwe1SUxhzE6uQBnO1V3VYliySdx2FaqWzaGT5hgg75HFUfVbcsxWSM4PBArpOmbGcUpIdiQahuZbcfK7ANR17a/g4tQU5IxnFUEkTO2Tmty6534pypHIpyqDT5W1GmA4r0OCQKB2pwZRUYY+aVVLHAoJdY7CkL70dDBGEGqPPvU8VuZ5PRiiLnGSFUHA8702GKrJJxTlBc4AJPgc1aydJjIhbEi630nGxI7H24q5tei20Fwirh4iCuqQ8bZzUvUXyooOhXk3IWN8Z0ucGop+mXtohea3dUHLj5l/cV6DDDE7LoZnAGM42x9add2sMkEkTRhhKpQg8HasztfDz23j1FSiksD2FabpkQkuR6aHDKA4A/pTPhW2/wCnbU2kjY/+RrRQ9O9O4Z45GGcbA71OutXmJYwYVQFFAHAHamysxGCcVPIAx1A5FCztzvWGw8skcQyzVTdYnRreQbZcYA8U7qdz6kmkZ0jaqswmQ+31rpzGKGiR5SVRST7UbD0mRxqdggPtk0lpH6T5xirVZc4A3PitWs4qJrOWAjI1A8EU1Lcvjcg981dSRNIFGkhSc5pk8K+mcDcd6aYrDbHsabNasias533otM96cx1c8UMCpAIsE7kilfipioNRtCcgniqmI4wS2RU5XI3NdqVRgCmls1Qo2rgB4p8FvNdSpFChZ5G0r2BOM4zxUi2VwH0tEykY/MPepSLrp3wwbuJZTMJIpUwuk6XiYnYkcMNq1fQrL0H1yBfUCBm1b6WPP9qD+G4XIUzsflGtBgYTPO3k71ezSpHcBwNyo1Z7kcZrj106yYk6zaRNYMrIHDY1at9I3OcVU9B6LBbTRyxxgAARsDuGKnmrgX0RQxkq0jggnx/tQzdRis0G4yBpUDn6/vWdrSbrDeiiiP8AONz7eKE6QfWldmwWOAWJwRv5oP8AFy33qP8AlXAxjfXvjA/rv7UW/SJbO1/FxSGRR+dTzj280CdUthLI80QA/UQOGPc/WktLkQxISRqHbvQtxe5QKjbe1D2olup1ihUSSNnSpOMkDOPrtVFl62t2JbAqeDXNB+ISKRojvr07Y8/SgT024l9W2mUySSwiS3Ns+BKDuDkjYDByD4rYdE6ZJa2hifS2gAZC4DKRnYeN+Klq4zM86flyAPNC+r6kmkDAHmrxejRPdXcDg4yFjOODyKqTbSICwQLliu5xkimpiOV/2HFCTzkZFLO7o+gghvFIbZjwdjye9UAzFid9hS+grR5XZh/WivwYUkkE+5oeU+lnGwrUrKNMKKevjvT7eBpioCkluPerC36fIXCDCux0gMcZI3OOdqumBFiZW0tsed+1XfSrK5/EqfQnyMblG2qzg6BNayJFPbCIEnBB/wC7g5+Y+fA2rZW3T4YGMipiQjDPk5IrP6v4rulidZQZctsQu+cD/FXgqNbeJW1CNAfIXFSVYluqf4pmuoukSrZoxlmIh1qcGMNsW+3+a8V6ghFxK2NK6id+w8favcOu9Ol6lYtDBKY5AdS7kA7EYOPOa8pksWsLqe6vVVPQJ0JKMlpB4HfHPjOKEVcggs7FrOdjHLdIJJ30ZaJOVAH0GSO+RVF1BVg9OKOQSJu2oDAJP+cAf1oi4lkubiYqWd5MgajkknuTQ7wG9uUggAOgaQc7Y81pEPT4I7m7QXAJt0BklwcfKBx99h96j6j1SW/k/iKqBQEVVGAoHAHjmj3S06daa5i80k+pVVG0gKrcn6kf0qgkJLE1pD8CpCxMLJ2IxUKE8VMBtVQDINsVCqgneiZ13NDHIoJFUruKhmJGd6nU6qHnHIqAV1yc1GQKn0GonU1QxdzREMrREFeQahVCKcNu9SqL9UsMmo2bNQ/MRtXI2/mphqTJomzUmZTUCgc1YWWNQwKxWot0kwoomAlyFG5oD5qNsCwnQjsRXOukaHo9sY8yNtp4FW0ZLPx/WgUuIwuEdSea11t0i3jgjnjb1RIgYOfeuVdIgtI8shI32rYG2tGtP4qDSq5O/tWchiCuD4q0/GFLdgdxjGDWNWxRXywuxRkzsN6qLvp1tNKG0sM9gdqNuJi8jb71XzSsrDfirAF1bosE1sqqcY7N/vWTvPh0jUy1sbqR5FKhsg9qrHXSpBrpKxY8gKkc0oXNPZs0gIBBr2PIQLnNE2sYSVTJsp5pZZlmcBF0RoNMYONWOfmIAydzv/tUp0ugHBFFFo5dvSXCqe57VN0yFPxzlh6oU4APBxvvVeshVSQd6temIwSJwMMWYnPfxWaRdSQJJpR2CjGogDcHtUJVzfMMaxF/Nx96KsVUo4k2JJye5pUQIzFv1Et9dq51tZW87JuWBRecqB2oTq/UoUjZI5QZHGlAoJJJH7DmmQarl1DAGJDuv8x8mpr23UrFHjKKzMo7DP8AxUUN8PWksZMRj+ZOSNwcc4NXssVxqCsNKsRnsdP/AL3pyxiOCMxgLjA2p/z6WLOSW7HilpHSiOFCdgBwBVRcSuz4U6QdzRd1OuwJ1EbYFV0sgMmTsKQoSVRA4dkBY8E+alubNZYPX+VGVdzj831rrq4iMZUsCeR9aimM91aO7EQwIuTtkmtxkFFGsjO2CQuMA996s+ldO1zFn3OMNn/FRdKs2cJI4LBwdS+KvbOLQpYjY0tJEd5bL6WwAIqskRSpBq2ncaSTVO7DP1qQoP8AD6VyTUZiY0awDc4FRuUAxkVtAciaEyCc1ASxO5NFMHmISNGcnbA5NQNGyPodSrDsRitRDRXAEnFWPTuiXXU45XhCLoXUokyPU33ANGXfwxd9OVJSRNCzBDIikaG/lIPH1qbDKtPh2zRv+lYaFysvy86wPP0NX170eG8RpRGqyIpRCNhtvVV0NJLeGS60M0a6Q7gbJ9fb3qzm6vhWEendcnJzgZrl1frpIbZSfhoFAAycMB5xUV1LIxZi5OTk78ihDfLDyCzk7KDxU1zDIbWK4dyBIcCOMYJ2J5NRTPx/okmMNI5BAjXfamx2wuIzcTy6k1EMF4AI2P2NWfRujNJdOkRje5hTDOp0jc7b+cd6H6lbCG5kSONog2NSacAtnc48UEvS4pJVVmOlUT0/tziry+6zBbwaEkjVQucjBJXviqKzhupUUwJIbf1AkswAPp58jwfNarp3QYrCRpopHmyUUs6jdQCD/fjjas2tSKC26PdSzRS+iiwOVIUvudR+XPgEZNHdL6CkfxBcNbFVihlXERGwPcA+N6ub8xdNjjRFykTZQDsANhTfh+bWpu7p0T13yndmO+P6VNXFlD06G2LAIBECWGewPIP3oiW5RImIbLaM6ag6hcYBQMdOcEDk45P0oebQLMAAEkFi2efao0ChYLLNKzEu4zj6bA1VLZmWfL4A1as4yRVscRiTIxqGBmgTcxpnJyw4qoDvempINZUgjHzeagNusOAdOMVYTvcPD6/4eZojsGRCw/pQETC9lcSuYkUcY+Y+Nj5pqWBLqZEBAqsuYJTMseAS35SNwfvWs6P0u2Ny8sqAgYwJGzyTsMfTFS9Q6fAlxMlvGqIuAUDZUEjUfoMY2FX0nlVdO6Z+HjYzsF0jBKvnJ7AVrvh7olrlOoiN0cbRdhjufOTvVZaxrME0aExpC/MApOCcb9/atf06ySygEcZbGc4bzV5u06+RO0SuMMMjnFPxXV1dHN1dXHaomnUTemTghdRqaJDXl/8A9RLG5TrLXEiF4JIRocDYY2K/UnH1r02WURxmQ5IAydIzQXVenp1exlt2ZGSVMDUMgN2NSrHgEYCTEsDpwwP0IoJdceSjEZGM8VsOtfDVx0e5AuIXWOVWCn+n9Kzcto0ZIatymK7qzs8kI/lgjGP/AI//AJP3qvKE1d3tt60cbn8wUD6gbCq8w6DjG9ajKBIyO1EomVx3pVTIrpG9CJnxxx9aICnUDIJGaDfFK8jO5bfemnfmgVDikniIIPY0hOnauMm25oJIYFZMtmhp4BEckjfj3ohJCSADUV8CZB7Cig2cCo2fVxTpAajAzRHam8mnw7EU3TTlU5oD4Y9ZHvVx0uwaeQhf0jJFVNmNhnzWk6DMkc0pbPzDTgGuPTrymntPTTGN6Ht39JmzttVxMiykEHY9jVLeoIpCoPNYn1odBfEEb7CvQvhLq0EvS/wsj4ZHJUnjB7V5IsxV+a0PROoSROjg4PH1FZ6jXNepN8pOKZI5ETY8UyK4WeNHQgqygg/amSzKoI2rjjorZlOonvVfOuatJHVjvVfJPbPM0KzxGQZymoZGOa1EqvkkKnNA3UwztTbv4l6OJ/w/4xMk6dYB0A+M/wCeKZNhmLIyOn8ysGH7iumVnXlTxSI2l0Kkcgik01o7xScAqBp4IqnnQRzE+e1euV47EccRVNR712o55NK0pY47UkaF3CgAkkDetIlhVpZFQAnJxithZQKYkt5YhpX8rd6oum9JmLu2pFkib8hzlh5rUBdMagg/WufVb5hZbYJHlTUJkLR6W5FE/iAUweaAuZADtWGhfT5PTLE/lzRFxcDWmT8qjH1qstWeYlFIB7AnGTT7n1oMLKjIeRk7fvQXNpeNO4Ut8q9vNFTSllZF+QY3c74qi6cW9QMeKtpZFZe1TF0NbhYl/iNqKljq81VX9wpJCV17dEMVBO54qCzcyXK4QM4Iwz/lTJ/NjufFakZo2ysgBqlUNnhuw+lFXwjNm8ZbSp2zR9v0+W8tU1zSBydicYH2qh9K4nvGgmB0wuVIX8oOaauLXosarCXCsVG2cbCrCTWkWVjYJRlraxR2yKBgDBqLqHUFjjIjUZ4UVlVLcTPIpVFbA3JxQkVncXT4iAb3Jq5tYwS2+cnJJ70w6bJw42yM/SrEV56WYnZZpA4XBDrspBp1r0xTLJ6kasAcANv2pk98txNFHG2gtpDuTgLvjNWdjHJK0hQiaONyA++ZB59v+Ku2JIq47WKyJMjAbn/iq+YB5WY777VvYujQwzNdqkcsUmlGjlXVgkb/AGP9DVT1D4TjtXM1q7SQ+sfkI3SM8b98HI+mKTtfJfh2NnECNlSh0AeP1Bh+9bSf0pdVsw9RXHzxk5yPeshaYtJR6fy4AwPB9q0/SioUBh82M/SsdfrcF9JsF6c34cDKgMo1b6lJyM+ah6t0e2lspSsUayx5ZSAFJxuR9x2owTBptS/MyjvxVd12W5/DlVVRqBwc9+9ZjWM1B003Ydo45FEWSgxnIx3NTxxNds8R1IY0CAPsQTtk+2DRPRJigKvvpXA+nip5riN712A+ZiqhhzpHj961rA7ptn+DV41BVZH333DAb/v/AJoX4odWkjEf5gmDjjOanfqgX1DggHHPmhbK1bq8jyh9TQuC8bL8rL9fPNRVn8LWnp2UgZ92+bHAIIq2bqSxgxowkYZGcYAI5X61SdOnNhdxWqn1MSDI7YxVi9ksEw9JQ4Vy0Y/lJ2wQOay3AnW3vxaG4XDxBwWZdyVPfHIwSKF6RfvCukf9xQYo+2n+Y+3FaSziLW7o+Gyvzt9e1VvWLZY7qG4G8pADkd/r77f1potpmRbVCFyVyN++aFuLsJGqA/WhJ+okRABsjneqi66jpyS+/vSGi+odR1NlceyjmgbNfxVwiOJEicMwcD8wHIUnbNViXimRm1BXB+ViODvvW4+HGgu7FopSZUyMK2MoQBx/fNWxndH9KgFlGFiBEegHQDuPp5qO9u4JHVpWXUW0RgJuW8ZP1G/ArFdW6mf/ANTKqSYt4pRAjIdJ1AYJyDtgnYfWtTatPedZhnSRFSUsk0M2dmTug7FgRnPioup47RraE3kiy2x0a3acDKbnIJHfNJ0bp9v123lvJ45VR3KIVl2dV+XVjycHmr2/kjEQhli1xS/K45GPGKJhjEYIAAGdsD+9bnLN6qssfh+0toPTMZZgugyEYL47nG2atYk9ONUyTpGMnmnV1bkxm3XUPf3sXT7Oe7nOIoI2kY+wGaIJAG5qk+J5rJ+myWt1fJbGYfKMB2fB40dx2pagfpnXx1l4iZ0t2UfNGCcOzflwSN8YOw75q4uV9OBpmVpXiUthdi2BxWN6pH1LosfryGO8ikdBNLJb6W1KABwcAEZAIxvV90u6eO1neWQrGZDLGJB8wRgDhvO5OK563hLjqixR2dv6LywXaMGlTDDPgb799vH0orp96vogQ6Zl14zrAK58jtWPtbq56ZPPYSP6luupFjUYVM7qw8djUvR7SZriSKHdyur5QcEe/wBx3qWr5bS6t7Tqdu8M0aTR7qQ3AOK8V6hZlLiSMqfl1Yz4FeydMtZISzNgIxzjuTWZ678Du7y3dnJ6jlifRK42O/NalZeX3cDeiG7qcfQEZH+aq5Eya03Urb0Zh8p06cbjBxgZU/8AvOaqJrMFsxHKngHmtys2AoY87VH1GLTbso5yGP0o5bdohkipHjSaDQ4ySDg+AKupjKMhBqJlo24j0yMu5waHZK2gc7800rU5WmlKCOP5WBrrk6nz7U4rg0x+KAaRajC1KRSBRmgQJSqRSsaaqGoCIpCpyKsopDhW44qtijORsatLWHWyiuXTpyv7e61JGWO5HNVl65eY580Q/wAnyjtQkzanFZjdD6CWq66UNJFARxajVpYJp/MwCqMknsKU5bbpt4WtUI20KEp000jE4DEewrLS/F1rb2yxdPCTuDlpJAQn0A5P129qyXWL/qF1cSXjtJ8xyTGx0qBwB4Fc5xrd6x6PeXLQW8sr6lVVJOR7V5f1aZ42IDDfnfc/Wgn+ILxdQaZ2UncMxINQSXv44kuME1154xzvehZJ5Dtnan2PVLrp0pkt5miZhg6eCPccGmPEWBIGR5FDMpB9q6ZGNratZzXKhz+bUQyDt25qxTo1sluQ0QYsuGJG5qaxRTtkHLFvvmrF1Gg5GaxaYyCfDyC4dHcemOCBviorjoaRXEQhDFCcOucnHnNaWWIK2e5qtkkMspiiI142z39q1LWcGRwxAqysQyDAzz9D5o3UHTJH1oPp6rJHmT5nDcntU10wjiRkByzaayqG4dUzjFVU85dsA5+lFzxNI4AbUpOCBsaKNjB6iPGipjY4/V9a1LiZqPoq/OTnJP8ASrbqEUc8PpMQMbgjsaFKR2+HjAXbceaHmvXmYrGpZgO1S/T8dFMLeHT3FBT9SfcBjvQ1xdHURuKfD09bmz9X1GEzH5B+k+xrcSnWyi8M2v5sISBnG+P61Z9NliEQEqFpyPl2wRnBAPsKolhntLj05VaN1wcHxWltpEmjjkkA1j5VPc+3vUqxfJ600SrG4jQDcAbn71D6SRo50jUzDV7+9Ot7rRb6cHVQs0snqeFbeubYmS9VIlTO/c1WTzerrZv/AI+1Jd7HUD9qrprg45xWpGbRp6kY00hsfSgrm/mnDBcsQM4HOKBkuCTjnNXvRLeR/wDp7sIsUybIRh8ftt961mJ+qe1geU7k5JFbfocCw24Vhu1VNr0j8NMASXVQcMRgnz/itJZtEpCD7Gs9da1zBl44hiMSYw2D9xVWZ3wULEgnceaLuJgz4GSB3oF5E15PFc4uifw8TRBgAr+RR9nPHBbuhxkDdvNUz3aoucjah26gSrBdyQTj6VqwlaFOoqhAQhm/Yc7Chx1N755Fc+mFOkqRjfuPJqpillV2JOQ8enSDkYG+MUTazpNdG4kSQ6mLaVG7E9hn6VMXTrqCWynIBj3JOAeaEtJZ57kxIVDnu3C4+lXbs19byTXMKRRYwgBy4PnNVIlFlLoVUkK7Fsb/APFVA90bmGV0uRhipwQ2VPgg1ZdFmeBHERxIyHc0VY3CM6QTEzdygClf68UTP023jYyWoAyMso4qWrICt5Ht5Gl/7kzHZvG1ajo0kvoiSYrpUZGFGazKkeqWIxVlD1RYoCijUR77ZrFjS9vb/wBGNXXGX4FUd3PIzBpDlW4x5qOa8e5XXqUsv6cYAqva9mZ30YYe5zp+lJAVDIvrDWNvftS34ilwrxxt2G39KDW4dkA/UBz5roroyEoUckbltgBWsShD02BcsSwySEbOVUjsRVt0q+jsF9USaAoLMCdtv/xVTdXQUEElgM4B7GgW6jp2XYEEEHvVzU/E9rfYtpFkRJP4v4mL1Fzkkkldvr9NqtbTqr/6qLvLlSyn5jkgDt/eqCy5YKDpJ+XPYeK0Fn09JI1Y4XJApVje211a3c34j1N1GjB4Bz/zVqpHmsNY20iFEkdY9WArasgnxWntppItQlyoXsd6zOsLysmYDvUQuFaQpkZHHvVQb8xSsmsyoXy+OVB9vFNvOoi1tGuMjIQkZ5Bq3+TU8j36tb+u9uJY/VAJVS2NWOfpVLYme96gs0qQF/SKzIrq7o+ogb86cZxjnJzVJc9XS4jESOqepG4lkeMA8YxncnPNV3QAHuZYxcPCjLgsuQD23x38U20x6CEF1bSw61hKsIx6b59Mjj78bVXdQ6dD1SKK3kupomZsGJMMAQTkgHtk7mmTdXsunejBcu0kkq6GkJw2lTjJ25z2qBryz/1krCXjyQJHfDpIpHBzuo9x3rOqmXo/TumxxNfE3T6dCqRz9u59/ajbH4ftra7FzDLIi7ERjt7Z5x7VTSLdWjkSMGK4RZBk4A7AnirGy6kIoU9eX5sYBxV3DF7cXS26MTjaqmbqkswwMDfbFOvZDcKgJUgjUMbH96oOt3y2dq8cEhEmQC48+BT1aSKb4kt19RtQABywFZF1CscVb3/UZbqQmZy7BQoJqmlbc1uM1BM2ODv3FdGQ4/8At7fXmmyb0yJsSgfzHBqsgru2RSztx5qvliUDI4qz6ox0pG2zY1MPB96rGYlStdOUoRiM8Uw1My/NUUhGa0yjO9RvUmoZqNuKCFqbTzTcUXSxqGODRaQChFOls0XBIXcLt754FY6a5TJCARgc8UdbSQqQnqAN78fvVfNeCKJWjJV28jOBVf1C4ZYvTDElxlz59h4FZzWtxqBcQXYb8PMsjKPmCnj3+lQKh1DNZKyuZYrlZImKuOCDWxgkjnRXRlYgDVjsazZiy6JjTAFRdWvWtLMwoozOpUt3VRjOPrU69qqviCQERR53Ckn2yf8Aisz9aqgaWYSH02K498U4dVkiOl31HihbtyPlVtu57mgHJzzXaRy0fcSQltQjBz5NN1Qxrl9W/Ze1Co+diaZM5J5q4miWn0kaGOn3qRgsihh3FAKSe9EwyaRilV6J02ZRkE7mrWW7QIAhUsO2ay0TSRuUYFTwatLQAAZ5rFhKmvhMbWV4yNYXVgDmqnpMHrTNK+cdj5NXryAJjaq1FEEhC7KTnHipKVKoaCUgE6f70YSPRz43oWZgQD3prXIEWM70Q1QMli1cLrBOTQzzZXY0M8jHYDJrUiCbnqOO/wDWh7S5cznDfm5FDy20rEE4wTjmniFYXDRk4HOTW8iDL+1aS418BgNzxmj+msIbZUO2knmhBdiSMKwxSG4ULp1b1F1J1aRZgCMa0/KfIpbSdWuAVJIxpUHsPag3meIYkhjkjPdlB/ryKktimrXGvp47Z2+1XDWwtJI9AQsMntUF5OgUoOO3tVXbXyx5kdsntQ0/UPUkLZ2zXPy1oyQ+rGWBwB3qsuFxkFsntUzXIkj9NCNR4Hmq6Z3DkNnI2wa3IzaWFSZNQH5d6tLe4bWGznHmqoCSPSWUqGGQcYyKniuAlWzTWmj6o0sZV3OoHbwKd/qRQempwxwM1m4rpnkAyee1aK2uZHiCkMy7AHPIrnY1Kto7lBAPm3x5quu75dZxtintcYOEA1E4AxuPfNN6hAktqs2B6iY+cfqHfNTFCLdj1Mv8yDkVM5iZvUiOge7Haqm5JjbY7HvTBcO+ld9uK1iauTdmBkOMAjIJ5I4p8XUJFUFWYgds5oO2nMSKskaEDgsuT9s0S80Eo1qio2MYAxmpgtl6qy2h1IFZgBtsDjih7aEXTZe4ZGPGlc0AGM5CtJpVcDfsKJtGe1kyfmwcrjg+9RdW1vYywy4E6n3Xk1YeqYINGpg/Yniq2Z7kxC4dAEOAWBzg+/iiLa49WMo5Gf0kis1qUxmZCAMEnckHO1FQkRoXTh92GxwaikVNJLBTjg4oK4vxEfTj7nfFQWqXUiFgYxo75pD6LMW06TjtUFh1G3YokgIznOEp/VUW3QSRKVQ75XcUwDCVYmdiow3Ge9DTXqqTpwAd6gefUCN8UM2FFaiV003qtgnAPfxVp0jplpNG/qXksUjgrkW+pQDwSffiqKR96L6ZeJG4WV5lXIP8N9J+v2q3/wASVqpPhpoLcTQ2LRMmCSH1rIuNz3we/wBKmtodcQ0ZDc7HFSdF+IYhjW0jasAknJ+vFTyXNmJyojUg75BO3uK5a6QyOBldVYMCCDjtirq8vQIsBSAo+U5qoW6aIsp+fHH+9MuLuQ2zasgcjPcVFDtdFJgwbBB5rur9QWeD9W5Pfaq+SYZ3NDz3CtHpJx5xWvLOg5Z84QZJ4AAzmiBF/p4WSSWGV8gNArNlTzv5+x2qOMRwCS6TW6EaIywxpz+bjxx96DaR7icglRqY/QVpNF9QvvxckcgQIAmnTrLDY++SPpRPTLjEisxyAaHe/eeNInWMxoulRpGVH1p0ARMEHalg1SdTtZpHe4QMRxliCfpQl1fJOwMfyqBsnYb1UO407Nv3FRmbGxIrOLrQW16HkQyuFVR8uTsPFUXUmIZzI2pvIOxrmlKRAsCurcHzVbczeptknPGKSFoK4bLZoGX83NFSyAbZGfGd6Akk1EBd2Y4AG+T4FdIyjkbY71JAjpbmfSV1MQGPONPb/f2qVLGOHTP1CaKGH1NIUMHLsN9O23bequ763ZzTsxF+F/n9RST/APEjGPbNaxlDOSzFm5PNCaSDU/4iK4BaPUMcq3I/bmo3YVYlDzAAChJDvREz0NI1bREWphauY1GTQO1UmabkV2aCSKMyyLGuMscCio4xbIZJD8p2GRzXdL9EuWIPqoCw37UJfPIZnBPB/pWf7X+nSXjGXU2XUnJJPH0oe6xL86nINROzYxnamxyadjwaojAKnbY1c/D10yXRiY/LIMc96qWGW24qa3YxSqynDA1Op8WVthKqsEJwSNqoOsS+rczNnbj9qNM/rhJRyVBqp6uSgYDua5cz66WqSdzq5qFt6fKd6jJrvHEm4PNcd67NdkUHLscVMtRLgmplAwN6zVj0KcDWGIFNE+ng024kyDQhn7VmTWVj6+obk1GZPm44oBbkqc5qdbxWG5FMXU8supaFeQnvXSTqw2odnPetSGpGkOOKaZAgOahM5zSM+o5qyJqT130khQVqMTENn+lNaTxTNereqmitYcZzih2c55pC2aZyaIlSV12DHBqWOY55ND1wOKosDcM22aXSOdVAhqUSe9TFlE+u8TZBFSNeGcj1FBPGrvQZakD4qmrU3hnt/Q0xhR3Pah5lEePmzQgel10iCYpNLAg43q+tpnWJMYYDfIas0rYomO4dR+dhWbNalxqEkMmGGnI2wTUtzMTasqnG3His7bXxTJJyx7nirN76Aquv5mxuM7Cseca1BIGK4PcZqeK1XQHSUMwH5WGD9qaz2bqHOpWz+XJ3H/vekU2kUhJmkdNsKNiKoNZhPZ6W/OhyM0IqsUMgIKjnzRkEdtdL8qyQN2IY7++9C3drLaAksGR/1DaoJrfMjqg/Nz9aKLOtwBNkDnxVRBdGElgdzR9t1Rh8r4ceG3pYStL0yVPQkT8wIwwPenwNDGAwOlcncnJqsguoHHyqgYj9O2aje5VPlVts7DxXPGtXhthKn8KQPnhTtVJdW0qz6NDBuMGjumM0m5Y7ggZ4qe6imnlCtDOox+ggBv8A32qbioOn9MnIV/UgQ9gz7/tVrLBcRW7LJG0iFd/TOoVQtKVkKFnQqcYYk1YJfmO3XS+k4wwAxv5q1ZQcts6IGOkA+DuPrQk8YAJDg/bFEXHUGYEE5FVU0wJODirEpj5Jxye2KcgaMguuB711rkOZSBp0kDPn2rpJS53OarKxtJmQgqxBFaDpswuPlmmYfy+AazXTYZLqYQx6dR7u2kD6n3rQLYDpkLXNzIsxjiMhiTOeQAT45yKx01KnkvDHOVJwybEe9Ea5L+JiCCAcYDAEH/agbS76T1i5eNY54p5Qq+o8o/htuNWBsRsNu+e1SJ0y8s5pEmjKRx7NNpJj0/zZ8f2qNarp2kikKSKVYcg0HLKXYKDjJxk8CjOoy4kZTyu3OaAg0G4DPuq748+1bjI2eB4rbREkgjYhjnOcY7+c8gV3Tra0lJinAjLbiXUTj2xQ8k0jSay5Le/NJ6gHI+3mgtLw9L6VaXDrC1xJGmoTSNgFzsFA/r9qB6L8Qfj7j8O/TLV3ZG/7SYMuN8c/mOOdgKqviC8YKLEFgI31SHVkM+nGw7YyR71V2cvpyBtx7imfDW86mjwSmN1xkZXYDY7j+9CW1o9y5Olio3IUZJq0sOo2s/TlluoVumtl1fMdLccnuVH3PFRdL6gbomK5gt7QP/FQxNocAeBkHjYcZz3rNagZ7GSZdKwSKBw2ljp+3f6VWXt4enti2X0hkrmUZkLKeTj8u3AFTfEXxF1Cz6kkdr1GdfRJ1ZPLHfcd8DA3pekdXtOoQsL63jkuIyWeeVhkR52JYgnI4+9aRF066vLiKWd/WlGdKkxK2nz853qGd06Zbv1CSCS3kClllES850qBnvuTt4zRd7dL6bOstlD02PdtL63l33CacfT/ANNY74g6vPd3kjvIWjK6VXsFxkD7Zq8/WaBuOsSyaE0qsSrpSNQMKck5G3PvVUfzbVOx1Ak81D3rrIwkhf0snzStNUJNNLVR0r5od2p71E1BGxyaYafj5qLtbJXgNzIEYZIVGbSNuWY+B475oK/NLnA3qxlitY/muI0V8ZWOIkah21eKSBrQNmFNDttknVpHtnv71NXEFjlZWf8ASqEH7io5pkkYkjejpLmJyYRHqjQamY+B3JGKBkeB0Z1tPTXhTq3P3NRQcpB4FQHajRZSSKWQqV7ZODUL2kqgZAGoZHzDf6VUQB8UREVfFCuCpwwwe4p0b6TSi6TqAiVY8AqBuc75qv6jfeuxI2FQvJnBoeWsSLahck1GSc09qaRmujJuTXZpcV2KDtWKUSHzTSN6UJUVu2lZ9gcUwWzPtqwPNHdR6W9nGZBGVwRupypH+KCSfFTWcNkspVPykMPPFDEMpwdqsDeLgChpdMr7bVZUxBqYd64ux2zR8djCV3GW+tRy28cR0aN/rV08gSK7O1FKkIxRPpIvzIiA/SmmK3Go0qjJxiprhW1ksAAaiK6d8j7UTEn4fbORTAQu2K5A78VM1k4GSyg+DzQRZBplXNj0aGWP+JIztjPynGP96mueiwRoGt2ZZB/MdQb/AJqbF81WN08C19Uz6JNOSjLt9M0GfvmjrmwuVUMSZAecdj9KG/DyZxof9jVTEQrqJHT7g4+TAPcmmNbSJIYyvzDxVMRCnUpjK7MMUqKO9Agp6muKeKUA0D1YjiplkYd6gG1PBqCb1TSh8kZzUQNLk0B9tdmNvmeTA40txRjXkc0Jhkd5MkMGPINUwY09XI3zUxZVjLbRqupJt88Mv+1PhiiVyWlWRfY4NQQQ+unqST6PG2aZNEYXwXV/DLxiquj1kZGwGH1BzU4myRk1VxuQaJWTNYxdW9t1B4DlG+x3FXNn1qMx/wAWRvBjI1D+tZNZCKetwwrN4anS965LA8yzQTFiwwwb8wxx9aGtInuyC0wiiyRrYZyfAHeq95fVTBzqXj3o+0gODCZY2JAIIOpMHcipmG6soOmQpG85Z55YCS0D/KJFxypG4IG/eibS7tuooI5re3QgYVwBn2+tdbvdQrKszhQoUqCdscgj25FViyQWrs0YY6v0t+k57H/3FRRXUOmz3KGaD0ZSinUsQwWxywHf6c1BF8PaArXtx6PqKGREXLg9wc4xt/WiJuuqIxIoKzjbWMDG3OfNUF71KSUnW7FsD8xI2870kosJLlOnLJFDISGyChKkuMgq+Rwcdu29GdQ6p/qNn6+lXkSTSdZ1FVYcA91JHB4P1qnTpEktibpJtTiP1/SC/ozgkHvjv96lsnMSsjL8jjDe4q4adZK9vIrqSDnYjkVtLXrEsiRxm3jnd00HXvrB2we2Ky8EQxqQk+x5FWVjeCBjvpbBGecVnpYM+JOgTxn8cgjEb6RKmR/Dc7Zx/Kf6UGehxQSC3klumnIJMkSDRHj/AMTuw9xV2vVkksREqrIyAOAd9eOMe+SMVRWxiluJLY30CXGGRyswU43yhk5GTyB45rP6o09JsJE/DyPFb3JGsEAo67cNkkNx7H2oJL6xtLbVaookChS7ICXPOcnOPp96mWdkuVlmt+myOsekSm8CNgbA5IIb7jPmpr2y/wBTtmZ7Zkuo8k+mqox9mXgg9iOfvVGSv8Xksk0mGkdixY8/Sgkh0sK00Pw3M7H1TInIGlNWw7/8VC/wx1FRkLATk/KJANvO9a2IEimxCqbHIwVxyPFILea7nOkaiT8zMcAdsk9hxv8ASi7PoV1KWa4/6SJDpaSQcH28/Xio+qyLYpPFAJY8FFDSp874Ocg8DcfWqAeoWbm+c3d3BD6jggsSzYI50rvx5xRUNnDahRbtDcRzISXlbHrY/SAv5R57+9Z531MAcnJ3x3oqOeaSQoXMaysqZG4UcYA8cftQT/EFxJLFboNKxJGAEVdIVsbgD2Of/TWeuEQ757DmrLq82u49Nd44R6SnyB3+pOT96qpTqBFb5ZoWRlXahWffapZAQaHbk1tkpkNJqzUbUqZIoHHeugtZruYQ28bSyEEhV8Dk/SuOwNWsoTp1qscAJkmRWlkbvtkKvhcnPuR7ClqwLa9FmF24vomghgBeRn/KdwAAe+SRx2zRV1BDZ2cJE/qaQSjx6dDvnfC84Ge/kVXvLI0RQyORq1FSdiexx5qJ2Zo1TsucD+9ZVBcaHAKvJLM5ySdzn/JpHs7yFQWhYFhkKCC2POOasrW0e2s3vX0RyOpEIc4OnhnHjwD9ajiSTa4uJZYRnCldCO/vvuR2zTQBFFO0ckaJI5dQSAp7HvQdx6oJDDYbbbgUdf3sya4knkkiYjdmyT9cVWsylTuQxOcg4qoLtVe2i9eYsFbZIz3996Avp/Wl1E5GMDapJpppIg7A4G2onmgHYnmqJ4rgvhJCSOx8VIRjY0Iq5O1EBtt6IdmmM1IXqMtUUppMVwzmlqhMV2BXFhTQctmglXCDOBn6UwsZHx3p+5pVBTfA2NQetrcJLYlWIAx9v2rMX8CJdSCMBI85AH+KtZJjbRhSQQaqL6f1pQ2BsunasclpkSqgOd81Cx9NiV4pwDOMCnx2jsQGG1b1h0N0wO5qeeUSxgj8y8GpFtYkH5BnzQ0rFWIGMVP1UPq5ONO5olY5kZRKjKrd/NQopR/U9Nie21St1AOmhh3z9DVJVhDDCyEaQwI3D70G1jCjHUTjO2DxS2t0MYP96bcsHPff3qTRAUVJMRkn69qeqMWyx396fb+mmSwGeKkwmr5TtVBtjcNFnGN6O1+oMtiq6BkXHepzcDGBWbFlFoo//FSqo80HFISaIRqyam9JD2FRSWMLnJDZ7kHFSrUowabRWT9Jtymwl5ycP/xVW/S5lcqqnA4JB3rUFMjbFMMR8gVqdGMyen3AOMKfo1Ma1mT80bj/AOJrWxxpyd6lUDtnFPZ5Yv02XBIIz5GKVRng5ratAk8ZVxqXx4oGbpsceCygntkVfSeWZxtTgKs7mz9Qn043z/8AbtUKWD5+aNz7g1fUPIMU4Ag8URJbBDkNt3UjDCuKRAZzV1EauQMZOKcDk0mnvvp8mpCoUbHemhVOKlRsfXxUUY1sBkDPc8VaW/TI8j1ZNQP8rYFS1ZAoYmrNOk3bwFkijYjfCvlqNsrGxhDI7NgnUsmBqHsTRQmhtzm3aRHGw7g7ciudrcir6b0prm59OcSwgDOGXTn7kbVaydIaymjkt45jG42OdXzeMj28gVNb3rRW2HdnkiGQTvnf396iXr9zHdu4lZYmxlI8KCKzdag2SeT8I9tIpjKppAcb1WR9PhlUtJcaPYAbfvVyL+z6lA34gRRlAFSRmCavb242qhb4lS3gZbSKV4zsVfTpz5G2e4pJUoLqJsbC5kgeWe4kjIyEUKoP8rE+/irG36j/AKhcelfzpdJoDLkD5SBjKtg6fsN6zVnZm+uTJNK0UWSS+MknwB5q8hsbWwYSQtNcxSLlQy4YEHODjnGxzWqF6Z68FytyrrfKzFSUR/lYHcDxtj2INEdU9CORXhGhJFJ0EjKEcr9qWLq/ULiURQuyjGyRADb7VcxzXFxIY+pNC8DfnhKh1UedWwU8981nVUKW94sXq/hrgRjct6ZwM8VedMtj+D9Z5WhCtmQSJhSPY1HcfEUdgFjtpXmBBGv8ugcYGPzbeaqOoddlugWMhx2B2Ap9otpuoZ0GBo3Q7hlXSSy77j9h981hzI0MrqxBYMdXcE5qzWb/AKZzJIqxAM2CdycYJA9xtWeknLSk75z+9XmM2jmuXd9THNbDpHXIbPowkuY1kMZEUY5LADON9sDNYYOCue/jNEfiT+GA1MGDbDGR9athK1EfVLSTqC3hactI2RAeY34bfuMcftVxJ1uOMpBAFdWiJMmAQG4+ZccbViXhutUMpdSSN21afTx/MTx9aItII45IXbqNqdR+VELO3sCox3/es+WtaI397M7z3K3EcyRkPDJGXi/8SpG6jPttVZ1K1v7+JJXs3ifODqOdf3xyM0M99a3GE6d1a1sHjcsYnaRPVm7yF919gDt9KLtHa2U4hRbmXZYo7ljFMfIK+/bO3fApmGkis7HozpLdSqs36FBLyPnYnTsFXfk+NqYbzoxZWgt0WXU+8w16gOPlGwycb70ybpc14pnliknMzM6y28gC5BxoDN+c9v6CgunWZLvNE83qRsYyGiEbq3fTnlhvsN+9VFbf3RnnJlwH4x49vaq2XGSQat7jqou43hW2KyZI0CEZ/wDl3BqilkwSOCNiPFb5ZqCQ5zQ781MTvTDGzbqpIHNbRFgkcUpGFwKnCjFIIxI+kZoGQxG4dY9hq2yeBVr1HOoHOoaVGfcACh4reOIgjcjuamlJcBBl3cjA7k9hWbVgWO29UM5YRRpu8j8Lnge5PgVJbdLN4ymGSOSMEGTWCmhe5I8fSiOrRx2UFvZsiXEqKZJGDEIpPjHJ4yfoKGi6hbCFR6Ij3LNGmyNj+Y8n2qKlv/wYlSSe6m9UjX/EgOD/ACnT+lRtge1UvVLhGYosavgf95iWdvfPA+gps/VryR2Y3EuGOSNRx9MUA8hbY8ZzWohhYqNs4qPcnHc8e9ToIs6pAWP8vApFzFKHT/8AFVDJ4JlUB9ORsV1ZK+2KCdSDRMnyknI+gqB2LcnJqjoWAOCdqI9NDvvQg2NPDkcGoHuMbAVExxUoccnfNMd9WeBjuKBMkdjSFqfJD6S6tRP3/aoW2Yig4neno2BUddqHvQTNJ8pqeKyu5Qp0aEYZDOQMDzjmo7aJApmlGoD8qfzHyfap5p9UK5bdiGYjualWNzfNq0jO4oILGPzb1JJIHekEatvWYiP1EU/KB+1OR3LZw2PpUwZEG9S/N6Zk9Ngg/VjampIFlnxsNyabHBLLuQqj670UsuobLqHkCoxcoT8pH0pqkli9PGM/vU8DRhdLBHPJLKDmhistzJpiUnz4Aoyfo729qsyySM4IyhTGQe4x4q6YRVtyp/gxj7VFNFbhC+Ap9qaIiR8zD6ComG+nke1NKg16n0oCew2qeO3uGJAjYEc6tv71ZWVoDCHUEPjYgVZTrDMqmQfkGAeKejFJDZTE/M6L98/2o2GxQf8Accn6bU4W5WXCsSnk0Qq6dqzaYelpCo2U/uaZIoiPynapYn334qKRFdslmU+O1ZVIjDFO9XAqBXVSFJzv2p0kihimkgjnAqphZLvSKjW+24H3qN4jJnSR9CQM1JaJh1XRGr8anbn7dqLD1uGxkcGiEvNAyaI9CF/kmASTyv8A7ihpekyglkkQj64oouOUXC64PzjlT3+lMkuFki0SABu2eRUdva3UZDhoyvf5gMfvTpLV55S2UkGM/wAN8MPtUEaoF+cOD9DTnmjIKsNLDHepobeJCrYKsvY8fcGmGxhlyyjHsePtVFVcwNKyyK7NGc743U+Klt7W1Z1AjkkLfpYhsmiG6c0br/EURFhkZ4/fY/vQ89xbvG8USYZWKNLACdY32ALYA8nvV1lYdNitJ5HSNZjCh0SGPT6eDtw3+PFB9Y6IvT1ingkea2kJjDkg4ce45BG4+47UCjei3oIUQkgAF85ztueBWr+H7WaWxnguIRLFIwRoWOlhjuvuOQOcZpq4y6JK6ZETOo2JCHA+9FWZdtyH0LsTjAFX0cNxcR5EdxaSqNRjYtiRe5XPceN8ip1v4YUDHURjGA2dX+Kl6XFP6iAEDj3O9WNkLiGLMILggMxX5tu21CXPULZiTHbojJ8yMd8HP+1TdO6xO74ijDsx39MaCfqRUWLEkXMWmXaNgPmP6T7dxVeYRAzwTgZU5Dg8/Srduowy/I8sTzZx84z+5HYjY++9DdUEDLoxJkEohVSxRh+k+fr3pBner3JYpEAoWMHAA5zUcPRL+W39ZjDCvOiaTS+PoAcfelXe4WRjjQ457nPFDmW4hZpYyxySSynf71U1cxxPBbr+MhRoBsJImDhfY49/PmrARQyQq9tb4zg4QlsHzgcEf2OQay0V5NM+DKFBByWOAf8Ac1aW3UIo7do1LRHSF1Yzn68YqWLqytoG9ZJfxNqpOS0cc2JMjsM9/vT+sSGC3RZIDJAG0tMsgyCeAQOD9azlnfTW8oaABtJySU1A+cj3qzt+pNDMwQepHKukxNlsjsPfB4P0qWGhJPVu8/hrWd1BP5VZ8DwTUkTPaBVE9mr4/iJMCcMP04x9tveiri5v5mEcLPFGdJKL8oBG+O2/tQUnRLm9BZ+o9OhkB/8A+cyMzL9WAIzj+ua1AN1Pq73FuYpFQYJACbgZ7DwPaq23tsiI/hJrmSckQqMhTg4O43Jz9MVaL8JXhwGntkkZgFTWSXXO5BAwNt8GlvGuukdLEUUsCoP++0UwZix/mxvgDA8DJqpgheira3Cn/T7RpCh9RJJi0EKjl2bz9/tRMVjaOYryysLRg3zRzZkCA74OhgCRtkbHP9KyvUL67tulxqzsv4wlyC3zFF2G3IB3Pvt4oGw6tFFC1vco7xH51KMQVfsauJrSdW+J4VkuLG5ga4Mfylh/DEj53G+4Udjz9qAMBubOW86RrkjH/cjZszxYG64H5h31LvjkCs7d30t9dyzzOztIxJLHP0/xUtjfy2NxFNE8imNw4MblWB8g9j71Zyakjk1HY7dsVpvhe8to/Wt71I2hYawXONLAEEjHfGNu4qpvvQ6i0nULZmDkBriL0wuljsXGNsE8jbBPG9S2BjtoXvZ7d544/wAq6mRWO++oc9hgHv7VLFWN/wBdMFxPECtyz7byFoAv8qoQAV77jnjGKdbdUur6xe5mnilmjz6dw0itMg2zpB3OBtnnFCnrcc0Eh6XZQ28mQBG7LmVjuSMnUxA4HH1qvt+tJeS6eqqshH5Zgml4z/5acEr7c+KeTU931ebqEUiSuXZcPjSPmA2JJ7nHc1TyMXbJJNHXdlPYuJ9CCJm/hyRyCRD9GH+QDQUuFYFRkNv9K1EREb1MmVBwdu4qMRSSqzopKp+ZuwPimhyBjJqoUnc0+H82e9Qs2/NOjbDc0B8MTXMqxIyqTklnOFUAZJPtRVtZ3FpeR3F3C0aW4M2/cqRgD7ldqTo1q07SyFxDEE0mRhkZyDj+lWyxKiN6UxnjlfMkkmAABvnHb61zrUig6xgzN82WZBqwNic52qmkVvRK5OM1adT/ADoscvqRouEYDGV7UATnY71qJVayHvTDBnejZEXfGKgYgHGa0gaRcDHioXJG1ESsKFdqCJzmos71ITUR5qh+xFMrsnzXc1AuTSaiM+/NIQRSVQ8DOfzb+TSquSSa7OwApOBUEuiPFRtGAcjeoy2/NOVqKcHOB48UkrEinArjfFOWMOQPJoNlHBNIMhCPc7VIbW6UkAZ2zsc1cQEhTFKjqDt8ykb1BAwWYjPtXP0YHs7EvvOD+9FTSi2jaPZlIxg8VJO/pnKLnI2A81WzepK38XIHiiCOnvK0oMak45wKOmtYnOMRKCDkBRkZofp4jYMmCCBsQcUrTkkgHfvUU6Dp/o6tE3fjFWELNCuSxzQkM8cSanOcdhyamkuFZFdhpzUIjukWUlpIkOe+KiisQxVkiVR7d6OgCTQ40PqG/ipo7UrpZNyu+DTVx3Tbc4HYjai5oiUYYB8A0i5RtRGnfNRyXJLHJ1CpaAlspB+c6Odh2pXg0bE/QipZJu+rIpY51f8AMFqgNvkGNYNTpKJIwkyBh2P/ADXevbi5WMZZsb4XaiGdQh+TK+fFEwCkPpOwWJjq4y1NkaaGZS0ci7g5IyD+1HRGOZcbHHFJKJ4yBGmpBud6LiNLkG5ZGEbod8Mm4zUhsLdn9SMtFkfp3Fc7RzfnRWOOR+YVXX3WI7K2BtWLyMSqM/6ccnHntVB01jdAepCxmBGfB/5qK3vZINXqoRklfmBG47UB03rMsMbOWMjyDBaQ538/8Vo4bu3niijneMyuoP8AEHyOfr2P96CCyvQwIlGc/p9qJKxhldcGPtt+X2qOzt4Wd1FoIZY2JCIxGrnIGc77ZFFFQmA+hlfhgMZPgjzU0gOZwSdy1RLdiNdIABHmiJ1iRcj5Qd+eKqJepiIlUw2P1Af0FAP1W4mlGHbC+O1V1vP/APtlyiu3zMBvir0Xv/T6ZIl2JOiTB27UFc21rfapIUEMoGdKLhW+3Y+4/atRmn2di8s6ywTW2jOCJXClgeRjf+ntV/HHddOl9VWWWF2Clw+cHtq2yDsMHjbascsrKwRWGE8Dk9zWisepQL06aCUsXePQDpyTk5/p70qxdXHUpI5Yr23NuGYgEluSNhkMPlOPp7UT1S1jvIVaONYLhz8pxhWyM6GI4Pg/4rP28dlDECbu4tywJIkUN6o3/Rnz/wCirOw67ZLG0UkepCFOvgMR3I7eR/Wsqzd4k1rM0NwkkUi8pIuGH2oq3ulRFEEkijHzI+Nj3ORyP7VcSN0z4ptkDSGzuodQRz8w0k7ZzuV9uR28VnJbe4sbiS3uEKvG5iYjcah7/wBfpWoDra6KS6+Wznere0u3vTJERK+oqQygnQwOxJ7DGaz9vC8tx6ZyoG7tjOle5o2y6305TJaSQIAcoJA7EP7N5HfIGx7VBb3Nr/qMjR3Edq0vLS27L6ue2fbtvVDc9Bv4UeWP05dGS0cb5lVfJUf4qVuv2cQCW9gUVidXqzM4PuMY8DjNG+jOfS6jYPK0cmJEYg6kYHBUkbZB78EEeaKztpBPdE+hDJNp5CLqA+uKIupYETShBkH5wP0HuPf/ABWnx1K5gjk/Cn11I+aZhFrzwexyaqupRdXnKmfpswlU/wD7iDAPsCeaGKOG7aJgyncHJwcf2rY9NNxc2qTTQwwgH+GY8h1B5GnVsDsfesZ1CC6srnTd2728p+bDrjOPGNjRcXUZrEGa6RJpZcaI5WJ0jnUyjzxg9iatian+I+qzXF8YxO5SDKqCxOCOar7XqnoTesyLI3PzZGPfarqz6pDdwy+pb2NmpjMZlRAj+Tpxvjz9ueKoLrps4vhGwiiST5llAIhZQN3G3HsKYLX/APUEtxIkbEIsp0OV5wdh9NzQ8fR7qNZbm7eO2t41LSoZVEuPGg9j/XFTWttL0KCW4vrZfxMO9uGIIBbID7c8bDtQXRWknvJpZZA+pSWaQF9fn5f1nGRvsBTDVF1O/F27t6ahixOoklse5zVY0gUasgDya1/Xen2wjW8jto3042jQIoHALpzjjB796pYrq1tJFme1haYklwVGnGMBdJ2Gd89z7VuI5ekLBaGe7u0icoHWFWVnGdxkE9x2oAvG+SjlsHGGGD9dqde3aXbBktoYW3z6Qxq+ozVerlHyO1VGi6C0q3iGMttkkCX08jHmp/iDqCqosYbidlTBZCcRjbhVwNxk7981W9Lu/SlEoxqU6sEZGRQV1cSTTvJIzOzEksxyTUxdNZ88iponOc53oYHVUkYYNtVRpfhxVvZJelzSCNbzTocrnEi7p/cirmToHRnlVIri4bPASVGBPnGM88gA1QdAa3iuNd5HLIo49N9BH71pb4dFsAyvZoVTK/8AdPqs4xzkDAII4rnWoHv7penoLeKKB4SugKF2Kjx9981QX5hnZ5/RWNyfmVBpXP8AMB2q7fqVv1i00NaqpEiqzA7xk7BkPgnYg/8ANVt/0aSzU5ubeY6ihEROAw5G9J+pVLz70b0mw/H3axM7Kqq0jaFyxA7AeTsPvQ0iBMk4WtP0mzg6RbvPLMr3EkZJCDPoqBkjf9WcftWrSE6lcjpUMNjbRiNSpeVGw+on9LHvjFV0nUVLKIFeNSc+mjEgsT27n6UPN6lwSY0kKL3O+O/NM6fNLBcq0KsZSrKukHUCRuR74zWZF0TPayzajNAEkwScnSqKOWbHG5AxVNIdJx/mrPq9/IYja4RE163WNQqlvtzVEZD3rUiWpHIPNCzgZyKe8lDSyVpEUrUK5qWRqgZqBpptcTTS1UOrlbSaZqrs0ErNqqOuzXZoOLYpA9NNJnFQPxqO3NSLBJ4O9Ot48LqzuePailYoCcfN2zRUQtGGCW+2KTUUfON6c0rNy29QNMzZDYP1qD1O2+IkvncQzGM6j8sh+WRM/TY07qvT31G5tFZs41ogzue4/wA/vWLtcK2MyLKDuPf/ABW96YfWtoZRJLHJFECdJ/MuSN/f3rmqiVZpnClsHPBBz+1T2tq7nBbnjUpGaP6hb/8AWC7/AESAFTnxtvU4mRbfScE6tQwOPNNTAn4CdATHoBI5yd6DFrPE4eWIshOMqe9W63akgKRz5p8qqFJBJLDg8ZqGK6CNVYkDSBuWY8UdLHHdwI8Jzp2I81XyRSLlSTpO/wD+aMtJUigYFt9iKEGQaoF+YYGcUTHdJv3qpN/lsbEA09JgQcYGo1MUdd3AbAAI2quld1BKk4olXVlwd6gnjKLqQ5B5FUQNLIiayQ69x4oaS6jA+VnP/jmo7mUxE4DA/wBKDWOZiMRtg8HG371Yzqys7lxIrZCAcAcmrJbspknGDziqD54H0PgEe9TrdHFMNXUU0erUuBmpmmVl5rPC7IOxqQX2xGaYuoeq3FzFMywj5f0svNUkskjMTIxJ96tJbouxyaBeESyYJO/eukmJahjmK8Har3o16GdkmOYtJyT+nbYj3qhlt3iO4yPNF2jgokTOVhL6mJGcHjNKkbXo13FeY1KFlCr8wc6mxnfwP+aPuJJAk0bRuzKdiw2fHf8A5rPdNVYIHMU1q5IPzsrByPON/wBqsxd3IWIJNbIykMGdsKDvsSRXKxtB1OG4VBG0bpE5BV+VA8ZFRWNjYShklj9TXsHziRT5B4H0q513UUsc8TqtuWHqRRnaMckg91P9KhiMHVTIpBhmQ5SQb7eG8/4oqjnV7eea3SF2SBiuZBrJxQqXqeoAqAKD+XtWrubG2nmUu/8AF05JDHS+B3NZ7qvQXilR7GIvHJyq8hu4we9WVnFdLCEdtP5GOVx4qSFkBJmLaFGdIOC3gZ7VyiWKQwyxOGXIKsu4pJYVlXVH9cVsE2PV7lH026rAWOf4I07+e+/v3qTqZmuLn0re3kDuolkjVRlTjcgD9PeqyHImVEOGJxnIGPfeibuS6twjrHH6IJ0XEQBL9t2G/wBqmByx3VjN6dzFJCzAMA45HkHgj6VubZ16t04sY4pkcoJkZ9OkY5yeCOxrK9Jmtr63FjcI8ZDa0dDkKcYzpO242OMZwPFW0SS9DQuHtriP/wDkVs7Y5I7fesVYD6tZ/gEnjW9hkKjGCSpKjcfU78Vk1kaKQSRuVYHIIOCKN67fyTyyI+ksDp1LwR/mqZWy4DE49ua3zPiWrtb03tokE88hkR9UZZsjB5X281qPhy5ktrK5tXlWN8GVXwZAD4IBwNvFY+Pp0zRGe1zcRgZbSPmT6r3HuM1LZTyAjDEA+DjFLCVp7q6z6fULOWRMHRKpY6kb9Jz3B35pZuvymyfVImp2ARdIJXBzqHg0AYpVsdSANG2AxXkY3GRVfOWJHgbVlbRw6hC1jNHdxLKOYy27Rsf1Lng8Z81npJXkYu51MdyeSSauF6fNeQBkVRtsCd3I8D6UdB8O2kNkPxs80N8zEgIM+iMflYdyc7+Nt61LiKc9RPRX9COK1lmUand4VfS57AnwMDbG+eaf0r4gvlu40a+uVh1h2UNqG3gHYZ48YoHrdsVuzIiv6UgBRm7jGNz5oO3dkDR7lGILJnGrHAyN6vw1pet9QtepD07UhdUiO2OASDqC5/SDuKz9xfvbqy2zPCpbYKdwoOwzz5J96Mubu2gcxxWygplRJqO57nH9qpyYzExcMzfpI7UkTXQ37CRzLIzK8bId85yMDOfHNI9+nooJEST0towQMfUjvVfIcVEWzWpBJJOWkLLhcnOANhXKNZyeaixk1NGcVWaljJj3FdJhzmkzmnKuagai70dZw+o3GT2qKGPU2MUXJmKP5N/pUaTuVjlEKSKz4wxzgA+M1191M3C+mJJ2QMSBKQ2PuPpVQ8xycmuEoJFTD0MikOecVct1EssJkQS61BlVuHP5c+x25FU9uA5A1YBO+1XsENnOHSQSRekFEQiAPqDvknv3z9qlWLLpfT4ooDM3puJWOJGwxCZwM57+RUXUlEgllR0dSukFE0jGrxXdIsJUab8SHjh4EUi7ye/tR0tjHIgjhjVIz+cg5yKxrTJyO4UoXYrgjGdsZroblrVJPTAV3BBfuB4Bq5vbWwhOFtzI7baQxP7AUOehxxR6r6f8LrJCRFctxnc74/atSpWeuZNQJJye9VztVpe2MttK8coAK7gg5DjyD3oeHpM08i+orRxHOZMZH0+vtW5YziuZ9qgcswJAJxzgcVejp9kCluBLIzH/ALv5SD4xxx/em3bC1CwQIY1I4zkj2NNXGcc1C+c1d3MVq2VAOsDBKbDP0qqlTSxGOO9VAxzTCTUrYpjCqG5rs0lKKiuzS6q7TSYoOpCMmlxXAUQXbtpGTyOKVpi2feoFfApGfegQqw70wk0/XtTSwPag1KO8t5LJKMSNIxYcfMSSa2PRtYiVZnP/AFGtD/4gDAH9c1lr0GP4hvAw0gXDHGO3INaQy+iXyB+VNA87Zz+5Fcq2Ojk9LpuWxIEbSc7jnGahQRzISFC79jTryL8L0M4bLK6lz59v3qk/1EoMK33qIszb6W2JqaIMAAzMQKBtb5mxqY+eOaNN0pG9ENuJltCCSzEjIXNJM0RiilKAah8wBwKAvxqlDZzU0N4fkT0g5Gy7UDZkVZP4T5UjOCckVPC/AOK6OSzmlA9e3JDFWWNwGXHP1+37065ins5xC9qsupdcciFsMO/y85HcUBKhiMpj6GneoGU5GPOe1SRGCVRJA5MTDIYqSM+M8fSmXEbKCTDcBhyNAzjH1waLgYwwswLA/ep0UiNsbqRxmh1IKBriP0CW0jXLsfqdOke2TRiW8qyLHE0UhdBIimQBnGN8dsj61TAcMMUrASIrLxhhxQF9EkWGjBG5BGatyRFKY5VZJFOGRhhgfcUHeW5RyyMCjb6uwpKmKZpDTWLgZKsAeCRsatG+HppEEsFzDID5UrlvHtnse9Vk5njUxShgAAcHcb8HNblZxFrB709HUUllaNeXCRLjH6m/lHmkmtZYp5IsatBPHceaok9ZW+UjIPFMdQFyOc70+O4SMRFVCuuckck+c0yef12Lnk96ong6g0ShMnA3yOall6lK/wAvqkrnOM/381WGuU6fpUyGtd0jqbrbSRZDfKSM/Sq9bxklEig7Yzjt/tVdbXfp5GSARjapHnU4WDX8wwy85rNi+mn6d1mOaQW7IFQjQCBlgDzuf3qa9jnESiYtqV9yf5hw33FZyFJ7VlllikjGeWXFW03UhMrqzH2Oc1nFWEV36w0OquO+Rmq7qNnD06C5uwHKY+WJMDSScftUcd4saMy5GOcmo+p3Ml5010J32Ix33pP0Zn1nY5zn696MtrzCNHJ/225Hg+aFZCM1ExKnY10ZXUC3OJGiRyqY3XjBq/6e89vF/DlgmbIJQE52OcYPOfFY62vnh2BJ9s1bWHV9UpLnDY+U8cVLF1V3ySRTSI8ZjYNuhGNPgYoQbt71oOo3cF82ZFBkAxqHiqmO0eeUpHt3LEbKPNJ+DQdCs51tzIqR3GnBMby6FTP/APo43ParOPpHTepRtJBNZ20qkaxCrBQSfzY8VlryU2Li2ilYpHwQe55p9l1CSN9YJB4+3is2K156S1iDFPfNEucfLH6hPkZB/aopegQTymROqRwxHOBdRvqH37r2z296P6Z1tbq33KrIoADswOr2xzQHXOoQSI0STR5HzgliB9B/tWfqjuk9J6papIJLyNUkUFBbyD5sfqDce2G3xUVxZW9i00t1dPPrwzaDo1+FBwQRySQaz9j1f08vMTJ6XzxoTgA+Seccbd6TrHVDexxSo49Ikj09hobk7Dz5+oq4aJ69dpdW4jUn0ivyAH5cAnzwayyrhsUak4kjZcZbIIOf/faonjU/Nwf71qTGQN2xOWzuaCaQ6cZo+6AGx4qtcrW4zUL70hXCq2oHOdsbikd96iLVRJmpFocOM1KsgoqdBRkUYKZNVwk35qf1iV052qAkzqMhTv5rkuDGcMcqaEGO5xSM+RRRcsKv86HI9qiWHemW8hTO+xqb1RQTxn08Vc9JZpZQ3bv9KoUcuwUDJzwK0fS7XFxFKV0g4ypI2NZ6Xlo0ja4Cm4mZVx8uTg/U08TQx/Ir7A9+9Cz3JlLqkEIkADas5I7DNA3Cy2ZbR6d1dasEPEWQD+VSdi2ecfvXNob+I9FyI5MzOSFRWH3JP/uKo+s+tAFMw+R21akY4zjyf6HvRX+szCJp7hre2JBSNFhwwxtjHKrn+1VcHVby4nWAXZCSNlxJhkxySQa1Cmx3s0sYg0CZFOUVkzvzsB/YUW1jIsfqXVyLRfTCrGBqOM8Y4G5P9ajm62OlTrFZKqKpwV050gH/AP0Ryee1Dr1C+ubd5ntGu4t/TWRAyDyccnHG1MR1zDF09GlhBvIwAWf1QVU4xkqNx9d6pXuiXYx4CnlTvRDfEFy0xcspVj+QKAoH8oHYe1NurSYQ/iIoxJbhdWpAAVHgjkGtYipmYA+D/ah3OeamnYE570O1aRA675FMINFCFnUsB8tM9Et2qgXFdmpnhI7GoiDUCajS02lzQOxXUmqkzRXEmuzXA1xNEITtTCc0pPmiIbVSollbCnhRyaK2fUblL/qrzxgYPyk/z4J/wcfatVBFF1O1RSQrwlCGHOAuCP2rG24/iZOFOc4HArSdOuobdiIySWTGD/NXJV3KEjT0SqlP5W3z9arpOmWs10Ln0UVVUDSAArH+YijrojCswVmxkg+aRpYkUKMAn9OeKiqvqsga1hJABWVlGBwMDYe1Bw5YA5NW3Wo45rIMsLSSoeVH5B3z7VSxT6QAOKM1JNVX1jq/+nWRELo00hKeTHtv996Pu7w21nPdaVJiTV8x2rzi96o88jtsdR5rfMQXB1FoZQw30kZyeR4rRx/H/UYoYY45AkcbltP8w7A+wrERyFjvzU7MRjtVwXUvxDctGiIVUIdQKjGD5qx6X8Z9QtY3UyySMcldcjFVJ76eD96ygJI81PA4XtvTFbL4c69ev1eN3keRZGCOjHKsp5BXgjHaj+vSR64bi3uJGQs1v6bPkLpA3U/y4wP81W9AFulmrzRMqXD+i86DJjHOD9f7A0YnwxevclXkgXDEKq6iWXkFFOMg85Gw3zWWl5Hevd9MuvXuGea2t8AMASjI4AYHnBU79uPrQ1v1AqrJIgdf5TxVj07plvbQ30WTLM6CKaGaAK6AkEgEEg8avB27VVpCtxLLAkM1rdINXoOhxIByY87gkbgb54FEWVpfxRSIiKFjbkZ2H2oRbk+oGidI2yVKfpx4+nOfrUcNqyJ6jxFxjbKnb3xUBggCgiSRT/N2pEPinitb4G0jWPLZIU5APge1XBubXqtq8dwQkuMCQINQx7msw0ctvJ6mzAH8w3FLHeMhBWlDuq9DuemoZy6SwZADjY4PBI7dxVar1soJY72yaC4RJEZf1HG4PHtWT6pbrZ9Qmhj1CMEFNRycEZFa5rNRFs00mmasV2rNaZIXIO1S2t28Eusc8VEwzTAN6DWWXU0mhy02D+pHOVNQ3D/hZlIUGNxkHyKz8Tspq2WGe6ii0ANjO+rjNZxuVPIjmFvTPyt82Kba3TAek/amypPagBsFT3FAyzNnNMSiJEDynSMA0HPCVYiu9dgaUzFueaogcaaaJCvBNPlORUNVE8crE7mp45FDEtUdtAXiZ1hdwOWA4ph275zRdSXE/qHJG9JFJjFR7Ypmccmhq5s7/wBFwSSF74NLeXJupQI1ZixwAoyST2AqohZppFijGp3IUD/etb0+z6VAnqCS4WZFCi6ySA2MEgDYDxms3I1FRL0fqcAMk1nLFEpGqU4KDJxuQTXXfSbq3iikQrcLJ8uYjnS3gjtWkWWwtJYow5lklHpsAxCAEY3HfPjzUVxe29o2hXitSBggQAsPoRz996z6MZqeyvOnem1xEY1fdW1BgfO471W3d27SFRIxXORV1fdQ/EB0cr6cg+fTxqHBxWalOGPmtxmp5boum/I2oJ23p5ORTGGa1ERNvUbc1KwqE81R1KDSV1QSKakD4qHOK7UaKI11wocOakWSoJQ2KkQMwJAzQ+ompkd4xqFATbllOoEA0bb3UinIJB8ih7SeGZlSaPvgOpww96mFs6XCwLklyNBHcHuBUqr23coyz+nru50JiQcIu4Mhx35wPY+RQ0t/b2btFcdTv5HC6GjXGBjsd967rVxJ0xFa2LLHMQqSaRh0jA04PjOc+4rJSMzkknvmsyNWtbcLF1lFkt74S3AXGiUaWbwuc8+M7e9VqdOuI7wQXCPasqmR/VXBVRycd6qbW5kgkV0IyN/P96uIerSXML20gd2ckhkIBOef7VcFdeyBpnYDkk/Xepr3q8qQ26xyjaNSSBvkcftUM7WlvpU5uJV/P82I8+B5+tVtxP6khbSqjsBwKsRPJes4JKx6m5YIATn3pkFwQwTWUDbEihNVKp3qospulKsYZbyKR2GpFVTuPBPY+1AQxrJKquSFJ3I5AqWKZkKkNgrv9KNi6OwEbmeNGYBtDo22eBnzjtUU1mtgFjRCAowCf9qSNIUXU4UNzvTLvp9xE50I8oG5KIdqAklbGk52qAwzgA621DtQlwYpjhYwD2I5NQlzxRMKrbRC4Zj6rZ9NccD+Y/4qoGa0MZxIjIfcYqGWEL+U0Yt/JgK7a4x+lt6cYIbiUekSqk/Mp2wPaqqtxXaTVzkbxx/LGOw4/ehZo4cfK+W8c/1oiv4pM1Iy4zUR/NQKELthRkmimJhVVJB0gA4qGE4Ye9PmorXxRHVwa0vQbAl1mkj1Y/LnjPmoun9NV51R/wAucnHirfql09haKltGGZsKi4yVFclkDdbVwkbqNkOCRyPr7UDbh3kEkxJTOAO5PipFu+sLcRo2PmHyoGUg+x8/ei2ETRM0cKxzwgs8Sfl2/NgeRzj9qiiJHe3sS2fUcHVpA2Oe37Vly8cCNJIwRIwSx/lFWydVjDCRpdQAwADjHvSdRm6Z1G3nmuNcjRRMdQXSWAU4DEZzvweaqPNPiDrdx1GYoCUgU/JH/k+9UTD5qPu9IOSNPtnOKAZxW4zUiYBFFbPjFAA5NTxsV71pBka6TRVrZXHULpLa0gaaZ+EXmgjN6a85NPg6nNGuhAurOchfm+me49qDYdEs+q9OcwNIto82YREZlEjHnCjcK2eCft5qWX40niQ2zSfjfzRlri3CuBgDZgdWdvNYw9TuWm1SO5OdXzE80RK8TQLMrnWxIZT581nF16f0i6g6900vYJ+FvLTS0UQcugwPyjJzpbcFTwTkcmh73r3UFdoIEv0WEAkZZzADvozjgcg81VfBPWLG2QwXDCMyLoLod8E579wa1Upt7h4Yk6lJHf28ZMVx+b1VIxpbO+jjnJXfFZxvVWnxLczXkLiRjOCRLHkMsgwCGH1GcgfaiL7pa31yTZXNqkj7tbvJpbV7HGAfY43+tVifEc0EiWl/0611Rl4rmIxKpO+42GxB3z96soEdrm3AeS6tJWMltcDeVfMZ8sMflPPIoKS4E1u8sE8ciPGcSIVOUPvUKyBHKldLA4IYYIPitL8Rj8K8N1BOQ14ihkCjAC/LkHtnYEUD1Wx/GpZXasqyshjkY/qI/KT9tvsKSs2GWgnuHVtLFQdyBsB9aB+IbJ4rtZ11OkybbbqVGCDUrpLEqx5YsO2NvtVhYXFykLLjUOdPfPf+lNLGTpc4NWPVIUMmqCDRt8yqOPrS2/Q2k0mW5RSf0INTf7VvWMCQtCB/FQsfrgUVb28crfLB/wD2NERWdrYXGWlEhGx1odvsKi9cWsjLHjSD8uDz9aasSyWUUSajFEB/4nvTYLn0l05I3zTLibVbFiwBznBoASl2wp1E9l3P9Kpq6e81IO4HNA3Mben64QhScZxTbK7MDkhsZGkg0b/qmRocBkIKlT4rIj6b02C6TVNK6/8AimBge5NGSdBsc5FxcgYyVIUn6g0zpt1FbnSXwpO22f3o+SzjkDNBcFCRspGRn69qlq4obiwitpWjllZx+lhtke4oVbPXJhn0KBnVzmrWe0luLtotCqyYySec+KlfokjtmS4RQwwAvn/arOjFXHI8QEMbuIwc71BM/wDEPGKfIkkEhjkUqwOMYqf8PF6KvJrSTnyD9RWkCCORk1hGK+QKiZhpPzYP1opZ5ppgqsMjjLY2+tWkV7Zw6VksIhKFwWkTOf8AFDBlp1eGxaOOKGK3i9MCRkj+aTbP9/erL/VoLyLVHOkYX86Fc6l7jSDzWUuXSVm06EXsBwPagFvHhb5GIx3BrPlfS+6n6ZAngchQRlGOSv3oXq99+KihkYEShcFv5h7+4/zVY167LpZtu/vRKRG5hjdcHTkEHimGhRNqOCagmUaqWaJ42z79qjLg8netM0wrikp5ORURbFA1qhbmpGaoyaoSkJxSk0xqDtVdqptdQSA7UoO9NWpQynYcUVwJ8VPExJ0Hc+K6BxGde2RxRtjJAJdUyK5ffVwVNRSWtjPKXMcMj6Bk6RxWgturQ2SGMQIJYQTHIVywcjByewzk7eKCXqbxyLGJCiqcoQN8/agb+b+I7EaWY7rjGKx+q7rl8eoXUkuWKk5+Y+1U5bB3owZlRyCPkGSCcHHtVdMdzg1uIeZQODTTcnGxocmkz70EjTEmmls0w12aBSaVWxTM12cUFjZTrFNG7AEA7gipJuqXBmYtM/z/AJyGO9VYkI4NIZM+amC2m6zKylELBMYGpyTQMpe5kDBS7kb6Rkn3oXWaek7R7qSD7VcHH5WwwI7HNSXcpeYk4xwAPHaopJTKcsST5PNTyxgKu+SBvQDhC/AqREaM51YqPXp4JpjSk8mgIMkgQjt33oUyEd9671D5ptBzNnmmqM7mkY0o4oHK2lxinOC29RZ+epQ4xuaK9jtpFR8HxS3tyskipG3A3IOKrY7omNUjxqBxnxTWMdufnlLHworkpbmaRZo9QxpOVNW9o4e5WXQqykEFv5tjgfXt9KECw3tuFMjZJ2JHFdG0lrbyu8ZmeEFwqsBr0g7ZOw+vtUVk5L2Cwtg9ydOkY0dyfH71nL74pv7yOS39YpbucmJdl24zjmgerdRn6jcyTTMSXYvjwScmq1iRXSRmnXMxkYkmoBk1x3pwGKqHoMmrLpvT5b2dY0jMhP6QQM/ftVejBdzTvxDKcq5H0NVGivumdNtEf17lpJgRmOHZR5Ge/wBap2uoxdepHCkan9CjAFCNOzHJJJpoYZoLG9ZJQkirpz2zUPqnRpx3zmoTOSoXsKTXQF2l69tOsqtgqcjNa+PrK3dpHdR4juYMRkqca4z5+h/oaxKrrxtR1vI0anfnmpVjffE7pfWkXUxEyzh44ZWIx6iMmVJ9wQQD4I8VZdD+ILc2tvayatOrD5IVgRgo4I7g535wazEPWLi46Jd280jSrKIokDcqQwII+gU/vUFkhSVC2yk534rNjUeidQjt7+IpdpiIO+l1H8SF1OGIH0w3g4I8Gs71WWa1MdlIFUxjIZTlZFO6svkEcVbygw2lneJIEX1fXdf1KSNGQT2yM1X/ABV6M9h0+8jjWIpK8DgbDcahj752432rK0PHNEIhqDlhwS2NqkhnhifKoFPt3+tVQkWLGSTSNcs2SF+9axjV9M1tcLk5VsYyv+fNVdxcelNuTIV7nahUupOCSAKnWVZl0uozjmmGhrrqEk5wDoXwKmso45D6twSRwq5xqoURR+uwlL6R42NEQYgO0XqoTkE1rEWwFjBEJoIIlkyBuC2P3NLFdTHLwxoAdmKKAf6VDG4mg3aGInYAjNNfKDVHclzz+TSKx9a0axhl3kSKTI504z9e9VPUbGKIiSJmCn9B3x96mF8x2cDI702YLcqFMun6DJqzUVfqlWxRlvfOuVDbHneq+7t3gfnWp4Yd/wDamwrKUeVYpGjj3Z1XIX6ntWmZq/8A9QLFWJwwXTnzTBfN6oYsSAaDtLC5vEVkMalvyh30lvpRw6OgB9W8CDTkAJqbPvvgVLjSWa4a/jKxwGTTg7LqINVT/iGmMUkcit3VlOQKtLcLZ5WGWV2xzgAH7UbDf+uP4qrleNYzU0xmri0jhGtJC++4K4xSpfaIyhGR4O9Xl7FY3ynWBFJ2dNsn381k5yY3aM8qcH61qJT5ptX0oZmppYmuO9Vk7WasbK60RFc4zQCLT1bSaGpppM570E5w21TM4qBhmgUPtvUTGlJIpjfQ0CE5puaXNR6j7VYpSaaa4mkoHCuIpAaXkVQ2lBNdiuxUEgkI71JFKVbINDU5GwaLqzmmBKspIP1qOe4aUHUcknJNQa8gUjHIqKRnqJhqpzcU0tiiI9FNYAVIWxUTNmimsaaTXMaaTQLmuJptIaBdVdqpo3pQhI3OKBdVJqprbHFJQSBt6meTVvQ1SLxQIxphqVImlYgdtyaSWJU4bP2oIq41x2qa1hE0mX/Iu59/aggEbuMqjEewzS+m+Qvpvk9tNHyTSBToOhV2AXYU1bqU/LrY58nNAC8bxHDqVPvUeTVs9vHcJhpgh+lCT9PkiBYOkg/8aK2sd4I2Bzk1O073JGoAKOBVdDHkijk2GBzXNNWUM5t7XAb5idh496guneexuoCxAkjYf0z/AIqFAzECjfwAmhddRBZGXPgkECosryy4j+c+KDkFX01n6m22RzVTcw6WI8VuVKDxTgKdopRzVQ19qYNqe/NNqhDSjeuxT0XegcqbUi7mpTstOhh1UDoRRiAaa6OAKKeiUVYW8hFosR4Mmr6YB/3rVxxwy9Pi6jFFGksBVJdIyGQ7ByD3HFY+LOwzgVf9Hu5lk9CM/LKNDA75BrNWNF1dPxlhaXQYJJpMUg4yAcg49qt+mpc2/TIBHcRtuS8RAYSKdgN9s+3eqfqNy1qJIZFRhp9ND5YbE/Wqo9evIfkaV2VeAe37VhVh8SdHhihe/tQ0ADZlt240kga0PGnPIHn61S2SpKSGdkbtgVo+hfEXrwvaS3Hpl2ypdQ6nPIYH9JGxqv8AiTp6dH6hGYgghnQywlDkBM7r9jt9MVqVmxG1pGN2Klf61HJAkSHQSWHvUYvFZRqOAfJpzSW8i6kO48NmqATK8cxbA1e4zUy/iLgDV6hT6bUqrEz6znNPa69OIoOTyaqJ8JHEQYBp/mJ3oF7g6jyKYtz825yOMVc2dhDcWxYwKjA4+YE5+oqfhPqkaY55NM9Ykjc81c3Pw5k6o540B3IKk4+hqCXoOhCfXJYD9Me3981diYMs/wAE6mJrVZV1ZEkxJJI/pU8k8Vocq0TRYI9FfyjPIx4NZ1JriOLQuWXON6Y0rqxD6ged9qmL+LqeaEQie3Qp6fylASQo7EdxVeb45x2oYzkKfmx5o61+Gr+9tRcK0URPEcxKEjznGB9Kp+oxfaTqB3FK3VHPfNHRfBl1JGWa9tlPYKCRn3J5+woi3+F7SK0R5y9zcAfxI4pdgc+AM7VNhlZ9r2Rmz3oS7YySFyNzz71rf9C6PcBvShuIde2oTE+gfYHkexrMXPT7uG8No8LGYNoUBThj5Ht3q6WUGoriMVrrXpfR7eNIbiBJpFO8smr5zjfg8eBQt/8ADlrcMz2Mn4cR7uhVmUj+Ze/1FT1E8s6j6QRSM9NlUxOy86SRtwabqrSYfue1dv3pmvHfH3rtRNArEcUzbO9OClj4qX8DcGMy+mSo5AOSPfHigWG0hnTOtlbximz2/oNoeMfU1GW7DakDbg5qqY0aNwCpqFkKnBFaDplrbX0TG5MoWMgKI8DJ75NTydH6fPvam40jnVhse+anpcZbBHalBq2ven/hd4ys0R4cLg/cdqr2RcnbFXUQ0hNTBFpkmO1BGeaUc0h5rqomB2rtfaow1ITms4p5YYqNmrqaxoSkLU0mkJpuc1QppprjSUCZrq411RXcUurNJSUHHim11dQPCZqeC3eU6VAPck7ACoVoqJ9Mbe9A51WGIhcEnlqCcnzUzvnaoHoGnijLVAkbOx2PC0GTUqyZjC+KB0sxbbgeKjEpHFNY5NMJwaCUzHzUfrN5P70wmmsaDcxcbUdbxlwDzU110U28QljcvjZgw/tSWqONtJrlpif0xHinrfCPnBXuPIoe5dk2O1V81z2BoKi9tTB6kqH5cnA8Cs9cjLZrXsA4IPB5rP39o0chyhAzt71qCnVM9qTRg7ijTDp7UO/NaRAyU3TUrU3FA0LUirilVamWLNUMVdRo23ipsUFFoumg7RkU5YwKWnLUVNFETsBWw+GOiozAyNpmOCqt+XPIBrK20gjdWzgjfNabpfWIlkjLsxI3kOeR4qVTL7pnVr7qBUx65CnqAA6FTyu/fP71USHUCWBUjYgjGK13+orf+mYpHDrsVztnyKzvXnje79ZFKvKmuQH+fOCfv396zBXWjlZR33r0MpBP0iNXUSRpExCvgukZ2fH0JDfavOoPlkztW86T1i1NrCzxqZrVNmzg4zj77cjvVpFB0ww2Cq0arNMy/M7gMApOwAPB71d3lk3WOkSGO1i/FRj+GVjCE77jI5yM896N6n09LyC0ubO3hwZMHJVSgI2XO2QTxncVPEWgjKMCkmOG/wDeKzpjBXEFxYyCO4ieJsZAaoGLzEha1HxFcRSdKcSH51ZdI76s/wC1ZW39V20QRSysTgCNCxz42rpKzYfaj0LhXddeOAePrWgtOoADDjnvWdd3jkZJkZHU4KsMEH6GrKxmsfSxKpdz7kYFS/SLK4uwUIh+YngDvVRLNcyF1KOujc5HFW0fSkb/ALU7orb6SMk/fxTvwFwcLcRpKo2BDZP9OKzFZ63UzzDIaQnhRy3tR930a/kiXVEmRkopkGsDx/xUk1onRpRcR+qHbOgOBhPOKM6V1CS6ZoHZWOMprP6hWrTFX0+0W2Inn0GQjKKx/wC3/wCRHn68UVJ1AR6Cs0khXs4qzn6Ikrs3qwF239MswAPfgZIqJPh+2cSLMvpyZ/LDISAPK5581N39XFXJ1ibJYyHJ4xsB9qS0klm1FLmONm2w5Iz96S9+HrqKfTCDJCRtJjj6+9VMwltZ2jbIK7Z/zVmJ9W9vcyRXo9YsGDfNWknvMW7FTq07rpPI+lZGGUzIgkYBl/KTz9DUi9TdDp1YIqWEqSaZpJsA7k7UW19PYBEjAEfZgv5j3+poJOoAyiV1DOOGGxqxR16jE8T5JYhlPfUO9SrCT2M3U7SV0t4zLKuGXjUR+VuOapbf4WvbhdcmIAWI0tnVt7cVqoz+DjVXDHtknapXkSUHMrDPY801cUVvZWHTYfwk8CXEkv8A3WZeD4Ht/WnXfwza3YdrZY7ViwbGolV8jHYd8eaOurLWFIyccMDvUpYWdsVEjAjcggYNNqYBh+E+nxjQ1xJLMB83YH6Ab/eh5PhmWK4BFw7QH9Q3dPbwaGF/IlwZA3zHPBq1tuoFoAJGOeATV2w+KTqXQPwkbMkzTMWyMKPy/wC9Dj4e6hiNjEuGOCFYFlHkir50m9UlQgGMgg7Goh6m6vcxxnwBU2pkNeKztbZYdL6V5AfBJ8moG6jZlfSFuwHG0nFNurWJm2ugh8tuD/tVRPC0R2kjkH/ieK1IH3MxikKhmx70BIQST5p80ilRuS/ehyTWmNcWIphNOO9NxTTTa7NOAzXFauhAaUGkrsGlU4LrOKITpxkXKsAffbOO1DjIxRVvICfmcjHFQlDmwkI+TcjkHY0NJC0bYcEGtMxiuYfmYBwNtqq5AJmKO2ANgaaqqK7bUmKMkthG2Cc+/moHixxQQ0hpxUikIoErq7iuzVxdJppNJqVME1Ovpd0+9QDxxux2WrO36XLImp2WMHjP+1JbvErBm4G4xRAuJLh9ESlie1ZtA0tktuvzD1P/ACoUwCRttqsntLsnBiyPKnNHQ20drEX0gN3zz+9TTFEvS2KF3bQvYmh5LZo2Ok6x7Cri5X1/nWUHyp5FDGJ4wS2cHuKspiq05bB2rpSoGAo270S+lSSASfehJc5JIxWhHTTzTqXRtmg9oUiVCMc9qVLJVXJFNhBCjFNu7swoFJ3NcWlR1p1GdPI8VnS5Lc1dXf8AGJJ71TXCaHJqsnK2TXXEfrwsnJ7ZqJGqdGqopmtGVtJGDxVfeQGOQjFakhWkDFQSO1VnU7VndpMbntV0Z4rSBaIkiIYggio9GK1AiDJoyJdhkUKGWPdqeJJGCthlB/KNJ3qixhQyOqRo8jMcBUUsSfAA704kKxVsqy5BDDBBHYg0lh1y+6LcqYnkhYEalyVzjsa31n1+Drdh/wBRc2odt9N2qyJq7EA/Nn+lZtWMGCG/KQacAeMHNbwx9KvVMfUV6E40lTIiskqjsQUAxQV18MdJ6bdiSQ3d5amMSCNGwmDscyDcjxtkd6mrjI6yPenR3LxnY4zWmm+ErfqFssvQ7h3dX0PHdyquvPGg+RwR32I71SdR6NedJkjS+h9IyLqQhg6sPYqcfaqCuj9QeO7Qg8GrP4lgX1UuUwI3GcZ7n/nNUVoAjhqLvbprgRoTkIMD2piaDyRxUsNxJEcgkVyKCppAooNb8O9QW7t5enXD6luV0DPKnsR96Pt+o/8ATJDIuXjGBkYwQd1rO/DEQPVIUY4BbbPnG1bNul2cTNPIJmlL6iS+2cYO39axWoqbnpVp1pG9WRohHICrIBrwRuuf80U1xDZQJa2aehCuwVfPk+T70VPNaxEBnAjYYKKoBP37UEvTvVmb+OWiAyGCZOO2fBqKj6r0WHrtvHK7Ml/oKRyltnI3CsPHg9qzdnZTdOkdrpdEqEr6RGcec9vpW1ETRRxxOyF1+ZCeCtUnxVFNGyOsXqawU+RSSpAzv9jzWpWbFa/Wpop9UWEX+XsftUh+IZpAQyqQewGMfSqGSUo2GBVhyGGCKb657GtSM6upJkvkKyT/AMXIxq/V9+xoLW/T7jKPnB+RxsDQHqMc7806WV5Dl2LfU1cNXw+IJpYwrSfMu4bv+9EHqInZLiNiHGzjsfesuJMDFOS5eP8AKxH3qXk9NhJdqrFpNJUjcatgw/waqerC0vrOS4jiVJ4sMcHZl7j/AN8VWfjGkGJGOPaiLGaMGRXOpGUqR5FJMNV0ILMcvgg964x/xMtIGHc0y6RrWZomxkeD27VBrJOa0i7sbSCTZ1Ze+tmxt7ea0FvCiwhYBGPocVkIOoy/IjuSi9vFXUfWo0jATsMb1iytSxZvLPbNiScMe6kZpTfR6cYEbfYiqi46qk8WGxn/ADVTJduWI1bdqk5NaFuqblSdDjbI4NAdQvS5yH1A9qqxdNnc5pssxcbmtTlPR/qZNWdjLC8emUat+5qkDEd6kSYruDirYmtOkUH545HQd1zkVV9VdFBKr/8ALO9DRX+lcEmobm6R0Kk+9TFtCyXJPehzKxPJxXSEZyKiJrTOlZsmkrqTNAtNO1dqpCc0CjalB9q5QWICjJOwFaOz6FavaKZ4pfUP6kJyKfhjPPHhQ3FRg45rV2/RUjQoZYyDwzAf2800/C9q6OEunE2chiuFX7VPUXKy+a4NjcVa3vw7eW7ARx+uGOAYvmyf7imyfD88MLPLc26SBC/okkt5wTwDV2GK8TsvBNdrzzUaqzHAGaUqyncGh+FZ9sUw71xGN+3miundNuOqTmC29PWqF2MjhFCjvk/ah+gWHvUbCtTH8GTqQ15fWcMOnWWiYykj2GAP3ND9Q+GhHF6/TZ5L6MH50EWHQecAkEfTenqLjNkE9qTGKLKqAfY4PtUehe5A/wBqaIgcUZY2rXUhGrSq7k1GIU41YNWUKKsAjjYKSN28mpVTfg7FV05JPknmpVaGBNMOBnn3qqZZxJpIOaT1ZIm1NnPb2rOKtvU0rq170Nc3rMOf3oD8STnLE5p63EbfmXVTARbwszKwHPGNzRjQqowUZj70Jb3gTOAMCnG5O59UgHwM1MNLNYwsMsVj7/LzVbP05tWY2Djx3qe6uiHUqRtyc81F+IOr1Exk81qaaGkgCHDAg+4xUDABTvR4MswJc/L71Bc2yhQVkGf5TWh65ZyCQADFQ9cg/ghxyKj6c/pyAZ1VL1m4Uw6APzcVxVQuwKZFVV1uSasSrKhBqsuzp/eqwgDb1MrHFQRxyOrOkbsq/mKqSB9TTw2wqiZD81GC2FyvzEDbmg7eKS4lEcQ1Md+cY9yewqe6ml6cNLqu65DBshhTALe9EQgmNiW96qOrWadMthI7qXf8qg8/8VNP1q6R8iTK5/KRtWe6heSXs7ySMWJ/9xWoqFpCzZbGas7frM0USoXLBR8obcCqY0qtWkWF1ey3cnqSNk9vapY7rCqASRj5h5oBDmpUX6VFaIdVt7uIhrC2hlVfklgBQ59xnBFWcHVJH6XrjnZbmzIZPm2ZWOGXH7H33rKQSaOKkM7Y2zTDV90/r17YuWjbY5yv6T9q0HS2t+u2M9t1SR10zLNFIrfMjHZvtjn6Vj+l3EEk6x3UrRRttrVNWD9PFaqwI6NdQXEoiurWQao5IzlJPPO4YeCKgpJEazupbdyNUMjRsfoefvUurUuRzWi6s9v8RWF3NHDGLq1UzRPpAeRF5Q452/bFZRLgBNicUKPs7eS5kEceMnuaJ/0x4ywdhkeKj6XcA5PDAVpbKLp9wCssjAEZDKcMPt3x471KYrumxGG4jYcjitZfdSBWSMkH8vHnAzVZYdDmF4MaJ4sZSVDhXBGx9t+R2p8fTJGwbqRbfJxpYFmJ74H181mtGiISzIZGwoyMd8ec+1FTdQtunOs0SwEHZ8kk8eOPvUcsVsEkjuYbiNkYKjrJhnB55+Ws71iCWzu/SZzIhXXE4GA6Hg4/oR5pBqfxlj1CBZ47ZWMX5lAKlR5G/wDSj5FEsatExV9Iymedu1Y7o981tKVG4bkE1qBGtxHFJE52TSc9ucUVlfjDpYRh1BZR85VHRjuT2K/5rMBSeK3HXLKXqlr+GLJHOj+oqvw5xjGe2RWLTMbkHIIOCDyK3y59GhsClL5pJMHcAVEDitMnOTTNfvT/AM1MaPHtQOEnvUsUpHBIofQ2kkKxHkDbNIr4xvQW0xjvokVtpE4b28UO9iiR/wDcy3OexqODRIwUzLHnbLZx/SrOHobzKcXcTNtp0DUMe+9Rf1TacUpJHBo3qHSLzp4MkiiSH/8Akj3A+vcU7pXQ7jqyGVZooLcMFM0p2bzpA/MR4qmK/WfNMZt+aI6l0+fpVz+HuNOSNSupyrr5B/8AcGgyd6IeG96XVmo84rgaCXVSF6jJpjGgkLkd6YXJphNdQKTmmmupCaDqVUL5xjYZO9KORtmj4LJGy2Qu/DHJoBBaOYjIAcAZ4wKH5OxBFamC2gB1XAeQjgfp/bvREsFjd8hGwDgKAMVNaxj0Yo2pcgjfbtRdt1G4gY6ZCQ25B3zVv1G0h/DsEOCq98fNWeKlDvVn1PxoIOsesAjlQDyDTX6g4bRryM96o4ZRHIjEalVgxHkA8VtbYW/VFUFYorJACWwB+bhAexP9MGs2NSm2twXgJZiD5HNVc8jwyF1ZJUfYjkfQirSfo99AxFpbvcQEZEi4IX2JzzVTL6vTrhxMvpvjOht9j39/tUinvZWl4DPEfSlPOCNJ+o7ULc9LjaBmjmPqKMlWGxPsRUq3MJLN6a5PGBxV50e1shaC/vkZt9cYxkDfA2/mJGftS0wNa9B6fbssB6TPfTIgW4lDMdLEZOANgRn+lEXNlD03p0FlYOPw8rkzXBX5pAoyzP8AQbY42oS9uOoX6mTp0V3LAzNrwAGZs5OwO/bce1R9L6xAPVkvleYoQHRhq3GcsQe/A396n2rg68u1tLcO93LFJIA8a3EGpVHbAXYNjfcHAIoCPrJV0aW6hkjByGhUqCfJIAIY+9ZfqvUZr65knmcvI5yxJ5oKOeSNsqdjyK1Ij0HPR/iF0/ExrFKSFeQbOwG+zDv23FTi/wClWSSJZ23pxgbLEoGr3Lc/vtWFtrxvJGf6UUbiVRkEjIxzUw1N1+wh9MdQsFUQ5xOq7emSdm0+DxkbewqmjlZdsnFXFnP6jtFOC0UymJx5B/8Ac1SiMxsVbOQSDmtINS7OQSMmjGljniIKgHyRVYj6aeZz7imBkwCMRUXqBeKcyvK2FGaceny4ySo9iaDkudAOFFQyTFj4pjo0ZwykfWozREjSEgAmlSTSRUOrFdrxvQWDTpo758UJPLrORS+upTBQHHfvUGnLbbDxVV7L+DCrtse1Azq7tobtVuXXRmh3WMnVkVxaVz2mtMYqhe1U30iywtLowEjOQGJ7k+BWwVFYZWgeo2nqkuAW08hdjVQHaXktgy27CJFBDqsRGkftUd50zpUUzzMkixyrqSJXwFPt7ULcvpgU6S7A5BJ2oKa6Mker5jJxv2FUPnuIbcLFbRqg5Y5yWPuaDvj+LjALYI2FBTTMZMk7+9Mku2SMntxSIreq4gb0ict3qqK5GaOv5RcyGTueaBZq3EMK4rgKXntk9hV+ei9N6dZw3F1ctNcl1LWy40Y7gnnxVaQdJ+GOo9Uh9eEQQxNsj3EwjEh8Lnc/Xim3/Qeq9L1tdWUyRpzKuHjH/wAhtV5F8VrK+JrS2eMDAQx7Ae3ip+kdUtvxEkNyHktZVeNkJOGVhjB/37VBkInOrejGTUoNXt/8KdPtul3V7Z3V25iKlUmVfyZxgkckeapYEMgwBk+KaIFGlq1nwu7dRZ7VgGVoWUo7EBj2x4YHcGs6YT4NE2M0trLrjYoeCRRGt+EGt3lKTTyxSyq0QKnGMgqR7Nuedqq+qfDd10m6WA4lhfPozKNpFHt2YdxTXeSHqJnSQn1QJwSMH5uRjyCDW6g/A9e6fHBIGWVQJBobS2oDfHbJ35rG4rCRJ+G2Y4omO6AYDPeo+sW/4W/e39VZQN1cbZB4OOx5BoPBjkGSK1+j0Oyufw9kskZYI41AMc423H70Bc38k9xrZyT2qstr6WO1jjZwyFQwweP+aabpfOaxhrTWlwnpBJV15Os57GndcihuOnSS+lHMgViGAwyHGQR/8gPqDVHFdl0ATkVbdHuso6TEEE7A+O9F1mbbZq0lssyxJItwqKQMqRniqO/WPpt3PalNehvlfODgjI/oadZXDXLaPXSIAbaskGqjTuBPpMuFk7OBkGsF1jpt3YXMjyxn03ckSLupP+DWjjvbiOX0ZCdjjbcfbzVleLDfWboyhlZcOnf6/WkuJY85JLDvUZODRLaYyV8EihX3NdGD1apreNrmVYgyqWONTHAFDIcGponKMGHIoNl0rpEVrD6sUrsWxqlAIx9vFZ3rvSP9PeWSRwGkk1RgH5WB8VLadUmhkDq58bdxVi9ueuWBhBCNHIHQnfA3yP7VnW/6ZIEg1NHcNHjScYOavl+GbYLhrmfV3wBjNd/+mbTTgXE2rI3wOO+1X1EkEdF6lJ6Xr3EjSb6ETB+fySe4pvVbyYyrgIiruqIR8n1xwaMNlIM6BrjIARA2nRjxVHfRSxMdeoOOQeay0vuj9ZE2m1uokkXGldQBx7b9j3qn6/8ADkdvGb/p3zW/MkJzqhPfGeVz25H0oG2uWSQFT9xWjtrpLyLcYZlKyAbggjGceafifrEYx3zSA4qx6r0O46SQGkjnjJ0iSPzjbIO4z+1VuK2xS5zSGlrqBhrq4mk1UCmm967JrhQLnG45o+26iYgupA2P7eKAo7pFpBdSus5OANsPpI9/egfcdTe4bV+U9qhkuy7Zxj6VdL0Hpu+m4uHJ2GCoxXH4YhZvluZVHhgp/rU2NZVA8mrzmoDzWui6FaW0RBiMxYYZ3wf2Haqyb4c2UwXGsE4YsMYHn7U9QxSDHfGO9X9sRDYW1srN838aXxqPbHsMfcmpZUtFkWA2kLqMLlhwOO1T9WijjQvE6nKhRpGBttUv1ZMXPTup2vpMykqVxHiOb5txxxge5FGyS2XUF/DS2wu0IwcnUy/fkH3rA2l9HaszOhdsjAJ296JHxHN6fpoFjXJOlNhzU8rrWx/DHTo8tBFEWbZhK+dI9qC+I4UtbcQQnQBpUKp20qMAVWQfEkpZXJwwGNu9RdU6mlyokwBjYgGphoW8uTaW0UKPltIZiDwTvgf5+1B3XWZLq1EMj/ODu+kZYDyec0LPceqx3qBhkVuJUE+lnJXOD5O9QrsaIZKZoNEWfR7dLhiGmEasMONOTRk9qEbRjiqe1ne3cMvnNau56nb3oXUBpI2xyD5rNaC9NsfVmVdk3zqIyBVP1CzW0nZVnSdSSRIAR375q9imUROiSlWI57MPB8UNBapczpHdROiOcqzqVB+9JRni1MLVqn+GOnmUK8lxAe6agwPuCRnFZ3qthJ0249NjrRslJP5gP8itSpgcTFNwad+LbzQxbvSZqoIe4LjBOaHc712aQ70De9dTljLMBxnvVgsNrGo1xq5Hmiq5dzii4IYwA0m/tnFSP+GbhNB/8dqHlygzqyO1Fes9Qn9P02Vh8w4FAPdOTztR96lsgTX87KMDegZDC5ysapjwea4qNtLhTHgNgmopriSObRI4AI28Eear1kKP8nmiZJ1mi0SAfXvRNU3U7kpIVUfL5qtEhc77Zo6/wXwDlarLg6dl2qolllhjXPpI7DyKFuXXqFngLhwcg1FK/pRs7HYCqWPqVymplndAewO1agkmsZFByD96rXGhiDzT5bl5HLMxYnuTUBNaRNDN6T6gBnGxIziuMrO2Sc1CDTwaonjkINW3SpY2k0SnSp/UBxVPGcmiI2ZMEGg118ZIelXlvLMoClNl31jO2D471Q298lvI2IwSRjmiLXqryyI04DhRjB4xjH9qguLa0uFke2JikXcR9iPb3qYo60mha4jEsbKjd27+4rVdN+ELCWPT+KjuH2YEZBxjjINYBLhmRFJPy8e1XvReszWUqjXt71Fiw+Iulf6XHbXEXrNzFNqOQjDdfpnJon4X6kUvYSxJGd8Vb3pHxB0+SGNlMkkBA7YIYEZ+42+tZOwLWko1fKwPAqK2vXPwXVkuLVoY4rlSfSfADK2nUpBAzpYZBBz2rCIjvMEI0sG0keDnFeircW/VLYRSR/xZowiz6Rk9lbPZgcZH+9eaK7xTEP8A9xWIb65wf65pEWMryQOYnXSV2IpBMSeTSXd01wkZYAkZOrvQ8b5aqi2sblkbfcVZxXZeRQNt8bVTwlcZqwtNAZJCMjO9ZqtBc9NsuqEm4gKzGMD1o2IbIHccGs3J0y8tpEU2038QkRkIfn+h81qY1kREuFJ08fXFB3XUblIZEVyEcjIzUUDNFNYRxyvHKjsBpZm/Kw5X6jY1ZWnWFvrcrcELKoJEoHGOM0zpt+ZY5oLgho2j4c7ZHH3pY457uXWRCkka5DZ+RlJ4OP8A3eoMp8QdIuOn3TTnS9vO2qOSMYUk74I/SfaobPoHUr5nWO1ZNBwWm/hjPgZ5NbueyD2jwNCHBXZOQpzlQD3weKq4OuNHI6T6zn5SH3we4xW/SeVHN8I3ttBM7zWrSR5IjRi3qADJIbAH29qqU89q11/dyiW1nt9UiMdIj0lhqH6ceCKpeudKPT5oriGF4bW6GqOMg/wmH5o/sdx7EVqVmwEhI4q46XctCmM4J3oK0srmUlVtLlyBk6YmOP6VZW9i8R0XVldISuQWjZcDzxUtWRNc3JU+ooZl7sBkChvxYzq9TY81LM8/TsMp1W3aVfy/QnsajlntbqNy8KLIBsy7E1mKBuLx5ZDucZwKS5NzLGjmNiCNOrnV7UC0hDZo+x6g1srTKFDAaQ3cn/itYiws/hjMJe4vLZJAcNGx2T/xLZ2b+lTwWKW7v+Dnn9eP5XimRRk+xBqqs+rGGQS4JkDZB1bftWlg6lul0YP4ki6coo+bHbOOP61m6sMuOn2nUY41um1vjJAOAccZxvtWY6h8OzRFntY3ZEXJUnJP081rjNa3V0kdxb5uV3GhiAo8HFESGzDalMgOdtMmQPqO1SXCx590/od91NGlt4l9MZAeRgoY+ATyavJvhVWsBCpb8Yi93JUN4I7A+aI6j1OSyuPSt2EcajKhQMDO+eKYnxDKYlTJ9QMMuTnIrW1MjHzQvDK8Ui6XQlWU9iORUeK9EuYen38bm4sbaWSQanITTJjH5gRvmqG86J02ZPSsTJDON0eWTUJT/KfHsRWpUsZmuqw/06a1Yfi7aWNTn84xvXQ9OS5m9OORRkErqOB9KazivpVODkEg+1WJ6Bf6WISMlf0BwWP0Heq9kZSQVII5BGMfWqYmjnkBxrPOa03TiTAGkZS53GDms3a2jXAZtQAGwHOT4p0nq2zgK523GDwazZqy42Hqrp+Zs+9Vst0kLOCCM/3qoi6nMg+YlvPvRfSrabqszPKGWzhOueTsAP0j3PH3zU8tSo5Lj1XaQKdKkZYA4HjJoiaT1LGEZB2JyPr396sx1proi2bBiPyGPbGk7afsOKq5OmT2U1zbFZHiTDpKVOGUjz54zWhRXMbKSe2eagjLMcAVaXEQZdDdqrygjbbaiLDptmbu5SI6sMcHTz7c7VZ3HTOmW0InnuppQdhCmBqPkv4+g+9UcN48AwpwfNNlneb8zE1FRXyWyyZtmkIydnxkDxnvQ4dqlZRTNIoGEk0oWpFUUpXfigYFFExMQOaiVafxRBlqQz/MWCruSBnFXH+rroCrIWTYNG+6n3H/ALtWdDsBgEjbGxpRIc8nHipixtobi3u7bePOkZweRVV1Kz6Te2bqI2jePJVg5yrY/tVfZ9UeMpuFYbE85HvT7kxgPLAcqVI9M7/b6UkWskeKTNOYfam4raOzREaR6ck70MTik1GgnfAPy1G0reTTAxpCc0Q7W3mkMhPvTc0lB6bdSsZTvUZYgc11dXFo+IYyajmY6a6uoypr2ZtRFV8rmurqsAHU5mWLQMYI3qiZic11dW4I80orq6tLCinCurqCRalUnzXV1ETAkDanRk55NdXUE2gKRjaiYyQRXV1FaDpd5NbWl1JG2GWIkH+n+TVfqIbk7V1dWVrV/C08kha3ZyY8FseD5qi+K4Ut/iK59MaQ4SYjtqYZP9a6uqAIsTEKgRzrrq6qi3sR6gYHxVl08aiFPANdXVKraWQDQQREAqw48bVmbxiJ5Yx+VWI/rXV1YVChK7g7jcUbDLILcSayWYnJ811dRFtYSNcW5MmG0nGOxB81z/D9jczvdSI+vAyqthcjbOK6uoobqkI6RbwpZtJEHOW+cnO1R9DvZp0nWYrKisPkcBgccHfv711dQXV76ohiaO5ni9MlwEbAzigo+rXQu4EEhCzMS4BI3zjO3c11dVSC5naXp09yMRzRnBaMACQasYYcH9qxnXYYoJ8wxrGssUc2hfyqWG4Hge1dXVZ+lZ2bY0sbH0yvaurq6IZqIO1HQX9yiBRM+leBniurqlItuhQrdG4eUuSmkDDEc5zxT7wGz6jNDGzFExjUc11dWVAdaGm5IGTlQd+1C2VxJA5kQgMuQDjPeurqA78ZPMC0khZh+rv+9RRsS+Sa6uoLub+OvpyfOjICQd6rrbplvHDJKqtrViF34rq6oC1kMajSACVyT3pr2Vvd4mniWRx3b/3eurqIYIo1+RI0RRxpGKpuq2qW5Qpk6uc11dVhVa4xRfTZ3SRoQ38OQZK9siurq2zDY5nSfKnBzVzd3072gJc/MASO1dXVlpn5p3Zt8VFnUd66uohrqKaBvXV1A1qTFdXUU9RUiqCK6uqDsAUmK6uoErq6uqoXJFHdOQXLmKTJUqTtyCBkGurqLFP1SFYb+VF41UGRj966uqwqNv8ANIBmurqqOpK6uoErq6uoP//Z]==]
local WW, WH = 320, 330
local WHITE = Color3.fromRGB(255, 255, 255)
local BLACK = Color3.fromRGB(0, 0, 0)
local BG = Color3.fromRGB(21, 21, 21)
local bgAsset = nil
local function b64decode(data)
local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local map = {}
for i = 1, 64 do
map[chars:sub(i, i)] = i - 1
end
data = data:gsub("[^%w%+/=]", "")
local out = {}
for i = 1, #data, 4 do
local a = map[data:sub(i, i)] or 0
local b = map[data:sub(i + 1, i + 1)] or 0
local c1 = data:sub(i + 2, i + 2)
local d1 = data:sub(i + 3, i + 3)
local c = map[c1] or 0
local d = map[d1] or 0
local n = a * 262144 + b * 4096 + c * 64 + d
local b1 = math.floor(n / 65536)
local b2 = math.floor(n / 256) % 256
local b3 = n % 256
if c1 == "=" then
out[#out + 1] = string.char(b1)
elseif d1 == "=" then
out[#out + 1] = string.char(b1, b2)
else
out[#out + 1] = string.char(b1, b2, b3)
end end
return table.concat(out)
end
local function getBgAsset()
if bgAsset ~= nil then
return bgAsset
end
bgAsset = false
if BG_IMAGE ~= "" then
bgAsset = BG_IMAGE
return bgAsset
end
local ok, result = pcall(function()
if not (writefile and getcustomasset) then
return nil
end
writefile("traced_bg.jpg", b64decode(BG_B64))
return getcustomasset("traced_bg.jpg")
end)
if ok and result then
bgAsset = result
end
return bgAsset
end
local ICON_B64 = [==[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]==]
local iconAsset = nil
local function getIconAsset()
if iconAsset ~= nil then
return iconAsset
end
iconAsset = false
local ok, result = pcall(function()
if not (writefile and getcustomasset) then
return nil
end
writefile("traced_icon.jpg", b64decode(ICON_B64))
return getcustomasset("traced_icon.jpg")
end)
if ok and result then
iconAsset = result
end
return iconAsset
end
local function mkBg(parent)
local bg = slicedfn42("Frame", { Name = "Bg", Size = UDim2.fromScale(1, 1), BackgroundColor3 = BG, BorderSizePixel = 0, Active = true, ClipsDescendants = true, ZIndex = 0, }, parent)
slicedfn43(bg, 18)
local asset = getBgAsset()
if asset then
local img = slicedfn42("ImageLabel", { Name = "BgImage", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, Image = asset, ScaleType = Enum.ScaleType.Crop, ZIndex = 0, }, bg)
slicedfn43(img, 18)
end
return bg
end
local function drag(handle, target)
local dragging = false
local startPos, startUi
handle.InputBegan:Connect(function(input)
if tbl18.uiLock then
return
end
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging = true
startPos = input.Position
startUi = target.Position
input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then
dragging = false
end end)
end end)
tbl18.conns[#tbl18.conns + 1] = sliced86.InputChanged:Connect(function(input)
if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
local d = input.Position - startPos
local us = target:FindFirstChild("WinScale")
local sc = us and us.Scale or 1
if sc <= 0 then
sc = 1
end
d = d / sc
target.Position = UDim2.new(startUi.X.Scale, startUi.X.Offset + d.X, startUi.Y.Scale, startUi.Y.Offset + d.Y)
end end)
end
local pills = {}
local function skinCard(row, w, h, x, y, parent)
row.Parent = parent
row.Size = UDim2.fromOffset(w, h)
row.Position = UDim2.fromOffset(x, y)
row.BackgroundColor3 = WHITE
row.BackgroundTransparency = 0.92
for _, c in ipairs(row:GetChildren()) do
if c:IsA("UICorner") then
c.CornerRadius = UDim.new(0, 12)
elseif c:IsA("UIStroke") then
c.Color = WHITE
c.Transparency = 0.92
end end
end
local function skinLabel(lbl, text)
lbl.Text = text
lbl.Font = gothamBold
lbl.TextSize = 12
lbl.Size = UDim2.new(1, -80, 1, 0)
lbl.Position = UDim2.fromOffset(12, 0)
end
local function addPill(row, track)
local knob = track:FindFirstChildWhichIsA("Frame")
track.Visible = false
local pill = slicedfn42("TextLabel", { Size = UDim2.fromOffset(44, 24), Position = UDim2.new(1, -54, 0.5, -12), BackgroundColor3 = BLACK, BackgroundTransparency = 0.4, Text = "OFF", Font = gothamBold, TextSize = 11, TextColor3 = WHITE, BorderSizePixel = 0, ZIndex = 2, }, row)
slicedfn43(pill, 8)
pills[#pills + 1] = function()
local on = knob ~= nil and knob.Position.X.Offset > 10
pill.Text = on and "ON" or "OFF"
pill.BackgroundColor3 = on and Color3.fromRGB(242, 242, 242) or BLACK
pill.BackgroundTransparency = on and 0 or 0.4
pill.TextColor3 = on and Color3.fromRGB(17, 17, 17) or WHITE
end end
local statusRow = sliced99.Parent
local codeCard = TextBox.Parent
local listenRow = listen.Parent
Main.BackgroundColor3 = BG
Main.Size = UDim2.fromOffset(WW, WH)
local g1 = Main:FindFirstChildOfClass("UIGradient")
if g1 then
g1:Destroy()
end
local st1 = Main:FindFirstChildOfClass("UIStroke")
if st1 then
st1.Color = Color3.fromRGB(70, 70, 70)
st1.Transparency = 0.2
end
local cr1 = Main:FindFirstChildOfClass("UICorner")
if cr1 then
cr1.CornerRadius = UDim.new(0, 18)
end
local bgMain = mkBg(Main)
local pageMain = slicedfn42("Frame", { Name = "PageMain", Position = UDim2.fromOffset(0, 30), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1 }, Main)
local pageSet = slicedfn42("Frame", { Name = "PageSettings", Position = UDim2.fromOffset(0, 30), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false }, Main)
skinCard(statusRow, 292, 34, 14, 60, pageMain)
statusRow.BackgroundColor3 = BLACK
statusRow.BackgroundTransparency = 0.5
for _, c in ipairs(statusRow:GetChildren()) do
if c:IsA("UIStroke") then
c.Transparency = 1
elseif c:IsA("UICorner") then
c.CornerRadius = UDim.new(0, 10)
elseif c:IsA("Frame") then
c.Visible = false
end end
sliced99.Size = UDim2.new(1, -20, 1, 0)
sliced99.Position = UDim2.fromOffset(10, 0)
sliced99.TextXAlignment = Enum.TextXAlignment.Center
sliced99.TextSize = 13
skinCard(codeCard, 292, 78, 14, 106, pageMain)
for _, c in ipairs(codeCard:GetChildren()) do
if c:IsA("TextLabel") then
c.TextColor3 = WHITE
c.Position = UDim2.fromOffset(12, 5)
end end
TextBox.PlaceholderText = ""
TextBox.TextEditable = false
TextBox.ClearTextOnFocus = false
TextBox.Size = UDim2.new(1, -20, 0, 40)
TextBox.Position = UDim2.fromOffset(10, 28)
TextBox.BackgroundColor3 = BLACK
TextBox.BackgroundTransparency = 0.4
skinCard(listenRow, 292, 44, 14, 196, pageMain)
skinLabel(listen, "Listen")
addPill(listenRow, Frame2)
local helper = slicedfn42("Frame", { Name = "Helper", AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(320, 176), Position = UDim2.fromScale(0.5, 0.5), BackgroundColor3 = BG, BorderSizePixel = 0, Visible = false, ClipsDescendants = true, Active = true, }, ScreenGui)
slicedfn43(helper, 18)
slicedfn44(helper, Color3.fromRGB(70, 70, 70), 1.5, 0.2)
if flag18 then
slicedfn42("UIScale", { Name = "WinScale", Scale = sliced91 }, helper)
end
local bgHelper = mkBg(helper)
local hbar = slicedfn42("Frame", { Size = UDim2.fromOffset(292, 34), Position = UDim2.fromOffset(14, 14), BackgroundColor3 = BLACK, BackgroundTransparency = 0.45, BorderSizePixel = 0, Active = true, ZIndex = 3, }, helper)
slicedfn43(hbar, 17)
local htitle = slicedfn46("HELPER", 12, WHITE, gothamBold, Enum.TextXAlignment.Center, hbar)
htitle.Size = UDim2.fromScale(1, 1)
htitle.ZIndex = 4
local function helperRow(y, text, cb, key)
local saved = _G.__RdmCfgBool(key, false)
local row = slicedfn51(helper, 1, text, saved, function(on)
_G.__RdmCfgSet(key, on)
cb(on)
end)
if saved then
task.delay(2, function()
pcall(cb, true)
end) end
skinCard(row, 292, 44, 14, y, helper)
skinLabel(row:FindFirstChildWhichIsA("TextLabel"), text)
addPill(row, row:FindFirstChildWhichIsA("Frame"))
return row
end
helperRow(60, "Auto buy", function(on)
if _G.__TX_autoBuy then
pcall(_G.__TX_autoBuy, on)
end
end, "txAutoBuy")
helperRow(112, "Anchor", function(on)
if _G.__TX_anchor then
pcall(_G.__TX_anchor, on)
end
end, "txAnchor")
drag(hbar, helper)
drag(bgHelper, helper)
local hrow = slicedfn51(pageSet, 2, "Helper", false, function(on)
helper.Visible = on
end)
skinCard(hrow, 292, 44, 14, 60, pageSet)
skinLabel(hrow:FindFirstChildWhichIsA("TextLabel"), "Helper")
addPill(hrow, hrow:FindFirstChildWhichIsA("Frame"))
local wordsRow = slicedfn42("Frame", { Name = "WordsRow", Size = UDim2.fromOffset(292, 44), Position = UDim2.fromOffset(14, 244), BackgroundColor3 = WHITE, BackgroundTransparency = 0.92, BorderSizePixel = 0, }, pageMain)
slicedfn43(wordsRow, 12)
slicedfn44(wordsRow, WHITE, 1, 0.92)
local wordsLbl = slicedfn46("Words", 12, WHITE, gothamBold, Enum.TextXAlignment.Left, wordsRow)
wordsLbl.Size = UDim2.new(1, -130, 1, 0)
wordsLbl.Position = UDim2.fromOffset(12, 0)
local function wordsBtn(text, x)
local b = slicedfn42("TextButton", { Size = UDim2.fromOffset(28, 24), Position = UDim2.new(0, x, 0.5, -12), BackgroundColor3 = BLACK, BackgroundTransparency = 0.4, Text = text, Font = gothamBold, TextSize = 15, TextColor3 = WHITE, AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 2, }, wordsRow)
slicedfn43(b, 8)
return b
end
local wMinus = wordsBtn("-", 190)
local wCount = slicedfn42("TextLabel", { Size = UDim2.fromOffset(24, 24), Position = UDim2.new(0, 224, 0.5, -12), BackgroundTransparency = 1, Text = "1", Font = gothamBold, TextSize = 14, TextColor3 = WHITE, ZIndex = 2, }, wordsRow)
local wPlus = wordsBtn("+", 254)
local function setWords(n)
n = math.clamp(tonumber(n) or 1, 1, 4)
slicedn33 = n
_G.__RdmCfgSet("words", n)
tbl19 = {}
wCount.Text = tostring(n)
wMinus.TextTransparency = n <= 1 and 0.6 or 0
wPlus.TextTransparency = n >= 4 and 0.6 or 0
if flag20 then
slicedfn50(("listening... 0/%d"):format(n), "wait")
end end
wMinus.MouseButton1Click:Connect(function()
if slicedn33 > 1 then
setWords(slicedn33 - 1)
end end)
wPlus.MouseButton1Click:Connect(function()
if slicedn33 < 4 then
setWords(slicedn33 + 1)
end end)
wCount.Text = tostring(math.clamp(slicedn33 or 1, 1, 4))
wMinus.TextTransparency = slicedn33 <= 1 and 0.6 or 0
wPlus.TextTransparency = slicedn33 >= 4 and 0.6 or 0
do
local lockRow = slicedfn51(pageSet, 3, "UI Lock", tbl18.uiLock, function(on)
tbl18.uiLock = on
_G.__RdmCfgSet("uiLock", on)
end)
skinCard(lockRow, 292, 44, 14, 112, pageSet)
skinLabel(lockRow:FindFirstChildWhichIsA("TextLabel"), "UI Lock")
addPill(lockRow, lockRow:FindFirstChildWhichIsA("Frame"))
end
do
for _, f in ipairs({ Main, helper }) do
if not f:FindFirstChild("WinScale") then
slicedfn42("UIScale", { Name = "WinScale", Scale = 1 }, f)
end end
local sizeRow = slicedfn42("Frame", { Name = "SizeRow", Size = UDim2.fromOffset(292, 44), Position = UDim2.fromOffset(14, 164), BackgroundColor3 = WHITE, BackgroundTransparency = 0.92, BorderSizePixel = 0, }, pageSet)
slicedfn43(sizeRow, 12)
slicedfn44(sizeRow, WHITE, 1, 0.92)
local sizeLbl = slicedfn46("UI Size", 12, WHITE, gothamBold, Enum.TextXAlignment.Left, sizeRow)
sizeLbl.Size = UDim2.new(1, -130, 1, 0)
sizeLbl.Position = UDim2.fromOffset(12, 0)
local function sizeBtn(text, x)
local b = slicedfn42("TextButton", { Size = UDim2.fromOffset(28, 24), Position = UDim2.new(0, x, 0.5, -12), BackgroundColor3 = BLACK, BackgroundTransparency = 0.4, Text = text, Font = gothamBold, TextSize = 15, TextColor3 = WHITE, AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 2, }, sizeRow)
slicedfn43(b, 8)
return b
end
local sMinus = sizeBtn("-", 166)
local sCount = slicedfn42("TextLabel", { Size = UDim2.fromOffset(48, 24), Position = UDim2.new(0, 198, 0.5, -12), BackgroundTransparency = 1, Text = "100%", Font = gothamBold, TextSize = 13, TextColor3 = WHITE, ZIndex = 2, }, sizeRow)
local sPlus = sizeBtn("+", 250)
local function setUiSize(pct, save)
pct = math.clamp(math.floor((tonumber(pct) or 100) / 10 + 0.5) * 10, 50, 100)
tbl18.uiSize = pct / 100
if save then
_G.__RdmCfgSet("uiSize", pct)
end
sCount.Text = pct .. "%"
sMinus.TextTransparency = pct <= 50 and 0.6 or 0
sPlus.TextTransparency = pct >= 100 and 0.6 or 0
local eff = sliced91 * tbl18.uiSize
for _, d in ipairs(ScreenGui:GetDescendants()) do
if d:IsA("UIScale") and d.Name == "WinScale" then
d.Scale = eff
end end
end
sMinus.MouseButton1Click:Connect(function()
setUiSize(math.floor(tbl18.uiSize * 100 + 0.5) - 10, true)
end)
sPlus.MouseButton1Click:Connect(function()
setUiSize(math.floor(tbl18.uiSize * 100 + 0.5) + 10, true)
end)
setUiSize(tbl18.uiSize * 100, false)
end
do
-- FPS Boost (settings toggle)
local function createFPSController(onChanged)
    local Lighting = game:GetService("Lighting")
    local MaterialService = game:GetService("MaterialService")
    local f = {enabled = false, busy = false, changedProperties = 0, textures = 0, stoppedTracks = 0}
    local records, touched, connections, watchedAnimators = {}, {}, {}, {}
    local watchedProperties, stoppedTracks = {}, {}
    local worker, generation = nil, 0
    local function notify() if onChanged then onChanged(f) end end
    local function change(object, property, value)
        local ok, old = pcall(function() return object[property] end)
        if not ok or old == value then return false end
        local keys = touched[object]
        if not keys then keys = {} touched[object] = keys end
        local success = pcall(function() object[property] = value end)
        if not success then return false end
        local record = keys[property]
        if not record then
            record = {object = object, property = property, old = old, applied = value}
            keys[property] = record
            records[#records + 1] = record
            f.changedProperties += 1
        else
            -- Keep the latest game-assigned appearance when an asset finishes loading.
            -- Our own writes do not reach this branch because old already equals value.
            record.old, record.applied = old, value
        end
        return true
    end
    local function enforceProperty(object, property, value, isTexture)
        local properties = watchedProperties[object]
        if not properties then properties = {} watchedProperties[object] = properties end
        if not properties[property] then
            local version, writing = generation, false
            local ok, connection = pcall(function()
                return object:GetPropertyChangedSignal(property):Connect(function()
                    if not f.enabled or generation ~= version or writing then return end
                    writing = true
                    if change(object, property, value) and isTexture then f.textures += 1 end
                    writing = false
                end)
            end)
            if ok then
                properties[property] = connection
                connections[#connections + 1] = connection
            end
        end
        if change(object, property, value) and isTexture then f.textures += 1 end
    end
    local function disconnectAll()
        for _, connection in ipairs(connections) do connection:Disconnect() end
        connections = {}
    end
    local function stopTrack(track, animator)
        if not f.enabled then return end
        local ok, snapshot = pcall(function()
            if not track.IsPlaying then return nil end
            return {track = track, animator = animator, position = track.TimePosition,
                speed = track.Speed, weight = track.WeightTarget}
        end)
        if ok and snapshot and pcall(track.Stop, track, 0) then
            stoppedTracks[track] = snapshot
            f.stoppedTracks += 1
        end
    end
    local function apply(object)
        if not f.enabled then return end
        if object:IsA("BasePart") and not object:IsA("Terrain") then
            -- Changing visual materials must not change the original physical properties.
            if object.Material ~= Enum.Material.SmoothPlastic then
                change(object, "CustomPhysicalProperties", object.CurrentPhysicalProperties)
                change(object, "Material", Enum.Material.SmoothPlastic)
            end
            enforceProperty(object, "MaterialVariant", "")
            change(object, "Reflectance", 0)
            change(object, "CastShadow", false)
            if object:IsA("MeshPart") then enforceProperty(object, "TextureID", "", true) end
            if object:IsA("UnionOperation") then change(object, "UsePartColor", true) end
        elseif object:IsA("SurfaceAppearance") then
            -- PBR maps override MeshPart.TextureID and most maps cannot be changed at runtime.
            if change(object, "Parent", nil) then f.textures += 1 end
        elseif object:IsA("Decal") or object:IsA("Texture") then
            if change(object, "Parent", nil) then f.textures += 1 end
        elseif object:IsA("FileMesh") then
            enforceProperty(object, "TextureId", "", true)
        elseif object:IsA("Shirt") then
            enforceProperty(object, "ShirtTemplate", "", true)
        elseif object:IsA("Pants") then
            enforceProperty(object, "PantsTemplate", "", true)
        elseif object:IsA("ShirtGraphic") then
            enforceProperty(object, "Graphic", "", true)
        elseif object:IsA("ParticleEmitter") or object:IsA("Trail") or object:IsA("Beam")
            or object:IsA("Smoke") or object:IsA("Fire") or object:IsA("Sparkles")
            or object:IsA("Light") or object:IsA("PostEffect") or object:IsA("Highlight") then
            enforceProperty(object, "Enabled", false)
            if object:IsA("ParticleEmitter") then pcall(object.Clear, object) end
        elseif object:IsA("Explosion") then
            enforceProperty(object, "Visible", false)
        elseif object:IsA("Sky") or object:IsA("Atmosphere") or object:IsA("Clouds") then
            change(object, "Parent", nil)
        elseif object:IsA("Animator") and not watchedAnimators[object] then
            watchedAnimators[object] = true
            local version = generation
            -- Listen before taking the snapshot so playback started during setup is caught.
            connections[#connections + 1] = object.AnimationPlayed:Connect(function(track)
                if generation == version then stopTrack(track, object) end
            end)
            local ok, tracks = pcall(object.GetPlayingAnimationTracks, object)
            if ok then
                for _, track in ipairs(tracks) do stopTrack(track, object) end
            end
        end
    end
    local selector = "BasePart, SurfaceAppearance, Decal, Texture, FileMesh, Shirt, Pants, ShirtGraphic, "
        .. "ParticleEmitter, Trail, Beam, Smoke, Fire, Sparkles, Light, PostEffect, Highlight, "
        .. "Explosion, Sky, Atmosphere, Clouds, Animator"
    function f:setEnabled(value)
        value = value == true
        if value == self.enabled then return end
        generation += 1
        local version = generation
        self.enabled, self.busy = value, false
        if worker then pcall(task.cancel, worker) worker = nil end
        disconnectAll()
        if not value then
            -- Restore detached appearance objects only if their original parent still exists.
            for i = #records, 1, -1 do
                local record = records[i]
                pcall(function()
                    if record.property == "Parent" and record.old and record.old.Parent == nil then return end
                    if record.object[record.property] == record.applied then
                        record.object[record.property] = record.old
                    end
                end)
            end
            for _, snapshot in pairs(stoppedTracks) do
                pcall(function()
                    if not snapshot.animator:IsDescendantOf(workspace) or snapshot.track.IsPlaying then return end
                    snapshot.track:Play(0, snapshot.weight, snapshot.speed)
                    snapshot.track.TimePosition = snapshot.position
                end)
            end
            records, touched, watchedAnimators, watchedProperties, stoppedTracks = {}, {}, {}, {}, {}
            if self.renderSettings and self.previousQuality then
                pcall(function()
                    if self.renderSettings.QualityLevel == Enum.QualityLevel.Level01 then
                        self.renderSettings.QualityLevel = self.previousQuality
                    end
                end)
            end
            self.renderSettings, self.previousQuality = nil, nil
            if self.materialOverride ~= nil then
                pcall(function()
                    if MaterialService:GetBaseMaterialOverride(Enum.Material.SmoothPlastic) == "" then
                        MaterialService:SetBaseMaterialOverride(Enum.Material.SmoothPlastic, self.materialOverride)
                    end
                end)
                self.materialOverride = nil
            end
            notify()
            return
        end
        self.changedProperties, self.textures, self.stoppedTracks = 0, 0, 0
        self.busy = true
        change(Lighting, "GlobalShadows", false)
        change(Lighting, "EnvironmentDiffuseScale", 0)
        change(Lighting, "EnvironmentSpecularScale", 0)
        change(workspace.Terrain, "WaterWaveSize", 0)
        change(workspace.Terrain, "WaterWaveSpeed", 0)
        change(workspace.Terrain, "WaterReflectance", 0)
        change(workspace.Terrain, "Decoration", false)
        local qualityOk, rendering = pcall(function() return settings().Rendering end)
        if qualityOk then
            local setOk = pcall(function()
                self.previousQuality = rendering.QualityLevel
                rendering.QualityLevel = Enum.QualityLevel.Level01
            end)
            if setOk then self.renderSettings = rendering end
        end
        local overrideOk, materialOverride = pcall(MaterialService.GetBaseMaterialOverride, MaterialService, Enum.Material.SmoothPlastic)
        if overrideOk then
            self.materialOverride = materialOverride
            pcall(MaterialService.SetBaseMaterialOverride, MaterialService, Enum.Material.SmoothPlastic, "")
        end
        connections[#connections + 1] = workspace.DescendantAdded:Connect(apply)
        connections[#connections + 1] = Lighting.DescendantAdded:Connect(apply)
        notify()
        worker = task.defer(function()
            local objects = workspace:QueryDescendants(selector)
            local lightingObjects = Lighting:QueryDescendants(selector)
            for _, object in ipairs(lightingObjects) do objects[#objects + 1] = object end
            for i, object in ipairs(objects) do
                if not self.enabled or generation ~= version then return end
                apply(object)
                if i % 180 == 0 then task.wait() end
            end
            if self.enabled and generation == version then
                self.busy, worker = false, nil
                notify()
            end
        end)
    end
    function f:stop() self:setEnabled(false) end
    return f
end
local fpsCtl = createFPSController()
local fpsRow = slicedfn51(pageSet, 4, "FPS Boost", _G.__RdmCfgBool("fpsBoost", false), function(on)
_G.__RdmCfgSet("fpsBoost", on)
pcall(function() fpsCtl:setEnabled(on) end)
end)
skinCard(fpsRow, 292, 44, 14, 216, pageSet)
skinLabel(fpsRow:FindFirstChildWhichIsA("TextLabel"), "FPS Boost")
addPill(fpsRow, fpsRow:FindFirstChildWhichIsA("Frame"))
if _G.__RdmCfgBool("fpsBoost", false) then
task.delay(2, function() pcall(function() fpsCtl:setEnabled(true) end) end)
end
Main.Destroying:Connect(function() pcall(fpsCtl.stop, fpsCtl) end)
end
local bar = slicedfn42("Frame", { Name = "TabBar", Size = UDim2.fromOffset(292, 34), Position = UDim2.fromOffset(14, 44), BackgroundColor3 = BLACK, BackgroundTransparency = 0.45, BorderSizePixel = 0, Active = true, ZIndex = 3, }, Main)
slicedfn43(bar, 17)
local hi = slicedfn42("Frame", { Size = UDim2.fromOffset(138, 26), Position = UDim2.fromOffset(4, 4), BackgroundColor3 = WHITE, BackgroundTransparency = 0.84, BorderSizePixel = 0, ZIndex = 3, }, bar)
slicedfn43(hi, 13)
local function tabBtn(text, x)
return slicedfn42("TextButton", { Size = UDim2.fromOffset(146, 34), Position = UDim2.fromOffset(x, 0), BackgroundTransparency = 1, Text = text, Font = gothamBold, TextSize = 12, TextColor3 = WHITE, AutoButtonColor = false, ZIndex = 4, }, bar)
end
local tMain = tabBtn("MAIN", 0)
local tSet = tabBtn("SETTINGS", 146)
local function showTab(settings)
pageMain.Visible = not settings
pageSet.Visible = settings
slicedfn45(hi, 0.18, { Position = UDim2.fromOffset(settings and 150 or 4, 4) })
tMain.TextTransparency = settings and 0.3 or 0
tSet.TextTransparency = settings and 0 or 0.3
end
tMain.MouseButton1Click:Connect(function()
showTab(false)
end)
tSet.MouseButton1Click:Connect(function()
showTab(true)
end)
local legendHeader = slicedfn42("Frame", { Name = "LegendHeader", Size = UDim2.fromOffset(292, 32), Position = UDim2.fromOffset(14, 8), BackgroundTransparency = 1, BorderSizePixel = 0, Active = true, ZIndex = 3, }, Main)
slicedfn42("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8), }, legendHeader)
local iconAssetId = getIconAsset()
if iconAssetId then
local icon = slicedfn42("ImageLabel", { Name = "LegendIcon", Size = UDim2.fromOffset(28, 28), BackgroundColor3 = BLACK, BorderSizePixel = 0, Image = iconAssetId, ScaleType = Enum.ScaleType.Crop, LayoutOrder = 1, ZIndex = 4, }, legendHeader)
slicedfn42("UICorner", { CornerRadius = UDim.new(1, 0) }, icon)
slicedfn44(icon, WHITE, 1, 0.5)
end
slicedfn42("TextLabel", { Name = "LegendTitle", Size = UDim2.fromOffset(0, 28), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, Text = "LEGEND", Font = gothamBlack, TextSize = 17, TextColor3 = WHITE, LayoutOrder = 2, ZIndex = 4, }, legendHeader)
drag(bar, Main)
drag(legendHeader, Main)
drag(bgMain, Main)
local oldHeader = Main:FindFirstChild("Header")
if oldHeader then
oldHeader.Visible = false
end
local oldContent = Main:FindFirstChild("OldContent")
if oldContent then
oldContent.Visible = false
end
showTab(false)
task.spawn(function()
while Main.Parent do
for _, f in ipairs(pills) do
pcall(f)
end
task.wait(0.1)
end end)
end)()
slicedfn60(false)
if sliced94 or flag22 then
slicedfn50(keyboardEnabled and (listenKey and "ready - press " .. listenKey.Name .. " to listen" or "ready - no listen key bound") or "ready - tap LISTEN to start", "idle")
else
slicedfn50("notify remote not found", "err")
end