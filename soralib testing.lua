--[[
	AcrylicUI  v1.0.0
	A sleek, gray, glass-style UI library for Roblox. Works with mouse and touch.

	SETUP
		Put this file in a ModuleScript (for example ReplicatedStorage.AcrylicUI)
		and require it from a LocalScript.

	QUICK START
		local AcrylicUI = require(game.ReplicatedStorage.AcrylicUI)

		local window = AcrylicUI:CreateWindow({
			Title = "My Game",
			SubTitle = "Settings",
			ToggleKey = Enum.KeyCode.RightShift,
		})

		local main = window:AddTab("Main")

		main:AddSection("Player")
		main:AddButton({
			Name = "Reset Character",
			Description = "Respawns you at the nearest spawn",
			Callback = function() print("clicked") end,
		})
		main:AddToggle({ Name = "Sprint", Default = false, Callback = function(on) print(on) end })
		main:AddSlider({ Name = "Walk Speed", Min = 16, Max = 100, Default = 16, Increment = 1, Callback = print })
		main:AddDropdown({ Name = "Team", Options = { "Red", "Blue" }, Default = "Red", Callback = print })

		window:Notify({ Title = "Loaded", Content = "Welcome back!", Duration = 4 })

	WINDOW
		AcrylicUI:CreateWindow({ Title, SubTitle, Size = Vector2, ToggleKey, Transparency = 0.2,
		                         Blur = true, BlurSize = 14, Accent = Color3, ShowOpenButton = true, Parent })
		window:AddTab(name | { Name, Icon })        window:SelectTab(tab | name)
		window:SetVisible(bool)   window:Toggle()   window:SetMinimized(bool)
		window:Notify({ Title, Content, Duration }) window:Destroy()

		Every Add* method below also exists on the window itself. window:AddButton(...)
		adds to the most recently created tab (a "Main" tab is created if there is none).

	ELEMENTS (all on a tab)
		AddButton   ({ Name, Description, Callback })                      -> :Fire() :SetText()
		AddToggle   ({ Name, Description, Default, Flag, Callback })       -> :Set() :Get()
		AddSlider   ({ Name, Description, Min, Max, Default, Increment,
		               Suffix, Flag, Callback })                           -> :Set() :Get()
		AddDropdown ({ Name, Options, Default, Multi, Flag, Callback })    -> :Set() :Get() :Refresh() :SetOpen()
		AddInput    ({ Name, Description, Default, Placeholder, Numeric,
		               Flag, Callback })                                   -> :Set() :Get()
		AddKeybind  ({ Name, Description, Default, Flag, Callback,
		               ChangedCallback })                                  -> :Set() :Get()
		AddSection  (text)      AddLabel(text)      AddDivider()
		AddParagraph({ Title, Content })                                   -> :Set()

		Short form works too:  tab:AddButton("Name", callback)
		Every element also has :SetVisible(bool) and :Destroy().
		Values of elements created with a Flag are readable at AcrylicUI.Flags[flag].
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")

local Theme = {
	Background = Color3.fromRGB(26, 27, 31),
	Surface = Color3.fromRGB(255, 255, 255),
	Stroke = Color3.fromRGB(255, 255, 255),
	Text = Color3.fromRGB(236, 237, 241),
	SubText = Color3.fromRGB(150, 152, 160),
	Muted = Color3.fromRGB(70, 72, 79),
	Accent = Color3.fromRGB(228, 230, 236),
	AccentText = Color3.fromRGB(24, 25, 28),
}

local Library = {
	Version = "1.0.0",
	Flags = {},
	Theme = Theme,
}

local FONT_FAMILY = "rbxasset://fonts/families/GothamSSm.json"
local Fonts = {
	Regular = Font.new(FONT_FAMILY, Enum.FontWeight.Regular),
	Medium = Font.new(FONT_FAMILY, Enum.FontWeight.Medium),
	Bold = Font.new(FONT_FAMILY, Enum.FontWeight.Bold),
}

local TOPBAR_HEIGHT = 46
local TAB_HEIGHT = 34
local TAB_GAP = 4
local TAB_PADDING = 8
local ROW_HEIGHT = 42
local ROW_HEIGHT_WITH_DESCRIPTION = 58

local CARD_IDLE = 0.95
local CARD_HOVER = 0.9
local CARD_PRESS = 0.85
local STROKE_IDLE = 0.9
local STROKE_HOVER = 0.45

local MouseMovement = Enum.UserInputType.MouseMovement
local MouseButton1 = Enum.UserInputType.MouseButton1
local Touch = Enum.UserInputType.Touch

----------------------------------------------------------------------
-- Helpers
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
	local info = TweenInfo.new(duration, style or Enum.EasingStyle.Quint, direction or Enum.EasingDirection.Out)
	local animation = TweenService:Create(instance, info, goal)
	animation:Play()
	return animation
end

local function corner(radius)
	return create("UICorner", { CornerRadius = UDim.new(0, radius) })
end

local function pill()
	return create("UICorner", { CornerRadius = UDim.new(1, 0) })
end

local function border(transparency)
	return create("UIStroke", {
		Color = Theme.Stroke,
		Transparency = transparency,
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	})
end

local function safeCall(callback, ...)
	if typeof(callback) ~= "function" then
		return
	end
	task.spawn(function(...)
		local ok, message = pcall(callback, ...)
		if not ok then
			warn("[AcrylicUI] Callback error: " .. tostring(message))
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

local function escapeRichText(text)
	text = string.gsub(text, "&", "&amp;")
	text = string.gsub(text, "<", "&lt;")
	text = string.gsub(text, ">", "&gt;")
	return text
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

----------------------------------------------------------------------
-- Dragging (shared by the window, the open button and sliders)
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
-- Hover / press glow
----------------------------------------------------------------------

local function attachGlow(sources, card, stroke, onState)
	local hovered = {}
	local pressed = false

	local function isHovering()
		return next(hovered) ~= nil
	end

	local function render()
		local hovering = isHovering()
		local background = pressed and CARD_PRESS or hovering and CARD_HOVER or CARD_IDLE
		tween(card, 0.2, { BackgroundTransparency = background }, Enum.EasingStyle.Quad)
		tween(stroke, 0.2, { Transparency = hovering and STROKE_HOVER or STROKE_IDLE }, Enum.EasingStyle.Quad)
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
-- Small drawn glyphs (no image assets required)
----------------------------------------------------------------------

local function drawBar(parent, width, height, rotation, yOffset, color)
	return create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, yOffset or 0),
		Size = UDim2.fromOffset(width, height),
		Rotation = rotation or 0,
		BackgroundColor3 = color or Theme.Text,
		Parent = parent,
	}, { pill() })
