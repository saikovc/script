--[[
	Sora Library 2.0
	A clean UI library for Roblox. Works with mouse and touch.
]]
print("loaded sora 2.0")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")

local Themes = {
	Graphite = {
		Background = Color3.fromRGB(24, 25, 28),
		Surface = Color3.fromRGB(255, 255, 255),
		Stroke = Color3.fromRGB(255, 255, 255),
		Text = Color3.fromRGB(233, 234, 237),
		SubText = Color3.fromRGB(143, 147, 156),
		Muted = Color3.fromRGB(60, 62, 69),
		Accent = Color3.fromRGB(84, 136, 232),
		AccentText = Color3.fromRGB(255, 255, 255),
	},
	Light = {
		Background = Color3.fromRGB(244, 246, 250),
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

-- Surfaces are derived from each theme's base colours, so every theme (custom ones too)
-- gets the same hierarchy: window, panel, card, field, separated by quiet borders.
local function useTheme(source)
	for key, value in pairs(source) do
		if typeof(value) == "Color3" then
			Theme[key] = value
		end
	end
	local base = Theme.Background
	local black, white = Color3.new(0, 0, 0), Color3.new(1, 1, 1)
	local light = base.R * 0.299 + base.G * 0.587 + base.B * 0.114 > 0.5
	local palette = light and {
		Window = base:Lerp(black, 0.03),
		Panel = base:Lerp(white, 0.35),
		Card = white,
		CardHover = base:Lerp(white, 0.5),
		CardPress = base,
		Field = base:Lerp(white, 0.25),
	} or {
		Window = base:Lerp(black, 0.18),
		Panel = base,
		Card = base:Lerp(white, 0.038),
		CardHover = base:Lerp(white, 0.062),
		CardPress = base:Lerp(white, 0.09),
		Field = base:Lerp(black, 0.16),
	}
	palette.Border = palette.Card:Lerp(Theme.Stroke, 0.075)
	palette.BorderStrong = palette.Card:Lerp(Theme.Stroke, 0.17)
	palette.Hover = palette.Window:Lerp(Theme.Text, 0.06)
	palette.Selected = palette.Window:Lerp(Theme.Text, 0.1)
	palette.Control = palette.Card:Lerp(Theme.Text, 0.15)
	palette.Elevated = palette.Card:Lerp(Theme.Text, 0.02)
	for key, value in pairs(palette) do
		Theme[key] = source[key] or value
	end
end

useTheme(Themes.Graphite)

local Library = {
	Version = "1.2.1",
	Flags = {},
	Theme = Theme,
	Themes = Themes,
	ActiveTheme = "Graphite",
}

local FONT_FAMILY = "rbxasset://fonts/families/BuilderSans.json"
local Fonts = {
	Regular = Font.new(FONT_FAMILY, Enum.FontWeight.Regular),
	Medium = Font.new(FONT_FAMILY, Enum.FontWeight.Medium),
	SemiBold = Font.new(FONT_FAMILY, Enum.FontWeight.SemiBold),
	Bold = Font.new(FONT_FAMILY, Enum.FontWeight.Bold),
}

local TOPBAR_HEIGHT = 46
local TAB_HEIGHT = 32
local TAB_GAP = 2
local TAB_PADDING = 8
local PROFILE_HEIGHT = 46
local PANEL_GAP = 6
local ROW_HEIGHT = 42
local ROW_HEIGHT_WITH_DESCRIPTION = 56

-- Spring presets: { frequency, damping }. Lower damping means more overshoot.
local SPRING_PRESS = { 6, 0.68 }
local SPRING_MOVE = { 4.5, 0.76 }
local SPRING_SIZE = { 4.2, 1 } -- no overshoot, for anything that clips content

local DANGER = Color3.fromRGB(226, 85, 90)
local EMPTY_ICON = "rbxassetid://121464963737502"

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

-- Rule: tween() animates colour and transparency, spring() animates geometry.
local function tween(instance, duration, goal, style, direction)
	if not instance or not instance.Parent then
		return nil
	end
	local info = TweenInfo.new(duration, style or Enum.EasingStyle.Quad, direction or Enum.EasingDirection.Out)
	local animation = TweenService:Create(instance, info, goal)
	animation:Play()
	return animation
end

local springs = {}
local springConnection

local function split(value)
	if typeof(value) == "number" then
		return { value }
	end
	return { value.X.Scale, value.X.Offset, value.Y.Scale, value.Y.Offset }
end

local function join(parts)
	if #parts == 1 then
		return parts[1]
	end
	return UDim2.new(parts[1], math.floor(parts[2] + 0.5), parts[3], math.floor(parts[4] + 0.5))
end

local function stepSprings(dt)
	for instance, bucket in pairs(springs) do
		if not instance.Parent then
			springs[instance] = nil
			continue
		end
		for property, s in pairs(bucket) do
			local w, z = s.omega, s.damping
			local wd = w * math.sqrt(1 - z * z)
			local decay, sin, cos = math.exp(-z * w * dt), math.sin(wd * dt), math.cos(wd * dt)
			local settled = true
			for i, target in ipairs(s.target) do
				local x, v = s.position[i] - target, s.velocity[i]
				local nextX = decay * (x * cos + (v + z * w * x) / wd * sin)
				local nextV = decay * (v * cos - (w * w * x + z * w * v) / wd * sin)
				s.position[i], s.velocity[i] = target + nextX, nextV
				local tolerance = (#s.target == 4 and i % 2 == 0) and 0.4 or 0.0008
				if math.abs(nextX) > tolerance or math.abs(nextV) > tolerance * 10 then
					settled = false
				end
			end
			if settled then
				instance[property] = join(s.target)
				bucket[property] = nil
			else
				instance[property] = join(s.position)
			end
		end
		if next(bucket) == nil then
			springs[instance] = nil
		end
	end
	if next(springs) == nil and springConnection then
		springConnection:Disconnect()
		springConnection = nil
	end
end

-- Interruptible: retargeting keeps the current velocity, so rapid clicks stay smooth.
local function spring(instance, property, goal, preset)
	if not instance or not instance.Parent then
		return
	end
	local bucket = springs[instance] or {}
	springs[instance] = bucket
	local state = bucket[property]
	if not state then
		local position = split(instance[property])
		state = { position = position, velocity = table.create(#position, 0) }
		bucket[property] = state
	end
	state.target = split(goal)
	state.omega = preset[1] * 2 * math.pi
	state.damping = math.min(preset[2], 0.999)
	if not springConnection then
		springConnection = RunService.RenderStepped:Connect(stepSprings)
	end
end

local function place(instance, property, value)
	if springs[instance] then
		springs[instance][property] = nil
	end
	instance[property] = value
end

local function bindTheme(instance, prop, themeKey)
	table.insert(themedObjects, { Instance = instance, Property = prop, Key = themeKey })
end

-- For colours that depend on state (on/off, selected): re-run the element's renderer.
local function onThemeChange(instance, render)
	table.insert(themedObjects, { Instance = instance, Render = render })
end

local function applyThemeToAll()
	for i = #themedObjects, 1, -1 do
		local item = themedObjects[i]
		if not item.Instance or not item.Instance.Parent then
			table.remove(themedObjects, i)
		elseif not item.Render and Theme[item.Key] then
			tween(item.Instance, 0.25, { [item.Property] = Theme[item.Key] })
		end
	end
	for _, item in ipairs(themedObjects) do
		if item.Render then
			item.Render()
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

local function border(themeKey)
	local key = themeKey or "Border"
	local stroke = create("UIStroke", {
		Color = Theme[key],
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	})
	bindTheme(stroke, "Color", key)
	return stroke
end

-- Native engine drop shadow. pcall keeps very old clients from erroring.
local function addShadow(parent, blur, offsetY, transparency, layer)
	local ok, shadow = pcall(Instance.new, "UIShadow")
	if not ok then
		return nil
	end
	shadow.Color = Color3.new(0, 0, 0)
	shadow.BlurRadius = UDim.new(0, blur)
	shadow.Offset = UDim2.fromOffset(0, offsetY)
	shadow.Transparency = transparency
	shadow.ZIndex = layer or -1
	pcall(function()
		shadow.ShowBehindParent = false
	end)
	shadow.Parent = parent
	return shadow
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

local fadeStates = setmetatable({}, { __mode = "k" })

local function collectFade(container)
	local list = {}
	local function add(obj)
		local props
		if obj:IsA("GuiObject") then
			props = { "BackgroundTransparency" }
			if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
				table.insert(props, "TextTransparency")
			elseif obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
				table.insert(props, "ImageTransparency")
			elseif obj:IsA("ScrollingFrame") then
				table.insert(props, "ScrollBarImageTransparency")
			end
		elseif obj:IsA("UIStroke") or obj.ClassName == "UIShadow" then
			props = { "Transparency" }
		end
		for _, prop in ipairs(props or {}) do
			if obj[prop] < 1 then
				table.insert(list, { obj, prop, obj[prop] })
			end
		end
	end
	add(container)
	for _, descendant in ipairs(container:GetDescendants()) do
		add(descendant)
	end
	return list
end

-- Fades a whole tree. Real values are captured per transition and restored after a
-- fade-out, so state changed while hidden is never overwritten by stale values.
local function fade(container, show, duration, onDone)
	local state = fadeStates[container]
	if not state then
		state = { list = collectFade(container), gen = 0 }
		fadeStates[container] = state
		if show then
			for _, entry in ipairs(state.list) do
				entry[1][entry[2]] = 1
			end
		end
	end
	state.gen += 1
	local gen = state.gen
	for _, entry in ipairs(state.list) do
		tween(entry[1], duration, { [entry[2]] = show and entry[3] or 1 })
	end
	task.delay(duration + 0.03, function()
		if state.gen ~= gen then
			return
		end
		fadeStates[container] = nil
		if onDone then
			onDone()
		end
		if not show then
			for _, entry in ipairs(state.list) do
				if entry[1].Parent then
					entry[1][entry[2]] = entry[3]
				end
			end
		end
	end)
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
-- Hover / Press Feedback
----------------------------------------------------------------------

local function attachHover(sources, card, stroke, onState)
	local hovered = {}
	local pressed = false

	local function isHovering()
		return next(hovered) ~= nil
	end

	local function render()
		local hovering = isHovering()
		tween(card, 0.14, { BackgroundColor3 = pressed and Theme.CardPress or hovering and Theme.CardHover or Theme.Card })
		if stroke then
			tween(stroke, 0.14, { Color = hovering and Theme.BorderStrong or Theme.Border })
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

local function bar(parent, width, height, x, y, rotation, colorKey)
	local line = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, x, 0.5, y),
		Size = UDim2.fromOffset(width, height),
		Rotation = rotation,
		BackgroundColor3 = Theme[colorKey],
		Parent = parent,
	}, { pill() })
	bindTheme(line, "BackgroundColor3", colorKey)
	return line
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
		Size = UDim2.fromOffset(14, 14),
		BackgroundColor3 = Theme.Control,
		FontFace = Fonts.Bold,
		Text = "?",
		TextColor3 = Theme.SubText,
		TextSize = 11,
		AutoButtonColor = false,
		ZIndex = 4,
		Parent = parent,
	}, { pill() })
	bindTheme(badge, "BackgroundColor3", "Control")
	bindTheme(badge, "TextColor3", "SubText")

	local text = tostring(tooltipText)
	badge.InputBegan:Connect(function(input)
		if input.UserInputType == MouseMovement or input.UserInputType == Touch then
			tween(badge, 0.14, { TextColor3 = Theme.Text })
			ownerWindow:_showTooltip(text, badge)
		end
	end)
	badge.InputEnded:Connect(function(input)
		if input.UserInputType == MouseMovement or input.UserInputType == Touch then
			tween(badge, 0.14, { TextColor3 = Theme.SubText })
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
		FontFace = Fonts.Medium,
		Text = name,
		TextColor3 = Theme.Text,
		TextSize = 14,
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
			TextSize = 12,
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

local function bumpVisibility(instance)
	local gen = (instance:GetAttribute("_VisGen") or 0) + 1
	instance:SetAttribute("_VisGen", gen)
	return gen
end

local function animateElementVisibility(instance, show, onComplete)
	if not instance or not instance.Parent then
		return
	end
	local uiScale = instance:FindFirstChildOfClass("UIScale") or create("UIScale", { Parent = instance })
	local gen = bumpVisibility(instance)
	local function done()
		if instance:GetAttribute("_VisGen") ~= gen then
			return
		end
		if not show then
			instance.Visible = false
			place(uiScale, "Scale", 1)
		end
		if onComplete then
			onComplete()
		end
	end
	if show then
		instance.Visible = true
		place(uiScale, "Scale", 0.97)
		spring(uiScale, "Scale", 1, SPRING_MOVE)
		task.delay(0.2, done)
	elseif instance.Visible then
		spring(uiScale, "Scale", 0.97, SPRING_SIZE)
		task.delay(0.08, done)
	else
		done()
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
		local searching = self._window._topSearchBox.Text ~= ""
		self._window._emptyText.Text = searching and "No matching settings" or "This tab is empty"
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
				Position = UDim2.fromOffset(10, 1),
				Size = UDim2.fromOffset(0, 12),
				AutomaticSize = Enum.AutomaticSize.X,
				BackgroundColor3 = Theme.Control,
				FontFace = Fonts.Medium,
				TextColor3 = Theme.Text,
				TextSize = 10,
				ZIndex = 5,
				Parent = instance,
			}, {
				corner(4),
				create("UIPadding", { PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4) }),
			})
			bindTheme(badge, "BackgroundColor3", "Control")
			bindTheme(badge, "TextColor3", "Text")
		end
		badge.Text = tostring(tabName or "Tab")
		badge.Visible = true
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
				bumpVisibility(elem.Instance)
				local uiScale = elem.Instance:FindFirstChildOfClass("UIScale")
				if uiScale then
					place(uiScale, "Scale", 1)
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
	local card = create(clickable and "TextButton" or "Frame", {
		Name = "Element",
		Size = UDim2.new(1, 0, 0, height),
		BackgroundColor3 = Theme.Card,
		LayoutOrder = self:_nextOrder(),
	}, { corner(8) })
	if clickable then
		card.Text = ""
		card.AutoButtonColor = false
	end
	bindTheme(card, "BackgroundColor3", "Card")
	local stroke = border()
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
		Size = UDim2.new(1, 0, 0, 30),
		FontFace = Fonts.SemiBold,
		Text = title,
		TextColor3 = Theme.Text,
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Bottom,
		LayoutOrder = self:_nextOrder(),
		Parent = self._page,
	}, {
		create("UIPadding", { PaddingLeft = UDim.new(0, 2), PaddingBottom = UDim.new(0, 2) }),
	})
	bindTheme(label, "TextColor3", "Text")

	local element = {}
	function element:Set(text)
		label.Text = tostring(text)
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
		TextSize = 13,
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
		BackgroundColor3 = Theme.Border,
	})
	bindTheme(line, "BackgroundColor3", "Border")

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
		TextSize = 14,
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
		TextSize = 13,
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

	local isHovering = attachHover({ card }, card, stroke, function(hovering)
		spring(arrow, "Position", UDim2.new(1, hovering and -17 or -20, 0.5, 0), SPRING_PRESS)
	end)

	local function fire()
		card.BackgroundColor3 = Theme.CardPress
		tween(card, 0.35, { BackgroundColor3 = isHovering() and Theme.CardHover or Theme.Card })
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
	title.TextColor3 = DANGER
	onThemeChange(title, function()
		tween(title, 0.25, { TextColor3 = DANGER })
	end)

	local pillBadge = create("TextLabel", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -10, 0.5, 0),
		Size = UDim2.fromOffset(64, 26),
		BackgroundColor3 = DANGER,
		BackgroundTransparency = 0.88,
		FontFace = Fonts.Medium,
		Text = "Unload",
		TextColor3 = DANGER,
		TextSize = 13,
		Parent = card,
	}, { corner(6) })

	attachHover({ card }, card, stroke, function(hovering)
		tween(pillBadge, 0.16, { BackgroundTransparency = hovering and 0.76 or 0.88 })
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
		Size = UDim2.fromOffset(34, 20),
		BackgroundColor3 = Theme.Control,
		Parent = card,
	}, { pill() })

	local knob = create("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 3, 0.5, 0),
		Size = UDim2.fromOffset(14, 14),
		BackgroundColor3 = Theme.SubText,
		Parent = track,
	}, { pill() })
	addShadow(knob, 3, 1, 0.75)

	local function render(instant)
		local width = pressed and 17 or 14
		local duration = instant and 0 or 0.16
		local apply = instant and place or spring
		tween(track, duration, { BackgroundColor3 = value and Theme.Accent or Theme.Control })
		tween(knob, duration, { BackgroundColor3 = value and Theme.AccentText or Theme.SubText })
		apply(knob, "Size", UDim2.fromOffset(width, 14), SPRING_PRESS)
		apply(knob, "Position", UDim2.new(0, value and (31 - width) or 3, 0.5, 0), SPRING_PRESS)
	end
	onThemeChange(track, function()
		render(false)
	end)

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

	attachHover({ card }, card, stroke, function(_, isPressed)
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
		Size = UDim2.new(1, 0, 0, 4),
		BackgroundColor3 = Theme.Control,
		Parent = hitArea,
	}, { pill() })
	bindTheme(rail, "BackgroundColor3", "Control")

	local fill = create("Frame", {
		Size = UDim2.new(0, 0, 1, 0),
		BackgroundColor3 = Theme.Accent,
		Parent = rail,
	}, { pill() })
	bindTheme(fill, "BackgroundColor3", "Accent")

	local thumb = create("Frame", {
		Name = "Thumb",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0, 0, 0.5, 0),
		Size = UDim2.fromOffset(14, 14),
		BackgroundColor3 = Theme.Text,
		ZIndex = 4,
		Parent = rail,
	}, { pill() })
	bindTheme(thumb, "BackgroundColor3", "Text")
	addShadow(thumb, 6, 2, 0.6)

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
		local size = (dragging or hovering) and 16 or 14
		spring(thumb, "Size", UDim2.fromOffset(size, size), SPRING_PRESS)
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
		local apply = (instant or dragging) and place or spring
		apply(fill, "Size", UDim2.new(alpha, 0, 1, 0), SPRING_SIZE)
		apply(thumb, "Position", UDim2.new(alpha, 0, 0.5, 0), SPRING_SIZE)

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

	attachHover({ card, hitArea }, card, stroke, function(isHovering)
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

	local separator = create("Frame", {
		Position = UDim2.fromOffset(14, ROW_HEIGHT - 1),
		Size = UDim2.new(1, -28, 0, 1),
		BackgroundColor3 = Theme.Border,
		BackgroundTransparency = 1,
		Parent = card,
	})
	bindTheme(separator, "BackgroundColor3", "Border")

	local list = create("ScrollingFrame", {
		Name = "Options",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 8, 0, ROW_HEIGHT + 4),
		Size = UDim2.new(1, -16, 0, 0),
		CanvasSize = UDim2.new(0, 0, 0, 0),
		ScrollBarThickness = 2,
		ScrollBarImageColor3 = Theme.BorderStrong,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		Parent = card,
	}, {
		create("UIListLayout", { Padding = UDim.new(0, OPTION_GAP), SortOrder = Enum.SortOrder.LayoutOrder }),
	})
	bindTheme(list, "ScrollBarImageColor3", "BorderStrong")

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
		tween(entry.Button, 0.14, { BackgroundTransparency = isSelected and 0 or entry.Hover and 0.45 or 1 })
		tween(entry.Label, 0.14, { TextColor3 = (isSelected or entry.Hover) and Theme.Text or Theme.SubText })
		for _, line in ipairs(entry.Check) do
			tween(line, 0.14, { BackgroundTransparency = isSelected and 0 or 1 })
		end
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
		spring(card, "Size", UDim2.new(1, 0, 0, open and #options > 0 and height + 4 or height), SPRING_SIZE)
		spring(arrow, "Rotation", open and 180 or 0, SPRING_MOVE)
		tween(separator, 0.16, { BackgroundTransparency = open and 0 or 1 })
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
				BackgroundColor3 = Theme.CardPress,
				BackgroundTransparency = 1,
				Text = "",
				AutoButtonColor = false,
				LayoutOrder = index,
				Parent = list,
			}, { corner(6) })
			bindTheme(button, "BackgroundColor3", "CardPress")

			local label = create("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.new(0, 10, 0, 0),
				Size = UDim2.new(1, -36, 1, 0),
				FontFace = Fonts.Regular,
				Text = tostring(option),
				TextColor3 = Theme.SubText,
				TextSize = 13,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Parent = button,
			})

			local mark = create("Frame", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -10, 0.5, 0),
				Size = UDim2.fromOffset(12, 12),
				BackgroundTransparency = 1,
				Parent = button,
			})
			local check = { bar(mark, 6, 2, -3, 1, 45, "Accent"), bar(mark, 10, 2, 2, -1, -45, "Accent") }
			for _, line in ipairs(check) do
				line.BackgroundTransparency = 1
			end

			local entry = { Button = button, Label = label, Check = check, Hover = false }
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

	attachHover({ header }, card, stroke)
	onThemeChange(card, renderAll)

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
	}, { corner(5), border("BorderStrong") })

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
	}, { corner(6), border() })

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
		spring(card, "Size", UDim2.new(1, 0, 0, open and EXPANDED_HEIGHT or ROW_HEIGHT), SPRING_SIZE)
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

	attachHover({ header }, card, stroke)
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

	local boxStroke = border()
	local box = create("TextBox", {
		Name = "Box",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -10, 0.5, 0),
		Size = UDim2.new(0.45, 0, 0, 28),
		BackgroundColor3 = Theme.Field,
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
	bindTheme(box, "BackgroundColor3", "Field")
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
		tween(boxStroke, 0.16, { Color = Theme.Accent })

	end)

	box.FocusLost:Connect(function(enterPressed)
		tween(boxStroke, 0.16, { Color = Theme.Border })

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

	attachHover({ card, box }, card, stroke)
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

	local keyStroke = border()
	local badge = create("TextLabel", {
		Name = "Key",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -10, 0.5, 0),
		Size = UDim2.fromOffset(0, 26),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = Theme.Field,
		FontFace = Fonts.Medium,
		Text = "",
		TextColor3 = Theme.Text,
		TextSize = 11,
		Parent = card,
	}, {
		corner(6),
		keyStroke,
		create("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }),
		create("UISizeConstraint", { MinSize = Vector2.new(36, 26) }),
	})
	bindTheme(badge, "BackgroundColor3", "Field")
	bindTheme(badge, "TextColor3", "Text")

	local function render()
		if listening then
			badge.Text = "Press a key"
		else
			badge.Text = key and key.Name or "None"
		end
		tween(keyStroke, 0.16, { Color = listening and Theme.Accent or Theme.Border })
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

	attachHover({ card }, card, stroke)
	setFlag(config, key)
	render()
	local finished = finishElement(element, card, kbName .. " " .. tostring(config.Description or "") .. " keybind", self)
	self:_registerSearchable(finished, kbName .. " " .. tostring(config.Description or "") .. " keybind")
	return finished
end

----------------------------------------------------------------------
-- Notifications (stack, click to expand)
----------------------------------------------------------------------

local function buildNotificationCard(parentHolder, config, onToggleExpand)
	local wrapper = create("Frame", {
		Name = "Notification",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 62),
		Parent = parentHolder,
	})

	local function text(value, font, size, colorKey, order)
		local label = create("TextLabel", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			FontFace = font,
			Text = tostring(value),
			TextColor3 = Theme[colorKey],
			TextSize = size,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			LayoutOrder = order,
		})
		bindTheme(label, "TextColor3", colorKey)
		return label
	end

	local body = config.Content or config.Description
	local title = text(config.Title or "Notification", Fonts.SemiBold, 14, "Text", 1)
	local content = text(body or "", Fonts.Regular, 13, "SubText", 2)
	content.Visible = body ~= nil

	local progress = create("Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Theme.Accent }, { pill() })
	bindTheme(progress, "BackgroundColor3", "Accent")
	local track = create("Frame", {
		Size = UDim2.new(1, 0, 0, 2),
		BackgroundColor3 = Theme.Border,
		LayoutOrder = 4,
	}, { pill(), progress })
	bindTheme(track, "BackgroundColor3", "Border")

	local card = create("TextButton", {
		Name = "Card",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 0),
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = Theme.Elevated,
		Text = "",
		AutoButtonColor = false,
		Parent = wrapper,
	}, {
		corner(10),
		border("BorderStrong"),
		create("UIPadding", {
			PaddingTop = UDim.new(0, 11),
			PaddingBottom = UDim.new(0, 10),
			PaddingLeft = UDim.new(0, 14),
			PaddingRight = UDim.new(0, 14),
		}),
		create("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }),
		title,
		content,
		create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 2), LayoutOrder = 3 }),
		track,
	})
	bindTheme(card, "BackgroundColor3", "Elevated")
	addShadow(card, 22, 8, 0.6)

	if onToggleExpand then
		card.Activated:Connect(onToggleExpand)
	end

	local function syncWrapperHeight()
		if wrapper.Parent and card.Parent then
			wrapper.Size = UDim2.new(1, 0, 0, math.max(card.AbsoluteSize.Y, 56))
		end
	end
	card:GetPropertyChangedSignal("AbsoluteSize"):Connect(syncWrapperHeight)
	task.defer(syncWrapperHeight)

	return {
		Wrapper = wrapper,
		Card = card,
		Progress = progress,
		Title = title,
		Content = content,
		Track = track,
		SyncHeight = syncWrapperHeight,
	}
