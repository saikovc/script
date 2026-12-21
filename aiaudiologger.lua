-- original owner:EdgeIY
--yes it's heavily modified by ai, no hands used in this script
local Players = game:GetService("Players")
local MarketplaceService = game:GetService("MarketplaceService")
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

task.wait(0.2)

local Icons = {
	Close = "rbxassetid://10747384394",
	Minimize = "rbxassetid://10734895698",
	Restore = "rbxassetid://10734923868",
	Search = "rbxassetid://10723415903",
	Copy = "rbxassetid://10709818534",
	Play = "rbxassetid://10734920149",
	Stop = "rbxassetid://10734972234",
	Volume = "rbxassetid://10734981892",
	Radio = "rbxassetid://10734932876",
	ChevronRight = "rbxassetid://10709791437",
	Check = "rbxassetid://10709790644",
	Save = "rbxassetid://10734941499",
	Trash = "rbxassetid://10747362393",
	Sparkles = "rbxassetid://10747328250",
}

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

local function tween(inst, time, props, style, dir)
	if not inst or not inst.Parent then
		return
	end
	local tw = TweenService:Create(
		inst,
		TweenInfo.new(time or 0.16, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out),
		props
	)
	tw:Play()
	return tw
end

local function round(inst, radius)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, radius or 8)
	c.Parent = inst
	return c
end

local function stroke(inst, color, transparency, thickness)
	local s = Instance.new("UIStroke")
	s.Color = color or Color3.fromRGB(145, 160, 192)
	s.Transparency = transparency or 0.65
	s.Thickness = thickness or 1
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Parent = inst
	return s
end

local function makeAcrylicShell(parent, bgColor, bgTrans, radius, borderAlpha, sheenAlpha)
	local grad = Instance.new("UIGradient")
	grad.Rotation = 135
	grad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
		ColorSequenceKeypoint.new(0.55, Color3.fromRGB(215, 222, 238)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(155, 166, 190)),
	})
	local sAlpha = sheenAlpha or 0.94
	grad.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, sAlpha),
		NumberSequenceKeypoint.new(0.5, math.min(sAlpha + 0.04, 1)),
		NumberSequenceKeypoint.new(1, math.min(sAlpha + 0.02, 1)),
	})
	grad.Parent = parent

	round(parent, radius or 8)
	stroke(parent, Color3.fromRGB(175, 190, 222), borderAlpha or 0.68, 1)
	parent.BackgroundColor3 = bgColor or Color3.fromRGB(22, 25, 33)
	parent.BackgroundTransparency = bgTrans or 0.06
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
	return string.gsub(str, "^rbxassetid://", "")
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
	if string.find(string.lower(tostring(instance.Name)), "boombox", 1, true) then
		return true
	end
	local current = instance.Parent
	while current and current ~= game do
		if string.find(string.lower(tostring(current.Name)), "boombox", 1, true) then
			return true
		end
		current = current.Parent
	end
	return false
end

----------------------------------------------------------------------
-- UI Construction
----------------------------------------------------------------------

local WIN_W = 456
local WIN_H = 312
local HEADER_H = 32

local AL = Instance.new("ScreenGui")
AL.Name = "SaikosAudioLogger"
AL.ResetOnSpawn = false
AL.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
AL.Parent = getGuiParent()

local PopupFrame = Instance.new("Frame")
PopupFrame.Name = "PopupFrame"
PopupFrame.Parent = AL
PopupFrame.Active = true
PopupFrame.BackgroundTransparency = 1
PopupFrame.BorderSizePixel = 0
PopupFrame.Position = UDim2.new(0.5, -WIN_W / 2, 0.5, -WIN_H / 2)
PopupFrame.Size = UDim2.new(0, WIN_W, 0, WIN_H)
PopupFrame.ZIndex = 2

