local SoraLibrary = loadstring(game:HttpGet("https://raw.githubusercontent.com/saikovc/script/refs/heads/main/soralib%20testing.lua"))()

local window = SoraLibrary:CreateWindow({
	Title = "Sora UI",
	SubTitle = "Full Showcase",
	Theme = "Dark", -- Dark, Midnight, Nord, Rose, Emerald, Amber
	ToggleKey = Enum.KeyCode.RightShift,
	PageBlur = true,
	ShowOpenButton = true,
})

-- ==========================================
-- TAB 1: Main
-- ==========================================
local mainTab = window:AddTab("Main")

mainTab:AddSection("Player Controls")
mainTab:AddLabel("Adjust movement and test core interactive elements below.")
mainTab:AddParagraph({
	Title = "Welcome to Sora Library",
	Content = "Supports mouse and touch dragging, built-in themes, scoped page glass, and traffic-light window controls.",
})

local speedSlider = mainTab:AddSlider({
	Name = "Walk Speed",
	Description = "Sets your character's movement speed",
	Min = 16,
	Max = 100,
	Default = 16,
	Increment = 1,
	Suffix = " st/s",
	Flag = "WalkSpeed",
	Callback = function(value)
		local character = game.Players.LocalPlayer.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		if humanoid then
			humanoid.WalkSpeed = value
		end
	end,
})

mainTab:AddToggle({
	Name = "Auto Sprint",
	Description = "Boosts speed when toggled on",
	Default = false,
	Flag = "AutoSprint",
	Callback = function(enabled)
		speedSlider:Set(enabled and 32 or 16)
	end,
})

mainTab:AddDropdown({
	Name = "Target Zone",
	Options = { "Spawn", "Arena", "SafeZone", "Lobby" },
	Default = "Spawn",
	Multi = false,
	Flag = "TargetZone",
	Callback = function(selected)
		window:Notify({
			Title = "Zone Selected",
			Content = "Chosen zone: " .. tostring(selected),
			Duration = 2.5,
		})
	end,
})

mainTab:AddDivider()

mainTab:AddButton({
	Name = "Reset Walk Speed",
	Description = "Restores Walk Speed back to default (16)",
	Callback = function()
		speedSlider:Set(16)
		window:Notify({
			Title = "Reset Complete",
			Content = "Walk Speed reset to 16.",
			Duration = 2.5,
		})
	end,
})

-- ==========================================
-- TAB 2: Features
-- ==========================================
local featuresTab = window:AddTab("Features")

featuresTab:AddSection("Inputs & Keybinds")

featuresTab:AddInput({
	Name = "Custom Tag",
	Description = "Enter a label or note",
	Default = "SoraPlayer",
	Placeholder = "Type here...",
	Numeric = false,
	Flag = "CustomTag",
	Callback = function(text, enterPressed)
		if enterPressed then
			window:Notify({
				Title = "Tag Saved",
				Content = "Saved tag: " .. text,
				Duration = 2.5,
			})
		end
	end,
})

featuresTab:AddInput({
	Name = "Jump Power Input",
	Description = "Numbers only",
	Default = "50",
	Placeholder = "Enter number",
	Numeric = true,
	Flag = "JumpPowerInput",
	Callback = function(numText)
		local num = tonumber(numText)
		local character = game.Players.LocalPlayer.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		if num and humanoid then
			humanoid.UseJumpPower = true
			humanoid.JumpPower = num
		end
	end,
})

featuresTab:AddKeybind({
	Name = "Quick Notify Bind",
	Description = "Press key to trigger a notification (Backspace clears)",
	Default = Enum.KeyCode.F,
	Flag = "QuickNotifyKey",
	Callback = function(key)
		window:Notify({
			Title = "Keybind Triggered",
			Content = "Pressed " .. key.Name,
			Duration = 2.5,
		})
	end,
	ChangedCallback = function(newKey)
		window:Notify({
			Title = "Keybind Updated",
			Content = "New key: " .. (newKey and newKey.Name or "None"),
			Duration = 2.5,
		})
	end,
})

featuresTab:AddDropdown({
	Name = "Active Modules",
	Options = { "Speed", "Jump", "Radar", "Trail" },
	Default = { "Speed" },
	Multi = true,
	Flag = "ActiveModules",
	Callback = function(selectedList)
		print("Selected modules:", table.concat(selectedList, ", "))
	end,
})

featuresTab:AddButton({
	Name = "Jump to Settings Tab",
	Description = "Switches directly to the third tab",
	Callback = function()
		window:SelectTab("Settings")
	end,
})

-- ==========================================
-- TAB 3: Settings
-- ==========================================
local settingsTab = window:AddTab("Settings")

settingsTab:AddSection("Appearance & Cleanup")

settingsTab:AddThemePicker({
	Name = "UI Theme",
	Default = "Dark",
	Flag = "SelectedTheme",
	Callback = function(themeName)
		window:Notify({
			Title = "Theme Changed",
			Content = "Switched to " .. tostring(themeName) .. " theme.",
			Duration = 2.5,
		})
	end,
})

settingsTab:AddButton({
	Name = "Test Notification",
	Description = "Displays a sample notification banner",
	Callback = function()
		window:Notify({
			Title = "Sora Library",
			Content = "All controls and themes are working!",
			Duration = 3.5,
		})
	end,
})

settingsTab:AddDivider()

settingsTab:AddDestroyButton({
	Name = "Destroy UI",
	Description = "Removes Sora Library windows, opener, and notifications",
	Callback = function()
		print("Destroying Sora UI...")
	end,
})