end

local function layoutStackInHolder(holder, items, expanded, animate)
	if not holder or not holder.Parent then
		return
	end
	local apply = animate and spring or place
	local width = holder.Size.X
	local total = #items
	if total == 0 then
		place(holder, "Size", UDim2.new(width.Scale, width.Offset, 0, 0))
		return
	end

	local top = items[total]
	top.SyncHeight()
	local topHeight = math.max(top.Wrapper.AbsoluteSize.Y, 56)
	local currentY = 0

	for depth = 0, total - 1 do
		local item = items[total - depth]
		local behind = not expanded and depth > 0
		local height, y, inset = topHeight, 0, 0
		if expanded then
			item.SyncHeight()
			height = math.max(item.Wrapper.AbsoluteSize.Y, 56)
			y = currentY
			currentY += height + 8
		else
			local level = math.min(depth, 2)
			y, inset = level * 7, level * 20
		end

		item.Wrapper.ZIndex = 20 - depth
		item.Card.ZIndex = 20 - depth
		if behind and item.Card.AutomaticSize ~= Enum.AutomaticSize.None then
			-- hold the current height so the card doesn't collapse for a frame
			place(item.Card, "Size", UDim2.new(1, 0, 0, item.Card.AbsoluteSize.Y))
		end
		item.Card.AutomaticSize = behind and Enum.AutomaticSize.None or Enum.AutomaticSize.Y
		apply(item.Wrapper, "Position", UDim2.fromOffset(0, y), SPRING_MOVE)
		apply(item.Wrapper, "Size", UDim2.new(1, 0, 0, height), SPRING_SIZE)
		apply(item.Card, "Size", UDim2.new(1, -inset, 0, behind and topHeight or 0), SPRING_SIZE)

		-- Cards behind the newest one show only their edge.
		local hidden = behind and 1 or 0
		tween(item.Title, 0.16, { TextTransparency = hidden })
		tween(item.Content, 0.16, { TextTransparency = hidden })
		tween(item.Track, 0.16, { BackgroundTransparency = hidden })
		tween(item.Progress, 0.16, { BackgroundTransparency = hidden })
	end

	local stackHeight = expanded and currentY - 8 or topHeight + math.min(total - 1, 2) * 7
	apply(holder, "Size", UDim2.new(width.Scale, width.Offset, 0, stackHeight), SPRING_SIZE)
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
		spring(item.Card, "Position", UDim2.new(0.5, 0, 0, 10), SPRING_SIZE)
		fade(item.Card, false, 0.18, function()
			if item.Wrapper.Parent then
				item.Wrapper:Destroy()
			end
			refreshStacks(true)
			if onDone then
				onDone()
			end
		end)
	end

	local function mountInHolder(holder)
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
		currentItem = item

		place(item.Card, "Position", UDim2.new(0.5, 0, 0, 12))
		spring(item.Card, "Position", UDim2.new(0.5, 0, 0, 0), SPRING_MOVE)
		fade(item.Card, true, 0.2)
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
					mountInHolder(targetHolder())
				end
			end)
		else
			migrating = false
			mountInHolder(desired)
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
	mountInHolder(targetHolder())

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

	useTheme(chosen)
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
	local frame = self._tooltipFrame
	if not frame or not source then
		return
	end
	self._tooltipOwner = source
	self._tooltipLabel.Text = tostring(text)
	frame.Visible = true

	local pos, size = source.AbsolutePosition, source.AbsoluteSize
	local guiSize = self._gui.AbsoluteSize
	frame.Position = UDim2.fromOffset(
		math.clamp(pos.X + size.X + 8, 8, math.max(guiSize.X - 220, 8)),
		math.clamp(pos.Y - 6, 8, math.max(guiSize.Y - 44, 8))
	)
	place(self._tooltipScale, "Scale", 0.96)
	spring(self._tooltipScale, "Scale", 1, SPRING_MOVE)
	fade(frame, true, 0.12)