local PopupFrame_2 = Instance.new("Frame")
PopupFrame_2.Name = "PopupFrame"
PopupFrame_2.Parent = PopupFrame
PopupFrame_2.BorderSizePixel = 0
PopupFrame_2.ClipsDescendants = true
PopupFrame_2.Size = UDim2.new(0, WIN_W, 0, WIN_H)
makeAcrylicShell(PopupFrame_2, Color3.fromRGB(18, 21, 29), 0.04, 10, 0.62, 0.92)

local Loadbar = Instance.new("Frame")
Loadbar.Name = "Loadbar"
Loadbar.Parent = PopupFrame_2
Loadbar.BackgroundColor3 = Color3.fromRGB(56, 189, 129)
Loadbar.BackgroundTransparency = 0.1
Loadbar.BorderSizePixel = 0
Loadbar.Position = UDim2.new(0, 0, 0, HEADER_H - 2)
Loadbar.Size = UDim2.new(0, 0, 0, 2)
Loadbar.Visible = false
Loadbar.ZIndex = 25

local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Parent = PopupFrame_2
Header.BackgroundColor3 = Color3.fromRGB(25, 29, 39)
Header.BackgroundTransparency = 0.08
Header.BorderSizePixel = 0
Header.Size = UDim2.new(1, 0, 0, HEADER_H)
Header.ZIndex = 4

local HeaderDivider = Instance.new("Frame")
HeaderDivider.Parent = Header
HeaderDivider.BackgroundColor3 = Color3.fromRGB(175, 190, 222)
HeaderDivider.BackgroundTransparency = 0.78
HeaderDivider.BorderSizePixel = 0
HeaderDivider.Position = UDim2.new(0, 0, 1, -1)
HeaderDivider.Size = UDim2.new(1, 0, 0, 1)

local HeaderIcon = Instance.new("ImageLabel")
HeaderIcon.Parent = Header
HeaderIcon.BackgroundTransparency = 1
HeaderIcon.Position = UDim2.new(0, 10, 0.5, -8)
HeaderIcon.Size = UDim2.fromOffset(16, 16)
HeaderIcon.Image = Icons.Volume
HeaderIcon.ImageColor3 = Color3.fromRGB(125, 178, 255)
HeaderIcon.ZIndex = 5

local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Parent = Header
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 32, 0, 0)
Title.Size = UDim2.new(1, -104, 1, 0)
Title.ZIndex = 5
Title.Font = Enum.Font.GothamBold
Title.Text = "Saiko's Audio Logger"
Title.TextColor3 = Color3.fromRGB(238, 242, 250)
Title.TextSize = 13
Title.TextXAlignment = Enum.TextXAlignment.Left

local function makeHeaderIconBtn(name, iconId, xPos, hoverTint, isDanger)
	local btn = Instance.new("ImageButton")
	btn.Name = name
	btn.Parent = Header
	btn.AnchorPoint = Vector2.new(1, 0.5)
	btn.Position = UDim2.new(1, xPos, 0.5, 0)
	btn.Size = UDim2.fromOffset(22, 22)
	btn.BackgroundColor3 = isDanger and Color3.fromRGB(195, 58, 72) or Color3.fromRGB(36, 42, 56)
	btn.BackgroundTransparency = isDanger and 0.12 or 0.15
	btn.Image = iconId
	btn.ImageColor3 = Color3.fromRGB(235, 240, 248)
	btn.ScaleType = Enum.ScaleType.Fit
	btn.ZIndex = 6
	round(btn, 6)
	stroke(btn, Color3.fromRGB(175, 190, 222), 0.72, 1)

	local pad = Instance.new("UIPadding")
	pad.PaddingTop = UDim.new(0, 4)
	pad.PaddingBottom = UDim.new(0, 4)
	pad.PaddingLeft = UDim.new(0, 4)
	pad.PaddingRight = UDim.new(0, 4)
	pad.Parent = btn

	btn.MouseEnter:Connect(function()
		tween(btn, 0.12, { BackgroundTransparency = 0, BackgroundColor3 = hoverTint })
	end)
	btn.MouseLeave:Connect(function()
		tween(btn, 0.14, {
			BackgroundTransparency = isDanger and 0.12 or 0.15,
			BackgroundColor3 = isDanger and Color3.fromRGB(195, 58, 72) or Color3.fromRGB(36, 42, 56),
		})
	end)
	return btn
