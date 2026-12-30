--[[
	Sora Library v1.2.1
	A sleek glass-style UI library for Roblox. Works with mouse and touch.
]]
print("loaded 1.2.1")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local Themes = {
	Light = {
		Background = Color3.fromRGB(244, 246, 250),
		GradStart = Color3.fromRGB(255, 255, 255),
		GradEnd = Color3.fromRGB(214, 220, 232),
		PageGlass = Color3.fromRGB(250, 251, 254),
		Surface = Color3.fromRGB(255, 255, 255),
		Stroke = Color3.fromRGB(30, 35, 48),
		Text = Color3.fromRGB(24, 28, 38),
		SubText = Color3.fromRGB(102, 110, 128),
		Muted = Color3.fromRGB(205, 211, 224),
		Accent = Color3.fromRGB(59, 130, 246),
		AccentText = Color3.fromRGB(255, 255, 255),
	},
	Dark = {
		Background = Color3.fromRGB(26, 27, 31),
		GradStart = Color3.fromRGB(255, 255, 255),
		GradEnd = Color3.fromRGB(165, 168, 180),
		PageGlass = Color3.fromRGB(36, 38, 44),
		Surface = Color3.fromRGB(255, 255, 255),
		Stroke = Color3.fromRGB(255, 255, 255),
		Text = Color3.fromRGB(236, 237, 241),
		SubText = Color3.fromRGB(150, 152, 160),
		Muted = Color3.fromRGB(70, 72, 79),
		Accent = Color3.fromRGB(228, 230, 236),
		AccentText = Color3.fromRGB(24, 25, 28),
	},
	Midnight = {
		Background = Color3.fromRGB(16, 20, 32),
		GradStart = Color3.fromRGB(190, 212, 255),
		GradEnd = Color3.fromRGB(92, 122, 196),
		PageGlass = Color3.fromRGB(24, 30, 48),
		Surface = Color3.fromRGB(210, 224, 255),
		Stroke = Color3.fromRGB(145, 175, 255),
		Text = Color3.fromRGB(235, 240, 255),
		SubText = Color3.fromRGB(138, 152, 188),
		Muted = Color3.fromRGB(48, 60, 92),
		Accent = Color3.fromRGB(110, 165, 255),
		AccentText = Color3.fromRGB(14, 18, 28),
	},
	Nord = {
		Background = Color3.fromRGB(28, 33, 43),
		GradStart = Color3.fromRGB(216, 236, 244),
		GradEnd = Color3.fromRGB(110, 158, 178),
		PageGlass = Color3.fromRGB(38, 45, 58),
		Surface = Color3.fromRGB(236, 239, 244),
		Stroke = Color3.fromRGB(136, 192, 208),
		Text = Color3.fromRGB(236, 239, 244),
		SubText = Color3.fromRGB(152, 164, 184),
		Muted = Color3.fromRGB(67, 76, 94),
		Accent = Color3.fromRGB(136, 192, 208),
		AccentText = Color3.fromRGB(24, 28, 36),
	},
	Rose = {
		Background = Color3.fromRGB(30, 20, 26),
		GradStart = Color3.fromRGB(255, 210, 232),
		GradEnd = Color3.fromRGB(205, 86, 148),
		PageGlass = Color3.fromRGB(44, 29, 38),
		Surface = Color3.fromRGB(255, 235, 244),
		Stroke = Color3.fromRGB(244, 114, 182),
		Text = Color3.fromRGB(252, 236, 243),
		SubText = Color3.fromRGB(185, 145, 164),
		Muted = Color3.fromRGB(82, 52, 68),
		Accent = Color3.fromRGB(244, 114, 182),
		AccentText = Color3.fromRGB(32, 16, 24),
	},
	Emerald = {
		Background = Color3.fromRGB(17, 29, 25),
		GradStart = Color3.fromRGB(185, 252, 224),
		GradEnd = Color3.fromRGB(38, 166, 120),
		PageGlass = Color3.fromRGB(25, 42, 36),
		Surface = Color3.fromRGB(220, 252, 238),
		Stroke = Color3.fromRGB(52, 211, 153),
		Text = Color3.fromRGB(232, 250, 242),
		SubText = Color3.fromRGB(134, 178, 160),
		Muted = Color3.fromRGB(44, 76, 65),
		Accent = Color3.fromRGB(52, 211, 153),
		AccentText = Color3.fromRGB(14, 28, 22),
	},
	Amber = {
		Background = Color3.fromRGB(30, 25, 18),
		GradStart = Color3.fromRGB(255, 236, 178),
		GradEnd = Color3.fromRGB(214, 142, 28),
		PageGlass = Color3.fromRGB(44, 37, 26),
		Surface = Color3.fromRGB(254, 243, 199),
		Stroke = Color3.fromRGB(251, 191, 36),
		Text = Color3.fromRGB(250, 245, 232),
		SubText = Color3.fromRGB(182, 166, 134),
		Muted = Color3.fromRGB(82, 68, 44),
		Accent = Color3.fromRGB(251, 191, 36),
		AccentText = Color3.fromRGB(28, 22, 10),
	},
	Synthwave = {
		Background = Color3.fromRGB(24, 14, 38),
		GradStart = Color3.fromRGB(255, 118, 214),
		GradEnd = Color3.fromRGB(64, 224, 255),
		PageGlass = Color3.fromRGB(36, 21, 56),
		Surface = Color3.fromRGB(245, 225, 255),
		Stroke = Color3.fromRGB(255, 85, 200),
		Text = Color3.fromRGB(248, 238, 255),
		SubText = Color3.fromRGB(176, 145, 212),
		Muted = Color3.fromRGB(68, 40, 102),
		Accent = Color3.fromRGB(56, 232, 255),
		AccentText = Color3.fromRGB(18, 14, 30),
	},
	Dracula = {
		Background = Color3.fromRGB(40, 42, 54),
		GradStart = Color3.fromRGB(218, 192, 255),
		GradEnd = Color3.fromRGB(255, 121, 198),
		PageGlass = Color3.fromRGB(52, 55, 70),
		Surface = Color3.fromRGB(248, 248, 242),
		Stroke = Color3.fromRGB(189, 147, 249),
		Text = Color3.fromRGB(248, 248, 242),
		SubText = Color3.fromRGB(148, 156, 188),
		Muted = Color3.fromRGB(68, 71, 90),
		Accent = Color3.fromRGB(189, 147, 249),
		AccentText = Color3.fromRGB(30, 31, 41),
	},
	Catppuccin = {
		Background = Color3.fromRGB(30, 30, 46),
		GradStart = Color3.fromRGB(224, 198, 255),
		GradEnd = Color3.fromRGB(137, 180, 250),
		PageGlass = Color3.fromRGB(40, 40, 60),
		Surface = Color3.fromRGB(205, 214, 244),
		Stroke = Color3.fromRGB(203, 166, 247),
		Text = Color3.fromRGB(205, 214, 244),
		SubText = Color3.fromRGB(147, 153, 178),
		Muted = Color3.fromRGB(69, 71, 90),
		Accent = Color3.fromRGB(203, 166, 247),
		AccentText = Color3.fromRGB(24, 24, 37),
	},
	TokyoNight = {
		Background = Color3.fromRGB(22, 22, 30),
		GradStart = Color3.fromRGB(168, 198, 255),
		GradEnd = Color3.fromRGB(158, 126, 242),
		PageGlass = Color3.fromRGB(30, 32, 44),
		Surface = Color3.fromRGB(192, 202, 245),
		Stroke = Color3.fromRGB(122, 162, 247),
		Text = Color3.fromRGB(192, 202, 245),
		SubText = Color3.fromRGB(120, 128, 168),
		Muted = Color3.fromRGB(50, 56, 82),
		Accent = Color3.fromRGB(122, 162, 247),
		AccentText = Color3.fromRGB(18, 20, 28),
	},
	Sunset = {
		Background = Color3.fromRGB(36, 18, 22),
		GradStart = Color3.fromRGB(255, 186, 120),
		GradEnd = Color3.fromRGB(224, 72, 108),
		PageGlass = Color3.fromRGB(52, 26, 30),
		Surface = Color3.fromRGB(255, 232, 214),
		Stroke = Color3.fromRGB(255, 126, 95),
		Text = Color3.fromRGB(255, 240, 232),
		SubText = Color3.fromRGB(198, 148, 134),
		Muted = Color3.fromRGB(88, 46, 44),
		Accent = Color3.fromRGB(255, 126, 95),
		AccentText = Color3.fromRGB(32, 14, 12),
	},
	Ocean = {
		Background = Color3.fromRGB(12, 26, 36),
		GradStart = Color3.fromRGB(130, 236, 255),
		GradEnd = Color3.fromRGB(24, 118, 178),
		PageGlass = Color3.fromRGB(18, 38, 52),
		Surface = Color3.fromRGB(214, 244, 255),
		Stroke = Color3.fromRGB(34, 211, 238),
		Text = Color3.fromRGB(228, 248, 255),
		SubText = Color3.fromRGB(126, 174, 194),
		Muted = Color3.fromRGB(34, 68, 86),
		Accent = Color3.fromRGB(34, 211, 238),
		AccentText = Color3.fromRGB(10, 24, 32),
	},
	Neon = {
		Background = Color3.fromRGB(14, 14, 24),
		GradStart = Color3.fromRGB(57, 255, 182),
		GradEnd = Color3.fromRGB(255, 42, 161),
		PageGlass = Color3.fromRGB(22, 22, 38),
		Surface = Color3.fromRGB(225, 255, 248),
		Stroke = Color3.fromRGB(57, 255, 182),
		Text = Color3.fromRGB(242, 255, 252),
		SubText = Color3.fromRGB(154, 172, 206),
		Muted = Color3.fromRGB(48, 48, 76),
		Accent = Color3.fromRGB(57, 255, 182),
		AccentText = Color3.fromRGB(12, 22, 18),
	},
	Sakura = {
		Background = Color3.fromRGB(36, 21, 28),
		GradStart = Color3.fromRGB(255, 196, 218),
		GradEnd = Color3.fromRGB(244, 128, 172),
		PageGlass = Color3.fromRGB(50, 30, 40),
		Surface = Color3.fromRGB(255, 232, 241),
		Stroke = Color3.fromRGB(255, 166, 198),
		Text = Color3.fromRGB(255, 242, 247),
		SubText = Color3.fromRGB(196, 152, 170),
		Muted = Color3.fromRGB(86, 52, 68),
		Accent = Color3.fromRGB(255, 158, 192),
		AccentText = Color3.fromRGB(38, 16, 26),
	},
	Cyberpunk = {
		Background = Color3.fromRGB(20, 18, 34),
		GradStart = Color3.fromRGB(252, 238, 10),
		GradEnd = Color3.fromRGB(0, 240, 255),
		PageGlass = Color3.fromRGB(30, 26, 48),
		Surface = Color3.fromRGB(255, 252, 215),
		Stroke = Color3.fromRGB(252, 238, 10),
		Text = Color3.fromRGB(250, 248, 220),
		SubText = Color3.fromRGB(156, 152, 196),
		Muted = Color3.fromRGB(64, 58, 96),
		Accent = Color3.fromRGB(252, 238, 10),
		AccentText = Color3.fromRGB(22, 20, 10),
	},
	Lavender = {
		Background = Color3.fromRGB(25, 22, 36),
		GradStart = Color3.fromRGB(216, 196, 255),
		GradEnd = Color3.fromRGB(148, 118, 224),
		PageGlass = Color3.fromRGB(36, 32, 52),
		Surface = Color3.fromRGB(238, 230, 255),
		Stroke = Color3.fromRGB(184, 156, 255),
		Text = Color3.fromRGB(244, 240, 255),
		SubText = Color3.fromRGB(158, 148, 188),
		Muted = Color3.fromRGB(64, 56, 90),
		Accent = Color3.fromRGB(184, 156, 255),
		AccentText = Color3.fromRGB(24, 18, 38),
	},
	Crimson = {
		Background = Color3.fromRGB(32, 15, 18),
		GradStart = Color3.fromRGB(255, 148, 158),
		GradEnd = Color3.fromRGB(196, 36, 56),
		PageGlass = Color3.fromRGB(46, 21, 26),
		Surface = Color3.fromRGB(255, 224, 228),
		Stroke = Color3.fromRGB(248, 86, 106),
		Text = Color3.fromRGB(255, 236, 238),
		SubText = Color3.fromRGB(194, 134, 142),
		Muted = Color3.fromRGB(84, 38, 46),
		Accent = Color3.fromRGB(248, 86, 106),
		AccentText = Color3.fromRGB(32, 12, 15),
	},
	Frost = {
		Background = Color3.fromRGB(18, 28, 36),
		GradStart = Color3.fromRGB(210, 244, 255),
		GradEnd = Color3.fromRGB(116, 188, 224),
		PageGlass = Color3.fromRGB(26, 40, 52),
		Surface = Color3.fromRGB(232, 250, 255),
		Stroke = Color3.fromRGB(156, 224, 250),
		Text = Color3.fromRGB(238, 252, 255),
		SubText = Color3.fromRGB(142, 182, 202),
		Muted = Color3.fromRGB(46, 72, 88),
		Accent = Color3.fromRGB(156, 224, 250),
		AccentText = Color3.fromRGB(14, 28, 36),
	},
	Forest = {
		Background = Color3.fromRGB(16, 26, 18),
		GradStart = Color3.fromRGB(182, 236, 168),
		GradEnd = Color3.fromRGB(72, 148, 76),
		PageGlass = Color3.fromRGB(24, 38, 26),
		Surface = Color3.fromRGB(220, 246, 214),
		Stroke = Color3.fromRGB(118, 198, 108),
		Text = Color3.fromRGB(232, 248, 228),
		SubText = Color3.fromRGB(134, 168, 128),
		Muted = Color3.fromRGB(44, 68, 46),
		Accent = Color3.fromRGB(118, 198, 108),
		AccentText = Color3.fromRGB(16, 28, 16),
	},
	Monochrome = {
		Background = Color3.fromRGB(22, 22, 22),
		GradStart = Color3.fromRGB(235, 235, 235),
		GradEnd = Color3.fromRGB(115, 115, 115),
		PageGlass = Color3.fromRGB(32, 32, 32),
		Surface = Color3.fromRGB(240, 240, 240),
		Stroke = Color3.fromRGB(185, 185, 185),
		Text = Color3.fromRGB(240, 240, 240),
		SubText = Color3.fromRGB(148, 148, 148),
		Muted = Color3.fromRGB(64, 64, 64),
		Accent = Color3.fromRGB(240, 240, 240),
		AccentText = Color3.fromRGB(20, 20, 20),
	},
	Solarized = {
		Background = Color3.fromRGB(12, 38, 46),
		GradStart = Color3.fromRGB(146, 214, 208),
		GradEnd = Color3.fromRGB(42, 148, 158),
		PageGlass = Color3.fromRGB(18, 52, 62),
		Surface = Color3.fromRGB(218, 242, 238),
		Stroke = Color3.fromRGB(88, 186, 178),
		Text = Color3.fromRGB(228, 246, 242),
		SubText = Color3.fromRGB(124, 168, 174),
		Muted = Color3.fromRGB(36, 74, 86),
		Accent = Color3.fromRGB(88, 186, 178),
		AccentText = Color3.fromRGB(10, 32, 38),
	},
	Vaporwave = {
		Background = Color3.fromRGB(32, 16, 48),
		GradStart = Color3.fromRGB(255, 138, 226),
		GradEnd = Color3.fromRGB(126, 212, 255),
		PageGlass = Color3.fromRGB(46, 24, 68),
		Surface = Color3.fromRGB(248, 228, 255),
		Stroke = Color3.fromRGB(224, 142, 255),
		Text = Color3.fromRGB(250, 238, 255),
		SubText = Color3.fromRGB(178, 148, 214),
		Muted = Color3.fromRGB(76, 44, 108),
		Accent = Color3.fromRGB(224, 142, 255),
		AccentText = Color3.fromRGB(26, 12, 38),
	},
	Coral = {
		Background = Color3.fromRGB(34, 20, 18),
		GradStart = Color3.fromRGB(255, 178, 148),
		GradEnd = Color3.fromRGB(232, 96, 72),
		PageGlass = Color3.fromRGB(48, 28, 25),
		Surface = Color3.fromRGB(255, 232, 224),
		Stroke = Color3.fromRGB(255, 128, 102),
		Text = Color3.fromRGB(255, 240, 234),
		SubText = Color3.fromRGB(196, 148, 136),
		Muted = Color3.fromRGB(86, 48, 42),
		Accent = Color3.fromRGB(255, 128, 102),
		AccentText = Color3.fromRGB(34, 16, 12),
	},
	Abyss = {
		Background = Color3.fromRGB(10, 12, 22),
		GradStart = Color3.fromRGB(132, 158, 255),
		GradEnd = Color3.fromRGB(44, 64, 148),
		PageGlass = Color3.fromRGB(16, 20, 34),
		Surface = Color3.fromRGB(204, 218, 255),
		Stroke = Color3.fromRGB(104, 134, 248),
		Text = Color3.fromRGB(224, 232, 255),
		SubText = Color3.fromRGB(118, 132, 176),
		Muted = Color3.fromRGB(34, 42, 72),
		Accent = Color3.fromRGB(104, 134, 248),
		AccentText = Color3.fromRGB(12, 16, 30),
	},
}

local Theme = {}
for k, v in pairs(Themes.Catppuccin) do
	Theme[k] = v
end

local Library = {
	Version = "1.2.1",
	Flags = {},
	Theme = Theme,
	Themes = Themes,
	ActiveTheme = "Catppuccin",
}

local FONT_FAMILY = "rbxasset://fonts/families/GothamSSm.json"
local Fonts = {
	Regular = Font.new(FONT_FAMILY, Enum.FontWeight.Regular),
	Medium = Font.new(FONT_FAMILY, Enum.FontWeight.Medium),
	SemiBold = Font.new(FONT_FAMILY, Enum.FontWeight.SemiBold),
	Bold = Font.new(FONT_FAMILY, Enum.FontWeight.Bold),
}

local TOPBAR_HEIGHT = 46
local TAB_HEIGHT = 34
local TAB_GAP = 4
local TAB_PADDING = 8
local PROFILE_HEIGHT = 38
local ROW_HEIGHT = 42
local ROW_HEIGHT_WITH_DESCRIPTION = 58

local CARD_IDLE = 0.89
local CARD_PRESS = 0.80
local STROKE_IDLE = 0.80
local STROKE_HOVER = 0.22

local BELL_ICON = "rbxassetid://136008595824222"
local EMPTY_ICON = "rbxassetid://121464963737502"
local SHADOW_IMAGE = "rbxassetid://6014261993"
local SHADOW_SLICE = Rect.new(49, 49, 450, 450)

local MouseMovement = Enum.UserInputType.MouseMovement
local MouseButton1 = Enum.UserInputType.MouseButton1
local Touch = Enum.UserInputType.Touch

local activeWindows = {}
local notificationCount = 0
local themedObjects = {}

----------------------------------------------------------------------
-- Helpers & Theme Binding
----------------------------------------------------------------------

local function create(className, properties, children)
	local instance = Instance.new(className)
	if instance:IsA("GuiObject") then
		instance.BorderSizePixel = 0
	end
	local parent
	if properties then
		for key, value in pairs(properties) do
			if key == "Parent" then
				parent = value
			else
				instance[key] = value
			end
		end
	end
	if children then
		for _, child in ipairs(children) do
			child.Parent = instance
		end
	end
	if parent then
		instance.Parent = parent
	end
	return instance
end

local function tween(instance, duration, goal, style, direction)
	if not instance or not instance.Parent then
		return nil
	end
	local info = TweenInfo.new(duration, style or Enum.EasingStyle.Quint, direction or Enum.EasingDirection.Out)
	local animation = TweenService:Create(instance, info, goal)
	animation:Play()
	return animation
end

