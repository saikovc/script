local SoraLibrary = loadstring(game:HttpGet("https://raw.githubusercontent.com/saikovc/script/refs/heads/main/soralib%20testing.lua"))()

local win = SoraLibrary:CreateWindow({
	Title = "Sora UI",
	SubTitle = "v1.0.8",
	SearchPlaceholder = "Search all tabs...",
	Theme = "TokyoNight",
	ToggleKey = Enum.KeyCode.RightShift,
	ShowOpenButton = true,
})

local noticeIndex = 0
local function sendStackedNotice(title, content, duration)
	noticeIndex += 1
	win:Notify({
		Title = string.format("#%d - %s", noticeIndex, title),
		Content = content,
		Duration = duration or 4,
	})
end

-- Tab 1: Main
local tab1 = win:AddTab({ Name = "Main", Icon = 6031280882 })
tab1:AddSection("Actions & Controls")

local testBtn = tab1:AddButton({
	Name = "Test Action",
	Description = "Triggers a bottom-center stacked notification",
	Callback = function()
		sendStackedNotice("Clicked", "Main tab action fired. Older notices stay stacked above newer ones.", 4)
	end,
})

tab1:AddButton({
	Name = "Programmatic Fire & Rename",
	Description = "Calls :Fire() and :SetText() on Test Action",
	Callback = function()
		testBtn:SetText("Test Action (Triggered)")
		testBtn:Fire()
	end,
})

local walkSlider = tab1:AddSlider({
	Name = "Walk Speed",
	Description = "Adjust movement speed value",
	Min = 16,
	Max = 100,
	Increment = 2,
	Default = 16,
	Suffix = " st/s",
	Flag = "WalkSpeed",
	Callback = function(val)
		local player = game:GetService("Players").LocalPlayer
		local char = player and player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if hum then
			hum.WalkSpeed = val
		end
	end,
})

tab1:AddButton({
	Name = "Read Speed (:Get) & Jump to Extras",
	Description = "Reads current slider value and switches via win:SelectTab()",
	Callback = function()
		local currentSpeed = walkSlider:Get()
		SoraLibrary:Notify("Library Notify", "Current speed is " .. tostring(currentSpeed) .. " st/s. Switching to Extras.", 3)
		win:SelectTab("Extras")
	end,
})

-- Tab 2: Settings
local tab2 = win:AddTab({ Name = "Settings", Icon = 6031280882 })
tab2:AddSection("Preferences & Theme")

local autoSaveToggle = tab2:AddToggle({
	Name = "Auto Save",
	Description = "Automatically saves flag values",
	Default = true,
	Flag = "AutoSave",
	Callback = function(state)
		testBtn:SetVisible(state)
		sendStackedNotice("Auto Save", "Auto Save is now " .. (state and "enabled" or "disabled") .. ".", 3)
	end,
})

tab2:AddThemePicker({
	Name = "Gradient Theme",
	Default = "TokyoNight",
	Flag = "SelectedTheme",
	Callback = function(themeName)
		sendStackedNotice("Theme Updated", "Switched gradient theme to " .. tostring(themeName) .. ".", 3)
	end,
})

tab2:AddButton({
	Name = "Apply Custom Neon Theme",
	Description = "Passes a custom theme table to Library:SetTheme()",
	Callback = function()
		SoraLibrary:SetTheme({
			Name = "CustomNeon",
			Background = Color3.fromRGB(18, 18, 28),
			GradStart = Color3.fromRGB(255, 110, 199),
			GradEnd = Color3.fromRGB(92, 225, 230),
			Surface = Color3.fromRGB(235, 240, 255),
			Stroke = Color3.fromRGB(140, 180, 255),
			Text = Color3.fromRGB(240, 244, 255),
			SubText = Color3.fromRGB(150, 160, 195),
			Muted = Color3.fromRGB(55, 62, 88),
			Accent = Color3.fromRGB(92, 225, 230),
			AccentText = Color3.fromRGB(15, 20, 28),
		})
		sendStackedNotice("Custom Theme", "Applied CustomNeon gradient theme.", 3)
	end,
})

local numericInput = tab2:AddInput({
	Name = "Numeric Port",
	Description = "Numeric = true filters non-number characters",
	Placeholder = "Numbers only...",
	Default = "8080",
	Numeric = true,
	Flag = "NumericPort",
	Callback = function(text, enterPressed)
		if enterPressed then
			sendStackedNotice("Port Set", "Port value (:Get): " .. tostring(numericInput:Get()), 3)
		end
	end,
})

tab2:AddDivider()
local tempNote = tab2:AddLabel("Toggle 'Auto Save' off to hide 'Test Action' on Main, or click below to remove this label.")
tab2:AddButton({
	Name = "Remove Note (:Destroy)",
	Description = "Destroys only the label element above",
	Callback = function()
		if tempNote and tempNote.Instance and tempNote.Instance.Parent then
			tempNote:Destroy()
			sendStackedNotice("Destroyed", "Label element removed via :Destroy().", 3)
		end
	end,
})

-- Tab 3: Extras
local tab3 = win:AddTab({ Name = "Extras", Icon = 6031280882 })
tab3:AddSection("Multi-Select, Search & Window State")

local multiDrop = tab3:AddDropdown({
	Name = "Active Modules",
	Options = { "ESP", "Radar", "Tracers", "Chams" },
	Default = { "Radar" },
	Multi = true,
	Flag = "ActiveModules",
	Callback = function(selectedList)
		sendStackedNotice("Modules", "Selected: " .. (#selectedList > 0 and table.concat(selectedList, ", ") or "None"), 3)
	end,
})

tab3:AddButton({
	Name = "Open & Refresh Dropdown",
	Description = "Uses :Refresh() and :SetOpen(true)",
	Callback = function()
		multiDrop:Refresh({ "ESP", "Radar", "Tracers", "Chams", "Hitbox" }, true)
		multiDrop:SetOpen(true)
	end,
})

tab3:AddButton({
	Name = "Test Search Query ('speed')",
	Description = "Calls win:SetSearchQuery('speed') and clears after 3s",
	Callback = function()
		win:SetSearchQuery("speed")
		task.delay(3, function()
			win:SetSearchQuery("")
		end)
	end,
})

tab3:AddButton({
	Name = "Minimize for 2s",
	Description = "Tests win:SetMinimized(true) then restores",
	Callback = function()
		win:SetMinimized(true)
		task.delay(2, function()
			win:SetMinimized(false)
		end)
	end,
})

tab3:AddKeybind({
	Name = "Quick Notice Key",
	Description = "Press key to trigger a test notification",
	Default = Enum.KeyCode.F,
	Flag = "QuickNoticeKey",
	Callback = function(key)
		sendStackedNotice("Keybind Fired", "Pressed " .. tostring(key.Name), 3)
	end,
})

tab3:AddParagraph({
	Title = "All Methods Covered",
	Content = "Includes :Get(), :Fire(), :SetText(), :Set(), :SetVisible(), :Refresh(), :SetOpen(), :Destroy(), win:SelectTab(), win:SetSearchQuery(), win:SetMinimized(), Library:SetTheme(), Library:Notify(), and AddDestroyButton().",
})

tab3:AddDestroyButton({
	Name = "Destroy UI",
	Description = "Removes the Sora UI window completely",
})