end

function Window:_hideTooltip(source)
	local frame = self._tooltipFrame
	if not frame or not frame.Visible or (source and self._tooltipOwner ~= source) then
		return
	end
	self._tooltipOwner = nil
	fade(frame, false, 0.1, function()
		frame.Visible = false
	end)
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
	self:SetVisible(true)
	self:SetMinimized(false)
	self._pendingUnloadCallback = onConfirm
	self._unloadOpen = true
	self._unloadOverlay.Visible = true
	place(self._unloadCardScale, "Scale", 0.93)
	spring(self._unloadCardScale, "Scale", 1, SPRING_MOVE)
	fade(self._unloadOverlay, true, 0.18)
end

function Window:_closeUnloadPrompt(confirmed)
	if not self._unloadOpen then
		return
	end
	self._unloadOpen = false
	local callback = self._pendingUnloadCallback
	self._pendingUnloadCallback = nil
	spring(self._unloadCardScale, "Scale", 0.95, SPRING_SIZE)
	fade(self._unloadOverlay, false, 0.14, function()
		self._unloadOverlay.Visible = false
		if confirmed then
			safeCall(callback)
			self:Destroy()
		end
	end)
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

						if elem.Instance.Visible then
							-- cancel a hide that may still be pending from the previous keystroke
							bumpVisibility(elem.Instance)
							local uiScale = elem.Instance:FindFirstChildOfClass("UIScale")
							if uiScale then
								spring(uiScale, "Scale", 1, SPRING_SIZE)
							end
						else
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
		BackgroundColor3 = Theme.Hover,
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		LayoutOrder = index,
		Parent = self._tabList,
	}, { corner(6) })
	bindTheme(button, "BackgroundColor3", "Hover")

	local textX = 10
	local icon
	if config.Icon then
		local image = config.Icon
		if typeof(image) == "number" then
			image = "rbxassetid://" .. image
		end
		icon = create("ImageLabel", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 9, 0.5, 0),
			Size = UDim2.fromOffset(16, 16),
			BackgroundTransparency = 1,
			Image = tostring(image),
			ImageColor3 = Theme.SubText,
			Parent = button,
		})
		textX = 32
	end

	local label = create("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.new(0, textX, 0, 0),
		Size = UDim2.new(1, -(textX + 6), 1, 0),
		FontFace = Fonts.Medium,
		Text = name,
		TextColor3 = Theme.SubText,
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = button,
	})

	local layout = create("UIListLayout", {
		Padding = UDim.new(0, 6),
		SortOrder = Enum.SortOrder.LayoutOrder,
	})

	local page = create("ScrollingFrame", {
		Name = name,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 1, 0),
		CanvasSize = UDim2.new(0, 0, 0, 0),
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = Theme.BorderStrong,
		ScrollingEnabled = true,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		Visible = false,
		Parent = self._pages,
	}, {
		layout,
		create("UIPadding", {
			PaddingTop = UDim.new(0, 10),
			PaddingBottom = UDim.new(0, 10),
			PaddingLeft = UDim.new(0, 10),
			PaddingRight = UDim.new(0, 12),
		}),
	})
	bindTheme(page, "ScrollBarImageColor3", "BorderStrong")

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
		local targetHeight = math.ceil(layout.AbsoluteContentSize.Y) + 20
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
	local color = (active or tab._hover) and Theme.Text or Theme.SubText
	tween(tab._label, 0.15, { TextColor3 = color })
	tween(tab._button, 0.15, { BackgroundTransparency = (tab._hover and not active) and 0.35 or 1 })
	if tab._icon then
		tween(tab._icon, 0.15, { ImageColor3 = active and Theme.Accent or color })
	end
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

	local animated = previous ~= nil and not instant
	local apply = animated and spring or place
	self._highlight.Visible = true
	apply(self._highlight, "Position", UDim2.fromOffset(TAB_PADDING, tab._offsetY), SPRING_MOVE)

	for _, other in ipairs(self._tabs) do
		self:_renderTab(other)
		other._page.Visible = other == tab
	end

	if animated then
		-- the new page rises a few pixels while a panel-coloured cover fades away
		local direction = tab._index > previous._index and 1 or -1
		place(tab._page, "Position", UDim2.fromOffset(0, 12 * direction))
		spring(tab._page, "Position", UDim2.fromOffset(0, 0), SPRING_MOVE)
		local cover = self._cover
		cover.BackgroundTransparency = 0
		cover.Visible = true
		tween(cover, 0.2, { BackgroundTransparency = 1 })
		task.delay(0.25, function()
			if cover.BackgroundTransparency > 0.99 then
				cover.Visible = false
			end
		end)
	else
		place(tab._page, "Position", UDim2.fromOffset(0, 0))
	end

	tab:_refreshEmptyState()
	tab._updateCanvas()