-- Delayed smooth trailing shadow (matches Listenr's smooth lag feel)
local function attachSmoothShadow(target, spread, offsetY, baseTransparency, lagDuration)
	if not target or not target.Parent then
		return nil
	end
	local lag = lagDuration or 0.18
	local shadowImg = create("ImageLabel", {
		Name = target.Name .. "SmoothShadow",
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundTransparency = 1,
		Image = SHADOW_IMAGE,
		ImageColor3 = Color3.fromRGB(0, 0, 0),
		ImageTransparency = 1,
		ScaleType = Enum.ScaleType.Slice,
		SliceCenter = SHADOW_SLICE,
		SliceScale = (spread or 24) / 24,
		ZIndex = math.max((target.ZIndex or 1) - 1, 0),
		Parent = target.Parent,
	})

	local restingBg = target.BackgroundTransparency

	local function sync(instant)
		if not shadowImg or not shadowImg.Parent or not target or not target.Parent then
			return
		end
		local size = target.AbsoluteSize
		local center = target.AbsolutePosition - shadowImg.Parent.AbsolutePosition + size / 2
		local opacity = math.clamp((1 - target.BackgroundTransparency) / math.max(1 - restingBg, 0.05), 0, 1)
		local goalPos = UDim2.fromOffset(center.X, center.Y + (offsetY or 6))
		local goalSize = UDim2.fromOffset(size.X + (spread or 24) * 2, size.Y + (spread or 24) * 2)
		local goalTrans = 1 - (1 - (baseTransparency or 0.42)) * opacity

		shadowImg.Visible = target.Visible

		if instant then
			shadowImg.Position = goalPos
			shadowImg.Size = goalSize
			shadowImg.ImageTransparency = goalTrans
		else
			tween(shadowImg, lag, {
				Position = goalPos,
				Size = goalSize,
				ImageTransparency = goalTrans,
			}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
		end
	end

	for _, prop in ipairs({ "AbsolutePosition", "AbsoluteSize", "Visible", "BackgroundTransparency" }) do
		target:GetPropertyChangedSignal(prop):Connect(function()
			sync(false)
		end)
	end
	task.defer(function()
		sync(true)
	end)

	return shadowImg, sync
end

local function bindTheme(instance, prop, themeKey, duration)
	table.insert(themedObjects, {
		Instance = instance,
		Property = prop,
		Key = themeKey,
		Duration = duration or 0.25,
	})
end

local function applyThemeGradient(gradient, duration)
	if not gradient or not gradient.Parent then
		return
	end
	local startColor = Theme.GradStart or Color3.fromRGB(255, 255, 255)
	local endColor = Theme.GradEnd or Color3.fromRGB(176, 178, 188)
	local targetSeq = ColorSequence.new(startColor, endColor)
	if duration and duration > 0 then
		local currentSeq = gradient.Color
		local proxy = Instance.new("Color3Value")
		proxy.Value = currentSeq.Keypoints[1].Value
		local endProxy = Instance.new("Color3Value")
		endProxy.Value = currentSeq.Keypoints[#currentSeq.Keypoints].Value

		local function sync()
			if gradient and gradient.Parent then
				gradient.Color = ColorSequence.new(proxy.Value, endProxy.Value)
			end
		end

		local t1 = tween(proxy, duration, { Value = startColor }, Enum.EasingStyle.Quad)
		tween(endProxy, duration, { Value = endColor }, Enum.EasingStyle.Quad)
		local conn = proxy:GetPropertyChangedSignal("Value"):Connect(sync)
		local conn2 = endProxy:GetPropertyChangedSignal("Value"):Connect(sync)
		if t1 then
			t1.Completed:Connect(function()
				conn:Disconnect()
				conn2:Disconnect()
				proxy:Destroy()
				endProxy:Destroy()
				if gradient and gradient.Parent then
					gradient.Color = targetSeq
				end
			end)
		else
			conn:Disconnect()
			conn2:Disconnect()
			proxy:Destroy()
			endProxy:Destroy()
			gradient.Color = targetSeq
		end
	else
		gradient.Color = targetSeq
	end
end

local function applyThemeToAll()
	for i = #themedObjects, 1, -1 do
		local item = themedObjects[i]
		if not item.Instance or not item.Instance.Parent then
			table.remove(themedObjects, i)
		elseif item.Property == "ThemeGradient" and item.Instance:IsA("UIGradient") then
			applyThemeGradient(item.Instance, item.Duration)
		else
			local color = Theme[item.Key]
			if color then
				if item.Duration > 0 then
					tween(item.Instance, item.Duration, { [item.Property] = color }, Enum.EasingStyle.Quad)
				else
					item.Instance[item.Property] = color
				end
			end
		end
	end
end

local function getSafeGuiParent(customParent)
	if customParent then
		return customParent
	end
	if type(gethui) == "function" then
		local ok, result = pcall(gethui)
		if ok and result then
			return result
		end
	end
	local ok, result = pcall(function()
		return CoreGui
	end)
	if ok and result then
		local testOk = pcall(function()
			local f = Instance.new("Folder")
			f.Parent = result
			f:Destroy()
		end)
		if testOk then
			return result
		end
	end
	local player = Players.LocalPlayer
	return player and player:WaitForChild("PlayerGui")
end

local function corner(radius)
	return create("UICorner", { CornerRadius = UDim.new(0, radius) })
end

local function pill()
	return create("UICorner", { CornerRadius = UDim.new(1, 0) })
end

local function border(transparency, themeKey)
	local stroke = create("UIStroke", {
		Color = Theme[themeKey or "Stroke"],
		Transparency = transparency,
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	})
	bindTheme(stroke, "Color", themeKey or "Stroke")
	return stroke
end

local function safeCall(callback, ...)
	if typeof(callback) ~= "function" then
		return
	end
	task.spawn(function(...)
		local ok, message = pcall(callback, ...)
		if not ok then
			warn("[SoraLibrary] Callback error: " .. tostring(message))
		end
	end, ...)
end

local function resolveConfig(first, second)
	if typeof(first) == "table" then
		return first
	end
	local config = { Name = first }
	if typeof(second) == "function" then
		config.Callback = second
	end
	return config
end

local function nameOf(config, fallback)
	local name = config.Name or config.Title or config.Text
	if name == nil then
		return fallback
	end
	return tostring(name)
end

local function decimalsOf(number)
	local text = tostring(number)
	local dot = string.find(text, ".", 1, true)
	if not dot or string.find(text, "e", 1, true) then
		return 0
	end
	return math.min(#text - dot, 6)
end

local function isPress(input)
	return input.UserInputType == MouseButton1 or input.UserInputType == Touch
end

local function hasEnded(input)
	local state = input.UserInputState
	return state == Enum.UserInputState.End or state == Enum.UserInputState.Cancel
end

local function colorToHex(color)
	return string.format("#%02X%02X%02X", math.floor(color.R * 255 + 0.5), math.floor(color.G * 255 + 0.5), math.floor(color.B * 255 + 0.5))
end

local function fadeContainer(container, targetAlpha, duration, onComplete)
	if not container or not container.Parent then
		if onComplete then
			onComplete()
		end
		return
	end
	duration = duration or 0.25
	local lastTween = nil

	local function applyOne(obj)
		if obj:IsA("GuiObject") then
			local goal = {}
			local baseBg = obj:GetAttribute("_BaseBgTrans")
			if baseBg == nil then
				baseBg = obj.BackgroundTransparency
				obj:SetAttribute("_BaseBgTrans", baseBg)
			end
			if baseBg < 1 then
				goal.BackgroundTransparency = targetAlpha >= 1 and 1 or math.clamp(baseBg + (1 - baseBg) * targetAlpha, 0, 1)
			end

			if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
				local baseTxt = obj:GetAttribute("_BaseTextTrans")
				if baseTxt == nil then
					baseTxt = obj.TextTransparency
					obj:SetAttribute("_BaseTextTrans", baseTxt)
				end
				goal.TextTransparency = targetAlpha >= 1 and 1 or math.clamp(baseTxt + (1 - baseTxt) * targetAlpha, 0, 1)
			end

			if obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
				local baseImg = obj:GetAttribute("_BaseImgTrans")
				if baseImg == nil then
					baseImg = obj.ImageTransparency
					obj:SetAttribute("_BaseImgTrans", baseImg)
				end
				goal.ImageTransparency = targetAlpha >= 1 and 1 or math.clamp(baseImg + (1 - baseImg) * targetAlpha, 0, 1)
			end

			if obj:IsA("ScrollingFrame") then
				local baseBar = obj:GetAttribute("_BaseBarTrans")
				if baseBar == nil then
					baseBar = obj.ScrollBarImageTransparency
					obj:SetAttribute("_BaseBarTrans", baseBar)
				end
				goal.ScrollBarImageTransparency = targetAlpha >= 1 and 1 or math.clamp(baseBar + (1 - baseBar) * targetAlpha, 0, 1)
			end

			if next(goal) ~= nil then
				local tw = tween(obj, duration, goal, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
				if tw then
					lastTween = tw
				end
			end
		elseif obj:IsA("UIStroke") then
			local baseStroke = obj:GetAttribute("_BaseStrokeTrans")
			if baseStroke == nil then
				baseStroke = obj.Transparency
				obj:SetAttribute("_BaseStrokeTrans", baseStroke)
			end
			local goalTrans = targetAlpha >= 1 and 1 or math.clamp(baseStroke + (1 - baseStroke) * targetAlpha, 0, 1)
			local tw = tween(obj, duration, { Transparency = goalTrans }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
			if tw then
				lastTween = tw
			end
		end
	end

	applyOne(container)
	for _, desc in ipairs(container:GetDescendants()) do
		applyOne(desc)
	end

	if onComplete then
		if lastTween then
			lastTween.Completed:Connect(function()
				onComplete()
			end)
		else
			task.delay(duration, onComplete)
		end
	end
end

----------------------------------------------------------------------
-- Dragging
----------------------------------------------------------------------

local activeDrags = {}

local function stopDrag(drag)
	local index = table.find(activeDrags, drag)
	if not index then
		return
	end
	table.remove(activeDrags, index)
	if drag.Connection then
		drag.Connection:Disconnect()
	end
	if drag.Stop then
		drag.Stop()
	end
end

local function startDrag(input, onMove, onStop)
	local drag = { Input = input, Move = onMove, Stop = onStop }
	table.insert(activeDrags, drag)
	drag.Connection = input.Changed:Connect(function()
		if hasEnded(input) then
			stopDrag(drag)
		end
	end)
	return drag
end

local function ownsInput(drag, input, mouseType)
	local source = drag.Input
	if input == source then
		return true
	end
	return source.UserInputType == MouseButton1 and input.UserInputType == mouseType
end

UserInputService.InputChanged:Connect(function(input)
	for _, drag in ipairs(activeDrags) do
		if ownsInput(drag, input, MouseMovement) then
			drag.Move(input.Position)
		end
	end
end)

UserInputService.InputEnded:Connect(function(input)
	for index = #activeDrags, 1, -1 do
		local drag = activeDrags[index]
		if drag and ownsInput(drag, input, MouseButton1) then
			stopDrag(drag)
		end
	end
end)

----------------------------------------------------------------------
-- Border Glow Hover / Press Feedback
----------------------------------------------------------------------

local function attachGlow(sources, card, stroke, onState)
	local hovered = {}
	local pressed = false

	local function isHovering()
		return next(hovered) ~= nil
	end

	local function render()
		local hovering = isHovering()
		local background = pressed and CARD_PRESS or CARD_IDLE
		tween(card, 0.18, { BackgroundTransparency = background }, Enum.EasingStyle.Quad)
		if stroke then
			tween(stroke, 0.18, {
				Transparency = pressed and 0.12 or hovering and STROKE_HOVER or STROKE_IDLE,
				Color = hovering and Theme.Accent or Theme.Stroke,
			}, Enum.EasingStyle.Quad)
		end
		if onState then
			onState(hovering, pressed)
		end
	end

	for _, source in ipairs(sources) do
		source.InputBegan:Connect(function(input)
			local kind = input.UserInputType
			if kind == MouseMovement then
				hovered[source] = true
				render()
			elseif kind == Touch or kind == MouseButton1 then
				if kind == Touch then
					hovered[source] = true
				end
				pressed = true
				render()

				local connection
				connection = input.Changed:Connect(function()
					if hasEnded(input) then
						connection:Disconnect()
						pressed = false
						if kind == Touch then
							hovered[source] = nil
						end
						render()
					end
				end)
			end
		end)

		source.InputEnded:Connect(function(input)
			local kind = input.UserInputType
			if kind == MouseMovement then
				hovered[source] = nil
				render()
			elseif kind == Touch or kind == MouseButton1 then
				pressed = false
				if kind == Touch then
					hovered[source] = nil
				end
				render()
			end
		end)
	end

	return isHovering
end

----------------------------------------------------------------------
-- Small drawn glyphs
----------------------------------------------------------------------

local function drawChevron(parent, rotation, colorKey)
	local holder = create("Frame", {
		Name = "Chevron",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(12, 12),
		BackgroundTransparency = 1,
		Rotation = rotation or 0,
		Parent = parent,
	})
	for _, side in ipairs({ -1, 1 }) do
		local seg = create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, side * 2.5, 0.5, 0),
			Size = UDim2.fromOffset(7, 2),
			Rotation = -45 * side,
			BackgroundColor3 = Theme[colorKey or "SubText"],
			Parent = holder,
		}, { pill() })
		bindTheme(seg, "BackgroundColor3", colorKey or "SubText")
	end
	return holder
end

local function drawSideArrow(parent, pointingLeft, colorKey)
	local holder = create("Frame", {
		Name = "SideArrow",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.fromOffset(10, 16),
		BackgroundTransparency = 1,
		Parent = parent,
	})
	local dir = pointingLeft and -1 or 1
	local topBar = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, -3.5),
		Size = UDim2.fromOffset(8, 2),
		Rotation = 45 * dir,
		BackgroundColor3 = Theme[colorKey or "Text"],
		Parent = holder,
	}, { pill() })
	bindTheme(topBar, "BackgroundColor3", colorKey or "Text")

	local botBar = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 3.5),
		Size = UDim2.fromOffset(8, 2),
		Rotation = -45 * dir,
		BackgroundColor3 = Theme[colorKey or "Text"],
		Parent = holder,
	}, { pill() })
	bindTheme(botBar, "BackgroundColor3", colorKey or "Text")

	return holder, topBar, botBar
end

----------------------------------------------------------------------
-- Element building blocks & Inline Tooltips
----------------------------------------------------------------------

local function attachTooltip(parent, ownerWindow, tooltipText, xOffset, yOffset)
	if not tooltipText or tostring(tooltipText) == "" or not ownerWindow then
		return nil
	end

	local badge = create("TextButton", {
		Name = "TooltipBadge",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, xOffset, 0, yOffset),
		Size = UDim2.fromOffset(15, 15),
		BackgroundColor3 = Theme.Surface,
		BackgroundTransparency = 0.85,
		FontFace = Fonts.Bold,
		Text = "?",
		TextColor3 = Theme.SubText,
		TextSize = 10,
		AutoButtonColor = false,
		ZIndex = 4,
		Parent = parent,
	}, { pill(), border(0.75, "Stroke") })
	bindTheme(badge, "BackgroundColor3", "Surface")
	bindTheme(badge, "TextColor3", "SubText")

	local text = tostring(tooltipText)
	badge.InputBegan:Connect(function(input)
		if input.UserInputType == MouseMovement or input.UserInputType == Touch then
			tween(badge, 0.14, { TextColor3 = Theme.Accent, BackgroundTransparency = 0.72 }, Enum.EasingStyle.Quad)
			ownerWindow:_showTooltip(text, badge)
		end
	end)
	badge.InputEnded:Connect(function(input)
		if input.UserInputType == MouseMovement or input.UserInputType == Touch then
			tween(badge, 0.14, { TextColor3 = Theme.SubText, BackgroundTransparency = 0.85 }, Enum.EasingStyle.Quad)
			ownerWindow:_hideTooltip(badge)
		end
	end)

	return badge
end

local function addHeader(parent, name, description, rowHeight, widthScale, widthOffset, tooltip, ownerWindow)
	local titleHeight = description and 18 or rowHeight
	local title = create("TextLabel", {
		Name = "Title",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 14, 0, description and 10 or 0),
		Size = UDim2.new(widthScale, tooltip and (widthOffset - 22) or widthOffset, 0, titleHeight),
		FontFace = Fonts.SemiBold,
		Text = name,
		TextColor3 = Theme.Text,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = parent,
	})
	bindTheme(title, "TextColor3", "Text")

	if tooltip and tostring(tooltip) ~= "" and ownerWindow then
		local badgeY = description and 19 or (rowHeight / 2)
		local badge = attachTooltip(parent, ownerWindow, tooltip, 14, badgeY)
		if badge then
			local function syncPos()
				if not title or not title.Parent or not badge or not badge.Parent then
					return
				end
				local textWidth = math.min(title.TextBounds.X, math.max(title.AbsoluteSize.X, 1))
				badge.Position = UDim2.new(0, 14 + textWidth + 6, 0, badgeY)
			end
			title:GetPropertyChangedSignal("TextBounds"):Connect(syncPos)
			title:GetPropertyChangedSignal("AbsoluteSize"):Connect(syncPos)
			task.defer(syncPos)
		end
	end

	if description then
		local desc = create("TextLabel", {
			Name = "Description",
			BackgroundTransparency = 1,
			Position = UDim2.new(0, 14, 0, 29),
			Size = UDim2.new(widthScale, widthOffset, 0, 16),
			FontFace = Fonts.Regular,
			Text = tostring(description),
			TextColor3 = Theme.SubText,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Parent = parent,
		})
		bindTheme(desc, "TextColor3", "SubText")
	end

	return title
end

local function rowHeightFor(config)
	return config.Description and ROW_HEIGHT_WITH_DESCRIPTION or ROW_HEIGHT
end

local function animateElementVisibility(instance, show, onComplete)
	if not instance or not instance.Parent then
		return
	end
	local uiScale = instance:FindFirstChildOfClass("UIScale")
	if not uiScale then
		uiScale = Instance.new("UIScale")
		uiScale.Scale = show and 0.86 or 1
		uiScale.Parent = instance
	end

	local stroke = instance:FindFirstChildOfClass("UIStroke")

	if show then
		instance.Visible = true
		uiScale.Scale = 0.88
		if stroke then
			stroke.Transparency = 1
		end
		local t1 = tween(uiScale, 0.22, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		if stroke then
			tween(stroke, 0.2, { Transparency = STROKE_IDLE }, Enum.EasingStyle.Quad)
		end
		if t1 then
			t1.Completed:Connect(function()
				if onComplete then
					onComplete()
				end
			end)
		elseif onComplete then
			onComplete()
		end
	else
		if not instance.Visible then
			if onComplete then
				onComplete()
			end
			return
		end
		local t1 = tween(uiScale, 0.15, { Scale = 0.88 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
		if stroke then
			tween(stroke, 0.14, { Transparency = 1 }, Enum.EasingStyle.Quad)
		end
		if t1 then
			t1.Completed:Connect(function()
				if instance and instance.Parent then
					instance.Visible = false
					uiScale.Scale = 1
					if stroke then
						stroke.Transparency = STROKE_IDLE
					end
				end
				if onComplete then
					onComplete()
				end
			end)
		else
			instance.Visible = false
			uiScale.Scale = 1
			if onComplete then
				onComplete()
			end
		end
	end
end

local function finishElement(element, instance, searchText, ownerTab)
	element.Instance = instance
	element._searchText = string.lower(tostring(searchText or ""))
	element._visibleByUser = true

	function element:SetVisible(visible)
		local flag = visible and true or false
		element._visibleByUser = flag
		animateElementVisibility(instance, flag, function()
			if ownerTab and ownerTab._refreshEmptyState then
				ownerTab:_refreshEmptyState()
			end
		end)
		if ownerTab and ownerTab._refreshEmptyState then
			ownerTab:_refreshEmptyState()
		end
	end

	function element:Destroy()
		instance:Destroy()
		if ownerTab and ownerTab._refreshEmptyState then
			ownerTab:_refreshEmptyState()
		end
	end

	if ownerTab and ownerTab._refreshEmptyState then
		ownerTab:_refreshEmptyState()
	end

	return element
end

local function setFlag(config, value)
	if config.Flag ~= nil then
		Library.Flags[config.Flag] = value
	end
end

----------------------------------------------------------------------
-- Tab
----------------------------------------------------------------------

local Tab = {}
Tab.__index = Tab

function Tab:_nextOrder()
	self._order += 1
	return self._order
end

function Tab:_hasAnyVisibleElement()
	if not self._page then
		return false
	end
	for _, child in ipairs(self._page:GetChildren()) do
		if child:IsA("GuiObject") and child.Visible then
			return true
		end
	end
	return false
end

function Tab:_refreshEmptyState()
	local isEmpty = not self:_hasAnyVisibleElement()
	if self._window and self._window._current == self and self._window._emptyOverlay then
		self._window._emptyOverlay.Visible = isEmpty
	end
	if self._updateCanvas then
		self._updateCanvas()
	end
end

function Tab:_registerSearchable(element, keywords)
	if not self._searchable then
		self._searchable = {}
	end
	table.insert(self._searchable, {
		Element = element,
		HomeTab = self,
		HomeOrder = element.Instance and element.Instance.LayoutOrder or 0,
		Keywords = string.lower(tostring(keywords or "") .. " " .. tostring(self.Name or "")),
	})
end

local function setCrossTabBadge(instance, show, tabName)
	if not instance then
		return
	end
	local badge = instance:FindFirstChild("_CrossTabBadge")
	if show then
		if not badge then
			badge = create("TextLabel", {
				Name = "_CrossTabBadge",
				AnchorPoint = Vector2.new(0, 0),
				Position = UDim2.new(0, 14, 0, 2),
				Size = UDim2.fromOffset(0, 14),
				AutomaticSize = Enum.AutomaticSize.X,
				BackgroundColor3 = Theme.Accent,
				BackgroundTransparency = 0.2,
				FontFace = Fonts.Bold,
				Text = string.upper(tostring(tabName or "TAB")),
				TextColor3 = Theme.AccentText,
				TextSize = 9,
				ZIndex = 5,
				Parent = instance,
			}, {
				corner(4),
				border(0.65, "Stroke"),
				create("UIPadding", { PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5) }),
			})
			bindTheme(badge, "BackgroundColor3", "Accent")
			bindTheme(badge, "TextColor3", "AccentText")
		else
			badge.Text = string.upper(tostring(tabName or "TAB"))
			badge.Visible = true
		end
	elseif badge then
		badge.Visible = false
	end
end

function Tab:RestoreSearchState()
	self._searchToken = (self._searchToken or 0) + 1
	if self._searchable then
		for _, entry in ipairs(self._searchable) do
			local elem = entry.Element
			if elem and elem.Instance and elem.Instance.Parent then
				if elem.Instance.Parent ~= self._page then
					elem.Instance.Parent = self._page
				end
				elem.Instance.LayoutOrder = entry.HomeOrder
				setCrossTabBadge(elem.Instance, false)
				local shouldShow = elem._visibleByUser ~= false
				elem.Instance.Visible = shouldShow
				local uiScale = elem.Instance:FindFirstChildOfClass("UIScale")
				if uiScale then
					uiScale.Scale = 1
				end
			end
		end
	end
	self:_refreshEmptyState()
	if self._updateCanvas then
		self._updateCanvas()
	end
end

function Tab:_card(height, clickable)
	local card = Instance.new(clickable and "TextButton" or "Frame")
	card.Name = "Element"
	card.Size = UDim2.new(1, 0, 0, height)
	card.BackgroundColor3 = Theme.Surface
	card.BackgroundTransparency = CARD_IDLE
	card.BorderSizePixel = 0
	card.LayoutOrder = self:_nextOrder()
	if clickable then
		card.Text = ""
		card.AutoButtonColor = false
	end
	corner(8).Parent = card
	bindTheme(card, "BackgroundColor3", "Surface")
	local stroke = border(STROKE_IDLE, "Stroke")
	stroke.Parent = card
	card.Parent = self._page
	return card, stroke
end

function Tab:AddSection(first)
	local config = resolveConfig(first)
	local title = nameOf(config, "Section")
	local label = create("TextLabel", {
		Name = "Section",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 26),
		FontFace = Fonts.Bold,
		Text = string.upper(title),
		TextColor3 = Theme.SubText,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Bottom,
		LayoutOrder = self:_nextOrder(),
		Parent = self._page,
	}, {
		create("UIPadding", { PaddingLeft = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4) }),
	})
	bindTheme(label, "TextColor3", "SubText")

	local element = {}
	function element:Set(text)
		label.Text = string.upper(tostring(text))
	end
	local finished = finishElement(element, label, title, self)
	self:_registerSearchable(finished, title)
	return finished
