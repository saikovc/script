local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local Stats = game:GetService("Stats")

local LocalPlayer = Players.LocalPlayer
local SoraUI = {}
SoraUI.__index = SoraUI

local Theme = {
	MainBg = Color3.fromRGB(22, 24, 27),
	SidebarBg = Color3.fromRGB(18, 20, 23),
	CardBg = Color3.fromRGB(30, 33, 37),
	CardHover = Color3.fromRGB(38, 41, 46),
	Stroke = Color3.fromRGB(48, 52, 58),
	TextPrimary = Color3.fromRGB(240, 240, 240),
	TextSecondary = Color3.fromRGB(145, 150, 158),
	Accent = Color3.fromRGB(255, 255, 255),
	ToggleOff = Color3.fromRGB(50, 54, 60),
	ToggleOn = Color3.fromRGB(235, 235, 235)
}

local function Create(class, props)
	local inst = Instance.new(class)
	for k, v in pairs(props) do
		if k ~= "Parent" then
			inst[k] = v
		end
	end
	if props.Parent then
		inst.Parent = props.Parent
	end
	return inst
end

local function MakeDraggable(frame, dragHandle)
	local dragging, dragInput, dragStart, startPos
	dragHandle = dragHandle or frame

	dragHandle.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = frame.Position

			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)

	dragHandle.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			local delta = input.Position - dragStart
			frame.Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
		end
	end)
end

local function GetPingMs()
	local ok, pingVal = pcall(function()
		local perfStats = Stats:FindFirstChild("PerformanceStats")
		if perfStats and perfStats:FindFirstChild("Ping") then
			return perfStats.Ping:GetValue()
		end
		return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
	end)
	if ok and type(pingVal) == "number" then
		return math.max(0, math.floor(pingVal + 0.5))
	end
	return nil
end