end

local Minimize = makeHeaderIconBtn("Minimize", Icons.Minimize, -34, Color3.fromRGB(72, 118, 198), false)
local Close = makeHeaderIconBtn("Close", Icons.Close, -8, Color3.fromRGB(220, 65, 80), true)

local FilterBar = Instance.new("Frame")
FilterBar.Name = "FilterBar"
FilterBar.Parent = PopupFrame_2
FilterBar.Position = UDim2.new(0, 10, 0, HEADER_H + 8)
FilterBar.Size = UDim2.new(0, 326, 0, 26)
FilterBar.ZIndex = 4
makeAcrylicShell(FilterBar, Color3.fromRGB(24, 28, 38), 0.08, 7, 0.72, 0.95)

local FilterIcon = Instance.new("ImageLabel")
FilterIcon.Parent = FilterBar
FilterIcon.BackgroundTransparency = 1
FilterIcon.Position = UDim2.new(0, 8, 0.5, -7)
FilterIcon.Size = UDim2.fromOffset(14, 14)
FilterIcon.Image = Icons.Search
FilterIcon.ImageColor3 = Color3.fromRGB(150, 162, 188)
FilterIcon.ZIndex = 5

local FilterBox = Instance.new("TextBox")
FilterBox.Name = "FilterBox"
FilterBox.Parent = FilterBar
FilterBox.BackgroundTransparency = 1
FilterBox.Position = UDim2.new(0, 27, 0, 0)
FilterBox.Size = UDim2.new(1, -33, 1, 0)
FilterBox.ClearTextOnFocus = false
FilterBox.Font = Enum.Font.Gotham
FilterBox.PlaceholderText = "Filter name, path, ID, or boombox..."
FilterBox.PlaceholderColor3 = Color3.fromRGB(130, 142, 168)
FilterBox.Text = ""
FilterBox.TextColor3 = Color3.fromRGB(238, 242, 250)
FilterBox.TextSize = 11.5
FilterBox.TextXAlignment = Enum.TextXAlignment.Left
FilterBox.ZIndex = 5

local Logs = Instance.new("ScrollingFrame")
Logs.Name = "Logs"
Logs.Parent = PopupFrame_2
Logs.Position = UDim2.new(0, 10, 0, HEADER_H + 40)
Logs.Size = UDim2.new(0, 326, 0, WIN_H - (HEADER_H + 50))
Logs.BottomImage = "rbxasset://textures/blackBkg_square.png"
Logs.CanvasSize = UDim2.new(0, 0, 0, 0)
Logs.MidImage = "rbxasset://textures/blackBkg_square.png"
Logs.ScrollBarThickness = 4
Logs.ScrollBarImageColor3 = Color3.fromRGB(145, 165, 205)
Logs.ScrollBarImageTransparency = 0.45
Logs.TopImage = "rbxasset://textures/blackBkg_square.png"
Logs.ZIndex = 4
makeAcrylicShell(Logs, Color3.fromRGB(22, 26, 35), 0.14, 8, 0.72, 0.94)

local Dock = Instance.new("Frame")
Dock.Name = "Dock"
Dock.Parent = PopupFrame_2
Dock.Position = UDim2.new(0, 344, 0, HEADER_H + 8)
Dock.Size = UDim2.new(0, 102, 0, WIN_H - HEADER_H - 18)
Dock.ZIndex = 4
makeAcrylicShell(Dock, Color3.fromRGB(24, 28, 38), 0.08, 8, 0.72, 0.95)