end

function Tab:AddLabel(first)
	local config = resolveConfig(first)
	local text = nameOf(config, "Label")
	local label = create("TextLabel", {
		Name = "Label",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		FontFace = Fonts.Regular,
		Text = text,
		TextColor3 = Theme.SubText,
		TextSize = 12,
		TextWrapped = true,
		RichText = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		LayoutOrder = self:_nextOrder(),
		Parent = self._page,
	}, {
		create("UIPadding", { PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4) }),
	})
	bindTheme(label, "TextColor3", "SubText")

	local element = {}
	function element:Set(newText)
		label.Text = tostring(newText)
	end
	local finished = finishElement(element, label, text, self)
	self:_registerSearchable(finished, text)
	return finished
end

function Tab:AddDivider()
	local line = create("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 0, 0.5, 0),
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundColor3 = Theme.Stroke,
		BackgroundTransparency = 0.9,
	})
	bindTheme(line, "BackgroundColor3", "Stroke")

	local holder = create("Frame", {
		Name = "Divider",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 9),
		LayoutOrder = self:_nextOrder(),
		Parent = self._page,
	}, { line })
	return finishElement({}, holder, nil, self)
end

function Tab:AddParagraph(first, second)
	local config = typeof(first) == "table" and first or { Title = first, Content = second }
	local card = self:_card(0, false)
	card.AutomaticSize = Enum.AutomaticSize.Y

	create("UIPadding", {
		PaddingTop = UDim.new(0, 12),
		PaddingBottom = UDim.new(0, 12),
		PaddingLeft = UDim.new(0, 14),
		PaddingRight = UDim.new(0, 14),
		Parent = card,
	})
	create("UIListLayout", {
		Padding = UDim.new(0, 4),
		SortOrder = Enum.SortOrder.LayoutOrder,
		Parent = card,
	})

	local pTitle = tostring(config.Title or config.Name or "Paragraph")
	local pContent = tostring(config.Content or config.Description or "")

	local title = create("TextLabel", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		FontFace = Fonts.SemiBold,
		Text = pTitle,
		TextColor3 = Theme.Text,
		TextSize = 13,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		LayoutOrder = 1,
		Parent = card,
	})
	bindTheme(title, "TextColor3", "Text")

	local content = create("TextLabel", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		FontFace = Fonts.Regular,
		Text = pContent,
		TextColor3 = Theme.SubText,
		TextSize = 12,
		TextWrapped = true,
		RichText = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		LayoutOrder = 2,
		Parent = card,
	})
	bindTheme(content, "TextColor3", "SubText")

	local element = {}
	function element:Set(newConfig)
		if typeof(newConfig) ~= "table" then
			newConfig = { Content = newConfig }
		end
		if newConfig.Title ~= nil then
			title.Text = tostring(newConfig.Title)
		end
		if newConfig.Content ~= nil then
			content.Text = tostring(newConfig.Content)
		end
	end
	local finished = finishElement(element, card, pTitle .. " " .. pContent, self)
	self:_registerSearchable(finished, pTitle .. " " .. pContent)
	return finished
end

function Tab:AddButton(first, second)
	local config = resolveConfig(first, second)
	local btnName = nameOf(config, "Button")
	local card, stroke = self:_card(rowHeightFor(config), true)
	local title = addHeader(card, btnName, config.Description, ROW_HEIGHT, 1, -52, config.Tooltip, self._window)

	local arrow = drawChevron(card, -90)
	arrow.Position = UDim2.new(1, -20, 0.5, 0)

	attachGlow({ card }, card, stroke, function(hovering)
		tween(arrow, 0.25, { Position = UDim2.new(1, hovering and -16 or -20, 0.5, 0) })
	end)

	local function fire()
		card.BackgroundTransparency = 0.72
		tween(card, 0.4, { BackgroundTransparency = CARD_IDLE }, Enum.EasingStyle.Quad)
		safeCall(config.Callback)
	end

	card.Activated:Connect(fire)

	local element = {}
	function element:Fire()
		fire()
	end
	function element:SetText(text)
		title.Text = tostring(text)
	end
	local finished = finishElement(element, card, btnName .. " " .. tostring(config.Description or "") .. " button", self)
	self:_registerSearchable(finished, btnName .. " " .. tostring(config.Description or "") .. " button")
	return finished
end

function Tab:AddDestroyButton(first, second)
	local config = resolveConfig(first, second)
	if config.Name == nil and config.Title == nil and config.Text == nil then
		config.Name = "Destroy UI"
	end
	if config.Description == nil then
		config.Description = "Completely removes Sora Library and all UI elements"
	end

	local btnName = nameOf(config, "Destroy UI")
	local card, stroke = self:_card(rowHeightFor(config), true)
	local title = addHeader(card, btnName, config.Description, ROW_HEIGHT, 1, -92, config.Tooltip, self._window)
	title.TextColor3 = Color3.fromRGB(245, 102, 102)

	local pillBadge = create("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -12, 0.5, 0),
		Size = UDim2.fromOffset(64, 24),
		BackgroundColor3 = Color3.fromRGB(215, 58, 66),
		BackgroundTransparency = 0.16,
		Parent = card,
	}, {
		corner(6),
		border(0.65, "Stroke"),
		create("TextLabel", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			FontFace = Fonts.SemiBold,
			Text = "UNLOAD",
			TextColor3 = Color3.fromRGB(255, 255, 255),
			TextSize = 10,
		}),
	})

	attachGlow({ card }, card, stroke, function(hovering)
		tween(pillBadge, 0.2, { BackgroundTransparency = hovering and 0.04 or 0.16 }, Enum.EasingStyle.Quad)
	end)

	local win = self._window
	local function requestUnload()
		if win then
			win:PromptUnload(config.Callback)
		else
			Library:PromptUnload(config.Callback)
		end
	end

	card.Activated:Connect(requestUnload)

	local element = {}
	function element:Fire()
		requestUnload()
	end
	local finished = finishElement(element, card, btnName .. " " .. tostring(config.Description or "") .. " button", self)
	self:_registerSearchable(finished, btnName .. " " .. tostring(config.Description or "") .. " button")
	return finished
end

function Tab:AddToggle(first, second)
	local config = resolveConfig(first, second)
	local toggleName = nameOf(config, "Toggle")
	local value = config.Default == true
	local pressed = false

	local card, stroke = self:_card(rowHeightFor(config), true)
	addHeader(card, toggleName, config.Description, ROW_HEIGHT, 1, -76, config.Tooltip, self._window)

	local track = create("Frame", {
		Name = "Switch",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -12, 0.5, 0),
		Size = UDim2.fromOffset(38, 22),
		BackgroundColor3 = Theme.Muted,
		Parent = card,
	}, { pill(), border(0.75, "Stroke") })

	local knob = create("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 3, 0.5, 0),
		Size = UDim2.fromOffset(16, 16),
		BackgroundColor3 = Theme.SubText,
		Parent = track,
	}, { pill(), border(0.75, "Stroke") })

	local function render(instant)
		local duration = instant and 0 or 0.28
		local width = pressed and 21 or 16
		tween(track, duration, { BackgroundColor3 = value and Theme.Accent or Theme.Muted })
		tween(knob, duration, {
			Size = UDim2.fromOffset(width, 16),
			Position = UDim2.new(0, value and (35 - width) or 3, 0.5, 0),
			BackgroundColor3 = value and Theme.AccentText or Theme.SubText,
			BackgroundTransparency = pressed and 0.3 or 0,
		})
	end

	local element = { Value = value }

	function element:Set(newValue, silent)
		newValue = newValue and true or false
		if newValue == value then
			return
		end
		value = newValue
		element.Value = value
		setFlag(config, value)
		render(false)
		if not silent then
			safeCall(config.Callback, value)
		end
	end

	function element:Get()
		return value
	end

	attachGlow({ card }, card, stroke, function(_, isPressed)
		if pressed ~= isPressed then
			pressed = isPressed
			render(false)
		end
	end)

	card.Activated:Connect(function()
		element:Set(not value)
	end)

	setFlag(config, value)
	render(true)
	local finished = finishElement(element, card, toggleName .. " " .. tostring(config.Description or "") .. " toggle", self)
	self:_registerSearchable(finished, toggleName .. " " .. tostring(config.Description or "") .. " toggle")
	return finished
end

function Tab:AddSlider(first, second)
	local config = resolveConfig(first, second)
	local sliderName = nameOf(config, "Slider")
	local minimum = tonumber(config.Min) or 0
	local maximum = tonumber(config.Max) or 100
	if maximum <= minimum then
		maximum = minimum + 1
	end
	local step = tonumber(config.Increment or config.Step) or 1
	if step <= 0 then
		step = 1
	end
	local decimals = decimalsOf(step)
	local suffix = config.Suffix and tostring(config.Suffix) or ""
	local page = self._page
	local hasDescription = config.Description ~= nil

	local card, stroke = self:_card(hasDescription and 74 or 58, false)
	addHeader(card, sliderName, config.Description, 36, 1, -100, config.Tooltip, self._window)

	local valueLabel = create("TextLabel", {
		Name = "Value",
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -14, 0, hasDescription and 10 or 0),
		Size = UDim2.fromOffset(76, hasDescription and 18 or 36),
		FontFace = Fonts.Medium,
		Text = "",
		TextColor3 = Theme.SubText,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Right,
		Parent = card,
	})
	bindTheme(valueLabel, "TextColor3", "SubText")

	local hitArea = create("TextButton", {
		Name = "Track",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 14, 1, -16),
		Size = UDim2.new(1, -28, 0, 26),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		Parent = card,
	})

	local rail = create("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 0, 0.5, 0),
		Size = UDim2.new(1, 0, 0, 5),
		BackgroundColor3 = Theme.Muted,
		BackgroundTransparency = 0.25,
		Parent = hitArea,
	}, { pill(), border(0.8, "Stroke") })
	bindTheme(rail, "BackgroundColor3", "Muted")

	local fill = create("Frame", {
		Size = UDim2.new(0, 0, 1, 0),
		BackgroundColor3 = Theme.Accent,
		Parent = rail,
	}, { pill() })
	bindTheme(fill, "BackgroundColor3", "Accent")

	local pillThumb = create("Frame", {
		Name = "PillThumb",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0, 0, 0.5, 0),
		Size = UDim2.fromOffset(20, 10),
		BackgroundColor3 = Theme.Accent,
		BackgroundTransparency = 0,
		ZIndex = 4,
		Parent = rail,
	}, { pill() })
	bindTheme(pillThumb, "BackgroundColor3", "Accent")

	local function snap(number)
		number = math.clamp(number, minimum, maximum)
		number = minimum + math.floor((number - minimum) / step + 0.5) * step
		number = math.clamp(number, minimum, maximum)
		local factor = 10 ^ decimals
		return math.floor(number * factor + 0.5) / factor
	end

	local value
	local dragging = false
	local hovering = false

	local function renderPill()
		local targetSize = dragging and UDim2.fromOffset(28, 14)
			or hovering and UDim2.fromOffset(23, 11)
			or UDim2.fromOffset(20, 10)
		local targetBg = dragging and 0.5 or 0

		tween(pillThumb, 0.16, {
			Size = targetSize,
			BackgroundTransparency = targetBg,
		}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		tween(valueLabel, 0.16, { TextColor3 = (dragging or hovering) and Theme.Text or Theme.SubText })
	end

	local element = {}

	function element:Set(newValue, silent, instant)
		newValue = snap(tonumber(newValue) or minimum)
		local changed = newValue ~= value
		value = newValue
		element.Value = value
		setFlag(config, value)

		local alpha = (value - minimum) / (maximum - minimum)
		valueLabel.Text = string.format("%." .. decimals .. "f", value) .. suffix
		if instant then
			fill.Size = UDim2.new(alpha, 0, 1, 0)
			pillThumb.Position = UDim2.new(alpha, 0, 0.5, 0)
		else
			tween(fill, 0.11, { Size = UDim2.new(alpha, 0, 1, 0) }, Enum.EasingStyle.Quad)
			tween(pillThumb, 0.11, { Position = UDim2.new(alpha, 0, 0.5, 0) }, Enum.EasingStyle.Quad)
		end

		if changed and not silent then
			safeCall(config.Callback, value)
		end
	end

	function element:Get()
		return value
	end

	local function setFromScreenX(x)
		local width = math.max(rail.AbsoluteSize.X, 1)
		local alpha = math.clamp((x - rail.AbsolutePosition.X) / width, 0, 1)
		element:Set(minimum + (maximum - minimum) * alpha)
	end

	hitArea.InputBegan:Connect(function(input)
		if not isPress(input) or dragging then
			return
		end
		dragging = true
		page.ScrollingEnabled = false
		renderPill()
		setFromScreenX(input.Position.X)

		startDrag(input, function(position)
			setFromScreenX(position.X)
		end, function()
			dragging = false
			page.ScrollingEnabled = true
			renderPill()
		end)
	end)

	attachGlow({ card, hitArea }, card, stroke, function(isHovering)
		if hovering ~= isHovering then
			hovering = isHovering
			renderPill()
		end
	end)

	element:Set(config.Default ~= nil and config.Default or minimum, true, true)
	local finished = finishElement(element, card, sliderName .. " " .. tostring(config.Description or "") .. " slider", self)
	self:_registerSearchable(finished, sliderName .. " " .. tostring(config.Description or "") .. " slider")
	return finished
end

function Tab:AddDropdown(first, second)
	local config = resolveConfig(first, second)
	local ddName = nameOf(config, "Dropdown")
	local multi = config.Multi == true
	local OPTION_HEIGHT = 30
	local OPTION_GAP = 4
	local MAX_VISIBLE = 5

	local options = {}
	local selected = {}
	local entries = {}
	local open = false

	local card, stroke = self:_card(ROW_HEIGHT, false)
	card.ClipsDescendants = true

	local header = create("TextButton", {
		Name = "Header",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, ROW_HEIGHT),
		Text = "",
		AutoButtonColor = false,
		Parent = card,
	})
	addHeader(header, ddName, nil, ROW_HEIGHT, 0.5, -14, config.Tooltip, self._window)

	local valueLabel = create("TextLabel", {
		Name = "Value",
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -36, 0, 0),
		Size = UDim2.new(0.5, -44, 0, ROW_HEIGHT),
		FontFace = Fonts.Regular,
		Text = "",
		TextColor3 = Theme.SubText,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Right,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = header,
	})
	bindTheme(valueLabel, "TextColor3", "SubText")

	local arrow = drawChevron(header, 0)
	arrow.Position = UDim2.new(1, -20, 0.5, 0)

	local list = create("ScrollingFrame", {
		Name = "Options",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 8, 0, ROW_HEIGHT),
		Size = UDim2.new(1, -16, 0, 0),
		CanvasSize = UDim2.new(0, 0, 0, 0),
		ScrollBarThickness = 2,
		ScrollBarImageColor3 = Theme.Stroke,
		ScrollBarImageTransparency = 0.72,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		Parent = card,
	}, {
		create("UIListLayout", { Padding = UDim.new(0, OPTION_GAP), SortOrder = Enum.SortOrder.LayoutOrder }),
	})
	bindTheme(list, "ScrollBarImageColor3", "Stroke")

	local function listHeight()
		local visible = math.min(#options, MAX_VISIBLE)
		if visible == 0 then
			return 0
		end
		return visible * (OPTION_HEIGHT + OPTION_GAP) - OPTION_GAP
	end

	local function currentValue()
		if multi then
			local values = {}
			for _, option in ipairs(options) do
				if selected[option] then
					table.insert(values, option)
				end
			end
			return values
		end
		for _, option in ipairs(options) do
			if selected[option] then
				return option
			end
		end
		return nil
	end

	local function renderOption(option)
		local entry = entries[option]
		if not entry then
			return
		end
		local isSelected = selected[option] == true
		tween(entry.Button, 0.18, {
			BackgroundTransparency = isSelected and 0.9 or entry.Hover and 0.94 or 1,
		}, Enum.EasingStyle.Quad)
		tween(entry.Label, 0.18, {
			TextColor3 = (isSelected or entry.Hover) and Theme.Text or Theme.SubText,
		}, Enum.EasingStyle.Quad)
		tween(entry.Dot, 0.18, { BackgroundTransparency = isSelected and 0 or 1 }, Enum.EasingStyle.Quad)
	end

	local function renderAll()
		local value = currentValue()
		if multi then
			local names = {}
			for _, option in ipairs(value) do
				table.insert(names, tostring(option))
			end
			valueLabel.Text = #names > 0 and table.concat(names, ", ") or "None"
		else
			valueLabel.Text = value ~= nil and tostring(value) or "Select"
		end
		for _, option in ipairs(options) do
			renderOption(option)
		end
		setFlag(config, value)
	end

	local function renderOpenState()
		local height = ROW_HEIGHT
		if open and #options > 0 then
			height = ROW_HEIGHT + listHeight() + 8
		end
		list.Size = UDim2.new(1, -16, 0, listHeight())
		tween(card, 0.3, { Size = UDim2.new(1, 0, 0, height) })
		tween(arrow, 0.3, { Rotation = open and 180 or 0 })
	end

	local element = {}

	local function choose(option)
		if multi then
			selected[option] = (not selected[option]) or nil
		else
			selected = { [option] = true }
			open = false
			renderOpenState()
		end
		renderAll()
		element.Value = currentValue()
		safeCall(config.Callback, element.Value)
	end

	local function buildOptions()
		for _, entry in pairs(entries) do
			entry.Button:Destroy()
		end
		table.clear(entries)

		for index, option in ipairs(options) do
			local button = create("TextButton", {
				Size = UDim2.new(1, 0, 0, OPTION_HEIGHT),
				BackgroundColor3 = Theme.Surface,
				BackgroundTransparency = 1,
				Text = "",
				AutoButtonColor = false,
				LayoutOrder = index,
				Parent = list,
			}, { corner(6), border(0.85, "Stroke") })
			bindTheme(button, "BackgroundColor3", "Surface")

			local label = create("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.new(0, 10, 0, 0),
				Size = UDim2.new(1, -32, 1, 0),
				FontFace = Fonts.Regular,
				Text = tostring(option),
				TextColor3 = Theme.SubText,
				TextSize = 12,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Parent = button,
			})

			local dot = create("Frame", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -10, 0.5, 0),
				Size = UDim2.fromOffset(6, 6),
				BackgroundColor3 = Theme.Accent,
				BackgroundTransparency = 1,
				Parent = button,
			}, { pill() })
			bindTheme(dot, "BackgroundColor3", "Accent")

			local entry = { Button = button, Label = label, Dot = dot, Hover = false }
			entries[option] = entry

			button.InputBegan:Connect(function(input)
				if input.UserInputType == MouseMovement then
					entry.Hover = true
					renderOption(option)
				end
			end)
			button.InputEnded:Connect(function(input)
				if input.UserInputType == MouseMovement then
					entry.Hover = false
					renderOption(option)
				end
			end)
			button.Activated:Connect(function()
				choose(option)
			end)
		end

		local total = #options * (OPTION_HEIGHT + OPTION_GAP) - OPTION_GAP
		list.CanvasSize = UDim2.new(0, 0, 0, math.max(total, 0))
	end

	local function applySelection(value)
		selected = {}
		if multi then
			if typeof(value) == "table" then
				for _, option in ipairs(value) do
					if table.find(options, option) then
						selected[option] = true
					end
				end
			elseif value ~= nil and table.find(options, value) then
				selected[value] = true
			end
		elseif value ~= nil and table.find(options, value) then
			selected[value] = true
		end
	end

	function element:Set(value, silent)
		applySelection(value)
		renderAll()
		element.Value = currentValue()
		if not silent then
			safeCall(config.Callback, element.Value)
		end
	end

	function element:Get()
		return currentValue()
	end

	function element:Refresh(newOptions, keepSelection)
		local previous = currentValue()
		options = {}
		for _, option in ipairs(newOptions or {}) do
			table.insert(options, option)
		end
		buildOptions()
		applySelection(keepSelection and previous or nil)
		renderAll()
		element.Value = currentValue()
		renderOpenState()
	end

	function element:SetOpen(isOpen)
		open = isOpen and true or false
		renderOpenState()
	end

	header.Activated:Connect(function()
		element:SetOpen(not open)
	end)

	attachGlow({ header }, card, stroke)

	for _, option in ipairs(config.Options or config.Values or {}) do
		table.insert(options, option)
	end
	buildOptions()
	applySelection(config.Default)
	renderAll()
	element.Value = currentValue()
	list.Size = UDim2.new(1, -16, 0, listHeight())

	local optionWords = table.concat(options, " ")
	local finished = finishElement(element, card, ddName .. " " .. optionWords .. " dropdown", self)
	self:_registerSearchable(finished, ddName .. " " .. optionWords .. " dropdown")
	return finished