end

function Window:_layoutPanels(instant)
	local apply = instant and place or spring
	local open = self._sidebarOpen
	local x = open and self._sidebarWidth or PANEL_GAP
	apply(self._sidebar, "Size", UDim2.new(0, open and self._sidebarWidth or 0, 1, -TOPBAR_HEIGHT), SPRING_SIZE)
	apply(self._pages, "Position", UDim2.fromOffset(x, TOPBAR_HEIGHT), SPRING_SIZE)
	apply(self._pages, "Size", UDim2.new(1, -x - PANEL_GAP, 1, -TOPBAR_HEIGHT - PANEL_GAP), SPRING_SIZE)
end

function Window:SetSidebarOpen(open)
	open = open and true or false
	if self._sidebarOpen == open then
		return
	end
	self._sidebarOpen = open
	if open then
		self._sidebar.Visible = not self._minimized
	end
	self:_layoutPanels(false)
	task.delay(0.35, function()
		if not self._sidebarOpen then
			self._sidebar.Visible = false
		end
	end)
end

function Window:ToggleSidebar()
	self:SetSidebarOpen(not self._sidebarOpen)
end

function Window:SetVisible(visible)
	visible = visible and true or false
	if self._visible == visible then
		return
	end
	self._visible = visible

	local root, opener = self._root, self._opener
	if visible then
		root.Visible = true
		spring(self._rootScale, "Scale", 1, SPRING_MOVE)
		fade(root, true, 0.18, function()
			if self._current then
				self._current._updateCanvas()
			end
		end)
		if opener.Visible then
			fade(opener, false, 0.12, function()
				opener.Visible = false
			end)
		end
	else
		self:_hideTooltip()
		spring(self._rootScale, "Scale", 0.95, SPRING_SIZE)
		fade(root, false, 0.16, function()
			root.Visible = false
		end)
		if self._showOpener then
			opener.Visible = true
			place(self._openerScale, "Scale", 0.85)
			spring(self._openerScale, "Scale", 1, SPRING_PRESS)
			fade(opener, true, 0.18)
		end
	end

	self:_syncNotifications()
