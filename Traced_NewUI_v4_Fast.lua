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
local function getConns(inst, name)
local cc = tbl18.cc
if not cc then
cc = {}
tbl18.cc = cc
end
local e = cc[inst]
if not e then
e = {}
cc[inst] = e
end
local ent = e[name]
if ent and os.clock() - ent.t < 30 then
return ent.list
end
local ok, list = pcall(getconnections_, inst[name])
if ok and type(list) == "table" then
e[name] = { t = os.clock(), list = list }
return list
end
end
local function slicedfn57(arg, ...)
if not getconnections_ then
return false
end
local ok, result
if type(arg) == "table" then
result = getConns(arg[1], arg[2])
ok = result ~= nil
else
ok, result = pcall(getconnections_, arg)
end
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
local sliced111 = tbl18.cbtn
if not (sliced111 and sliced111.Parent) then
sliced111 = slicedfn55()
tbl18.cbtn = sliced111
end
local flag23 = false
if sliced111 then
local flag24 = slicedfn57({ sliced111, "MouseButton1Click" })
flag24 = flag24 or false
flag23 = slicedfn57({ sliced111, "Activated" }) or flag24
end
if not flag23 then
tbl18.cc = nil
tbl18.cbtn = nil
end
if not flag23 then
flag23 = slicedfn57(sliced110.FocusLost, true) or flag23
end
return flag23, flag23 and "submitted" or "no submit control"
end
task.spawn(function()
for _ = 1, 20 do
local done = false
pcall(function()
local btn = slicedfn53() and slicedfn55()
if btn then
tbl18.cbtn = btn
getConns(btn, "MouseButton1Click")
getConns(btn, "Activated")
done = true
end
end)
if done then
break
end
task.wait(1)
end
end)
end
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
if arg then
tbl19 = {}
end
task.defer(function()
local on = flag20
slicedfn45(Frame2, 0.16, { BackgroundColor3 = on and tbl21.acc or tbl21.line })
slicedfn45(Frame3, 0.16, { Position = UDim2.new(0, on and 20 or 2, 0.5, -7) }, Enum.EasingStyle.Back)
slicedfn45(listen, 0.16, { TextColor3 = Color3.fromRGB(255, 255, 255) })
if arg then
if on then
slicedfn50(("listening... 0/%d"):format(slicedn33), "wait")
end
elseif not quiet then
slicedfn50(slicedfn59(), "idle")
end
end)
end
end end
do
slicedfn61 = function(arg)
tbl18.cool = os.clock() + 0.4
if autoRedeem then
slicedfn55(arg, "[FULL]")
else
slicedfn50("captured: " .. arg .. " (auto-redeem off)", "ok")
end
if autoType then
slicedfn57(arg)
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
if str9:find(prefixe, 1, true) and not str8:find("code", 1, true) then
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
[==[/9j/4AAQSkZJRgABAQAAAQABAAD/2wBDAAkGBwgHBgkIBwgKCgkLDRYPDQwMDRsUFRAWIB0iIiAdHx8kKDQsJCYxJx8fLT0tMTU3Ojo6Iys/RD84QzQ5Ojf/2wBDAQoKCg0MDRoPDxo3JR8lNzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzf/wAARCALHAZADASIAAhEBAxEB/8QAHAAAAQUBAQEAAAAAAAAAAAAAAgABAwQFBgcI/8QASxAAAQMCBAMEBwUGBAQEBgMAAQACAwQRBRIhMQZBURMiYXEUMkJSgZGhByOxwdEVJDNicuFDU/DxNGOCkggWJaImVHOTstI1NsL/xAAXAQEBAQEAAAAAAAAAAAAAAAAAAQID/8QAGBEBAQEBAQAAAAAAAAAAAAAAAAERAgP/2gAMAwEAAhEDEQA/APFkydMUDJJJFAySSSBJJJkDpJkggIImoQpAEDgXKsRNGrneozV3j0CjjaSQGi7nGwCmksXNp2G4B7xHM80CLi2CSZ3rPNgswm5WlXEZWxtGjVQDNUCjbcruOCabs3y1T9mMsFx9KzPIBZdy2VuHYO2LZ7hcoMjFZTV4iQNbuW7x04UGAYNhgNnCIzyDxdsqPB2GPxfHYWEXaXjMeg3Ko8f4m3EOIKuRh+6jPZR/0t0QcjKbuKOjbnqoW9Xj8UD+quYJGZMTgHR2Y/AXQblYwyYlTxj3gSm4gl/eZw3S2WMfDdW8Pb2+Mvkd6kLbk+SxK+btpg733Fx+J/RBHKbzOKz6o/elXt3ErPnN5XFAAVtndhJVQbq1KcsIHVAqGLt62CP3ni/kukpj2jZJ/wDPlLh5DQLCwprmunqGjWOMhv8AU7QLo2RiIMibtG0N+PNAM7rCypyFTzuuVUkcgBxUZKclCgYoSiKAlAiUkyQQEE6YJ0DpE6JkJN/JAL3WGY/BVBeeW/IbJ5nmR+RvxWhRU1gCQgsUcAa0aK+0WCCNuUI0Dp0ycICGyIIQiCDj0kkigZJOmQJMnSKBk10ikgSQ3SRNCAgpGi+vJMxt1agY0AySD7tnL3j0QE0inh7R38V47g91vVNRssC87nZQSSOqJy5xvc6q2CGssgrzjMSSqzt7BTzyDYKOCMveANyg1MBps84c4d1upV/FakzzdmzyUcbm0lLZvrELQ4VwqTFMSjGUnM4Aabm6DpsDYOGuEa7GJBlqJm9hT33zO3PyXldU8vebm9yvQvtTxaI1kOCUTwabDm5HEbOl9o/kvOXXc5BDJtZanDrcj56g7MZYHxKy5fXt0XQYXTONFBTxj7yofmPlyQaUN6PBJ53aSVbuzaeg5n5LmHSZ5x09b9Fv8VVDGzMooj93TMyf9XtH8lzcJzPe/wALBBYvlYSfNZzjckq7UOywkddFRQSQtzPCkqXd8AbBFTNytLjyQ08TqqqZGN3ut8EG1g8eWOGNzdATUyE9Bo0fNaLSezLjuVFAA2le9ot6Q+zfCNmg+ZRSmzA1BXlcqrypZXKA6lAimKdMUAkoTqncdECB04QomoHCdIJE2F0DONtAq1RLlGVu5UkjwxpcTqoaaJ00mY89kEtDT3NytqGLKBooqaHKNlbGgQPZMkkgdEAhRBAQRBMEQQcakUySBJ0yJAyYpyhKBikknAQOBdGxtykxpJ0VqGFz3iOMXcefIIFTw9o6wOVrRd7j7IQ1lQHkMjFo2izR/rmjq5mRs7CE3aDcu989VQvc3QTwuy680ck6rXSAJKAwMxuVpUEQY3tH89vJVaWEPN3eo3fx8FoRNfUSCNgvc8kE1NDJXVAY25F16bQGLg7hWbGn5RUPBgomnd0hGrvgszgrh0TTAPIjjY3PNKdo2DcrmvtE4nbjuJtiogWYbRt7Klj/AJRu4+JQcpWTvqJnPe4uc4kknmVDbK0k9FJGzMblQ1b9cg+KCOmiNRUNYPaOp6Bd5hfZ4fQ1GLzAdxvZ0zDzdsFzvC2GSVtSxrB3pTYeDRuVocWYhC6VlHSm9JSjK3+Y8z+SDnq+cvc4l13ONyShgbZg67lVye1luVbBDIy4oK9U+7w3ooWjM6yZxu4nqrFNHrmOwQFORHCGDcq3g8DyHys/iPIhi/qdufgFQkJmmAaLkmwC6jDqdtPJoRloork/8x2iCSpLPSRHF/ChaI2DwCgncnZoC47lQTO1QQvNygsiO6QCBrISjIUbtkEbkCIlCgJEEICJA6je6+p2CJx5KnO8uORqBtaiWw2C2KSDKBoqtBT2ANlrRNyhAbRZFdMUyB0kxThA4RhCjCAgEQTBEEHFBJMnCBIkwCc6IGKAp3FCNUBAI2tuUzG3KtRRm4awXedgEDwxOc9rI25nu2AU1TM2mjMELg5x/iPHM9B4JSTtpGOhhOaZ4tJIOXgFTyn1n7oIiCTcoSLKR7hyQAX3QMBdTxRl5DW+ZPQdULW30aNfwWjh9HLUuEMDSQT3j180ChidIWxQNJA0Hj4rq8Cwp/bxU0MZkqZXBoaBrc7BV2RQ4Y1tPA3tK19hoL5b/mt2txVvA+Fuijc1/ElWw31v6FGev85+iAuP8cjwHDzwxhcodUOAOI1DDu7lGD0HNeaxROldfkrNNSTVb3SzOcbklz3HUnqnraiKkbkZYusgrVUjYGWHrclQgjdUTtY3VzihkkdK8vdqSu14KwaOlpZMfxRpbTwi8becjuQHmUFuZg4bwZsYOXEKtlrDeKL8if1XC1k2d5A2WpxDik1bVyzzuBlldcgbNHIDwCwhqfEoJqZmZ1zspKuTQMHxUkYEUVz0VN5L3E9UCjbmdZWpiIoco3KVOwMbmKrzPMkhQafDNEavEA9xsyEZifHkt2qIhpAxujqiQyu8th+azsMZJA6CkYCHu+8fpvfQD6q9ibmmucxnqRAMb5AWQQOOVgVV5uVNKVBa5QIBFZO1qKyCIqFyneq70AHdMkUggIJE2CQQvdzOwQRzyZGHqU1DCXuzO3KhAM838oWzSQ5QNEE9PGABorFtEzQGhFdAKScpkCRBMEQQOBdEEwRBAQT3QhOEHFogmARgIENELincVGTdA25RtF0zW3VuGIkgNF3FAoo3EhrG5nnYBWXOEDOyhc0yv0fKToPAfqopJ2QMMcJJcdHv6+A8ENLRVVY/LDE55PIC6AqqOCleGQztqDlBL2Aht+guqb3lxXRQ8I4g8AytZHf33gH5K1HwkWfxqunb8UHIhrjsCVNHA95sAT4Bda3AsLpzeprmOtyap463CaLu0NM+eXkbXQZOFcO1FQA+YCGEaku0Ws+qgpAKPBm9pM7QvDb/AC6qGtqqqoaXYjUMpKf/ACx6zh0tus/9pSOaabBYHQxuFnzu9d48+Q8Ag1RiUPDQMkLmVWOPGhtmbSk8/wCZ/wCCyIKGSoe+uxOVznSOLnOebueULG0eGM7Sd3aTdN/91lV+K1FY46lrOgQXcSxZkYMFK0ADRYb3ue4ucSSUsumquYPhc+LVzKWmGp1c7k1vMlBqcF8OyY7iIzjLSQ96V50Fhrb9V0/HOJMb2OH04y0tMwOYwabjQnxO/gLLdj9CwDD5MOgja6KjaH1p/wAx27IfibF3yXl+O1slTUyPlfmlkcXvd1J3QZk0hkeXFSUseZ1+QUCvQ2ZF4oI6t+gaFFA25ugldmeSiD8o0QSzy2GUKfAKE4hitPT3DQ54u47AdSqBN91v4RSyQ4RWVdrF7BG0nq7l8roOy4jjpKfiCCnogzsqKmbd7fa0vf6hcq52Z7nHcm6t0z/3GoqXElzssYPUf6AVG+iAXm6ZoStcqRrUDtak4WCMBM8aIKsirvKsSqs86oARBCiCBONh4qtVPsAwblTvcNTyCqxNM89+V0FzD4bAEhbETcrdlWpYwANFetYIGSKRTIEkknQOiAQhGNkCRBCnCAkkySDkAk4ocyBx1QE4pNFykxhKtQRA87AbnogUMRO2nUnYKbK+Vwp6RjnucbEgesVYo6SWveI4Pu4W6vkdoB4kreo42xPZQ4FTy1FVILdpGy73eQ9keJQUabB6WgAfiJMk51EDN/j0Vt+KSMZkZJFRQjZrN/os/Fw2hc+GprctRs9lOcwaeYLuZ8tPErCM9MCbRPlPvSPt9Ag3ZsSo8/3lTUzHnl0URxKgO1PUP85P7LF9MI9SKJv/AE3/ABT/ALQnG2QeTAg2RiER1hw9nm9xKP0uvkaWsdHTM/5bQ36rDOIVR07UjyAC7HhPgWoxzDXYxjde+hwwEhjiMz5v6QdLeKDAe6jhdmqZzM/oDdQzYrNI0spI+zj681pYxTYLRSmPDWSSBv8AiTG5Pw2WS1klS6zG/wBkFNwc92aRxc7zT5bK5LAIRYm7lVdugiebaL07h6lZwhwjJjVTEH1s5DYIyPWld6jT4NHePwXAYDTMrceoqeT+G6Zuf+kan6Ben8SyNxLjjhjAmgtpqdgqZGHm993a/AAIMbiRr8Jwilw6VxfVSXqat53c89fiT8l51UvL5XE9V3XHc7p8crA692NDR9VwcrSHlAI3Csl/dsqqLMUCO5TJXukASbAXugnooO3mDXGzBq4+C7fFGQw8NCjjkaJoi2SQNF7vdpl/6QAE32dcLvxrEeyBcyGFplqJQPVNtAPEfj5KLiLDosKrnUUUz5Q+btCXb2A/UoAnaIMLpoRoXEvP4D8FnO3WljHdqGxDaNgas07oE1StF1GPBTxhAQagkFgpw1RTCyChMqrlZm3KquQJOdAmGpSdyCCGpfljtzKsYdFZuY81SkJlnA6LapI7Bo6ILcDLBS7JAWCRQMUycpggcJ7JJwECCIJtk4QJOmSQPdIlMkSg43Uo2R3KNkfVTsZYAnRvLx8kAxRfADdy0qCgNY3tJSYaRhsXc3HoOpUtDh4dlnrAWxbsiB1d+g8UGJ4pJUSto6Foc5xyN7MaDwb+qCWvxFkQbSUUYFtox+Z6oqDi/EsHwarw3DXxxyVb71FU1g7QttbIHdFmVMbKUOponZ5NqiYH1nc2tPQczzKoSEbBBDI5z3FzyS47km5KFOd0yBJJJINTBKZ+NY7Q0U0htLIyMuPJg3+i73j7iIyyNw6iPZUdM0Rxxs0AAXDcJTinx6ml5tzW88pViuc6epcSbklAGHUFRitYyCFpc5x5Ls67AI8HoxEAO1I7xWlwfDTcN0ElfXR/vDmjs2OFjqNCuU4j4oqMQnkMeUNBsXna/QdVRi18Lw8khZr2kLWZTYpUxdvLIYID7cxDAfLqq76ON/qYlRvd0JLfraygHhqnhquIKOnqZnQxSSZXPbv5fHb4r0DjXEKfCvtXw3EWd2jNPAAeQZlyH5LzWemqqORspYWhpu2RhzNuOYI0XpcceH/aNw4xrXNgx+gjIbGDYSA7/A/Q3QWeM+G5K+tbVUpDS8d519D438lx1dwvPDG4tkhmI3Y3Ur1jhV2Euc7hGPFH11ZTwB8T5WZHEe1Gb+03l4HwXK8W4PUYTUvkjBDL3I6eKDyiogdE43Bt48lAurrqemrGSzGURzNbowt0f18lg1FDJEA5zHRtdq0vFgfIoKS0aCnOZpI77vV/lHX9FDT0xkkDIwXv8tB5r0v7P8Hw6Kft8ReHzH1Adr9f0QdLwXV0mD8KztgiMVRO6xzHvFo2/P5rz+qkGI8UPe51wHBoael7krvMdpmUkb3sfmDtlwOGwCHGKpwf2jYw92e1r6f3QV8Qf2lVK/q4qkVZqDYm6qF2qCRu6tRC4VSM3IV6BtwEEzW6KrU6LQDbNWdVm10GbNqVXJ1U0xuq/NAYUUrrAnopDoFVqHHRg57oJMPjzyF5W9TM0WbQx5Yx1K2IRZqAihJRFCgRSASThAk43SCcboHSTpkCKZOmKBXTXSTEoMCOIl4blLnnZg/Na9JRspyZavK57Rch3qs8/wBFJE2moIHPDi1g0dM4au8GhYGJYlJVuyNHZwtPdYOfiepQT4riz6pzo4XOEfNx3d/ZT00L8Lo45j3a2sYTD1hiOhf5u1A8Lnmh4awuGqNRiGI3bhlC3POecjj6sbfFx+QuUqupmrKiWsqbdtMb2GgY3k0DkALBBSlIYA1uwVV+qtmMvNygfFYIKZ3TI5G2KBAkkkkFjD5OxrYX9HLoaRjX1YD9r81zEYzPAva62qeoLow7USN0d1BQdFxbimZrKZsznvLQHvJuWtA/RYNGxkFO3EKiHtbnJTQe8VSnL56kRNu57yGedyvU/s/quHMMxqqqMbmhAwunZFTNkAIzkXe4Dmb6IPKMRkr6ustWCXtnGzWOaRbwA5BDWYbPR6T5Q7oDsu7444so8f4h/aVNTMjhp25Y9NXHkSuErqx9TK573XJKCGGomp3Xikc3qBsfMK7RV5hqmVVLM6irGG7JItGk/l+CzCbpkHrvDnF+D4tilC/iyldSYrSva6HE6V2TPb3rcvp5L1vibDIMfwp1Vh+Sd4GYNB9cdPMj8l8n08+WzJbuj8Dq3xC7vgnjjEeHaqNrah0tI7ZriS0jp4fl5IK/EmEuw2qEsV3U8vejcRY+IPQjYhUYOwqsjKjtMoN8oeQPkvVuKm4bi9EcTgc39mVrgKg21o6g6B/g07O8bFeU4vhtVg2IPgqGEFp0I2I5EIOgbhorDnp6eOKJobaOFthoLXPUnfzTOinpyJGNcMvNaHAvEFLSStbWNDmE2IK7riefA6nhuoqaFrbh1vG6DzDiTiBxw+KJjiZiNB48lTwYvfh9VVTG75LNuef+rBZtdJFIwiMMfIX914N3NJ0DT9T8lvxwCm4fpxsXku+A0H4IMGrdY2VIu1UtW+7yqwNygtwG9lp0rb2WZTDULao26BBO5uVixa06lbVWcrFz9Y+5KCjITdRblFIdUzUAyOsq0QM0/hdFUP0tzKtYbFY5iNkGlTR6gdFfAsFBTMsLqydkAFAiKFA6cJk4QOEVkwToHSSAT2QChKMobIBKFO5CUHMVtbNWyZ5nXto1o2aOgCnwTCKrGsShoqNoMkhuXONmsaN3OPIAKPDcOqcSqRBSsBda7nONmsbzc48gOq6JlRHBRSYNgJJjl0ra61nT/wAjejPxQHjdTSSNhwfCHF2E0Dj97axqptnSHw5DwWd2BPefoFotpYqSMB9hYaNWVX1lyQ0oI5pGg2bsmaI3Qk6576dFRc8uNyp49I7lBVqPWUKlmNyokCSSSQO02N+isuqXyPMrpHdq499x1zePmqqvYbh8lZMGgWG5J6IL+Ax5JH4hN/Ch0aXbF50H+vBa83B8x4LfxbV4jHFHNOWRQEHNLra4+X0WaI5ccxGiwHCGAtfKGNts953cfAD81NxxjPplXBhNHI79l4Sz0ambycR60h8XG58rIOcklJAYD3Qo90ytYYKd2IUza0kUxlb2tvdvqgGnoaqpaXQU8kjRza0kIJqaaA2miew/zNIXqTJsJp8PLXQ09RXTnLHFIS2OBtzYRgaHS2vNZ1bw7VxzTRuIjcDYw5+0YPgg86VilnyHs3kiN3P3T1C1MSwR8b3COMslGpi5OHVp/JYdiDrog7LC8Wr6WkngglAeW5JI3DMyRtuYO4VmkxmPFMObQYs6NpjeI6eVzu+3T1T/AC9D8FzeHVdmxvdq6GzX6+swnT5H8QruJRPw+sgr6ZrTrmAc0OF0Fx2EVcc2Vg0vo4HSysYliZocPbhcdW3tZDnkdfRmmxWRRVxFWxuJ1lRDRvOZz6ZtyR0Cr1hpZ6hgoaeRrATZ8rrvl8T4eCCXDYXSPZlHqmw8ZHGy7TiYNpaeKnboIow23wWVwxRNlxujpGi4g+8l/q/srnGk3708BByFQ67iomnVDK+5Sj1KDToxchb1I0NYCsXD2XIW2XCOKyCtiEum6wKl9yVfrpt1kSvugiOpSeQ0JwLaqrUSXOUIBbeSW62qOKzWttvusuhizvaOupXQUket0FpjcrUnFEUDkAFMnKQQIIwEzQjAQIBPZEAiyoAskQjsmIQAUDtEZUbkAkoCiKAlBJDh09RTCB7RQ4ffN2Idd0h6vPtH6BSyVFLQxdnStG1syoV+LOlJ7+nRZM07nk66ILNbXF5OtysxxLjclOdUBQEwZnAK3IMrLKrEQHglXJRmZcIM6XdRqWUaqJAkkkkBwhpkaH+rfVde2pFHhUuFRQRMqpyHPqTID3HDQC3ndcaiDnN9UkeRQek4DBh/AeLYLxB6fTYpFNG5lRTQuBlhJBDiPLle3NQcRcGYZXVEmJcNY9QyUs7jIIKmTspIydcpBXn3aP8Afd80JJO+vmg2Kjhuugv95RyW/wAuqYfzWdLSVEOskTgOo1HzCgTh7m+qSPIoJoqueJoayRwaPZOo+SsR4nIHXfGxx6tJYfmFQc4u3TIOpocXlqHRxiTtrOBENSMxv/K7/RWRjkcorXSTUzYO0Nxk9V3iFntJBuND1C6LCquPFoXYdXH71w+7kPtH/wDb8UGHQyBlQwPPcd3XeR0XWUEfp+CTUz9Zac3b/rzC5CeJ8Ez4nizmGxXbcJGF9ZLDJM1j5o2GNnOTMBoPI6oOZbI+I9k5oe1pJa1+oaetlrRM9BgNfVHNUSfwmEfXyClfhzf/ADCYHDu5s3wVDGqr0rEH2PcZ3GDoAg7X7NqTu1NdJq8jcrC4tmzVsmvNdnwVH6Pw3JIRbMF55xDLnrJNeaDGcdSpINSoSdVYpRdwQbmHtygFTVc9gdVDC7s4lRqptTqggqZbkqodSne4uKF5DGknkgCeTI23NQxQGWOSVzg0NsPMnkFG5zpZBbUk2AWlNF2LYaRo73rP8yglw6OzS62p0C2oGZWqlSRWsANAtDYIE46KIlG4qMoGKcJAXRtagdgUjQk0IwEDgJ7JwE5CALJiEaEoInKJ6mduonIIigKMoCgwi3md0DlMW3QmMlBXKEhWDEeiExHoggViCe3ddsozGQhLSEE1RFcXbqqbm2VmKYt0dqE8sYeMzNUFNJE5padUKBJJJIEnTJwbILFNSPncGt3KuVuCVFJEJHt0Oqiw2r9Hla7oea3sZxX0yCNzCNALhByRFimVmti7OQOA7r2hzfIqu0XKBlJFI6KRkkbi17CHNI5EIXNsUKDf4pEdQ6ixSEAMrIbvA9mRujgup+zXhmq4gxnDquPu01BAZZpPEF2Vo8yuSY4T8IvafWpa1pH9L2m/1avSfsZxyPCKCsjksXTsjawE7kucPzQYeLNEPEFTJzZTZvouLJvLfqV1/Eb712Jyc2Rsi+K48HvjzQeu4O4RcH3Bt3V5Zi0mapeepXpNHLbg4WPsry+vded3mgqK/Qi7gqAWjRCwugvzSZWWusud9yVPUyb6qpuUCGguqU8ud1hsFNUvJIjZck9FUIN7c0F7CY2mp7aQHs4hmNuvJXKXNPUPnk1cSonM9Go46f8AxJO+/wAOi0aKHKxrbILlMyzbqR5TgZW2UbygElMkiaLoHAUjQkxqla1AmhGBZIBOEDgJ0gnQMQo3BSlAUED1E9TvCheLoISgKlKjcEEbcNd7RAUgoImjU/RY0uNVDr2cQCqj6+d5uXn5oOl9EgH+4QupIeQPwXMelTe+U7audu0hQdA+ihd7WXzCry4afZsfJZ8eK1TNC4OHRwVqHF2GwmY5h95h/JBXmopGbtKgAfEVux1IlH3bmTDpexQvjp5bh7Sx3igxiGyjkD0UD4iCtWfDSBmjN1SeySPuyNuEFMgpKyWB2yAxIIElIYim7N3RAIUsczgMpOijLHDcIUG7itO1/DmFVzd881O//pIc36OKyKZuaUA7blbDXdpwVIwnWHEWEeToyD/+IWXRRl3aObybb5oBqG2Krq3WgNkI6aKog1KA/wDoeKDxhP8A7iu4+zzD8MqJ6E1tRI2sifA+mp2kWlu52Yu8ABdcLRgjB6sDeWaJgHX1iu24ViZS4vieJezheHPawn3sgb+LkGbjMxkpqybf0ircQfAHRc1fvBb2M/d4bRxHfLmPmVz53QekYdMH8IkX2C88rNZXea6/AZ8/DlRHf1QuOqf4jvNBCN1owd2JZ7fWCvE5YwgildcoHuEUZcd+ScC7lUrJMz8o2agKknZE6Wd9nSBtox/MefwR4VT+k1YL/UYC95IvoFSWwwtpsMeYgW+kusLnXKP7oFDerrXSkd2+g6DktmmZbVUMNhywXI1cVqs7rbIBe6yjJRPNyo0BBSMCBg1U7QgJgUgCFqNA6ZJOECCNCAiQMgcjKFyCNyicFMRoo3BBAQo3BWCFGWoOR7IyO+5jkI8ro/QpgbPDWf1vAWxJHg8WlRX1E5HKLX67KhPNhQP7vSVDv/qSgfgEEAom86umH/WT+SMYex3q11J8XkfkgM1M42bSH/7pKFzoBo+nkYfB/wCoQTDC6h/8AxT/AP0pWn6bqrNDLC7LNG9jujm2UkbKZ8gvK+Mc8zb2+S6Ogoe2pPuMTdMObHAPZ8QdkHKtcWm7SQeoV6DE5GWbO0TM/m0I+K6CTheWojzR08ZPvwSW+bXafIrDrsCr6NxzwuIHhY/JBcpp4pv+HmyPP+HJp9VLK4g5KmG3jZc4QWusbghXaXFKiAZHESx+6/UILr6KGXWNwB6KtLRyx6jXyVyKrw+p0cXU0h6atVkUNS8Xp5Y528srhf5FBhHMHAHTqSFoYfSUtZNM19YKZkcRe18ouXkcgOqnkw2r9uB//apKPA6iWQF8ZjjvcvfoAPigCHBJpqNs7WuDXXyuLLB3kVhVMRikLSF6fjHEDG4TTYdC8Nw6jbcB1rvf1HNeY1kvbTueOZKC/TO/+G65nI1UJ/8Aa9Hh1O5mHCYgD0ibI3rZou78lWicf2NJE0El9SywHOzXfquhraX0V7KIbYdTiN/jM/vP+Wg+CDmK03ld5qqp6k3eVCNTog3cCY1z6JkgHZMkfVSeTBp+H1XWUMUlPwRUySXE2LVscI6lv8R//wDkLnqKnLaV7Wjv1Dm0kdvdbrIfyXZ45F6PUYNhGwoaP0mZvSWbXXxDQ0IOS4kI7UNGzRaywCNVtY47PUOWM8IOh4ZmvT1UN9HMK5+s7sjvArT4cky1ZZfRzSFnYg0ekOaTYZrXQQR6uCtSOsAFWiHeClebuAQM52SNz+iznEkknmrdc+waweZUcrovRYWM9cXc8258h8kEUMZllYwbucAFsYjkfXNp4f4cVmN/P63UPDzB6Y6VzA9sMbnm+w0UmGgzVhe7XW5QbNPGGgNt6oUrjYJ4gLEoJCgjcUzUxOqJqCVgUwUbdlIEEg1ToRsnQEkN0gnQOE6YJIEUJTkoUDFAQjKFABahLVLZNZBlfs7C6Ynt5RceyDf6n9EHpGDR6NpnSeNisV0wvfc+KjM5ug6GKtwoXDacsB3urUstDXxNY0xsI2IAsfMLlO26pCUXvqD1CDZrOH5A0yU4Ejd/uz+X6LLaKqhlEsZdGRpmb+B/upqXE56Y3imd5O2Wo3FaSvGWvjyybCZm/wDf4oLeEcTOeGwzERybA+y79Cq+Lz4pRyuqoKqWSneblr+8GHpY8lTr8GLYzNA5r4vfZt8Ry8xojw3Fn0tqXEml0JFg4i9h+YQQnFqWqFsRowXf5kX6H9VE6joqgE0c5zco3DX/AF81oz8ONrJGyYVKwtkPdaT3fgf1XTcO/Z8+lxOCLiONkEEuvayi7APNXB53PSyQ3zA6bnkgZJLEbxuI/pK7vi6hocNb+0MIbNLhpqHQdjUu71wPWYb3y+a5c0MFc101A43Gro/ab42G48R8lBBFjGIQizah4Hinkxuuk9aW56kKtUMqIQBIXZT6rgbg+RVcoJZqmac3leXFQpJwg6rgymhc92IVrQaPDA+slB2e4ACNnxdb6qxM2VuCel1NzUVkjp5CeZcUsWiOC8J4Tg7u7U4m/wBOqwdC1l8sbT9XfFa/GEbIsMpRHbJ2QtbyQedTnvlSUEZkqWANzWN7deg+dlFLq4rY4fZ2IkrC3M9mkTbes/l9fwQdpwhhTa7HqeCQ/u1C09q7l70rvkCPinmrX4pVYhjUvdNZMXsHus2aPkAtSKndgPA9QGH9+xSX0GJw3IOszh+CzMQY2lo2QMFg1oACDk8S70hWZILLSq9XFUJQgkwl5ZXRkdUZgbVYv2DnANc52p2GihodKyO3VSshkqsTkjh0kcSB8SgpM9f4Ixq9C0WeR0Tk5WuceQQU6h2eVx+AQOBabFPG0ySNaN3OAU+IM7OskYB6psg0cMvDgdbNzle2IHw3KnwSOwe9RysdBw/RNLMvavfLfqNgreENtTHxKDRAswKu/cq04WYFVkQRqRu6iUjEEzSpQoWqZuyAwnCYGyV0Bp7qO6V0B3SzBR3T3QHdNfVDfROgSZJJAyeyZONEHA31SSslZAySdMgdIEjZMkgv0GJz0jh2bu7zaditVnomIs+6MUUh1dC/1XeI6HyXNomPLCC02I2KDaZHNQVF6apNLJ/lzHuu8nbH42XR1fG3EsuFsoKxjZoG27PK4H+65ilxZr4+wr4xNH1I1CtNZMwZ8Iqy9n+TMAbfPRXQq7GamajlgOHlvaNyl7gTYeHRYUMskErZInuZI03a5psQVsnHa+jPZyUlK0jfNAGk/KyF2NUtSbV+FwOHvxEtcFBfwyePHc8MrGQ1uW5e1t45v629fEKrj3C9dhMjG1NO6F8jc8bSczZG9WO5+W6uYUyiY7tMLqxGZXtjd2ws6EE+t4gLsKuogi4HrKGfFY8ScK8+hSFtjpoXDpf8kHkZFlucL0ML5p8Tr25sPw5ollaf8V9+5H/1H6ArMqI3VGIPZTsLnSS2Y1u5JOw+K3MYnho20mAUz2uhppO1rJWnSae3e191o7o+J5oKXFGJVGI4u6epfmlaxrSehtcj5krocdqHHhjDRKfvHR316LjSX1lZc6vmk28SV0fGdS1s8VFGRkpo2s06gaoOYsXyZWi5JsF3/CGDyVVdBBCzN6OWtaPemdt8t/guQwSAvqDNlvkNmDq47L2nhelj4X4ZrccnZeWkiPZh276h4t9LgfEoKuNdlWcSOp6c5qDA4RSQnk6U6yO876LmccmBe4BdFFSnCsBijndepkBkncdy92p+q4vE58z3aoMmo1KpSq3LqdEMFFNVytZEwkk8ggjw6M9qZT6sbSStLhCmkq8TlmjF3Ma5zb+X90seiZg9G2iaQamQAvA5eCsYLmwqiZKb9q94DQ3c23Pz0+CDmSC2V4O4Juo5zaF3iVPKb1EhduXEn5qvVH7q3ighpJBFUxSO2a8E/NS4nO2oxCeaP1HvuPJVE6DarGzsw6gbMTYxF0dz7JK0cJ1pPiosae2TDcJytd93S5CTsTe+nzT4LJmicznug1nC7FUkVtneYqsosUECNiGyJqCZqlaVE0owbIJCUxchLkBcgPMnzKHMkHIJsye6iDk90EoKe6jDk+ZAd0kN9Er3QEkhBT3QcLZOGlSNYTsrEdOSgq9mUuzWiKaw1TGEBBnmNCWK86MKJzAgqEJrKdzEBagiRxyPjdmY4tPUFMQmsg0ocWkydnUsZKzo5oKd7cMn1b2kB/lOZvyOqy06DQbBSxnOK12mxayx/FNNWjIWQZrnQyOOpHh0WeujwDADNhlVj+JNLMKo+7roamU+rG38zyCCpRSjCqX0wf8AGzNIp/8AlN2L/M7D4nossE2ceeyKqqJKqofNMQXuNzbYeA8FNh9UykkfI+nZMTG5rQ/ZriLZvGyCfAWtbXCpk9SnHaeZ5KtWzvqqp73Euc911MXilohGPXk1d+SPB6UzSOnIuGnK3xcUHX8C4P2tVHIY+0bTOBDbaPlJsB87L03jOBranhvhiN2ZjHGrq7e2WbE+biT8FU4BwpuH1FBTybwB1XMf5stmj5lZHEWOil48bWzOJhkpjC13IEOuR8lQ3GFSWvc0HQLz2qlzyG67PiCeOvaZIXB1wuFq2OikNwUGphGG+nStBNgutrqjDOE8PL2Bstc4d0e6eq4KlxaSkH3ZsVlYpXy1khfK8uJ6qC5QNqMexsOc68s0rWNc7k5xsD8NT8F2eJy0eGYvT0VTQdpR0pax0ZeQZANzfx1K4jhiu9Dr2OaLyNlZLGPecw3y/EXC9l42psGxCOj4gjidPQVMRP3Rs5rrc/EHcIPHMZZHHitQYWlkLpC5gJvZpNws+pF4r9DdbeI0zZ4u1aCC02N+ix3tIaWu1uN0FFIbpEWNkgg7Orw2aXhOirGua8MYHEN3a093X4gLCoKg084vtdXMF4jfSUH7Pnja+Fzi0uO4Y7cfmqeI0ppZ3sNiWHQjUEcig6SKQWDm+q5KoZcXCzsEqO2jdC862u1aYu+MjmEFE7p2pPFnJNQSNRhAE97IHJQEpFyAlA90gUF010EuZOHKIFOCgnDk4KgBRAoJgU4UYKIFBJdK6G6YlBiRUzWi7kZe1nqhRSTElQukJQTulURkKizJiUBuKjcUi5A5yBnICE5KElAJQkJyUggFzCECnkkc9rWHZu2ikoqM1EgzuDIxq555BBqcHcNVPEuKspYyY6dpBnntpG38yeQXS/azjdGZaPhjBGCPDMJblytN88h3J6kfiSq1FxO3h/A5YcNDRJO3LGebTzcfHxXDuc+R5c8lznG5J5lAI6q1G2FzWSZXAMuXknRxvoAoI4y92UaAblFNICAxnqN28UCle6eW/XYLsuGKaP8AaGG008RijEzWuzixeTYk+W1vBcxgFLT12MUtLV1TaWCV+V07hcM8fmtauklw3FJ6etxCGpk7ru3hk7QNcBoLjoLA22Qe3UYcwV04N5HtDW5d9zouAxnD6upkk7SldIwm5DmlVcG41mfOxlVXU8LCbPnDSXW6lvNaL+IZ6nGW0UNf21M6QMFZ2mRmvPKOXmg5ySgqab+E6eL+V4zN/VVqntAz97juP8xmoHn0XquPYOeHYo6rFmuqcMfYOraZ7iYidi9pvp4i6rVnCUFbTsqsMqoZo5G5o3X0cPAjRB49WUuVueM5mHmFkzCxXbY3g1Ths8jXwlj2jM+IDuvb7zfzHyXK10QPeZ6pQZ4JBBBsV23B3GDqCmmw6vaZ6Gc3kiOpa732+PUc1xBFikCg9RoZ6KCeSamDK2hkaWvDbZ4wdDodiOV1l8T4XQTTzT8OUdQ2hgiaZHPOY9C49NVxEdVNG8PbI4OGzgbH5roOHeIa6Gd0LJrOlYWG50kB9k9VRz1TGWSHTRQrcxWjAmeGDues23unUfp8FjyROjPeGnVQALrbYfSsLikt3ofunnrzafxCxWOLHhzdwbhbOGvvUvgbYRVrO6OQeNR9fxQR4ZMYKpp5XXTgjtDbZwuuRkBjlvsQdQuiopxLTMde5boUBVAs4qNqsTjMA4c1XAQSJiU10igEoU5KAlAikmSQOkCkkgIFOCgCIIJWlGCowUQQHdMU10JKDmy9MXKPMmzIJMyYvUZKElBIXIS5DdEGOOwQCXJKUQ6XcbKSGHtCREwvtuRsPigrAE8kTYnOIDQSegC1KWipix0tXVMiYNmN3co5cUjhBZh1OyMbdo4XcgBmHljBJUlsTOTpPyG5VWSbVzWucYj8MwUUsz5HZ5HukcebigAc93UoHlkdK+7ulgOg6K7hs76Zs5ZHEXSxmPtJG37MHct8baXULIGsaHym19hzPkFFNM53cAytHsoHllGXs4tGcz1UNtLlO0XFzsr8GD19TGyVkBEbtieQ6oM/ZK6t1dA6meWGRrnD2dQT8FX7J3MgeZQAFJFPLC8Oikc1w5gp3Q62Y4OURaWmxFig7HC/tCxmmw2bDKio7ajnYWPZIMwsfDl8LLf+zfH6nBcVp8OrX3wXEZMsMoOZkUp2IPK/MLy9aOEYo6ge+KRva0k2k0J2I6jo4bgoPpTijh9mK0To7dnVQnNDIN2OH5LwPHaIUtW5uQMa8kOZyjkHrNHhzHgV9EcIVzMb4Yw+tjm7cuiyOkO7nM0BPjbfxXl/2rYS2nrpp4mjLNGJtOTm7/8AtJ+SDyOojLHJU0D6iZsUe56qzWtBAcEsJH37uRIsEE8eGRPe6OOR872+t2MTngfEKOXDpoX54CXFhvaxDm/A6roofSaOlgoYWPhL2h79wZHHW5HTYBa78Clp6eOrxWshp2O1aZZLE+SDMw3GmTUEsclNTzve1wySaOiLtyOo525FRYjgD6TBGYnJPGM8gZ2RIJNxunxDBo5R6RSmQj/Pp3CRp8wNbfVY9XHWRua+qmfLDGQGl1wLnkAVRlVbAyYgCwOtuilpXOfC5jT95Ee1j+G4Q1urw7qENC2Z9XE2maXzOeAxo9o9FBqYi0VDGVsQ7kwufB3MJsKquyl7N57rtCrcLBRSGnq2ObR1erSR/CkH4HkVm4hSyUVUWO3GoI2I6oOkaQO6djsopG5XKnhtaJ2CN5742KvnvCztCEESYlORY2QEoEUKdMgZKydJAydJIIHSCdMgMIgVGiB0QHdASkSgcUHMXTXTgFSshJ1OyCIAnZSNhJ3UoDYxfQeJUMlSToz5lBKWRxi7vqonVVtGNA8So2RyTO0uepKsejRwi8rteiCq573nvElSCWcR5A9wZa1r2TvmA0jbYdVF3nndA1/inAc86BSNYxou67j4LUojhrbelOld1a1tggzGQajOdegW7heDiWT789m1ovlB1+PRaVFS4TP/AMAR2ttQXWcB4IMemdS4M00s2S7+zcdQ5x8CgycSqKSgc+Gh+8nOjpTrl+PVYsbS+Royl5J2G5UtNSSVMmUWZ1c82AWnHU0mGMtRjtagixncNB/SEFmmw+noMtViRZm3bANQzp5lRYhj88wMdOOxZ4esf0WZI+aqkLnOc5x5lWqbD3O1I+aCjaSQk667+KIQFbDaaFmjntuj7CEjulBhuhshOmjxcfULWqKbKLhUJY/BBSc2x0Nx1QroMUpMMZgGD1NHPmq5RKyrhO7HNd3T8QVz6D3L/wAOuKl9PimEyOJEckdRECdr911votr7VKdtoMw5ub8CHD81wf8A4fJCONZ4x6slE+/wc0ru/teqmskjaTbK0vP/ALj+SDwSXWmb5JqFrg4lnrcvNO//AIcXVjC22liPV4/FB6HWcSw43DhDpKWBsNDTWnqnOAOh0HwHJRV1TTUeEtx3FIxNX11zSRSi4p4Bo0AHYkak+KpycNYbFiHpGJCQU4Od8bHWD/Ncxxpj78bxRz2gRwRgMijGzWjYIAkxmmnnLn04gcT/ABIDkP0U0mEyVsfpNLUPq2DmXElq5lXMOxKrw2cTUczo3cwNj5hBPU0jxGWlpDm6hUYJpKedk0TiySNwc1w3BBuCuup+IcOxZojxWAU052niHdJ8Qs3iDAJKWP02mIlpnaucw3A8fJBpYjxRFxRWkYlDFSmeMdo5gs0ygWz+F+fiqLTFKDhlc4dpFpDUA3HkVzaJkjmuvvfcdUF6eGegqS14yuB+BHValFXtmADzZ4VSlq46uIwVYPZt0ZKTd0fn1ChrKSWikGbVrtWyN2cg6C4ePFRubbdZNLiDmkNk+a1op2SjdBGdE11O+PmNlC4WQNdOEIRgIFZOnATkIBKZOSgugK6e6C6V0BEoSU10JKDGa1rfVFyhkmazT1ndOQUEk7naN7rfBRtaXGw3QO97pHd438FPBT370hsETGMgGaTV3IKGWdz9Nh0CCxLUtYMsIAHVVbvkPMkqWClfNqdG9VowUwbZsTST1QUoaFzgDIbBW46WMerHm81qRULWDPUOATyV1JTaNaCfFBQFM4jSID4KGaEAEPZZaAxkX0iNv6UpK6nnHfit8EGKxz6aVr2OIINwRoQtCXH6mSnbC6OI5dndmCfqlIynee5G8/RRCKJp7xA8G6lBSe+aUka6nZWIMPcQHzENHiphNHELRMAPU6lRvne86knzQWWvhgH3bcx6lRSVb3aF2nQaKvqd0QagcykqSOUgqIp4m3KC8XZmaqvJFdhKsRxl1gFJWs7GnAO5QYTtH/FVirEp9Yqug9Z/8OtGZOJcQqyO7BSgX8XO/si+1vGG1NfUtY4G3cH4fqr32Vubw7wBiWLyHLLWyFsZ/laLfiSvM+IK99ZXOL3E65j5/wCyChIbhrQtTBKcz4nRQNBOaVtx8Vlxi7rnkuq4AhEuNuqnj7qkjLyfHkg1ftHxARSGmiNrCxXmTjmcSV0PFlaazEJXk3u4rnUCSSSQJaWFYzWYY4iGQuid60L9Wu+CzUkGzU0tNiYM+FM7OXeSkcdfNnUeCyHNcxxa4EEGxBGyTXFrg5pII1BC0BUxV4DK05ZgLNnA1P8AV180FCN5jcHNOoWth2Ix5TS1TM9M/wBnfsz1Hh4LNqqaSmkySDfUOBuHDwKhBINxuEGziOGSUg7aL72mds8clWgqHM1aSW/gtPh/GGMHotYQY3CwDtiOh6HofgmxzBH0hNXQZpaQ65w3RvmglpK4PGpurbmNe3M3Vc1FJYlzNCNwtjD6zMMpQTEZSnapJWXGYbKJpsUEqFxRIHIBcVGSicVGUBXTXQ3SQFdCSmTXQc+xhebD5qYSNiFmanmVGXd22w6dUoo3zPs0IGJdI62pJV2mow2zpdTyap6embDYAZnlakFK2Nna1Bt4IIYKV0li7usClnrIKNuWEAv5KvWYg6VxhphoNzyCpksi7zjmeeZQSyS1FRrI/I3oN1DmhZo0Znc1FLOT6xsPdCrumJFgAEFszuHut+qH0h3N/wAgqZc47pkFszl25J+KbOTzULG81KAgIXKe4G6jdIALBAC5xQWGuudAjJsgYMoRMaXlAmguKu00BcRYI6OidIRouhpKKOnZnmIFkEFDh4YztJdgsPG6kSTFrNgtPGsZaWmCm22uFzFVJlFz67kFaZ13WHJHQ0stbWQ0tO3NLNII2DqSbBQXXbfZxSspH1fEVS0FlC3JTg+1M4afK/1QdFx/WxYNhdHgFI8GKiiDHAe0/wD3uV5hmL3lzjck3K0OIq+SsrnmV+Z2Ylxvu47rNDrBBK6TI2w3K7PCHfsfhp5Ok9Vq7rl5Lk8EpDXV7Q4fds1cVrY9XZ3dm091osAgwa+TtJST1VNSSuu5AgZJJJAkkkkCSSSQX6SrDmej1Qzwnbq09QoaumdTPGuZjtWuGxCrhadBKyoiNNUeodjzaeqCgWXbmZr1C6bhLiF1KH4dXOD6KcFr2uF8t+Y6Fc7LHJR1DopBq06+I6ppWhhbLEe6T8ig1Mfw5uG1gFNN2kTxmjJbY26EKlHJltIzY7hddwrw47jKlqoac5ayCmMkTifaafV+Oy46IFsr4iCPA8ig6ChnEseU7pPBa5ZuGylj8p5LVnAPe6hAzShcULXWTOcgFxQkpOKAlA90roUkBXTFK6YoMamp3zu8Oq1aeANGSJvmVJBAXkMiFmq/eKhjubF6BoYo6NnaS6u5BZ1TVSVryGnLGNyFHNM+skJcSIr/APco5ZQ0ZI9LfRAnvbE3JHa6qyS763J5oXvvo3XxUkNOTq5BEGOfqU5ZYaq0/KwWVV7rnRABt0RMZzKNkdzconuawIFo0KF8t9kD3lx8EzWlxsEDtBc5W42Bg8UoYsoFhcq/T0jnWLkFeKF0h2WtR0AHefoN9U3awUrNwXBZ9TiksoLWGw8EG5JiFPRssyznLGrcWnqjYOIas+7nnvG5VykpXSu206oIo2WaZH30+qoVWftCZBYnl0WrWysYWww3e+/da0ak9VVxHCq6kignq48vpDS9guCcoNrkcvigzgF6JORhnDGH4ewa9iaqa3Nztr/MfJcGzsXejsjY4SZrSEm4drpbpou4x8546sC33UELB5EX/JBwkzi6VxPVDq4ho3KUmjytXhih9NxC5F2xjMUGjRM/ZtAeUjxcrErJi95JWrjE95HNGwWDK65KCI7pkkkCSSSQJJOlZAyScpkCUsDyyQEKJE3dBtYtG2ow6Krb67Dkf4jksiKSwLHeqVoOn/8ASpIidyFl80HbfZXj0uA4928ercpa9p5tP97LAxyUftit7KMBpqnSXA1AJva/TVDw64iv0O7fzCHFWv8AT6sMzHYusOVkAsPZ1Vgt24dACsJ4+/Z/SPwW1F/wzUEIOqRQ31KV0DOKEp3JigZOmukgdMSkhJQacksVFFZts1vkshznVby+Qnswf+5M5zqp5e8nswf+5RzTewzS30QKaaxys0t9FTe/McrU0j7jIxWKaC1id0BU1PzI1U8rxGLBSPc2FmvrLOkeZHaIE9xe5EyMAXKdjLC53QyyZAgeSUMGiqOcXm5ScS46p2MLzYIEyMvNgr9PTHQAaqWjpOoVySRlO2wtmQPFDHA0OkOvRQVWIG2WPQKpUVLnu3UFr6ndATnPkN3HRJrLnTQJ2MJV2ipHTyBrQbcygehpHTPs0acypq+tjpmGGmsTsXdSnr6tlPGaemOgFnvHtHoFiPf3sz9+Q6ILEMxhIkjJbKfWkOpv4dFaoK9kM+aVvaBx7+c3uFlZi43KTTYoNeto6WhxqnkeHuopHNkaGGxy32uuikcKkVkQ7xfRQyDwsbfmsqRja3hammP8Wkq2x+bH8vmFewyQHiCnhdtPh747eIzEfgg4yoGWZwPVdV9njmGrrYnHvOpzl+C5rEW5auQeJWtwVJ2eMg30MT7+VkFfF3WnePFZLjcq/isueoefFZ6Bk6swUbpGCSRwijJsCRcu8hzWpBhLi0GOhkkvs6eQMHy3QYQBOyMROO4XQPosThYXQ0dIAOUdnH6lVG4m5snZ19LEW3s4tZlcEFCGnzGy7vhH7OKjG8NkxapLmUbXFsbW+tK4bnwAXM1EDKWpaWHNE8BzD1BX0j9ltVSVPAWHtjewiNro5B0cHG9/ndB4FivDlPSzmIwlg2uCbrnMXwyXDZmtkuY5G5o329YL2L7RY6aPELRZbk8lwvHtXSSYThVIxv71G6R73X2YQLD5goOHTt3SsjAyi5QSSv8Auwy/iq6dxubpBBt8LQB9S+R3qNFifr+SrYnPI3E6xtNI8MeezdbTM3TQ/ELWw9jaHDgZBY5TK8fl+AUfDdPRVcdY6vkLZLdo1u2YjX4nwQZ0o/ew3oAFsDSmaPBY8RM1Y541uVsS91gHQIKvtFEhG6JAJQlO5CSgSSa6a6AiUDimJTEoIppbDIzS30VKR9+61KR9zlb/ALqWCK3edugemgtZzt1pMa2JnaO+CCmiucx2Cr1tRndlbsNkEVRKZH2TMYGi5TRt5lO5yBpXhrd1Uc7MblPK/M7wQgXKB2tLjotSgpb95w0CioKbO4EjRaUsghZYIBnnEQyt3WZLIXncp5ZC9xN7oLWQNZG1pKEC5U8bSbNG5QSU0DppAxvxV6tqG0UJpoHASEfePHLwUjiMNowRb0iQd3+UdVgTSE3JJPnzKAZZe9f5DoogCTc80wu46qRrbICa1G6Mht0oRmka0cyt/G8M9AoqcuHekZmQBgt5MLnhvo6pg+eZS00oZxhhOXYGMH/qv+RUWCNIo3u11fceYFh9XBRYG/0njOkcNWioAb5N0H4IMzHWdnic7ejyPqpsCk9HFTUbER5G+ZT8VtycQVzPdmd+KoxSZKdzRzdcoAqHl7yepU2HU/bSgmMyG4ayP33HYKq7U3XScEYlSYVjuHVdfF2lPDUF0jfMaFBtmjhwBrQ9gnxORvec4CzPBvQBVov2jiEpFPWtMlr9nEwA28LjVb3GVRh2LY7WVWFvAhlaMmYEW01t8brNpK2R9bTxU1PBE2ndmBhGpdltqdyT0QZNTWYrhz87phUxD1mSMB0Q4tDBieECvo2kZTZzCbmN3MX6HktvEIaGhPaYpUsiOWwiAzPPmFz3C9TEa6rw4PtT1YIizDZ4N2/ogqQE1mFMYDeSnJFv5TqFd4c4oxXhuST0KQmKXSWF98rvHwPisuds+EVznMFmkkWI0PVp8lpUeK4NJY10EzHc8gBCCTFuJ6vEZjMYMsh952YLBlZVVc5kmzPe7cldPNjHDcbPuaapld4gBYtbjfaEijpmwN6k3KCm+nbA0GQ2PIKq92Y9AiPazuLjmeTuUixrfWdc9G/qgjWjg1EKiYyzaU8Orz1PIIMOw2avk7gyQg96QjQfqVrT11JRGOGnjc+mhOt9O1fzBP8ArkgDG5XNjZStuZ6gh8jfdHst/NHJVR0uEuhhs7N3WnmOp8L6pYHQuxWrnr657o4QS57x06DxssyYMlqTHBfsmGwv0QWsJh1zu81bnfckJ4WiGC2xUDjdyB2pybIQbIXOQJxQFyZxQoCukhT8kDJk6SCjBF7Tldp4jI8WCiaMzgAtGNopoC8+tyQR1sohi7Nm/NZbQXv1RTyGR5S9RtuaB3HkNlDM/SyMmwuqzzdyAVPTx53ABQt1K1sMhuc52CC7CxsEQ621WfUyl7irNZJYZb77rOPecgQ6pbpynY25QFG22q1cPiZEx1TOO4wX81Sp4jLK1jRdWcZnEYbSR+rELutzcgoV9W+omc951dy6DkFQJL3bIpCb+J3U9JBfvO2QPFTktuQhc3WwVsTDNkA05JUNFJiVWKSnZeZ50dfRoQQwNaJIcubN2lj0tyXU8d1LX1FPA3aKFrfosOvw2TC8UFLKbujeNeqmnz4niwDjpfU9AEBueaHB77OIuPMnT6/gn+zuETcVUhcLta65PmQFQ4hqhJKIY9GNOa34fTX4rR4OcaOGoxAbsljY0+Iuf0QUOMf/AOx1zhs6VxHzWMDotTHXmoqXz7kuJKykDgEnRTwU88h+6aTdV1JHHLM4Mja97js1oJKDUijEAHp+IBjB/hxPL3Hw00HzUzuI5KWJ0OER+jNIIMzrGQjwPs/BQM4bxUtDn0j4wff7p+SCXAqyNuZzRZBmySPleXyPc953c43JSikdFI2RhLXNIII5FHNTyQkh4UKDs2YhhmO04FZKymrLAP7Rt45D101B8QqFRgdPE712PB2MNS0g/wDcFzikp3sbKwzNL4w4Zmg2uOiDSko6WMfwpXnp27dfkCVYpsHq5gHQUkEQOzppL/itaTGuHBSRR0VI+meCTI7s7uPQXusepxaN87TSiawPtO3+CC7JwvWSRl8+IUgHutdf6AI4uHqGli9Iq5zLC0957nCNl+g5nyCZuI1uUSmKKnj5PqNb+TVnVuKdrJmDpKqp2bPNs3+huwVGpV1UOQMkkFHSdmSxgbZ8gGwAHqA9SsrDqCXG64CGJsUDeQ2Y1a+DcGYliUYxHEyaeicC7t53Wz2Gtr6n8FBiuNQwwfs7BmBsOzpG7vUCxzEYoqduFYafumnvvHtFVMPpgxud/wDuoaGkJ78nmVcmlDW5W6IBqJLmwUTSgzXN0roDc9RlyElMEDpwknCBk6eySAU4CeydAdBCC7M7YKLEp8zsrdgrryKem09YhYsjs70CYNblC43cjccrbKJu90ClNmqupZTcqNBJC27gt6nb2VOBzOpWPRMzStHitmoORhtyFkGbVSXeVCxKY3chB7wCAjupoxZpKh3KnA1DUGnhuWnp5apwHcHd8+SxZ5DJIS83O7j1K2MTIp6CCAe1d7/IbLCJ7l+bigUTDI/wWgG90NbsFDSx2bfmVca0NagpuGWULX4YnipJqiplc4WytHZmzt9bLJmP3oVnAZo2VEwkgEz5GFrMx0aevmg2uJ2PkmoKySVrzPAHHTUWJGviqNCGw0j5X+vUXAPSMC7j8tPirmNh01dTUUf+DE2EeZ1P4rKr6ljoq10R+6iayli8QTdx+OX6oMWoldPO+V+73ErtKWiNPwNRSNaTJWVMjwANTazR+C4e+q9qwM0NJDwm2ucwRUuHuqrO9qTUtHzdf4IOFxnh1+FNY2snHpJbeSNouGE+z4nqsaLChUvAja+593b6rta7D67iXEZpaSJ8jQ4m4CpvjdhN45G5ZBvdBc4Y+zmnniOIY5OabD4/We9wBf4Ac1JjnEmF4PH6Lw1RMooBoJcoM83jc7BS4ZBVYjTGorpnMo49QHus0DquDr6g19WKajhY+ZzyDMwkmXXS1/VAHRBHXYnNWS5quR1r6sYbuPmSmjxKWnjLaWkbEDu4guJ8yV0+AYCIIjKyCmmsbPqql5bE09GW1d57LVlNOO44UVR4QiRv1IKo83nq5pj3yB5Cyrr0GpZgYaTV0z4vEyRuH5H6LJqJ+F4j93HJIfCPT8VByinp6KpqTaCCR/iG6LZfjFFAf3LCowTs6T9FWrsTrpXZJ52wt/y4dLfJAAwuOn1xGqbF/wAuPvv/ALIjWw07L4dTCMbdtKbuKCiw6pq3F0ERa3/Nl5K+KfDKB2eqkNXPvbkgoQUtZik2aNskp5yv9ULbpWYXgVpaosq6sbMA7jT+az6nFampHZ07exi5Nboq0dE+R2aUk+aDWx7i/GeIqeGiqKgikhv2cbWgAX8ln0tG2MBzwp2MigGm6ilqL6BBNJMGiw0VRzsxQklx1SugcFMTqmGvJG1iBgLog1G1iKyCOyeyMhNZAKSeycBAwCIBOAiAQRYlNdxA2Giz2b3KkqXZnlRk5WoBkdcoRshJunGyCN/rJgncNUhug0MJZeYeCuVjrM8yoMHb33HwUtd6oQZrj3igYbvCeTmgj9YIJ2eurdK3PUNb1KqxestDCm5qpp6aoA4gkvVPaDowBgWYW3e1qtYm7PVOPvPKip25pyeiC/AwAKR+gKZtgLIJDogpSnvOPQLY4ZpY/SzUG5ip487yR7XRY7Wl78oFyXALuJYKXDMEGHMkb6b2wEzAO8RkzEnwuQPmgxHzubFX4i499jS1v9bzb/XksTKf2E2wuXVZGngwW/FbFVE53Ck8o2FU2/joVb+zutpaGojrayFssWH1kU72uF+667CfgS0oOMIsTfdeoYliU2HMw2SCOF5GGwNAljDwAWg6A81z/wBrOH02Hcd4iyjAEExbO0DYZ2gn6o48RbiWGURBvLTwNgkaTqMugPlayDY4c43mwGOVsLGukeLatuqfbxVk78TxucQ0+bMQR3nnoBzWFU19NSXy5JJeQbsPMrErKyetlzzvLjyHJvkEG9xTxXPjRbR0jDTYbHpHA06v8XdT4K/wzQUWH5pMVa8ksJlYzdwtpGDyufWPTQKjhGHQ4ZCMQxJzWSWvGx2uTxI69ByVSrxP06dsJeaakc7vPtdxHX+yDUxriaSpm7OFodbuxwxCzGDkAAufq6yvMxjqXywnmwAtsPJb7sZosPaKfhihu8CzqyZvecfDos52GV+KVLqirkdJK83c5Biuc3Q6udfUu5qRjJ53N7GI3Atdgst9uF4fRn7+UPkHsMGYqU1WUZaSlYwe8/vFBmU+BTvGerkELPE3KttOG0OlPCaiUe07UIZWukN6mZzj7p/RROkhj9Vo+KA5Zq2suHPyM91ugUTaWJmr3AlRSVhOxUDpnO5lBfMsMY7oHxUclXfQKl3iUYYgMyOcnATAdEbWElAyJrCVK2NStYAgibGpWsRgBELIBygBCQpSgIQRkJrI3BMUA2TgJJICATobproMs6vQynVENyVE/dAN0Y2QKQIAIQc1LZRHdBr4Nu/+lHX7N8kGCG73j+Uo8QGg8kGVKgYe8EcyiGhQW4vWPktLCv4hPgs2Lf4LTwn1neSDOqbGZu98x8kqIXe4+KapFqtFQ6Bx8UFtzkDz3SmLkLzognwF0ceLUskrQY2VEZcDsRm1W/XYkzFeJKquEbY2zyuIaOQOi5ihP32/tBdE+KjpqOl7OS9aR2kreQaT3UEVC01GBYnSOAuwCW39JsfxWRw0bPxSF57r8PmBHi0Zh9Whb9IzsuIJoRpHUwusLb5mrAweNxr6+KPd8LoW+b3Nb+aC59oVQ6qx2BzzeRtDTNcfHsx+q5uUGORzQ4G2l27FaXFVUKviGulYbsEpjZ/S3uj6BZYBcQACSeSBAEmw36LoqKhgweFtXiLM9U4Xhp7atPU+P4JRU0PD9O2qrAH4i8XhhO0XifFY76iorKh73uLpJNCfDoPBAVZXz11QZJTmPstGzVbwzBqmukJyEtAu5ztGtHiVp4ZgsFHTtq8UJDXepC31pPLw8VZrKyWVoieOziGrKaLbzPU+JQDFFR0DbQtNVKNC46Rt8uqjnnlmB7aQNj90d1vy5qtJMR4npyb+qpyz2NybnqUFp0sbB3B+QVaWsOwdYdBoqkk5cdSoSSUEz6hx0BURcSmAJ2UjY0ABpKlbHZE1tkdkDBqMNQ3RZkBgAIwQFDmThyCcPTh6r5kQN0FgPuVI1QMUzSgkGyEhECkQgjKAhSkISEEabVHZNZAGqdFZINQZQOhULipvZKgO6BKRqjCkZugK2igeNVZUUrdEF/A3WqAOoIVmvF2A9Fm4bJ2dSw+K2K5l2vHQ3QYE25UQU04sSoEFqA3stXCT94R4LGgdY/FauFutUBBXxBuWsHmhpNI3easYyCJmnxVanNmu80Bk6pHUFBm1RZtEA0jssx+H4rUNPNUy1FbG0mNruzHwsP0WRT/xzboV6fwpX0fDeAwV9dTCop66WeJ0Ztcat1+iDLr6Y0nEmGxu9dlOxzr/ANJK5bCJRBUV1YdozmGm5FyPrlXRYhin7Ux3EcXIytbG4sHQEZWj6rlJC6HAydb1Etj5DX9EGS4lzruNydyuiwqnjwahGL1jQah4/dIiOfvH8vmqmAYa2qkdVVI/dodXXNs53t5cyocWrpMVrQW37Nvdjb0HVBWlknxCqMkjnPlebkldThmGw4VAyaoiE9ZIAYqc/Qu8PBNgtBFhlK2tqI+0mebU8VvXd1PgEdVPJHJIwPz1sms03KIdAgGrnkNQ50sonqz67z6kQ6BZ8klr2cSDu4jvO/QeCUkjWtysuIwb67uPUrPnmzHTZAc0+lmqo5xJ3T6lKyAQEQaia1SWAQM1tkWyElASgPMlmQXSugkzJsyG6W6AwUQKjBRBAd0bToorogUE7XKQPVYOTh6C2HqQPVMPRiRBavdNZQiREJAgMtullTZx1S7QIHypWsgMgCjdKgzeRUDt1YeLOIVd+6BhupmKEbqZm6CWyB4uFI0aJnBBWjJa8WXSuImgjkHtssfNc3IMrrrewaTt6KSH2ozmagx6tmV5CpHdbOJw2OYDdY7hYlAUbrOBWnROyztKyQbK9Tv1YUGpjcd4WyBZsR9ddDUQipwu41IC52PQkeCASdUYOiicdUYOiBQG1SPG4Xota2mbwhw/FVxl0T2yvsDazibArzmI2qGHxXeY/Jl4Z4cGlm0b3nzLkGBWPEGD1LmggzSZGjwH+4RU9FT4hQQ08khYI5Cbgjpbn5K9RU1HV4vhlDiUhjooQaiqcDsxoL3DzOgWVi1E+hne+OZsdFMDLExj7ksOuXrpe10Cx2viio2YfQNDYyLXZ7Tf7lBgGHRuvU1JtDH3nkc/ALNpI5KyqB9t5sAOQXYGOCmYIXf8PSAOmt7cnJqCGrqXRFtQ5o9Kmblp4xtEzr5/7rJkcGNMYN9byO94/opqmZ8jnVEhvPN8mN8P9bLMqJbDK3kgComzaBQNbm1KTRc3KkvogEiyEC6c6owLIENAhcU7igJQIlMkSmQJOmToHTobp0DpwUySArpZkKSCQOT3UaV0EoKcOUN090EwciD1XDkWZBP2ibtFBmTFyCcyKNz1HmTXQTVcRZIVSkGq6LE6Ulpc0LBkaQbFBAFKzdBbVG1BZYLhJzbckVPqQFZngIF7IM6Zl23U+D1XotYx5PdvZ3kmc2+iquGR6Do8SphZzW6i2Zp8FzNQ3K4iy6vD5PTsLuDeWn0I6tWFilPkeSBodQgy1Yp38uiro43ZXAoO1wFwqaV0R10XO1sJp617DpZ23mtLhiq7Ora0nQ6aqzxjRGKpbO0aSDQ+KDmZNHJ2HRKXXUc0DSgNh+/Z5hdrjJMuHYBT7/ujRbzJuuJYfvWnxC7SscDPhLeUVGCfldBz2LSulqq+aO+VoEXzP6BZ9VJHM5jIXPebAve4W1tsPALWpH04wSvlqmZ88t235u2H5lY9BCZZGtA1ebIOi4dgFNTPrnsu8WZC227zt+qsYg5oeyjLyY4e/O7338/0Vw5aNl9MlC3Qe9Kf0/JYsziImtcbvkPaSHn4BBXqJiS55td3Tks5xzuKlqpMzrBVyeQQGNTYJ3Hkk0WbdMNSgdoRFIbJigEoSiKYoBSSSQJJJJAkV0KV0BJXTXSugK6a6G6V0BXSQp7oHunuhumJQHdK6C6V0BXSLkN0JOiAi5NmKFJB1lHUx1UXZvIDraXWXidA6JxIGizYpnxm7XA+S2qPGI5WCGsGZu1+YQYL225Jhe636rCmzNMtE8Ss3sNwsiaB8biHNIIQKB1nhb8rBJRteByXOg5StvDaoPpnxOPkgzpG2cq9VEQAVeqR31aqqEuwmOpANrlpKCjw9X+g4hG9+sZ7sjerStbH8P7J7426xkZ4ne80rmT3Xrt8JLsa4edG3vVVCC4Dm6PmEHAzMLHEKNamK0+V+do0Oqy0F7D5zHKx45Fd/iELcW4abMzWWILzWN2Vy7/gPEmuL6Gc9yQW1QcZIy2ZvTUKuDZdDxThzsOxORmUht7jyK594sUBMPfb5rrcQfaRzr/wqBvzsuRi0kb5hdPizg2nrnf8mOP6BBzdTI8QQU7XHLlzlv8AMf8AQW1w3A1k76l4uynYXfEbfVYLXGSoDum3wXWYPTH9nwxbGqmAP9I1KCSuv2dLSvOr7zznz1/BY1VKTmed3HRaOIT9tNWVHJ7+yZ5f7ALErH8kFZzrkkpoxmdqgceSlhGl0Eh6JmhLmnCAgmKcJHdABGqYhEUKBkydMUDJk6SBkkkkDpJkkCJTXSsUrHogQKe6H4JIHvqldMkgSSVkrIEklYowEAAXRBqkZGTyU7IOuiC5+zsNqtaSvjD+TX90/VV58HrYNXRZ2e+03WMrdJiVXSH7mZwHuk3HyQWIJqimdeJ7rg7XsQtKPF6aqaI6+AZvfbo4KCLGaapIFdThj+Usf5hWp6OnqmB7Mj2nZ8fL4BBFU4WJIzNQvE0fMD1h8FQpy+KcA3GtlKW1eFyiSJxczcOBV1roMWZnjDWVI1Ivo5Aq6lkhkDXtIuLi67eDB/8A4AfPI3UyXbdbdfwt+1sFwKvDQ18lO0S6cxoqPHOO0lHhUODUJBbE2ziOZQeTVLMryLc1r8IYo7CsXhmOsZOWRvVp3WVOc7iQhi7rwQg7TjbAm0la9sAvT1De2p3eB5Lz2ZhY8g9V7Nhjf/M3ApY0h1dhneZ1LOi8wx+jDJBPGO5Jr5HmEGItHCKx1JUskaSC0rORNdlcCEHqfElPHjeBQ4jBYyNbZy82nYWkjou34DxRsscmHTkFkg7t+qwuJ8NdQVkjQO7uPJBhRfxG+YXR1xL6eYO9upiYfoudiH3zP6h+K26+XJQvmAvkq2kjrYIMZgzVUhA3eQPmu0i/d4Yzt6PSX8i7/dcbQAyTtsNXPXXYm7LT1tt80cQ8gEGRISIomHk3OfMrIqHZpCtWt7r5ANmgNHwCxpD3igDcqwwWaqzd1ZHqoEjaUCcFBImSBToBIQkKSyayCNJGQhsgAhKyOyWVAFkrI7JZUAWSsjypww9EEZCVlLkPRP2Z6IIbJrKwIndEuxJQVrJ8qs9gU4gKCrlRBitiADcogxjUFVsRcdlOyEDVykzjYBLK47kAIGBa0aBP3neATXazxKjkmtuUFebDpGH1SPCyrNElPK1+UXab2cLj4rtY8ViqBaZrHA+80FDPhtFVtOVvZnq3UIMRlNBi8ZdQNZFVNF3U5GjhzLSs7NUYfPbK+B43B1BV+rw2qwqdlTTPsWOzMkYdiuoqK7BcY4WbU1VKGV4m7OUtJytPgOQO4+KDDosRhrAGStaJehOjk0uETFxqsLae0YbmFvrHxHXyWbFhgfiIp/SBGx17PIvbot3CJqylq2RmUNq2EGKRrtyOR8fFB6fjfFUVF9m+Bmne01FTCRZp9W2jvrovLJWGvDpc5c47rQ499IdJT4nHH2dJU3dJANmSnR5A5EkXPj5rBgmfTvDmOu12oPUIBlo3M5FRiAg7LpKN0FYwbB/MFTOwlrvVGqDV+yvEPQMcjjlP3M/3bweYKD7QeHf2ditXQtZ93JeamP4hBg2HyU9Wx7QQQ4EFei/aLhxxDh6ixWIXqKYC/iEHzVKwseWnqgW7xXRMp68Twi0FQ3tGeF9x8CsNBdwirfSVccjDYg3Xf4+2PF8Ijqo7F+W+n1C8zBsbhdpwtX9tRvpXm5GoCDlsuSoaDuHD8Vp13ewecj/5kfmoscpvRq7M31HOzBSTHNglYOkzXfX+6Crgbb11OP5/zC6fExenfrq6sI+gXOcP/wD8hT398fiujxIfcNJ/+ddf6IMWvPemI98rGedStetGkh/mKyDuUDN3VgahVhurDTogdOEySAwjUYRhA6SScIGslZFZFZBHlSyqXLdEGoIRGjEalsAExeBsgERdUYY0IS4lKxO5QF3RyTZh0TWaNymzMHJAQeOgS7RAHt6JdqOiAsx6JXcUBlQmbqQglLXHcpiGjc3Vd046qJ9QeSC4ZA0d0KF9R1KpvmPVRmQlBYfOetlA6U8lHqVIyFzuSC2yVzea1sNrHBwBKxyFaoT94PNB1MrGzwOvrmGqwcGYz9sPw2S3ZVQLBf2XjVp+enxW8D2VGXnouVimLa99a1xa6E3jtuX8rfj8EHccR4dQ4lgMOJ4RGY6uhjjM8ZNy5nX4H6FZFRVUpmixAQdo7uuhdnIDbDVpA8eS1eCJe1xcUlSSYqimfDL5ZN/muUnqp8FxCZjI2S07nEPhlF2kjT4HxCDrsaxamxNlLQvDQyppxnNrZZrb/EfUBcRD+61D8PrO6Gus13T+yGuxKSula6mh7MhwcA03NxtZa+LUX7WwyHEYGETtbaRgHTf9fJUUy2eilBNxzBGxXQ4PjbJXNjqbB3Jy5PD8XfTDsKtnbQbWO7fJa7KKnr4+2wyUF25jJ7wUHo+HFgc11gR1XfUs0dbgslJJYhzSLFeK8M406kqRSV9wCbXdyXqdDnZC2SJ2aNw0IQeQ8XYaW0VVFlOajlLh/QTb8VwbLB4zC4vqF7XxHStdiTi9oyVDHRPv4/3XlD8HlLMRLbGShN5G88t7E/A2+aAMfwqTCMRdTv1Y5rZIn8nscLgoMEqzSVzHXsCbFdxxXRx4xwphdZTscZ6ajYcwHrttZw+BF15yCQQQg63iGETUXbM1LDf4FZ8AMtDWxi5uzMPkCr2Fzem0QiefWaWO+Kr4GAyuEc7cwGj29QNCEGdghy10J/mH4rqMTFoJejKwn5hcvDK39oukYwMb2lw0bDXZdZibe0p6y38ko+SDArm6zAe+VjHRxC3KvvSSdHAO+YWJL3XlAGymjOiiduiYUExSTA3CSAhujCjBRAoJE4QByIFBIE4QApwUBgp7oQQkXgIHOqVmjfVRukUTpEFgyAbKJ0yhLiQmc+FjNSS/6BARlJQl7lJh9NNiMxihfDE0etJNIGNaPElQV8Ypqh0UdVFUBv8AiRXynyuED53Js56qtmd1TZj1QWS89UBlHVQpAIDMh5Ibkog1vMo2lg5IIwxx5KVlOTul21tgAlnkfsCR8gglDI499ULpuTNPAalS0eH1NY8NhY59/d9UeZW3DgtLh7Q/EJc7v8qK+nmUHPsfmCu4drO0eKyWOLTotGglAmY7xQdRjbjDhwA5i657Bqcyv7V4Ja09xtvaPNdDxAO0wqN7ebVl4NVx4fFT1LmlwYLtaBe7kHquE4XhfCHDkuK4q9rsSnj+6jOpZfkvO6DDjxHDipawiRkfpDdP5raKvV1tdjc8lTWTjsI23DZHanwaN3eQXpPCFJPQYNX45izGxVGIMZBTQ5Q3JE3o3kEHikTpMNr2ucy/ZvBLSSMwB2uNR5r2jhTGuBanBqzMyankqCC+DJmdTabttyvrdcVxtgIlJraVvrakBcH95BJcFzXNOhGhCDu+IOF6atLqjCJGElxDS09ybxHQ+C4q1XhlUfXhmjPkQrFNi8rHt7fM4XuXMdldfr0K6aGswviCJtNiLgJz6k7RlLT4j/QQQ4fiNLj7G01Zlp68fw5uTz0816H9n2OSQ1DsGxXR40YXc15FjeBVeDyhz2l8DjeOZmx+PJdFw5jH7Wjjo6mQMxODWlnOnaAeyfFWD1vjHBSaYyxN21BC8b4onlwrG31cTQWVtMWSNOzg4WP1F17vwfi0fEmBOgqRargGSVh3v1Xkf2l4WYontLe9TyEj+kqCn9nuJCoppcNnOYxNLowebTuPr9VyWNUTcMxyemcLxMku3xYdR9FBhFfJhmIQ1cV7xnUX3HMK3xJicWLVwqWMyuALD4gHQ/JAeFONDibqZ3quNgfwKv1IFLjedos2UB4Hnv8AW6znNNRQ09VH/FjHZuP8zdR8xp8FoYm8T0NLWM9h2U+R1/FBjzN7Gvlbawzk/VddCe2p4ra9tSlv/U3/AGXLYoLVMco2kaCtzBai9FG469hJc+R3QUZNY4nEa5Sw/ArIq25ZCt7EYDT1FRD7r87fI/6Cyq6O4zdUFA6t8QmaU4Nj+KRFkEjXI91ACpGOQHdOh8kroDBRByjunugkDk+ZRXSzIJS5AXoLpi6yAibqNzg3zQvksoHOJQG+UnQKPUqxR0c1W8tiboNXPcbNYOpPJaTIKajaHNDZX/58zbMH9DN3eZ+SChT4fUTx9oGhkX+bKQ1vzO/wV2lwykkkyOqZZ3dIGAD/ALnW/BDNWszF5D55SLdpO7QeTRsqprZhcNlc0HkzuoL0+GQh2WnpahwG5fM0fko/2VfcRR/11Tf0Wc6UuN3XcfE3TBx5NCDTbgub1aiAnwmaVKzh953mi/8AvNWRnd0SEsg2c4eRQdDDwz6RljiqKVryfWdODdbdd9mdZheEsxTEqyFlM+wb2P3jneVlw7aqVpBzE26rap+LsTjovQZaiaSkvfsS8lvwvsgmiwrDm+v6QW33cWtv8gp3x4LSNDjHnI2zuzKlRY/DFVRyVdN28DTcxe94XVHE8Riq6iaSmoo6Zj3EhuYuyjoEG5/5gp44XFocy2jYhoD4k/kucrK6etlLnuyt5AbBVr3PMlEGF2+yCAqSCTI8JpGFhN9kCDtqaYV+Bvj3dH+Cz8CELopn1NnCkileyI+24DQfW/wVPhuu9HqhHIe4/Q3VuRgoMYc14+5m2+Isfofog6n7PMDZVPqcTrx2kVEBZrtRfcfBbOM43LX1PfebN0a3kAg+zc34c4ioSR2rGh413ANrrlqmpMdQd73QdbTvbLDkfqCOa5zHuFm1GaakGvNqtYZXh9gSt6GXNbVUeQV2F1FI8iRhFlS1aeYK9wnw+jxFmSojbc+0BquO4j4IkgY6elBezwCgwsE4nmpmGkxEGqon6OZJrYIsawWOFjcTwWZ0tKTmGvfiPj+qwKinkp5C17SCOqtYRi0+GzZmHPEdHxnZwQemfZ/xT+8R4kDaphtHXRj/ABGHQSW/HxXXfaZhsdbRemwWdHPHuOemi8jzNoKiLH8CAdAD+8U3ug7gjofovX+F62nx3h6TD2vzxSRGWjc7fLzYfFp0QfO1TGYpXMOhBsolv8W0DqLFJmFpHeKwEGxgEpe6aiJ1nbeO/KRuo+eyt4c4TRzUJHdeCY78idQPgdFz8MjoZWSMNnMIIPitgTtFSKiHQFwkHgHb/J34oGqW9thocQc8TrEdFPw9UATuhf6szS34o5GNFdLG0WiqW52+F/73WVGXU9QRs6N1wg6fFBnip6pw1A7KT4afhZZE0fddG7dui3IJGVlO6PTLUtDh4PCx5QQe96ze678kGLK0sebphqLHdXK2K/eCojpzQNqDqiBsnsHjxUeoOqCVr7I8wKgunzIJvilqoMx6pZ0E9ymLrc1AXoS4oJ3PCjdJfZR6qaCnfLqLNYN3u0AQQ6krQiw7soxNXZoozq1ntO/QeKZssFL/AABnk/zXaW8hyVaSWSZ5c4uc4nclBdnxC0YhgAZE3Zg2v1tzPiVTMkkriTdzjzOpRMpydXqdpazRoCCuIXu3UgpvFSZroroIuwACAsAUr3KFzkAlCbJzdDlJQNmSuiEZUjIkEQLjsjbGT6xVlkSPuMGqCFkPQKVrA31kD6kDRg1UD5XO9Y2QWpYu1YXAeaz3NyusVt0WTOCbEHQg9FSxGFgkf2Zu0HQoKLSWOBB1C6Nsn7Vw1uUj0iHVviub3F+is4dVupKhrwe7fUIPQPs9xJkOOQdqQ2KtjNLMDydawv8AT5LUwjgurxqrxFsVg6mcRY8yuIe8U9Q2pgdaGcgkj2HjYr2Lg/G39hW19IPvamBkxb/OzR4+t0Hls0cuGYg6CYFpa6xB5LZp8UYxzQ47rV+1Whjn9Ex2jbaGrYC63J3NeeymWp7JsOZ0hdZrW7k8kHobcRjY0OzBbWFYjBVN7NzmkHkvKHYhM2MxTBzJWaODtCiocWrKOWORwIY4Zm67hB3XGfB0VTTuqqRve3IAXkdbSSUszmPaRYr23hrieCviEE7gSRbVc59oHDjQDV07LtO9gg85wnEpsNqBLGbsOj4zs8dF6FwdijMJr4HUUl8Oq5s9Pc29Hn9w+Dhp8l5nLGWPIsrmFYh6I90coL6aUWlZf6jxCD037WMJZUdli1Iz7iobm22PMFeSyNyle18N1UeP4LNhFZIJHyA9lKdjJbR3/WBr/MD1Xk2OUD6KtlgkaWua4ggoMpWqKZrHtElyzUO/pO/6qsdCkDYoN5xLqSzj9/SP1PVvP62PxUGItuWVLRv6yGnqAxkNSW5mj7mdvUcj8vwVns25pKUuzNOsbveB1B+IQHhVTlPYl380Z6FaOJMbI1tYxvckGWRo5HmucbnjeW+3GbjxC36CpZLEWv8A4cos4dD1QUHtzAsduFl1EJa42C2KiB1PKYnbj1D1HRV5oxI2/NBkg38CiNnb6FFNEWm4UdwdDoUAkFu6ZSAkb6hCQ0nmEAplOxzWsLckbvEjVATdwNm6craII0bYHuGYNs33joFPUVj5mtaWRMDduzYAoCXO1cT8UBgRRm/8Q+Is3+6Ukzn+sf0UQ121UrIubkAtjc8+CmaGxjTdIusLBBe6CQvunCABGAgIJFOGosqCMi6niopHUpqjC8wNflL7aXtspaelD43zSnJCzQnm48mjx/BdLg2JUklKYa3IyLL2XZE2aAdAR431Kx31eZsjr5cc9XOrjjRHfkjESvV9M2iq5YO1ZIGHR7DcEKm+djdluXXOzLhxEAk57GBVn1DnaN08VHlc8+8fBETvqeTQoC5zzqSfAKeKkkfuNOgVplGxg77vg1BnNYSbE28BupmwO3bH/wByvtETNGsCftOjWj4IKmESUwrI24lJMymOjnwgFzfGx3R4uKWKqkioaoVUIPclyluYeR2Vd0QPJROg6aoInAxvLXixGhCZwsfBO5hB5ojG7I3NzF2lBewyqBa6ln1ifpryXb/Z/jD8MxA0NQ6+Vwkjvs4WsR8W3HmAvNrkHxC2aSrdMyNzXWqoDdjveHRB7XiNA2fDMSwAnMzKa2gcebTuAvGJmyU9Q+K5a9p0I0IIXq/D2KnGsAp6mm1r8MJe1vvM9ti4nj3D2QYg2upR+71I7Rh6X5IOVc55aXEm9/WdqfJT09JVTsDow7SzW38eSs4NBBWV7KaokEcctyHHkbfqunwqRsNLVYfM1raumu5pt6xb+aDmI/ScLqSzNaRljYHQ+HgV6DgGOQ41Quo6r+JaxB3usTgvD4scxgRS5HsLXOku3U35HqtbiLgSrwiQ1+COL8upjvr5eKsHC8V4M6gq32achOhXNFtivTnVEXEmGOjkblq4gQ5rhqCOS8+xGjfTTuY8WsVBrcI426hqGwSSOawnuOHLw+YBHiF0/HlCzE6SPGqdozv7tQG8n29byO683y8xuu24Vxts0D6KtN45G9nKCeXJ3wP5oOKlZlKiW3juHOoK6WF1jY6EcxyKxnNIKC3hj29q6CQ/dzjIfA8j8CrcQe1joX2FRSm4HvMvrby38isgG2y1pJHzwRV0VvSIRaT+YDn8kBV7M7W1Me/MBDTT9i4PH8J+/gVYDoxG18ZvTzbD3Hc2ny5eCpOZ6PKY36xP59EHQWbXQCNzvvGi8buqznhwLsws9vrj81FSzuhd2L3eLHdVoytFWzOzu1Df/egzZIg9twqMsG60tgXAWt6zfdQPYHC4QZOVzPEJrt5ghX5IVAYfBBXs3qmOXqSpjCBySEQQQ/0hE1hO5UuUDkkgYNDExJKR1SAQCja1E1ilZGUABt1K1miNrLJy5rdygcNTqF04ChfUHqgtueA2xOg5KCSoA2VUyPedPqnZESRlBcfJA75XyG9zrzKFkbnOsAXFXosPJ705DB47qy0RQj7pov7xQVYaBzrOkNgrTWQQizW5j46BA973FDkdzQE+cnTl0CjdISnLEJCBsx6pXPVMnsgk9GdbSx8ionxObu0haXoN/Unjd5GyTqeqh1cwub4i4QZZjY/R4t4qGWF0JuRmaeYWuYIpzZv3b+h5qPs3Qu7Odt2FBhyWJuEopHRPDmmxC0K3DywdpEczDzWc5pabEIOs4S4gkwTFoa2N33L3ASt5DxsvQeJcOirsOe2ns6B7TPTHfL7zPhuvFoJezJB1a7Qheo/ZxjjaundgdbJcgZqaQ8v9beSDgHh9NK5mocw3aupkJxXCmYtS/wDFU9mzge0PeVbjnCn0Ne57WFoJ26KnwniowzEMsutLUDLI0+KDW4FxOPCceglL/uqgkW9zXZezVdYC0ObYtcF4dj2FOw6rJif+6TnPHINmnkV3nB2NnEsP9GqHffw90gnfxVFTirh8ipOMYI3LUDWaFv8AiDr5rkcUgixijNTALTsFpGWsQfJegVtTJSy39lc3i9EJJziWFWEx/jQ8njr5oPM5YzG8tIShlfTTNmi3HLquixahjqozVUrSLfxGHdhXO2LDlcoOlqZG4vhrJBrLE3Q8y3p5jZc3PGb7KzhlY6hqATrETqFZxKFmftYtY36hBhkWKt4bU9hPrbK7Q32UMzLaqJBstZHRVYjnzehT7kalh6+Y/BSPiztdTykF7fVcNnDkQoqSZtbS+jVDrcg/3XeyfyKgjkkid6NPdskRs0nl4eSB2gm8Eujm+o5WaSpc13Zv0kb9UnsFZFpZszfqq9jL3H92dnqnqg1XMFV34u7ONx7yqEG5ytyuHrM6eSip6g3yvu2QK8HR1WkpLZRs/r5oKlw5A5l9lLURPjfaUWJ2eNioi5zT3hcdQgjewqMttyVgPadvqkQCgqlqbIrRaEsrUFUMRtjPRTd0IHSgbIHawAapOka3ZRPlJUD39EE75yqz5b7JmtfI4NAuVK2NjdAO0f19kIIWh8mwNuqNkQJ949Ar8FDPUWc7RvlYBWWGnpW5YWCWT3jsP1QV4MPc5ueUiNisNfHTginYCfeIUkVPU1bwTmP4BWxS09KL1EgLvdGqCgGSzG5uT1Uopcou5HNiMTLiBllSkqZpTzQWH5GKB8o5KPJI71in7HqUAF902pU7YApGwIKwYjDFbZSuPIqZtKB6xA80GAK1/irFNissTtHvHkVZZhnaDSjf8CVDUYRIwXMb4/6gUGhFX01WLTsDX8pI9D8QtCKFkreznIfG7+HK3b49FyEkMsDr66c1ew7FZKd24tzB1BQbVRRzUJOZueE7rOrcNbLGZqbVvMc2rrMJrqatiEe5trGdS3y6hKswNzf3ihN2ncDZUecSRmNxBCt4VXy0NVFNE60kbszL/gtrFcKMjHSNZlePWb+a5mRjo3WdoQoPY8TdFxVwzHWQtvMxl3DmQNx5g/kvLpojBK5jtNbtPQrofs4x70TEP2fO8NjqXDs3OOjJdhfwOxWhxvgjWSurqSMtge4iRnOJ/NpQHwrXQYxhzsHxA94D7lzuSzQazhrGWmxsw93+dvRZdDUFobHcR1cZvFJe2Ye6fHoV2dHJBxdhT4Z2hlfBp0LvEIN4VMOLYe2pgcCHNvboVzVVLLRTZmkjVZuD4hU8O4m6krARC42ffb+ofmuoxSkZVQiWEhzXC4IVHPzkVL/SqOwnA+8jO0g/Vc/i1AyVrqmlbZvts5sK0alstLNdtwR0RNqG1BzizJwLHTR/gVByYFwWuCs0sx7M08moGrSruJ0I1mhaQPbZzaf0WUb/ABGyApmeCpvblKv584ud+ahlYCNAgrxPyO8DofJbNREMRo+1bY1cAGe3+I3kVhkZSr2H1T4Xtez149QPebzCBU1Q7S5Ie3bxV10baxpLCGzN1t18k+MULHwtxKg1ice+B7JVGnmNg4GxB5cj4IJXNExyyHJM3Z3VKOdzXdnMCHDmVdiMNcOzmIjm9l/Jyr1ELoz2VW03HqvCCeOqfG3I8CSM+y7VJ0cUusD8p9x36rPd2tPv32dVKx7H6tNj0QSSQPYe+0jxUOymbNLHoCbJGcH1mN+SCG56lCXHqVM6Rh2aFEXjwQAboTonc7ooySUCJugI1AAuTsE5NtOfRT09O57wALuOnkgeGEu+7jAufWd18PJakdNDRRh9Rq7cMG5/RG7s8Oj7OOz6k8twzz8UMNK+XNPVPs3cucUAF9RWERsGWPkxo/HqrYipaBuaqOeT3Gn8VVqMUbG0w0LC3kXnc/oqGS5zzuueiC/Pi88wLKZgjZtZuipOD3G8z/qgdVNb3WD4BQl0r9dG+aC0wAn7thPjZWmUNbIW5YrB2xJAWdHI+O/3h1FipJKuaSwfK8gci4oLctBURmzsjj/WUMVBUTMzRNjd4Z9VRzdU4fbYD4IJZb078kzJI3dMyJk7t2zG2/eCgc1j9SDfzTNiLQ4Mkc0OFiOoQW/S5LWzg/FN27ie89vkXKl6LrftD8k5piTcyEnqQg6j9q4hu2vpfiB+imGM15Zl7ajlJ9lwFiPiuIErx7RTid41OqDtXQ0mJkRTUzaOoPquDrxPPnyK5zF8InoJ3MkjLSDtZRUmKTQO7rrDm12oPwXX4XjVBikLKPEmhpIyseTfL4X6eBQcRTVclO8FriCDuDqF2/D3FrARHWusT/iAXB/qCz8e4Slp29vTNc+J2rSFyj45ad9iCCFR7R6HRYoxskLmB7tiDcO+K4njPhWahaKqOP7s729krCwfiCqw6QGN/dPrMPquXq3DXEuG8Q0Zw+tIDnixZJ+R5qDxEF0bxa4IK9VwvGf2tw9+0DH200DRDiUH+a3Zsg6HlfquU454XkwSvcWAugf3mPtuFR4Lx44BjcdRI3PSyDsqmLk+M6EINjG8BAj9MoLy0jr2IGrOoI5ELJoMQqKCpiljIjniPdkGmce679V2/FGF1HC1T+0sId6Rg9WA9t7luUjZw/A7hYctNh2OsMmGkRVNrvpnnXzb1HkqNqR9FxbRXAEOIMFy0deo6rKw3E6jAKn9n4k0iAnunkPEeCwHx1mF1Ae0vjew91w5LqKevouJqUUmIFsVYPUk2ueRQXcTo4qqLtoSHBwuCFylVA+F5tpZXaarq+Hqw4fiIPY37p5W6haldTw1UXaxEEOFwQg52Gpz2a/Rw0DvyKqV9HYmSMWG5aOSnq6Z0TjohgqPYk26qDIPdKca6K9WUwF3stbnZUCMpsginj5qBjixwcNwVd9YKrKzKUGrg+ItopiJW5qSfuvZ7pTYxhzqGYT03ep36gjbyWXE4asf6p+h6rawqvY2N+H4hrC7S59lBnsfoHNuWnlzBWjS17HsENYztYzs7mFTxCjkwyps4F0L9iOYUW1nMNwfqg2p8Lljj7aiPpEBF7DUhZb6aOQ3jJjeNwVNh+JS0kgMZuOcZ/JbUsmH4szOYTHKBq+M6/Ec0HMk1MBs9pc3qkKmN3rNIXRP4exH0UVNKw1VOfaZuPMLHnpsrss9O5jvEWQVy6I+0h7nvBGaSI7FwTCkj6uKCFz2DndM3PIe40gdSrkVHmIbHESfK6vNw9sB/fHGM2vkO/y/VBn0lG6R4ABJPP8ARaLnsoQYoQHVB0zA6M8vFDJVHKYqNmRp0JOpPxQAR0je0lILt7cygOOJkDe3qTvrbmVVqauWucGt7sQ0AChllkrJLvNmckpJGxNys38EE8dM/sZJIIi5kfrv5BVopZGPL7gGxtmbe3il6TIITEXkNdqWg6H9VXc8lBJmDdtSeaEvJUV010EmZNdBdOgMFEHKMFOCglBRtcoQUYKCYG6IKIFGCgzEkk6BkccjmG7SgSQdXw/xdVYeOxkPbU50dFJqPgupdhODcVwmTDZBDWWu6F2/915YrlFXzU0jXxyOY5uzmmxCDQxzhytwqUiaFwaT3XDZ3xWVT1MtLIHNcQWn5L0vAuMKTE4BQcRsjex+gqbf/kPzCz+MuBn0cXp2HETUjhmDmG9h58wgu4FxDT8S4acFxtwMpFoJ3cjyBXA47hc2E4hLTTtIyu0PVVInyUk1xcOaV1lTUs4jwa0pHptO3uuO72/qg7P7KsdhxvAZuG8UIkfA0ugzblh5fA/iuR4x4XqcArHTUdzTl2ZttLfouYwTEZ8GxaCshJa+J9yOo5he11VbS4vh8bpAHwVDA4HoqPLaPiITNEGLM7Zg07S33jP/ANh9VLV4U1zG1mFyiSM6tLP9fRLirhl9DKZqfvRHUELAocRqsNmzROI95h9Vw8Qg7KlrafHqMYZiwyVDB91LzBWVT1NTglY6irPVB06EdR4JF9Ni8PpFF9zWR6uiJ1PkeasOeMfw008rcuIQC8ZPt9R8UF+ojiq4c8ZBuNwsCqpzE4qSllqcLljgqh3XtDmkG4IPNac7Y6mO41NkGHHKfVdqPwUFTCNXN25hWaiAxuOiiDrixUFA3adUMjczVZnjG40b+Cg1abFBTcMpUzPvWWB+8Zq3+YdEUzL6hVwS1wINrc0HRYVUR4nSuoKxxc/eJx5eH6LKmhfQ1Tqeba+h/NDCfvGTxXBzWeG7g9QukxWjbimG9vH/AMRAO/4g8/ig518ebbdKKZ0Twb5XD2hz80NO8nuP9Zv1CkewOCDseH+MfQ8NfRS/dXN2SMGhJ6rHrsRr+3c/OXxuN7OAe0rAs+P1dW9FLFVmPRjzGenJB3nDmEUuKUss9dSOBAJb2Hd26hZuIx01LGw09KxpIJzSyZj8lgR4xUsFmzWHg4hA/EZHanIT1Jug0IMRxCOZksJbGGG4AYACfEc0WIVdTiExmxCfM7yDQPgFjurX+/8A9oULpJJDz8yUF+asigGWEAnqQqJzzvzSE26J2Rc3G5RuIYzN8AOpQO97Y2gDc7AKu421O6c6d53rFQvddARcgJQ3SQOkmSQOnBQhOgNOELUQQEEbVGETUEoRhRt2RhBYZV4KDZ1BUW69qCfwVmKlwGvIZBVPpZDs2obYH/qGi51PdBsYrw9W4eM5Zni3Dm66LHK2MF4jrML+60qKQ+tTy6t+B5FbFZglDj9M+v4aeTO1uaegd/Eb1IHtDxCDj0k72OjeWvaWuBsQRayYIJYZXROuCu84F4yOGP8AQsQBmwyXR8Z1MV/ab4dQvP7KSKQscCDZB3/2icIMo8uLYVlkw+cZmuYbht/yXDUFU+kqGuaSLFeh/Z7xFDKx3D+LkPoKvuRk/wCE8/kfxXIcY4FLgeLzU7wS1ru66245FBn4tE0TCeIdyTXyK6zgjE3VFDJhkju+zvwn8QuUhd6RSuid6w2Q4RVvoMQimYbFrkHpEdeyZrqWrAI21XKcQYH2T3SQi7DqLLaxgNlZHX03qSC5tyKhp68TRdlNY6c0HENMtJMHsJa5puCOS2G1YqI211O7JVREdrG3Qf1BTYvhouXxi4PRYUbpKOoD28jsdiOiDoMUayupRWQ+tbNlHI8x8fxVbCsQLe483CLDahjXmMH93nBAB3aVm1cLqSrcw6C9wg6aojbPHdqx5oyxxB2U2G1pNmPKt1cIkbmCDJvqQdQd1XlYRp8irT2lpIKieMwtzGyCrrsVXmbYqzI3mFG8Zh4oI6WYwSh4F2+03qF6ngBo8ao46kOyVETDHMANJW8ifFeTkWK3OGMVfQVGTO4Ru3A6IG4nw12GYm/s/UJzNKqRvDmgjn9F0+OvhxKJ0bHZpI23+C5CAlj3Rnfl5hBbLQVE6MdFI0oiLoKxiHRLsxfZWMqWVBC2MdFIGgJ7JtSbDUk2ACBDU2OgGpPQKJ78zg61mjRreiOQkXi6G7/Poq0j7oGe+5UZKYlJAkkkkCTpk6BJwmRBAQThCEQQEEQQhGAgJqkCAIwgzrdUySSBKakqp6OoZUUsr4pozdj2GxB80kkHUl9PxjHldG2DHWNJzsFo6oAa39130K5NzS1xadCDYpJIDAuEJCSSCejmMbwASPJeh4zMOKOD4q6XWtovupnn2wNj+BSSQecwOMM9vGyVY3LNce0LpJIOw4VrBV0bqKbUEd3wKqVsTqWocBpYpJIJIarMzK8XCycXpALuba26SSChRSlr+xJ0cQR4O5LVqh6bRCQgZ4xf5bj5fgkkgyopHMcCDsuioKgSxgFJJBFXwBpzBZ7hpdJJBDIPa67qB4sdEkkEEgQxPMcgcORSSQdJgtDUyPdiDbGlZI2GS7te/tp8lj4rF6NicjRyddJJAY306owkkgcbJFJJABKONxhjM/tm7Y/A9UkkFKR/+6gJuUkkDJkkkCThJJAk6SSB0SSSB0SSSBxdSNSSQEEaSSD/2Q==]==],
[==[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]==],
[==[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]==],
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
if not (writefile and getcustomasset) then
return nil
end
local fname = "traced_bg_" .. idx .. ".jpg"
writefile(fname, b64decode(BG_LIST[idx]))
return getcustomasset(fname)
end)
if ok and result then
bgAssets[idx] = result
end
return bgAssets[idx]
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
local t = slicedfn42("ImageButton", { Name = "BgThumb" .. i, Size = UDim2.fromOffset(46, 30), Position = UDim2.fromOffset(15 + (i - 1) * 54, 26), BackgroundColor3 = BLACK, BorderSizePixel = 0, Image = getBgAsset(i) or "", ScaleType = Enum.ScaleType.Crop, AutoButtonColor = false, ZIndex = 2, }, bgRow)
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
local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
data = string.gsub(data, "[^" .. chars .. "=]", "")
local bits = string.gsub(data, ".", function(x)
if x == "=" then return "" end
local r, f = "", (string.find(chars, x, 1, true) - 1)
for i = 6, 1, -1 do r = r .. (f % 2 ^ i - f % 2 ^ (i - 1) > 0 and "1" or "0") end
return r
end)
return (string.gsub(bits, "%d%d%d?%d?%d?%d?%d?%d?", function(x)
if #x ~= 8 then return "" end
local c = 0
for i = 1, 8 do c = c + (string.sub(x, i, i) == "1" and 2 ^ (8 - i) or 0) end
return string.char(c)
end))
end
local okT, errT = pcall(function()
local bytes = decodeB64(TOGGLE_B64)
writefile("traced_toggle_icon_v2.jpg", bytes)
toggleAsset = getcustomasset("traced_toggle_icon_v2.jpg")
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
