local Library = {
    windowCount = 0,
    flags = {},
    connections = {}
}

local Services = setmetatable({}, {
    __index = function(_, serviceName)
        return game:GetService(serviceName)
    end,
    __newindex = function(tbl, key)
        tbl[key] = nil
    end
})

local Players = Services.Players
local TweenService = Services.TweenService
local UserInputService = Services.UserInputService
local RunService = Services.RunService
local HttpService = Services.HttpService

local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

local Theme = {
    Background = Color3.fromRGB(22, 24, 30),
    Surface = Color3.fromRGB(30, 33, 42),
    SurfaceHover = Color3.fromRGB(38, 42, 54),
    InputBg = Color3.fromRGB(20, 22, 28),
    Stroke = Color3.fromRGB(52, 57, 72),
    Text = Color3.fromRGB(240, 243, 248),
    SubText = Color3.fromRGB(155, 162, 178),
    Accent = Color3.fromRGB(115, 125, 255),
    AccentHover = Color3.fromRGB(140, 148, 255),
    Success = Color3.fromRGB(46, 213, 115),
    Danger = Color3.fromRGB(255, 82, 82),
    Fonts = {
        Header = Font.fromEnum(Enum.Font.MontserratBold),
        Section = Font.fromEnum(Enum.Font.MontserratBold),
        Body = Font.fromEnum(Enum.Font.Ubuntu),
        BodyBold = Font.new("rbxasset://fonts/families/Ubuntu.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal),
        Mono = Font.fromEnum(Enum.Font.RobotoMono),
        Glyph = Font.fromEnum(Enum.Font.FredokaOne)
    }
}

local function TrackConnection(conn)
    table.insert(Library.connections, conn)
    return conn
end

local function AddCorner(instance, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius or 6)
    corner.Parent = instance
    return corner
end

local function AddStroke(instance, color, transparency, thickness)
    local stroke = Instance.new("UIStroke")
    stroke.Color = color or Theme.Stroke
    stroke.Transparency = transparency or 0.35
    stroke.Thickness = thickness or 1
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = instance
    return stroke
end

local function Tween(instance, time, props, style, direction)
    local tween = TweenService:Create(
        instance,
        TweenInfo.new(
            time or 0.2,
            style or Enum.EasingStyle.Quart,
            direction or Enum.EasingDirection.Out
        ),
        props
    )
    tween:Play()
    return tween
end

function Drag(targetFrame, handleFrame)
    local dragging = false
    local dragInput
    local dragStart
    local startPos

    local function update(input)
        local delta = input.Position - dragStart
        targetFrame.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end

    TrackConnection(handleFrame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = targetFrame.Position

            local endedConn
            endedConn = input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                    if endedConn then
                        endedConn:Disconnect()
                    end
                end
            end)
        end
    end))

    TrackConnection(handleFrame.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end))

    TrackConnection(UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            update(input)
        end
    end))
end

