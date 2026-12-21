--[[
	Saiko's Audio Logger
	Updated from Edge's Audio Logger with full path logging, ID-only copying,
	isolated preview playback, [Boombox] ancestor + workspace + player check, and refined UI styling.
]]

local Players = game:GetService("Players")
local MarketplaceService = game:GetService("MarketplaceService")
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

task.wait(0.2)

local function getGuiParent()
	if type(gethui) == "function" then
		local ok, res = pcall(gethui)
		if ok and res then
			return res
		end
	end
	local ok, core = pcall(function()
		return game:GetService("CoreGui")
	end)
	if ok and core then
		return core
	end
	local plr = Players.LocalPlayer
	return plr and plr:WaitForChild("PlayerGui")
end

local function round(inst, radius)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, radius or 6)
	c.Parent = inst
	return c
end

local function stroke(inst, color, transparency, thickness)
	local s = Instance.new("UIStroke")
	s.Color = color or Color3.fromRGB(95, 95, 105)
	s.Transparency = transparency or 0.55
	s.Thickness = thickness or 1
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Parent = inst
	return s
end

local function notify(text)
	pcall(function()
		StarterGui:SetCore("SendNotification", {
			Title = "Saiko's Audio Logger",
			Text = tostring(text),
			Icon = "http://www.roblox.com/asset/?id=176572847",
			Duration = 4,
		})
	end)
end

local function extractNumericId(soundId)
	local str = tostring(soundId or "")
	local hashMatch = string.match(str, "&0?hash=([^&]+)")
	if hashMatch then
		local digits = string.match(hashMatch, "%d+")
		return digits or hashMatch
	end
	local digits = string.match(str, "%d+")
	if digits then
		return digits
	end
	local cleaned = string.gsub(str, "^rbxassetid://", "")
	return cleaned
end

local function getFullPath(instance)
	local ok, fullName = pcall(function()
		return instance:GetFullName()
	end)
	if ok and fullName then
		return fullName
	end
	return tostring(instance.Name)
end

local function isFromBoombox(instance)
	if not instance then
		return false
	end

	local okDesc, inWorkspace = pcall(function()
		return instance:IsDescendantOf(workspace)
	end)
	if not okDesc or not inWorkspace then
		return false
	end

	local playerNames = {}
	for _, plr in ipairs(Players:GetPlayers()) do
		playerNames[string.lower(plr.Name)] = true
		if plr.DisplayName and plr.DisplayName ~= "" then
			playerNames[string.lower(plr.DisplayName)] = true
		end
	end

	local hasBoomboxAncestor = false
	local hasPlayerAncestor = false

	local current = instance.Parent
	while current and current ~= game and current ~= workspace do
		local lowerName = string.lower(tostring(current.Name))
		if string.find(lowerName, "boombox", 1, true) then
			hasBoomboxAncestor = true
		end
		if playerNames[lowerName] then
			hasPlayerAncestor = true
		end
		current = current.Parent
	end

	return hasBoomboxAncestor and hasPlayerAncestor
end

----------------------------------------------------------------------
-- UI Construction
----------------------------------------------------------------------

local AL = Instance.new("ScreenGui")
AL.Name = "SaikosAudioLogger"
AL.ResetOnSpawn = false
AL.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
AL.Parent = getGuiParent()

local PopupFrame = Instance.new("Frame")
PopupFrame.Name = "PopupFrame"
PopupFrame.Parent = AL
PopupFrame.Active = true
PopupFrame.BackgroundColor3 = Color3.fromRGB(28, 30, 36)
PopupFrame.BorderSizePixel = 0
PopupFrame.Position = UDim2.new(0.5, -210, 0.5, -145)
PopupFrame.Size = UDim2.new(0, 420, 0, 20)
PopupFrame.ZIndex = 2
round(PopupFrame, 8)
stroke(PopupFrame, Color3.fromRGB(110, 120, 145), 0.5, 1)

local PopupFrame_2 = Instance.new("Frame")
PopupFrame_2.Name = "PopupFrame"
PopupFrame_2.Parent = PopupFrame
PopupFrame_2.BackgroundColor3 = Color3.fromRGB(36, 39, 47)
PopupFrame_2.BorderSizePixel = 0
PopupFrame_2.ClipsDescendants = true
PopupFrame_2.Size = UDim2.new(0, 420, 0, 290)
round(PopupFrame_2, 8)
stroke(PopupFrame_2, Color3.fromRGB(110, 120, 145), 0.6, 1)