end

-- Points down at rotation 0, right at -90, up at 180.
local function drawChevron(parent, rotation)
	local holder = create("Frame", {
		Name = "Chevron",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(12, 12),
		BackgroundTransparency = 1,
		Rotation = rotation or 0,
		Parent = parent,
	})
	for _, side in ipairs({ -1, 1 }) do
		create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, side * 2.5, 0.5, 0),
			Size = UDim2.fromOffset(7, 2),
			Rotation = -45 * side,
			BackgroundColor3 = Theme.SubText,
			Parent = holder,
		}, { pill() })
	end
	return holder
end

----------------------------------------------------------------------
-- Element building blocks
----------------------------------------------------------------------

local function addHeader(parent, name, description, rowHeight, widthScale, widthOffset)
	local title = create("TextLabel", {
		Name = "Title",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 14, 0, description and 10 or 0),
		Size = UDim2.new(widthScale, widthOffset, 0, description and 18 or rowHeight),
		FontFace = Fonts.Medium,
		Text = name,
		TextColor3 = Theme.Text,
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = parent,
	})

	if description then
		create("TextLabel", {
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
	end

	return title
end

local function rowHeightFor(config)
	return config.Description and ROW_HEIGHT_WITH_DESCRIPTION or ROW_HEIGHT
end

local function finishElement(element, instance)
	element.Instance = instance

	function element:SetVisible(visible)
		instance.Visible = visible and true or false
	end

	function element:Destroy()
		instance:Destroy()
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
	local stroke = border(STROKE_IDLE)
	stroke.Parent = card
	card.Parent = self._page
	return card, stroke
end

function Tab:AddSection(first)
	local config = resolveConfig(first)
	local label = create("TextLabel", {
		Name = "Section",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 26),
		FontFace = Fonts.Bold,
		Text = string.upper(nameOf(config, "Section")),
		TextColor3 = Theme.SubText,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Bottom,
		LayoutOrder = self:_nextOrder(),
		Parent = self._page,
	}, {
		create("UIPadding", { PaddingLeft = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4) }),
	})

	local element = {}
	function element:Set(text)
		label.Text = string.upper(tostring(text))
	end
	return finishElement(element, label)
