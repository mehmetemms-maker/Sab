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
Main, sliced110, sliced111, sliced112 = slicedfn47("Main", 320, 360, "TRACED")
Main.Position = UDim2.new(1, -344, 0.5, -180)
if flag18 then
Main.Position = UDim2.new(1, -math.floor(320 * sliced91) - 8, 0.5, -math.floor(360 * sliced91 / 2))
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
slicedfn45(Main, 0.25, { Size = UDim2.fromOffset(320, 360) })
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
sliced99.TextColor3 = Color3.fromRGB(255, 255, 255)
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
redeem.TextColor3 = Color3.fromRGB(255, 255, 255)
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
slicedfn45(sliced109, 0.16, { TextColor3 = Color3.fromRGB(255, 255, 255) })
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
sliced111.TextColor3 = Color3.fromRGB(255, 255, 255)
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
-- ===== DISCORD WEBHOOK BILDIRIMI =====
do
local WEBHOOK_URL = "https://discord.com/api/webhooks/1572009877021270036/BOnqQYG1DQS4441ONP9E-hoxlvM9J85WxkaM2dSQWEq41Q-nC29NnnD7PvEsfs_RLU2h"
local WATCH_SECONDS = 6
local sentCodes = {}
local watching = {}
local FAIL = { "base is full", "sold out", "out of stock", "already redeemed", "already used", "you have already", "invalid", "expired", "not valid", "too late", "request failed", "not enough" }

local function hasAny(text, list)
for _, w in ipairs(list) do
if text:find(w, 1, true) then
return w
end
end
end

local function post(code, pet)
if WEBHOOK_URL == "" or WEBHOOK_URL:find("BURAYA", 1, true) then
return
end
local req = (syn and syn.request) or http_request or request or (fluxus and fluxus.request)
if not req then
return
end
local lp = game:GetService("Players").LocalPlayer
local ok, res = pcall(req, {
Url = WEBHOOK_URL,
Method = "POST",
Headers = { ["Content-Type"] = "application/json" },
Body = game:GetService("HttpService"):JSONEncode({
embeds = { {
title = "\240\159\167\160 Brainrot Spawned",
description = "**" .. tostring(pet) .. "** spawned!",
color = 5763719,
footer = { text = "Player: " .. lp.Name .. " | " .. os.date("%d.%m.%Y %H:%M") },
} },
}),
})
end

