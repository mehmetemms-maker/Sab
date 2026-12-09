--!nocheck
-- CodeSniper.lua : Steal a Brainrot code redeemer + GUI (Luau executor script, tek dosya)
-- Motor (capture/dinleme/redeem) + arayuz tek yerde. Oyuna ozel degerler (remote yolu,
-- arguman sekli) UYDURULMADI: nil/unset kalir, ilgili ozellik gorunur sekilde kapali durur.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

local env = (getgenv and getgenv()) or _G

-- ===========================================================================
-- CONFIG
-- ===========================================================================
local Config = {
    -- Capture: remote yolunu/sekli ogrenmek icin. nil = unset.
    RemotePath = nil,        -- {"ReplicatedStorage", "Remotes", "RedeemCode"} - Capture dolduracak
    RemoteKind = nil,        -- "FireServer" | "InvokeServer"
    ArgsMode   = "single",   -- "single" (sadece kod) | "table" ({[ArgKey]=kod})
    ArgKey     = "Code",
    CaptureCode = nil,

    -- Sohbet dinleyici: kurucunun kodu soyledigi duyuruyu yakalar.
    AnnouncerNames = nil,    -- {"KurucuAdi"} - kucuk/buyuk harf onemsiz, Name veya DisplayName
    CodePattern = nil,       -- Lua pattern, TEK yakalama grubu. Gercek mesajdan yazilmali.
    ChatDiscover = false,    -- true: hicbir sey filtrelemez, her mesaji oldugu gibi loglar

    CodesFile = "codes.txt",
    RedeemedFile = "redeemed.txt",
    PollSeconds = 0.5,
    DelayBetween = 1.2,      -- Hizli Mod acikken 0.05'e duser
    FastMode = false,
}

env.__CodeSniperRunning = env.__CodeSniperRunning or {}
local Running = env.__CodeSniperRunning -- {Listener=bool, Redeem=bool}

-- ===========================================================================
-- LOG (motor + GUI ortak)
-- ===========================================================================
local logSubscribers = {}
local function log(msg)
    local line = "[CodeSniper] " .. msg
    warn(line)
    for _, fn in ipairs(logSubscribers) do
        local ok = pcall(fn, msg)
        if not ok then end
    end
end
local function onLog(fn) table.insert(logSubscribers, fn) end

-- ===========================================================================
-- ORTAK YARDIMCILAR
-- ===========================================================================
local function hasFileApi()
    return readfile and writefile and isfile and appendfile
end

local function containsValue(args, needle)
    for i = 1, args.n do
        if args[i] == needle then return true end
    end
    return false
end

local function formatArgs(args)
    local parts = {}
    for i = 1, args.n do
        parts[i] = ("%s(%s)"):format(typeof(args[i]), tostring(args[i]))
    end
    return table.concat(parts, ", ")
end

local function pathSegments(instance)
    local segments = {}
    local current = instance
    while current and current ~= game do
        table.insert(segments, 1, current.Name)
        current = current.Parent
    end
    return segments
end

local function readLines(path)
    local set, list = {}, {}
    if isfile(path) then
        for line in readfile(path):gmatch("[^\r\n]+") do
            local trimmed = line:match("^%s*(.-)%s*$")
            if trimmed ~= "" and not set[trimmed] then
                set[trimmed] = true
                table.insert(list, trimmed)
            end
        end
    end
    return set, list
end

local function splitCsv(text)
    local list = {}
    for piece in tostring(text or ""):gmatch("[^,]+") do
        local trimmed = piece:match("^%s*(.-)%s*$")
        if trimmed ~= "" then table.insert(list, trimmed) end
    end
    return list
end

local function buildArgs(code)
    if Config.ArgsMode == "table" then
        return { [Config.ArgKey] = code }
    end
    return code
end