end

function Tab:AddLabel(first)
	local config = resolveConfig(first)
	local label = create("TextLabel", {
		Name = "Label",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		FontFace = Fonts.Regular,
		Text = nameOf(config, "Label"),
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

	local element = {}
	function element:Set(text)
		label.Text = tostring(text)
	end
	return finishElement(element, label)
end

function Tab:AddDivider()
	local holder = create("Frame", {
		Name = "Divider",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 9),
		LayoutOrder = self:_nextOrder(),
		Parent = self._page,
	}, {
		create("Frame", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 0, 0.5, 0),
			Size = UDim2.new(1, 0, 0, 1),
			BackgroundColor3 = Theme.Stroke,
			BackgroundTransparency = 0.9,
		}),
	})
	return finishElement({}, holder)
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

	local title = create("TextLabel", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		FontFace = Fonts.Medium,
		Text = tostring(config.Title or config.Name or "Paragraph"),
		TextColor3 = Theme.Text,
		TextSize = 14,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		LayoutOrder = 1,
		Parent = card,
	})
	local content = create("TextLabel", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		FontFace = Fonts.Regular,
		Text = tostring(config.Content or config.Description or ""),
		TextColor3 = Theme.SubText,
		TextSize = 13,
		TextWrapped = true,
		RichText = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		LayoutOrder = 2,
		Parent = card,
	})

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
	return finishElement(element, card)
end

function Tab:AddButton(first, second)
	local config = resolveConfig(first, second)
	local card, stroke = self:_card(rowHeightFor(config), true)
	local title = addHeader(card, nameOf(config, "Button"), config.Description, ROW_HEIGHT, 1, -52)

	local arrow = drawChevron(card, -90)
	arrow.Position = UDim2.new(1, -20, 0.5, 0)

	local isHovering = attachGlow({ card }, card, stroke, function(hovering)
		tween(arrow, 0.25, { Position = UDim2.new(1, hovering and -16 or -20, 0.5, 0) })
	end)

	local function fire()
		card.BackgroundTransparency = 0.78
		tween(card, 0.45, { BackgroundTransparency = isHovering() and CARD_HOVER or CARD_IDLE }, Enum.EasingStyle.Quad)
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
	return finishElement(element, card)
end

function Tab:AddToggle(first, second)
	local config = resolveConfig(first, second)
	local value = config.Default == true
	local pressed = false

	local card, stroke = self:_card(rowHeightFor(config), true)
	addHeader(card, nameOf(config, "Toggle"), config.Description, ROW_HEIGHT, 1, -76)

	local track = create("Frame", {
		Name = "Switch",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -12, 0.5, 0),
		Size = UDim2.fromOffset(38, 22),
		BackgroundColor3 = Theme.Muted,
		Parent = card,
	}, { pill() })

	local knob = create("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 3, 0.5, 0),
		Size = UDim2.fromOffset(16, 16),
		BackgroundColor3 = Theme.SubText,
		Parent = track,
	}, { pill() })

	local function render(instant)
		local duration = instant and 0 or 0.28
		local width = pressed and 21 or 16
		tween(track, duration, { BackgroundColor3 = value and Theme.Accent or Theme.Muted })
		tween(knob, duration, {
			Size = UDim2.fromOffset(width, 16),
			Position = UDim2.new(0, value and (35 - width) or 3, 0.5, 0),
			BackgroundColor3 = value and Theme.AccentText or Theme.SubText,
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
	return finishElement(element, card)
end

function Tab:AddSlider(first, second)
	local config = resolveConfig(first, second)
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
	addHeader(card, nameOf(config, "Slider"), config.Description, 36, 1, -100)

	local valueLabel = create("TextLabel", {
		Name = "Value",
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -14, 0, hasDescription and 10 or 0),
		Size = UDim2.fromOffset(76, hasDescription and 18 or 36),
		FontFace = Fonts.Medium,
		Text = "",
		TextColor3 = Theme.SubText,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Right,
		Parent = card,
	})

	local hitArea = create("TextButton", {
		Name = "Track",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 14, 1, -16),
		Size = UDim2.new(1, -28, 0, 24),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		Parent = card,
	})

	local rail = create("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 0, 0.5, 0),
		Size = UDim2.new(1, 0, 0, 4),
		BackgroundColor3 = Theme.Muted,
		BackgroundTransparency = 0.3,
		Parent = hitArea,
	}, { pill() })

	local fill = create("Frame", {
		Size = UDim2.new(0, 0, 1, 0),
		BackgroundColor3 = Theme.Accent,
		Parent = rail,
	}, { pill() })

	local knob = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0, 0, 0.5, 0),
		Size = UDim2.fromOffset(12, 12),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		Parent = rail,
	}, { pill() })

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

	local function renderKnob()
		local size = dragging and 18 or hovering and 15 or 12
		tween(knob, 0.2, { Size = UDim2.fromOffset(size, size) })
		tween(valueLabel, 0.2, { TextColor3 = (dragging or hovering) and Theme.Text or Theme.SubText })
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
			knob.Position = UDim2.new(alpha, 0, 0.5, 0)
		else
			tween(fill, 0.12, { Size = UDim2.new(alpha, 0, 1, 0) }, Enum.EasingStyle.Quad)
			tween(knob, 0.12, { Position = UDim2.new(alpha, 0, 0.5, 0) }, Enum.EasingStyle.Quad)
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
		renderKnob()
		setFromScreenX(input.Position.X)

		startDrag(input, function(position)
			setFromScreenX(position.X)
		end, function()
			dragging = false
			page.ScrollingEnabled = true
			renderKnob()
		end)
	end)

	attachGlow({ card, hitArea }, card, stroke, function(isHovering)
		if hovering ~= isHovering then
			hovering = isHovering
			renderKnob()
		end
	end)

	element:Set(config.Default ~= nil and config.Default or minimum, true, true)
	return finishElement(element, card)