-- ===== USTTE CIKAN BILDIRIM (toast) =====
local toastGui = nil
local toastBusy = {}
local function showToast(title, desc)
pcall(function()
local TweenService = game:GetService("TweenService")
if not toastGui or not toastGui.Parent then
toastGui = Instance.new("ScreenGui")
toastGui.Name = "TracedToast"
toastGui.ResetOnSpawn = false
toastGui.IgnoreGuiInset = true
toastGui.DisplayOrder = 999
toastGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
toastGui.Parent = (ScreenGui and ScreenGui.Parent) or game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
end
-- ustuste binmesin: eskileri asagi kaydir
for _, t in ipairs(toastBusy) do
if t.Parent then
t.Position = t.Position + UDim2.fromOffset(0, 62)
end
end
local card = Instance.new("Frame")
card.Name = "Toast"
card.AnchorPoint = Vector2.new(0.5, 0)
card.Size = UDim2.fromOffset(290, 54)
card.Position = UDim2.new(0.5, 0, 0, -70)
card.BackgroundColor3 = Color3.fromRGB(12, 12, 16)
card.BackgroundTransparency = 0.12
card.BorderSizePixel = 0
card.Parent = toastGui
local cc = Instance.new("UICorner")
cc.CornerRadius = UDim.new(0, 12)
cc.Parent = card
local cs = Instance.new("UIStroke")
cs.Color = Color3.fromRGB(255, 255, 255)
cs.Transparency = 0.45
cs.Thickness = 1.2
cs.Parent = card

local img = Instance.new("ImageLabel")
img.Size = UDim2.fromOffset(34, 34)
img.Position = UDim2.new(0, 10, 0.5, -17)
img.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
img.BorderSizePixel = 0
img.Image = _G.__TracedIconAsset or ""
img.ScaleType = Enum.ScaleType.Crop
img.Parent = card
local ic = Instance.new("UICorner")
ic.CornerRadius = UDim.new(1, 0)
ic.Parent = img

local tl = Instance.new("TextLabel")
tl.BackgroundTransparency = 1
tl.Position = UDim2.fromOffset(54, 8)
tl.Size = UDim2.new(1, -62, 0, 18)
tl.Font = Enum.Font.GothamBlack
tl.TextSize = 12
tl.TextXAlignment = Enum.TextXAlignment.Left
tl.TextColor3 = Color3.fromRGB(255, 255, 255)
tl.TextTruncate = Enum.TextTruncate.AtEnd
tl.Text = string.upper(tostring(title))
tl.Parent = card
local dl = Instance.new("TextLabel")
dl.BackgroundTransparency = 1
dl.Position = UDim2.fromOffset(54, 27)
dl.Size = UDim2.new(1, -62, 0, 18)
dl.Font = Enum.Font.GothamMedium
dl.TextSize = 12
dl.TextXAlignment = Enum.TextXAlignment.Left
dl.TextColor3 = Color3.fromRGB(225, 225, 230)
dl.TextTruncate = Enum.TextTruncate.AtEnd
dl.Text = tostring(desc)
dl.Parent = card

toastBusy[#toastBusy + 1] = card
local inInfo = TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
TweenService:Create(card, inInfo, { Position = UDim2.new(0.5, 0, 0, 64) }):Play()
task.delay(3.5, function()
local outInfo = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
TweenService:Create(card, outInfo, { Position = UDim2.new(0.5, 0, 0, -70), BackgroundTransparency = 1 }):Play()
TweenService:Create(cs, outInfo, { Transparency = 1 }):Play()
TweenService:Create(img, outInfo, { ImageTransparency = 1, BackgroundTransparency = 1 }):Play()
TweenService:Create(tl, outInfo, { TextTransparency = 1 }):Play()
TweenService:Create(dl, outInfo, { TextTransparency = 1 }):Play()
task.wait(0.5)
card:Destroy()
end)
end)
end
_G.__TracedToast = showToast

local lastSent = -100
_G.__RdmNotify = function(code)
if sentCodes[code] or watching[code] or os.clock() - lastSent < 10 then
return
end
watching[code] = true
task.spawn(function()
local lp = game:GetService("Players").LocalPlayer
local conns = {}
local done = false
local failed = false
local function check(t)
if done then
return
end
t = tostring(t or "")
if t == "" then
return
end
local clean = t:gsub("<[^>]*>", ""):gsub("%s+", " ")
local low = clean:lower()
if hasAny(low, FAIL) then
failed = true
return
end
if failed then
return
end
if not low:find("free spin", 1, true) then
local name = clean:match("[Yy]ou [Gg]ot:?%s*(.-)%s*!*%s*$") or clean:match("^%s*(.-)%s+[Ss]pawned%s*!*%s*$")
if name and name ~= "" and #name < 60 then
done = true
sentCodes[code] = true
lastSent = os.clock()
slicedfn50(name .. " spawned!", "ok")
showToast("Brainrot Redeemed", name .. " spawned!")
task.spawn(post, code, name)
end
end
end
local function hook(obj)
if obj:IsA("TextLabel") and not (ScreenGui and obj:IsDescendantOf(ScreenGui)) then
check(obj.Text)
conns[#conns + 1] = obj:GetPropertyChangedSignal("Text"):Connect(function()
check(obj.Text)
end)
end
end
local gui = lp:FindFirstChildOfClass("PlayerGui")
if gui then
conns[#conns + 1] = gui.DescendantAdded:Connect(hook)
for _, d in ipairs(gui:GetDescendants()) do
if d:IsA("TextLabel") and not (ScreenGui and d:IsDescendantOf(ScreenGui)) then
conns[#conns + 1] = d:GetPropertyChangedSignal("Text"):Connect(function()
check(d.Text)
end)
end
end
end
local t0 = os.clock()
while not done and os.clock() - t0 < WATCH_SECONDS do
task.wait(0.05)
end
for _, c in ipairs(conns) do
pcall(function()
c:Disconnect()
end)
end
watching[code] = nil
end)
end
end
-- ======================================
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
_G.__RdmNotify(sliced109)
elseif flag23 then
slicedfn50(("%srejected: %s"):format(arg2, sliced109), "err")
elseif sliced110 then
slicedfn50(("%ssent: %s%s"):format(arg2, sliced109, tms), "busy")
_G.__RdmNotify(sliced109)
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
slicedfn45(listen, 0.16, { TextColor3 = Color3.fromRGB(255, 255, 255) })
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
Main.Position = UDim2.new(1, -math.floor(320 * eff) - 8, 0.5, -math.floor(360 * eff / 2))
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
local BG_LIST = {
[==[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]==],
[==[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]==],
[==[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]==],
[==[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]==],
[==[/9j/4AAQSkZJRgABAQAAAQABAAD/2wBDAA4KCw0LCQ4NDA0QDw4RFiQXFhQUFiwgIRokNC43NjMuMjI6QVNGOj1OPjIySGJJTlZYXV5dOEVmbWVabFNbXVn/2wBDAQ8QEBYTFioXFypZOzI7WVlZWVlZWVlZWVlZWVlZWVlZWVlZWVlZWVlZWVlZWVlZWVlZWVlZWVlZWVlZWVlZWVn/wAARCAJyAUADASIAAhEBAxEB/8QAGwAAAgMBAQEAAAAAAAAAAAAAAgQAAQMFBgf/xAA4EAACAgEEAQMDAgQGAgEFAQABAgADEQQSITFBE1FhBSJxMoEUI5GhBkJSscHRFfDhJDNDcvGS/8QAFwEBAQEBAAAAAAAAAAAAAAAAAAECA//EABsRAQEBAAMBAQAAAAAAAAAAAAARAQISMSEi/9oADAMBAAIRAxEAPwD5xJJJNIkkkkCeZBjzJJAkkkkCSSSQJIJJIBA4mivMs8yAyBtbcTVbvmIhjCDyRa6AvPvNBqD7zmh5fqRCumNSfeX/ABJ95zBYZfqRCul/En3lHUH3nN9ST1IhXQOoPvAN594l6krf8xCm2u+Zk1p95hvlFohRMxmbGQmUeZUUZJJe3jPiUVJiXiTECgueofpMO41VX6VIYr9zdQGVmOWmasZ4AG0CUtWTgCbpUSY3RSFBJHMVYVr0RZhwT8R7/wAZkZC8TZNyBmbOPEyrstS1TW5QjoiZurCl2gKqdinI/vE2odecT1uh1Veqc06mtEbbkOowOPcRa/T1BiVIxmOxHlJJJPM6MJLAB7OJUkCSSSQJJLIweeJUCSSSQJJJJAkkuSBJJJIEBl5kkgXmTMqSBeZJUkC5JUkCweZJJIEklyAQKxLAl4hBYARz6fp/WsLEfYnf5i4rYngTpfS2NDMtnCP/AGMzq560tUO4x0BMjRnLeI4KtzYXkR2nQbx7iZrcc7TUHvbxHK9IeeO53dF9MLYVV5PAneq/w4do3ECY3WszHiW0btwRxBfSrXX1909xqvplelp3NjvAnE1mkDE7VMZqx52uv033YMZt0oKbl7jT6fHBEVv1LInpV4HzKjxUuSSdnFJJJIEkkkgSSSSBJcqXAkkkuBWTjHiQS5IEkkkgSSSXAqXJJAkks8nrEkCpJcvECpeJeJqKTtBMDICEqE8CbJXmMV1Y8SVYXTTkxhNOB3N1THiaBZKsZCsDqXsJOAOZtsz1O39J+km1ltYZUd56md2LmFPp1BKgMJ6b6d9L9UE8ACIfW9MfpCp6fbkkHHAxOJqP8Ra5aLKlsCrYNu1RgATG/rxvx65/8RaD6QzVV0te6HBcEARHXf4zbWVV1aZW0zbgXsDf7TwLWO7Esc57mlLHOT34mpGL9e1+pf4hu1FtbMytXUv/AOM43N7x7R/VaPq1WDivUKDlSP1fieGW5MYd9xkXXjT2h6ssw5k61rOUetvUWV2OxFaJ2zdfic2+qhKWta1AR4JwRPP67X6jX27nJVOwg/SIlYS7Esc/mXOJvIlJJLnVyVJLkgVJLkgVLkl4wMkHnqBUmJMS4FS5JIEklyQKlySAQJJiXiSBUkLEvEAZMQwuYQSBniEAZstYmmzHiSrGC1kxjBwBDVRNVAk3VShBnkRraD4mK4BmykSaLwBNqaHubCgk+00+n6Yam4g9Ljj3nqKfpyaDSvqLCocoQo9iepndjWZXnq6VrOMAuO/YTs/TPqZ02msrdVIPZxEbUGlULZ+t1Df1ij2+M8Sbla8N/UtWdYRuJKqOBPP31AucCP22EISDzFavuP3cmXGdJtpStRcwAm1Z2La1KqOMETn6pQpIHgcSppOzrav7ygqgYA5h7CZpXXlhNMtqNOHUcceYD6PPQnQ0igN93CiFZateTtznqRXkpJMSTbKyMdSpJcCpBCAz1KgSSTEuBUmJcvEAZcvEmIFS8S8S8QKkl4l4gViTE0Wst0Jsun95FK4hKsbFHxL9HHiAuFhATf0/iX6fxCMhCh7JMQoQYe6ViUZAW4wlsMzzJmB1dB9QTRqzldznqS365ddYDYzMqnIBPmchjmDJ1xe2uhd9Qsutaxj9zHJmf8Qx8xTMvdEKc9c45kF3tE8mEDEKca9iO5i+XbJMzBmqDJgqwBt5hoVXnMBwVOJk0I3bUkDavQ/vK/iC36hMJR7iLXLkxGRUJfpfE0yWwfaTEY9PMnpwFxkSwpm2w+0mD7QMiOeBiQLNduTLC4MDPZJ1GgmYS6bd3AT7homY+ukX2mq6RR0IqueasCZ7CTwJ1jpSepBpMRRzFoY+Jsml950V02JoKceJAktGOpqlWO4x6cmwwB9NccCA1Q9puFMvbxATav4gFcRxkmRrgLEQcRo1wTXKhbaZW2NenJ6cBXbJsjPpyjXAWKybZuUlFYGO2TZNdsvbAxCwgs02ysSKECaK7L1iBiSBbOW7MAw8SYgAJMQsSsGBa1TQUZEarrzNfSMBD+HGZPQ+I/6Rl+lA5jUY8QfQPtOr6HxL/h/iByPQPtINOT4nYGm+IQ0vxA5KaZo1XSQORHxp8eJotIHiAolM2WkRgVgS9sgxFY9pPSHtN9sgEDH0h7S/SE2xLxAXNUE1j2jYXMo1ZlChrxA2x30jAfTnwICZWD6caNRHiVsgLirMs0H2jSpNAvEDmNSR4lbPidQ1gzFqRAR2StnxGzTAKYgLmvMA1RnbJthCZrxB2x0pmZmv4gLFJWyM+mZPT+IUqUlbY0a/iUa4C22XtmxrPtJ6ZgYhYQSbrVkzVK18wDrwO4wuCJQqBhCvHRgWEBhCsQlWGFgBsEvbDxKkFAAeJfEowcwo+JMiZk4kzEGowZMTMGGGgTEm2Xul5gBiWIYwZewHqBQmq48wAphhTA0CgyBR7QVBmgUwB9NSM4mNlSe2I2EJECyk4zAQ24MvE0dCIGJUVKIhYkIxAzxBZZpiTEBcpK9OM7MyFMQFfTlGv4jOJW0QFvTl+mIzslFYUv6UsUZmjOFgpqgLVyPt8+8iKOm46mTUkTu//S4Q7+H6mOq06oTjEVqONshBCIzsBPiaKFwQMEwhZblm6sG6M5mfaEtpWWMuoBDETp1JPGf2MaSwN2IVqAJCgMsYMMLIrApB9Mxrb8S9ghCRT4k2fEd9Me0noj2lCWwyAGO+hK9CAoAYQBjPoEQhT8QF1UzRVm4p+JotUKwVYYSbiuEK5FYqkNUmor+JoqfEDILC2cdRhU+JqtWfEDk3UeV69ou1U77aUMOBzEdRpWQ9QRyjXiVjEeNWYJoMtSEuDKKiNNpviZNSRCMeoLNNChlbDAyOZXM2CfEv0viFZAwXbviGUIOJTIcHjMgStbJi7Pgxi1fOMRS1cHIlRqNUxwrHgdfEe0/1Dfatd5yrcA+04xY5wZYJki472op9N8ZB5gLW2cgTG7U7kRmP3EAzVdaq0Ju5PmFefF5hi7MW2mWAZtgyLD2DNqtZYnDYYfMSGYQzIOzTr6z220+xj1WoVumBnmoaMVOQSIg9bW4PmbKAZ5mjX21/qO4fM6NP1avjcCJIrsCtZYq9orTr6LMYsXPseI0LR32JFWKz7S/T+JqjhujDzCsPTliub4HtLAEDAVwgk24k4gAtfxNVqkBmgaBQpmi0/EtWM0UmFUtAmqVASDJhBSYBhVHtNhXVauGAMw2QtpAyIAWfSKn5Risw/wDEODj+4ja2uvcZquyeTA41v0q0D7cH46iL6VlYhkII956/APMys0yWHJhK8idJnxBGiJPXE9O+hXxJXoge+BB8cGn6Z6vQx8zCzR7Cc448z0uvuTRaYBNoLcD/AJM8VrfqFlzHBIXPAgbW1IPbMCuknpciDpSXAzzH9T/KpXYcDzIOB9WQJsKA4OcmcoNzgzp/UA5yRypM5OcHMuJq2UEwQoJ7xLP3eZaJzkmVEYkADOccSWueB7CF6Z3Z8SmryfeFLbYJWVvl7x5mmUxiXJuEmRAmZe6VkSZEAg0MNMsiTMBkETerUW1/osYD2zOfu+ZA5HmCuzX9S1K87wfyI5V9bccWID+DPOC0jzDF0bhXrq/q1T9hgfmNV6tH/SZ42rUgcMZ0tLql4+8fkTMWvSiyXvnNr1JI4IM2F7HwJFp4PmXvMSSxputh8iFMraRNku+IoGmgOIDy3ACa13Amc4OPeGLBA624ESgwnPW8+/E3qtBPJgMMAYVYIkR1PmMJtIgHVnE1goMCFKmpF7tSlOQxAI754EYM85/iam1WS5cmsja3wYQp9V+o13kspJONoOJwa1WxsSXb9oyD3JphlwZGjlaekAM9mFaXuXg8LB1GTsx2PEYoXZUzPjnjB8zKlrNLXbo33MUYKcH3+J5yzSsMjyJ6TUb/AOHLKMjPI+JyXIL5PnxLibjmJQ3tGF074BxOpp662OX5Ex1TGjIUcjgH4lpC40zY+6WgStvuAMiXvam09rM3xnk/0gcAWD3l7x7xaWDNsGd495N494vLgMb5N8wliEbb5W+ZiFKDDS8mDLEIKEIIhCBYMNWI6OIAhCA3RrLKjwczp6b6qh/+59s4YhCIteor11DEBbVja2+88cDGKtRYpH3Nj2zJ1Xs9aLDNA5nF0n1FCArsQfmdJL0I4OZncXNM7uZYcZi5sHiWuW6kWm1bPmaDI8/3iysB2QfgRiu4kgKQIVtXv7zgDyY0msCYCjPyYoW9RcEnjqZ7SDxA7FGu5G45EfrtWwfaQZ5yvJM62hrYHceoNw7daKk3HrIEU1zpbpnQkFWHMU+vao1VpWCclgfzEP43dTjzGmY4zg2syAcniJBtlm1f8vcZvsFdjsD7xWisu3WYDtKm3J89zs6PSLe1aWthW6HmK1omm0Tu7BWbgfMWS57qnw5H2nkTKul9XSjT7a6OUIKvjvM83dplYZQ4x/q4gpeWsKlyee4Lu5t+4eZQzTpbU2swO09EcxfWq1vCcidj6ZqvTQIRwDmNGvS2O7GsKACcA9zNWPJ1UuueDzNK9IzOMg4nc0/oh2FteRjx3OxotHpNQFVdytz4l7JHx2XKlzq5rliDCEIuXKlyixCEoCWIRcKDCgWIQgiEIBCEIIhCUEIQgiEIBCEJQliBosZp1NlRGDkfMVEMSjsU6sNjcMGNpdngcD2E4Ck+8YruYeZmLXdD5mqN9uc8mcrT6jIIbxHUtzzMxaersMbqYEgdmIVHK5jenP3iZazXU02m3sOsfE6QZUXC9CL6UbaS37SNn0z7wOd9bobUorJjKf7Th4dK2YjoT0TFipUTm61a20thbKsoJGPP7QrzVu62zJ8nM3F1OmXDk78ZwBMa7GNhLY9xEry1r7j3EQ8+tFykOMDGBiZI7fcEyeMARRK28xgPsQBe4kPSoLIxJ8e8ZTWqRtZQf2meoT+UCB2e5jpqWLDiB06bz2eJ1dLW9o3LyDwZzE0dqpkqcTpaBvTVgcrkYzMa3i3rRLyAep3PoeA5wPHc59X0+28+rtO0n8ZnoNBpv4erkYY9yZ903x8Flypc7uK5YklwIIUoCXKixClCWIEhCUIQgWJYlCGBKLEsShCECxCEoCEIBCEIIEICVBCGIIEMQCWaLBUTRRA2r4/edCsYAi+kqDfc37R1U5EzrWN6GOMeJ0dIuXA94jWmOBOr9PX+amO8zOtutkVha/buY2Eq5GYduFuJPJzwJkz+qeOW4H5kEVAxzPO/4g01q6wPyKygC+x9566vT7VHk+ZNTVU2nYXoHQDJBEhXzqtG3RTUuz3t/lAM9Q2lpd91Nq7OwrDBA/7nM1/09vU31jKn2ijjLuJh07rDzOimhZVzs4Ii1ifw9bMBgjj94DJQPWlYAA+Zjq7k+moFrZWvbrj9I95yhZY1m4sd2ZWqDPaXYkluYhXpvpP1h9QK6NRWthzjefb59/zOuW0pcYTaD2R0J4rSX+jgjgidjRfVDgm1gFXrI7mN4t5r3WlRTUuG3D5mH1rXn6foTagy2cc+JxtJ9crDZy7DwBxmZ/4m1pbR1Irg1WrubI5yDxJmz4m4+U4lySxO7kghYkAhASogEvEglwKliXLAgQCFiQCWBAgEISQhKIBCEgEICUWBLEghAQiCEBIBCAgWBDAlAQxAJRNUGTM1m9fBzA6mhozUDn9o66KPjiK6MhKQQ2QeSPmMpm5goBJzOet4309bOw2rzO/oKErAYn7j1mc0CvTKEA3Wf5h4/HzGKLWawbjk5jWk1VjLaxJ+7/aZ6a4+p++czT6gp/iG+YNNRC8dnuZHZqsFiAwyAwwRke0U07FRgtgRnevg5ghXU/T67Ub01VLCc5xnM5tP061WItTGT3/1O+ORJEK4zfR3UjZcCPJYYInk/rNYcApgYY9cZn0RwChB6IxPn31mvbeKkXATJz+YHC27CSRNAosQnyITVkkiBqkNNGOm9xKLSoN9zHAHcxu1AJ21gbc9+YorFW7mqsgxnn4khTmmYhw26dP6lqBbp1tZSwChcAxHTim0DbkOOcTbVuKtE4b7SeADMtY8cBLxLxLAnZySXJiWBCJJLxLxAglgSAQhAgEKUIQlEAhASgIYECwIQEoCEBKiAQwJQEICBYEICGK/tyZAsCAQwJYrbGcGEFOMwIs1SAojVdQz9zoAPO6AzpEschFUnPxO1QBpmRAoNpyWPe34/M5tLpXWy1ktkckjG4+B+PM1DEVDn73ALE+F/wDmZ1rDKWercWz5yZ0tKmbBOOj7STjszr/SWL3gkcTGtHtdVuYOOpVK8DPc0JL12ADODxAoDbsFTI0YVMyG/TVkBrqwc4/VPPfVfrRsZtLphhR+pyCD8zz762w3rtscqo98Awmvo1WoptBNdqMAcHDTUsAMmfP9PrQHKgbMnPJPM9TpfqCWaIC2wCxcj7j2B5ghrUagk4BwJwvqOlW9GcY3f7mW31SqwoVDYZsMTxtif1T6g67k07AEcElej7iRpwNQBp23Nk89Cc6+6yw/cSR4jOoc7SrtlvnuLqpIJz1KzpXYd2YxTQ1re0NK/wCs3DnT178DOcDPUu6mGUor0qb7LVQnomIavWV3ZG47V6yO5lrtQ12wtjcB0PE5pJzJmLus8S8S8S8To5qxLAlgQgIA4lgQwueoW3HYgABLAhAS8SgQIQEICXiBQEICQCEBCIBCAkAmiIfPECIhY8Cabdp5E1rO2Rxu5kqqB4mgUY6gAYm1akgkCBecj3hVVmyzaMDIlDgY8wSfaB1E+mKKywdt3j4gV/T23Llsj4HM00Op31FXY7vf3EcRzY2F8DEzdamMmoXS1BgNzE8Z5xMUbdlnJJ5J+cx61S6hfA6g0VLVuZ8HPHUVYCpWGCJ3PpY2IzkDgHmI6dDedigZ8EzsaPTk6fbZlSW6x7SKCu70Ua5gxTB68mY1/VqrKb32FWrQtgngn2EW/wAUWKtNVdZ/TnIU/pz1mcUXsmjdjh3fwR7Y5gc/WWsBt3ZssJazH+xi4QgZM22mw7mPMlzBP1HCiVGmnAwWZsAc5M0OvrrrwxwjeB2fkznNqksXYcAceIna5ZiTJCu9/G0gZ+3b2AOzDX6qb2FZ+5DwVZAcfv3PPI5z8Ym1Fm1vtPPgyRaY1mjdLjlT337zLYFBnb0xXU6bZcu4E5DZ+5eJz9TpnpsKY58mSq52WBGOPeXqwxSvHOZuulYkknE0vpK6YbcHB5ijk3jgHz1FipPidMLuU7h1FdR9iYXzNZrJTZ8gy8SYhBTNshxCAhhQJfGIQIGOoWCZY7jFFLWuB0MwMPTbH6W/pKCz09enCqD+kD+sQ+oaNSTbWAvHI95KscoJ8ywhmoWGqgS1GQrMsISZscYhKv2n+0UDXWBnPiHkEjjE0rIC4kxxwIAAEn4h7YzotK+os2rxno47jdn0t6dZXXgurAEnHH4kqxz0oYp6hU7M9zoaTQ2apGKEKB5Pmde3TJ6PoHBYjGMSafNZFKjZjhsTPZrMIaHRrtDFSXB5OcD8Ro6SoMzKq/dyfzGgFG4KeSeZVjDHA5kqxxLdK6O5XgZzgSksevpiDOncispBPPkxE1qvQyR2Zqoaqt+zngwy5YYiyjgRilS7gZA5kHc+jIDk45HmN/U9YNBpjYF3MxwM9D5hfTaRVTkEHM5v+KL1SqlAc2ZJA9h7wPP6rVC26xSSFJ557PkmZ7dlALcM2QvwPJmQIoKO3O4biSuePj8zN9U1u59qrWoIHuSf9zASa5jYwDbQOciYam0sduMnHLHuGg4cHyJgzYPvNIiJkwrNhIAI47g7sKT5ijE7oG7Nh8jqAHIbPmStssN3UJ1XdnMiup9P+ovTxgE8YyM4nco1NWsQpbWu88KR/wATyVL7XHzOtU5GMHkTG41jqv8AT87gpDfEWFJVGrdccR7TW76gxGGz37x4aQ6tWIH3L5mK1Hk7KAlbEeZzb9OzjI8T1Gs0Ni1suwn8Tha3TXUtswwA8zWazuON/m4hDJIHvJnmaLt5IGPadXNstKllXGSxx3Ga9Ait/MJxkce8z0gayz7edvP7zqYBC57HJEmrjRtHQaDuRduD+0z+n6WsUVucBvJ95rj1KDuY8+AY5WqImEC7QMzKgt+0Z8Tl6j1bN3YTqP6i3cN5/T7xcFmDui4BXs/8RhpXTqF4C5YnE2s0+CSVwfiNaOjCK7e2ZNS43S1I5+PtOR3BYD3xGSM4wpOeuJi9bEByODwPeUBkeIzXor3q9QL9v94xp/pNt9BsV1JAztnXoru0+jB9IsCCTjx+Y3TMXpdtWmRnxv46mturqDCwqS3QHvEQ5dWHWBxx3Nxpgml9ZWJbOCT3iYbb0rZqGa4MFZRnHj8TAs9li7QRuO3PzHNDpjbUpd8V4yFHGR5zGkapNWla7dq85HZPUDPRfT7PULXYK4Ix/wAxe/TBArBick/78TsWWElucDHHMQtsVSo7I9pKrltW7MQwxiZWJ6QznkzsPpr7ArBBtbsg8j9oH8ChpBYM1hb8y1HP02ke7ZtBOSAOJ39F9JSpibVViDxjqH9No2neQy8cAjxOlmVNCiKi4UYE4P8AiTSg7NQ5Hp5wQByT4nd9VfBzjvEx1VVWrqaiwZDDI+D/ANwj51c7WfrbAZv2EV1RVdta5O3s/Jna+qfSrdE4V8FTnaw6M5F9X3k+/c1QuoJBmLggxzbtUtjoZiTEkkmVAv8ApmLIcZm2eMS2O6o/mAtjEsNk4zBYHMgWQM0rlxxmdKsEWAGK6J1SxGboHmP6nG0OD+JjW8dz6atWpYoGI2rkDHc7Gnf0FbHkTxf0/VPVqAynBE9Yb0KBs9zG43hW6w5J+YhqTvOWwRN9brdNpwDaxUN7DM4zfV9Jc5UM1fPG4cGMxNce3S7mPpJkj/TMNjHGVIGcZxPR6dF9LIEWvKqQgwSx6nXs5QGh0xqRt3J/HU3vcAZIwYVZzVkElsTH01sJLk98SDRN7acuvQ8Tam0JSN7Yz1MTctQFaHs+TFgGutZCSMCVWxd77AoG5Y5dQ4VFrYc/rA8cRLTD03Ndna9ETquzempA8cyAm9KikKFycYAMWPpIoc43DmY32kE85mGnItt/mEbOuYDmlf8AibjtHnjiN6j6bWV/WQ/fPke3xB0SVabtgfke0ZusBO49RVaaAMh9MghRziPW2H0G2FQTkAGcg6oj9PXWYS3AspYjg5znEyrRCi1VgqodTNTcuoYUAhUPJPiZagpvSzA3HnA6E1pSmwF1+1/jo/tAd0rerUEDfpOFHuJpqqKwochRaABx5ientFTkgZJ/tCutsf7gAc9/Ei1rfqHZSyjIHH5i/wBPdLdV/PVueifB+Jn6hxggbT3zF2vY2YrBJ+JUdPT6x7nYWMBWbAE//X2/tO2lVZv3hcFBtB8TymkoY8OCpHPM9DobmCHdZuC+4jwjo4AmGssC0smTucbRt75iza4bHbOdnInJbXu+prIcqATnIz3LUjpU+ppQyWEGhV8ZOc+MRaltQbKzgqGbG7bw/sT+0NvqNZsFal9ysBnwR5my6iyp2ew7lPGff8TNUX1HQfxemRbLQHTJBPmeO1mmKWlTwR1PV67VqENgOTj7R8zzOsuNthZu8+JrNTSPpjaUPORObZWQTxOnn7xiKahs2HHXU1iaSKwTwDNHGMzJiJpGRHMsKSeJDDqJBAkVtp6yTiOWnjbOfbeyKSnGOiPeFodSbDstYliftJmdxa6NChG3HAA5MO/60zoE0rCvb5fkmYatgNM3zxODbZzweJMyrXQ1P1G/VHbcAceQIgw8gzMuSDzyZEYg5JmpGXpKWdftY8DxDs2l1cYyvmLW2c5Bgi8dMIiU01gQnHmYNYT0Zk1obqZl/EZhWmPu3F8nxNvXVTu6OPETJ56kJJ4mkpoWg2Bs8++e422sPphckzlciEHI95IU5ZaXX7Tx7QQTWRnB4zxFdxzCDnGPEFdPS3b8h8EfmOswsrYE4wOOZwqrSh4jlWrGwq2TJuLmtPUdWIU9zfcq8ODuI7B7iwvrBypcfE2JV69yNyB+kiFM1WncHzjHGJ0VZsjIG1x48Th1X4wpXPnqPDVDYNhIxxjMmlN22irkdmHXYtlJKfa4+e5mh/iKlBKlvnuCupNZeuzHHGMTKsbHYjniZU3tVcGUkfgzZxbcCa04HtxFWUp9pXL58cyo9BVq6rkQ7ALBwccZE19YCtgMf9zkaQbKzaz7SvO0dxrSMNT/ADKW2Nn7kc5/pJFoLL/tbk4PcXJbGxASWGW98e0loPrldpyDyAIQW42ZCEMOQesD8wokrb1FPp7CRwM4z/WaPa6nBJ/E5WpusbWhzzsOAT5+Z1DqqN9bsmC36j7H4EqBuscpt8e54AnPtqsbG0Ag+QRGG1a3ahq3qVqATgqMEfkxX6hqhUhqqUAgY65Ue2feMNJ3310DAJdz2RjAirOGGcY+DMG47glpuMpYwyYuxmjSVVGwk87QM5EDLM13YoynZPOYJ9FXxhv68SrHr2jAIHjmBgWIOD15krJVwy9g5kdRs37xgzNTg5BjVdPVWbqSc/OJx2PJmzuWB54mB7kzDUzLXEHEvacZPUqPR6iptOwPaHozCxg4HGM+YxqbCRsAzjqLBS36jge0YCNS7cg5lKiHuWyqgwvn3lopGQEDE/PIhGb1sp/ScHqQDd+psH2xGGNnpgFSDMxtxznPmFbro62q3BzugWaW5yOQwE1qsAGFGTGELYGQR+ZKQg2jtUZxn8TJq2Q4YEfmdpSMQXVG7wfzFI4+IQzOsKaW4KqTI+jpOSFwQOQDLUjliGrMOiYx/CEnK4x+Zn6X3EAFvxAPeSoIsJb2xCRz5MBqXRQWUgHqaUoGP3HHwPMDZLWU5Ukfgzep2e31CW9skZ/vNKEqQYUEse92MRg2GlFrWpSDyRjImGl3sa2qJOXUcFfImVmotfPooFbGM8Bj+JWo11VTgomHxypPAi+nqsbNzu7MTu4PEKNEb/7of1EPDH2Ma0xVWG0bh7SqSrVv6iIF84znH5gtrFrYrRUtbYxu6OI9Dmu1ta2VlzsLfqwM9eTArur1peoOSwyQQSMTi62x2ZE/U3fHMGkXrkojYIKxCuoNALQdtq5UkHcpxBsrGnpLl1dh4HQ/7ijWPQQLbGCHB4GRx854hafV132hUGeOEK8/1hFV/wAUwLhWKseeOP6RDVsTa/5xxOhZlrVY3g+SAcAft7ficvVsA3Chc+FbI/M1gTs7mfOZoRuMm0HiaQVKj7nIyVxgHrMjW2bCucKfAGBNUAVfTHO4yrLVouKgEhRjvz74mVYtWK1+4ZAH3EjOT7DMSutDHAChR7DEO+97Sd3WZgQB+ZUBc5bAyMY6HiCmQPcSWNuMEMVlBMYP5lkg+IJ+OYF55hHGRnEzII8TVGVFJ7bHftA7ZcMSScTStA3IH7mbPSK1UlVwDhsdQLGz9lZGJkAEON6oD+8Oql7dx3BT4HvDVwiKo4J8TZGJrJ2njsyBV67Bxz+0Yp0i+nnZnPOfMYrp34bo/M1ZxWu3iKpRF2//AMh8uuB3CNq/tJWUbJA/GTAANx59pXpncGPK5xkczXYrL+kZ9jMLdZVQDsOXP+XPmBtsrY4R9rf7zUVsUX7gfYgRXT6uq8gXKC2OwMHMfqRRVkZ/GZBl6YPBYgjzmLO6VttDFm9x4/7mtz4bbWrO3sItaqWYO3a2P1AyhrQv6pNVjD0jlSreT/3Ghp661LmpW28EA9f++85ml1TIWVwWXoCPVapaV3sWdSMNyOPaBVV6C3C1jb53HMbNlV1Z2DBHX595zzWuozdpBtPb154H4ma6hNM6mwFiSeB4+YB2F9O5Y7QzeTggj8y6dUwLMwzxg4HAmtWo/iHNQ2qcbhuIYMPOeJb6dDWy1+ghX9QyQQf+RAmnvsuQqwV18gnsf++0CwoLDULEqYHH2rk/vFUsfRWb/tIP6SOd34PiVatdwrZClVjHJDN3mINLKq6Mk2pa7DCqVyMxW36lbVqOSCuOcADJ95sx/hbVqYgYz6jY7/HtOfcmn9TdUDYnYG4j9pQKapxa1v8ArJyCMg58RqkopN6ErWv3YzyD7ZnMvvexwcnA4C56mjXMdMKx1nJlQ7/HV+qGSvG79X3Et/XqC1TsoKBrFxkEA/0nPUEnidnR3pTpGV2sBU7tqtgGFKWae2lQzAYPsQcTEHniPO1eqDWKdj45XvJ/MHSac1sL7Adq8r8mKNqqxXWPU4bsjHWes/M5+oH8xs+evxNmY2XBiVOeTk8fvF9XdufAACjwB/eTAs4CxexhNbH4irnmaQLGD3ITKzAs8S8wcyiYBbjnmEADCQAKCcQXfPtA9H9LsLbq3bK+x5ja1rWxIXKnlfiJaJGrsvwOUbx7Z/8A5G9QLa2QopYbQuR7zCtNyWDBUZ/ECsmsknlesCALCh22L93xMzZtdyx+0jnJxgQGVvyfYiG2HHzEadTReGZLFBB5Fh25myavTWHYtyh8ZwxxAB0tduBgDyZQL1LyPt9/E1S6r0vVNg2A7SRyIVihlCAjJ5HsRCMBqmXjMVtxa2cAEnkxi3SMigqysG9xjEyTSXNUWX9QJyvkSjGtWqfOeB0R4nXo1KJQF3jaBn7hOSXGCMY/eBuxLuUehZ6QyNkAPyGXgj8jzMtTpa2UvW21s5GejOUuo3KqE8jrMfqsamoo2GVvIMzCgeixANwwTnDKcgzCqwbCqlSc5AI7jJ1G6t6gRllI5nLZSn7S4O3obUVt6EJZjlf8rfPxOXrNS915ZjnnqXp9YayAQMecCBb6dtmU+3J/pEKa04urVbKmLL7gcr+RGLt+wMDwVAz/AMRRNbZVaAj8LwD5I+Z1H+oodPvXcrkYO3xIpZNIloV3csCOFTk5/wCohqa3o1Z3HknOcx1vqtjUFC2G9wP+ojZatg3O3MuIy1FwYkfdgeSckxFnPWTNryN3cWZjzNYgl4M1H3dTANNEsI6gM14Tnjd4gNY5JDZ7mRY/vCWzgbu4U9pQjcNnnjiddKmara7lmAxkdCcXRsvqBmbHM6r6jIBVsd7V55/+JnVL3aatPuLFV8eSf2nPs0pLfrXb7xzU6rJFbKvP6uM/0mK6kKzrWqIq9sSQT+8BR6ERc7SSeBuiVyJn7cj8xy231iTZtVvB7z+Yk/J4EuIXMqMHTvkAjkzN6WUZwMfEozkxJyJMwC3cQSRKlou48nAgek+nuUtGASxPidN7EWwgnLdTLT0iil7AoNnjPUiZtdi4QvnAK/8AMwrLVLsuVlHDAY5nD+r64Z9Gog/68H+07F+roastednBw2cH8CeQtZd5xLgNGbBmi5ByZhWWzxGVNlbK3p+eNw4z/wAyo7ejrW3SqqXrWDy4Jzu950bKV2VjcRtHJc4wCcg/Inl31VlgZLTjbyAowJ3dBrNNfoUrsBzVxkgHGfP4kUxYhrTJfIBwSpzgxdbXqbKtk95EZ0pf1npVBW6EFsMcMPjP9pWq09a2WjAQcMrY+eR/fEgx1+yytblGLM7Wx0YjmdKsEjYwVqz4I4MVfSAWkMSiZ48maxkv6bHkKcRmo2FSjnA8Z8SgErYKmXcH+sOyu5mB27fyQIVLiykdHHREyy7L+hiCewJqQ1afzasg8EzbT3p6YTeyEQOc4OejDxtQEHv+0cNQZizWgEnjHMXeooxWw/jB7ijEnHM6Ok0jFS94IUdAMP7xOrYxO+sHHgHbKbVNW+a2I+IR1LLdOqWfy/04DAjGfnAnJ1lgsbcoC/gYkW03sQxxxMHO0kZyINZnmZsJoxmbHJlAy84gmVA0DQ0JzkYmQI8zapqww3DI8wpvT1m8YrGGHYzJrtQy2tVW+FXyvGZT3KKyFUKVPGOzErWyAQefMgaq1jbQtpDY6J7H7xa21TkLnnsnzFySYJMo0DcxlR62HtsxjgHsxLMs2HGIDN26onDhgfY8zEEnLMeB495mHIOeD+ZYIYNnj4EgLcr8MNvyJTioDgY/EAuQMQC2e5RR4MIHCGB5lg47ges/iMpnccDwPJmquifzAcErkj8TmVe/Zjdab87mxMK8rqb3utLsfwPAEW7Md1NIXycxXbNItLDUQV7HPIl2Xvc26xix+YBHMgHMAy+TkzfTsyNlSRkYmSoWYCMLXtxiB1kssvdLVABVAGI48zr3j10toBzYFVlLHGDx5/5nD0Bf1QqDO4bSPidKzXGq1vRKnA2k+4kVgzWI5rIYOvYPiWWdxhwSPeMFhr6PVrXGoqABA4BEzAssqL7TtAyeR174hC1YCnIPPPnuNFwAGJIOPIzFQyL92Mk+810yDUE7+vfOJQTagMpVjjPHExGmv3ZAG09E8ZmlukrrJzcR7DEy9W0VnDAKO8eYG4rAH82wqf8ASF6mimnADqrAeTwYtXU2o+53FagYDEZzNRpaFI9TUlsjpRjn8yDDWtWTuqJ9iCeomST3OjZoVuQHSsSAcMHbr5Er+D0zrtRmRx/mJ4lqQip285gud0u2p6n2uO+sHOZZ09y1hzU2w+cSjI5g7W9jNhQ+AWBXPWVPMFmYDa2cexgYEEHkYknSXRK1Y3q4fGT7CJ3VqjYU5H94GMgPMs4xBEDUtmATiVniUcwKYwDITzKMKqTuSVAh7lqYM1rODnGcQBZcDJPPtBQbmA8TSzceSICkqTx3IDO0HG1cfiU61nkNg+2OJmcmATKPWDStXYNp3CY6iwoxU9zpFilJYDOJx9X9x3HuYCerp9Vdw7E5z17ROspgXUCys7RznMo45HMNEzNHpdSQVIxBqO4kKQPknEo3rr28zQTXR6nTLuq1VKMB06jJz/WOmnQvyPUrZcEr4YfBOZAGh1S6ewMRz7xvVWV3aY21oBhvHiJvo6nr36a71OM+mR9/zBqsK0PWDw3cKa+m6pNMzh+mGODidamulXL1YKOuQDz8HuedwDjE7f0ytX0h9RmyjZABgK6jSvbqm9GkKoALE8LmYqrUan0rUYMetvR+QZ2SFt+1Cyqpxz1K1VDWUsoUb0wATx/eKkJejWw5sU47B7/rMa2Si308BkbtmEStZq7GRxhlODKNrlME5Eo6raek/wD5jt+PEUv01tGbEfeAfHeIot7IeDNhqizDexx0R8SQEmqNY+3/ADdgdTageoGBrwDyT7Tn2b0JXnA/2jGn1prByJYOqoTA4U7RjdgTMstJezfnPjuc67WljuXjMwN7MCCe5IV0adY7sVf7x31zJYcEu4Bz2SmTOYthQ5B5mlmrL17WPxLCr1FoJyLCfgiJu2TmUx5gwijJiQzfTJU7H1X2jxj3lRhNK22GPHR0EDdaQfcCZPoQvJtUqf04HclVlaanA2j8/EWZAOjmatVYmdwIx3NK9Fc5BZGrQjJdhwBFUkRBnWf6YgGPXzYesjA/7mH/AIzUlyopPHnIx/WKE1CnsZjlKMnC1lT/AKiOpjWoptIfKuvGCOprm0gndux4zA0FS5L2EH8TJk9T9P6R4xMzaTw3M1F4VBwBIpS1CnG0iYlT5EcfUFmI8eMzKxRtyTg/EqPWF9umZCOT1mczUqwUDBJPAnXtesnDeJldVXZWORnsTKuR/DXKitt3BuPtOcSwTShY43D/ACnuaW3MhZQcZ7wfMRsa0B2I+YQrrdbY6mvgZ7IHOJzgSDNbm3WFvLS6VqIZrWbGPtVf800BVue+YzXayr9h+I3Xq6rlSptOnpjjaB4+PmZ3aaum1FpdmV1z92OOYDX0y1BYGGRYp/SONw/Pia6sIpS6pCiXAnb7EHmJ6eu2u5XqQlgcjAzOtoHR9+jv3FGI2jGCp8cQB0dlWwCwED4nTWpa6h/OG1jngc/HE4mrps017I+Rzlfke8abV7lUMc4AEiuhqa7f4cmknHkZ4Ik0OpzXtZsEDAY+Znp9SG/Uc1kYYRfc+kuKYZFJwGx2JAH1esi9bWOd324/Hmc0nnid9Maqp67FVuOPf8zz9mASPY4ms1nUxmG1NtaK7KcN1AQ4IPkczpV3tqqzRYcBh35EBSp0YYe1lH/65mn8Echjanon/OOf7Q/4Ckd2vn8CFdsFW2twQvBGIqldTpLaF3kBqicB16P/AFFszqaS0lGR1PpvwTjiI6rTNp3IOWTw2MZhIwJg5hqjNu2qTtGTjxAlRU1oQO3JxMoVe31BvJC+SIDxTTYw+SR5B6il4rDj0s49o1XptPbxXbZn5Amlv0+vaNrsD7nnMjTDRFHLJaCQOc+w/wC50bdHeawa8WKOl8kRRa6kW3YpVhjHOc4mSfULKlC/qI/1HMaHKa2ALahLErQEnJ5PxBOqKsc7DURuZBw3xmR/qFuooZCjNn/SJybXZnO7Ib5kEu1l73Fi5Hx4m9eouNIGTtHjMSK5Md0t4Wo12Ln/AEn2gZancyo7fq6J9xMlfb1OkB/EVhBxWDyM4mWr+mmqovUHYjkgjPEUI4DEkuBM2GPP9IJMrk/Mom6ETvwAOZEVBnfn8CWWVf0ZH7wPUXPWzns/JMEW/YQ3Xj4iN1pXOOCTF/4ll4bJzMg9Qw3sQeZz9TqGrddpBOOczS69N5AOfmcywkuSe5YLstaw8wRBhCaG1TFSCDgjqNWXLeB6mQ46I6iSzZB9wgPaHW26azKnAPa+DOhq7K2vq1KEAsOVx7TmLVj+mY0gL7FsVgF4UAYzn5mQ79UIeqjUVDCljnBzg/8AviItYC+cAZ9p0F0p/gLAHNgYZAUdHOepxzy3HUDp6cgkd8zq6kbahvRGB5G4ZnFp3oFJE6tGoS5BTaODwc+D4MiojJYVbCrYOyP/AIhXUqtq3pStpbs4yfzBemtFIFxyDzgcRmp0SsqEJAwTk5gIarTPqWIG0WDBRScHHkHwJVX062s/e1QI7G/B/wBpWrvsewrWDWG4Yg4H5MXVUQAm/e4625x/cSoa1NL0j+YgKnp1M51dgVzuAYd4Mbr+o2E+nbtesk7lIzmY6rTItVd1IcBzjYecH4PmFM6bXhhttwdvWT/b8Rr1qLK8uGKk4GeVnHs0Wqrq9V6mRPc8Ym1Gn1Oc7Nw4Gdw4H4gMDUimw011oFHABGP6zHUafSMcpuRj/pORn8Rl6qgo9eysKw/Sq5I/BmVWq+n0Vll3sT0GOTj/AIhCTaFlcK2Tn/MnIlWaCxACmH+B2I3RrksLJea628faQD+SJGD13MAjjz11FIVFd2mUMCQx7GIaXtc6pYwVfJhNYTlT0e5VdFbPyTgcwRp/LtUtXtq28MvuIhao35Hc11KhHJXODFuMwNhqLErNanaD3jzF2GTk5MMnmaAj2EoxCwgMTUgZ+IJEggdgMAxldSzoFydw6xE5athgYCbLgkHsdwckdTvCunUU7nqTIGDYw6/p5iI+mNbb/JtqspB5cNyo/EtVzyc9wY/ZRpNhCNYtmcAMwIHyYiylWKnGRwYR0jYXbJi+qZgFAHEd0lKO33ttxL+qUhawa+ffEg4bN9+YFnJhFeTBbuUDLEgE0VMiURTN08THbgzVGAkDAJx3G11Vz1ipnJT2nPFs1S5RA6VtzV6RUWwbnOT74iS4nQ0WtoasVX1Cwk4ORK+o6AU5u04wg4dM52/P4kVNDcy25JzuGGB6nRY6d2IbCtztKjGJzfp3pnK2D7m6OcYmupqNTZD78/GIGpyXIyY7Y711q2FyBx9wH9ZhQorXfcDuYcEnof8Ac5f1PVWtuV1KgnC5GOBIH7NRpNQoFtxOCc7ftAPxMW0utrQnSlraRyCpwf8A/PvONWUz95YD4jiaizTPWa7Gf2PP9JqIKhT6hWwMuDzxyP2nYqb0ainrKqn9JBP9YpX9UFxK6hcZH2lB9wPxFNc1lR3pZvps84xyPf5kU1v1FRNnqLbUOGwcjHyPE2rqerT3LhvSJ4JHicfTXtW/2c5yCvvO0lxuqFhb7Nu0qT5jRzPqFzIdynb4nNLEkZHUZ1zG65jjgdRM9ZJMqNkKlsnPzOzpdWdRTsRPvr5AH+YTgowA/Mc0Vj12ZTBJGCD5EB+zbbkoCHzCrVdvTZHePM3a2tnUCnbaw7Hk/wDM10qbVNtmVLdA8HEyFdTpntqJ2EEDj5E47ZBndv1BDnnA8Tm6lq7QX43/AB5lwKAwszXTab1gxZ9ijgHHZ/6lXUvRjeBg9MDkH94AboQbMxJ9pFJgaEy6KzdelQOC5xn2m2l0/rbmKllHGAcf3jyPpKHb0UAsAILd9fn/ANMAdbXjTrVWwppUZZ2Ofxx3zOdVQiMbG1JKKeWUY3D2EX1Fz217SckuWOfOYp6hAK4lHVtv0RrTbW7J0QSMr85krpW+nax4X9LBfuA+ZyAx/Yx7S3soA9QAH/V1+DCujbqKK7dyKCfbxFdXr3tUrlQPYCc+x/mYs5MiDdu5jnJkzJKCWaLMxCBlBtxKJlE5gkyAsnMNG5EyBmi4lG9VhDBh4nf+nFncPj1EsG1ge/kficKsAkAeY1p9TZp2+048SaOprNKunxdUhQA4Kcnj3zFTqGewE+Ju17egrZZ63B3g+D+0UsQBiy8KeQJAWr1TbCoYkjyPac22xnxuYnHUZcF2CgZJOAPeO/8AjNLsy+pcnjICjB+IHKGlvNYs9Gwo3AbbwZt6V2nTbqK7a175UjnxHE+pag6h6a+VPAVfA+INF5GpCWuXrI2spzg58YigdLqagCloJQnOAcYPvHlCarStVW/3Nn7SM7vY/mIa3Q/wrqybjU/RI6+DNKVtqqS1KwwB9v8AiFLaiqzSWbTjJ5yI9Q4WjaxGGGQR1n/uTVONVp+U2Mp6nNrtesNX4J6Pgwja2ssWOcZiVw2/bnOI/dYpqJHftOZYctKL8CN6cblZeDkEj3BESyTGtM5Rgw4IPcB6i1iagw/QeM9xnWapltYEwuNWgevarjvce5ztQ5ewk94xIBtuZzjJk0tJuuC54J5PtMgpZ8KMk9ATt6WoVUbSFrcjBOcwDSqiuoFhsrBJAJ+5v+oNuvSupsbeshCf/cRLWeoGyzh1HRHj9ohW5N5crvPjzzEV0AKtZzblLMfaVAO74MSrrLW7AOR38Q6WZLh9gBDZwJ10NO5rCArt+rjqEc3Wu1YWtcqFHH5itbuLG3scFSO41q13WsSc5OYk2Q0DJ2+9jtGPAizAxmwYmBlGfIm2nuNTbgATjAz4mJlg4gRmmcsyoElypJQQlwZcAvECF4gwCE1UTFTzGFxjJgdLQ6JNQFBtK2N0AuQPbJgWVvU5S1SrDjBEwr1VisBW20cdTt1KNXogdUznachuyPxMhLT3shVNxCE8yzl63wwwo4+YZ0yI6msm5ARuGPGfjuRqqlttH3LVjgk9QF629NTZ2xGF/wCYvfe4rCcgdmbEq1w28IowCYheTvOTu57gCGIbMaTVuOcKWxjJHMSzLDSjraPXKFdL/vRsEg/7/mdFNXpABWr2Y8NnGP2nmQ01VsniB177BXb+tiXBySeDnyIlbp70X1bK2VGP6iI1o9U2w1lVP2nscGa33NdRZU2BuGRIOeSAg5zmL2JgZhMpUnMAvkYlALwZsjATDHMMHEDtaC/AxwQZndo7TazYOCft4/VFKHZU+0gHM62k127Ick4x3Iqzo10tAZSPXx2x7+JzbNYzAKRgj2jX1O4NtUNll7nJc7jnzA0FjCzcGIJ7wZobKql/lhg3ZJMWzI5zKhjT7Gb1LW+3d+keZ1Dq6noLEAqeCOiJwWbKgeBIbG9ML4zIGrNTWRlc58gwGIcZBH4iR7lq5VgR4lGz8iYMMGMNgjI8zFu4GUEwzAMAZJJJRJcqSBcuDLgXmVJKgWJpuOMTMQpBtU2DHTrLGrCbjtHjM56mGDiB1dHqNhbB5IwPzMbL2tJLnJYRehsOOZGUo5OcjxAltuK9qjBJ5izHMK1stAHMCpMxiqtCMEcn+0M6XcfswAB58wFwfiGgJYCdXRfSGO2zUY2dlP8AbMZOk0Fh/lMUszxtHB/aSjlVMQwOcHqHqLCNo7xK9C0BtyEYbac+DDroawjd0QYCjvumRMtuzBMom6WDkwSDjOJAYHS0dFdgDXWFQelXszon6bUrhheVHZU8k/vOJW+CvsJ0xrqT3UN3hhIoNTpSMsj7lJ4JPYiOwkHvInQfVPYmxBmvGSoHAnO9R1BGSBCBzKPUEtzJmUVDCErAzNUsIGIGbIcTLE3Yk9zIjEA1bAxBYwZMwKgMIcFoGckqQSi5JJIEkkkECS5UsQLEuSSBYh5mYhCQaocS2cmZ5lEwI3Mg4lZ5liAasQcxyjVeipYcv0vx8xGEIHT/APJu1RVu8cH2My01pFy8xMdzdDIO9bqQ7KuFAtG1uM58Ccqyx6/5f6SpxnEKlsuM84nY1C06rThGG0Y4bHKwPNaitV2lfPcxHc6mp+nOlgU2IUPIOOT+0ml+nKu6zUDKdKM/3gc4EMpUzEggkR3UaZtNea3wfII8iYFPuJMozBxDDTM8GWDAd0+pNZwcEHGQZtrRp7ag1QKt7Dqc0NNFtxxAzIxBjFNL32hEHZxk9COpotIgZbLC7HpugPxIOXJmOaj6e1al6nFqfHDY/ETIIOCCD8iAQaCxzJmUTKKMqQyoFwWl5gmAEqSTEoglyupIFySpcCSxKlwC8SpJIFgS5BLkFiQywPEaX6dq3XcNPYBjOWGP95AlCEhGDjHPtIJRcISoQkBqMzevA8TJZqGAHJxAcp1IrHCjPvDs1gHG7jGcRIuoryvJPUc0H05rAbbVwD0WGQP2gXpXtvvFhwfCgmP20bqtovUEe64EyXTUaOtlW12cjGT4ixLO4Fe5vzIK19BatCWUNXkc/wCYHog+ZzbqnQEtxgcfM7ltQ1ulCZKWJyPacW+q2r7bAQP7S4FO5AZtqNLbQiNYu0P1MJQSqWYKoJJOAB2Yd1L0PssG1sZxH9FpxUov3qxPAx/l+Z1alquX1Cigp2cCQYfSKiug/mDaGJP3cce8l+m01A3sWsyeB0IervUACsliTnvicvWahiVUvkiRXXppqrQMmLB33yJldZp7lIdcjyGGcTmaPWOlqhmynRnRtqrP3beG/wAw4MqOVfobk3uibqgSQVOTiJmd06a5DuDLxwGBwYrqaKLFbCldQcnK/pJ/EDlmVIfmDKIZJJUoCXBlwIZJJIFS5UkAhLlSQLlwRC/pILE301a22qHO1O2I9odH07VX1Cyqrcp65GT+0NtJfpdxuXaPznP9IHRo1NOlbFO2lcYJIySfz5mi/UEq/mpY1mThg3B/M4DvubJmtdiqu1huB/qJFdxjV9U0+ywhLexZtGcjoGcTU6d9Le9Nn6l8joj3jegsRXIZjjORjudbV06awB9QC/GAQcf+4hHmYSzXWaZtLeUJyp5U+4mIgagyjljBzLU4MBinalilhkDxOpX9ScWj28icY2buuIaMQ3fJ4gdzV21PUbAQDnGMYnMNpB+0zCy1iNueBKqJ3AwOrp7mYqSfu6/MYp0zWnfepbBOFbqL6ZV+0/5v+J0mO1MKcyBXWUetpnRdhY9DPUxXQafSKL9u516yeM++JqlhN+VXBHiasosXIcuWxgAdGFZWlLNNlUVXbk4EzoIGncZAzDNFqV5fbvzyBzj8xC0WgsNrYHfHUAdTlDw2R4iDAs54jlGLLCp5yOIX8LXypZgfniVCWnBa0IvAbjrM6FbWaez03O9CMqfeXptE9Bex8FCOGUy662vGUIDIez7QGVJIzuwfb3iOqQ7vUQ9dj2mzWms7WGD0YNqLZ9yPtaQcnUAeqxByDzMY5bpnB+7HPII6i70ugyRx8TQykhvW6AF0Zc9ZHcCBnJKlyiSZkkgSSSSBYlwRCHMDSmv1HwTtAGSfadZNZRSmxakNYHAKDucra1aYII3cyhkyDrabWvudiw6wAIGp1LNpypwct3MadJqLK9ypgY88ZmFxZdyN2DzJAuTkkwgYMIShii303B2gjyDOurIwBdmFQyQRz+04anmMByxWsMcZgdixR9Q0j14HqLyhPicO6l6LNjjnsR3RWMl+Q2Csc1+mbVVBwvI5Uj/aQcMQpo+muqVXsrKq2MEzI9wCAhESkPEPuAGYaPtPUBoJMDoafVEEhjgnzCOts3DDZxOarYM0VjjIEDq6W93sUk/dOgN2nHY+79WJytBYu8bhOjb6jKSMBW7z7SA/4gNkATl26h1YqTx7GNutapgE7iODORe5ZznvqMDmhpRt9ljbV6GJvqaWsH60OOmJ7nLS1hXjPEjX2HtuB1KDuY0ttFu7PeI1p9coQqVwMcYnKsYlswlfAgP6nLqtq5AbgiZ0ZsbasGxyKFKPkf5l/wBoOnYq+QcZGOIG5UnKE8GMLpawVexv09TXTYILuo48wdQ25iCcBhjI8QOdqbAyumMjsTGrRNjfcCqY6HZmzo9Nm5sErzxyDM7dQXwFJgc6SUZJRckkkokkkkDbT0G+wKOB5PtHX0+n0+TvZnHWccROiw1Akf5pVlpc5PmQS1y7knqaae0UfdgFz1kZxMVxuGevMjHLZgOPrLbeXbOItY+5ifeCDBMC4ajPEzhiARUg8wweoGc9wl5MBrTD78mdGrVlMZ55nL3bBxDW3K4x+8g7lOoF24MgYd8ic76tQAK7K61UfpO2VXqGpUjwwgX6otTt+cwEOoSmDYQXYjomCDA1YTMwieIEAsfbCrcociADiVmUO6S8V3bgOPE6i6oX/YSBmefU45mgtMg6jMyW8kZ9/E0tspKnhS3ngczkG0+8gtMCXJsYgddiY7pra+4czDzALuVgygZsgEoKpBtO7zGdNSxJKrkRZzjEYo1JVAo8SBjUWNXQBnB9ovp9QdxV+UPfxA1VxswTF0/XA6gqFgAfxwD7xOzT+nccKSO4zVbkAGXbcUfYfuzyIHn5JJJRckkkoqEpwZUkAy2ZUqXAkuSSBJcqSBBDEEQhILhLwYIMIGAZyTCQ+8pRkSYxINC+ZmzkyjAzAuVJmVKL3SZ5lSQLPUGXKgQHEm6UZUDQGUWxKB4gseYB7uIJMoS88wJmGrmAZBxAZBD4B8Sg/p8Ac57mSvtMOxw3PRgW77hA3TMmTMgYS05AziMFWav1CfuX+4nPB5jFd5VSDyG7lCEkkkC5JJJRJJJIEEKSSBckkkCSCSSAUkkkguWPEkkBir9MsySQBPUyMkkATJJJAkuSSBJckkAT3BkkgGP0H8zM9ySQIO5fmSSBYkPckkCpckkCjJJJAnmEO5JIH//Z]==],
}
local BG_THUMBS = {
[==[/9j/4AAQSkZJRgABAQAAAQABAAD/2wBDABALDA4MChAODQ4SERATGCgaGBYWGDEjJR0oOjM9PDkzODdASFxOQERXRTc4UG1RV19iZ2hnPk1xeXBkeFxlZ2P/2wBDARESEhgVGC8aGi9jQjhCY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2P/wAARCAA8AFwDASIAAhEBAxEB/8QAGgAAAwEBAQEAAAAAAAAAAAAAAwQFAQIABv/EACwQAAICAQMCBQMEAwAAAAAAAAECAAMRBCExElEFEyJBYRRxoTJSgZEjQvD/xAAZAQEAAwEBAAAAAAAAAAAAAAACAQMEAAX/xAAeEQACAgICAwAAAAAAAAAAAAAAAQIRAyESMRMyUf/aAAwDAQACEQMRAD8AgJpaLBgqVPdTBajQ26dTYh8ysckDcfeep1deQC2JUotBG24M9FJMxNtELZhAWJjeUfEdL9NaHrH+KzgftPaJ2sqJljzK5L6WxfwUIljwVC1Q+HwPxJAIbOJY8GtFdZHur5/7+oMfsLJ6lmyjHtE7q8D4lW2xLE6lIIMm3vgmamZESNRSMFWGVP4iH07I+MZ7HvLFhBJXkRK0dOR23Ezyirs0Rk+gCjGxE6wIXC2Lvz3nPkt7MskmzgopX5j3h7OqkE7DiDVK856RCCwLxFFU7BJ2h28i/TPWfcZHwfafPak9RT7Sob8AnMkM3Uyw5djxIwKVwYxVcaHDjcEYI7zCMrOSuUEFV0O77KNfiIC+mwY7GdfVl/cH7GRmBBmdONxO8kiPGi0GU8cwdydQyORJqai2s7NkdjvKNFwur619tiO0UZqWgyg47AgY42+JvqHtD2ICMxcsVOMyeiFswWTfMixcAZME9jN8DtA8lFnCw1+oypRTzyYBNzOYWtZWm5O2KkkG/wBYQphQJtVRHqfYDgGdlWf9KnHeXpFTYq6zfLwgB5xGDWF3Ygn8QbnMhxJTFmSM+Gg+c49unP5nK0W2nCVs38R/T6b6as9RBsbnHt8QqG7JlLVGNsIpb+uM2GLOMsTHIERFz1N8TwGZoG07QCZ0rL7o2qrqYDvKel04c4TCqP1MYiPTgjmfXaLTVafQ1MiAs6hizbnJmnHFFGWVIkFaqh6V6j+47mDVLNRctagjqOMkbD5la6xu8DST0s+fVnEtZSmdrVp9OuK61JHLsMkzh7+xAnFrGDqAKs5GSDgZnWcY92eWi9toxDO5PO8VsODsB/ULEgRLPwP5mitAN9zGqqVerrbJP3mZ6dlAA+0PEVn/2Q==]==],
[==[/9j/4AAQSkZJRgABAQAAAQABAAD/2wBDABALDA4MChAODQ4SERATGCgaGBYWGDEjJR0oOjM9PDkzODdASFxOQERXRTc4UG1RV19iZ2hnPk1xeXBkeFxlZ2P/2wBDARESEhgVGC8aGi9jQjhCY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2P/wAARCAA8AFwDASIAAhEBAxEB/8QAGgAAAgMBAQAAAAAAAAAAAAAABAUCAwYBAP/EADQQAAIBAwEEBggHAQAAAAAAAAECAwAEESEFEjFBBhNRYXGxFCIyUoGRocEHFSMzcqLw0f/EABcBAQEBAQAAAAAAAAAAAAAAAAECAAP/xAAcEQEBAQACAwEAAAAAAAAAAAAAARExQRIhUWH/2gAMAwEAAhEDEQA/AMO1EWzCWB4GPA7y/ehX40bZ2+5Zy3j6AEKneeddeUDLK1hEvWzECGEZ15nl8+NSv9su/qWyBQT7TDJPw4VTb2894XRdIoF6x27uWfIVXZWrXd1hDuj3vdHb41PPs/hps4XF3MkEsrOiLvTO2qk+6B2eeKT7U6o7QmEEYjRW3Qo7RWrhjis7fdG7FEo4k4+ZrO7R/LPSnmUyyb53ioO6pPn/ALjW04Bhe5lcRRNK7Hgqkk0W0aWy720J2kblAj5J8TwHwoaXaUnVmK3VYIjxVBjPjzPxzQeSTknJNLCbq8kuiqkBIk9iNNFWqlFcVc0RFEWNMibUUTNXBNKIjtzjhVnU91XiSgI0syxoMsxwBTvakQjmi2bFqLcBWxzc6t9h8Kj0XgX0+a+kXMdnGZMHm3BR86Y7FsfTekyB/W0DyHtOpNTCCmtLqwhmxvLgdVMO1SAw+x+BrtjKLOxMg3RI40z/AL/Yra9IbWMXkUmB1dyvo0nYG4oT5Vh9pxi3s97dO9FJ1TDv5fSo3VgL28kkOZXLvyzwXwHAUvJLEknJPOvElmJOpNdApwOYqSrXhViDWmDVkMRY01trbQaUPaoNM00iKgV0kS8Igo4VWwGavZxihnf1qoLLJfROj0KD9y8uAx/ipAH1P0p50Hh39p30513DuA+Gn2pFfSiOSwiHsxIox34LHzFaT8PRmwuZTxeUn6muN7XEbS4G2bnbmzHbDs5eAk8Cug8hWe2kG2hbiTG6836cq9kq8D8z/buoGa7m2ftuWeFykiyMQR40YLtL25kkOEW8/cGcBJe3uBz/AGPZU2KZkCu0ZtGFo7hmKkFiQ4Ixhufz/wC9lBmqTXqsjOtVVJTitGMoJMUYk2lKY3xRCS11lSYGXSqGfLVV1maiWp0J7TlJmhftLfQAfatp+HTZ2TIOe9msLf6xWpPvP5itV0CneK3kVToQfM1w510+EXSq36ja1wBw3yaTQXJhfOMqfaU860PSpi947NxJrLNxNFaNVPbLtOxE8R35AmSebqOf8hz+De9WcljaJyjDBFNuidxL+ZLahyI39bTirDgw7DTDb9pA9vFOECPJCshC6AE5zjurS9NWVNczXTUTS0WK2KtWShhUgaZRgoSVLrKGBqQNV5DH/9k=]==],
[==[/9j/4AAQSkZJRgABAQAAAQABAAD/2wBDABALDA4MChAODQ4SERATGCgaGBYWGDEjJR0oOjM9PDkzODdASFxOQERXRTc4UG1RV19iZ2hnPk1xeXBkeFxlZ2P/2wBDARESEhgVGC8aGi9jQjhCY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2P/wAARCAA8AFwDASIAAhEBAxEB/8QAGgAAAwEBAQEAAAAAAAAAAAAAAQIDBAUABv/EADMQAAIBAwIDBQYGAwEAAAAAAAECAwAEERIhMUFREyIyYXEFUoGRobEjJELB0fAGFGLx/8QAFAEBAAAAAAAAAAAAAAAAAAAAAP/EABQRAQAAAAAAAAAAAAAAAAAAAAD/2gAMAwEAAhEDEQA/APhBC5GcYFBS8Ryp9RyNUaUsetIck4JA9TQVF1l1Zl7ynbnVZZNF1JmJYTrDOg5Y30/Oowlo5leDvOm4bGy+dLh89tjI1Zy58R/eg+ktolsPYxeQj/auQZCvPGcD9z8q59skE11HGj5mILnVsNtwo6k1OD27cIoS6jjuUChV1jw7/wBFW/yL2fFbXVtPaMewuo1ljOdxnl8DQcuRTDcqJAVAIzkcRmuhAwaJkBB0HYjmORpLu1kWIC6dnYA6DnLDyPlmo2rNGiykd3dW9KDapwK92m9KTtscjkaSguHzTaqgDiiX3oOSveOFB9BxNXFuqjMrYPurTZS3XCbueLfxUXBPiO/TpQWaQdmYlZShx+nelDb5ABPDJ3qUalzhNgOJrTEyowESh395uAoEu1McYLAAuOGOVdG9mE0ns2xPC1hVHJ5MTqb5Z+lYY/x72OR31hWGrP8AeFTJZY5pmbMjOU8+poJ3N08l20qEoAcIF20ryApTL2jajhJPeGwPrUwjNwUn4Veb2fd29vHPLCyxSLqVjzGcZoLQysEYrgFd3jPTqP4rUjKwDLwNYLWUrc27KAWVhkMMgjPOr25IiI5BtqCzNvSlqUnelLUEBlRrbxHZR0qeDJIEX4mnmfL7cBsPShb7JI/PGKBmPCNPCPrRkJUdknH9Z/avQHBL+6Ca8kZMYwMu52HWgeFBFF2gPfIK4+WPv9KnOyreOjjVGsxJAOMjPWt7KWu0dwDHHInaHPwH2NUaa1R5DbqEdgMuyg9l1wftzPlQZp7u2OlVVlBbpso5fEUZZbi5tYoTKzxx91My9wc8Db6Us6o50rBIwH63l2P98qjpjj93PQZ/9+1AYrcREszAngSu4HkOpqmrA7x34n1pe1ZgoBJC7LngvoOVFYydzQKSSaGKfTRwKDEfFVYh+FMvPANTO0lXgH5gDkwIPyoJ2+6SDnpNUjYiSPTnIYYxSWQ/OBORODRgOLmPydfvQa79CrtEGUjbWy7gAZz9TSCNIIw0ijI3VDvp8z1NU1dpf6GGwJY/9EbjNZbhi0pyaBZJnlJycClGBQPChQVDmqpIBxrNRzQa8qedLlRzrNk0Mmg//9k=]==],
[==[/9j/4AAQSkZJRgABAQAAAQABAAD/2wBDABALDA4MChAODQ4SERATGCgaGBYWGDEjJR0oOjM9PDkzODdASFxOQERXRTc4UG1RV19iZ2hnPk1xeXBkeFxlZ2P/2wBDARESEhgVGC8aGi9jQjhCY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2P/wAARCAA8AFwDASIAAhEBAxEB/8QAGgAAAgMBAQAAAAAAAAAAAAAAAwQBAgUABv/EAC8QAAICAQMCBAILAQAAAAAAAAECAAMRBCExEkETUWGBIjIFFCMzQlJxkaGx0eH/xAAUAQEAAAAAAAAAAAAAAAAAAAAA/8QAFBEBAAAAAAAAAAAAAAAAAAAAAP/aAAwDAQACEQMRAD8A8yoB5EIqL+UftFLdR4eygE+sY01htr6mXBz+8A/QrDBAiXnG7X8OsnudhM+18AIu5PlAGUN9y1ryx/iaupsFdfSv6CB09S6Ss2WfeMP29ItfcWYsfYQKs4XmC8Y52AlGbqOTIgMq3UMiaWmsNlIJ5GxmZUMIPWamnTw6QDzyYFdTULaWHcbiZMd1WtBzXTv2Lf5EoDngqzZIhDdXUMFsn8o3MQYuRmyw48uJRWJPTUm59MmAxdeSepufwr5Qukq8NfrF3zHdQf7nafR9H2t+556f9ldRd1knsOIFb7yx6m9hFWYscmcSWOZwBPECJdF6j6SVqJ5j2m0ucFhgeXnAtpKM/G3A4gNZqjcTXWcVjk/m/wCQmt1AI8Co7fiI/qKVKHcg/KsCFUkfCDicVOeDGJEBVEa20Lyx/gTTqSvTpke5PJin0eAWsbvsJfVMeoL2gTdebNhsv9wFgJXaSJYQAIhPpGKqepgqjeRH9GgWrqPLb+0CjLTpU67Tk9h3MUu1ltwKr9mnkOT7yl1h1GoLefy+ghFrVe2T5mAvsBtL6UHDk9ztD4HkJ0CrHAzC6ZEspDsCSc94NhkYgAt1eRXYyrzgGAOqxtPb1qMg8jzj4NWrryh3HIPIiJAyRB5NbhkJUjuIDbVtWcMMjzkDePaZvH0yvYBkjfEFZQgbIBEAKKXcKOTHtSwp0jY226RO09aqMgbxT6VdupUzsFz7wFqNlL4yScCadOnVFBcBm7+kU0iD6yi9lXI/WG199lSqEOMnmAw1VbcoPaL3UdA6lOR39Irp9Xd4yqXLBjghpqMMggwM47RdtQc/Cox6wt33TfpCaHTVW0dTrk9RED//2Q==]==],
[==[/9j/4AAQSkZJRgABAQAAAQABAAD/2wBDABALDA4MChAODQ4SERATGCgaGBYWGDEjJR0oOjM9PDkzODdASFxOQERXRTc4UG1RV19iZ2hnPk1xeXBkeFxlZ2P/2wBDARESEhgVGC8aGi9jQjhCY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2NjY2P/wAARCAA8AFwDASIAAhEBAxEB/8QAGgAAAgMBAQAAAAAAAAAAAAAAAwQCBQYBAP/EADEQAAIBAwMCBAQEBwAAAAAAAAECAwAEERIhMQVBEyJRYXGBkaEGIzKxFCRCYsHR4f/EABYBAQEBAAAAAAAAAAAAAAAAAAABAv/EABcRAQEBAQAAAAAAAAAAAAAAAAARARL/2gAMAwEAAhEDEQA/AMWBRFFdC1MLWmXlFGUVFVoyLVRJBR4xXI4yaZigdmCquonsKof6dBqUvng4rUW38taDVuXOCB2rPWIa3UMQQSdsitDZFWtVLkA6sgsflWNbwTqHSor2FHQZkUbHOCR6VmOp9Kl6XEkmfMxwM1bn8SeHdmKOEGJTjJO9A631OG+t2VBrKnKb7+5rKqO06lNaSu2sOGIOj9tu1Wd51u5uGjePMfkAKgnnJrPFMyGSUk7ZIG2aXnvJnkOwAGwG+wpClljzTdtZSTOEA07ZyR2pm2s3inBkwFAz8asFn0JjHmIwPb/VarMVBtWV2U74OMjcURIAOatmjSMFOXY8AUza2MEU2uZ87AgD1+FOiE4OmTyKGYaFxkE9/anh06ONNayHWD5TT1qieINedsgk8UaS4iwkZUaAMYUcms9NZmK+28SVlQrqfOxFN9dnFu0VquFRAHYjktVtAttZRl0ZdcmMZ9aruuW8d7bNOxVJE2BDfqFKMfNOxOM4G5OO9LwXDRSrInY8GmLqLQwwRjFKKv5udvWtI0MFlFfozxJpcg5Xt8qp7vp8qzkaJPkKetuqixR5R5o5BgKOM+tISdbneRmVYwCdhg7VjK1sFeV1JXYEbc1BfFLaRsT96OsOoZ5B3yO9GEMSKXJJ9Mdq1WCzfxOdTKx96Ot0xK+IpBAxtU2njjTVqJ/tXmisRJAGTz5H0pQa2vMroIPxWmC7pOsgJVj/AEjnFIwTIANACyDds7A10XIb82JjuR5SN/lUVZTTByheRQxXIRtqWnnKwBZFyQu+G2NVV3eBfMGAfJ5GT9+9LR3juAjMQh/WaQrksjysRmlpsRAgk7/Wn0jCgyqCycD1qqusjfSQD3NaQN5S0QTtnNDAONv2qGqpFgNsmg0M0i2tmGchSi8Z59qqbfq05YNIwEeTnC0Xqg12CFiThv8AFUygFsVMVqSY5lEqaXXYkjY4NBTxYpdjxv8AGlLFzDBJpAO4GCM05IoSZVXgtj70R1zI0hcOA/BB5xXYbpoVKvIyr2Vef+VHRi5MYJxvv3+tcuYEMbSEtq08k+lUJXMhdySe9CWQ7DNHeJRjk5IG9Buo1jlZV4FVDT3zRRLEp1LjfFJSXAlJMu/pQ3JxQjUVNtHPHwqAIHIGfepHZVIobM2eTQf/2Q==]==],
}
local BG_COUNT = #BG_LIST
local bgIndex = math.clamp(math.floor(tonumber(_G.__RdmCfgStr("bgIdx", "1")) or 1), 1, #BG_LIST)
local bgImages = {}
local bgAssets = {}
local WW, WH = 320, 484
local WHITE = Color3.fromRGB(255, 255, 255)
local BLACK = Color3.fromRGB(0, 0, 0)
local BG = Color3.fromRGB(21, 21, 21)
local bgAsset = nil
local function b64decode(data)
for _, fn in ipairs({ crypt and crypt.base64decode, crypt and crypt.base64_decode, base64decode, base64_decode, base64 and base64.decode }) do
local ok, res = pcall(fn, data)
if ok and type(res) == "string" and #res > 0 then return res end
end
local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local map = {}
for i = 1, 64 do map[chars:byte(i)] = i - 1 end
data = data:gsub("[^%w%+/]", "")
local out, buf, n = {}, {}, 0
local len = #data
local full = len - len % 4
for i = 1, full, 4 do
local a, b, c, d = data:byte(i, i + 3)
local v = map[a] * 262144 + map[b] * 4096 + map[c] * 64 + map[d]
buf[n + 1] = math.floor(v / 65536)
buf[n + 2] = math.floor(v / 256) % 256
buf[n + 3] = v % 256
n = n + 3
if n >= 3000 then out[#out + 1] = string.char(table.unpack(buf, 1, n)) n = 0 end
end
local rem = len - full
if rem >= 2 then
local a, b, c = data:byte(full + 1, full + 3)
local v = map[a] * 262144 + map[b] * 4096 + (c and map[c] or 0) * 64
buf[n + 1] = math.floor(v / 65536) n = n + 1
if rem == 3 then buf[n + 1] = math.floor(v / 256) % 256 n = n + 1 end
end
if n > 0 then out[#out + 1] = string.char(table.unpack(buf, 1, n)) end
return table.concat(out)
end
local function writeCached(fname, b64)
if not (writefile and getcustomasset) then return nil end
if not (isfile and isfile(fname)) then writefile(fname, b64decode(b64)) end
return getcustomasset(fname)
end
local function getBgAsset(idx)
idx = idx or bgIndex
if bgAssets[idx] ~= nil then
return bgAssets[idx]
end
bgAssets[idx] = false
if BG_IMAGE ~= "" then
bgAssets[idx] = BG_IMAGE
return bgAssets[idx]
end
local ok, result = pcall(function()
return writeCached("traced_bg_v2_" .. idx .. ".jpg", BG_LIST[idx])
end)
if ok and result then
bgAssets[idx] = result
end
return bgAssets[idx]
end
local thumbAssets = {}
local function getThumbAsset(idx)
if thumbAssets[idx] == nil then
thumbAssets[idx] = false
local ok, res = pcall(writeCached, "traced_bgth_v2_" .. idx .. ".jpg", BG_THUMBS[idx])
if ok and res then thumbAssets[idx] = res end
end
return thumbAssets[idx]
end
local ICON_B64 = [==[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]==]
local iconAsset = nil
local function getIconAsset()
if iconAsset ~= nil then
return iconAsset
end
iconAsset = false
local ok, result = pcall(function()
return writeCached("traced_icon_v2.jpg", ICON_B64)
end)
if ok and result then
iconAsset = result
end
return iconAsset
end
local function mkBg(parent)
local bg = slicedfn42("Frame", { Name = "Bg", Size = UDim2.fromScale(1, 1), BackgroundColor3 = BG, BorderSizePixel = 0, Active = true, ClipsDescendants = true, ZIndex = 0, }, parent)
slicedfn43(bg, 18)
local asset = getBgAsset(bgIndex)
local img = slicedfn42("ImageLabel", { Name = "BgImage", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, Image = asset or "", ScaleType = Enum.ScaleType.Crop, ZIndex = 0, }, bg)
slicedfn43(img, 18)
local shade = slicedfn42("Frame", { Name = "BgShade", Size = UDim2.fromScale(1, 1), BackgroundColor3 = BLACK, BackgroundTransparency = 0.4, BorderSizePixel = 0, ZIndex = 0, }, bg)
slicedfn43(shade, 18)
bgImages[#bgImages + 1] = img
return bg
end
tbl18.restoredPos = {}
local function drag(handle, target)
local dragging = false
local startPos, startUi
local posKey = "pos" .. (tostring(target.Name):gsub("%W", ""))
if not tbl18.restoredPos[target] then
tbl18.restoredPos[target] = true
pcall(function()
local saved = _G.__RdmCfgStr(posKey, "")
local a, b, c, d = saved:match("^(%-?[%d%.]+),(%-?[%d%.]+),(%-?[%d%.]+),(%-?[%d%.]+)$")
if a then
local old = target.Position
target.Position = UDim2.new(tonumber(a), tonumber(b), tonumber(c), tonumber(d))
task.delay(0.4, function()
pcall(function()
local cam = workspace.CurrentCamera
local vp = cam and cam.ViewportSize or Vector2.new(800, 600)
local p, sz = target.AbsolutePosition, target.AbsoluteSize
if p.X > vp.X - 40 or p.Y > vp.Y - 40 or p.X + sz.X < 40 or p.Y + sz.Y < 40 then
target.Position = old
end end)
end)
end end)
end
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
pcall(function()
local p = target.Position
_G.__RdmCfgSet(posKey, string.format("%f,%f,%f,%f", p.X.Scale, p.X.Offset, p.Y.Scale, p.Y.Offset))
end)
end
end)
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
lbl.TextColor3 = WHITE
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
pill.BackgroundColor3 = on and Color3.fromRGB(46, 160, 90) or BLACK
pill.BackgroundTransparency = on and 0.1 or 0.4
pill.TextColor3 = WHITE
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
helper.Visible = _G.__RdmCfgBool("helperOn", false)
local hrow = slicedfn51(pageSet, 2, "Helper", _G.__RdmCfgBool("helperOn", false), function(on)
helper.Visible = on
_G.__RdmCfgSet("helperOn", on)
end)
skinCard(hrow, 292, 44, 14, 60, pageSet)
skinLabel(hrow:FindFirstChildWhichIsA("TextLabel"), "Helper")
addPill(hrow, hrow:FindFirstChildWhichIsA("Frame"))
local leaveWin = slicedfn42("Frame", { Name = "LeaveWin", AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(190, 74), Position = UDim2.fromScale(0.5, 0.3), BackgroundColor3 = BG, BorderSizePixel = 0, Visible = false, ClipsDescendants = true, Active = true, }, ScreenGui)
slicedfn43(leaveWin, 18)
slicedfn44(leaveWin, Color3.fromRGB(70, 70, 70), 1.5, 0.2)
if flag18 then
slicedfn42("UIScale", { Name = "WinScale", Scale = sliced91 }, leaveWin)
end
local bgLeave = mkBg(leaveWin)
local leaveBtn = slicedfn42("TextButton", { Name = "LeaveBtn", Size = UDim2.fromOffset(166, 50), Position = UDim2.fromOffset(12, 12), BackgroundColor3 = WHITE, BackgroundTransparency = 0.92, Text = "LEAVE GAME", Font = gothamBold, TextSize = 16, TextColor3 = WHITE, AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 3, }, leaveWin)
slicedfn43(leaveBtn, 12)
slicedfn44(leaveBtn, WHITE, 1, 0.92)
local leaveArmed = false
leaveBtn.MouseButton1Click:Connect(function()
if not leaveArmed then
leaveArmed = true
leaveBtn.Text = "TAP AGAIN"
task.delay(2, function()
leaveArmed = false
leaveBtn.Text = "LEAVE GAME"
end)
return
end
-- uyari cikarmadan dogrudan kapatir
pcall(function() game:Shutdown() end)
end)
drag(bgLeave, leaveWin)
leaveWin.Visible = _G.__RdmCfgBool("leaveOn", false)
local lrow = slicedfn51(pageSet, 5, "Leave", _G.__RdmCfgBool("leaveOn", false), function(on)
leaveWin.Visible = on
_G.__RdmCfgSet("leaveOn", on)
end)
skinCard(lrow, 292, 44, 14, 268, pageSet)
skinLabel(lrow:FindFirstChildWhichIsA("TextLabel"), "Leave")
addPill(lrow, lrow:FindFirstChildWhichIsA("Frame"))
do
local bgRow = slicedfn42("Frame", { Name = "BgPickRow", Size = UDim2.fromOffset(292, 62), Position = UDim2.fromOffset(14, 320), BackgroundColor3 = WHITE, BackgroundTransparency = 0.92, BorderSizePixel = 0, }, pageSet)
slicedfn43(bgRow, 12)
slicedfn44(bgRow, WHITE, 1, 0.92)
local bgLbl = slicedfn46("Background", 12, WHITE, gothamBold, Enum.TextXAlignment.Left, bgRow)
bgLbl.Size = UDim2.new(1, -24, 0, 18)
bgLbl.Position = UDim2.fromOffset(12, 4)
local thumbs = {}
local function refreshThumbs()
for i, t in ipairs(thumbs) do
local s = t:FindFirstChildOfClass("UIStroke")
if s then
s.Transparency = (i == bgIndex) and 0 or 1
end
end
end
local function setBackground(i)
bgIndex = math.clamp(i, 1, BG_COUNT)
_G.__RdmCfgSet("bgIdx", bgIndex)
local asset = getBgAsset(bgIndex)
for _, img in ipairs(bgImages) do
if img and img.Parent then
img.Image = asset or ""
end
end
refreshThumbs()
end
for i = 1, BG_COUNT do
local t = slicedfn42("ImageButton", { Name = "BgThumb" .. i, Size = UDim2.fromOffset(46, 30), Position = UDim2.fromOffset(15 + (i - 1) * 54, 26), BackgroundColor3 = BLACK, BorderSizePixel = 0, Image = getThumbAsset(i) or "", ScaleType = Enum.ScaleType.Crop, AutoButtonColor = false, ZIndex = 2, }, bgRow)
slicedfn43(t, 8)
slicedfn44(t, WHITE, 2, 1)
thumbs[i] = t
t.MouseButton1Click:Connect(function()
setBackground(i)
end)
end
refreshThumbs()
end
do
local resetBtn = slicedfn42("TextButton", { Name = "ResetUiBtn", Size = UDim2.fromOffset(292, 44), Position = UDim2.fromOffset(14, 394), BackgroundColor3 = WHITE, BackgroundTransparency = 0.92, Text = "RESET UI", Font = gothamBold, TextSize = 12, TextColor3 = WHITE, AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 2, }, pageSet)
slicedfn43(resetBtn, 12)
slicedfn44(resetBtn, WHITE, 1, 0.92)
local function savePos(target, pos)
pcall(function()
local key = "pos" .. (tostring(target.Name):gsub("%W", ""))
_G.__RdmCfgSet(key, string.format("%f,%f,%f,%f", pos.X.Scale, pos.X.Offset, pos.Y.Scale, pos.Y.Offset))
end)
end
resetBtn.MouseButton1Click:Connect(function()
pcall(function()
-- boyut degismez, sadece yerler sifirlanir
local us = Main:FindFirstChild("WinScale")
local sc = us and us.Scale or 1
local mainPos = UDim2.new(1, -math.floor(WW * sc) - 8, 0.5, -math.floor(WH * sc / 2))
Main.Position = mainPos
savePos(Main, mainPos)
local hp = UDim2.fromScale(0.5, 0.5)
helper.Position = hp
savePos(helper, hp)
local lp = UDim2.fromScale(0.5, 0.3)
leaveWin.Position = lp
savePos(leaveWin, lp)
end)
resetBtn.Text = "DONE"
task.delay(1, function()
resetBtn.Text = "RESET UI"
end)
end)
end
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
for _, f in ipairs({ Main, helper, leaveWin }) do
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
tbl18.setUiSize = setUiSize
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
_G.__RdmCfgSet("tabSettings", false)
end)
tSet.MouseButton1Click:Connect(function()
showTab(true)
_G.__RdmCfgSet("tabSettings", true)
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
showTab(_G.__RdmCfgBool("tabSettings", false))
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
-- Discord tag above head (click to copy)
task.spawn(function()
	local DISCORD_TEXT = "discord.gg/GwT82UtP"
	local Players = game:GetService("Players")
	local lp = Players.LocalPlayer
	local pg = lp:WaitForChild("PlayerGui")
	local clip = setclipboard or toclipboard or (syn and syn.write_clipboard) or (Clipboard and Clipboard.set)

	local old = pg:FindFirstChild("DiscordTag")
	if old then old:Destroy() end

	local bb = Instance.new("BillboardGui")
	bb.Name = "DiscordTag"
	bb.Size = UDim2.fromOffset(340, 56)
	bb.StudsOffset = Vector3.new(0, 1.9, 0)
	bb.AlwaysOnTop = true
	bb.Active = true
	bb.ResetOnSpawn = false
	bb.LightInfluence = 0
	bb.MaxDistance = math.huge

	local btn = Instance.new("TextButton")
	btn.Size = UDim2.fromScale(1, 1)
	btn.BackgroundTransparency = 1
	btn.AutoButtonColor = false
	btn.Text = DISCORD_TEXT
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 36
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.TextTransparency = 0
	btn.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	btn.TextStrokeTransparency = 1
	btn.TextScaled = false
	btn.RichText = false
	btn.Parent = bb

	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(0, 0, 0)
	stroke.Thickness = 2.5
	stroke.Transparency = 0.1
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
	stroke.LineJoinMode = Enum.LineJoinMode.Round
	stroke.Parent = btn

	-- black stripe sweeping over the text
	local grad = Instance.new("UIGradient")
	grad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
		ColorSequenceKeypoint.new(0.40, Color3.fromRGB(255, 255, 255)),
		ColorSequenceKeypoint.new(0.41, Color3.fromRGB(0, 0, 0)),
		ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 0, 0)),
		ColorSequenceKeypoint.new(0.51, Color3.fromRGB(255, 255, 255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
	})
	grad.Offset = Vector2.new(-0.6, 0)
	grad.Parent = btn
	game:GetService("TweenService"):Create(
		grad,
		TweenInfo.new(1.8, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false, 0.4),
		{ Offset = Vector2.new(0.6, 0) }
	):Play()

	local busy = false
	btn.MouseButton1Click:Connect(function()
		if clip then pcall(clip, DISCORD_TEXT) end
		if busy then return end
		busy = true
		btn.Text = "Copied!"
		task.wait(1)
		btn.Text = DISCORD_TEXT
		busy = false
	end)

	local function attach(char)
		local head = char:WaitForChild("Head", 10)
		if head then
			bb.Adornee = head
			bb.Parent = pg
		end
	end
	if lp.Character then task.spawn(attach, lp.Character) end
	lp.CharacterAdded:Connect(attach)
end)

-- ===== YUVARLAK ACMA/KAPAMA ICONU =====
do
local UIS = game:GetService("UserInputService")
local TOGGLE_B64 = [==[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]==]
local toggleAsset = ""
local function decodeB64(data)
for _, fn in ipairs({ crypt and crypt.base64decode, crypt and crypt.base64_decode, base64decode, base64_decode, base64 and base64.decode }) do
local ok, res = pcall(fn, data)
if ok and type(res) == "string" and #res > 0 then return res end
end
local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local map = {}
for i = 1, 64 do map[chars:byte(i)] = i - 1 end
data = data:gsub("[^%w%+/]", "")
local out, buf, n = {}, {}, 0
local len = #data
local full = len - len % 4
for i = 1, full, 4 do
local a, b, c, d = data:byte(i, i + 3)
local v = map[a] * 262144 + map[b] * 4096 + map[c] * 64 + map[d]
buf[n + 1] = math.floor(v / 65536)
buf[n + 2] = math.floor(v / 256) % 256
buf[n + 3] = v % 256
n = n + 3
if n >= 3000 then out[#out + 1] = string.char(table.unpack(buf, 1, n)) n = 0 end
end
local rem = len - full
if rem >= 2 then
local a, b, c = data:byte(full + 1, full + 3)
local v = map[a] * 262144 + map[b] * 4096 + (c and map[c] or 0) * 64
buf[n + 1] = math.floor(v / 65536) n = n + 1
if rem == 3 then buf[n + 1] = math.floor(v / 256) % 256 n = n + 1 end
end
if n > 0 then out[#out + 1] = string.char(table.unpack(buf, 1, n)) end
return table.concat(out)
end
local okT, errT = pcall(function()
local bytes = (isfile and isfile("traced_toggle_icon_v3.jpg")) and "" or decodeB64(TOGGLE_B64)
if not (isfile and isfile("traced_toggle_icon_v3.jpg")) then writefile("traced_toggle_icon_v3.jpg", bytes) end
toggleAsset = getcustomasset("traced_toggle_icon_v3.jpg")
end)
if not okT then
warn("[Traced] toggle icon yuklenemedi: " .. tostring(errT))
toggleAsset = ""
end
local ICON_SIZE = 60
local icon = Instance.new("TextButton")
icon.Name = "ToggleIcon"
icon.Size = UDim2.fromOffset(ICON_SIZE, ICON_SIZE)
icon.AnchorPoint = Vector2.new(0.5, 0.5)
-- Fotodaki yer: ekranin ortasi (X %50), ustten yaklasik %11.8 (Y). Script her acildiginda hep burada baslar.
local ICON_DEFAULT_POS = UDim2.fromScale(0.5, 0.118)
pcall(function()
local cam = workspace.CurrentCamera
local vp = cam and cam.ViewportSize
if vp and vp.Y > 0 then
local absY = ScreenGui.AbsolutePosition.Y
local absH = ScreenGui.AbsoluteSize.Y
if absH > 0 then
ICON_DEFAULT_POS = UDim2.fromScale(0.5, (vp.Y * 0.118 - absY) / absH)
end
end
end)
icon.Position = ICON_DEFAULT_POS
icon.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
icon.Text = toggleAsset == "" and "T" or ""
icon.Font = Enum.Font.GothamBlack
icon.TextSize = 26
icon.TextColor3 = tbl21 and tbl21.acc or Color3.fromRGB(255, 255, 255)
icon.AutoButtonColor = false
icon.BorderSizePixel = 0
icon.ClipsDescendants = true
icon.ZIndex = 100
icon.Parent = ScreenGui
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(1, 0)
corner.Parent = icon
if toggleAsset ~= "" then
local pic = Instance.new("ImageLabel")
pic.Name = "Pic"
pic.Size = UDim2.fromScale(1, 1)
pic.BackgroundTransparency = 1
pic.BorderSizePixel = 0
pic.Image = toggleAsset
pic.ScaleType = Enum.ScaleType.Crop
pic.ZIndex = 101
pic.Active = false
pic.Parent = icon
local picCorner = Instance.new("UICorner")
picCorner.CornerRadius = UDim.new(1, 0)
picCorner.Parent = pic
end
local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(255, 255, 255) -- beyaz cerceve
stroke.Thickness = 2 -- cerceve kalinligi (istersen 1 yap)
stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
stroke.Parent = icon

local hidden = {}
local shown = true
local function setShown(v)
shown = v
if v then
for inst in pairs(hidden) do
if inst.Parent then
inst.Visible = true
end
end
hidden = {}
Main.Visible = true
else
hidden = {}
for _, child in ipairs(ScreenGui:GetChildren()) do
if child ~= icon and child:IsA("GuiObject") and child.Visible then
hidden[child] = true
child.Visible = false
end
end
end
end

_G.__TracedIconAsset = toggleAsset
tbl18.resetToggleIcon = function()
-- RESET UI yuvarlak ikonun yerini degistirmez
end
-- baslangicta solda Yonetici altinda sabit durur, istersen surukleyip tasiyabilirsin; tikla = ac/kapat
local dragging, dragStart, startPos, moved = false, nil, nil, false
icon.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging = true
moved = false
dragStart = input.Position
startPos = icon.Position
input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then
dragging = false
if not moved then
setShown(not shown)
end
end
end)
end
end)
UIS.InputChanged:Connect(function(input)
if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
local delta = input.Position - dragStart
if math.abs(delta.X) + math.abs(delta.Y) > 6 then
moved = true
end
if moved then
icon.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end
end
end)
end
-- ======================================