local Loadbar = Instance.new("TextButton")
Loadbar.Name = "Loadbar"
Loadbar.Parent = PopupFrame_2
Loadbar.BackgroundColor3 = Color3.fromRGB(46, 160, 67)
Loadbar.BorderSizePixel = 0
Loadbar.Size = UDim2.new(0, 0, 0, 24)
Loadbar.Visible = false
Loadbar.ZIndex = 20
Loadbar.Font = Enum.Font.SourceSansBold
Loadbar.Text = ""
Loadbar.TextSize = 14

local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Parent = PopupFrame_2
Title.BackgroundColor3 = Color3.fromRGB(24, 26, 32)
Title.BackgroundTransparency = 0.25
Title.Position = UDim2.new(0, 0, 0, 0)
Title.Size = UDim2.new(1, 0, 0, 24)
Title.ZIndex = 2
Title.Font = Enum.Font.SourceSansBold
Title.Text = "Saiko's Audio Logger"
Title.TextColor3 = Color3.fromRGB(240, 243, 248)
Title.TextSize = 14

local Close = Instance.new("TextButton")
Close.Name = "Close"
Close.Parent = PopupFrame_2
Close.BackgroundColor3 = Color3.fromRGB(185, 55, 62)
Close.Position = UDim2.new(0, 4, 0, 3)
Close.Size = UDim2.new(0, 18, 0, 18)
Close.ZIndex = 4
Close.Font = Enum.Font.SourceSansBold
Close.Text = "X"
Close.TextColor3 = Color3.fromRGB(255, 255, 255)
Close.TextSize = 13
round(Close, 4)

local Minimize = Instance.new("TextButton")
Minimize.Name = "Minimize"
Minimize.Parent = PopupFrame_2
Minimize.BackgroundColor3 = Color3.fromRGB(60, 65, 78)
Minimize.Position = UDim2.new(0, 26, 0, 3)
Minimize.Size = UDim2.new(0, 18, 0, 18)
Minimize.ZIndex = 4
Minimize.Font = Enum.Font.SourceSansBold
Minimize.Text = "_"
Minimize.TextColor3 = Color3.fromRGB(235, 238, 245)
Minimize.TextSize = 13
round(Minimize, 4)

local FilterBox = Instance.new("TextBox")
FilterBox.Name = "FilterBox"
FilterBox.Parent = PopupFrame_2
FilterBox.BackgroundColor3 = Color3.fromRGB(26, 28, 34)
FilterBox.Position = UDim2.new(0, 6, 0, 28)
FilterBox.Size = UDim2.new(0, 314, 0, 22)
FilterBox.ClearTextOnFocus = false
FilterBox.Font = Enum.Font.SourceSans
FilterBox.PlaceholderText = "Filter by name, path, ID, or boombox..."
FilterBox.PlaceholderColor3 = Color3.fromRGB(135, 142, 158)
FilterBox.Text = ""
FilterBox.TextColor3 = Color3.fromRGB(235, 238, 245)
FilterBox.TextSize = 13
FilterBox.TextXAlignment = Enum.TextXAlignment.Left
round(FilterBox, 5)
stroke(FilterBox, Color3.fromRGB(95, 102, 122), 0.65, 1)

local Logs = Instance.new("ScrollingFrame")
Logs.Name = "Logs"
Logs.Parent = PopupFrame_2
Logs.BackgroundColor3 = Color3.fromRGB(45, 49, 59)
Logs.Position = UDim2.new(0, 6, 0, 54)
Logs.Size = UDim2.new(0, 314, 0, 230)
Logs.BottomImage = "rbxasset://textures/blackBkg_square.png"
Logs.CanvasSize = UDim2.new(0, 0, 0, 0)
Logs.MidImage = "rbxasset://textures/blackBkg_square.png"
Logs.ScrollBarThickness = 6
Logs.TopImage = "rbxasset://textures/blackBkg_square.png"
round(Logs, 6)
stroke(Logs, Color3.fromRGB(95, 102, 122), 0.65, 1)