end

function Tab:AddDropdown(first, second)
	local config = resolveConfig(first, second)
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
	addHeader(header, nameOf(config, "Dropdown"), nil, ROW_HEIGHT, 0.5, -14)

	local valueLabel = create("TextLabel", {
		Name = "Value",
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -36, 0, 0),
		Size = UDim2.new(0.5, -44, 0, ROW_HEIGHT),
		FontFace = Fonts.Regular,
		Text = "",
		TextColor3 = Theme.SubText,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Right,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = header,
	})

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
		ScrollBarImageTransparency = 0.6,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		Parent = card,
	}, {
		create("UIListLayout", { Padding = UDim.new(0, OPTION_GAP), SortOrder = Enum.SortOrder.LayoutOrder }),
	})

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
		tween(entry.Button, 0.2, {
			BackgroundTransparency = isSelected and 0.9 or entry.Hover and 0.94 or 1,
		}, Enum.EasingStyle.Quad)
		tween(entry.Label, 0.2, {
			TextColor3 = (isSelected or entry.Hover) and Theme.Text or Theme.SubText,
		}, Enum.EasingStyle.Quad)
		tween(entry.Dot, 0.2, { BackgroundTransparency = isSelected and 0 or 1 }, Enum.EasingStyle.Quad)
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
		tween(card, 0.35, { Size = UDim2.new(1, 0, 0, height) })
		tween(arrow, 0.35, { Rotation = open and 180 or 0 })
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
			}, { corner(6) })

			local label = create("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.new(0, 10, 0, 0),
				Size = UDim2.new(1, -32, 1, 0),
				FontFace = Fonts.Regular,
				Text = tostring(option),
				TextColor3 = Theme.SubText,
				TextSize = 13,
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

	return finishElement(element, card)
end

function Tab:AddInput(first, second)
	local config = resolveConfig(first, second)
	local card, stroke = self:_card(rowHeightFor(config), false)
	addHeader(card, nameOf(config, "Input"), config.Description, ROW_HEIGHT, 0.55, -22)

	local boxStroke = border(0.88)
	local box = create("TextBox", {
		Name = "Box",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -10, 0.5, 0),
		Size = UDim2.new(0.45, 0, 0, 28),
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundTransparency = 0.7,
		ClearTextOnFocus = false,
		ClipsDescendants = true,
		FontFace = Fonts.Regular,
		PlaceholderColor3 = Theme.SubText,
		PlaceholderText = tostring(config.Placeholder or "Type here"),
		Text = config.Default ~= nil and tostring(config.Default) or "",
		TextColor3 = Theme.Text,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = card,
	}, {
		corner(6),
		boxStroke,
		create("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }),
	})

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
		tween(boxStroke, 0.2, { Transparency = 0.35 }, Enum.EasingStyle.Quad)
		tween(box, 0.2, { BackgroundTransparency = 0.55 }, Enum.EasingStyle.Quad)
	end)

	box.FocusLost:Connect(function(enterPressed)
		tween(boxStroke, 0.2, { Transparency = 0.88 }, Enum.EasingStyle.Quad)
		tween(box, 0.2, { BackgroundTransparency = 0.7 }, Enum.EasingStyle.Quad)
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
	return finishElement(element, card)
end

function Tab:AddKeybind(first, second)
	local config = resolveConfig(first, second)
	local key = config.Default
	local listening = false

	local card, stroke = self:_card(rowHeightFor(config), true)
	addHeader(card, nameOf(config, "Keybind"), config.Description, ROW_HEIGHT, 1, -116)

	local badge = create("TextLabel", {
		Name = "Key",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -10, 0.5, 0),
		Size = UDim2.fromOffset(0, 26),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundTransparency = 0.7,
		FontFace = Fonts.Medium,
		Text = "",
		TextColor3 = Theme.Text,
		TextSize = 12,
		Parent = card,
	}, {
		corner(6),
		create("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }),
		create("UISizeConstraint", { MinSize = Vector2.new(36, 26) }),
	})

	local function render()
		if listening then
			badge.Text = "..."
		else
			badge.Text = key and key.Name or "None"
		end
		tween(badge, 0.2, { BackgroundTransparency = listening and 0.5 or 0.7 }, Enum.EasingStyle.Quad)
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
	return finishElement(element, card)
end

----------------------------------------------------------------------
-- Notifications
----------------------------------------------------------------------

local notificationHolder
local notificationCount = 0

local function getNotificationHolder()
	if notificationHolder and notificationHolder.Parent then
		return notificationHolder
	end

	local player = Players.LocalPlayer
	local gui = create("ScreenGui", {
		Name = "AcrylicUI_Notifications",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 200,
		Parent = player:WaitForChild("PlayerGui"),
	})

	notificationHolder = create("Frame", {
		Name = "Holder",
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -14, 1, -14),
		Size = UDim2.new(1, -28, 1, -28),
		BackgroundTransparency = 1,
		Parent = gui,
	}, {
		create("UISizeConstraint", { MaxSize = Vector2.new(300, math.huge) }),
		create("UIListLayout", {
			Padding = UDim.new(0, 8),
			SortOrder = Enum.SortOrder.LayoutOrder,
			VerticalAlignment = Enum.VerticalAlignment.Bottom,
			HorizontalAlignment = Enum.HorizontalAlignment.Right,
		}),
	})

	return notificationHolder