end

function Tab:AddThemePicker(first, second)
	local config = resolveConfig(first, second)
	local themeNames = {}
	for name in pairs(Themes) do
		table.insert(themeNames, name)
	end
	table.sort(themeNames)

	local win = self._window
	return self:AddDropdown({
		Name = nameOf(config, "Theme"),
		Options = config.Options or themeNames,
		Default = config.Default or Library.ActiveTheme,
		Flag = config.Flag,
		Tooltip = config.Tooltip,
		Callback = function(chosen)
			if win then
				win:SetTheme(chosen)
			else
				Library:SetTheme(chosen)
			end
			safeCall(config.Callback, chosen)
		end,
	})
end

function Tab:AddColorPicker(first, second)
	local config = resolveConfig(first, second)
	local cpName = nameOf(config, "Color Picker")
	local initialColor = typeof(config.Default) == "Color3" and config.Default or Color3.fromRGB(110, 165, 255)
	local hue, sat, val = initialColor:ToHSV()
	local open = false
	local page = self._page
	local EXPANDED_HEIGHT = ROW_HEIGHT + 132

	local card, stroke = self:_card(ROW_HEIGHT, false)
	card.ClipsDescendants = true

	local header = create("TextButton", {
		Name = "Header",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, ROW_HEIGHT),
		Text = "",
		AutoButtonColor = false,
		Parent = card,
	})
	addHeader(header, cpName, nil, ROW_HEIGHT, 1, -118, config.Tooltip, self._window)

	local hexLabel = create("TextLabel", {
		Name = "Hex",
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -50, 0.5, 0),
		Size = UDim2.fromOffset(60, 20),
		FontFace = Fonts.Medium,
		Text = colorToHex(initialColor),
		TextColor3 = Theme.SubText,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Right,
		Parent = header,
	})
	bindTheme(hexLabel, "TextColor3", "SubText")

	local swatch = create("Frame", {
		Name = "Swatch",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -14, 0.5, 0),
		Size = UDim2.fromOffset(28, 18),
		BackgroundColor3 = initialColor,
		Parent = header,
	}, { corner(5), border(0.55, "Stroke") })

	local pickerBody = create("Frame", {
		Name = "PickerBody",
		Position = UDim2.new(0, 12, 0, ROW_HEIGHT),
		Size = UDim2.new(1, -24, 0, 120),
		BackgroundTransparency = 1,
		Parent = card,
	})

	local svSquare = create("TextButton", {
		Name = "SVSquare",
		Position = UDim2.new(0, 0, 0, 0),
		Size = UDim2.new(1, 0, 0, 96),
		BackgroundColor3 = Color3.fromHSV(hue, 1, 1),
		Text = "",
		AutoButtonColor = false,
		ClipsDescendants = true,
		Parent = pickerBody,
	}, { corner(6), border(0.75, "Stroke") })

	create("Frame", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		ZIndex = 2,
		Parent = svSquare,
	}, {
		corner(6),
		create("UIGradient", {
			Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255)),
			Transparency = NumberSequence.new(0, 1),
		}),
	})

	create("Frame", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
		ZIndex = 3,
		Parent = svSquare,
	}, {
		corner(6),
		create("UIGradient", {
			Rotation = 90,
			Color = ColorSequence.new(Color3.fromRGB(0, 0, 0), Color3.fromRGB(0, 0, 0)),
			Transparency = NumberSequence.new(1, 0),
		}),
	})

	local svCursor = create("Frame", {
		Name = "Cursor",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(sat, 0, 1 - val, 0),
		Size = UDim2.fromOffset(10, 10),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		ZIndex = 5,
		Parent = svSquare,
	}, {
		pill(),
		create("UIStroke", { Color = Color3.fromRGB(0, 0, 0), Thickness = 1.5, Transparency = 0.25 }),
	})

	local hueBar = create("TextButton", {
		Name = "HueBar",
		Position = UDim2.new(0, 0, 0, 106),
		Size = UDim2.new(1, 0, 0, 12),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		Text = "",
		AutoButtonColor = false,
		Parent = pickerBody,
	}, {
		pill(),
		border(0.75, "Stroke"),
		create("UIGradient", {
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
				ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
				ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
				ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)),
				ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
				ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
				ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0)),
			}),
		}),
	})

	local hueCursor = create("Frame", {
		Name = "HueCursor",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(hue, 0, 0.5, 0),
		Size = UDim2.fromOffset(10, 14),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		ZIndex = 4,
		Parent = hueBar,
	}, {
		corner(3),
		create("UIStroke", { Color = Color3.fromRGB(0, 0, 0), Thickness = 1.2, Transparency = 0.25 }),
	})

	local element = { Value = initialColor }

	local function applyColor(silent)
		local color = Color3.fromHSV(hue, sat, val)
		element.Value = color
		setFlag(config, color)
		swatch.BackgroundColor3 = color
		svSquare.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
		svCursor.Position = UDim2.new(sat, 0, 1 - val, 0)
		hueCursor.Position = UDim2.new(hue, 0, 0.5, 0)
		hexLabel.Text = colorToHex(color)
		if not silent then
			safeCall(config.Callback, color)
		end
	end

	function element:Set(color, silent)
		if typeof(color) ~= "Color3" then
			return
		end
		hue, sat, val = color:ToHSV()
		applyColor(silent)
	end

	function element:Get()
		return element.Value
	end

	function element:SetOpen(isOpen)
		open = isOpen and true or false
		tween(card, 0.28, { Size = UDim2.new(1, 0, 0, open and EXPANDED_HEIGHT or ROW_HEIGHT) })
	end

	local function updateSV(pos)
		local w = math.max(svSquare.AbsoluteSize.X, 1)
		local h = math.max(svSquare.AbsoluteSize.Y, 1)
		sat = math.clamp((pos.X - svSquare.AbsolutePosition.X) / w, 0, 1)
		val = 1 - math.clamp((pos.Y - svSquare.AbsolutePosition.Y) / h, 0, 1)
		applyColor(false)
	end

	local function updateHue(pos)
		local w = math.max(hueBar.AbsoluteSize.X, 1)
		hue = math.clamp((pos.X - hueBar.AbsolutePosition.X) / w, 0, 1)
		applyColor(false)
	end

	svSquare.InputBegan:Connect(function(input)
		if not isPress(input) then
			return
		end
		page.ScrollingEnabled = false
		updateSV(input.Position)
		startDrag(input, updateSV, function()
			page.ScrollingEnabled = true
		end)
	end)

	hueBar.InputBegan:Connect(function(input)
		if not isPress(input) then
			return
		end
		page.ScrollingEnabled = false
		updateHue(input.Position)
		startDrag(input, updateHue, function()
			page.ScrollingEnabled = true
		end)
	end)

	header.Activated:Connect(function()
		element:SetOpen(not open)
	end)

	attachGlow({ header }, card, stroke)
	setFlag(config, initialColor)

	local finished = finishElement(element, card, cpName .. " color picker", self)
	self:_registerSearchable(finished, cpName .. " color picker")
	return finished
end

function Tab:AddInput(first, second)
	local config = resolveConfig(first, second)
	local inputName = nameOf(config, "Input")
	local card, stroke = self:_card(rowHeightFor(config), false)
	addHeader(card, inputName, config.Description, ROW_HEIGHT, 0.55, -22, config.Tooltip, self._window)

	local boxStroke = border(0.82, "Stroke")
	local box = create("TextBox", {
		Name = "Box",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -10, 0.5, 0),
		Size = UDim2.new(0.45, 0, 0, 28),
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundTransparency = 0.72,
		ClearTextOnFocus = false,
		ClipsDescendants = true,
		FontFace = Fonts.Regular,
		PlaceholderColor3 = Theme.SubText,
		PlaceholderText = tostring(config.Placeholder or "Type here"),
		Text = config.Default ~= nil and tostring(config.Default) or "",
		TextColor3 = Theme.Text,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = card,
	}, {
		corner(6),
		boxStroke,
		create("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }),
	})
	bindTheme(box, "TextColor3", "Text")
	bindTheme(box, "PlaceholderColor3", "SubText")

	local element = { Value = box.Text }

	if config.Numeric then
		box:GetPropertyChangedSignal("Text"):Connect(function()
			local cleaned = string.gsub(box.Text, "[^%d%.%-]", "")
			if cleaned ~= box.Text then
				box.Text = cleaned
			end
		end)
	end

	box.Focused:Connect(function()
		tween(boxStroke, 0.18, { Transparency = 0.35 }, Enum.EasingStyle.Quad)
		tween(box, 0.18, { BackgroundTransparency = 0.56 }, Enum.EasingStyle.Quad)
	end)

	box.FocusLost:Connect(function(enterPressed)
		tween(boxStroke, 0.18, { Transparency = 0.82 }, Enum.EasingStyle.Quad)
		tween(box, 0.18, { BackgroundTransparency = 0.72 }, Enum.EasingStyle.Quad)
		element.Value = box.Text
		setFlag(config, box.Text)
		safeCall(config.Callback, box.Text, enterPressed)
	end)

	function element:Set(text, silent)
		box.Text = tostring(text)
		element.Value = box.Text
		setFlag(config, box.Text)
		if not silent then
			safeCall(config.Callback, box.Text, false)
		end
	end

	function element:Get()
		return box.Text
	end

	attachGlow({ card, box }, card, stroke)
	setFlag(config, box.Text)
	local finished = finishElement(element, card, inputName .. " " .. tostring(config.Description or "") .. " input", self)
	self:_registerSearchable(finished, inputName .. " " .. tostring(config.Description or "") .. " input")
	return finished
end

function Tab:AddKeybind(first, second)
	local config = resolveConfig(first, second)
	local kbName = nameOf(config, "Keybind")
	local key = config.Default
	local listening = false

	local card, stroke = self:_card(rowHeightFor(config), true)
	addHeader(card, kbName, config.Description, ROW_HEIGHT, 1, -116, config.Tooltip, self._window)

	local badge = create("TextLabel", {
		Name = "Key",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -10, 0.5, 0),
		Size = UDim2.fromOffset(0, 26),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundTransparency = 0.72,
		FontFace = Fonts.Medium,
		Text = "",
		TextColor3 = Theme.Text,
		TextSize = 11,
		Parent = card,
	}, {
		corner(6),
		border(0.75, "Stroke"),
		create("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }),
		create("UISizeConstraint", { MinSize = Vector2.new(36, 26) }),
	})
	bindTheme(badge, "TextColor3", "Text")

	local function render()
		if listening then
			badge.Text = "..."
		else
			badge.Text = key and key.Name or "None"
		end
		tween(badge, 0.18, { BackgroundTransparency = listening and 0.52 or 0.72 }, Enum.EasingStyle.Quad)
	end

	local element = { Value = key }

	function element:Set(newKey, silent)
		key = newKey
		element.Value = key
		setFlag(config, key)
		render()
		if not silent then
			safeCall(config.ChangedCallback, key)
		end
	end

	function element:Get()
		return key
	end

	card.Activated:Connect(function()
		if listening then
			return
		end
		listening = true
		render()

		local connection
		connection = UserInputService.InputBegan:Connect(function(input)
			if input.UserInputType ~= Enum.UserInputType.Keyboard then
				return
			end
			connection:Disconnect()
			if input.KeyCode == Enum.KeyCode.Backspace then
				element:Set(nil)
			elseif input.KeyCode ~= Enum.KeyCode.Escape then
				element:Set(input.KeyCode)
			end
			task.defer(function()
				listening = false
				render()
			end)
		end)
	end)

	self._window:_track(UserInputService.InputBegan:Connect(function(input, processed)
		if processed or listening or not key then
			return
		end
		if input.KeyCode == key then
			safeCall(config.Callback, key)
		end
	end))

	attachGlow({ card }, card, stroke)
	setFlag(config, key)
	render()
	local finished = finishElement(element, card, kbName .. " " .. tostring(config.Description or "") .. " keybind", self)
	self:_registerSearchable(finished, kbName .. " " .. tostring(config.Description or "") .. " keybind")
	return finished
end

----------------------------------------------------------------------
-- Notifications (Layered Glint Stack + Smooth Migration & Bounce)
----------------------------------------------------------------------

local function buildNotificationCard(parentHolder, config, onToggleExpand)
	local wrapper = create("Frame", {
		Name = "Notification",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 68),
		Parent = parentHolder,
	})

	local progress = create("Frame", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = Theme.Accent,
	}, { pill() })
	bindTheme(progress, "BackgroundColor3", "Accent")

	local bell = create("ImageLabel", {
		Name = "BellIcon",
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(18, 18),
		Image = BELL_ICON,
		ImageColor3 = Theme.Accent,
		LayoutOrder = 0,
	})
	bindTheme(bell, "ImageColor3", "Accent")

	local bellHolder = create("Frame", {
		Name = "BellHolder",
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(20, 22),
	}, {
		create("UIPadding", { PaddingTop = UDim.new(0, 2) }),
		bell,
	})

	local titleLbl = create("TextLabel", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		FontFace = Fonts.SemiBold,
		Text = tostring(config.Title or "Notification"),
		TextColor3 = Theme.Text,
		TextSize = 13,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		LayoutOrder = 1,
	})
	bindTheme(titleLbl, "TextColor3", "Text")

	local contentLbl = create("TextLabel", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		FontFace = Fonts.Regular,
		Text = tostring(config.Content or config.Description or ""),
		TextColor3 = Theme.SubText,
		TextSize = 12,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		Visible = (config.Content or config.Description) ~= nil,
		LayoutOrder = 2,
	})
	bindTheme(contentLbl, "TextColor3", "SubText")

	local track = create("Frame", {
		Size = UDim2.new(1, 0, 0, 2),
		BackgroundColor3 = Theme.Stroke,
		BackgroundTransparency = 0.9,
		LayoutOrder = 3,
	}, { pill(), progress })
	bindTheme(track, "BackgroundColor3", "Stroke")

	local textColumn = create("Frame", {
		Name = "TextColumn",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, -28, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
	}, {
		create("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }),
		titleLbl,
		contentLbl,
		track,
	})

	local cardStroke = border(0.75, "Stroke")
	local cardScale = create("UIScale", { Scale = 0.9 })
	local card = create("TextButton", {
		Name = "Card",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 14),
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = Theme.Background,
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		Parent = wrapper,
	}, {
		corner(10),
		cardScale,
		cardStroke,
		create("UIPadding", {
			PaddingTop = UDim.new(0, 10),
			PaddingBottom = UDim.new(0, 10),
			PaddingLeft = UDim.new(0, 12),
			PaddingRight = UDim.new(0, 12),
		}),
		create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, 8),
			SortOrder = Enum.SortOrder.LayoutOrder,
			VerticalAlignment = Enum.VerticalAlignment.Top,
		}),
		bellHolder,
		textColumn,
	})
	bindTheme(card, "BackgroundColor3", "Background")

	if onToggleExpand then
		card.Activated:Connect(onToggleExpand)
	end

	titleLbl.TextTransparency = 1
	contentLbl.TextTransparency = 1
	bell.ImageTransparency = 1
	progress.BackgroundTransparency = 1
	track.BackgroundTransparency = 1
	cardStroke.Transparency = 1

	local function syncWrapperHeight()
		if wrapper and wrapper.Parent and card and card.Parent then
			wrapper.Size = UDim2.new(1, 0, 0, math.max(card.AbsoluteSize.Y, 56))
		end
	end
	card:GetPropertyChangedSignal("AbsoluteSize"):Connect(syncWrapperHeight)
	task.defer(syncWrapperHeight)

	return {
		Wrapper = wrapper,
		Card = card,
		Scale = cardScale,
		Progress = progress,
		Bell = bell,
		Title = titleLbl,
		Content = contentLbl,
		Track = track,
		Stroke = cardStroke,
		SyncHeight = syncWrapperHeight,
	}
end