local function makeDockHeader(text, yPos)
	local lbl = Instance.new("TextLabel")
	lbl.Parent = Dock
	lbl.BackgroundTransparency = 1
	lbl.Position = UDim2.new(0, 8, 0, yPos)
	lbl.Size = UDim2.new(1, -16, 0, 16)
	lbl.Font = Enum.Font.GothamBold
	lbl.Text = string.upper(text)
	lbl.TextColor3 = Color3.fromRGB(132, 146, 176)
	lbl.TextSize = 9.5
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.ZIndex = 5
	return lbl
end

local function makeDockBtn(name, iconId, text, yPos, accent)
	local hasIcon = iconId ~= nil
	local btn = Instance.new("TextButton")
	btn.Name = name
	btn.Parent = Dock
	btn.Position = UDim2.new(0, 6, 0, yPos)
	btn.Size = UDim2.new(1, -12, 0, 21)
	btn.BackgroundColor3 = accent or Color3.fromRGB(36, 42, 56)
	btn.BackgroundTransparency = 0.1
	btn.Font = Enum.Font.GothamMedium
	btn.Text = ""
	btn.AutoButtonColor = false
	btn.ZIndex = 5
	round(btn, 6)
	stroke(btn, Color3.fromRGB(175, 190, 222), 0.74, 1)

	local ic
	if hasIcon then
		ic = Instance.new("ImageLabel")
		ic.Name = "Icon"
		ic.Parent = btn
		ic.BackgroundTransparency = 1
		ic.Position = UDim2.new(0, 6, 0.5, -6)
		ic.Size = UDim2.fromOffset(12, 12)
		ic.Image = iconId
		ic.ImageColor3 = Color3.fromRGB(185, 205, 240)
		ic.ZIndex = 6
	end

	local lbl = Instance.new("TextLabel")
	lbl.Name = "Label"
	lbl.Parent = btn
	lbl.BackgroundTransparency = 1
	lbl.Position = UDim2.new(0, hasIcon and 22 or 8, 0, 0)
	lbl.Size = UDim2.new(1, hasIcon and -25 or -16, 1, 0)
	lbl.Font = Enum.Font.GothamMedium
	lbl.Text = text
	lbl.TextColor3 = Color3.fromRGB(234, 238, 248)
	lbl.TextSize = 10.5
	lbl.TextXAlignment = hasIcon and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center
	lbl.TextTruncate = Enum.TextTruncate.AtEnd
	lbl.ZIndex = 6

	btn.MouseEnter:Connect(function()
		tween(btn, 0.12, { BackgroundTransparency = 0 })
	end)
	btn.MouseLeave:Connect(function()
		tween(btn, 0.14, { BackgroundTransparency = 0.1 })
	end)

	return btn, lbl, ic
end

makeDockHeader("Actions", 5)
local SS = makeDockBtn("SS", Icons.Save, "Save Sel", 22)
local SA = makeDockBtn("SA", Icons.Save, "Save All", 45)
local ClrS = makeDockBtn("ClrS", Icons.Trash, "Clr Sel", 68)
local Clr = makeDockBtn("Clr", Icons.Trash, "Clr Unsel", 91)

makeDockHeader("Scan Scope", 118)
local WorkspaceBtn = makeDockBtn("Workspace", nil, "Workspace", 135)
local LightingBtn = makeDockBtn("Lighting", nil, "Lighting", 158)
local SoundSBtn = makeDockBtn("SoundS", nil, "SoundService", 181)
local AllBtn = makeDockBtn("All", nil, "Game", 204)
local AutoScanBtn, AutoScanLabel, AutoScanIcon = makeDockBtn("AutoScan", Icons.Sparkles, "Auto: OFF", 229)