-- ===========================================================================
-- CAPTURE : remote yolunu ve arguman seklini yakalar
-- ===========================================================================
local captureHookInstalled = false
local function startCapture()
    if not Config.CaptureCode or Config.CaptureCode == "" then
        log("Capture kapali: once bir test kodu gir (Capture Kodu kutusu)")
        return
    end
    if not (hookmetamethod and getnamecallmethod and newcclosure and checkcaller) then
        log("Capture kapali: executor hookmetamethod/getnamecallmethod/newcclosure/checkcaller sunmuyor")
        return
    end
    if captureHookInstalled then
        log(("Capture zaten acik. Oyunun kod kutusuna '%s' yaz ve onayla."):format(Config.CaptureCode))
        return
    end
    captureHookInstalled = true
    local old
    old = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
        local method = getnamecallmethod()
        if (method == "FireServer" or method == "InvokeServer")
            and typeof(self) == "Instance" and not checkcaller() then
            local args = table.pack(...)
            if containsValue(args, Config.CaptureCode) then
                local segs = pathSegments(self)
                log(("YAKALANDI kind=%s"):format(method))
                log("remote tam yol: " .. self:GetFullName())
                log('RemotePath = "' .. table.concat(segs, ", ") .. '"')
                log("argumanlar: " .. formatArgs(args))
                Config.RemotePath = segs
                Config.RemoteKind = method
            end
        end
        return old(self, ...)
    end))
    log(("Capture acik. Simdi oyunun kod kutusuna '%s' yaz ve onayla."):format(Config.CaptureCode))
end

-- ===========================================================================
-- REDEEM : codes.txt'yi okuyup gonderir
-- ===========================================================================
local function resolveRemote()
    local node = game
    for _, name in ipairs(Config.RemotePath) do
        node = node and node:FindFirstChild(name)
    end
    if not node or not (node:IsA("RemoteEvent") or node:IsA("RemoteFunction")) then
        return nil
    end
    return node
end

local function startRedeem()
    if Running.Redeem then
        log("Redeem zaten calisiyor")
        return
    end
    if not hasFileApi() then
        log("Redeem kapali: executor readfile/writefile/isfile/appendfile sunmuyor")
        return
    end
    if not (Config.RemotePath and Config.RemoteKind) then
        log("Redeem kapali: RemotePath / RemoteKind unset. Once Capture ile remote'u ogren.")
        return
    end
    local remote = resolveRemote()
    if not remote then
        log("Redeem kapali: RemotePath bu oyunda bir RemoteEvent/RemoteFunction'a cozulmedi, Capture'i tekrar calistir")
        return
    end
    if not isfile(Config.RedeemedFile) then writefile(Config.RedeemedFile, "") end
    if not isfile(Config.CodesFile) then writefile(Config.CodesFile, "") end

    Running.Redeem = true
    log("Redeem dongusu basladi")

    task.spawn(function()
        while Running.Redeem do
            local redeemed = readLines(Config.RedeemedFile)
            local _, codes = readLines(Config.CodesFile)
            for _, code in ipairs(codes) do
                if not Running.Redeem then break end
                if not redeemed[code] then
                    local delay = Config.FastMode and 0.05 or Config.DelayBetween
                    local ok, err = pcall(function()
                        if Config.RemoteKind == "InvokeServer" then
                            return remote:InvokeServer(buildArgs(code))
                        end
                        return remote:FireServer(buildArgs(code))
                    end)
                    -- Basari/hata cevabi build'e ozel: sadece gonderimin hata verip vermedigi bilinir,
                    -- oyunun kodu kabul edip etmedigini ayrica ekranda dogrulaman lazim.
                    log(ok and ("gonderildi: " .. code) or ("gonderim hatasi: " .. code .. " | " .. tostring(err)))
                    appendfile(Config.RedeemedFile, code .. "\n")
                    task.wait(delay)
                end
            end
            task.wait(Config.FastMode and 0.1 or Config.PollSeconds)
        end
        log("Redeem dongusu durdu")
    end)
end

local function stopRedeem()
    Running.Redeem = false
end

-- ===========================================================================
-- CHAT LISTENER : kurucunun duyurusundan kod cikarir
-- ===========================================================================
local function nameSet()
    local set = {}
    for _, name in ipairs(Config.AnnouncerNames or {}) do
        set[name:lower()] = true
    end
    return set
end

local function handleMessage(senderName, senderDisplay, text, announcers)
    if Config.ChatDiscover then
        log(("[chat] gonderen=%s display=%s metin=%q"):format(tostring(senderName), tostring(senderDisplay), tostring(text)))
        return
    end
    local isAnnouncer = announcers[(senderName or ""):lower()] or announcers[(senderDisplay or ""):lower()]
    if not isAnnouncer then return end
    if not Config.CodePattern or Config.CodePattern == "" then return end
    local ok, code = pcall(string.match, tostring(text), Config.CodePattern)
    if not ok or not code or code == "" then return end
    if not isfile(Config.CodesFile) then writefile(Config.CodesFile, "") end
    local seen = readLines(Config.CodesFile)
    if seen[code] then return end
    appendfile(Config.CodesFile, code .. "\n")
    log("kurucu mesajindan kod yakalandi: " .. code)