local function layoutStackInHolder(holder, items, expanded, animate)
	if not holder or not holder.Parent then
		return
	end
	local dur = animate and 0.26 or 0
	local total = #items
	if total == 0 then
		holder.Size = UDim2.new(holder.Size.X.Scale, holder.Size.X.Offset, 0, 0)
		return
	end

	local topItem = items[total]
	topItem.SyncHeight()
	local topHeight = math.max(topItem.Wrapper.AbsoluteSize.Y, 64)

	if expanded then
		local currentY = 0
		for i = total, 1, -1 do
			local item = items[i]
			item.SyncHeight()
			local h = math.max(item.Wrapper.AbsoluteSize.Y, 64)
			item.Wrapper.ZIndex = 10 + (total - i)
			item.Card.ZIndex = 10 + (total - i)
			if dur > 0 then
				tween(item.Wrapper, dur, {
					Position = UDim2.new(0, 0, 0, currentY),
					Size = UDim2.new(1, 0, 0, h),
				}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
				tween(item.Card, dur, {
					Position = UDim2.new(0.5, 0, 0, 0),
					Size = UDim2.new(1, 0, 0, 0),
					BackgroundTransparency = 0.08,
				}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
			else
				item.Wrapper.Position = UDim2.new(0, 0, 0, currentY)
				item.Wrapper.Size = UDim2.new(1, 0, 0, h)
				item.Card.Position = UDim2.new(0.5, 0, 0, 0)
				item.Card.Size = UDim2.new(1, 0, 0, 0)
				item.Card.BackgroundTransparency = 0.08
			end
			currentY += h + 6
		end
		local totalH = math.max(currentY - 6, topHeight)
		if dur > 0 then
			tween(holder, dur, { Size = UDim2.new(holder.Size.X.Scale, holder.Size.X.Offset, 0, totalH) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
		else
			holder.Size = UDim2.new(holder.Size.X.Scale, holder.Size.X.Offset, 0, totalH)
		end
	else
		local maxPeeks = 2
		local peekStep = 6
		local visiblePeeks = math.min(total - 1, maxPeeks)
		local stackHeight = topHeight + visiblePeeks * peekStep

		for i = 1, total do
			local item = items[i]
			local depthFromTop = total - i
			local z = 20 - depthFromTop
			item.Wrapper.ZIndex = z
			item.Card.ZIndex = z

			if depthFromTop == 0 then
				if dur > 0 then
					tween(item.Wrapper, dur, {
						Position = UDim2.new(0, 0, 0, 0),
						Size = UDim2.new(1, 0, 0, topHeight),
					}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
					tween(item.Card, dur, {
						Position = UDim2.new(0.5, 0, 0, 0),
						Size = UDim2.new(1, 0, 0, 0),
						BackgroundTransparency = 0.08,
					}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
				else
					item.Wrapper.Position = UDim2.new(0, 0, 0, 0)
					item.Wrapper.Size = UDim2.new(1, 0, 0, topHeight)
					item.Card.Position = UDim2.new(0.5, 0, 0, 0)
					item.Card.Size = UDim2.new(1, 0, 0, 0)
					item.Card.BackgroundTransparency = 0.08
				end
			elseif depthFromTop <= maxPeeks then
				local yOffset = depthFromTop * peekStep
				local widthInset = -depthFromTop * 10
				local targetBg = math.clamp(0.14 + depthFromTop * 0.08, 0.14, 0.36)
				if dur > 0 then
					tween(item.Wrapper, dur, {
						Position = UDim2.new(0, 0, 0, yOffset),
						Size = UDim2.new(1, 0, 0, topHeight),
					}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
					tween(item.Card, dur, {
						Position = UDim2.new(0.5, 0, 0, 0),
						Size = UDim2.new(1, widthInset, 0, topHeight),
						BackgroundTransparency = targetBg,
					}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
				else
					item.Wrapper.Position = UDim2.new(0, 0, 0, yOffset)
					item.Wrapper.Size = UDim2.new(1, 0, 0, topHeight)
					item.Card.Position = UDim2.new(0.5, 0, 0, 0)
					item.Card.Size = UDim2.new(1, widthInset, 0, topHeight)
					item.Card.BackgroundTransparency = targetBg
				end
			else
				local yOffset = maxPeeks * peekStep
				local widthInset = -maxPeeks * 10
				if dur > 0 then
					tween(item.Wrapper, dur, {
						Position = UDim2.new(0, 0, 0, yOffset),
						Size = UDim2.new(1, 0, 0, topHeight),
					}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
					tween(item.Card, dur, {
						Position = UDim2.new(0.5, 0, 0, 0),
						Size = UDim2.new(1, widthInset, 0, topHeight),
						BackgroundTransparency = 0.45,
					}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
				else
					item.Wrapper.Position = UDim2.new(0, 0, 0, yOffset)
					item.Wrapper.Size = UDim2.new(1, 0, 0, topHeight)
					item.Card.Position = UDim2.new(0.5, 0, 0, 0)
					item.Card.Size = UDim2.new(1, widthInset, 0, topHeight)
					item.Card.BackgroundTransparency = 0.45
				end
			end
		end

		if dur > 0 then
			tween(holder, dur, { Size = UDim2.new(holder.Size.X.Scale, holder.Size.X.Offset, 0, stackHeight) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
		else
			holder.Size = UDim2.new(holder.Size.X.Scale, holder.Size.X.Offset, 0, stackHeight)
		end
	end
end

local function createNotificationController(window, first, second)
	local config = typeof(first) == "table" and first or { Title = first, Content = second }
	local duration = tonumber(config.Duration) or 3
	local createdAt = os.clock()
	local expiresAt = createdAt + duration

	notificationCount += 1
	local stackOrder = notificationCount

	local dismissed = false
	local migrating = false
	local currentItem

	local function shouldBeOutside()
		return (not window._visible) or window._minimized
	end

	local function targetHolder()
		return shouldBeOutside() and window._outsideNotificationHolder or window._notificationHolder
	end

	local function remainingRatio()
		local rem = math.max(0, expiresAt - os.clock())
		return math.clamp(rem / math.max(duration, 0.01), 0, 1)
	end

	local function refreshStacks(animate)
		local inHolder = window._notificationHolder
		local outHolder = window._outsideNotificationHolder
		local inList = {}
		local outList = {}

		for _, ctrl in ipairs(window._activeNotifications) do
			if not ctrl._isDismissed() and ctrl._item and ctrl._item.Wrapper and ctrl._item.Wrapper.Parent then
				if ctrl._item.Wrapper.Parent == inHolder then
					table.insert(inList, ctrl._item)
				elseif ctrl._item.Wrapper.Parent == outHolder then
					table.insert(outList, ctrl._item)
				end
			end
		end

		layoutStackInHolder(inHolder, inList, window._notificationsExpanded, animate)
		layoutStackInHolder(outHolder, outList, window._notificationsExpanded, animate)
	end

	local function fadeOutItem(item, onDone)
		if not item then
			if onDone then
				onDone()
			end
			return
		end
		local fadeDur = 0.24
		tween(item.Card, fadeDur, {
			Position = UDim2.new(0.5, 0, 0, 14),
			BackgroundTransparency = 1,
		}, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
		if item.Scale then
			tween(item.Scale, fadeDur, { Scale = 0.92 }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
		end
		tween(item.Title, fadeDur * 0.85, { TextTransparency = 1 }, Enum.EasingStyle.Quad)
		tween(item.Content, fadeDur * 0.85, { TextTransparency = 1 }, Enum.EasingStyle.Quad)
		tween(item.Bell, fadeDur * 0.85, { ImageTransparency = 1 }, Enum.EasingStyle.Quad)
		tween(item.Progress, fadeDur * 0.85, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad)
		tween(item.Track, fadeDur * 0.85, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad)
		if item.Stroke then
			tween(item.Stroke, fadeDur * 0.85, { Transparency = 1 }, Enum.EasingStyle.Quad)
		end

		task.delay(fadeDur + 0.03, function()
			if item.Wrapper and item.Wrapper.Parent then
				item.Wrapper:Destroy()
			end
			refreshStacks(true)
			if onDone then
				onDone()
			end
		end)
	end

	local function mountInHolder(holder, fromMigration)
		if dismissed or not holder or not holder.Parent then
			return
		end
		local ratio = remainingRatio()
		local remTime = math.max(0.05, expiresAt - os.clock())

		local item = buildNotificationCard(holder, config, function()
			window:SetNotificationsExpanded(not window._notificationsExpanded)
		end)
		item.Order = stackOrder
		item.Progress.Size = UDim2.new(ratio, 0, 1, 0)
		item.Card.Position = UDim2.new(0.5, 0, 0, fromMigration and 18 or 14)
		item.Card.BackgroundTransparency = 1
		if item.Scale then
			item.Scale.Scale = fromMigration and 0.84 or 0.9
		end

		currentItem = item

		-- Fade in then bounce appear gently into place
		tween(item.Card, 0.18, { BackgroundTransparency = 0.08 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		tween(item.Card, 0.34, { Position = UDim2.new(0.5, 0, 0, 0) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		if item.Scale then
			tween(item.Scale, 0.34, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		end
		tween(item.Title, 0.2, { TextTransparency = 0 }, Enum.EasingStyle.Quad)
		if item.Content.Visible then
			tween(item.Content, 0.22, { TextTransparency = 0 }, Enum.EasingStyle.Quad)
		end
		tween(item.Bell, 0.2, { ImageTransparency = 0 }, Enum.EasingStyle.Quad)
		tween(item.Progress, 0.2, { BackgroundTransparency = 0 }, Enum.EasingStyle.Quad)
		tween(item.Track, 0.2, { BackgroundTransparency = 0.9 }, Enum.EasingStyle.Quad)
		if item.Stroke then
			tween(item.Stroke, 0.2, { Transparency = 0.75 }, Enum.EasingStyle.Quad)
		end
		tween(item.Progress, remTime, { Size = UDim2.new(0, 0, 1, 0) }, Enum.EasingStyle.Linear)

		task.defer(function()
			refreshStacks(true)
		end)
	end

	local function syncLocation()
		if dismissed or migrating then
			return
		end
		local desired = targetHolder()
		if not desired or not desired.Parent then
			return
		end
		if currentItem and currentItem.Wrapper and currentItem.Wrapper.Parent == desired then
			refreshStacks(true)
			return
		end

		migrating = true
		local oldItem = currentItem
		currentItem = nil

		if oldItem and oldItem.Wrapper and oldItem.Wrapper.Parent then
			fadeOutItem(oldItem, function()
				migrating = false
				if not dismissed then
					mountInHolder(targetHolder(), true)
				end
			end)
		else
			migrating = false
			mountInHolder(desired, true)
		end
	end

	local controller
	local function dismiss()
		if dismissed then
			return
		end
		dismissed = true
		local idx = table.find(window._activeNotifications, controller)
		if idx then
			table.remove(window._activeNotifications, idx)
		end
		local item = currentItem
		currentItem = nil
		fadeOutItem(item)
	end

	controller = {
		Dismiss = dismiss,
		_syncLocation = syncLocation,
		_refreshStacks = refreshStacks,
		_isDismissed = function()
			return dismissed
		end,
	}
	controller._item = setmetatable({}, {
		__index = function(_, k)
			return currentItem and currentItem[k] or nil
		end,
	})

	table.insert(window._activeNotifications, controller)
	mountInHolder(targetHolder(), false)

	task.delay(duration, function()
		if not dismissed then
			dismiss()
		end
	end)

	return controller
end

function Library:Notify(first, second)
	local targetWindow = activeWindows[#activeWindows]
	if targetWindow then
		return targetWindow:Notify(first, second)
	end
	return { Dismiss = function() end }
end

----------------------------------------------------------------------
-- Theme & Unload API
----------------------------------------------------------------------

function Library:SetTheme(themeOrName)
	local chosen
	if typeof(themeOrName) == "table" then
		chosen = themeOrName
		Library.ActiveTheme = themeOrName.Name or "Custom"
	elseif typeof(themeOrName) == "string" and Themes[themeOrName] then
		chosen = Themes[themeOrName]
		Library.ActiveTheme = themeOrName
	else
		return
	end

	for key, val in pairs(chosen) do
		if typeof(val) == "Color3" then
			Theme[key] = val
		end
	end

	applyThemeToAll()
	for _, win in ipairs(activeWindows) do
		if win._refreshTabColors then
			win:_refreshTabColors()
		end
	end
end

function Library:PromptUnload(onConfirm)
	local targetWindow = activeWindows[#activeWindows]
	if targetWindow and targetWindow.PromptUnload then
		targetWindow:PromptUnload(onConfirm)
	else
		safeCall(onConfirm)
		Library:DestroyAll()
	end
end

function Library:DestroyAll()
	for i = #activeWindows, 1, -1 do
		local win = activeWindows[i]
		if win then
			win:Destroy()
		end
	end
	table.clear(activeWindows)
end

----------------------------------------------------------------------
-- Window
----------------------------------------------------------------------

local Window = {}
Window.__index = Window

function Window:_track(connection)
	table.insert(self._connections, connection)
	return connection
end

function Window:_showTooltip(text, source)
	if not self._tooltipFrame or not self._tooltipLabel or not source then
		return
	end
	self._tooltipOwner = source
	self._tooltipLabel.Text = tostring(text)
	self._tooltipFrame.Visible = true

	local pos = source.AbsolutePosition
	local size = source.AbsoluteSize
	local guiSize = self._gui.AbsoluteSize
	local tipX = math.clamp(pos.X + size.X + 8, 8, math.max(guiSize.X - 210, 8))
	local tipY = math.clamp(pos.Y - 6, 8, math.max(guiSize.Y - 40, 8))

	self._tooltipFrame.Position = UDim2.fromOffset(tipX, tipY)
	self._tooltipScale.Scale = 0.9
	tween(self._tooltipFrame, 0.14, { BackgroundTransparency = 0.08 }, Enum.EasingStyle.Quad)
	tween(self._tooltipLabel, 0.14, { TextTransparency = 0 }, Enum.EasingStyle.Quad)
	tween(self._tooltipStroke, 0.14, { Transparency = 0.65 }, Enum.EasingStyle.Quad)
	tween(self._tooltipScale, 0.16, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
end

function Window:_hideTooltip(source)
	if not self._tooltipFrame or (source and self._tooltipOwner ~= source) then
		return
	end
	self._tooltipOwner = nil
	tween(self._tooltipFrame, 0.12, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad)
	tween(self._tooltipLabel, 0.12, { TextTransparency = 1 }, Enum.EasingStyle.Quad)
	tween(self._tooltipStroke, 0.12, { Transparency = 1 }, Enum.EasingStyle.Quad)
	local anim = tween(self._tooltipScale, 0.12, { Scale = 0.92 }, Enum.EasingStyle.Quad)
	if anim then
		anim.Completed:Connect(function()
			if not self._tooltipOwner and self._tooltipFrame and self._tooltipFrame.Parent then
				self._tooltipFrame.Visible = false
			end
		end)
	else
		self._tooltipFrame.Visible = false
	end
end

function Window:_refreshTabColors()
	for _, tab in ipairs(self._tabs) do
		self:_renderTab(tab)
	end
end

function Window:SetNotificationsExpanded(expanded)
	expanded = expanded and true or false
	if self._notificationsExpanded == expanded then
		return
	end
	self._notificationsExpanded = expanded
	local first = self._activeNotifications and self._activeNotifications[1]
	if first and first._refreshStacks then
		first._refreshStacks(true)
	end
end

function Window:_syncNotifications()
	if not self._activeNotifications then
		return
	end
	if #self._activeNotifications <= 1 then
		self._notificationsExpanded = false
	end
	for i = #self._activeNotifications, 1, -1 do
		local notif = self._activeNotifications[i]
		if notif and notif._syncLocation then
			notif._syncLocation()
		end
	end
end

function Window:SetTheme(themeOrName)
	Library:SetTheme(themeOrName)
end

function Window:PromptUnload(onConfirm)
	if self._destroying or not self._unloadOverlay then
		return
	end
	self._pendingUnloadCallback = onConfirm
	self._unloadGen = (self._unloadGen or 0) + 1
	self._unloadOverlay.Visible = true
	self._unloadBackdrop.BackgroundTransparency = 1
	self._unloadCard.BackgroundTransparency = 1
	if self._unloadCardScale then
		self._unloadCardScale.Scale = 0.01
	end
	if self._unloadCardStroke then
		self._unloadCardStroke.Transparency = 1
	end
	self._unloadTitle.TextTransparency = 1
	self._unloadYesBtn.BackgroundTransparency = 1
	self._unloadYesBtn.TextTransparency = 1
	self._unloadNoBtn.BackgroundTransparency = 1
	self._unloadNoBtn.TextTransparency = 1

	tween(self._unloadBackdrop, 0.18, { BackgroundTransparency = 0.62 }, Enum.EasingStyle.Quad)
	tween(self._unloadCard, 0.18, { BackgroundTransparency = 0.42 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
	if self._unloadCardScale then
		tween(self._unloadCardScale, 0.2, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
	end
	if self._unloadCardStroke then
		tween(self._unloadCardStroke, 0.16, { Transparency = 0.72 }, Enum.EasingStyle.Quad)
	end
	tween(self._unloadTitle, 0.18, { TextTransparency = 0 }, Enum.EasingStyle.Quad)
	tween(self._unloadYesBtn, 0.18, { BackgroundTransparency = 0.12, TextTransparency = 0 }, Enum.EasingStyle.Quad)
	tween(self._unloadNoBtn, 0.18, { BackgroundTransparency = 0.86, TextTransparency = 0 }, Enum.EasingStyle.Quad)
end

function Window:_closeUnloadPrompt(confirmed)
	if not self._unloadOverlay or not self._unloadOverlay.Visible then
		return
	end
	local cb = self._pendingUnloadCallback
	self._pendingUnloadCallback = nil
	self._unloadGen = (self._unloadGen or 0) + 1
	local gen = self._unloadGen

	tween(self._unloadBackdrop, 0.15, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
	tween(self._unloadCard, 0.15, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
	if self._unloadCardStroke then
		tween(self._unloadCardStroke, 0.12, { Transparency = 1 }, Enum.EasingStyle.Quad)
	end
	tween(self._unloadTitle, 0.14, { TextTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
	tween(self._unloadYesBtn, 0.14, { BackgroundTransparency = 1, TextTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
	tween(self._unloadNoBtn, 0.14, { BackgroundTransparency = 1, TextTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

	local finished = false
	local function finalize()
		if finished or self._unloadGen ~= gen then
			return
		end
		finished = true
		if self._unloadOverlay and self._unloadOverlay.Parent then
			self._unloadOverlay.Visible = false
		end
		if confirmed then
			safeCall(cb)
			self:Destroy()
		end
	end

	local hideAnim = self._unloadCardScale
		and tween(self._unloadCardScale, 0.16, { Scale = 0.01 }, Enum.EasingStyle.Back, Enum.EasingDirection.In)

	if hideAnim then
		hideAnim.Completed:Connect(finalize)
		task.delay(0.2, finalize)
	else
		task.delay(0.18, finalize)
	end
end

function Window:ApplyGlobalSearch(query, hostTab)
	local activeTab = hostTab or self._current
	if not activeTab then
		return
	end

	local term = string.lower(string.match(tostring(query or ""), "^%s*(.-)%s*$") or "")
	self._globalSearchToken = (self._globalSearchToken or 0) + 1
	local currentToken = self._globalSearchToken

	if term == "" then
		for _, tab in ipairs(self._tabs) do
			tab:RestoreSearchState()
		end
		return
	end

	local nextOrder = 10000
	for _, tab in ipairs(self._tabs) do
		if tab._searchable then
			for _, entry in ipairs(tab._searchable) do
				local elem = entry.Element
				if elem and elem.Instance and elem.Instance.Parent then
					local matches = elem._visibleByUser ~= false and (string.find(entry.Keywords, term, 1, true) ~= nil)
					local isForeign = tab ~= activeTab

					if matches then
						nextOrder += 1
						if isForeign then
							if elem.Instance.Parent ~= activeTab._page then
								elem.Instance.Parent = activeTab._page
							end
							elem.Instance.LayoutOrder = nextOrder
							setCrossTabBadge(elem.Instance, true, tab.Name)
						else
							if elem.Instance.Parent ~= tab._page then
								elem.Instance.Parent = tab._page
							end
							elem.Instance.LayoutOrder = entry.HomeOrder
							setCrossTabBadge(elem.Instance, false)
						end

						if not elem.Instance.Visible then
							animateElementVisibility(elem.Instance, true, function()
								if self._globalSearchToken == currentToken then
									activeTab:_refreshEmptyState()
								end
							end)
						end
					else
						if elem.Instance.Parent ~= tab._page then
							elem.Instance.Parent = tab._page
						end
						elem.Instance.LayoutOrder = entry.HomeOrder
						setCrossTabBadge(elem.Instance, false)

						if elem.Instance.Visible then
							animateElementVisibility(elem.Instance, false, function()
								if self._globalSearchToken == currentToken then
									activeTab:_refreshEmptyState()
								end
							end)
						end
					end
				end
			end
		end
	end

	activeTab:_refreshEmptyState()
end

function Window:SetSearchQuery(query)
	if self._topSearchBox then
		self._topSearchBox.Text = tostring(query or "")
	end
	self:ApplyGlobalSearch(query)
end

function Window:AddTab(first)
	local config = resolveConfig(first)
	local name = nameOf(config, "Tab")
	local index = #self._tabs + 1
	local offsetY = TAB_PADDING + (index - 1) * (TAB_HEIGHT + TAB_GAP)

	local button = create("TextButton", {
		Name = name,
		Size = UDim2.new(1, 0, 0, TAB_HEIGHT),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		LayoutOrder = index,
		Parent = self._tabList,
	})

	local textX = 12
	local icon
	if config.Icon then
		local image = config.Icon
		if typeof(image) == "number" then
			image = "rbxassetid://" .. image
		end
		icon = create("ImageLabel", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 11, 0.5, 0),
			Size = UDim2.fromOffset(16, 16),
			BackgroundTransparency = 1,
			Image = tostring(image),
			ImageColor3 = Theme.SubText,
			Parent = button,
		})
		textX = 35
	end

	local label = create("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.new(0, textX, 0, 0),
		Size = UDim2.new(1, -(textX + 6), 1, 0),
		FontFace = Fonts.Medium,
		Text = name,
		TextColor3 = Theme.SubText,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = button,
	})

	local layout = create("UIListLayout", {
		Padding = UDim.new(0, 8),
		SortOrder = Enum.SortOrder.LayoutOrder,
	})

	local page = create("ScrollingFrame", {
		Name = name,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 1, 0),
		CanvasSize = UDim2.new(0, 0, 0, 0),
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = Theme.Stroke,
		ScrollBarImageTransparency = 0.65,
		ScrollingEnabled = true,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		Visible = false,
		Parent = self._pages,
	}, {
		layout,
		create("UIPadding", {
			PaddingTop = UDim.new(0, 12),
			PaddingBottom = UDim.new(0, 12),
			PaddingLeft = UDim.new(0, 12),
			PaddingRight = UDim.new(0, 14),
		}),
	})
	bindTheme(page, "ScrollBarImageColor3", "Stroke")

	local tab
	local canvasQueued = false
	local lastCanvasHeight = -1

	local function applyCanvasNow()
		canvasQueued = false
		if not page or not page.Parent or not layout or not layout.Parent then
			return
		end
		if not tab or not tab:_hasAnyVisibleElement() then
			lastCanvasHeight = 0
			page.CanvasSize = UDim2.new(0, 0, 0, 0)
			return
		end
		local targetHeight = math.ceil(layout.AbsoluteContentSize.Y) + 28
		if targetHeight ~= lastCanvasHeight then
			lastCanvasHeight = targetHeight
			page.CanvasSize = UDim2.new(0, 0, 0, targetHeight)
		end
	end

	local function updateCanvas()
		if canvasQueued then
			return
		end
		canvasQueued = true
		task.defer(applyCanvasNow)
	end

	layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(updateCanvas)

	tab = setmetatable({
		Name = name,
		_window = self,
		_index = index,
		_offsetY = offsetY,
		_button = button,
		_label = label,
		_icon = icon,
		_page = page,
		_order = 0,
		_hover = false,
		_searchable = {},
		_searchToken = 0,
		_updateCanvas = updateCanvas,
	}, Tab)

	table.insert(self._tabs, tab)
	self._tabScroll.CanvasSize = UDim2.new(0, 0, 0, offsetY + TAB_HEIGHT + TAB_PADDING)

	button.InputBegan:Connect(function(input)
		if input.UserInputType == MouseMovement then
			tab._hover = true
			self:_renderTab(tab)
		end
	end)
	button.InputEnded:Connect(function(input)
		if input.UserInputType == MouseMovement then
			tab._hover = false
			self:_renderTab(tab)
		end
	end)
	button.Activated:Connect(function()
		self:SelectTab(tab)
	end)

	if not self._current then
		self:SelectTab(tab, true)
	end

	return tab
end

function Window:_renderTab(tab)
	local active = self._current == tab
	local color = active and Theme.Text or tab._hover and Theme.Text or Theme.SubText
	tween(tab._label, 0.22, { TextColor3 = color }, Enum.EasingStyle.Quad)
	if tab._icon then
		tween(tab._icon, 0.22, { ImageColor3 = color }, Enum.EasingStyle.Quad)
	end
end

local function setPageFadeAlpha(page, alpha, duration)
	if not page or not page.Parent then
		return nil
	end
	local lastAnim = nil
	for _, desc in ipairs(page:GetDescendants()) do
		if desc:IsA("GuiObject") then
			local goal = {}
			local baseBg = desc:GetAttribute("_TabBaseBg")
			if baseBg == nil then
				baseBg = desc.BackgroundTransparency
				desc:SetAttribute("_TabBaseBg", baseBg)
			end
			if baseBg < 1 then
				goal.BackgroundTransparency = alpha >= 1 and 1 or math.clamp(baseBg + (1 - baseBg) * alpha, 0, 1)
			end

			if desc:IsA("TextLabel") or desc:IsA("TextButton") or desc:IsA("TextBox") then
				local baseTxt = desc:GetAttribute("_TabBaseTxt")
				if baseTxt == nil then
					baseTxt = desc.TextTransparency
					desc:SetAttribute("_TabBaseTxt", baseTxt)
				end
				goal.TextTransparency = alpha >= 1 and 1 or math.clamp(baseTxt + (1 - baseTxt) * alpha, 0, 1)
			end

			if desc:IsA("ImageLabel") or desc:IsA("ImageButton") then
				local baseImg = desc:GetAttribute("_TabBaseImg")
				if baseImg == nil then
					baseImg = desc.ImageTransparency
					desc:SetAttribute("_TabBaseImg", baseImg)
				end
				goal.ImageTransparency = alpha >= 1 and 1 or math.clamp(baseImg + (1 - baseImg) * alpha, 0, 1)
			end

			if desc:IsA("ScrollingFrame") then
				local baseBar = desc:GetAttribute("_TabBaseBar")
				if baseBar == nil then
					baseBar = desc.ScrollBarImageTransparency
					desc:SetAttribute("_TabBaseBar", baseBar)
				end
				goal.ScrollBarImageTransparency = alpha >= 1 and 1 or math.clamp(baseBar + (1 - baseBar) * alpha, 0, 1)
			end

			if next(goal) ~= nil then
				local tw = tween(desc, duration, goal, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
				if tw then
					lastAnim = tw
				end
			end
		elseif desc:IsA("UIStroke") then
			local baseStroke = desc:GetAttribute("_TabBaseStroke")
			if baseStroke == nil then
				baseStroke = desc.Transparency
				desc:SetAttribute("_TabBaseStroke", baseStroke)
			end
			local goalStroke = alpha >= 1 and 1 or math.clamp(baseStroke + (1 - baseStroke) * alpha, 0, 1)
			local tw = tween(desc, duration, { Transparency = goalStroke }, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
			if tw then
				lastAnim = tw
			end
		end
	end
	return lastAnim
end

function Window:SelectTab(target, instant)
	local tab = target
	if typeof(target) == "string" then
		tab = nil
		for _, candidate in ipairs(self._tabs) do
			if candidate.Name == target then
				tab = candidate
				break
			end
		end
	end
	if not tab or self._current == tab then
		return
	end

	local previous = self._current
	if previous then
		previous:RestoreSearchState()
	end
	tab:RestoreSearchState()
	self._current = tab

	if self._topSearchBox and self._topSearchBox.Text ~= "" then
		self._topSearchBox.Text = ""
	end

	local highlight = self._highlight
	local accentBar = self._accentBar
	local highlightPosition = UDim2.new(0, TAB_PADDING, 0, tab._offsetY)

	if instant or not previous then
		highlight.Position = highlightPosition
		highlight.Size = UDim2.new(1, -TAB_PADDING * 2, 0, TAB_HEIGHT)
		highlight.Visible = true
		if accentBar then
			accentBar.Size = UDim2.fromOffset(3, 14)
		end
	else
		-- Slightly reduced bounce so the pill glides smoothly with minimal overshoot
		self._pillAnimGen = (self._pillAnimGen or 0) + 1
		local pGen = self._pillAnimGen
		local dist = math.abs(tab._offsetY - previous._offsetY)
		local stretchH = math.min(TAB_HEIGHT + dist * 0.14, TAB_HEIGHT + 9)

		tween(highlight, 0.14, { Size = UDim2.new(1, -TAB_PADDING * 2, 0, stretchH) }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		tween(highlight, 0.3, { Position = highlightPosition }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
		if accentBar then
			tween(accentBar, 0.14, { Size = UDim2.fromOffset(3, 18) }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		end

		task.delay(0.14, function()
			if self._pillAnimGen ~= pGen then
				return
			end
			tween(highlight, 0.22, { Size = UDim2.new(1, -TAB_PADDING * 2, 0, TAB_HEIGHT) }, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
			if accentBar then
				tween(accentBar, 0.22, { Size = UDim2.fromOffset(3, 14) }, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
			end
		end)
	end

	for _, other in ipairs(self._tabs) do
		self:_renderTab(other)
		if other ~= tab and other ~= previous then
			other._page.Visible = false
		end
	end

	local page = tab._page
	self._tabSwitchGen = (self._tabSwitchGen or 0) + 1
	local switchToken = self._tabSwitchGen

	if instant or not previous then
		page.Position = UDim2.new(0, 0, 0, 0)
		page.Visible = true
		if previous then
			previous._page.Visible = false
		end
	else
		-- Smooth left/right fade + slide transition
		local dir = tab._index > previous._index and 1 or -1
		local slideOffset = dir * 26
		local transDur = 0.28

		page.Position = UDim2.fromOffset(slideOffset, 0)
		page.Visible = true
		setPageFadeAlpha(page, 1, 0)
		tween(page, transDur, { Position = UDim2.fromOffset(0, 0) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
		setPageFadeAlpha(page, 0, transDur)

		local oldPage = previous._page
		tween(oldPage, transDur * 0.85, { Position = UDim2.fromOffset(-slideOffset * 0.75, 0) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
		local exitFade = setPageFadeAlpha(oldPage, 1, transDur * 0.85)
		if exitFade then
			exitFade.Completed:Connect(function()
				if self._tabSwitchGen == switchToken and self._current ~= previous then
					oldPage.Visible = false
					oldPage.Position = UDim2.fromOffset(0, 0)
					setPageFadeAlpha(oldPage, 0, 0)
				end
			end)
		else
			task.delay(transDur, function()
				if self._tabSwitchGen == switchToken and self._current ~= previous then
					oldPage.Visible = false
					oldPage.Position = UDim2.fromOffset(0, 0)
					setPageFadeAlpha(oldPage, 0, 0)
				end
			end)
		end
	end

	tab:_refreshEmptyState()
	tab._updateCanvas()
end

function Window:_syncSidebarArrow(open, instant)
	local dur = instant and 0 or 0.2
	local dir = open and 1 or -1
	if self._sidebarToggleTop then
		tween(self._sidebarToggleTop, dur, { Rotation = 45 * dir }, Enum.EasingStyle.Quad)
	end
	if self._sidebarToggleBot then
		tween(self._sidebarToggleBot, dur, { Rotation = -45 * dir }, Enum.EasingStyle.Quad)
	end
end

function Window:SetSidebarOpen(open)
	open = open and true or false
	if self._sidebarOpen == open then
		return
	end
	self._sidebarOpen = open

	local baseWidth = self._sidebarWidth or 132
	local width = open and baseWidth or 0
	local dur = 0.24

	if self._sidebar then
		self._sidebar.Visible = true
		tween(self._sidebar, dur, { Size = UDim2.new(0, width, 1, -TOPBAR_HEIGHT) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
	end
	if self._sidebarDivider then
		tween(self._sidebarDivider, dur, {
			Position = UDim2.new(0, width, 0, TOPBAR_HEIGHT),
			BackgroundTransparency = (self._minimized or not open) and 1 or 0.92,
		}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
	end
	if self._sidebarToggle then
		local targetX = open and baseWidth or 10
		tween(self._sidebarToggle, dur, {
			Position = UDim2.new(0, targetX, 0.5, TOPBAR_HEIGHT / 2),
		}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
	end
	self:_syncSidebarArrow(open, false)

	if self._pages then
		local pageOffset = open and (width + 1) or 0
		tween(self._pages, dur, {
			Position = UDim2.new(0, pageOffset, 0, TOPBAR_HEIGHT),
			Size = UDim2.new(1, -pageOffset, 1, -TOPBAR_HEIGHT),
		}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
	end

	task.delay(dur + 0.02, function()
		if not self._sidebarOpen and self._sidebar then
			self._sidebar.Visible = false
		end
	end)
end

function Window:ToggleSidebar()
	self:SetSidebarOpen(not self._sidebarOpen)
end

function Window:_playTeardropMorph(toOpener, onComplete)
	local gui = self._gui
	local root = self._root
	local opener = self._opener
	if not gui or not gui.Parent or not root or not opener or not self._showOpener then
		if onComplete then
			onComplete()
		end
		return
	end

	self._morphGen = (self._morphGen or 0) + 1
	local gen = self._morphGen

	if self._activeMorph and self._activeMorph.Parent then
		self._activeMorph:Destroy()
		self._activeMorph = nil
	end

	-- Ensure opener has up-to-date layout bounds
	local wasOpenerVisible = opener.Visible
	local wasOpenerTrans = opener.BackgroundTransparency
	if toOpener then
		opener.Visible = false
		opener.BackgroundTransparency = 1
	end

	local rootAbsPos = root.AbsolutePosition
	local rootAbsSize = root.AbsoluteSize
	if self._minimized then
		rootAbsSize = Vector2.new(rootAbsSize.X, TOPBAR_HEIGHT)
	end

	-- Compute opener target position in screen coords
	local openerSize = opener.AbsoluteSize
	if openerSize.X < 4 or openerSize.Y < 4 then
		openerSize = Vector2.new(44, 44)
	end

	local openerAbsPos = opener.AbsolutePosition
	if openerAbsPos.X <= 0 and openerAbsPos.Y <= 0 and not wasOpenerVisible then
		local guiSize = gui.AbsoluteSize
		local xOff = opener.Position.X.Scale * guiSize.X + opener.Position.X.Offset
		local yOff = opener.Position.Y.Scale * guiSize.Y + opener.Position.Y.Offset - opener.AnchorPoint.Y * openerSize.Y
		openerAbsPos = Vector2.new(xOff, yOff)
	end

	local guiAbsPos = gui.AbsolutePosition
	local winTopLeft = rootAbsPos - guiAbsPos
	local winCenter = winTopLeft + rootAbsSize * 0.5
	local btnTopLeft = openerAbsPos - guiAbsPos
	local btnCenter = btnTopLeft + openerSize * 0.5

	local startPos = toOpener and winCenter or btnCenter
	local startSize = toOpener and rootAbsSize or openerSize
	local endPos = toOpener and btnCenter or winCenter
	local endSize = toOpener and openerSize or rootAbsSize

	local startCorner = toOpener and 12 or 11
	local endCorner = toOpener and 11 or 12

	-- Teardrop / droplet elongation along travel direction
	local delta = endPos - startPos
	local dist = delta.Magnitude
	local angleDeg = dist > 1 and math.deg(math.atan2(delta.Y, delta.X)) or 0
	local tearStretch = math.clamp(dist * 0.14, 10, 44)

	local morphCorner = create("UICorner", {
		CornerRadius = UDim.new(0, startCorner),
	})
	local morphStroke = border(0.65, "Stroke")
	local morphGrad = create("UIGradient", {
		Rotation = 55,
		Color = ColorSequence.new(
			Theme.GradStart or Color3.fromRGB(255, 255, 255),
			Theme.GradEnd or Color3.fromRGB(176, 178, 188)
		),
	})
	bindTheme(morphGrad, "ThemeGradient", "GradStart")

	local morphShell = create("Frame", {
		Name = "TeardropMorph",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset(startPos.X, startPos.Y),
		Size = UDim2.fromOffset(startSize.X, startSize.Y),
		BackgroundColor3 = Theme.Background,
		BackgroundTransparency = toOpener and 0.16 or 0.18,
		ZIndex = 65,
		Parent = gui,
	}, { morphCorner, morphStroke, morphGrad })
	bindTheme(morphShell, "BackgroundColor3", "Background")

	-- Optional trailing droplet tail for teardrop feel
	local tailCorner = create("UICorner", {
		CornerRadius = UDim.new(1, 0),
	})
	local tailDrop = create("Frame", {
		Name = "TeardropTail",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset(startPos.X, startPos.Y),
		Size = UDim2.fromOffset(math.min(startSize.X, startSize.Y) * 0.65, math.min(startSize.X, startSize.Y) * 0.45),
		Rotation = angleDeg,
		BackgroundColor3 = Theme.Accent,
		BackgroundTransparency = 0.55,
		ZIndex = 64,
		Parent = gui,
	}, { tailCorner })
	bindTheme(tailDrop, "BackgroundColor3", "Accent")

	self._activeMorph = morphShell

	local dur = self._morphDuration or 0.36
	local midPos = startPos:Lerp(endPos, 0.52)
	local midW = math.max(startSize.X:Lerp and 44 or (startSize.X + (endSize.X - startSize.X) * 0.55), 36)
	local midH = math.max(startSize.Y + (endSize.Y - startSize.Y) * 0.55, 36)

	if toOpener then
		-- Phase 1: Pull & elongate into a teardrop toward the toggle button
		local elongSize = Vector2.new(
			math.clamp(midW + tearStretch * 0.45, 36, math.max(startSize.X, 64)),
			math.clamp(midH * 0.86, 32, math.max(startSize.Y, 64))
		)
		tween(morphShell, dur * 0.48, {
			Position = UDim2.fromOffset(midPos.X, midPos.Y),
			Size = UDim2.fromOffset(elongSize.X, elongSize.Y),
			BackgroundTransparency = 0.14,
		}, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
		tween(morphCorner, dur * 0.55, {
			CornerRadius = UDim.new(0, math.max(endCorner + 6, 16)),
		}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

		tween(tailDrop, dur * 0.45, {
			Position = UDim2.fromOffset(startPos:Lerp(endPos, 0.32).X, startPos:Lerp(endPos, 0.32).Y),
			Size = UDim2.fromOffset(math.clamp(tearStretch * 1.4, 18, 68), 18),
			BackgroundTransparency = 0.45,
		}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

		task.delay(dur * 0.42, function()
			if self._morphGen ~= gen or not morphShell.Parent then
				return
			end
			-- Phase 2: Snap/settle smoothly into toggle button shape & position
			local t2 = tween(morphShell, dur * 0.58, {
				Position = UDim2.fromOffset(endPos.X, endPos.Y),
				Size = UDim2.fromOffset(endSize.X, endSize.Y),
				BackgroundTransparency = wasOpenerTrans >= 1 and 0.14 or wasOpenerTrans,
			}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
			tween(morphCorner, dur * 0.55, {
				CornerRadius = UDim.new(0, endCorner),
			}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
			tween(tailDrop, dur * 0.45, {
				Position = UDim2.fromOffset(endPos.X, endPos.Y),
				Size = UDim2.fromOffset(10, 10),
				BackgroundTransparency = 1,
			}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

			local function finishMorph()
				if self._morphGen ~= gen then
					return
				end
				opener.Visible = true
				fadeContainer(opener, 0, 0.12)
				if tailDrop and tailDrop.Parent then
					tailDrop:Destroy()
				end
				if morphShell and morphShell.Parent then
					morphShell:Destroy()
				end
				if self._activeMorph == morphShell then
					self._activeMorph = nil
				end
				if onComplete then
					onComplete()
				end
			end

			if t2 then
				t2.Completed:Connect(finishMorph)
				task.delay(dur * 0.65, finishMorph)
			else
				finishMorph()
			end
		end)
	else
		-- Expanding from toggle button into window like a releasing teardrop
		local elongSize = Vector2.new(
			math.clamp(midW + tearStretch * 0.35, 44, math.max(endSize.X, 80)),
			math.clamp(midH * 0.9, 44, math.max(endSize.Y, 80))
		)
		tween(morphShell, dur * 0.45, {
			Position = UDim2.fromOffset(midPos.X, midPos.Y),
			Size = UDim2.fromOffset(elongSize.X, elongSize.Y),
			BackgroundTransparency = 0.14,
		}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
		tween(morphCorner, dur * 0.5, {
			CornerRadius = UDim.new(0, 16),
		}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

		tween(tailDrop, dur * 0.4, {
			Position = UDim2.fromOffset(startPos.X, startPos.Y),
			Size = UDim2.fromOffset(math.clamp(tearStretch * 1.2, 16, 56), 16),
			BackgroundTransparency = 0.5,
		}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

		task.delay(dur * 0.38, function()
			if self._morphGen ~= gen or not morphShell.Parent then
				return
			end
			local t2 = tween(morphShell, dur * 0.62, {
				Position = UDim2.fromOffset(endPos.X, endPos.Y),
				Size = UDim2.fromOffset(endSize.X, endSize.Y),
				BackgroundTransparency = 0.65,
			}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
			tween(morphCorner, dur * 0.55, {
				CornerRadius = UDim.new(0, endCorner),
			}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
			tween(morphStroke, dur * 0.5, { Transparency = 1 }, Enum.EasingStyle.Quad)
			tween(tailDrop, dur * 0.4, {
				Position = UDim2.fromOffset(endPos.X, endPos.Y),
				Size = UDim2.fromOffset(8, 8),
				BackgroundTransparency = 1,
			}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

			local function finishExpand()
				if self._morphGen ~= gen then
					return
				end
				if tailDrop and tailDrop.Parent then
					tailDrop:Destroy()
				end
				if morphShell and morphShell.Parent then
					morphShell:Destroy()
				end
				if self._activeMorph == morphShell then
					self._activeMorph = nil
				end
				if onComplete then
					onComplete()
				end
			end

			if t2 then
				t2.Completed:Connect(finishExpand)
				task.delay(dur * 0.7, finishExpand)
			else
				finishExpand()
			end
		end)
	end
end

function Window:SetVisible(visible)
	visible = visible and true or false
	if self._visible == visible then
		return
	end
	self._visible = visible
	self._visGen = (self._visGen or 0) + 1
	local gen = self._visGen

	local root = self._root
	local opener = self._opener
	local useTeardrop = self._teardropAnimation ~= false and self._showOpener

	if visible then
		root.Visible = true
		fadeContainer(root, 1, 0)
		if useTeardrop then
			fadeContainer(opener, 1, 0.12, function()
				if self._visGen == gen and self._visible then
					opener.Visible = false
				end
			end)
			self:_playTeardropMorph(false, function()
				if self._visGen == gen and self._visible then
					fadeContainer(root, 0, 0.22, function()
						if self._visGen == gen and self._visible and self._current then
							self._current._updateCanvas()
						end
					end)
				end
			end)
		else
			fadeContainer(root, 0, 0.25, function()
				if self._visGen == gen and self._visible and self._current then
					self._current._updateCanvas()
				end
			end)
			fadeContainer(opener, 1, 0.16, function()
				if self._visGen == gen and self._visible then
					opener.Visible = false
				end
			end)
		end
	else
		self:_hideTooltip()
		if useTeardrop then
			fadeContainer(root, 1, 0.18, function()
				if self._visGen == gen and not self._visible then
					root.Visible = false
				end
			end)
			self:_playTeardropMorph(true, function()
				if self._visGen == gen and not self._visible and self._showOpener then
					opener.Visible = true
					fadeContainer(opener, 0, 0.12)
				end
			end)
		else
			fadeContainer(root, 1, 0.24, function()
				if self._visGen == gen and not self._visible then
					root.Visible = false
				end
			end)
			if self._showOpener then
				opener.Visible = true
				fadeContainer(opener, 0, 0.22)
			end
		end
	end

	self:_syncNotifications()
end

function Window:Toggle()
	self:SetVisible(not self._visible)
end

function Window:_animateGreenButton(appear, onDone)
	local greenBtn = self._maximizeButton
	local greenScale = self._maximizeScale
	local greenStroke = self._maximizeStroke
	if not greenBtn or not greenScale then
		if onDone then
			onDone()
		end
		return
	end

	self._greenAnimGen = (self._greenAnimGen or 0) + 1
	local gen = self._greenAnimGen

	if appear then
		greenBtn.Visible = true
		greenBtn.Position = UDim2.new(1, -48, 0.5, 0)
		greenBtn.BackgroundTransparency = 1
		greenScale.Scale = 0.01
		if greenStroke then
			greenStroke.Transparency = 1
		end

		tween(greenBtn, 0.2, {
			Position = UDim2.new(1, -54, 0.5, 0),
			BackgroundTransparency = 0.1,
		}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		if greenStroke then
			tween(greenStroke, 0.16, { Transparency = 0.65 }, Enum.EasingStyle.Quad)
		end

		local popTween = tween(greenScale, 0.18, { Scale = 1.16 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		if popTween then
			popTween.Completed:Connect(function()
				if self._greenAnimGen ~= gen then
					return
				end
				local settleTween = tween(greenScale, 0.12, { Scale = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
				if settleTween and onDone then
					settleTween.Completed:Connect(function()
						if self._greenAnimGen == gen then
							onDone()
						end
					end)
				elseif onDone then
					onDone()
				end
			end)
		else
			greenScale.Scale = 1
			if onDone then
				onDone()
			end
		end
	else
		local finished = false
		local function completeHide()
			if finished or self._greenAnimGen ~= gen then
				return
			end
			finished = true
			greenBtn.Visible = false
			if onDone then
				onDone()
			end
		end

		local popOut = tween(greenScale, 0.1, { Scale = 1.16 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		tween(greenBtn, 0.2, {
			Position = UDim2.new(1, -48, 0.5, 0),
			BackgroundTransparency = 1,
		}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
		if greenStroke then
			tween(greenStroke, 0.16, { Transparency = 1 }, Enum.EasingStyle.Quad)
		end

		local function startShrink()
			if self._greenAnimGen ~= gen then
				return
			end
			local bounceIn = tween(greenScale, 0.18, { Scale = 0.01 }, Enum.EasingStyle.Back, Enum.EasingDirection.In)
			if bounceIn then
				bounceIn.Completed:Connect(completeHide)
				task.delay(0.22, completeHide)
			else
				completeHide()
			end
		end

		if popOut then
			popOut.Completed:Connect(startShrink)
			task.delay(0.14, startShrink)
		else
			startShrink()
		end
	end
end

function Window:SetMinimized(minimized, skipGreenAnim)
	minimized = minimized and true or false
	if self._minimized == minimized then
		return
	end
	self._minimized = minimized
	if minimized then
		self:_hideTooltip()
	end

	if not skipGreenAnim then
		self:_animateGreenButton(minimized)
	end

	if self._topDivider then
		tween(self._topDivider, 0.16, { BackgroundTransparency = minimized and 1 or 0.92 }, Enum.EasingStyle.Quad)
	end
	if self._sidebarToggle then
		self._sidebarToggle.Visible = not minimized
	end
	if self._sidebarDivider then
		tween(self._sidebarDivider, 0.16, { BackgroundTransparency = (minimized or not self._sidebarOpen) and 1 or 0.92 }, Enum.EasingStyle.Quad)
	end

	tween(self._body, 0.26, {
		Size = minimized and UDim2.new(1, 0, 0, TOPBAR_HEIGHT) or UDim2.new(1, 0, 1, 0),
	}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

	self:_syncNotifications()
end

function Window:Notify(first, second)
	return createNotificationController(self, first, second)
end

function Window:Destroy()
	if self._destroying then
		return
	end
	self._destroying = true
	self._visGen = (self._visGen or 0) + 1

	for _, connection in ipairs(self._connections) do
		connection:Disconnect()
	end
	table.clear(self._connections)

	local idx = table.find(activeWindows, self)
	if idx then
		table.remove(activeWindows, idx)
	end

	local gui = self._gui
	if not gui or not gui.Parent then
		return
	end

	fadeContainer(gui, 1, 0.4, function()
		if gui and gui.Parent then
			gui:Destroy()
		end
	end)
end

function Window:DestroyAll()
	Library:DestroyAll()
end

function Library:CreateWindow(config)
	if typeof(config) == "string" then
		config = { Title = config }
	end
	config = config or {}

	if config.Theme then
		Library:SetTheme(config.Theme)
	end
	if typeof(config.Accent) == "Color3" then
		Theme.Accent = config.Accent
	end

	local wantedSize = Vector2.new(440, 360)
	if typeof(config.Size) == "Vector2" then
		wantedSize = config.Size
	elseif typeof(config.Size) == "UDim2" then
		wantedSize = Vector2.new(config.Size.X.Offset, config.Size.Y.Offset)
	end

	local toggleKey = config.ToggleKey
	if toggleKey == nil then
		toggleKey = Enum.KeyCode.RightShift
	end

	local guiParent = getSafeGuiParent(config.Parent)

	local gui = create("ScreenGui", {
		Name = "SoraLibrary",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = tonumber(config.DisplayOrder) or 2147483647,
		Parent = guiParent,
	})

	-- Floating Tooltip Pill
	local tooltipScale = create("UIScale", { Scale = 1 })
	local tooltipStroke = border(1, "Stroke")
	local tooltipLabel = create("TextLabel", {
		Name = "Label",
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(0, 0),
		AutomaticSize = Enum.AutomaticSize.XY,
		FontFace = Fonts.Regular,
		Text = "",
		TextColor3 = Theme.Text,
		TextTransparency = 1,
		TextSize = 11,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, {
		create("UISizeConstraint", { MaxSize = Vector2.new(200, 120) }),
	})
	bindTheme(tooltipLabel, "TextColor3", "Text")

	local tooltipFrame = create("Frame", {
		Name = "Tooltip",
		Size = UDim2.fromOffset(0, 0),
		AutomaticSize = Enum.AutomaticSize.XY,
		BackgroundColor3 = Theme.Background,
		BackgroundTransparency = 1,
		Visible = false,
		ZIndex = 100,
		Parent = gui,
	}, {
		corner(7),
		tooltipScale,
		tooltipStroke,
		create("UIPadding", {
			PaddingTop = UDim.new(0, 6),
			PaddingBottom = UDim.new(0, 6),
			PaddingLeft = UDim.new(0, 9),
			PaddingRight = UDim.new(0, 9),
		}),
		tooltipLabel,
	})
	bindTheme(tooltipFrame, "BackgroundColor3", "Background")

	local function viewport()
		local size = gui.AbsoluteSize
		if size.X < 1 or size.Y < 1 then
			local camera = workspace.CurrentCamera
			if camera then
				size = camera.ViewportSize
			end
		end
		return size
	end

	local root = create("Frame", {
		Name = "Window",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.fromOffset(wantedSize.X, wantedSize.Y),
		BackgroundTransparency = 1,
		Parent = gui,
	})

	local body = create("Frame", {
		Name = "Body",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Parent = root,
	})

	local mainGradient = create("UIGradient", {
		Rotation = 55,
		Color = ColorSequence.new(
			Theme.GradStart or Color3.fromRGB(255, 255, 255),
			Theme.GradEnd or Color3.fromRGB(176, 178, 188)
		),
	})
	bindTheme(mainGradient, "ThemeGradient", "GradStart")

	local main = create("Frame", {
		Name = "Main",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = Theme.Background,
		BackgroundTransparency = tonumber(config.Transparency) or 0.14,
		ClipsDescendants = true,
		Active = true,
		ZIndex = 1,
		Parent = body,
	}, {
		corner(12),
		mainGradient,
		border(0.68, "Stroke"),
	})
	bindTheme(main, "BackgroundColor3", "Background")

	-- Smooth delayed trailing shadow behind the main window
	attachSmoothShadow(main, 28, 7, 0.42, 0.18)

	-- Top bar
	local topDivider = create("Frame", {
		Name = "Divider",
		Position = UDim2.new(0, 0, 1, -1),
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundColor3 = Theme.Stroke,
		BackgroundTransparency = 0.92,
	})
	bindTheme(topDivider, "BackgroundColor3", "Stroke")

	local topBar = create("Frame", {
		Name = "TopBar",
		Size = UDim2.new(1, 0, 0, TOPBAR_HEIGHT),
		BackgroundTransparency = 1,
		Active = true,
		ZIndex = 4,
		Parent = main,
	}, { topDivider })

	local mainTitleStr = tostring(config.Title or "Sora UI")
	local subTitleStr = config.SubTitle or config.Subtitle
	local hasSubTitle = subTitleStr ~= nil and tostring(subTitleStr) ~= ""

	local titleGroup = create("Frame", {
		Name = "TitleGroup",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 14, 0, 0),
		Size = UDim2.new(0, 140, 1, 0),
		Parent = topBar,
	})

	local titleLabel = create("TextLabel", {
		Name = "Title",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 0, 0, hasSubTitle and 7 or 0),
		Size = UDim2.new(1, 0, 0, hasSubTitle and 17 or TOPBAR_HEIGHT),
		FontFace = Fonts.Bold,
		Text = mainTitleStr,
		TextColor3 = Theme.Text,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = titleGroup,
	})
	bindTheme(titleLabel, "TextColor3", "Text")

	if hasSubTitle then
		local subTitleLabel = create("TextLabel", {
			Name = "SubTitle",
			BackgroundTransparency = 1,
			Position = UDim2.new(0, 0, 0, 24),
			Size = UDim2.new(1, 0, 0, 14),
			FontFace = Fonts.Regular,
			Text = tostring(subTitleStr),
			TextColor3 = Theme.SubText,
			TextSize = 10.5,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Parent = titleGroup,
		})
		bindTheme(subTitleLabel, "TextColor3", "SubText")
	end

	-- Built-in Global Search
	local topSearchStroke = border(0.82, "Stroke")
	local topSearchContainer = create("Frame", {
		Name = "TopSearch",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 162, 0.5, 0),
		Size = UDim2.new(1, -242, 0, 26),
		BackgroundColor3 = Theme.Surface,
		BackgroundTransparency = 0.91,
		Parent = topBar,
	}, {
		corner(7),
		topSearchStroke,
	})
	bindTheme(topSearchContainer, "BackgroundColor3", "Surface")

	local searchIcon = create("ImageLabel", {
		Name = "SearchIcon",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 7, 0.5, 0),
		Size = UDim2.fromOffset(13, 13),
		BackgroundTransparency = 1,
		Image = "rbxassetid://7734052925",
		ImageColor3 = Theme.SubText,
		Parent = topSearchContainer,
	})
	bindTheme(searchIcon, "ImageColor3", "SubText")

	local topSearchBox = create("TextBox", {
		Name = "SearchInput",
		Position = UDim2.new(0, 25, 0, 0),
		Size = UDim2.new(1, -48, 1, 0),
		BackgroundTransparency = 1,
		ClearTextOnFocus = false,
		FontFace = Fonts.Regular,
		PlaceholderColor3 = Theme.SubText,
		PlaceholderText = "Search",
		Text = "",
		TextColor3 = Theme.Text,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = topSearchContainer,
	})
	bindTheme(topSearchBox, "TextColor3", "Text")
	bindTheme(topSearchBox, "PlaceholderColor3", "SubText")

	local topClearScale = create("UIScale", { Scale = 0.5 })
	local topClearBtn = create("TextButton", {
		Name = "Clear",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -5, 0.5, 0),
		Size = UDim2.fromOffset(18, 18),
		BackgroundColor3 = Theme.Surface,
		BackgroundTransparency = 1,
		FontFace = Fonts.Bold,
		Text = "X",
		TextColor3 = Theme.SubText,
		TextTransparency = 1,
		TextSize = 10,
		AutoButtonColor = false,
		Visible = false,
		Parent = topSearchContainer,
	}, { corner(5), border(0.75, "Stroke"), topClearScale })
	bindTheme(topClearBtn, "BackgroundColor3", "Surface")
	bindTheme(topClearBtn, "TextColor3", "SubText")

	-- Window controls: Red = Close, Yellow = Minimize, Green = Restore
	local function circleButton(name, xOffset, fillColor)
		local btnScale = create("UIScale", { Scale = 1 })
		local btnStroke = create("UIStroke", {
			Color = Color3.fromRGB(0, 0, 0),
			Transparency = 0.65,
			Thickness = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		})
		local btn = create("TextButton", {
			Name = name,
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, xOffset, 0.5, 0),
			Size = UDim2.fromOffset(13, 13),
			BackgroundColor3 = fillColor,
			BackgroundTransparency = 0.1,
			Text = "",
			AutoButtonColor = false,
			Parent = topBar,
		}, { pill(), btnScale, btnStroke })

		btn.InputBegan:Connect(function(input)
			if input.UserInputType == MouseMovement then
				tween(btnScale, 0.1, { Scale = 1.18 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
				tween(btn, 0.08, { BackgroundTransparency = 0 }, Enum.EasingStyle.Quad)
			elseif isPress(input) then
				tween(btnScale, 0.07, { Scale = 0.84 }, Enum.EasingStyle.Quad)
			end
		end)
		btn.InputEnded:Connect(function(input)
			if input.UserInputType == MouseMovement or isPress(input) then
				tween(btnScale, 0.12, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
				tween(btn, 0.1, { BackgroundTransparency = 0.1 }, Enum.EasingStyle.Quad)
			end
		end)

		return btn, btnScale, btnStroke
	end

	local redCloseButton = circleButton("Close", -14, Color3.fromRGB(255, 95, 86))
	local yellowMinimizeButton = circleButton("Minimize", -34, Color3.fromRGB(255, 189, 46))
	local greenMaximizeButton, greenMaximizeScale, greenMaximizeStroke =
		circleButton("Maximize", -54, Color3.fromRGB(39, 201, 63))
	greenMaximizeButton.Visible = false
	greenMaximizeScale.Scale = 0.01

	-- Sidebar
	local sidebar = create("Frame", {
		Name = "Sidebar",
		Position = UDim2.new(0, 0, 0, TOPBAR_HEIGHT),
		Size = UDim2.new(0, 132, 1, -TOPBAR_HEIGHT),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Parent = main,
	})

	local tabScroll = create("ScrollingFrame", {
		Name = "Tabs",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 0, 0, 0),
		Size = UDim2.new(1, 0, 1, -PROFILE_HEIGHT),
		CanvasSize = UDim2.new(0, 0, 0, 0),
		ScrollBarThickness = 2,
		ScrollBarImageColor3 = Theme.Stroke,
		ScrollBarImageTransparency = 0.72,
		ScrollingEnabled = true,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		Parent = sidebar,
	})
	bindTheme(tabScroll, "ScrollBarImageColor3", "Stroke")

	local accentBar = create("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 0, 0.5, 0),
		Size = UDim2.fromOffset(3, 14),
		BackgroundColor3 = Theme.Accent,
	}, { pill() })
	bindTheme(accentBar, "BackgroundColor3", "Accent")

	local highlight = create("Frame", {
		Name = "Highlight",
		Position = UDim2.new(0, TAB_PADDING, 0, TAB_PADDING),
		Size = UDim2.new(1, -TAB_PADDING * 2, 0, TAB_HEIGHT),
		BackgroundColor3 = Theme.Surface,
		BackgroundTransparency = 0.91,
		Visible = false,
		ZIndex = 1,
		Parent = tabScroll,
	}, {
		corner(8),
		border(0.8, "Stroke"),
		accentBar,
	})
	bindTheme(highlight, "BackgroundColor3", "Surface")

	local tabList = create("Frame", {
		Name = "List",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		ZIndex = 2,
		Parent = tabScroll,
	}, {
		create("UIPadding", {
			PaddingTop = UDim.new(0, TAB_PADDING),
			PaddingBottom = UDim.new(0, TAB_PADDING),
			PaddingLeft = UDim.new(0, TAB_PADDING),
			PaddingRight = UDim.new(0, TAB_PADDING),
		}),
		create("UIListLayout", { Padding = UDim.new(0, TAB_GAP), SortOrder = Enum.SortOrder.LayoutOrder }),
	})

	local profileCard = create("Frame", {
		Name = "UserProfile",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 6, 1, -5),
		Size = UDim2.new(1, -12, 0, PROFILE_HEIGHT - 2),
		BackgroundColor3 = Theme.Surface,
		BackgroundTransparency = 0.92,
		ZIndex = 3,
		Parent = sidebar,
	}, {
		corner(7),
		border(0.84, "Stroke"),
	})
	bindTheme(profileCard, "BackgroundColor3", "Surface")

	local localPlr = Players.LocalPlayer
	local displayName = localPlr and localPlr.DisplayName or "Player"
	local userName = localPlr and localPlr.Name or "Guest"

	local avatarImage = create("ImageLabel", {
		Name = "Avatar",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 5, 0.5, 0),
		Size = UDim2.fromOffset(24, 24),
		BackgroundColor3 = Theme.Muted,
		BackgroundTransparency = 0.4,
		Image = "",
		Parent = profileCard,
	}, { pill(), border(0.75, "Stroke") })
	bindTheme(avatarImage, "BackgroundColor3", "Muted")

	if localPlr and localPlr.UserId > 0 then
		task.spawn(function()
			local ok, content = pcall(function()
				return Players:GetUserThumbnailAsync(
					localPlr.UserId,
					Enum.ThumbnailType.HeadShot,
					Enum.ThumbnailSize.Size100x100
				)
			end)
			if ok and content and avatarImage and avatarImage.Parent then
				avatarImage.Image = content
			end
		end)
	end

	local displayNameLbl = create("TextLabel", {
		Name = "DisplayName",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 33, 0, 4),
		Size = UDim2.new(1, -37, 0, 13),
		FontFace = Fonts.SemiBold,
		Text = displayName,
		TextColor3 = Theme.Text,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = profileCard,
	})
	bindTheme(displayNameLbl, "TextColor3", "Text")

	local handleLbl = create("TextLabel", {
		Name = "Handle",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 33, 0, 17),
		Size = UDim2.new(1, -37, 0, 12),
		FontFace = Fonts.Regular,
		Text = "@" .. userName,
		TextColor3 = Theme.SubText,
		TextSize = 9,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = profileCard,
	})
	bindTheme(handleLbl, "TextColor3", "SubText")

	local sidebarDivider = create("Frame", {
		Name = "SidebarDivider",
		Position = UDim2.new(0, 132, 0, TOPBAR_HEIGHT),
		Size = UDim2.new(0, 1, 1, -TOPBAR_HEIGHT),
		BackgroundColor3 = Theme.Stroke,
		BackgroundTransparency = 0.92,
		Parent = main,
	})
	bindTheme(sidebarDivider, "BackgroundColor3", "Stroke")

	local sidebarToggle = create("TextButton", {
		Name = "SidebarToggle",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0, 132, 0.5, TOPBAR_HEIGHT / 2),
		Size = UDim2.fromOffset(16, 28),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 8,
		Parent = main,
	})
	local _, sidebarToggleTop, sidebarToggleBot = drawSideArrow(sidebarToggle, false, "SubText")

	sidebarToggle.InputBegan:Connect(function(input)
		if input.UserInputType == MouseMovement then
			tween(sidebarToggleTop, 0.1, { BackgroundColor3 = Theme.Text }, Enum.EasingStyle.Quad)
			tween(sidebarToggleBot, 0.1, { BackgroundColor3 = Theme.Text }, Enum.EasingStyle.Quad)
		elseif isPress(input) then
			tween(sidebarToggle, 0.07, { Size = UDim2.fromOffset(14, 24) }, Enum.EasingStyle.Quad)
		end
	end)
	sidebarToggle.InputEnded:Connect(function(input)
		if input.UserInputType == MouseMovement or isPress(input) then
			tween(sidebarToggleTop, 0.12, { BackgroundColor3 = Theme.SubText }, Enum.EasingStyle.Quad)
			tween(sidebarToggleBot, 0.12, { BackgroundColor3 = Theme.SubText }, Enum.EasingStyle.Quad)
			tween(sidebarToggle, 0.1, { Size = UDim2.fromOffset(16, 28) }, Enum.EasingStyle.Quad)
		end
	end)

	local pages = create("Frame", {
		Name = "Pages",
		Position = UDim2.new(0, 133, 0, TOPBAR_HEIGHT),
		Size = UDim2.new(1, -133, 1, -TOPBAR_HEIGHT),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Parent = main,
	})

	-- Truly centered Empty State overlay
	local emptyIcon = create("ImageLabel", {
		Name = "EmptyIcon",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 0),
		Size = UDim2.fromOffset(56, 56),
		BackgroundTransparency = 1,
		Image = EMPTY_ICON,
		ImageColor3 = Theme.SubText,
		ImageTransparency = 0.25,
	})
	bindTheme(emptyIcon, "ImageColor3", "SubText")

	local emptyText = create("TextLabel", {
		Name = "EmptyText",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 64),
		Size = UDim2.new(1, -16, 0, 22),
		BackgroundTransparency = 1,
		FontFace = Fonts.Medium,
		Text = "Nothing to see here...",
		TextColor3 = Theme.SubText,
		TextTransparency = 0.15,
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Center,
	})
	bindTheme(emptyText, "TextColor3", "SubText")

	local emptyOverlay = create("Frame", {
		Name = "EmptyStateOverlay",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(1, -16, 0, 88),
		BackgroundTransparency = 1,
		Visible = false,
		ZIndex = 4,
		Parent = pages,
	}, { emptyIcon, emptyText })

	-- Unload Confirmation Overlay
	local unloadBackdrop = create("TextButton", {
		Name = "Backdrop",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundTransparency = 0.62,
		Text = "",
		AutoButtonColor = false,
	})

	local unloadTitle = create("TextLabel", {
		Name = "PromptTitle",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 16, 0, 20),
		Size = UDim2.new(1, -32, 0, 22),
		FontFace = Fonts.SemiBold,
		Text = "Unload User Interface?",
		TextColor3 = Theme.Text,
		TextSize = 15,
		TextXAlignment = Enum.TextXAlignment.Center,
	})
	bindTheme(unloadTitle, "TextColor3", "Text")

	local unloadYesBtn = create("TextButton", {
		Name = "YesButton",
		Position = UDim2.new(0, 18, 1, -48),
		Size = UDim2.new(0.5, -24, 0, 32),
		BackgroundColor3 = Color3.fromRGB(220, 62, 68),
		BackgroundTransparency = 0.12,
		FontFace = Fonts.SemiBold,
		Text = "Yes",
		TextColor3 = Color3.fromRGB(255, 255, 255),
		TextSize = 13,
		AutoButtonColor = false,
	}, { corner(7), border(0.75, "Stroke") })

	local unloadNoBtn = create("TextButton", {
		Name = "NevermindButton",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -18, 1, -48),
		Size = UDim2.new(0.5, -24, 0, 32),
		BackgroundColor3 = Theme.Surface,
		BackgroundTransparency = 0.86,
		FontFace = Fonts.Medium,
		Text = "Nevermind",
		TextColor3 = Theme.Text,
		TextSize = 13,
		AutoButtonColor = false,
	}, { corner(7), border(0.75, "Stroke") })
	bindTheme(unloadNoBtn, "BackgroundColor3", "Surface")
	bindTheme(unloadNoBtn, "TextColor3", "Text")

	unloadYesBtn.InputBegan:Connect(function(input)
		if input.UserInputType == MouseMovement then
			tween(unloadYesBtn, 0.12, { BackgroundTransparency = 0 }, Enum.EasingStyle.Quad)
		end
	end)
	unloadYesBtn.InputEnded:Connect(function(input)
		if input.UserInputType == MouseMovement then
			tween(unloadYesBtn, 0.12, { BackgroundTransparency = 0.12 }, Enum.EasingStyle.Quad)
		end
	end)

	unloadNoBtn.InputBegan:Connect(function(input)
		if input.UserInputType == MouseMovement then
			tween(unloadNoBtn, 0.12, { BackgroundTransparency = 0.76 }, Enum.EasingStyle.Quad)
		end
	end)
	unloadNoBtn.InputEnded:Connect(function(input)
		if input.UserInputType == MouseMovement then
			tween(unloadNoBtn, 0.12, { BackgroundTransparency = 0.86 }, Enum.EasingStyle.Quad)
		end
	end)

	local unloadCardScale = create("UIScale", { Scale = 1 })
	local unloadCardStroke = border(0.72, "Stroke")
	local unloadCard = create("Frame", {
		Name = "UnloadCard",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.fromOffset(252, 110),
		BackgroundColor3 = Theme.Background,
		BackgroundTransparency = 0.42,
		ZIndex = 2,
	}, {
		corner(10),
		unloadCardScale,
		unloadCardStroke,
		unloadTitle,
		unloadYesBtn,
		unloadNoBtn,
	})
	bindTheme(unloadCard, "BackgroundColor3", "Background")

	local unloadOverlay = create("Frame", {
		Name = "UnloadConfirmation",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Visible = false,
		ZIndex = 40,
		Parent = main,
	}, { unloadBackdrop, unloadCard })

	-- In-window bottom-center layered notification stack
	local notificationHolder = create("Frame", {
		Name = "InWindowNotifications",
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, -14),
		Size = UDim2.new(1, -24, 0, 0),
		BackgroundTransparency = 1,
		ZIndex = 15,
		Parent = main,
	}, {
		create("UISizeConstraint", { MaxSize = Vector2.new(280, 320) }),
	})

	-- Outside screen-level layered notification stack
	local outsideNotificationHolder = create("Frame", {
		Name = "OutsideNotifications",
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, -18),
		Size = UDim2.new(0, 290, 0, 0),
		BackgroundTransparency = 1,
		ZIndex = 50,
		Parent = gui,
	}, {
		create("UISizeConstraint", { MaxSize = Vector2.new(320, 360) }),
	})

	-- Floating reopen button
	local opener = create("TextButton", {
		Name = "OpenButton",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, UserInputService.TouchEnabled and 56 or 16, 0.5, 0),
		Size = UDim2.fromOffset(44, 44),
		BackgroundColor3 = Theme.Background,
		BackgroundTransparency = 0.14,
		Text = "",
		AutoButtonColor = false,
		Visible = false,
		Parent = gui,
	}, { corner(11), border(0.7, "Stroke") })
	bindTheme(opener, "BackgroundColor3", "Background")

	local openerIcon = create("ImageLabel", {
		Name = "Icon",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.fromOffset(20, 20),
		BackgroundTransparency = 1,
		Image = "rbxassetid://10734943448",
		ImageColor3 = Theme.Text,
		Parent = opener,
	})
	bindTheme(openerIcon, "ImageColor3", "Text")

	local showOpener = config.ShowOpenButton
	if showOpener == nil then
		showOpener = true
	end

	local teardropAnimation = config.TeardropAnimation
	if teardropAnimation == nil then
		teardropAnimation = true
	end
	local morphDuration = tonumber(config.MorphDuration) or 0.36

	local window = setmetatable({
		Flags = Library.Flags,
		_gui = gui,
		_root = root,
		_body = body,
		_sidebar = sidebar,
		_sidebarWidth = 132,
		_sidebarOpen = true,
		_sidebarToggle = sidebarToggle,
		_sidebarToggleTop = sidebarToggleTop,
		_sidebarToggleBot = sidebarToggleBot,
		_pages = pages,
		_emptyOverlay = emptyOverlay,
		_notificationHolder = notificationHolder,
		_outsideNotificationHolder = outsideNotificationHolder,
		_activeNotifications = {},
		_notificationsExpanded = false,
		_tabScroll = tabScroll,
		_tabList = tabList,
		_highlight = highlight,
		_accentBar = accentBar,
		_pillAnimGen = 0,
		_tabSwitchGen = 0,
		_tooltipFrame = tooltipFrame,
		_tooltipLabel = tooltipLabel,
		_tooltipScale = tooltipScale,
		_tooltipStroke = tooltipStroke,
		_tooltipOwner = nil,
		_opener = opener,
		_showOpener = showOpener,
		_teardropAnimation = teardropAnimation,
		_morphDuration = morphDuration,
		_morphGen = 0,
		_activeMorph = nil,
		_topDivider = topDivider,
		_sidebarDivider = sidebarDivider,
		_maximizeButton = greenMaximizeButton,
		_maximizeScale = greenMaximizeScale,
		_maximizeStroke = greenMaximizeStroke,
		_greenAnimGen = 0,
		_topSearchBox = topSearchBox,
		_unloadOverlay = unloadOverlay,
		_unloadBackdrop = unloadBackdrop,
		_unloadCard = unloadCard,
		_unloadCardScale = unloadCardScale,
		_unloadCardStroke = unloadCardStroke,
		_unloadTitle = unloadTitle,
		_unloadYesBtn = unloadYesBtn,
		_unloadNoBtn = unloadNoBtn,
		_pendingUnloadCallback = nil,
		_unloadGen = 0,
		_tabs = {},
		_connections = {},
		_current = nil,
		_visible = true,
		_minimized = false,
		_destroying = false,
		_visGen = 0,
		_globalSearchToken = 0,
	}, Window)

	table.insert(activeWindows, window)

	unloadYesBtn.Activated:Connect(function()
		window:_closeUnloadPrompt(true)
	end)
	unloadNoBtn.Activated:Connect(function()
		window:_closeUnloadPrompt(false)
	end)
	unloadBackdrop.Activated:Connect(function()
		window:_closeUnloadPrompt(false)
	end)

	sidebarToggle.Activated:Connect(function()
		window:ToggleSidebar()
	end)

	-- Animated Search Clear (X) Button
	local topClearShowing = false
	local topClearGen = 0
	local function setTopClearVisible(show)
		if topClearShowing == show then
			return
		end
		topClearShowing = show
		topClearGen += 1
		local gen = topClearGen
		local cStroke = topClearBtn:FindFirstChildOfClass("UIStroke")

		if show then
			topClearBtn.Visible = true
			topClearBtn.Rotation = -45
			topClearScale.Scale = 0.35
			topClearBtn.BackgroundTransparency = 1
			topClearBtn.TextTransparency = 1
			if cStroke then
				cStroke.Transparency = 1
				tween(cStroke, 0.16, { Transparency = 0.75 }, Enum.EasingStyle.Quad)
			end
			tween(topClearBtn, 0.2, { Rotation = 0 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
			tween(topClearScale, 0.22, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
			tween(topClearBtn, 0.18, { BackgroundTransparency = 0.88, TextTransparency = 0 }, Enum.EasingStyle.Quad)
		else
			if cStroke then
				tween(cStroke, 0.12, { Transparency = 1 }, Enum.EasingStyle.Quad)
			end
			tween(topClearBtn, 0.14, { Rotation = 45 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
			tween(topClearScale, 0.14, { Scale = 0.35 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
			local anim = tween(topClearBtn, 0.14, { BackgroundTransparency = 1, TextTransparency = 1 }, Enum.EasingStyle.Quad)
			if anim then
				anim.Completed:Connect(function()
					if not topClearShowing and topClearGen == gen and topClearBtn and topClearBtn.Parent then
						topClearBtn.Visible = false
						topClearBtn.Rotation = 0
					end
				end)
			else
				topClearBtn.Visible = false
				topClearBtn.Rotation = 0
			end
		end
	end

	topClearBtn.InputBegan:Connect(function(input)
		if input.UserInputType == MouseMovement then
			tween(topClearScale, 0.1, { Scale = 1.15 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
			tween(topClearBtn, 0.1, { TextColor3 = Theme.Text, BackgroundTransparency = 0.78 }, Enum.EasingStyle.Quad)
		elseif isPress(input) then
			tween(topClearScale, 0.08, { Scale = 0.78 }, Enum.EasingStyle.Quad)
			tween(topClearBtn, 0.08, { Rotation = 90 }, Enum.EasingStyle.Quad)
		end
	end)

	topClearBtn.InputEnded:Connect(function(input)
		if input.UserInputType == MouseMovement or isPress(input) then
			tween(topClearScale, 0.12, { Scale = topClearShowing and 1 or 0.35 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
			tween(topClearBtn, 0.12, { TextColor3 = Theme.SubText, BackgroundTransparency = 0.88, Rotation = 0 }, Enum.EasingStyle.Quad)
		end
	end)

	local function syncTopSearch()
		local text = topSearchBox.Text
		setTopClearVisible(#text > 0)
		window:ApplyGlobalSearch(text)
	end

	topSearchBox.Focused:Connect(function()
		tween(topSearchStroke, 0.2, { Transparency = 0.35 }, Enum.EasingStyle.Quad)
		tween(topSearchContainer, 0.2, { BackgroundTransparency = 0.84 }, Enum.EasingStyle.Quad)
	end)

	topSearchBox.FocusLost:Connect(function()
		tween(topSearchStroke, 0.2, { Transparency = 0.82 }, Enum.EasingStyle.Quad)
		tween(topSearchContainer, 0.2, { BackgroundTransparency = 0.91 }, Enum.EasingStyle.Quad)
	end)

	topSearchBox:GetPropertyChangedSignal("Text"):Connect(syncTopSearch)
	topClearBtn.Activated:Connect(function()
		tween(topClearScale, 0.14, { Scale = 0.65 }, Enum.EasingStyle.Quad)
		topSearchBox.Text = ""
		syncTopSearch()
	end)

	-- Responsive sizing
	local currentSize = wantedSize

	local function clampOffset(x, y)
		local view = viewport()
		local limitX = math.max(view.X / 2 - 60, 0)
		local minY = -view.Y / 2 + currentSize.Y / 2
		local maxY = math.max(view.Y / 2 + currentSize.Y / 2 - TOPBAR_HEIGHT, minY)
		return math.clamp(x, -limitX, limitX), math.clamp(y, minY, maxY)
	end

	local function applyLayout()
		local view = viewport()
		local width = math.clamp(wantedSize.X, 260, math.max(view.X - 20, 260))
		local height = math.clamp(wantedSize.Y, 200, math.max(view.Y - 20, 200))
		local sidebarWidth = width < 420 and 106 or 132
		local titleWidth = width < 420 and 105 or 140
		local searchX = 14 + titleWidth + 8
		local searchWidth = math.max(width - searchX - 74, 65)
		local activeSidebarWidth = window._sidebarOpen and sidebarWidth or 0

		window._sidebarWidth = sidebarWidth
		currentSize = Vector2.new(width, height)
		root.Size = UDim2.fromOffset(width, height)
		titleGroup.Size = UDim2.new(0, titleWidth, 1, 0)
		topSearchContainer.Position = UDim2.new(0, searchX, 0.5, 0)
		topSearchContainer.Size = UDim2.new(0, searchWidth, 0, 26)
		sidebar.Size = UDim2.new(0, activeSidebarWidth, 1, -TOPBAR_HEIGHT)
		sidebarDivider.Position = UDim2.new(0, activeSidebarWidth, 0, TOPBAR_HEIGHT)
		sidebarDivider.BackgroundTransparency = (window._minimized or not window._sidebarOpen) and 1 or 0.92
		sidebarToggle.Position = UDim2.new(0, window._sidebarOpen and sidebarWidth or 10, 0.5, TOPBAR_HEIGHT / 2)
		window:_syncSidebarArrow(window._sidebarOpen, true)
		local pageOffset = window._sidebarOpen and (activeSidebarWidth + 1) or 0
		pages.Position = UDim2.new(0, pageOffset, 0, TOPBAR_HEIGHT)
		pages.Size = UDim2.new(1, -pageOffset, 1, -TOPBAR_HEIGHT)

		local x, y = clampOffset(root.Position.X.Offset, root.Position.Y.Offset)
		root.Position = UDim2.new(0.5, x, 0.5, y)
	end

	applyLayout()
	window:_track(gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(applyLayout))

	-- Window dragging
	topBar.InputBegan:Connect(function(input)
		if not isPress(input) then
			return
		end
		local origin = input.Position
		local start = root.Position
		startDrag(input, function(position)
			local x, y = clampOffset(start.X.Offset + (position.X - origin.X), start.Y.Offset + (position.Y - origin.Y))
			tween(root, 0.08, { Position = UDim2.new(0.5, x, 0.5, y) }, Enum.EasingStyle.Quad)
		end)
	end)

	-- Open button dragging and tapping
	local openerMoved = false
	opener.InputBegan:Connect(function(input)
		if not isPress(input) then
			return
		end
		openerMoved = false
		local origin = input.Position
		local start = opener.Position
		tween(opener, 0.09, { BackgroundTransparency = 0.05 }, Enum.EasingStyle.Quad)

		startDrag(input, function(position)
			local deltaX, deltaY = position.X - origin.X, position.Y - origin.Y
			if not openerMoved and math.abs(deltaX) + math.abs(deltaY) < 8 then
				return
			end
			openerMoved = true
			local view = viewport()
			local limitY = math.max(view.Y / 2 - 26, 0)
			local x = math.clamp(start.X.Offset + deltaX, 4, math.max(view.X - 48, 4))
			local y = math.clamp(start.Y.Offset + deltaY, -limitY, limitY)
			tween(opener, 0.08, { Position = UDim2.new(0, x, 0.5, y) }, Enum.EasingStyle.Quad)
		end, function()
			if not window._visible then
				tween(opener, 0.14, { BackgroundTransparency = 0.14 }, Enum.EasingStyle.Quad)
			end
		end)
	end)

	opener.Activated:Connect(function()
		if openerMoved then
			openerMoved = false
			return
		end
		window:SetVisible(true)
	end)

	-- Circle button actions
	redCloseButton.Activated:Connect(function()
		window:SetVisible(false)
	end)

	yellowMinimizeButton.Activated:Connect(function()
		window:SetMinimized(true)
	end)

	greenMaximizeButton.Activated:Connect(function()
		if window._minimized then
			window:SetMinimized(false, true)
			window:_animateGreenButton(false)
		else
			greenMaximizeScale.Scale = 0.65
			tween(greenMaximizeScale, 0.22, { Scale = 1.18 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
			task.delay(0.14, function()
				if greenMaximizeScale and greenMaximizeScale.Parent then
					tween(greenMaximizeScale, 0.14, { Scale = 1 }, Enum.EasingStyle.Quad)
				end
			end)
			window:ToggleSidebar()
		end
	end)

	if toggleKey then
		window:_track(UserInputService.InputBegan:Connect(function(input, processed)
			if not processed and input.KeyCode == toggleKey then
				window:Toggle()
			end
		end))
	end

	return window
end

-- window:AddButton(...) and friends add to the most recently created tab.
for name, method in pairs(Tab) do
	if typeof(method) == "function" and string.sub(name, 1, 3) == "Add" then
		Window[name] = function(self, ...)
			local tab = self._tabs[#self._tabs] or self:AddTab("Main")
			return method(tab, ...)
		end
	end
end

return Library