local Store = Instance.new("TextButton")
Store.Name = "Store"
Store.Parent = PopupFrame_2
Store.Position = UDim2.new(0, 10, 0, HEADER_H + 40)
Store.Size = UDim2.new(0, 326, 0, WIN_H - (HEADER_H + 50))
Store.Visible = false
Store.ZIndex = 16
Store.Font = Enum.Font.Code
Store.Text = ""
Store.TextColor3 = Color3.fromRGB(228, 236, 250)
Store.TextSize = 12
Store.TextWrapped = true
makeAcrylicShell(Store, Color3.fromRGB(18, 22, 30), 0.05, 8, 0.65, 0.94)

local Info = Instance.new("ScrollingFrame")
Info.Name = "Info"
Info.Parent = PopupFrame_2
Info.Position = UDim2.new(0, 10, 0, HEADER_H + 40)
Info.Size = UDim2.new(0, 326, 0, WIN_H - (HEADER_H + 50))
Info.Visible = false
Info.ZIndex = 14
Info.CanvasSize = UDim2.new(0, 0, 0, 0)
Info.ScrollBarThickness = 4
Info.ScrollBarImageColor3 = Color3.fromRGB(145, 165, 205)
makeAcrylicShell(Info, Color3.fromRGB(20, 24, 33), 0.05, 8, 0.6, 0.94)

local function makeInfoActionBtn(name, iconId, text, xPos, w, bg)
	local b = Instance.new("TextButton")
	b.Name = name
	b.Parent = Info
	b.Position = UDim2.new(0, xPos, 0, 8)
	b.Size = UDim2.fromOffset(w, 22)
	b.BackgroundColor3 = bg
	b.BackgroundTransparency = 0.08
	b.Font = Enum.Font.GothamMedium
	b.Text = ""
	b.AutoButtonColor = false
	b.ZIndex = 15
	round(b, 6)
	stroke(b, Color3.fromRGB(200, 215, 240), 0.72, 1)

	local ic = Instance.new("ImageLabel")
	ic.Name = "Icon"
	ic.Parent = b
	ic.BackgroundTransparency = 1
	ic.Position = UDim2.new(0, 6, 0.5, -6)
	ic.Size = UDim2.fromOffset(12, 12)
	ic.Image = iconId
	ic.ImageColor3 = Color3.fromRGB(255, 255, 255)
	ic.ZIndex = 16

	local lbl = Instance.new("TextLabel")
	lbl.Name = "Label"
	lbl.Parent = b
	lbl.BackgroundTransparency = 1
	lbl.Position = UDim2.new(0, 21, 0, 0)
	lbl.Size = UDim2.new(1, -24, 1, 0)
	lbl.Font = Enum.Font.GothamMedium
	lbl.Text = text
	lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
	lbl.TextSize = 11
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.ZIndex = 16

	return b, lbl, ic
end

local Close_2 = Instance.new("ImageButton")
Close_2.Name = "Close"
Close_2.Parent = Info
Close_2.Position = UDim2.new(0, 8, 0, 8)
Close_2.Size = UDim2.fromOffset(22, 22)
Close_2.BackgroundColor3 = Color3.fromRGB(195, 58, 72)
Close_2.BackgroundTransparency = 0.08
Close_2.Image = Icons.Close
Close_2.ImageColor3 = Color3.fromRGB(255, 255, 255)
Close_2.ZIndex = 15
round(Close_2, 6)
stroke(Close_2, Color3.fromRGB(220, 120, 130), 0.65, 1)
local c2Pad = Instance.new("UIPadding")
c2Pad.PaddingTop = UDim.new(0, 5)
c2Pad.PaddingBottom = UDim.new(0, 5)
c2Pad.PaddingLeft = UDim.new(0, 5)
c2Pad.PaddingRight = UDim.new(0, 5)
c2Pad.Parent = Close_2

local Copy, CopyLabel = makeInfoActionBtn("Copy", Icons.Copy, "Copy ID", 36, 76, Color3.fromRGB(58, 118, 218))
local Listen, ListenLabel, ListenIcon = makeInfoActionBtn("Listen", Icons.Play, "Listen", 118, 72, Color3.fromRGB(46, 156, 106))