function SoraUI:CreateWindow(config)
	config = config or {}
	local TitleText = config.Title or "SORA"

	local Window = {
		Tabs = {},
		Visible = true
	}

	local ParentGui = (gethui and gethui()) or game:GetService("CoreGui") or LocalPlayer:WaitForChild("PlayerGui")
	local ScreenGui = Create("ScreenGui", {
		Name = "SoraUI",
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		Parent = ParentGui
	})

	-- Mobile Responsive Scaling
	local UIScale = Create("UIScale", { Parent = ScreenGui })
	local function UpdateScale()
		local cam = workspace.CurrentCamera
		if not cam then return end
		local viewport = cam.ViewportSize
		if viewport.X < 750 then
			UIScale.Scale = math.clamp(viewport.X / 780, 0.55, 1)
		else
			UIScale.Scale = 1
		end
	end
	if workspace.CurrentCamera then
		workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(UpdateScale)
	end
	UpdateScale()

	-- Mobile Floating Toggle Button
	local MobileBtn = Create("TextButton", {
		Name = "MobileToggle",
		Size = UDim2.new(0, 42, 0, 42),
		Position = UDim2.new(0, 16, 0.5, -21),
		BackgroundColor3 = Theme.MainBg,
		BackgroundTransparency = 0.1,
		Text = string.sub(TitleText, 1, 1),
		Font = Enum.Font.GothamBold,
		TextSize = 18,
		TextColor3 = Theme.TextPrimary,
		Parent = ScreenGui
	})
	Create("UICorner", { CornerRadius = UDim.new(1, 0), Parent = MobileBtn })
	Create("UIStroke", { Color = Theme.Stroke, Thickness = 1.5, Parent = MobileBtn })
	MakeDraggable(MobileBtn)

	-- Root Container
	local Root = Create("Frame", {
		Name = "Root",
		Size = UDim2.new(0, 720, 0, 410),
		Position = UDim2.new(0.5, -360, 0.5, -205),
		BackgroundTransparency = 1,
		Parent = ScreenGui
	})

	MobileBtn.MouseButton1Click:Connect(function()
		Window.Visible = not Window.Visible
		Root.Visible = Window.Visible
	end)

	-- Main Window
	local MainFrame = Create("Frame", {
		Name = "MainFrame",
		Size = UDim2.new(0, 540, 1, 0),
		Position = UDim2.new(0, 0, 0, 0),
		BackgroundColor3 = Theme.MainBg,
		BackgroundTransparency = 0.14,
		ClipsDescendants = true,
		Parent = Root
	})
	Create("UICorner", { CornerRadius = UDim.new(0, 12), Parent = MainFrame })
	Create("UIStroke", { Color = Theme.Stroke, Thickness = 1, Parent = MainFrame })

	-- Left Icon Sidebar
	local LeftSidebar = Create("Frame", {
		Size = UDim2.new(0, 48, 1, 0),
		BackgroundColor3 = Theme.SidebarBg,
		BackgroundTransparency = 0.2,
		Parent = MainFrame
	})
	Create("Frame", {
		Size = UDim2.new(0, 1, 1, 0),
		Position = UDim2.new(1, -1, 0, 0),
		BackgroundColor3 = Theme.Stroke,
		BorderSizePixel = 0,
		Parent = LeftSidebar
	})

	local LogoBadge = Create("TextLabel", {
		Size = UDim2.new(0, 28, 0, 28),
		Position = UDim2.new(0.5, -14, 0, 14),
		BackgroundColor3 = Theme.Accent,
		Text = string.sub(TitleText, 1, 1),
		Font = Enum.Font.GothamBlack,
		TextSize = 15,
		TextColor3 = Color3.fromRGB(15, 15, 15),
		Parent = LeftSidebar
	})
	Create("UICorner", { CornerRadius = UDim.new(0, 7), Parent = LogoBadge })

	local TabButtonHolder = Create("ScrollingFrame", {
		Size = UDim2.new(1, 0, 1, -60),
		Position = UDim2.new(0, 0, 0, 54),
		BackgroundTransparency = 1,
		ScrollBarThickness = 0,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		Parent = LeftSidebar
	})
	Create("UIListLayout", {
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		Padding = UDim.new(0, 8),
		Parent = TabButtonHolder
	})

	-- Header
	local Header = Create("Frame", {
		Size = UDim2.new(1, -48, 0, 62),
		Position = UDim2.new(0, 48, 0, 0),
		BackgroundTransparency = 1,
		Parent = MainFrame
	})
	MakeDraggable(Root, Header)

	local BrandLabel = Create("TextLabel", {
		Size = UDim2.new(0, 200, 0, 14),
		Position = UDim2.new(0, 18, 0, 12),
		BackgroundTransparency = 1,
		Text = string.upper(TitleText),
		Font = Enum.Font.GothamBold,
		TextSize = 9,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = Theme.TextSecondary,
		Parent = Header
	})

	local ActiveTabTitle = Create("TextLabel", {
		Size = UDim2.new(0, 240, 0, 24),
		Position = UDim2.new(0, 18, 0, 26),
		BackgroundTransparency = 1,
		Text = "",
		Font = Enum.Font.GothamBold,
		TextSize = 20,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = Theme.TextPrimary,
		Parent = Header
	})

	local CloseBtn = Create("TextButton", {
		Size = UDim2.new(0, 26, 0, 26),
		Position = UDim2.new(1, -42, 0, 18),
		BackgroundColor3 = Theme.CardBg,
		Text = "×",
		Font = Enum.Font.GothamMedium,
		TextSize = 16,
		TextColor3 = Theme.TextSecondary,
		Parent = Header
	})
	Create("UICorner", { CornerRadius = UDim.new(0, 6), Parent = CloseBtn })
	Create("UIStroke", { Color = Theme.Stroke, Thickness = 1, Parent = CloseBtn })
	CloseBtn.MouseButton1Click:Connect(function()
		Window.Visible = false
		Root.Visible = false
	end)

	-- Pages Container
	local PagesHolder = Create("Frame", {
		Size = UDim2.new(1, -48, 1, -66),
		Position = UDim2.new(0, 48, 0, 62),
		BackgroundTransparency = 1,
		Parent = MainFrame
	})

	-- ==========================================
	-- RIGHT TELEMETRY SIDEBAR (Ping + FPS + Players)
	-- ==========================================
	local RightPanel = Create("Frame", {
		Name = "TelemetryPanel",
		Size = UDim2.new(0, 170, 1, 0),
		Position = UDim2.new(0, 550, 0, 0),
		BackgroundColor3 = Theme.MainBg,
		BackgroundTransparency = 0.14,
		Parent = Root
	})
	Create("UICorner", { CornerRadius = UDim.new(0, 12), Parent = RightPanel })
	Create("UIStroke", { Color = Theme.Stroke, Thickness = 1, Parent = RightPanel })

	local RightList = Create("Frame", {
		Size = UDim2.new(1, -20, 1, -20),
		Position = UDim2.new(0, 10, 0, 10),
		BackgroundTransparency = 1,
		Parent = RightPanel
	})
	Create("UIListLayout", {
		Padding = UDim.new(0, 8),
		Parent = RightList
	})

	local function CreateStatCard(label, initialVal, iconSymbol)
		local Card = Create("Frame", {
			Size = UDim2.new(1, 0, 0, 46),
			BackgroundColor3 = Theme.CardBg,
			BackgroundTransparency = 0.25,
			Parent = RightList
		})
		Create("UICorner", { CornerRadius = UDim.new(0, 8), Parent = Card })
		Create("UIStroke", { Color = Theme.Stroke, Thickness = 1, Parent = Card })

		Create("TextLabel", {
			Size = UDim2.new(0, 24, 1, 0),
			Position = UDim2.new(0, 6, 0, 0),
			BackgroundTransparency = 1,
			Text = iconSymbol,
			Font = Enum.Font.GothamBold,
			TextSize = 13,
			TextColor3 = Theme.TextSecondary,
			Parent = Card
		})

		Create("TextLabel", {
			Size = UDim2.new(1, -36, 0, 14),
			Position = UDim2.new(0, 32, 0, 8),
			BackgroundTransparency = 1,
			Text = string.upper(label),
			Font = Enum.Font.GothamBold,
			TextSize = 8,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextColor3 = Theme.TextSecondary,
			Parent = Card
		})

		local ValLabel = Create("TextLabel", {
			Size = UDim2.new(1, -36, 0, 16),
			Position = UDim2.new(0, 32, 0, 21),
			BackgroundTransparency = 1,
			Text = initialVal,
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextColor3 = Theme.TextPrimary,
			Parent = Card
		})

		return ValLabel
	end

	local PingLbl = CreateStatCard("PING", "-- ms", "📶")
	local FPSLbl = CreateStatCard("FPS", "-- FPS", "⚡")
	local PlayersLbl = CreateStatCard("PLAYERS", tostring(#Players:GetPlayers()), "👥")

	local frameCount = 0
	local lastTick = os.clock()

	RunService.RenderStepped:Connect(function()
		if not Root.Visible then return end
		frameCount = frameCount + 1
		local now = os.clock()
		if now - lastTick >= 0.5 then
			local fps = math.floor(frameCount / (now - lastTick))
			FPSLbl.Text = tostring(fps) .. " FPS"

			local ping = GetPingMs()
			PingLbl.Text = ping and (tostring(ping) .. " ms") or "N/A"

			PlayersLbl.Text = tostring(#Players:GetPlayers())

			frameCount = 0
			lastTick = now
		end
	end)

	-- ==========================================
	-- TAB API: window:AddTab(name, icon)
	-- ==========================================
	function Window:AddTab(tabName, iconText)
		local Tab = {}
		iconText = iconText or "◈"

		local TabBtn = Create("TextButton", {
			Size = UDim2.new(0, 32, 0, 32),
			BackgroundColor3 = Theme.CardHover,
			BackgroundTransparency = 1,
			Text = iconText,
			Font = Enum.Font.GothamBold,
			TextSize = 14,
			TextColor3 = Theme.TextSecondary,
			Parent = TabButtonHolder
		})
		Create("UICorner", { CornerRadius = UDim.new(0, 8), Parent = TabBtn })

		local Page = Create("ScrollingFrame", {
			Size = UDim2.new(1, -24, 1, -8),
			Position = UDim2.new(0, 12, 0, 0),
			BackgroundTransparency = 1,
			ScrollBarThickness = 2,
			ScrollBarImageColor3 = Theme.Stroke,
			CanvasSize = UDim2.new(0, 0, 0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			Visible = false,
			Parent = PagesHolder
		})
		Create("UIListLayout", {
			Padding = UDim.new(0, 6),
			SortOrder = Enum.SortOrder.LayoutOrder,
			Parent = Page
		})
		Create("UIPadding", {
			PaddingBottom = UDim.new(0, 12),
			Parent = Page
		})

		local function SelectTab()
			for _, t in ipairs(Window.Tabs) do
				t.Page.Visible = false
				t.Button.BackgroundTransparency = 1
				t.Button.TextColor3 = Theme.TextSecondary
			end
			Page.Visible = true
			TabBtn.BackgroundTransparency = 0
			TabBtn.TextColor3 = Theme.TextPrimary
			ActiveTabTitle.Text = tabName
		end

		TabBtn.MouseButton1Click:Connect(SelectTab)

		table.insert(Window.Tabs, { Button = TabBtn, Page = Page })
		if #Window.Tabs == 1 then
			SelectTab()
		end

		function Tab:AddSection(leftTitle, rightTitle)
			local SecFrame = Create("Frame", {
				Size = UDim2.new(1, 0, 0, 22),
				BackgroundTransparency = 1,
				Parent = Page
			})
			Create("TextLabel", {
				Size = UDim2.new(0.5, 0, 1, 0),
				Position = UDim2.new(0, 6, 0, 4),
				BackgroundTransparency = 1,
				Text = string.upper(leftTitle or ""),
				Font = Enum.Font.GothamBold,
				TextSize = 9,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = Theme.TextSecondary,
				Parent = SecFrame
			})
			if rightTitle then
				Create("TextLabel", {
					Size = UDim2.new(0.5, -12, 1, 0),
					Position = UDim2.new(0.5, 0, 0, 4),
					BackgroundTransparency = 1,
					Text = string.upper(rightTitle),
					Font = Enum.Font.GothamBold,
					TextSize = 9,
					TextXAlignment = Enum.TextXAlignment.Right,
					TextColor3 = Theme.TextSecondary,
					Parent = SecFrame
				})
			end
		end

		-- ==========================================
		-- TOGGLE: tab:AddToggle(options)
		-- ==========================================
		function Tab:AddToggle(opts)
			opts = opts or {}
			local name = opts.Name or "Toggle"
			local icon = opts.Icon or "◎"
			local state = opts.Default or false
			local callback = opts.Callback or function() end

			local Row = Create("TextButton", {
				Size = UDim2.new(1, 0, 0, 38),
				BackgroundColor3 = Theme.CardBg,
				BackgroundTransparency = 0.2,
				Text = "",
				AutoButtonColor = false,
				Parent = Page
			})
			Create("UICorner", { CornerRadius = UDim.new(0, 8), Parent = Row })
			Create("UIStroke", { Color = Theme.Stroke, Thickness = 1, Parent = Row })

			Create("TextLabel", {
				Size = UDim2.new(0, 28, 1, 0),
				Position = UDim2.new(0, 8, 0, 0),
				BackgroundTransparency = 1,
				Text = icon,
				Font = Enum.Font.GothamMedium,
				TextSize = 13,
				TextColor3 = Theme.TextSecondary,
				Parent = Row
			})

			local Title = Create("TextLabel", {
				Size = UDim2.new(1, -90, 1, 0),
				Position = UDim2.new(0, 36, 0, 0),
				BackgroundTransparency = 1,
				Text = name,
				Font = Enum.Font.GothamMedium,
				TextSize = 13,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = state and Theme.TextPrimary or Theme.TextSecondary,
				Parent = Row
			})

			local Pill = Create("Frame", {
				Size = UDim2.new(0, 34, 0, 18),
				Position = UDim2.new(1, -46, 0.5, -9),
				BackgroundColor3 = state and Theme.ToggleOn or Theme.ToggleOff,
				Parent = Row
			})
			Create("UICorner", { CornerRadius = UDim.new(1, 0), Parent = Pill })

			local Knob = Create("Frame", {
				Size = UDim2.new(0, 12, 0, 12),
				Position = state and UDim2.new(1, -15, 0.5, -6) or UDim2.new(0, 3, 0.5, -6),
				BackgroundColor3 = state and Color3.fromRGB(20, 20, 20) or Theme.TextPrimary,
				Parent = Pill
			})
			Create("UICorner", { CornerRadius = UDim.new(1, 0), Parent = Knob })

			local function SetState(val)
				state = val
				TweenService:Create(Pill, TweenInfo.new(0.18), {
					BackgroundColor3 = state and Theme.ToggleOn or Theme.ToggleOff
				}):Play()
				TweenService:Create(Knob, TweenInfo.new(0.18), {
					Position = state and UDim2.new(1, -15, 0.5, -6) or UDim2.new(0, 3, 0.5, -6),
					BackgroundColor3 = state and Color3.fromRGB(20, 20, 20) or Theme.TextPrimary
				}):Play()
				Title.TextColor3 = state and Theme.TextPrimary or Theme.TextSecondary
				task.spawn(callback, state)
			end

			Row.MouseButton1Click:Connect(function()
				SetState(not state)
			end)

			return { Set = SetState }
		end

		-- ==========================================
		-- BUTTON: tab:AddButton(options)
		-- ==========================================
		function Tab:AddButton(opts)
			opts = opts or {}
			local name = opts.Name or "Button"
			local icon = opts.Icon or "⚡"
			local callback = opts.Callback or function() end

			local Row = Create("TextButton", {
				Size = UDim2.new(1, 0, 0, 38),
				BackgroundColor3 = Theme.CardBg,
				BackgroundTransparency = 0.2,
				Text = "",
				AutoButtonColor = false,
				Parent = Page
			})
			Create("UICorner", { CornerRadius = UDim.new(0, 8), Parent = Row })
			Create("UIStroke", { Color = Theme.Stroke, Thickness = 1, Parent = Row })

			Create("TextLabel", {
				Size = UDim2.new(0, 28, 1, 0),
				Position = UDim2.new(0, 8, 0, 0),
				BackgroundTransparency = 1,
				Text = icon,
				Font = Enum.Font.GothamMedium,
				TextSize = 13,
				TextColor3 = Theme.TextSecondary,
				Parent = Row
			})

			Create("TextLabel", {
				Size = UDim2.new(1, -90, 1, 0),
				Position = UDim2.new(0, 36, 0, 0),
				BackgroundTransparency = 1,
				Text = name,
				Font = Enum.Font.GothamMedium,
				TextSize = 13,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = Theme.TextPrimary,
				Parent = Row
			})

			Create("TextLabel", {
				Size = UDim2.new(0, 40, 1, 0),
				Position = UDim2.new(1, -48, 0, 0),
				BackgroundTransparency = 1,
				Text = "›",
				Font = Enum.Font.GothamBold,
				TextSize = 18,
				TextColor3 = Theme.TextSecondary,
				Parent = Row
			})

			Row.MouseButton1Click:Connect(function()
				TweenService:Create(Row, TweenInfo.new(0.1), { BackgroundColor3 = Theme.CardHover }):Play()
				task.delay(0.1, function()
					TweenService:Create(Row, TweenInfo.new(0.15), { BackgroundColor3 = Theme.CardBg }):Play()
				end)
				task.spawn(callback)
			end)
		end

		-- ==========================================
		-- SLIDER: tab:AddSlider(options)
		-- ==========================================
		function Tab:AddSlider(opts)
			opts = opts or {}
			local name = opts.Name or "Slider"
			local icon = opts.Icon or "⌖"
			local min = opts.Min or 0
			local max = opts.Max or 100
			local default = math.clamp(opts.Default or min, min, max)
			local suffix = opts.Suffix or ""
			local callback = opts.Callback or function() end

			local Card = Create("Frame", {
				Size = UDim2.new(1, 0, 0, 52),
				BackgroundColor3 = Theme.CardBg,
				BackgroundTransparency = 0.2,
				Parent = Page
			})
			Create("UICorner", { CornerRadius = UDim.new(0, 8), Parent = Card })
			Create("UIStroke", { Color = Theme.Stroke, Thickness = 1, Parent = Card })

			Create("TextLabel", {
				Size = UDim2.new(0, 28, 0, 28),
				Position = UDim2.new(0, 8, 0, 4),
				BackgroundTransparency = 1,
				Text = icon,
				Font = Enum.Font.GothamMedium,
				TextSize = 13,
				TextColor3 = Theme.TextSecondary,
				Parent = Card
			})

			Create("TextLabel", {
				Size = UDim2.new(1, -110, 0, 28),
				Position = UDim2.new(0, 36, 0, 4),
				BackgroundTransparency = 1,
				Text = name,
				Font = Enum.Font.GothamMedium,
				TextSize = 13,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = Theme.TextPrimary,
				Parent = Card
			})

			local ValueLabel = Create("TextLabel", {
				Size = UDim2.new(0, 60, 0, 28),
				Position = UDim2.new(1, -72, 0, 4),
				BackgroundTransparency = 1,
				Text = tostring(default) .. suffix,
				Font = Enum.Font.GothamBold,
				TextSize = 12,
				TextXAlignment = Enum.TextXAlignment.Right,
				TextColor3 = Theme.TextSecondary,
				Parent = Card
			})

			local Track = Create("TextButton", {
				Size = UDim2.new(1, -24, 0, 6),
				Position = UDim2.new(0, 12, 0, 36),
				BackgroundColor3 = Theme.ToggleOff,
				Text = "",
				AutoButtonColor = false,
				Parent = Card
			})
			Create("UICorner", { CornerRadius = UDim.new(1, 0), Parent = Track })

			local initialPct = (max == min) and 0 or ((default - min) / (max - min))
			local Fill = Create("Frame", {
				Size = UDim2.new(initialPct, 0, 1, 0),
				BackgroundColor3 = Theme.Accent,
				Parent = Track
			})
			Create("UICorner", { CornerRadius = UDim.new(1, 0), Parent = Fill })

			local Knob = Create("Frame", {
				Size = UDim2.new(0, 12, 0, 12),
				Position = UDim2.new(1, -6, 0.5, -6),
				BackgroundColor3 = Theme.Accent,
				Parent = Fill
			})
			Create("UICorner", { CornerRadius = UDim.new(1, 0), Parent = Knob })

			local dragging = false
			local function UpdateFromInput(input)
				if Track.AbsoluteSize.X <= 0 then return end
				local pct = math.clamp((input.Position.X - Track.AbsolutePosition.X) / Track.AbsoluteSize.X, 0, 1)
				local val = math.floor((min + (max - min) * pct) * 10 + 0.5) / 10
				if opts.Integer then val = math.floor(val + 0.5) end
				Fill.Size = UDim2.new(pct, 0, 1, 0)
				ValueLabel.Text = tostring(val) .. suffix
				task.spawn(callback, val)
			end

			Track.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					dragging = true
					UpdateFromInput(input)
				end
			end)

			UserInputService.InputChanged:Connect(function(input)
				if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
					UpdateFromInput(input)
				end
			end)

			UserInputService.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					dragging = false
				end
			end)
		end

		-- ==========================================
		-- DROPDOWN: tab:AddDropdown(options)
		-- ==========================================
		function Tab:AddDropdown(opts)
			opts = opts or {}
			local name = opts.Name or "Dropdown"
			local icon = opts.Icon or "☰"
			local list = opts.Options or { "Option 1", "Option 2" }
			local selected = opts.Default or list[1]
			local callback = opts.Callback or function() end
			local expanded = false

			local Container = Create("Frame", {
				Size = UDim2.new(1, 0, 0, 38),
				BackgroundColor3 = Theme.CardBg,
				BackgroundTransparency = 0.2,
				ClipsDescendants = true,
				Parent = Page
			})
			Create("UICorner", { CornerRadius = UDim.new(0, 8), Parent = Container })
			Create("UIStroke", { Color = Theme.Stroke, Thickness = 1, Parent = Container })

			local HeaderBtn = Create("TextButton", {
				Size = UDim2.new(1, 0, 0, 38),
				BackgroundTransparency = 1,
				Text = "",
				Parent = Container
			})

			Create("TextLabel", {
				Size = UDim2.new(0, 28, 1, 0),
				Position = UDim2.new(0, 8, 0, 0),
				BackgroundTransparency = 1,
				Text = icon,
				Font = Enum.Font.GothamMedium,
				TextSize = 13,
				TextColor3 = Theme.TextSecondary,
				Parent = HeaderBtn
			})

			Create("TextLabel", {
				Size = UDim2.new(0.5, 0, 1, 0),
				Position = UDim2.new(0, 36, 0, 0),
				BackgroundTransparency = 1,
				Text = name,
				Font = Enum.Font.GothamMedium,
				TextSize = 13,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = Theme.TextPrimary,
				Parent = HeaderBtn
			})

			local SelectedLbl = Create("TextLabel", {
				Size = UDim2.new(0.45, -12, 1, 0),
				Position = UDim2.new(0.55, 0, 0, 0),
				BackgroundTransparency = 1,
				Text = tostring(selected) .. "  ▾",
				Font = Enum.Font.GothamMedium,
				TextSize = 12,
				TextXAlignment = Enum.TextXAlignment.Right,
				TextColor3 = Theme.TextSecondary,
				Parent = HeaderBtn
			})

			local OptionList = Create("Frame", {
				Size = UDim2.new(1, -16, 0, #list * 30),
				Position = UDim2.new(0, 8, 0, 40),
				BackgroundTransparency = 1,
				Parent = Container
			})
			Create("UIListLayout", { Padding = UDim.new(0, 4), Parent = OptionList })

			for _, item in ipairs(list) do
				local OptBtn = Create("TextButton", {
					Size = UDim2.new(1, 0, 0, 26),
					BackgroundColor3 = Theme.SidebarBg,
					Text = tostring(item),
					Font = Enum.Font.GothamMedium,
					TextSize = 12,
					TextColor3 = item == selected and Theme.TextPrimary or Theme.TextSecondary,
					Parent = OptionList
				})
				Create("UICorner", { CornerRadius = UDim.new(0, 6), Parent = OptBtn })

				OptBtn.MouseButton1Click:Connect(function()
					selected = item
					SelectedLbl.Text = tostring(selected) .. "  ▾"
					expanded = false
					TweenService:Create(Container, TweenInfo.new(0.18), { Size = UDim2.new(1, 0, 0, 38) }):Play()
					for _, child in ipairs(OptionList:GetChildren()) do
						if child:IsA("TextButton") then
							child.TextColor3 = (child.Text == tostring(selected)) and Theme.TextPrimary or Theme.TextSecondary
						end
					end
					task.spawn(callback, selected)
				end)
			end

			HeaderBtn.MouseButton1Click:Connect(function()
				expanded = not expanded
				local targetHeight = expanded and (44 + (#list * 30)) or 38
				TweenService:Create(Container, TweenInfo.new(0.18), { Size = UDim2.new(1, 0, 0, targetHeight) }):Play()
			end)
		end

		return Tab
	end

	return Window
end

return SoraUI