local function makeSideButton(name, yPos, text, bgColor)
	local btn = Instance.new("TextButton")
	btn.Name = name
	btn.Parent = PopupFrame_2
	btn.BackgroundColor3 = bgColor or Color3.fromRGB(56, 61, 74)
	btn.Position = UDim2.new(0, 326, 0, yPos)
	btn.Size = UDim2.new(0, 88, 0, 20)
	btn.Font = Enum.Font.SourceSansSemibold
	btn.Text = text
	btn.TextColor3 = Color3.fromRGB(238, 241, 247)
	btn.TextSize = 13
	round(btn, 5)
	stroke(btn, Color3.fromRGB(110, 118, 140), 0.65, 1)
	return btn
end

local function makeSideLabel(name, yPos, text)
	local lbl = Instance.new("TextLabel")
	lbl.Name = name
	lbl.Parent = PopupFrame_2
	lbl.BackgroundTransparency = 1
	lbl.Position = UDim2.new(0, 326, 0, yPos)
	lbl.Size = UDim2.new(0, 88, 0, 18)
	lbl.Font = Enum.Font.SourceSansBold
	lbl.Text = text
	lbl.TextColor3 = Color3.fromRGB(165, 175, 198)
	lbl.TextSize = 13
	return lbl
end

local Settings = makeSideLabel("Settings", 26, "Actions:")
local SS = makeSideButton("SS", 45, "Save Selected")
local SA = makeSideButton("SA", 67, "Save All")
local ClrS = makeSideButton("ClrS", 89, "Clr Selected")
local Clr = makeSideButton("Clr", 111, "Clr Unselected")

local Scan = makeSideLabel("Scan", 134, "Scan Scope:")
local WorkspaceBtn = makeSideButton("Workspace", 153, "Workspace")
local LightingBtn = makeSideButton("Lighting", 175, "Lighting")
local SoundSBtn = makeSideButton("SoundS", 197, "SoundService")
local AllBtn = makeSideButton("All", 219, "Game")
local AutoScanBtn = makeSideButton("AutoScan", 241, "Auto Scan: OFF", Color3.fromRGB(52, 58, 72))

local Store = Instance.new("TextButton")
Store.Name = "Store"
Store.Parent = PopupFrame_2
Store.BackgroundColor3 = Color3.fromRGB(25, 27, 32)
Store.BackgroundTransparency = 0.25
Store.Position = UDim2.new(0, 6, 0, 54)
Store.Size = UDim2.new(0, 314, 0, 230)
Store.Visible = false
Store.ZIndex = 12
Store.Font = Enum.Font.Code
Store.Text = ""
Store.TextColor3 = Color3.fromRGB(230, 235, 245)
Store.TextSize = 12
Store.TextWrapped = true
round(Store, 6)

local Info = Instance.new("ScrollingFrame")
Info.Name = "Info"
Info.Parent = PopupFrame_2
Info.BackgroundColor3 = Color3.fromRGB(30, 33, 41)
Info.Position = UDim2.new(0, 6, 0, 54)
Info.Size = UDim2.new(0, 314, 0, 230)
Info.Visible = false
Info.ZIndex = 10
Info.CanvasSize = UDim2.new(0, 0, 0, 0)
Info.ScrollBarThickness = 5
round(Info, 6)
stroke(Info, Color3.fromRGB(120, 130, 155), 0.45, 1)

local Close_2 = Instance.new("TextButton")
Close_2.Name = "Close"
Close_2.Parent = Info
Close_2.BackgroundColor3 = Color3.fromRGB(185, 55, 62)
Close_2.Position = UDim2.new(0, 6, 0, 6)
Close_2.Size = UDim2.new(0, 22, 0, 20)
Close_2.ZIndex = 11
Close_2.Font = Enum.Font.SourceSansBold
Close_2.Text = "X"
Close_2.TextColor3 = Color3.fromRGB(255, 255, 255)
Close_2.TextSize = 13
round(Close_2, 4)

local Copy = Instance.new("TextButton")
Copy.Name = "Copy"
Copy.Parent = Info
Copy.BackgroundColor3 = Color3.fromRGB(64, 115, 205)
Copy.Position = UDim2.new(0, 34, 0, 6)
Copy.Size = UDim2.new(0, 68, 0, 20)
Copy.ZIndex = 11
Copy.Font = Enum.Font.SourceSansBold
Copy.Text = "Copy ID"
Copy.TextColor3 = Color3.fromRGB(255, 255, 255)
Copy.TextSize = 13
round(Copy, 4)