end

function Library:Notify(first, second)
	local config = typeof(first) == "table" and first or { Title = first, Content = second }
	local duration = tonumber(config.Duration) or 4
	local holder = getNotificationHolder()
	local hiddenPosition = UDim2.new(1, 60, 0, 0)

	notificationCount += 1

	local wrapper = create("Frame", {
		Name = "Notification",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = notificationCount,
		Parent = holder,
	})

	local progress = create("Frame", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = Theme.Accent,
	}, { pill() })

	local card = create("Frame", {
		Position = hiddenPosition,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = Theme.Background,
		BackgroundTransparency = 0.12,
		Parent = wrapper,
	}, {
		corner(10),
		border(0.82),
		create("UIPadding", {
			PaddingTop = UDim.new(0, 12),
			PaddingBottom = UDim.new(0, 12),
			PaddingLeft = UDim.new(0, 14),
			PaddingRight = UDim.new(0, 14),
		}),
		create("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }),
		create("TextLabel", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			FontFace = Fonts.Medium,
			Text = tostring(config.Title or "Notification"),
			TextColor3 = Theme.Text,
			TextSize = 14,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			LayoutOrder = 1,
		}),
		create("TextLabel", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			FontFace = Fonts.Regular,
			Text = tostring(config.Content or config.Description or ""),
			TextColor3 = Theme.SubText,
			TextSize = 13,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			Visible = (config.Content or config.Description) ~= nil,
			LayoutOrder = 2,
		}),
		create("Frame", {
			Size = UDim2.new(1, 0, 0, 2),
			BackgroundColor3 = Theme.Stroke,
			BackgroundTransparency = 0.9,
			LayoutOrder = 3,
		}, { pill(), progress }),
	})

	tween(card, 0.5, { Position = UDim2.new(0, 0, 0, 0) })
	tween(progress, duration, { Size = UDim2.new(0, 0, 1, 0) }, Enum.EasingStyle.Linear)

	local dismissed = false
	local function dismiss()
		if dismissed then
			return
		end
		dismissed = true
		local animation = tween(card, 0.35, { Position = hiddenPosition }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
		animation.Completed:Connect(function()
			wrapper:Destroy()
		end)
	end

	task.delay(duration, dismiss)

	return { Dismiss = dismiss }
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

function Window:_updateBlur()
	if not self._blur then
		return
	end
	local active = self._visible and not self._minimized
	tween(self._blur, 0.4, { Size = active and self._blurSize or 0 }, Enum.EasingStyle.Quad)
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
		ScrollBarThickness = 2,
		ScrollBarImageColor3 = Theme.Stroke,
		ScrollBarImageTransparency = 0.7,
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

	local scale = self._scale
	local function updateCanvas()
		local factor = scale.Scale
		if factor < 0.2 then
			return
		end
		page.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y / factor + 24)
	end
	layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(updateCanvas)

	local tab = setmetatable({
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
	local color = active and Theme.Text or tab._hover and Color3.fromRGB(205, 207, 214) or Theme.SubText
	tween(tab._label, 0.25, { TextColor3 = color }, Enum.EasingStyle.Quad)
	if tab._icon then
		tween(tab._icon, 0.25, { ImageColor3 = color }, Enum.EasingStyle.Quad)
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
	self._current = tab

	local highlight = self._highlight
	local highlightPosition = UDim2.new(0, TAB_PADDING, 0, tab._offsetY)
	if instant or not previous then
		highlight.Position = highlightPosition
		highlight.Visible = true
	else
		tween(highlight, 0.4, { Position = highlightPosition })
	end

	for _, other in ipairs(self._tabs) do
		self:_renderTab(other)
		if other ~= tab and other ~= previous then
			other._page.Visible = false
		end
	end

	local page = tab._page
	if instant or not previous then
		page.Position = UDim2.new(0, 0, 0, 0)
		page.Visible = true
		if previous then
			previous._page.Visible = false
		end
	else
		local direction = tab._index > previous._index and 1 or -1

		if not page.Visible then
			page.Position = UDim2.new(0, 0, direction, 0)
			page.Visible = true
		end
		tween(page, 0.45, { Position = UDim2.new(0, 0, 0, 0) })

		local oldPage = previous._page
		local exit = tween(oldPage, 0.45, { Position = UDim2.new(0, 0, -direction, 0) })
		exit.Completed:Connect(function()
			if self._current ~= previous then
				oldPage.Visible = false
			end
		end)
	end

	tab._updateCanvas()
end

function Window:SetVisible(visible)
	visible = visible and true or false
	if self._visible == visible then
		return
	end
	self._visible = visible
	self:_updateBlur()

	local root, scale = self._root, self._scale
	local opener, openerScale = self._opener, self._openerScale

	if visible then
		root.Visible = true
		local animation = tween(scale, 0.45, { Scale = 1 })
		animation.Completed:Connect(function()
			if self._visible and self._current then
				self._current._updateCanvas()
			end
		end)

		local hide = tween(openerScale, 0.25, { Scale = 0.01 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
		hide.Completed:Connect(function()
			if self._visible then
				opener.Visible = false
			end
		end)
	else
		local animation = tween(scale, 0.3, { Scale = 0.01 }, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
		animation.Completed:Connect(function()
			if not self._visible then
				root.Visible = false
			end
		end)

		if self._showOpener then
			opener.Visible = true
			tween(openerScale, 0.4, { Scale = 1 }, Enum.EasingStyle.Back)
		end
	end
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
	self:_updateBlur()
	tween(self._body, 0.45, {
		Size = minimized and UDim2.new(1, 0, 0, TOPBAR_HEIGHT) or UDim2.new(1, 0, 1, 0),
	})
end

function Window:Notify(...)
	return Library:Notify(...)
end

function Window:Destroy()
	for _, connection in ipairs(self._connections) do
		connection:Disconnect()
	end
	table.clear(self._connections)
	if self._blur then
		self._blur:Destroy()
		self._blur = nil
	end
	self._gui:Destroy()
end

function Library:CreateWindow(config)
	if typeof(config) == "string" then
		config = { Title = config }
	end
	config = config or {}

	local player = Players.LocalPlayer
	assert(player, "[AcrylicUI] CreateWindow must be called from a LocalScript.")

	if typeof(config.Accent) == "Color3" then
		Theme.Accent = config.Accent
	end

	local wantedSize = Vector2.new(600, 400)
	if typeof(config.Size) == "Vector2" then
		wantedSize = config.Size
	elseif typeof(config.Size) == "UDim2" then
		wantedSize = Vector2.new(config.Size.X.Offset, config.Size.Y.Offset)
	end

	local toggleKey = config.ToggleKey
	if toggleKey == nil then
		toggleKey = Enum.KeyCode.RightShift
	end

	local gui = create("ScreenGui", {
		Name = "AcrylicUI",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = tonumber(config.DisplayOrder) or 100,
		Parent = config.Parent or player:WaitForChild("PlayerGui"),
	})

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

	local scale = create("UIScale", { Scale = 0.01 })
	local root = create("Frame", {
		Name = "Window",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.fromOffset(wantedSize.X, wantedSize.Y),
		BackgroundTransparency = 1,
		Parent = gui,
	}, { scale })

	local body = create("Frame", {
		Name = "Body",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Parent = root,
	})

	for layer = 1, 3 do
		create("Frame", {
			Name = "Shadow",
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 3),
			Size = UDim2.new(1, layer * 8, 1, layer * 8),
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 0.93,
			ZIndex = 0,
			Parent = body,
		}, { corner(14 + layer * 4) })
	end

	local main = create("Frame", {
		Name = "Main",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = Theme.Background,
		BackgroundTransparency = tonumber(config.Transparency) or 0.2,
		ClipsDescendants = true,
		Active = true,
		ZIndex = 1,
		Parent = body,
	}, {
		corner(14),
		create("UIGradient", {
			Rotation = 55,
			Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(176, 178, 188)),
		}),
		create("UIStroke", {
			Color = Theme.Stroke,
			Transparency = 0.68,
			Thickness = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}, {
			create("UIGradient", {
				Rotation = 50,
				Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 0),
					NumberSequenceKeypoint.new(0.5, 0.75),
					NumberSequenceKeypoint.new(1, 0.35),
				}),
			}),
		}),
	})

	-- Top bar
	local topBar = create("Frame", {
		Name = "TopBar",
		Size = UDim2.new(1, 0, 0, TOPBAR_HEIGHT),
		BackgroundTransparency = 1,
		Active = true,
		Parent = main,
	}, {
		create("Frame", {
			Name = "Divider",
			Position = UDim2.new(0, 0, 1, -1),
			Size = UDim2.new(1, 0, 0, 1),
			BackgroundColor3 = Theme.Stroke,
			BackgroundTransparency = 0.92,
		}),
	})

	local titleText = escapeRichText(tostring(config.Title or "Acrylic UI"))
	local subTitle = config.SubTitle or config.Subtitle
	if subTitle then
		local color = Theme.SubText
		titleText = titleText
			.. string.format(
				'   <font color="rgb(%d,%d,%d)" size="12">%s</font>',
				math.floor(color.R * 255 + 0.5),
				math.floor(color.G * 255 + 0.5),
				math.floor(color.B * 255 + 0.5),
				escapeRichText(tostring(subTitle))
			)
	end

	create("TextLabel", {
		Name = "Title",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 18, 0, 0),
		Size = UDim2.new(1, -110, 1, 0),
		FontFace = Fonts.Bold,
		RichText = true,
		Text = titleText,
		TextColor3 = Theme.Text,
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = topBar,
	})

	local function controlButton(name, xOffset)
		local button = create("TextButton", {
			Name = name,
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, xOffset, 0.5, 0),
			Size = UDim2.fromOffset(32, 32),
			BackgroundColor3 = Theme.Surface,
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			Parent = topBar,
		}, { corner(8) })

		button.InputBegan:Connect(function(input)
			if input.UserInputType == MouseMovement or input.UserInputType == Touch then
				tween(button, 0.2, { BackgroundTransparency = 0.88 }, Enum.EasingStyle.Quad)
			end
		end)
		button.InputEnded:Connect(function(input)
			if input.UserInputType == MouseMovement or input.UserInputType == Touch then
				tween(button, 0.2, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad)
			end
		end)
		return button
	end

	local closeButton = controlButton("Close", -8)
	drawBar(closeButton, 13, 2, 45)
	drawBar(closeButton, 13, 2, -45)

	local minimizeButton = controlButton("Minimize", -44)
	drawBar(minimizeButton, 12, 2, 0)

	-- Sidebar
	local sidebar = create("Frame", {
		Name = "Sidebar",
		Position = UDim2.new(0, 0, 0, TOPBAR_HEIGHT),
		Size = UDim2.new(0, 150, 1, -TOPBAR_HEIGHT),
		BackgroundTransparency = 1,
		Parent = main,
	})

	local tabScroll = create("ScrollingFrame", {
		Name = "Tabs",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 1, 0),
		CanvasSize = UDim2.new(0, 0, 0, 0),
		ScrollBarThickness = 0,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		Parent = sidebar,
	})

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
		create("Frame", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 0, 0.5, 0),
			Size = UDim2.fromOffset(3, 14),
			BackgroundColor3 = Theme.Accent,
		}, { pill() }),
	})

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

	local sidebarDivider = create("Frame", {
		Name = "SidebarDivider",
		Position = UDim2.new(0, 150, 0, TOPBAR_HEIGHT),
		Size = UDim2.new(0, 1, 1, -TOPBAR_HEIGHT),
		BackgroundColor3 = Theme.Stroke,
		BackgroundTransparency = 0.92,
		Parent = main,
	})

	local pages = create("Frame", {
		Name = "Pages",
		Position = UDim2.new(0, 151, 0, TOPBAR_HEIGHT),
		Size = UDim2.new(1, -151, 1, -TOPBAR_HEIGHT),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Parent = main,
	})

	-- Floating button that reopens a hidden window (essential on touch devices)
	local openerScale = create("UIScale", { Scale = 0.01 })
	local opener = create("TextButton", {
		Name = "OpenButton",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, UserInputService.TouchEnabled and 56 or 16, 0.5, 0),
		Size = UDim2.fromOffset(44, 44),
		BackgroundColor3 = Theme.Background,
		BackgroundTransparency = 0.15,
		Text = "",
		AutoButtonColor = false,
		Visible = false,
		Parent = gui,
	}, { corner(12), border(0.7), openerScale })
	for line = -1, 1 do
		drawBar(opener, 16, 2, 0, line * 5)
	end

	local blur
	if config.Blur ~= false then
		blur = create("BlurEffect", { Name = "AcrylicUI_Blur", Size = 0, Parent = Lighting })
	end

	local showOpener = config.ShowOpenButton
	if showOpener == nil then
		showOpener = true
	end

	local window = setmetatable({
		Flags = Library.Flags,
		_gui = gui,
		_root = root,
		_body = body,
		_scale = scale,
		_pages = pages,
		_tabScroll = tabScroll,
		_tabList = tabList,
		_highlight = highlight,
		_opener = opener,
		_openerScale = openerScale,
		_showOpener = showOpener,
		_blur = blur,
		_blurSize = tonumber(config.BlurSize) or 14,
		_tabs = {},
		_connections = {},
		_current = nil,
		_visible = true,
		_minimized = false,
	}, Window)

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
		local sidebarWidth = width < 470 and 104 or 150

		currentSize = Vector2.new(width, height)
		root.Size = UDim2.fromOffset(width, height)
		sidebar.Size = UDim2.new(0, sidebarWidth, 1, -TOPBAR_HEIGHT)
		sidebarDivider.Position = UDim2.new(0, sidebarWidth, 0, TOPBAR_HEIGHT)
		pages.Position = UDim2.new(0, sidebarWidth + 1, 0, TOPBAR_HEIGHT)
		pages.Size = UDim2.new(1, -(sidebarWidth + 1), 1, -TOPBAR_HEIGHT)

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
			tween(root, 0.1, { Position = UDim2.new(0.5, x, 0.5, y) }, Enum.EasingStyle.Quad)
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
		tween(openerScale, 0.15, { Scale = 0.92 }, Enum.EasingStyle.Quad)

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
			tween(opener, 0.1, { Position = UDim2.new(0, x, 0.5, y) }, Enum.EasingStyle.Quad)
		end, function()
			if not window._visible then
				tween(openerScale, 0.2, { Scale = 1 }, Enum.EasingStyle.Quad)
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

	closeButton.Activated:Connect(function()
		window:SetVisible(false)
	end)

	minimizeButton.Activated:Connect(function()
		window:SetMinimized(not window._minimized)
	end)

	if toggleKey then
		window:_track(UserInputService.InputBegan:Connect(function(input, processed)
			if not processed and input.KeyCode == toggleKey then
				window:Toggle()
			end
		end))
	end

	-- Entrance
	local entrance = tween(scale, 0.5, { Scale = 1 })
	entrance.Completed:Connect(function()
		if window._current then
			window._current._updateCanvas()
		end
	end)
	window:_updateBlur()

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