function ClickEffect(container)
    task.spawn(function()
        if not container or not container.Parent then
            return
        end
        container.ClipsDescendants = true

        local ripple = Instance.new("ImageLabel")
        ripple.Name = "Ripple"
        ripple.Parent = container
        ripple.BackgroundTransparency = 1
        ripple.ZIndex = 10
        ripple.Image = "rbxassetid://2708891598"
        ripple.ImageTransparency = 0.75
        ripple.ScaleType = Enum.ScaleType.Fit
        ripple.ImageColor3 = Theme.Accent

        local relX = (Mouse.X - container.AbsolutePosition.X) / math.max(container.AbsoluteSize.X, 1)
        local relY = (Mouse.Y - container.AbsolutePosition.Y) / math.max(container.AbsoluteSize.Y, 1)
        ripple.Position = UDim2.new(relX, 0, relY, 0)
        ripple.Size = UDim2.new(0, 0, 0, 0)
        ripple.AnchorPoint = Vector2.new(0.5, 0.5)

        local maxDim = math.max(container.AbsoluteSize.X, container.AbsoluteSize.Y) * 2.4
        Tween(ripple, 0.45, {
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.new(0, maxDim, 0, maxDim),
            ImageTransparency = 1
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

        task.wait(0.46)
        if ripple and ripple.Parent then
            ripple:Destroy()
        end
    end)
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = HttpService:GenerateGUID(false)
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = RunService:IsStudio()
    and LocalPlayer:WaitForChild("PlayerGui")
    or Services.CoreGui

function Library:Destroy()
    for _, conn in ipairs(self.connections) do
        if conn and conn.Connected then
            conn:Disconnect()
        end
    end
    table.clear(self.connections)
    if ScreenGui and ScreenGui.Parent then
        ScreenGui:Destroy()
    end
end

TrackConnection(UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if input.KeyCode == Enum.KeyCode.LeftShift and not gameProcessed and ScreenGui.Parent then
        ScreenGui.Enabled = not ScreenGui.Enabled
    end
end))

function Library:Window(titleText)
    local isOpen = false
    local isAnimating = false
    local windowWidth = 232
    local itemWidth = 218

    Library.windowCount = Library.windowCount + 1

    local Top = Instance.new("Frame")
    AddCorner(Top, 8)
    AddStroke(Top, Theme.Stroke, 0.3, 1)

    local AccentBar = Instance.new("Frame")
    local AccentGradient = Instance.new("UIGradient")
    local Header = Instance.new("TextLabel")

    local ControlsHolder = Instance.new("Frame")
    local ControlsLayout = Instance.new("UIListLayout")

    local MinimizeBtn = Instance.new("TextButton")
    AddCorner(MinimizeBtn, 6)
    local MinimizeIcon = Instance.new("ImageLabel")

    local DestroyBtn = Instance.new("TextButton")
    AddCorner(DestroyBtn, 6)
    local DestroyLabel = Instance.new("TextLabel")

    local Bottom = Instance.new("Frame")
    AddCorner(Bottom, 8)
    AddStroke(Bottom, Theme.Stroke, 0.45, 1)
    local BottomLayout = Instance.new("UIListLayout")
    local TopSpacer = Instance.new("Frame")

    Top.Name = "Top"
    Top.Parent = ScreenGui
    Top.BackgroundColor3 = Theme.Surface
    Top.BorderSizePixel = 0
    Top.Position = UDim2.new(0, 24 + (Library.windowCount - 1) * 18, 0, 24 + (Library.windowCount - 1) * 44)
    Top.Size = UDim2.new(0, windowWidth, 0, 38)
    Top.ZIndex = 2
    Drag(Top, Top)

    Header.Name = "Header"
    Header.Parent = Top
    Header.BackgroundTransparency = 1
    Header.Position = UDim2.new(0, 12, 0, 0)
    Header.Size = UDim2.new(1, -76, 1, -2)
    Header.FontFace = Theme.Fonts.Header
    Header.RichText = true
    Header.Text = string.upper(tostring(titleText or "WINDOW"))
    Header.TextColor3 = Theme.Text
    Header.TextSize = 13
    Header.TextXAlignment = Enum.TextXAlignment.Left
    Header.TextTruncate = Enum.TextTruncate.AtEnd

    -- Controls container holding Minimize + Destroy side-by-side
    ControlsHolder.Name = "Controls"
    ControlsHolder.Parent = Top
    ControlsHolder.AnchorPoint = Vector2.new(1, 0.5)
    ControlsHolder.BackgroundTransparency = 1
    ControlsHolder.Position = UDim2.new(1, -8, 0.5, -1)
    ControlsHolder.Size = UDim2.new(0, 56, 0, 24)

    ControlsLayout.Parent = ControlsHolder
    ControlsLayout.FillDirection = Enum.FillDirection.Horizontal
    ControlsLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
    ControlsLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    ControlsLayout.SortOrder = Enum.SortOrder.LayoutOrder
    ControlsLayout.Padding = UDim.new(0, 4)

    -- Minimize button
    MinimizeBtn.Name = "WindowToggle"
    MinimizeBtn.Parent = ControlsHolder
    MinimizeBtn.LayoutOrder = 1
    MinimizeBtn.BackgroundColor3 = Theme.Background
    MinimizeBtn.BackgroundTransparency = 0.35
    MinimizeBtn.BorderSizePixel = 0
    MinimizeBtn.Size = UDim2.new(0, 24, 0, 24)
    MinimizeBtn.AutoButtonColor = false
    MinimizeBtn.Text = ""

    MinimizeIcon.Name = "WindowToggleImg"
    MinimizeIcon.Parent = MinimizeBtn
    MinimizeIcon.AnchorPoint = Vector2.new(0.5, 0.5)
    MinimizeIcon.BackgroundTransparency = 1
    MinimizeIcon.Position = UDim2.new(0.5, 0, 0.5, 0)
    MinimizeIcon.Size = UDim2.new(0, 16, 0, 16)
    MinimizeIcon.Image = "rbxassetid://3926305904"
    MinimizeIcon.ImageRectOffset = Vector2.new(524, 764)
    MinimizeIcon.ImageRectSize = Vector2.new(36, 36)
    MinimizeIcon.ImageColor3 = Theme.SubText
    MinimizeIcon.Rotation = 180

    TrackConnection(MinimizeBtn.MouseEnter:Connect(function()
        Tween(MinimizeBtn, 0.15, { BackgroundColor3 = Theme.SurfaceHover, BackgroundTransparency = 0 })
        Tween(MinimizeIcon, 0.15, { ImageColor3 = Theme.Text })
    end))
    TrackConnection(MinimizeBtn.MouseLeave:Connect(function()
        Tween(MinimizeBtn, 0.15, { BackgroundColor3 = Theme.Background, BackgroundTransparency = 0.35 })
        Tween(MinimizeIcon, 0.15, { ImageColor3 = Theme.SubText })
    end))

    -- Destroy UI button right beside Minimize
    DestroyBtn.Name = "DestroyUIButton"
    DestroyBtn.Parent = ControlsHolder
    DestroyBtn.LayoutOrder = 2
    DestroyBtn.BackgroundColor3 = Theme.Background
    DestroyBtn.BackgroundTransparency = 0.35
    DestroyBtn.BorderSizePixel = 0
    DestroyBtn.Size = UDim2.new(0, 24, 0, 24)
    DestroyBtn.AutoButtonColor = false
    DestroyBtn.Text = ""

    DestroyLabel.Name = "CloseGlyph"
    DestroyLabel.Parent = DestroyBtn
    DestroyLabel.Size = UDim2.new(1, 0, 1, 0)
    DestroyLabel.BackgroundTransparency = 1
    DestroyLabel.FontFace = Theme.Fonts.Glyph
    DestroyLabel.Text = "×"
    DestroyLabel.TextSize = 16
    DestroyLabel.TextColor3 = Theme.SubText

    TrackConnection(DestroyBtn.MouseEnter:Connect(function()
        Tween(DestroyBtn, 0.15, { BackgroundColor3 = Theme.Danger, BackgroundTransparency = 0.15 })
        Tween(DestroyLabel, 0.15, { TextColor3 = Color3.fromRGB(255, 255, 255) })
    end))
    TrackConnection(DestroyBtn.MouseLeave:Connect(function()
        Tween(DestroyBtn, 0.15, { BackgroundColor3 = Theme.Background, BackgroundTransparency = 0.35 })
        Tween(DestroyLabel, 0.15, { TextColor3 = Theme.SubText })
    end))
    TrackConnection(DestroyBtn.MouseButton1Click:Connect(function()
        Library:Destroy()
    end))

    -- Subtle animated accent bar under header
    AccentBar.Name = "WindowLine"
    AccentBar.Parent = Top
    AccentBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    AccentBar.BorderSizePixel = 0
    AccentBar.Position = UDim2.new(0, 6, 1, -2)
    AccentBar.Size = UDim2.new(1, -12, 0, 2)

    AddCorner(AccentBar, 2)

    AccentGradient.Name = "WindowLineGradient"
    AccentGradient.Parent = AccentBar

    local hueClock = 0
    TrackConnection(RunService.RenderStepped:Connect(function(dt)
        if not ScreenGui.Parent then
            return
        end
        hueClock = (hueClock + dt * 0.22) % 1
        local c1 = Color3.fromHSV(hueClock, 0.75, 1)
        local c2 = Color3.fromHSV((hueClock + 0.18) % 1, 0.75, 1)
        AccentGradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, c1),
            ColorSequenceKeypoint.new(1, c2)
        })
    end))

    -- Collapsible body
    Bottom.Name = "Bottom"
    Bottom.Parent = Top
    Bottom.BackgroundColor3 = Theme.Background
    Bottom.BorderSizePixel = 0
    Bottom.ClipsDescendants = true
    Bottom.Position = UDim2.new(0, 0, 1, 4)
    Bottom.Size = UDim2.new(0, windowWidth, 0, 0)
    Bottom.Visible = false

    BottomLayout.Name = "BottomLayout"
    BottomLayout.Parent = Bottom
    BottomLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    BottomLayout.SortOrder = Enum.SortOrder.LayoutOrder
    BottomLayout.Padding = UDim.new(0, 6)

    TopSpacer.Name = "PaddingThing"
    TopSpacer.Parent = Bottom
    TopSpacer.LayoutOrder = -1
    TopSpacer.BackgroundTransparency = 1
    TopSpacer.Size = UDim2.new(0, itemWidth, 0, 2)

    local function getExpandedHeight()
        return BottomLayout.AbsoluteContentSize.Y + 8
    end

    local function toggleWindow()
        if isAnimating then
            return
        end
        isAnimating = true
        isOpen = not isOpen

        if isOpen then
            Bottom.Visible = true
            Tween(Bottom, 0.25, { Size = UDim2.new(0, windowWidth, 0, getExpandedHeight()) })
            Tween(MinimizeIcon, 0.25, { Rotation = 0 })
        else
            Tween(Bottom, 0.22, { Size = UDim2.new(0, windowWidth, 0, 0) })
            Tween(MinimizeIcon, 0.22, { Rotation = 180 })
            task.delay(0.23, function()
                if not isOpen and Bottom then
                    Bottom.Visible = false
                end
            end)
        end

        task.delay(0.26, function()
            isAnimating = false
        end)
    end

    TrackConnection(BottomLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        if isOpen and not isAnimating then
            Bottom.Size = UDim2.new(0, windowWidth, 0, getExpandedHeight())
        end
    end))

    TrackConnection(MinimizeBtn.MouseButton1Click:Connect(toggleWindow))

    local Elements = {}

    function Elements:Label(text)
        local lbl = Instance.new("TextButton")
        lbl.Name = "Label"
        lbl.Parent = Bottom
        lbl.BackgroundColor3 = Theme.Surface
        lbl.BackgroundTransparency = 0.25
        lbl.BorderSizePixel = 0
        lbl.Size = UDim2.new(0, itemWidth, 0, 28)
        lbl.AutoButtonColor = false
        lbl.FontFace = Theme.Fonts.Section
        lbl.RichText = true
        lbl.Text = "—  " .. string.upper(tostring(text or "")) .. "  —"
        lbl.TextColor3 = Theme.AccentHover
        lbl.TextSize = 11

        AddCorner(lbl, 6)
        AddStroke(lbl, Theme.Stroke, 0.65, 1)
        return lbl
    end

    function Elements:Button(text, callback)
        callback = callback or function() end

        local holder = Instance.new("Frame")
        holder.Name = "ButtonObj"
        holder.Parent = Bottom
        holder.BackgroundColor3 = Theme.Surface
        holder.BorderSizePixel = 0
        holder.Size = UDim2.new(0, itemWidth, 0, 36)

        AddCorner(holder, 6)
        local stroke = AddStroke(holder, Theme.Stroke, 0.5, 1)

        local btn = Instance.new("TextButton")
        btn.Name = "Button"
        btn.Parent = holder
        btn.BackgroundTransparency = 1
        btn.Size = UDim2.new(1, 0, 1, 0)
        btn.FontFace = Theme.Fonts.BodyBold
        btn.Text = "   " .. tostring(text or "Button")
        btn.TextColor3 = Theme.Text
        btn.TextSize = 13
        btn.TextXAlignment = Enum.TextXAlignment.Left

        TrackConnection(btn.MouseEnter:Connect(function()
            Tween(holder, 0.18, { BackgroundColor3 = Theme.SurfaceHover })
            Tween(stroke, 0.18, { Color = Theme.Accent, Transparency = 0.25 })
        end))
        TrackConnection(btn.MouseLeave:Connect(function()
            Tween(holder, 0.18, { BackgroundColor3 = Theme.Surface })
            Tween(stroke, 0.18, { Color = Theme.Stroke, Transparency = 0.5 })
        end))
        TrackConnection(btn.MouseButton1Click:Connect(function()
            ClickEffect(holder)
            callback()
        end))
    end

    function Elements:Toggle(text, flagName, defaultState, callback, flagTable)
        flagTable = flagTable or Library.flags
        flagName = flagName or HttpService:GenerateGUID(false)
        defaultState = defaultState == true
        callback = callback or function() end
        flagTable[flagName] = defaultState

        local holder = Instance.new("Frame")
        holder.Name = "ToggleObj"
        holder.Parent = Bottom
        holder.BackgroundColor3 = Theme.Surface
        holder.BorderSizePixel = 0
        holder.Size = UDim2.new(0, itemWidth, 0, 36)

        AddCorner(holder, 6)
        local stroke = AddStroke(holder, Theme.Stroke, 0.5, 1)

        local btn = Instance.new("TextButton")
        btn.Name = "ToggleText"
        btn.Parent = holder
        btn.BackgroundTransparency = 1
        btn.Size = UDim2.new(1, 0, 1, 0)
        btn.FontFace = Theme.Fonts.Body
        btn.Text = "   " .. tostring(text or "Toggle")
        btn.TextColor3 = Theme.Text
        btn.TextSize = 13
        btn.TextXAlignment = Enum.TextXAlignment.Left

        local pill = Instance.new("Frame")
        pill.Name = "ToggleStatus"
        pill.Parent = holder
        pill.AnchorPoint = Vector2.new(1, 0.5)
        pill.Position = UDim2.new(1, -10, 0.5, 0)
        pill.Size = UDim2.new(0, 36, 0, 20)
        pill.BackgroundColor3 = defaultState and Theme.Success or Theme.InputBg
        pill.BorderSizePixel = 0

        AddCorner(pill, 10)
        AddStroke(pill, Theme.Stroke, 0.4, 1)

        local knob = Instance.new("Frame")
        knob.Name = "Knob"
        knob.Parent = pill
        knob.AnchorPoint = Vector2.new(0, 0.5)
        knob.Position = defaultState and UDim2.new(1, -18, 0.5, 0) or UDim2.new(0, 2, 0.5, 0)
        knob.Size = UDim2.new(0, 16, 0, 16)
        knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        knob.BorderSizePixel = 0

        AddCorner(knob, 8)

        if defaultState then
            btn.FontFace = Theme.Fonts.BodyBold
            callback(true)
        end

        local function setState(state)
            flagTable[flagName] = state
            btn.FontFace = state and Theme.Fonts.BodyBold or Theme.Fonts.Body
            Tween(pill, 0.2, { BackgroundColor3 = state and Theme.Success or Theme.InputBg })
            Tween(knob, 0.2, {
                Position = state and UDim2.new(1, -18, 0.5, 0) or UDim2.new(0, 2, 0.5, 0)
            })
            callback(state)
        end

        TrackConnection(btn.MouseEnter:Connect(function()
            Tween(holder, 0.18, { BackgroundColor3 = Theme.SurfaceHover })
            Tween(stroke, 0.18, { Color = Theme.Accent, Transparency = 0.25 })
        end))
        TrackConnection(btn.MouseLeave:Connect(function()
            Tween(holder, 0.18, { BackgroundColor3 = Theme.Surface })
            Tween(stroke, 0.18, { Color = Theme.Stroke, Transparency = 0.5 })
        end))
        TrackConnection(btn.MouseButton1Click:Connect(function()
            ClickEffect(holder)
            setState(not flagTable[flagName])
        end))
    end

    function Elements:Slider(text, flagName, minVal, maxVal, callback, defaultVal, flagTable)
        minVal = minVal or 0
        maxVal = maxVal or 100
        flagName = flagName or HttpService:GenerateGUID(false)
        callback = callback or function() end
        flagTable = flagTable or Library.flags

        local initial = math.clamp(defaultVal or minVal, minVal, maxVal)
        local ratio = (maxVal > minVal) and ((initial - minVal) / (maxVal - minVal)) or 0
        local sliding = false
        flagTable[flagName] = initial

        local holder = Instance.new("Frame")
        holder.Name = "SliderObj"
        holder.Parent = Bottom
        holder.BackgroundColor3 = Theme.Surface
        holder.BorderSizePixel = 0
        holder.Size = UDim2.new(0, itemWidth, 0, 42)

        AddCorner(holder, 6)
        local stroke = AddStroke(holder, Theme.Stroke, 0.5, 1)

        local title = Instance.new("TextLabel")
        title.Name = "SliderText"
        title.Parent = holder
        title.BackgroundTransparency = 1
        title.Position = UDim2.new(0, 10, 0, 5)
        title.Size = UDim2.new(0.65, 0, 0, 16)
        title.FontFace = Theme.Fonts.Body
        title.Text = tostring(text or "Slider")
        title.TextColor3 = Theme.Text
        title.TextSize = 13
        title.TextXAlignment = Enum.TextXAlignment.Left

        local valueLabel = Instance.new("TextLabel")
        valueLabel.Name = "SliderValue"
        valueLabel.Parent = holder
        valueLabel.BackgroundTransparency = 1
        valueLabel.Position = UDim2.new(0.65, 0, 0, 5)
        valueLabel.Size = UDim2.new(0.35, -10, 0, 16)
        valueLabel.FontFace = Theme.Fonts.Mono
        valueLabel.Text = tostring(initial)
        valueLabel.TextColor3 = Theme.AccentHover
        valueLabel.TextSize = 12
        valueLabel.TextXAlignment = Enum.TextXAlignment.Right

        local trackBg = Instance.new("Frame")
        trackBg.Name = "SliderBack"
        trackBg.Parent = holder
        trackBg.BackgroundColor3 = Theme.InputBg
        trackBg.BorderSizePixel = 0
        trackBg.Position = UDim2.new(0, 10, 0, 27)
        trackBg.Size = UDim2.new(1, -20, 0, 7)

        AddCorner(trackBg, 4)

        local fill = Instance.new("Frame")
        fill.Name = "SliderPart"
        fill.Parent = trackBg
        fill.BackgroundColor3 = Theme.Accent
        fill.BorderSizePixel = 0
        fill.Size = UDim2.new(ratio, 0, 1, 0)

        AddCorner(fill, 4)

        local function applyFromInput(input)
            local rel = math.clamp((input.Position.X - trackBg.AbsolutePosition.X) / math.max(trackBg.AbsoluteSize.X, 1), 0, 1)
            local val = math.floor(minVal + rel * (maxVal - minVal) + 0.5)
            local exactRatio = (maxVal > minVal) and ((val - minVal) / (maxVal - minVal)) or 0

            Tween(fill, 0.06, { Size = UDim2.new(exactRatio, 0, 1, 0) }, Enum.EasingStyle.Linear)
            valueLabel.Text = tostring(val)
            flagTable[flagName] = val
            callback(val)
        end

        if defaultVal and defaultVal ~= minVal then
            callback(initial)
        end

        TrackConnection(holder.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                sliding = true
                Tween(fill, 0.12, { BackgroundColor3 = Theme.AccentHover })
                Tween(stroke, 0.15, { Color = Theme.Accent, Transparency = 0.2 })
                applyFromInput(input)
            end
        end))

        TrackConnection(holder.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                sliding = false
                Tween(fill, 0.12, { BackgroundColor3 = Theme.Accent })
                Tween(stroke, 0.15, { Color = Theme.Stroke, Transparency = 0.5 })
            end
        end))

        TrackConnection(UserInputService.InputChanged:Connect(function(input)
            if sliding and input.UserInputType == Enum.UserInputType.MouseMovement then
                applyFromInput(input)
            end
        end))
    end

    function Elements:Dropdown(text, options, callback)
        callback = callback or function() end
        options = options or {}

        local isOpen = false
        local headerHeight = 36
        local optionHeight = 28
        local optionGap = 4

        local holder = Instance.new("Frame")
        holder.Name = "DropdownObj"
        holder.Parent = Bottom
        holder.BackgroundColor3 = Theme.Surface
        holder.BorderSizePixel = 0
        holder.ClipsDescendants = true
        holder.Size = UDim2.new(0, itemWidth, 0, headerHeight)

        AddCorner(holder, 6)
        AddStroke(holder, Theme.Stroke, 0.5, 1)

        local headerBtn = Instance.new("TextButton")
        headerBtn.Name = "DropdownButton"
        headerBtn.Parent = holder
        headerBtn.BackgroundTransparency = 1
        headerBtn.Position = UDim2.new(0, 0, 0, 0)
        headerBtn.Size = UDim2.new(1, 0, 0, headerHeight)
        headerBtn.FontFace = Theme.Fonts.Body
        headerBtn.RichText = true
        headerBtn.Text = "   " .. tostring(text or "Dropdown")
        headerBtn.TextColor3 = Theme.Text
        headerBtn.TextSize = 13
        headerBtn.TextXAlignment = Enum.TextXAlignment.Left

        local arrow = Instance.new("TextLabel")
        arrow.Parent = headerBtn
        arrow.AnchorPoint = Vector2.new(1, 0.5)
        arrow.Position = UDim2.new(1, -12, 0.5, 0)
        arrow.Size = UDim2.new(0, 16, 0, 16)
        arrow.BackgroundTransparency = 1
        arrow.FontFace = Theme.Fonts.Glyph
        arrow.Text = "▾"
        arrow.TextColor3 = Theme.SubText
        arrow.TextSize = 14

        local listFrame = Instance.new("Frame")
        listFrame.Name = "DropdownList"
        listFrame.Parent = holder
        listFrame.BackgroundTransparency = 1
        listFrame.Position = UDim2.new(0, 6, 0, headerHeight + 2)
        listFrame.Size = UDim2.new(1, -12, 0, 0)

        local listLayout = Instance.new("UIListLayout")
        listLayout.Parent = listFrame
        listLayout.SortOrder = Enum.SortOrder.LayoutOrder
        listLayout.Padding = UDim.new(0, optionGap)

        local function refreshDropdown()
            local expandedListHeight = (#options > 0)
                and (#options * optionHeight + (#options - 1) * optionGap + 6)
                or 0
            local targetHolderHeight = isOpen and (headerHeight + 4 + expandedListHeight) or headerHeight

            Tween(listFrame, 0.22, { Size = UDim2.new(1, -12, 0, isOpen and expandedListHeight or 0) })
            Tween(holder, 0.22, { Size = UDim2.new(0, itemWidth, 0, targetHolderHeight) })
            Tween(arrow, 0.22, { Rotation = isOpen and 180 or 0, TextColor3 = isOpen and Theme.AccentHover or Theme.SubText })
        end

        TrackConnection(headerBtn.MouseEnter:Connect(function()
            Tween(holder, 0.18, { BackgroundColor3 = Theme.SurfaceHover })
        end))
        TrackConnection(headerBtn.MouseLeave:Connect(function()
            Tween(holder, 0.18, { BackgroundColor3 = Theme.Surface })
        end))
        TrackConnection(headerBtn.MouseButton1Click:Connect(function()
            isOpen = not isOpen
            refreshDropdown()
        end))

        for _, option in ipairs(options) do
            local optBtn = Instance.new("TextButton")
            optBtn.Name = "OptionButton"
            optBtn.Parent = listFrame
            optBtn.BackgroundColor3 = Theme.InputBg
            optBtn.BorderSizePixel = 0
            optBtn.Size = UDim2.new(1, 0, 0, optionHeight)
            optBtn.FontFace = Theme.Fonts.Body
            optBtn.Text = "  " .. tostring(option)
            optBtn.TextColor3 = Theme.SubText
            optBtn.TextSize = 12
            optBtn.TextXAlignment = Enum.TextXAlignment.Left

            AddCorner(optBtn, 5)

            TrackConnection(optBtn.MouseEnter:Connect(function()
                Tween(optBtn, 0.15, { BackgroundColor3 = Theme.Accent, TextColor3 = Color3.fromRGB(255, 255, 255) })
            end))
            TrackConnection(optBtn.MouseLeave:Connect(function()
                Tween(optBtn, 0.15, { BackgroundColor3 = Theme.InputBg, TextColor3 = Theme.SubText })
            end))
            TrackConnection(optBtn.MouseButton1Click:Connect(function()
                headerBtn.Text = string.format(
                    "   %s: <font color='#8C94FF'><b>%s</b></font>",
                    tostring(text or "Dropdown"),
                    tostring(option)
                )
                isOpen = false
                refreshDropdown()
                callback(option)
            end))
        end
    end

    function Elements:Textbox(text, placeholder, callback)
        callback = callback or function() end

        local holder = Instance.new("Frame")
        holder.Name = "TextboxObj"
        holder.Parent = Bottom
        holder.BackgroundColor3 = Theme.Surface
        holder.BorderSizePixel = 0
        holder.Size = UDim2.new(0, itemWidth, 0, 36)

        AddCorner(holder, 6)
        local stroke = AddStroke(holder, Theme.Stroke, 0.5, 1)

        local label = Instance.new("TextLabel")
        label.Name = "TextboxLabel"
        label.Parent = holder
        label.BackgroundTransparency = 1
        label.Position = UDim2.new(0, 10, 0, 0)
        label.Size = UDim2.new(0.48, -10, 1, 0)
        label.FontFace = Theme.Fonts.Body
        label.Text = tostring(text or "Input")
        label.TextColor3 = Theme.Text
        label.TextSize = 13
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.TextTruncate = Enum.TextTruncate.AtEnd

        local inputBox = Instance.new("TextBox")
        inputBox.Name = "TextboxInput"
        inputBox.Parent = holder
        inputBox.AnchorPoint = Vector2.new(1, 0.5)
        inputBox.Position = UDim2.new(1, -8, 0.5, 0)
        inputBox.Size = UDim2.new(0.5, 0, 0, 24)
        inputBox.BackgroundColor3 = Theme.InputBg
        inputBox.BorderSizePixel = 0
        inputBox.FontFace = Theme.Fonts.Mono
        inputBox.PlaceholderText = tostring(placeholder or "Type...")
        inputBox.PlaceholderColor3 = Theme.SubText
        inputBox.Text = ""
        inputBox.TextColor3 = Theme.Text
        inputBox.TextSize = 12
        inputBox.ClearTextOnFocus = false

        AddCorner(inputBox, 5)
        local boxStroke = AddStroke(inputBox, Theme.Stroke, 0.5, 1)

        TrackConnection(inputBox.Focused:Connect(function()
            Tween(boxStroke, 0.15, { Color = Theme.Accent, Transparency = 0.15 })
            Tween(stroke, 0.15, { Color = Theme.Accent, Transparency = 0.3 })
        end))

        TrackConnection(inputBox.FocusLost:Connect(function(enterPressed)
            Tween(boxStroke, 0.15, { Color = Theme.Stroke, Transparency = 0.5 })
            Tween(stroke, 0.15, { Color = Theme.Stroke, Transparency = 0.5 })
            if enterPressed then
                callback(inputBox.Text)
            end
        end))
    end

    return Elements
end

return Library