local Listen = Instance.new("TextButton")
Listen.Name = "Listen"
Listen.Parent = Info
Listen.BackgroundColor3 = Color3.fromRGB(52, 145, 88)
Listen.Position = UDim2.new(0, 108, 0, 6)
Listen.Size = UDim2.new(0, 64, 0, 20)
Listen.ZIndex = 11
Listen.Font = Enum.Font.SourceSansBold
Listen.Text = "Listen"
Listen.TextColor3 = Color3.fromRGB(255, 255, 255)
Listen.TextSize = 13
round(Listen, 4)

local BoomboxInfoBadge = Instance.new("TextLabel")
BoomboxInfoBadge.Name = "BoomboxBadge"
BoomboxInfoBadge.Parent = Info
BoomboxInfoBadge.BackgroundColor3 = Color3.fromRGB(217, 119, 6)
BoomboxInfoBadge.Position = UDim2.new(0, 178, 0, 6)
BoomboxInfoBadge.Size = UDim2.new(0, 66, 0, 20)
BoomboxInfoBadge.Visible = false
BoomboxInfoBadge.ZIndex = 11
BoomboxInfoBadge.Font = Enum.Font.SourceSansBold
BoomboxInfoBadge.Text = "[Boombox]"
BoomboxInfoBadge.TextColor3 = Color3.fromRGB(255, 255, 255)
BoomboxInfoBadge.TextSize = 12
round(BoomboxInfoBadge, 4)

local InfoText = Instance.new("TextLabel")
InfoText.Name = "InfoText"
InfoText.Parent = Info
InfoText.BackgroundTransparency = 1
InfoText.Position = UDim2.new(0, 8, 0, 32)
InfoText.Size = UDim2.new(1, -16, 0, 0)
InfoText.AutomaticSize = Enum.AutomaticSize.Y
InfoText.ZIndex = 11
InfoText.Font = Enum.Font.SourceSans
InfoText.Text = ""
InfoText.TextColor3 = Color3.fromRGB(238, 241, 247)
InfoText.TextSize = 13
InfoText.TextWrapped = true
InfoText.TextXAlignment = Enum.TextXAlignment.Left
InfoText.TextYAlignment = Enum.TextYAlignment.Top

local Audio = Instance.new("Frame")
Audio.Name = "Audio"
Audio.Parent = PopupFrame_2
Audio.BackgroundColor3 = Color3.fromRGB(54, 59, 72)
Audio.Size = UDim2.new(1, -10, 0, 22)
Audio.Visible = false
round(Audio, 4)

local SelectBtn = Instance.new("ImageButton")
SelectBtn.Name = "SelectBtn"
SelectBtn.Parent = Audio
SelectBtn.BackgroundColor3 = Color3.fromRGB(80, 145, 245)
SelectBtn.BackgroundTransparency = 1
SelectBtn.Position = UDim2.new(0, 3, 0, 3)
SelectBtn.Size = UDim2.new(0, 16, 0, 16)
SelectBtn.Image = "rbxassetid://64942289"
round(SelectBtn, 3)
stroke(SelectBtn, Color3.fromRGB(140, 150, 175), 0.4, 1)

local RowNameLabel = Instance.new("TextLabel")
RowNameLabel.Name = "NameLabel"
RowNameLabel.Parent = Audio
RowNameLabel.BackgroundTransparency = 1
RowNameLabel.Position = UDim2.new(0, 23, 0, 0)
RowNameLabel.Size = UDim2.new(1, -92, 1, 0)
RowNameLabel.Font = Enum.Font.SourceSansSemibold
RowNameLabel.Text = "Loading..."
RowNameLabel.TextColor3 = Color3.fromRGB(238, 241, 247)
RowNameLabel.TextSize = 13
RowNameLabel.TextXAlignment = Enum.TextXAlignment.Left
RowNameLabel.TextTruncate = Enum.TextTruncate.AtEnd

local BoomboxTag = Instance.new("TextLabel")
BoomboxTag.Name = "BoomboxTag"
BoomboxTag.Parent = Audio
BoomboxTag.BackgroundColor3 = Color3.fromRGB(217, 119, 6)
BoomboxTag.AnchorPoint = Vector2.new(1, 0.5)
BoomboxTag.Position = UDim2.new(1, -24, 0.5, 0)
BoomboxTag.Size = UDim2.new(0, 58, 0, 16)
BoomboxTag.Visible = false
BoomboxTag.Font = Enum.Font.SourceSansBold
BoomboxTag.Text = "[Boombox]"
BoomboxTag.TextColor3 = Color3.fromRGB(255, 255, 255)
BoomboxTag.TextSize = 11
round(BoomboxTag, 3)