local BoomboxInfoBadge = Instance.new("Frame")
BoomboxInfoBadge.Name = "BoomboxBadge"
BoomboxInfoBadge.Parent = Info
BoomboxInfoBadge.Position = UDim2.new(0, 196, 0, 8)
BoomboxInfoBadge.Size = UDim2.fromOffset(82, 22)
BoomboxInfoBadge.BackgroundColor3 = Color3.fromRGB(217, 119, 6)
BoomboxInfoBadge.BackgroundTransparency = 0.1
BoomboxInfoBadge.Visible = false
BoomboxInfoBadge.ZIndex = 15
round(BoomboxInfoBadge, 6)
stroke(BoomboxInfoBadge, Color3.fromRGB(251, 191, 36), 0.6, 1)

local bbInfoIcon = Instance.new("ImageLabel")
bbInfoIcon.Parent = BoomboxInfoBadge
bbInfoIcon.BackgroundTransparency = 1
bbInfoIcon.Position = UDim2.new(0, 5, 0.5, -6)
bbInfoIcon.Size = UDim2.fromOffset(12, 12)
bbInfoIcon.Image = Icons.Radio
bbInfoIcon.ImageColor3 = Color3.fromRGB(255, 255, 255)
bbInfoIcon.ZIndex = 16

local bbInfoText = Instance.new("TextLabel")
bbInfoText.Parent = BoomboxInfoBadge
bbInfoText.BackgroundTransparency = 1
bbInfoText.Position = UDim2.new(0, 19, 0, 0)
bbInfoText.Size = UDim2.new(1, -21, 1, 0)
bbInfoText.Font = Enum.Font.GothamBold
bbInfoText.Text = "[Boombox]"
bbInfoText.TextColor3 = Color3.fromRGB(255, 255, 255)
bbInfoText.TextSize = 10.5
bbInfoText.TextXAlignment = Enum.TextXAlignment.Left
bbInfoText.ZIndex = 16

local InfoText = Instance.new("TextLabel")
InfoText.Name = "InfoText"
InfoText.Parent = Info
InfoText.BackgroundTransparency = 1
InfoText.Position = UDim2.new(0, 10, 0, 38)
InfoText.Size = UDim2.new(1, -20, 0, 0)
InfoText.AutomaticSize = Enum.AutomaticSize.Y
InfoText.ZIndex = 15
InfoText.Font = Enum.Font.Gotham
InfoText.Text = ""
InfoText.TextColor3 = Color3.fromRGB(236, 241, 250)
InfoText.TextSize = 12
InfoText.TextWrapped = true
InfoText.TextXAlignment = Enum.TextXAlignment.Left
InfoText.TextYAlignment = Enum.TextYAlignment.Top

local Audio = Instance.new("Frame")
Audio.Name = "Audio"
Audio.Parent = PopupFrame_2
Audio.Size = UDim2.new(1, -12, 0, 24)
Audio.Visible = false
Audio.ZIndex = 5
makeAcrylicShell(Audio, Color3.fromRGB(34, 40, 54), 0.18, 6, 0.74, 0.92)

local SelectBtn = Instance.new("ImageButton")
SelectBtn.Name = "SelectBtn"
SelectBtn.Parent = Audio
SelectBtn.BackgroundColor3 = Color3.fromRGB(72, 138, 242)
SelectBtn.BackgroundTransparency = 1
SelectBtn.Position = UDim2.new(0, 4, 0.5, -8)
SelectBtn.Size = UDim2.fromOffset(16, 16)
SelectBtn.Image = Icons.Check
SelectBtn.ImageColor3 = Color3.fromRGB(185, 200, 230)
SelectBtn.ZIndex = 7
round(SelectBtn, 4)
stroke(SelectBtn, Color3.fromRGB(175, 192, 224), 0.65, 1)

