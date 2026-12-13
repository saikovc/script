local SoraLibrary = loadstring(game:HttpGet("https://raw.githubusercontent.com/saikovc/script/refs/heads/main/soralib%20testing.lua"))()

local win = SoraLibrary:CreateWindow({
	Title = "Sora UI",
	SubTitle = "v1.0.8",
	SearchPlaceholder = "Search all tabs...",
	Theme = "TokyoNight",
})

local tab1 = win:AddTab("Main")
tab1:AddButton("Test Action", function()
	win:Notify({ Title = "Clicked", Content = "Main tab action fired.", Duration = 3 })
end)

local tab2 = win:AddTab("Settings")
tab2:AddToggle("Auto Save", true)