end

local listenerConnections = {}
local function startChatListener()
    if Running.Listener then
        log("Dinleyici zaten calisiyor")
        return
    end
    if not Config.ChatDiscover and not hasFileApi() then
        log("Dinleyici kapali: executor dosya API'leri yok")
        return
    end
    if not Config.ChatDiscover and not (Config.AnnouncerNames and #Config.AnnouncerNames > 0 and Config.CodePattern and Config.CodePattern ~= "") then
        log("Dinleyici kapali: Kurucu adi ve Kod Pattern doldurulmadan baslamam, nuu")
        return
    end
    Running.Listener = true
    local announcers = Config.AnnouncerNames and nameSet() or {}

    local TextChatService = game:GetService("TextChatService")
    if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
        local conn = TextChatService.MessageReceived:Connect(function(message)
            if not Running.Listener then return end
            local source = message.TextSource
            local senderName, senderDisplay
            if source then
                local player = Players:GetPlayerByUserId(source.UserId)
                senderName = source.Name
                senderDisplay = player and player.DisplayName or nil
            end
            handleMessage(senderName, senderDisplay, message.Text, announcers)
        end)
        table.insert(listenerConnections, conn)
        log("Dinleyici acik (TextChatService)")
    else
        local function watch(player)
            local conn = player.Chatted:Connect(function(text)
                if not Running.Listener then return end
                handleMessage(player.Name, player.DisplayName, text, announcers)
            end)
            table.insert(listenerConnections, conn)
        end
        for _, player in ipairs(Players:GetPlayers()) do watch(player) end
        local addedConn = Players.PlayerAdded:Connect(watch)
        table.insert(listenerConnections, addedConn)
        log("Dinleyici acik (legacy chat)")
    end
end

local function stopChatListener()
    Running.Listener = false
    for _, conn in ipairs(listenerConnections) do
        pcall(function() conn:Disconnect() end)
    end
    listenerConnections = {}
    log("Dinleyici durdu")
end

-- API'yi disariya ac (baska scriptler/console icin)
env.__CodeSniper = {
    Config = Config,
    Running = Running,
    StartCapture = startCapture,
    StartRedeem = startRedeem,
    StopRedeem = stopRedeem,
    StartListener = startChatListener,
    StopListener = stopChatListener,
    OnLog = onLog,
    Log = log,
}

-- ===========================================================================
-- GUI
-- ===========================================================================
local Theme = {
    Bg       = Color3.fromRGB(24, 20, 28),
    Panel    = Color3.fromRGB(32, 27, 38),
    Field    = Color3.fromRGB(40, 34, 48),
    Accent   = Color3.fromRGB(255, 130, 200),
    Accent2  = Color3.fromRGB(180, 140, 255),
    Text     = Color3.fromRGB(240, 235, 245),
    SubText  = Color3.fromRGB(175, 165, 190),
    Good     = Color3.fromRGB(140, 230, 170),
    Bad      = Color3.fromRGB(255, 120, 120),
}

local function corner(parent, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 10)
    c.Parent = parent
    return c
end

local function stroke(parent, color, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color or Theme.Accent2
    s.Thickness = thickness or 1
    s.Transparency = 0.5
    s.Parent = parent
    return s
end

local function makeLabel(parent, text, size, color, bold)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = color or Theme.Text
    l.Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham
    l.TextSize = size or 14
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Size = UDim2.new(1, 0, 0, size and size + 6 or 20)
    l.Parent = parent
    return l
end

local function makeButton(parent, text, variant)
    local b = Instance.new("TextButton")
    b.AutoButtonColor = false
    b.Text = text
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    b.TextColor3 = variant == "ghost" and Theme.Text or Color3.fromRGB(20, 16, 24)
    b.BackgroundColor3 = variant == "ghost" and Theme.Field or Theme.Accent
    b.Size = UDim2.new(1, 0, 0, 32)
    b.Parent = parent
    corner(b, 8)
    if variant == "ghost" then stroke(b, Theme.Accent2, 1) end
    return b
end

local function setButtonState(button, on)
    button.BackgroundColor3 = on and Theme.Good or Theme.Accent
end

local function makeTextbox(parent, placeholder, default)
    local box = Instance.new("TextBox")
    box.Text = default or ""
    box.PlaceholderText = placeholder or ""
    box.PlaceholderColor3 = Theme.SubText
    box.TextColor3 = Theme.Text
    box.Font = Enum.Font.Gotham
    box.TextSize = 13
    box.ClearTextOnFocus = false
    box.TextXAlignment = Enum.TextXAlignment.Left
    box.BackgroundColor3 = Theme.Field
    box.Size = UDim2.new(1, 0, 0, 32)
    corner(box, 8)
    stroke(box, Theme.Accent2, 1)
    local pad = Instance.new("UIPadding")
    pad.PaddingLeft = UDim.new(0, 8)
    pad.PaddingRight = UDim.new(0, 8)
    pad.Parent = box
    box.Parent = parent
    return box
end

local function makeToggleRow(parent, labelText, initial, onChange)
    local row = Instance.new("Frame")
    row.BackgroundTransparency = 1
    row.Size = UDim2.new(1, 0, 0, 32)
    row.Parent = parent

    makeLabel(row, labelText, 13).Size = UDim2.new(1, -56, 1, 0)

    local btn = Instance.new("TextButton")
    btn.AnchorPoint = Vector2.new(1, 0.5)
    btn.Position = UDim2.new(1, 0, 0.5, 0)
    btn.Size = UDim2.new(0, 48, 0, 24)
    btn.Text = ""
    btn.AutoButtonColor = false
    btn.BackgroundColor3 = initial and Theme.Good or Theme.Field
    btn.Parent = row
    corner(btn, 12)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 18, 0, 18)
    knob.Position = initial and UDim2.new(1, -21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)
    knob.AnchorPoint = Vector2.new(0, 0.5)
    knob.BackgroundColor3 = Color3.new(1, 1, 1)
    knob.Parent = btn
    corner(knob, 9)

    local state = initial
    btn.MouseButton1Click:Connect(function()
        state = not state
        TweenService:Create(btn, TweenInfo.new(0.15), { BackgroundColor3 = state and Theme.Good or Theme.Field }):Play()
        TweenService:Create(knob, TweenInfo.new(0.15), { Position = state and UDim2.new(1, -21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0) }):Play()
        onChange(state)
    end)
    return row
end

local function buildGui()
    local old = LocalPlayer:FindFirstChild("PlayerGui") and LocalPlayer.PlayerGui:FindFirstChild("CodeSniperGui")
    if old then old:Destroy() end

    local gui = Instance.new("ScreenGui")
    gui.Name = "CodeSniperGui"
    gui.ResetOnSpawn = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.Parent = (gethui and gethui()) or LocalPlayer.PlayerGui

    local main = Instance.new("Frame")
    main.Size = UDim2.new(0, 420, 0, 460)
    main.Position = UDim2.new(0.5, -210, 0.5, -230)
    main.BackgroundColor3 = Theme.Bg
    main.Parent = gui
    corner(main, 14)
    stroke(main, Theme.Accent2, 1)

    -- Title bar (draggable)
    local titleBar = Instance.new("Frame")
    titleBar.Size = UDim2.new(1, 0, 0, 44)
    titleBar.BackgroundColor3 = Theme.Panel
    titleBar.Parent = main
    corner(titleBar, 14)

    local titleFix = Instance.new("Frame") -- kose yuvarlakligi alt tarafta kaybolmasin
    titleFix.Size = UDim2.new(1, 0, 0, 14)
    titleFix.Position = UDim2.new(0, 0, 1, -14)
    titleFix.BackgroundColor3 = Theme.Panel
    titleFix.BorderSizePixel = 0
    titleFix.Parent = titleBar

    local title = makeLabel(titleBar, "🌸 Code Sniper", 16, Theme.Text, true)
    title.Position = UDim2.new(0, 14, 0, 0)
    title.Size = UDim2.new(1, -90, 1, 0)
    title.TextYAlignment = Enum.TextYAlignment.Center

    local closeBtn = Instance.new("TextButton")
    closeBtn.Text = "X"
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 14
    closeBtn.TextColor3 = Theme.Text
    closeBtn.BackgroundColor3 = Theme.Field
    closeBtn.AnchorPoint = Vector2.new(1, 0.5)
    closeBtn.Position = UDim2.new(1, -12, 0.5, 0)
    closeBtn.Size = UDim2.new(0, 28, 0, 28)
    closeBtn.Parent = titleBar
    corner(closeBtn, 8)
    closeBtn.MouseButton1Click:Connect(function() gui:Destroy() end)

    -- Drag
    do
        local dragging, dragStart, startPos = false, nil, nil
        titleBar.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                dragStart = input.Position
                startPos = main.Position
                input.Changed:Connect(function()
                    if input.UserInputState == Enum.UserInputState.End then dragging = false end
                end)
            end
        end)
        UserInputService.InputChanged:Connect(function(input)
            if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                local delta = input.Position - dragStart
                main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
            end
        end)
    end

    -- Layout selector (2/3/4 parca)
    local layoutBar = Instance.new("Frame")
    layoutBar.Size = UDim2.new(1, -24, 0, 30)
    layoutBar.Position = UDim2.new(0, 12, 0, 52)
    layoutBar.BackgroundTransparency = 1
    layoutBar.Parent = main
    local layoutList = Instance.new("UIListLayout")
    layoutList.FillDirection = Enum.FillDirection.Horizontal
    layoutList.Padding = UDim.new(0, 6)
    layoutList.Parent = layoutBar

    local tabBar = Instance.new("Frame")
    tabBar.Size = UDim2.new(1, -24, 0, 30)
    tabBar.Position = UDim2.new(0, 12, 0, 90)
    tabBar.BackgroundTransparency = 1
    tabBar.Parent = main
    local tabList = Instance.new("UIListLayout")
    tabList.FillDirection = Enum.FillDirection.Horizontal
    tabList.Padding = UDim.new(0, 6)
    tabList.Parent = tabBar

    local content = Instance.new("Frame")
    content.Size = UDim2.new(1, -24, 1, -134)
    content.Position = UDim2.new(0, 12, 0, 126)
    content.BackgroundTransparency = 1
    content.Parent = main

    -- ---- Panel builders ----
    local panels = {}

    local function newScrollPanel()
        local f = Instance.new("ScrollingFrame")
        f.Size = UDim2.new(1, 0, 1, 0)
        f.BackgroundTransparency = 1
        f.BorderSizePixel = 0
        f.ScrollBarThickness = 4
        f.ScrollBarImageColor3 = Theme.Accent2
        f.CanvasSize = UDim2.new(0, 0, 0, 0)
        f.AutomaticCanvasSize = Enum.AutomaticSize.Y
        f.Visible = false
        f.Parent = content
        local list = Instance.new("UIListLayout")
        list.Padding = UDim.new(0, 8)
        list.Parent = f
        return f
    end

    -- Ayarlar/Capture paneli
    panels.Capture = newScrollPanel()
    do
        local p = panels.Capture
        makeLabel(p, "Capture Kodu (oyunun kod kutusuna yazacagin test kodu)", 12, Theme.SubText)
        local box = makeTextbox(p, "orn: TESTKOD")
        box:GetPropertyChangedSignal("Text"):Connect(function() Config.CaptureCode = box.Text end)
        local btn = makeButton(p, "Capture Baslat")
        btn.MouseButton1Click:Connect(function() startCapture() end)
        makeLabel(p, "Yakalanan RemotePath / RemoteKind asagida, Log panelinde de gorunur:", 12, Theme.SubText)
        local status = makeLabel(p, "RemotePath: (unset)   RemoteKind: (unset)", 12, Theme.Text)
        onLog(function()
            status.Text = ("RemotePath: %s   RemoteKind: %s"):format(
                Config.RemotePath and table.concat(Config.RemotePath, "/") or "(unset)",
                Config.RemoteKind or "(unset)")
        end)
    end

    -- Dinleme paneli
    panels.Listener = newScrollPanel()
    do
        local p = panels.Listener
        makeLabel(p, "Kurucu adi/adlari (virgulle)", 12, Theme.SubText)
        local nameBox = makeTextbox(p, "orn: KurucuKullaniciAdi")
        nameBox:GetPropertyChangedSignal("Text"):Connect(function() Config.AnnouncerNames = splitCsv(nameBox.Text) end)

        makeLabel(p, "Kod Pattern (Lua pattern, TEK yakalama grubu)", 12, Theme.SubText)
        local patBox = makeTextbox(p, 'orn: [Cc]ode:%s*(%w+)')
        patBox:GetPropertyChangedSignal("Text"):Connect(function() Config.CodePattern = patBox.Text end)

        makeToggleRow(p, "Kesif Modu (her mesaji filtresiz logla)", Config.ChatDiscover, function(v)
            Config.ChatDiscover = v
        end)

        local btnRow = Instance.new("Frame")
        btnRow.BackgroundTransparency = 1
        btnRow.Size = UDim2.new(1, 0, 0, 32)
        btnRow.Parent = p
        local startBtn = makeButton(btnRow, "Dinleyiciyi Baslat")
        startBtn.Size = UDim2.new(0.48, 0, 1, 0)
        local stopBtn = makeButton(btnRow, "Durdur", "ghost")
        stopBtn.Size = UDim2.new(0.48, 0, 1, 0)
        stopBtn.Position = UDim2.new(0.52, 0, 0, 0)
        startBtn.MouseButton1Click:Connect(function() startChatListener(); setButtonState(startBtn, Running.Listener) end)
        stopBtn.MouseButton1Click:Connect(function() stopChatListener(); setButtonState(startBtn, Running.Listener) end)
    end

    -- Redeem paneli
    panels.Redeem = newScrollPanel()
    do
        local p = panels.Redeem
        makeLabel(p, "RemotePath (virgulle, Capture doldurur ama elle de yazabilirsin)", 12, Theme.SubText)
        local pathBox = makeTextbox(p, "orn: ReplicatedStorage, Remotes, RedeemCode")
        pathBox:GetPropertyChangedSignal("Text"):Connect(function()
            local segs = splitCsv(pathBox.Text)
            Config.RemotePath = #segs > 0 and segs or nil
        end)
        onLog(function()
            if Config.RemotePath and pathBox.Text == "" then
                pathBox.Text = table.concat(Config.RemotePath, ", ")
            end
        end)

        local kindRow = Instance.new("Frame")
        kindRow.BackgroundTransparency = 1
        kindRow.Size = UDim2.new(1, 0, 0, 32)
        kindRow.Parent = p
        local fireBtn = makeButton(kindRow, "FireServer")
        fireBtn.Size = UDim2.new(0.48, 0, 1, 0)
        local invokeBtn = makeButton(kindRow, "InvokeServer", "ghost")
        invokeBtn.Size = UDim2.new(0.48, 0, 1, 0)
        invokeBtn.Position = UDim2.new(0.52, 0, 0, 0)
        local function refreshKind()
            fireBtn.BackgroundColor3 = Config.RemoteKind ~= "InvokeServer" and Theme.Accent or Theme.Field
            invokeBtn.BackgroundColor3 = Config.RemoteKind == "InvokeServer" and Theme.Accent or Theme.Field
        end
        fireBtn.MouseButton1Click:Connect(function() Config.RemoteKind = "FireServer"; refreshKind() end)
        invokeBtn.MouseButton1Click:Connect(function() Config.RemoteKind = "InvokeServer"; refreshKind() end)
        refreshKind()

        makeLabel(p, "Arguman sekli", 12, Theme.SubText)
        local argRow = Instance.new("Frame")
        argRow.BackgroundTransparency = 1
        argRow.Size = UDim2.new(1, 0, 0, 32)
        argRow.Parent = p
        local singleBtn = makeButton(argRow, "Tek kod")
        singleBtn.Size = UDim2.new(0.48, 0, 1, 0)
        local tableBtn = makeButton(argRow, "Tablo {Key=kod}", "ghost")
        tableBtn.Size = UDim2.new(0.48, 0, 1, 0)
        tableBtn.Position = UDim2.new(0.52, 0, 0, 0)
        local function refreshArgMode()
            singleBtn.BackgroundColor3 = Config.ArgsMode == "single" and Theme.Accent or Theme.Field
            tableBtn.BackgroundColor3 = Config.ArgsMode == "table" and Theme.Accent or Theme.Field
        end
        singleBtn.MouseButton1Click:Connect(function() Config.ArgsMode = "single"; refreshArgMode() end)
        tableBtn.MouseButton1Click:Connect(function() Config.ArgsMode = "table"; refreshArgMode() end)
        refreshArgMode()

        local keyBox = makeTextbox(p, "Tablo anahtar adi (orn: Code)", Config.ArgKey)
        keyBox:GetPropertyChangedSignal("Text"):Connect(function() Config.ArgKey = keyBox.Text end)

        makeToggleRow(p, "Hizli Mod (bekleme ~0.05s'ye duser)", Config.FastMode, function(v)
            Config.FastMode = v
        end)

        local btnRow = Instance.new("Frame")
        btnRow.BackgroundTransparency = 1
        btnRow.Size = UDim2.new(1, 0, 0, 32)
        btnRow.Parent = p
        local startBtn = makeButton(btnRow, "Auto Redeem Baslat")
        startBtn.Size = UDim2.new(0.48, 0, 1, 0)
        local stopBtn = makeButton(btnRow, "Durdur", "ghost")
        stopBtn.Size = UDim2.new(0.48, 0, 1, 0)
        stopBtn.Position = UDim2.new(0.52, 0, 0, 0)
        startBtn.MouseButton1Click:Connect(function() startRedeem(); setButtonState(startBtn, Running.Redeem) end)
        stopBtn.MouseButton1Click:Connect(function() stopRedeem(); setButtonState(startBtn, Running.Redeem) end)
    end

    -- Log paneli
    panels.Log = newScrollPanel()
    local logLines = {}
    do
        local p = panels.Log
        onLog(function(msg)
            table.insert(logLines, msg)
            if #logLines > 200 then table.remove(logLines, 1) end
            local lbl = Instance.new("TextLabel")
            lbl.BackgroundTransparency = 1
            lbl.Text = msg
            lbl.TextColor3 = Theme.SubText
            lbl.Font = Enum.Font.Code
            lbl.TextSize = 12
            lbl.TextWrapped = true
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.AutomaticSize = Enum.AutomaticSize.Y
            lbl.Size = UDim2.new(1, 0, 0, 0)
            lbl.Parent = p
            task.wait()
            p.CanvasPosition = Vector2.new(0, math.huge)
        end)
    end

    -- ---- Tab/Layout switching ----
    local tabButtons = {}
    local function showTab(name)
        for n, panel in pairs(panels) do
            panel.Visible = (n == name)
        end
        for n, btn in pairs(tabButtons) do
            btn.BackgroundColor3 = (n == name) and Theme.Accent or Theme.Field
        end
    end

    local layoutSets = {
        [2] = { {"Ayarlar", "Capture"}, {"Kayit", "Log"} }, -- 2 parca: ayarlari birlestiriyoruz
        [3] = { {"Yakala/Dinle", "Capture"}, {"Redeem", "Redeem"}, {"Kayit", "Log"} },
        [4] = { {"Capture", "Capture"}, {"Dinleme", "Listener"}, {"Redeem", "Redeem"}, {"Kayit", "Log"} },
    }

    local function applyLayout(n)
        for _, child in ipairs(tabBar:GetChildren()) do
            if child:IsA("TextButton") then child:Destroy() end
        end
        tabButtons = {}
        local set = layoutSets[n]
        for i, def in ipairs(set) do
            local label, panelKey = def[1], def[2]
            local btn = Instance.new("TextButton")
            btn.AutoButtonColor = false
            btn.Text = label
            btn.Font = Enum.Font.GothamBold
            btn.TextSize = 12
            btn.TextColor3 = Theme.Text
            btn.BackgroundColor3 = Theme.Field
            btn.Size = UDim2.new(1 / #set, -5, 1, 0)
            btn.Parent = tabBar
            corner(btn, 8)
            tabButtons[panelKey] = btn
            btn.MouseButton1Click:Connect(function() showTab(panelKey) end)
            if i == 1 then
                task.defer(showTab, panelKey)
            end
        end
    end

    for _, child in ipairs(layoutBar:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
    local layoutButtons = {}
    for _, n in ipairs({2, 3, 4}) do
        local btn = Instance.new("TextButton")
        btn.AutoButtonColor = false
        btn.Text = n .. " Parca"
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 12
        btn.TextColor3 = Theme.Text
        btn.BackgroundColor3 = Theme.Field
        btn.Size = UDim2.new(1 / 3, -4, 1, 0)
        btn.Parent = layoutBar
        corner(btn, 8)
        layoutButtons[n] = btn
        btn.MouseButton1Click:Connect(function()
            for _, b in pairs(layoutButtons) do b.BackgroundColor3 = Theme.Field end
            btn.BackgroundColor3 = Theme.Accent2
            applyLayout(n)
        end)
    end
    layoutButtons[3].BackgroundColor3 = Theme.Accent2
    applyLayout(3)

    log("Arayuz acildi. 2/3/4 parca secimi yukarida, sekmeler altinda.")
end

buildGui()