local RowNameLabel = Instance.new("TextLabel")
RowNameLabel.Name = "NameLabel"
RowNameLabel.Parent = Audio
RowNameLabel.BackgroundTransparency = 1
RowNameLabel.Position = UDim2.new(0, 25, 0, 0)
RowNameLabel.Size = UDim2.new(1, -104, 1, 0)
RowNameLabel.Font = Enum.Font.GothamMedium
RowNameLabel.Text = "Loading..."
RowNameLabel.TextColor3 = Color3.fromRGB(236, 240, 248)
RowNameLabel.TextSize = 11.5
RowNameLabel.TextXAlignment = Enum.TextXAlignment.Left
RowNameLabel.TextTruncate = Enum.TextTruncate.AtEnd
RowNameLabel.ZIndex = 6

local BoomboxTag = Instance.new("Frame")
BoomboxTag.Name = "BoomboxTag"
BoomboxTag.Parent = Audio
BoomboxTag.AnchorPoint = Vector2.new(1, 0.5)
BoomboxTag.Position = UDim2.new(1, -26, 0.5, 0)
BoomboxTag.Size = UDim2.fromOffset(72, 16)
BoomboxTag.BackgroundColor3 = Color3.fromRGB(217, 119, 6)
BoomboxTag.BackgroundTransparency = 0.12
BoomboxTag.Visible = false
BoomboxTag.ZIndex = 7
round(BoomboxTag, 4)
stroke(BoomboxTag, Color3.fromRGB(251, 191, 36), 0.6, 1)

local bbRowIcon = Instance.new("ImageLabel")
bbRowIcon.Parent = BoomboxTag
bbRowIcon.BackgroundTransparency = 1
bbRowIcon.Position = UDim2.new(0, 4, 0.5, -5)
bbRowIcon.Size = UDim2.fromOffset(10, 10)
bbRowIcon.Image = Icons.Radio
bbRowIcon.ImageColor3 = Color3.fromRGB(255, 255, 255)
bbRowIcon.ZIndex = 8

local bbRowLbl = Instance.new("TextLabel")
bbRowLbl.Parent = BoomboxTag
bbRowLbl.BackgroundTransparency = 1
bbRowLbl.Position = UDim2.new(0, 16, 0, 0)
bbRowLbl.Size = UDim2.new(1, -18, 1, 0)
bbRowLbl.Font = Enum.Font.GothamBold
bbRowLbl.Text = "[Boombox]"
bbRowLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
bbRowLbl.TextSize = 9.5
bbRowLbl.TextXAlignment = Enum.TextXAlignment.Left
bbRowLbl.ZIndex = 8

local InfoOpenIcon = Instance.new("ImageLabel")
InfoOpenIcon.Name = "InfoOpenIcon"
InfoOpenIcon.Parent = Audio
InfoOpenIcon.AnchorPoint = Vector2.new(1, 0.5)
InfoOpenIcon.Position = UDim2.new(1, -5, 0.5, -6)
InfoOpenIcon.Size = UDim2.fromOffset(12, 12)
InfoOpenIcon.BackgroundTransparency = 1
InfoOpenIcon.Image = Icons.ChevronRight
InfoOpenIcon.ImageColor3 = Color3.fromRGB(165, 180, 210)
InfoOpenIcon.ZIndex = 7

local RowClickOverlay = Instance.new("TextButton")
RowClickOverlay.Name = "Click"
RowClickOverlay.Parent = Audio
RowClickOverlay.BackgroundTransparency = 1
RowClickOverlay.Position = UDim2.new(0, 22, 0, 0)
RowClickOverlay.Size = UDim2.new(1, -22, 1, 0)
RowClickOverlay.ZIndex = 6
RowClickOverlay.Text = ""

----------------------------------------------------------------------
-- State & Logic
----------------------------------------------------------------------