local InfoOpenBtn = Instance.new("TextButton")
InfoOpenBtn.Name = "InfoOpenBtn"
InfoOpenBtn.Parent = Audio
InfoOpenBtn.AnchorPoint = Vector2.new(1, 0.5)
InfoOpenBtn.Position = UDim2.new(1, -3, 0.5, 0)
InfoOpenBtn.Size = UDim2.new(0, 18, 0, 16)
InfoOpenBtn.BackgroundColor3 = Color3.fromRGB(72, 79, 98)
InfoOpenBtn.Font = Enum.Font.SourceSansBold
InfoOpenBtn.Text = ">"
InfoOpenBtn.TextColor3 = Color3.fromRGB(235, 238, 245)
InfoOpenBtn.TextSize = 12
round(InfoOpenBtn, 3)

local RowClickOverlay = Instance.new("TextButton")
RowClickOverlay.Name = "Click"
RowClickOverlay.Parent = Audio
RowClickOverlay.BackgroundTransparency = 1
RowClickOverlay.Position = UDim2.new(0, 22, 0, 0)
RowClickOverlay.Size = UDim2.new(1, -22, 1, 0)
RowClickOverlay.ZIndex = 2
RowClickOverlay.Text = ""

----------------------------------------------------------------------
-- State & Logic
----------------------------------------------------------------------

local GUI = PopupFrame_2
local ROW_STEP = 25

local ignore = {
	"rbxasset://sounds/action_get_up.mp3",
	"rbxasset://sounds/uuhhh.mp3",
	"rbxasset://sounds/action_falling.mp3",
	"rbxasset://sounds/action_jump.mp3",
	"rbxasset://sounds/action_jump_land.mp3",
	"rbxasset://sounds/impact_water.mp3",
	"rbxasset://sounds/action_swim.mp3",
	"rbxasset://sounds/action_footsteps_plastic.mp3",
}

local function matchesFilter(row)
	local query = string.lower(string.match(FilterBox.Text, "^%s*(.-)%s*$") or "")
	if query == "" then
		return true
	end
	local nameVal = row:FindFirstChild("NAME") and string.lower(tostring(row.NAME.Value)) or ""
	local pathVal = row:FindFirstChild("PATH") and string.lower(tostring(row.PATH.Value)) or ""
	local idVal = row:FindFirstChild("ID") and string.lower(tostring(row.ID.Value)) or ""
	local bbVal = (row:FindFirstChild("BOOMBOX") and row.BOOMBOX.Value) and "[boombox] boombox" or ""
	return string.find(nameVal, query, 1, true)
		or string.find(pathVal, query, 1, true)
		or string.find(idVal, query, 1, true)
		or string.find(bbVal, query, 1, true)
end

local function refreshlist()
	local currentY = 4
	for _, v in ipairs(Logs:GetChildren()) do
		if v:IsA("Frame") and v.Name ~= "UIListLayout" then
			if matchesFilter(v) then
				v.Visible = true
				v.Position = UDim2.new(0, 5, 0, currentY)
				currentY += ROW_STEP
			else
				v.Visible = false
			end
		end
	end
	Logs.CanvasSize = UDim2.new(0, 0, 0, math.max(currentY + 4, 0))
end

FilterBox:GetPropertyChangedSignal("Text"):Connect(refreshlist)

local function findInTable(tbl, val)
	for _, v in ipairs(tbl) do
		if v == val then
			return true
		end
	end
	return false
end

local function canWriteFile()
	return typeof(writefile) == "function"
end

local inspectedId = nil
local inspectedNumericId = nil

local function stopPreviewSound()
	local plr = Players.LocalPlayer
	local container = plr and plr:FindFirstChild("PlayerGui")
	if container then
		for _, child in ipairs(container:GetChildren()) do
			if child.Name == "SampleSound" then
				child:Destroy()
			end
		end
	end
	Listen.Text = "Listen"
	Listen.BackgroundColor3 = Color3.fromRGB(52, 145, 88)
end