end

function Window:Toggle()
	self:SetVisible(not self._visible)
end

function Window:SetMinimized(minimized)
	minimized = minimized and true or false
	if self._minimized == minimized then
		return
	end
	self._minimized = minimized
	self._minGen += 1
	local gen = self._minGen

	if minimized then
		self:_hideTooltip()
	else
		self._sidebar.Visible = self._sidebarOpen
		self._pages.Visible = true
	end
	self._minimizeBar.Visible = not minimized
	self._restoreBox.Visible = minimized
	spring(self._body, "Size", minimized and UDim2.new(1, 0, 0, TOPBAR_HEIGHT) or UDim2.new(1, 0, 1, 0), SPRING_SIZE)
	if minimized then
		task.delay(0.3, function()
			if self._minGen == gen then
				self._sidebar.Visible = false
				self._pages.Visible = false
			end
		end)
	end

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

	spring(self._rootScale, "Scale", 0.95, SPRING_SIZE)
	fade(gui, false, 0.2, function()
		gui:Destroy()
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

	local surfaceTransparency = tonumber(config.Transparency) or 0
	local guiParent = getSafeGuiParent(config.Parent)

	local gui = create("ScreenGui", {
		Name = "SoraLibrary",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = tonumber(config.DisplayOrder) or 2147483647,
		Parent = guiParent,
	})

	local function themed(className, properties, children, colorKey)
		properties.BackgroundColor3 = Theme[colorKey]
		local object = create(className, properties, children)
		bindTheme(object, "BackgroundColor3", colorKey)
		return object
	end

	local function label(parent, properties, colorKey)
		properties.BackgroundTransparency = 1
		properties.TextColor3 = Theme[colorKey]
		properties.TextXAlignment = properties.TextXAlignment or Enum.TextXAlignment.Left
		properties.TextTruncate = Enum.TextTruncate.AtEnd
		properties.Parent = parent
		local object = create("TextLabel", properties)
		bindTheme(object, "TextColor3", colorKey)
		return object
	end

	-- Tooltip
	local tooltipScale = create("UIScale")
	local tooltipLabel = create("TextLabel", {
		Name = "Label",
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(0, 0),
		AutomaticSize = Enum.AutomaticSize.XY,
		FontFace = Fonts.Regular,
		Text = "",
		TextColor3 = Theme.Text,
		TextSize = 12,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, { create("UISizeConstraint", { MaxSize = Vector2.new(200, 120) }) })
	bindTheme(tooltipLabel, "TextColor3", "Text")

	local tooltipFrame = themed("Frame", {
		Name = "Tooltip",
		Size = UDim2.fromOffset(0, 0),
		AutomaticSize = Enum.AutomaticSize.XY,
		Visible = false,
		ZIndex = 100,
		Parent = gui,
	}, {
		corner(6),
		tooltipScale,
		border("BorderStrong"),
		create("UIPadding", {
			PaddingTop = UDim.new(0, 6),
			PaddingBottom = UDim.new(0, 6),
			PaddingLeft = UDim.new(0, 9),
			PaddingRight = UDim.new(0, 9),
		}),
		tooltipLabel,
	}, "Elevated")
	addShadow(tooltipFrame, 14, 4, 0.6)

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

	local rootScale = create("UIScale")
	local root = create("Frame", {
		Name = "Window",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.fromOffset(wantedSize.X, wantedSize.Y),
		BackgroundTransparency = 1,
		Parent = gui,
	}, { rootScale })

	local body = create("Frame", {
		Name = "Body",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Parent = root,
	})

	local main = themed("Frame", {
		Name = "Main",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = surfaceTransparency,
		ClipsDescendants = true,
		Active = true,
		Parent = body,
	}, { corner(12), border() }, "Window")
	-- Two real shadows: a tight contact shadow and a wide soft one.
	addShadow(main, 8, 2, 0.72, -1)
	local keyShadow = addShadow(main, 40, 16, 0.5, -2)

	local topBar = create("Frame", {
		Name = "TopBar",
		Size = UDim2.new(1, 0, 0, TOPBAR_HEIGHT),
		BackgroundTransparency = 1,
		Active = true,
		ZIndex = 4,
		Parent = main,
	})

	local function iconButton(name, anchorX, position, hoverColor)
		local scale = create("UIScale")
		local button = create("TextButton", {
			Name = name,
			AnchorPoint = Vector2.new(anchorX, 0.5),
			Position = position,
			Size = UDim2.fromOffset(28, 28),
			BackgroundColor3 = hoverColor or Theme.Hover,
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			Parent = topBar,
		}, { corner(6), scale })
		if not hoverColor then
			bindTheme(button, "BackgroundColor3", "Hover")
		end
		button.InputBegan:Connect(function(input)
			if input.UserInputType == MouseMovement then
				tween(button, 0.12, { BackgroundTransparency = hoverColor and 0.8 or 0 })
			elseif isPress(input) then
				spring(scale, "Scale", 0.9, SPRING_PRESS)
			end
		end)
		button.InputEnded:Connect(function(input)
			if input.UserInputType == MouseMovement then
				tween(button, 0.12, { BackgroundTransparency = 1 })
			end
			spring(scale, "Scale", 1, SPRING_PRESS)
		end)
		return button
	end

	local function outlineBox(parent, width, height)
		return create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 0),
			Size = UDim2.fromOffset(width, height),
			BackgroundTransparency = 1,
			Parent = parent,
		}, { corner(3), border("SubText") })
	end

	local sidebarButton = iconButton("SidebarToggle", 0, UDim2.new(0, 10, 0.5, 0))
	bar(outlineBox(sidebarButton, 14, 12), 1, 12, -2, 0, 0, "SubText")

	local closeButton = iconButton("Close", 1, UDim2.new(1, -9, 0.5, 0), DANGER)
	bar(closeButton, 13, 2, 0, 0, 45, "SubText")
	bar(closeButton, 13, 2, 0, 0, -45, "SubText")

	local minimizeButton = iconButton("Minimize", 1, UDim2.new(1, -39, 0.5, 0))
	local minimizeBar = bar(minimizeButton, 11, 2, 0, 0, 0, "SubText")
	local restoreBox = outlineBox(minimizeButton, 10, 10)
	restoreBox.Visible = false

	local hasSubTitle = (config.SubTitle or config.Subtitle) ~= nil and tostring(config.SubTitle or config.Subtitle) ~= ""
	local titleGroup = create("Frame", {
		Name = "TitleGroup",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 46, 0, 0),
		Size = UDim2.new(0, 130, 1, 0),
		Parent = topBar,
	})
	label(titleGroup, {
		Name = "Title",
		Position = UDim2.new(0, 0, 0, hasSubTitle and 7 or 0),
		Size = UDim2.new(1, 0, 0, hasSubTitle and 18 or TOPBAR_HEIGHT),
		FontFace = Fonts.SemiBold,
		Text = tostring(config.Title or "Sora UI"),
		TextSize = 15,
	}, "Text")
	if hasSubTitle then
		label(titleGroup, {
			Name = "SubTitle",
			Position = UDim2.new(0, 0, 0, 25),
			Size = UDim2.new(1, 0, 0, 14),
			FontFace = Fonts.Regular,
			Text = tostring(config.SubTitle or config.Subtitle),
			TextSize = 12,
		}, "SubText")
	end

	-- Search
	local searchStroke = border()
	local searchContainer = themed("Frame", {
		Name = "TopSearch",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 184, 0.5, 0),
		Size = UDim2.new(1, -260, 0, 28),
		Parent = topBar,
	}, { corner(7), searchStroke }, "Field")

	local searchIcon = create("ImageLabel", {
		Name = "SearchIcon",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 8, 0.5, 0),
		Size = UDim2.fromOffset(13, 13),
		BackgroundTransparency = 1,
		Image = "rbxassetid://7734052925",
		ImageColor3 = Theme.SubText,
		Parent = searchContainer,
	})
	bindTheme(searchIcon, "ImageColor3", "SubText")

	local searchBox = create("TextBox", {
		Name = "SearchInput",
		Position = UDim2.new(0, 27, 0, 0),
		Size = UDim2.new(1, -50, 1, 0),
		BackgroundTransparency = 1,
		ClearTextOnFocus = false,
		ClipsDescendants = true,
		FontFace = Fonts.Regular,
		PlaceholderColor3 = Theme.SubText,
		PlaceholderText = "Search",
		Text = "",
		TextColor3 = Theme.Text,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = searchContainer,
	})
	bindTheme(searchBox, "TextColor3", "Text")
	bindTheme(searchBox, "PlaceholderColor3", "SubText")

	local clearButton = create("TextButton", {
		Name = "Clear",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -4, 0.5, 0),
		Size = UDim2.fromOffset(20, 20),
		BackgroundTransparency = 1,
		Text = "",
		Visible = false,
		Parent = searchContainer,
	})
	bar(clearButton, 10, 2, 0, 0, 45, "SubText")
	bar(clearButton, 10, 2, 0, 0, -45, "SubText")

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
		Size = UDim2.new(1, 0, 1, -PROFILE_HEIGHT),
		CanvasSize = UDim2.new(0, 0, 0, 0),
		ScrollBarThickness = 2,
		ScrollBarImageColor3 = Theme.BorderStrong,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		Parent = sidebar,
	})
	bindTheme(tabScroll, "ScrollBarImageColor3", "BorderStrong")

	local highlight = themed("Frame", {
		Name = "Highlight",
		Position = UDim2.fromOffset(TAB_PADDING, TAB_PADDING),
		Size = UDim2.new(1, -TAB_PADDING * 2, 0, TAB_HEIGHT),
		Visible = false,
		Parent = tabScroll,
	}, { corner(6) }, "Selected")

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

	themed("Frame", {
		Position = UDim2.new(0, TAB_PADDING, 1, -PROFILE_HEIGHT),
		Size = UDim2.new(1, -TAB_PADDING * 2, 0, 1),
		Parent = sidebar,
	}, nil, "Border")
	local profile = create("Frame", {
		Name = "UserProfile",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, TAB_PADDING, 1, -PANEL_GAP),
		Size = UDim2.new(1, -TAB_PADDING * 2, 0, 34),
		BackgroundTransparency = 1,
		Parent = sidebar,
	})

	local player = Players.LocalPlayer
	local avatar = themed("ImageLabel", {
		Name = "Avatar",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 2, 0.5, 0),
		Size = UDim2.fromOffset(26, 26),
		Image = "",
		Parent = profile,
	}, { pill() }, "Control")
	if player and player.UserId > 0 then
		task.spawn(function()
			local ok, content = pcall(function()
				return Players:GetUserThumbnailAsync(player.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
			end)
			if ok and content and avatar.Parent then
				avatar.Image = content
			end
		end)
	end
	label(profile, {
		Position = UDim2.new(0, 36, 0, 3),
		Size = UDim2.new(1, -36, 0, 15),
		FontFace = Fonts.SemiBold,
		Text = player and player.DisplayName or "Player",
		TextSize = 12,
	}, "Text")
	label(profile, {
		Position = UDim2.new(0, 36, 0, 18),
		Size = UDim2.new(1, -36, 0, 13),
		FontFace = Fonts.Regular,
		Text = "@" .. (player and player.Name or "Guest"),
		TextSize = 11,
	}, "SubText")

	-- Content panel, inset inside the window chrome
	local pages = themed("Frame", {
		Name = "Pages",
		Position = UDim2.fromOffset(132, TOPBAR_HEIGHT),
		Size = UDim2.new(1, -138, 1, -TOPBAR_HEIGHT - PANEL_GAP),
		BackgroundTransparency = surfaceTransparency,
		ClipsDescendants = true,
		Parent = main,
	}, { corner(8), border() }, "Panel")

	local cover = themed("Frame", {
		Name = "PageCover",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Visible = false,
		ZIndex = 6,
		Parent = pages,
	}, { corner(8) }, "Panel")

	local emptyIcon = create("ImageLabel", {
		Name = "EmptyIcon",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 0),
		Size = UDim2.fromOffset(32, 32),
		BackgroundTransparency = 1,
		Image = EMPTY_ICON,
		ImageColor3 = Theme.SubText,
		ImageTransparency = 0.35,
	})
	bindTheme(emptyIcon, "ImageColor3", "SubText")
	local emptyOverlay = create("Frame", {
		Name = "EmptyStateOverlay",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(1, -16, 0, 60),
		BackgroundTransparency = 1,
		Visible = false,
		ZIndex = 4,
		Parent = pages,
	}, { emptyIcon })
	local emptyText = label(emptyOverlay, {
		Position = UDim2.new(0, 0, 0, 40),
		Size = UDim2.new(1, 0, 0, 18),
		FontFace = Fonts.Medium,
		Text = "This tab is empty",
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Center,
	}, "SubText")

	-- Unload confirmation
	local backdrop = create("TextButton", {
		Name = "Backdrop",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = Color3.new(0, 0, 0),
		BackgroundTransparency = 0.45,
		Text = "",
		AutoButtonColor = false,
	}, { corner(12) })

	local unloadCardScale = create("UIScale")
	local unloadCard = themed("Frame", {
		Name = "UnloadCard",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.fromOffset(272, 134),
		Active = true,
		ZIndex = 2,
	}, { corner(10), border("BorderStrong"), unloadCardScale }, "Elevated")
	addShadow(unloadCard, 30, 10, 0.45)
	label(unloadCard, {
		Position = UDim2.fromOffset(16, 16),
		Size = UDim2.new(1, -32, 0, 20),
		FontFace = Fonts.SemiBold,
		Text = "Unload interface?",
		TextSize = 16,
	}, "Text")
	label(unloadCard, {
		Position = UDim2.fromOffset(16, 42),
		Size = UDim2.new(1, -32, 0, 34),
		FontFace = Fonts.Regular,
		Text = "This closes every window and removes its controls.",
		TextSize = 13,
		TextWrapped = true,
		TextYAlignment = Enum.TextYAlignment.Top,
	}, "SubText")

	local function dialogButton(text, xOffset, color, textColor)
		local button = create("TextButton", {
			AnchorPoint = Vector2.new(1, 1),
			Position = UDim2.new(1, xOffset, 1, -14),
			Size = UDim2.fromOffset(84, 30),
			BackgroundColor3 = color,
			FontFace = Fonts.SemiBold,
			Text = text,
			TextColor3 = textColor,
			TextSize = 13,
			AutoButtonColor = false,
			Parent = unloadCard,
		}, { corner(7) })
		button.InputBegan:Connect(function(input)
			if input.UserInputType == MouseMovement then
				tween(button, 0.12, { BackgroundTransparency = 0.15 })
			end
		end)
		button.InputEnded:Connect(function(input)
			if input.UserInputType == MouseMovement then
				tween(button, 0.12, { BackgroundTransparency = 0 })
			end
		end)
		return button
	end
	local unloadYes = dialogButton("Unload", -14, DANGER, Color3.new(1, 1, 1))
	local unloadNo = dialogButton("Cancel", -106, Theme.Control, Theme.Text)
	bindTheme(unloadNo, "BackgroundColor3", "Control")
	bindTheme(unloadNo, "TextColor3", "Text")

	local unloadOverlay = create("Frame", {
		Name = "UnloadConfirmation",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Visible = false,
		ZIndex = 40,
		Parent = main,
	}, { backdrop, unloadCard })

	local function notificationStack(name, position, size, zIndex, parent, maxSize)
		return create("Frame", {
			Name = name,
			AnchorPoint = Vector2.new(0.5, 1),
			Position = position,
			Size = size,
			BackgroundTransparency = 1,
			ZIndex = zIndex,
			Parent = parent,
		}, { create("UISizeConstraint", { MaxSize = maxSize }) })
	end
	local notificationHolder = notificationStack("InWindowNotifications", UDim2.new(0.5, 0, 1, -14), UDim2.new(1, -24, 0, 0), 15, main, Vector2.new(280, 320))
	local outsideNotificationHolder = notificationStack("OutsideNotifications", UDim2.new(0.5, 0, 1, -18), UDim2.new(0, 290, 0, 0), 50, gui, Vector2.new(320, 360))

	-- Floating reopen button
	local openerScale = create("UIScale")
	local opener = themed("TextButton", {
		Name = "OpenButton",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, UserInputService.TouchEnabled and 56 or 16, 0.5, 0),
		Size = UDim2.fromOffset(44, 44),
		Text = "",
		AutoButtonColor = false,
		Visible = false,
		Parent = gui,
	}, { corner(12), border("BorderStrong"), openerScale }, "Elevated")
	addShadow(opener, 18, 6, 0.5)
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

	local window = setmetatable({
		Flags = Library.Flags,
		_gui = gui,
		_root = root,
		_rootScale = rootScale,
		_body = body,
		_sidebar = sidebar,
		_sidebarWidth = 132,
		_sidebarOpen = true,
		_pages = pages,
		_cover = cover,
		_emptyOverlay = emptyOverlay,
		_emptyText = emptyText,
		_notificationHolder = notificationHolder,
		_outsideNotificationHolder = outsideNotificationHolder,
		_activeNotifications = {},
		_notificationsExpanded = false,
		_tabScroll = tabScroll,
		_tabList = tabList,
		_highlight = highlight,
		_tooltipFrame = tooltipFrame,
		_tooltipLabel = tooltipLabel,
		_tooltipScale = tooltipScale,
		_opener = opener,
		_openerScale = openerScale,
		_showOpener = config.ShowOpenButton ~= false,
		_minimizeBar = minimizeBar,
		_restoreBox = restoreBox,
		_topSearchBox = searchBox,
		_unloadOverlay = unloadOverlay,
		_unloadCardScale = unloadCardScale,
		_unloadOpen = false,
		_tabs = {},
		_connections = {},
		_current = nil,
		_visible = true,
		_minimized = false,
		_minGen = 0,
		_destroying = false,
		_globalSearchToken = 0,
	}, Window)

	table.insert(activeWindows, window)

	unloadYes.Activated:Connect(function()
		window:_closeUnloadPrompt(true)
	end)
	unloadNo.Activated:Connect(function()
		window:_closeUnloadPrompt(false)
	end)
	backdrop.Activated:Connect(function()
		window:_closeUnloadPrompt(false)
	end)
	sidebarButton.Activated:Connect(function()
		if window._minimized then
			window:SetMinimized(false)
		else
			window:ToggleSidebar()
		end
	end)
	closeButton.Activated:Connect(function()
		window:SetVisible(false)
	end)
	minimizeButton.Activated:Connect(function()
		window:SetMinimized(not window._minimized)
	end)

	local clearShown = false
	local function syncSearch()
		local text = searchBox.Text
		if (text ~= "") ~= clearShown then
			clearShown = text ~= ""
			if clearShown then
				clearButton.Visible = true
				fade(clearButton, true, 0.12)
			else
				fade(clearButton, false, 0.1, function()
					clearButton.Visible = false
				end)
			end
		end
		window:ApplyGlobalSearch(text)
	end
	searchBox:GetPropertyChangedSignal("Text"):Connect(syncSearch)
	clearButton.Activated:Connect(function()
		searchBox.Text = ""
	end)
	searchBox.Focused:Connect(function()
		tween(searchStroke, 0.16, { Color = Theme.Accent })
	end)
	searchBox.FocusLost:Connect(function()
		tween(searchStroke, 0.16, { Color = Theme.Border })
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
		local titleWidth = math.clamp(width - 200, 56, width < 420 and 96 or 130)
		local searchX = 46 + titleWidth + 8

		window._sidebarWidth = width < 420 and 108 or 132
		currentSize = Vector2.new(width, height)
		root.Size = UDim2.fromOffset(width, height)
		titleGroup.Size = UDim2.new(0, titleWidth, 1, 0)
		searchContainer.Position = UDim2.new(0, searchX, 0.5, 0)
		searchContainer.Size = UDim2.new(0, math.max(width - searchX - 76, 50), 0, 28)
		window:_layoutPanels(true)

		local x, y = clampOffset(root.Position.X.Offset, root.Position.Y.Offset)
		root.Position = UDim2.new(0.5, x, 0.5, y)
	end

	applyLayout()
	window:_track(gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(applyLayout))

	-- The shadow spreads while the window is held, so it reads as lifted.
	local function lift(held)
		if keyShadow then
			tween(keyShadow, 0.18, {
				BlurRadius = UDim.new(0, held and 56 or 40),
				Offset = UDim2.fromOffset(0, held and 24 or 16),
			})
		end
	end

	topBar.InputBegan:Connect(function(input)
		if not isPress(input) then
			return
		end
		local origin = input.Position
		local start = root.Position
		lift(true)
		startDrag(input, function(position)
			local x, y = clampOffset(start.X.Offset + (position.X - origin.X), start.Y.Offset + (position.Y - origin.Y))
			root.Position = UDim2.new(0.5, x, 0.5, y)
		end, function()
			lift(false)
		end)
	end)

	-- Open button: drag to move, tap to reopen
	local openerMoved = false
	opener.InputBegan:Connect(function(input)
		if not isPress(input) then
			return
		end
		openerMoved = false
		local origin = input.Position
		local start = opener.Position
		spring(openerScale, "Scale", 0.92, SPRING_PRESS)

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
			opener.Position = UDim2.new(0, x, 0.5, y)
		end, function()
			spring(openerScale, "Scale", 1, SPRING_PRESS)
		end)
	end)
	opener.Activated:Connect(function()
		if openerMoved then
			openerMoved = false
			return
		end
		window:SetVisible(true)
	end)

	if toggleKey then
		window:_track(UserInputService.InputBegan:Connect(function(input, processed)
			if not processed and input.KeyCode == toggleKey then
				window:Toggle()
			end
		end))
	end

	-- Intro: deferred so tabs and controls added right away appear together.
	root.Visible = false
	rootScale.Scale = 0.94
	task.defer(function()
		if window._destroying or not window._visible then
			return
		end
		root.Visible = true
		spring(rootScale, "Scale", 1, SPRING_MOVE)
		fade(root, true, 0.22)
	end)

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