local GUI = PopupFrame_2
local ROW_STEP = 28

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
	local currentY = 6
	for _, v in ipairs(Logs:GetChildren()) do
		if v:IsA("Frame") and v.Name ~= "UIListLayout" then
			if matchesFilter(v) then
				v.Visible = true
				v.Position = UDim2.new(0, 6, 0, currentY)
				currentY += ROW_STEP
			else
				v.Visible = false
			end
		end
	end
	Logs.CanvasSize = UDim2.new(0, 0, 0, math.max(currentY + 6, 0))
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
	ListenLabel.Text = "Listen"
	ListenIcon.Image = Icons.Play
	Listen.BackgroundColor3 = Color3.fromRGB(46, 156, 106)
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
		Info.CanvasSize = UDim2.new(0, 0, 0, InfoText.AbsolutePosition.Y - Info.AbsolutePosition.Y + InfoText.TextBounds.Y + 18)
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
		nameLbl.Size = fromBoombox and UDim2.new(1, -180, 1, 0) or UDim2.new(1, -104, 1, 0)
		nameLbl.Text = soundObj.Name .. "  •  " .. fullPath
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
				selBtn.BackgroundTransparency = soundselected and 0.15 or 1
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
	Loadbar.BackgroundTransparency = 0.1
	Loadbar.Size = UDim2.new(0, 0, 0, 2)
	Loadbar:TweenSize(UDim2.new(1, 0, 0, 2), "Out", "Quad", 0.3, true)
	task.wait(0.3)
end

local function finishLoadbar()
	for _ = 1, 8 do
		Loadbar.BackgroundTransparency = math.min(Loadbar.BackgroundTransparency + 0.125, 1)
		task.wait(0.03)
	end
	Loadbar.Visible = false
	Loadbar.BackgroundTransparency = 0.1
	Loadbar.Size = UDim2.new(0, 0, 0, 2)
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
			if selBtn and selBtn.BackgroundTransparency < 0.9 then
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
			if selBtn and selBtn.BackgroundTransparency >= 0.9 then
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
			if selBtn and selBtn.BackgroundTransparency < 0.9 then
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
		AutoScanLabel.Text = "Auto: ON"
		AutoScanBtn.BackgroundColor3 = Color3.fromRGB(46, 156, 106)
		AutoScanIcon.ImageColor3 = Color3.fromRGB(255, 255, 255)
		notify("Auto Scan ENABLED")
	else
		AutoScanLabel.Text = "Auto: OFF"
		AutoScanBtn.BackgroundColor3 = Color3.fromRGB(36, 42, 56)
		AutoScanIcon.ImageColor3 = Color3.fromRGB(185, 205, 240)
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
		CopyLabel.Text = "Copied!"
		task.delay(1.1, function()
			if CopyLabel and CopyLabel.Parent then
				CopyLabel.Text = "Copy ID"
			end
		end)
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
	if ListenLabel.Text == "Listen" then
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
			ListenLabel.Text = "Stop"
			ListenIcon.Image = Icons.Stop
			Listen.BackgroundColor3 = Color3.fromRGB(195, 58, 72)
		end
	else
		stopPreviewSound()
	end
end)

local min = false
Minimize.MouseButton1Click:Connect(function()
	if not min then
		GUI:TweenSize(UDim2.new(0, WIN_W, 0, HEADER_H), "Out", "Quad", 0.25, true)
		Minimize.Image = Icons.Restore
		min = true
	else
		GUI:TweenSize(UDim2.new(0, WIN_W, 0, WIN_H), "Out", "Quad", 0.25, true)
		Minimize.Image = Icons.Minimize
		min = false
	end
end)

Close.MouseButton1Click:Connect(function()
	stopPreviewSound()
	GUI:TweenSize(UDim2.new(0, WIN_W, 0, 0), "Out", "Quad", 0.25, true)
	task.wait(0.27)
	PopupFrame:TweenSize(UDim2.new(0, 0, 0, HEADER_H), "Out", "Quad", 0.22, true)
	task.wait(0.24)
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