local function openInfoForEntry(entryData)
	inspectedId = entryData.RawId
	inspectedNumericId = entryData.NumericId

	BoomboxInfoBadge.Visible = entryData.IsBoombox == true
	InfoText.Text = string.format(
		"Name: %s%s\n\nPath: %s\n\nNumeric ID (Copy): %s\n\nRaw SoundId: %s",
		entryData.AudioName,
		entryData.IsBoombox and " [Boombox]" or "",
		entryData.FullPath,
		entryData.NumericId,
		entryData.RawId
	)
	Info.Visible = true
	task.defer(function()
		Info.CanvasSize = UDim2.new(0, 0, 0, InfoText.AbsolutePosition.Y - Info.AbsolutePosition.Y + InfoText.TextBounds.Y + 16)
	end)
end

local function logSoundInstance(soundObj, autoScrollIfAtBottom)
	if not soundObj or not soundObj:IsA("Sound") then
		return
	end
	local rawId = tostring(soundObj.SoundId or "")
	if rawId == "" or findInTable(ignore, rawId) then
		return
	end
	if Logs:FindFirstChild(rawId) then
		return
	end

	local numericId = extractNumericId(rawId)
	if not numericId or numericId == "" then
		return
	end

	local fullPath = getFullPath(soundObj)
	local fromBoombox = isFromBoombox(soundObj)

	local newsound = Audio:Clone()
	newsound.Parent = Logs
	newsound.Name = rawId
	newsound.Visible = true

	local isHash = string.find(rawId, "&0?hash=") ~= nil
	local selBtn = newsound:FindFirstChild("SelectBtn")
	local nameLbl = newsound:FindFirstChild("NameLabel")
	local bbTag = newsound:FindFirstChild("BoomboxTag")
	local clickOverlay = newsound:FindFirstChild("Click")

	if isHash and selBtn then
		selBtn.Image = "rbxassetid://1453863294"
	end

	if bbTag then
		bbTag.Visible = fromBoombox
	end
	if nameLbl then
		nameLbl.Size = fromBoombox and UDim2.new(1, -152, 1, 0) or UDim2.new(1, -92, 1, 0)
		nameLbl.Text = soundObj.Name .. " (" .. fullPath .. ")"
	end

	local wasAtBottom = false
	if autoScrollIfAtBottom then
		wasAtBottom = Logs.CanvasPosition.Y >= math.max(Logs.CanvasSize.Y.Offset - Logs.AbsoluteSize.Y - 4, 0)
	end

	refreshlist()

	local audioname = soundObj.Name
	task.spawn(function()
		local onlyDigits = string.match(numericId, "^%d+$")
		if onlyDigits then
			local ok, info = pcall(function()
				return MarketplaceService:GetProductInfo(tonumber(onlyDigits))
			end)
			if ok and info and info.Name then
				audioname = tostring(info.Name)
			end
		end
		if newsound and newsound.Parent then
			local nVal = newsound:FindFirstChild("NAME")
			if nVal then
				nVal.Value = audioname
			end
			if nameLbl then
				nameLbl.Text = audioname .. "  •  " .. fullPath
			end
		end
	end)

	local function addMeta(name, val)
		local sv = Instance.new("StringValue")
		sv.Name = name
		sv.Value = tostring(val)
		sv.Parent = newsound
	end

	addMeta("ID", rawId)
	addMeta("NUMID", numericId)
	addMeta("NAME", audioname)
	addMeta("PATH", fullPath)

	local bbFlag = Instance.new("BoolValue")
	bbFlag.Name = "BOOMBOX"
	bbFlag.Value = fromBoombox
	bbFlag.Parent = newsound

	local soundselected = false
	if selBtn then
		selBtn.MouseButton1Click:Connect(function()
			if not Info.Visible then
				soundselected = not soundselected
				selBtn.BackgroundTransparency = soundselected and 0 or 1
			end
		end)
	end

	if clickOverlay then
		clickOverlay.MouseButton1Click:Connect(function()
			if not Info.Visible then
				openInfoForEntry({
					AudioName = audioname,
					FullPath = fullPath,
					NumericId = numericId,
					RawId = rawId,
					IsBoombox = fromBoombox,
				})
			end
		end)
	end

	if autoScrollIfAtBottom and wasAtBottom then
		Logs.CanvasPosition = Vector2.new(0, math.max(Logs.CanvasSize.Y.Offset - Logs.AbsoluteSize.Y, 0))
	end
end

local running = false

