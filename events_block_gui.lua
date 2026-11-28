-- Events Blocker (extracted standalone)
-- Usage:
--   local EventsBlocker = loadstring(...)()   -- or paste this file directly
--   EventsBlocker.Block()     -- blocks events / fx / looped sounds
--   EventsBlocker.Unblock()   -- restores everything
--   EventsBlocker.IsBlocked() -- true / false
--   EventsBlocker.ready, EventsBlocker.why

local ReplicatedStorage = (cloneref or function(x) return x end)(game:GetService("ReplicatedStorage"))
local sliced85 = ReplicatedStorage
local tbl20

tbl20 = {
	ready = false,
	why = "EventController unavailable",
	IsBlocked = function()
		return false
	end,
}
do
	local function slicedfn53(arg)
		local sliced110 = sliced85:FindFirstChild("Controllers")
		sliced110 = sliced110 and sliced110:FindFirstChild(arg, true)
		if not (sliced110 and sliced110:IsA("ModuleScript")) then
			return nil
		end
		local ok, result = pcall(require, sliced110)
		if ok and type(result) == "table" then
			return result
		end
	end
	local EventController = slicedfn53("EventController")
	local EffectController = slicedfn53("EffectController")
	local flag23 = EventController and type(EventController.Events) == "table"
	if flag23 then
		local sliced110 = "function"
		flag23 = type(EventController.Execute) == sliced110
	end
	if not flag23 then
		tbl20.why = "EventController missing Events/Execute"
	else
		local brainrotEventTool, sliced110, slicedfn54, slicedfn55, slicedfn56, slicedfn57, slicedfn58
		do
			do
				brainrotEventTool = _G.__BrainrotEventTool
				if not brainrotEventTool then
					brainrotEventTool = {}
					_G.__BrainrotEventTool = brainrotEventTool
				end
				brainrotEventTool.origExecute = brainrotEventTool.origExecute or EventController.Execute
				brainrotEventTool.origGetActive = brainrotEventTool.origGetActive or EventController.GetActiveEvents
				if EffectController then
					brainrotEventTool.origRun = brainrotEventTool.origRun or EffectController.Run
				end
				brainrotEventTool.fakes = brainrotEventTool.fakes or {}
				brainrotEventTool.capture = brainrotEventTool.capture or {}
				brainrotEventTool.spawned = brainrotEventTool.spawned or {}
				brainrotEventTool.clearedAttrs = brainrotEventTool.clearedAttrs or {}
				brainrotEventTool.stashed = brainrotEventTool.stashed or {}
				if brainrotEventTool.blocked == nil then
					brainrotEventTool.blocked = false
				end
				tbl20.S = brainrotEventTool
				tbl20.IsBlocked = function()
					return brainrotEventTool.blocked and true or false
				end
				sliced110 = nil
				do
					local getupvalue_ = debug and debug.getupvalue
					if getupvalue_ then
						local ok, result = pcall(getupvalue_, brainrotEventTool.origExecute, 5)
						if ok and type(result) == "table" then
							sliced110 = result
						end
					end
				end
			end
			if not brainrotEventTool.shimmed then
				EventController.GetActiveEvents = function(arg)
					local tbl23 = {}
					if not brainrotEventTool.blocked then
						local ok, result = pcall(brainrotEventTool.origGetActive, arg)
						if ok and type(result) == "table" then
							for _, sliced112 in pairs(result) do
								tbl23[#tbl23 + 1] = sliced112
							end
						end
					end
					for _, fake in pairs(brainrotEventTool.fakes) do
						tbl23[#tbl23 + 1] = fake
					end
					return tbl23
				end
				brainrotEventTool.shimmed = true
			end
			slicedfn54 = function()
				local sliced111 = slicedfn53("LightingController")
				if sliced111 and type(sliced111.Update) == "function" then
					pcall(function()
						sliced111:Update()
					end)
				end
				local SoundController = slicedfn53("SoundController")
				local flag24
				if SoundController then
					local sliced112 = "function"
					flag24 = type(SoundController.UpdateOST) == sliced112
				else
					flag24 = SoundController
				end
				if flag24 then
					pcall(function()
						SoundController:UpdateOST()
					end)
				end
			end
			slicedfn55 = function(arg)
				return arg:IsA("Sky") or arg:IsA("Atmosphere") or arg:IsA("Clouds") or arg:IsA("PostEffect")
			end
			slicedfn56 = function()
				local flag24 = EffectController
				if EffectController then
					local sliced111 = "table"
					flag24 = type(EffectController.ActiveEffects) == sliced111
				end
				if not flag24 then
					return 0
				end
				local tbl23 = {}
				for k in pairs(EffectController.ActiveEffects) do
					tbl23[#tbl23 + 1] = k
				end
				for _, sliced111 in ipairs(tbl23) do
					local sliced112 = "table"
					local flag25 = type(EffectController.Effects) == sliced112 and EffectController.Effects[sliced111] or nil
					EffectController.ActiveEffects[sliced111] = nil
					if type(flag25) == "table" then
						local sliced113 = "function"
						if type(flag25.OnUpdate) == sliced113 then
							pcall(function()
								flag25:OnUpdate()
							end)
						end
						if type(flag25.OnStop) == "function" then
							pcall(function()
								flag25:OnStop()
							end)
						end
					end
				end
				return #tbl23
			end
			do
				local tbl23 = {
					EventsLoaded = true,
					NextCrystalEvent = true,
					CrystalEventLastTime = true,
					SantaMerchantStockId = true,
					SantaMerchantNextStockId = true,
					FuseMachineLuck = true,
					FuseMachineLuckTimer = true,
				}
				local tbl24 = {
					"AyMiGatitoEvent",
					"ChicleteiraBicicleteiraEvent",
					"EasterEvent",
					"ExtinctEvent",
					"IndonesiaEvent",
					"MeowlEvent",
					"MexicoEvent",
					"RipMyGrannyEvent",
					"SkibidiEvent",
					"StPatricksEvent",
					"StrawberryEvent",
					"TrickOrTreatEvent",
					"ValentinesEvent",
					"YinYangEvent",
					"WitchingHourEvent",
				}
				local tbl25 = {
					"Lighting",
					"WallRecolor",
					"Atmosphere",
				}
				slicedfn57 = function()
					if not (EffectController and type(EffectController.Effects) == "table") then
						return
					end
					for _, sliced111 in ipairs(tbl25) do
						local sliced112 = EffectController.Effects[sliced111]
						local flag24
						if sliced112 then
							local sliced113 = "function"
							flag24 = type(sliced112.OnUpdate) == sliced113
						else
							flag24 = sliced112
						end
						if flag24 then
							pcall(function()
								sliced112:OnUpdate()
							end)
						end
					end
				end
				slicedfn58 = function()
					local tbl26 = {}
					for _, sliced111 in ipairs(tbl24) do
						tbl26[sliced111] = true
					end
					local sliced111 = 0
					for k, sliced112 in pairs(sliced85:GetAttributes()) do
						local sliced113 = "string"
						local flag24 = type(k) == sliced113 and sliced112 == true and not tbl23[k]
						local pos
						if flag24 then
							pos = tbl26[k] or k:find("Event") or k:find("Phase") or k:find("Hour")
						else
							pos = flag24
						end
						if pos then
							pcall(function()
								sliced85:SetAttribute(k, nil)
							end)
							brainrotEventTool.clearedAttrs[k] = true
							sliced111 += 1
						end
					end
					slicedfn57()
					return sliced111
				end
			end
		end
		do
			local function slicedfn59()
				local slicedn35 = 0
				for k in pairs(brainrotEventTool.clearedAttrs) do
					pcall(function()
						sliced85:SetAttribute(k, true)
					end)
					slicedn35 += 1
				end
				table.clear(brainrotEventTool.clearedAttrs)
				slicedfn57()
				return slicedn35
			end
			local function slicedfn60()
				local slicedn35 = 0
				for _, descendant in ipairs(workspace:GetDescendants()) do
					if descendant:IsA("Sound") and descendant.Playing and descendant.Looped then
						pcall(function()
							descendant:Stop()
						end)
						slicedn35 += 1
					end
				end
				return slicedn35
			end
			local function slicedfn61()
				local slicedn35 = 0
				for k, sliced111 in pairs(brainrotEventTool.stashed) do
					if typeof(k) == "Instance" then
						pcall(function()
							k.Parent = sliced111
						end)
						slicedn35 += 1
					end
					brainrotEventTool.stashed[k] = nil
				end
				return slicedn35
			end
			local function slicedfn62()
				local effects = _G.Effects
				if type(effects) == "table" and type(effects.Block) == "function" and type(effects.Unblock) == "function" then
					return effects
				end
			end
			tbl20.Block = function()
				local sliced111 = slicedfn62()
				if sliced111 then
					sliced111.Block()
					brainrotEventTool.blocked = true
					return true, "blocked (effects panel)"
				end
				local slicedn35 = 0
				for k, event in pairs(EventController.Events) do
					if type(event) == "table" and rawget(event, "Active") then
						if not (type(EventController.Cancel) == "function" and pcall(function()
							return EventController:Cancel(k)
						end)) then
							rawset(event, "Active", false)
							rawset(event, "__started", false)
						end
						slicedn35 += 1
					end
				end
				local sliced112 = slicedfn56()
				for k, sliced113 in pairs(brainrotEventTool.capture) do
					local flag24 = type(sliced113) == "table"
					if flag24 then
						local sliced114 = "table"
						flag24 = type(sliced113.caught) == sliced114
					end
					if flag24 then
						for k2 in pairs(sliced113.caught) do
							local sliced114 = "Instance"
							if typeof(k2) == sliced114 and k2.Parent and not slicedfn55(k2) then
								pcall(function()
									k2:Destroy()
								end)
							end
						end
					end
					brainrotEventTool.capture[k] = nil
				end
				table.clear(brainrotEventTool.spawned)
				table.clear(brainrotEventTool.fakes)
				if sliced110 then
					for k, sliced113 in pairs(sliced110) do
						local sliced114 = "table"
						if type(sliced113) == sliced114 then
							for _, sliced115 in ipairs(sliced113) do
								if typeof(sliced115) == "Instance" and not slicedfn55(sliced115) then
									pcall(function()
										sliced115:Destroy()
									end)
								end
							end
						end
						sliced110[k] = nil
					end
				end
				EventController.Execute = function()
					return false
				end
				if EffectController then
					EffectController.Run = function()
						return false, false
					end
				end
				brainrotEventTool.blocked = true
				slicedfn54()
				slicedfn58()
				local sliced113 = slicedfn60()
				return true, ("blocked %d event(s), %d fx, %d sound(s)"):format(slicedn35, sliced112, sliced113)
			end
			tbl20.Unblock = function()
				local sliced111 = slicedfn62()
				if sliced111 then
					sliced111.Unblock()
					brainrotEventTool.blocked = false
					return true, "unblocked (effects panel)"
				end
				EventController.Execute = brainrotEventTool.origExecute
				if EffectController and brainrotEventTool.origRun then
					EffectController.Run = brainrotEventTool.origRun
				end
				brainrotEventTool.blocked = false
				local sliced112 = slicedfn59()
				local sliced113 = slicedfn61()
				slicedfn54()
				return true, ("unblocked - %d flag(s), %d model(s) restored"):format(sliced112, sliced113)
			end
		end
		tbl20.ready = true
		tbl20.why = nil
	end
end

-- ================= GUI =================
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local parent = (gethui and gethui()) or Players.LocalPlayer:WaitForChild("PlayerGui")
local old = parent:FindFirstChild("EventsBlockGui")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "EventsBlockGui"
gui.ResetOnSpawn = false
gui.Parent = parent

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(110, 62)
frame.Position = UDim2.new(0, 20, 0.5, -31)
frame.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
frame.BorderSizePixel = 0
frame.Active = true
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 8)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 16)
title.BackgroundTransparency = 1
title.Text = "EVENTS"
title.Font = Enum.Font.GothamBold
title.TextSize = 10
title.TextColor3 = Color3.fromRGB(230, 230, 235)
title.Parent = frame

local button = Instance.new("TextButton")
button.Size = UDim2.new(1, -12, 0, 24)
button.Position = UDim2.fromOffset(6, 18)
button.BorderSizePixel = 0
button.Font = Enum.Font.GothamBold
button.TextSize = 11
button.TextColor3 = Color3.new(1, 1, 1)
button.AutoButtonColor = false
button.Parent = frame
Instance.new("UICorner", button).CornerRadius = UDim.new(0, 6)

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -12, 0, 14)
status.Position = UDim2.fromOffset(6, 44)
status.BackgroundTransparency = 1
status.Font = Enum.Font.Gotham
status.TextSize = 9
status.TextColor3 = Color3.fromRGB(150, 150, 160)
status.TextXAlignment = Enum.TextXAlignment.Left
status.TextTruncate = Enum.TextTruncate.AtEnd
status.Parent = frame

button.Text = "BLOCK"
button.BackgroundColor3 = Color3.fromRGB(170, 55, 55)

if not tbl20.ready then
	status.Text = tostring(tbl20.why)
end

button.MouseButton1Click:Connect(function()
	if not tbl20.ready then
		status.Text = tostring(tbl20.why)
		return
	end
	local ok, success, msg = pcall(tbl20.Block)
	if ok then
		status.Text = tostring(msg or "blocked")
		button.Text = "BLOCKED"
		TweenService:Create(button, TweenInfo.new(0.15), {
			BackgroundColor3 = Color3.fromRGB(46, 160, 90),
		}):Play()
	else
		status.Text = tostring(success)
	end
end)

-- sürükleme (başlıktan tut, sürükle)
do
	local dragging, startPos, startInput
	title.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging, startPos, startInput = true, frame.Position, i.Position
		end
	end)
	UserInputService.InputChanged:Connect(function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = i.Position - startInput
			frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
	UserInputService.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)
end

return tbl20