local function playLoadbar()
	Loadbar.Visible = true
	Loadbar.BackgroundTransparency = 0
	Loadbar.Size = UDim2.new(0, 0, 0, 24)
	Loadbar:TweenSize(UDim2.new(0, 360, 0, 24), "Out", "Quad", 0.35, true)
	task.wait(0.35)
end

local function finishLoadbar()
	for _ = 1, 10 do
		Loadbar.BackgroundTransparency = math.min(Loadbar.BackgroundTransparency + 0.1, 1)
		task.wait(0.04)
	end
	Loadbar.Visible = false
	Loadbar.BackgroundTransparency = 0
	Loadbar.Size = UDim2.new(0, 0, 0, 24)
end

local function serializeAudios(tbl)
	local lines = {}
	for i, item in ipairs(tbl) do
		table.insert(lines, string.format(
			"[%d] Name: %s%s | ID: %s | Path: %s",
			i,
			tostring(item.NAME),
			item.BOOMBOX and " [Boombox]" or "",
			tostring(item.ID),
			tostring(item.PATH)
		))
	end
	return table.concat(lines, "\r\n")
end

local function saveEntries(entries)
	if not canWriteFile() then
		notify("Exploit cannot writefile :(")
		return
	end
	if running then
		return
	end
	running = true
	playLoadbar()

	Store.Visible = true
	Store.Text = "Saving " .. tostring(#entries) .. " audio entries..."
	task.wait(0.15)

	local filenameIndex = 0
	while true do
		local exists = false
		pcall(function()
			if readfile("Audios" .. filenameIndex .. ".txt") then
				exists = true
			end
		end)
		if not exists then
			break
		end
		filenameIndex += 1
	end

	local outFile = "Audios" .. filenameIndex .. ".txt"
	writefile(outFile, serializeAudios(entries))

	Store.Visible = false
	Store.Text = ""
	finishLoadbar()
	running = false
	notify("Saved audios (" .. outFile .. ")")
end

SS.MouseButton1Click:Connect(function()
	local list = {}
	for _, child in ipairs(Logs:GetChildren()) do
		if child:IsA("Frame") and child.Name ~= "UIListLayout" then
			local selBtn = child:FindFirstChild("SelectBtn")
			if selBtn and selBtn.BackgroundTransparency == 0 then
				table.insert(list, {
					NAME = child:FindFirstChild("NAME") and child.NAME.Value or "Unknown",
					ID = child:FindFirstChild("NUMID") and child.NUMID.Value or "",
					PATH = child:FindFirstChild("PATH") and child.PATH.Value or "",
					BOOMBOX = child:FindFirstChild("BOOMBOX") and child.BOOMBOX.Value or false,
				})
			end
		end
	end
	saveEntries(list)
end)

SA.MouseButton1Click:Connect(function()
	local list = {}
	for _, child in ipairs(Logs:GetChildren()) do
		if child:IsA("Frame") and child.Name ~= "UIListLayout" then
			table.insert(list, {
				NAME = child:FindFirstChild("NAME") and child.NAME.Value or "Unknown",
				ID = child:FindFirstChild("NUMID") and child.NUMID.Value or "",
				PATH = child:FindFirstChild("PATH") and child.PATH.Value or "",
				BOOMBOX = child:FindFirstChild("BOOMBOX") and child.BOOMBOX.Value or false,
			})
		end
	end
	saveEntries(list)
end)

local function getaudio(place)
	if running then
		return
	end
	running = true
	playLoadbar()
	for _, child in ipairs(place:GetDescendants()) do
		if child:IsA("Sound") then
			task.spawn(logSoundInstance, child, false)
		end
	end
	task.wait(0.2)
	refreshlist()
	finishLoadbar()
	running = false
end

AllBtn.MouseButton1Click:Connect(function()
	getaudio(game)
end)
WorkspaceBtn.MouseButton1Click:Connect(function()
	getaudio(workspace)
end)
LightingBtn.MouseButton1Click:Connect(function()
	getaudio(game:GetService("Lighting"))
end)
SoundSBtn.MouseButton1Click:Connect(function()
	getaudio(game:GetService("SoundService"))
end)

Clr.MouseButton1Click:Connect(function()
	for _, child in ipairs(Logs:GetChildren()) do
		if child:IsA("Frame") and child.Name ~= "UIListLayout" then
			local selBtn = child:FindFirstChild("SelectBtn")
			if selBtn and selBtn.BackgroundTransparency == 1 then
				child:Destroy()
			end
		end
	end
	refreshlist()
end)

ClrS.MouseButton1Click:Connect(function()
	for _, child in ipairs(Logs:GetChildren()) do
		if child:IsA("Frame") and child.Name ~= "UIListLayout" then
			local selBtn = child:FindFirstChild("SelectBtn")
			if selBtn and selBtn.BackgroundTransparency == 0 then
				child:Destroy()
			end
		end
	end
	refreshlist()
end)

local autoscan = false
AutoScanBtn.MouseButton1Click:Connect(function()
	autoscan = not autoscan
	if autoscan then
		AutoScanBtn.Text = "Auto Scan: ON"
		AutoScanBtn.BackgroundColor3 = Color3.fromRGB(46, 138, 84)
		notify("Auto Scan ENABLED")
	else
		AutoScanBtn.Text = "Auto Scan: OFF"
		AutoScanBtn.BackgroundColor3 = Color3.fromRGB(52, 58, 72)
		notify("Auto Scan DISABLED")
	end
end)

local itemadded = game.DescendantAdded:Connect(function(added)
	if not autoscan then
		return
	end
	task.wait()
	if added and added.Parent and added:IsA("Sound") then
		logSoundInstance(added, true)
	end
end)

Copy.MouseButton1Click:Connect(function()
	if not inspectedNumericId or inspectedNumericId == "" then
		notify("No audio ID selected")
		return
	end
	local idOnly = tostring(inspectedNumericId)
	local copied = false
	if typeof(setclipboard) == "function" then
		copied = pcall(setclipboard, idOnly)
	elseif typeof(Clipboard) == "table" and typeof(Clipboard.set) == "function" then
		copied = pcall(Clipboard.set, idOnly)
	elseif typeof(Synapse) == "table" and typeof(Synapse.Copy) == "function" then
		copied = pcall(Synapse.Copy, idOnly)
	end
	if copied then
		notify("Copied ID: " .. idOnly)
	else
		notify("Clipboard function unavailable")
	end
end)

Close_2.MouseButton1Click:Connect(function()
	Info.Visible = false
	stopPreviewSound()
end)

Listen.MouseButton1Click:Connect(function()
	if Listen.Text == "Listen" then
		if not inspectedId or inspectedId == "" then
			return
		end
		stopPreviewSound()
		local plr = Players.LocalPlayer
		local container = plr and plr:FindFirstChild("PlayerGui")
		if container then
			local samplesound = Instance.new("Sound")
			samplesound.Name = "SampleSound"
			samplesound.SoundId = inspectedId
			samplesound.Looped = true
			samplesound.Volume = 5
			samplesound.Parent = container
			samplesound:Play()
			Listen.Text = "Stop"
			Listen.BackgroundColor3 = Color3.fromRGB(185, 65, 65)
		end
	else
		stopPreviewSound()
	end
end)

local min = false
Minimize.MouseButton1Click:Connect(function()
	if not min then
		GUI:TweenSize(UDim2.new(0, 420, 0, 24), "Out", "Quad", 0.3, true)
		min = true
	else
		GUI:TweenSize(UDim2.new(0, 420, 0, 290), "Out", "Quad", 0.3, true)
		min = false
	end
end)

Close.MouseButton1Click:Connect(function()
	stopPreviewSound()
	GUI:TweenSize(UDim2.new(0, 420, 0, 0), "Out", "Quad", 0.3, true)
	task.wait(0.32)
	PopupFrame:TweenSize(UDim2.new(0, 0, 0, 20), "Out", "Quad", 0.25, true)
	task.wait(0.28)
	if itemadded then
		itemadded:Disconnect()
	end
	AL:Destroy()
end)

local function drag(gui)
	task.spawn(function()
		local dragging = false
		local dragInput
		local dragStart
		local startPos
		local function update(input)
			local delta = input.Position - dragStart
			local tw = TweenService:Create(
				gui,
				TweenInfo.new(0.05, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
				{ Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y) }
			)
			tw:Play()
		end
		gui.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragging = true
				dragStart = input.Position
				startPos = gui.Position
				input.Changed:Connect(function()
					if input.UserInputState == Enum.UserInputState.End then
						dragging = false
					end
				end)
			end
		end)
		gui.InputChanged:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
				dragInput = input
			end
		end)
		UserInputService.InputChanged:Connect(function(input)
			if input == dragInput and dragging then
				update(input)
			end
		end)
	end)
end

drag(PopupFrame)
