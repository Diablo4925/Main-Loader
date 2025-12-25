local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local StarterGui = game:GetService("StarterGui")
local RunService = game:GetService("RunService")
local Config = {
    Colors = {
        Background = Color3.fromRGB(5, 8, 7),
        Accent = Color3.fromRGB(255, 20, 50),
        Secondary = Color3.fromRGB(0, 255, 130),
        Gold = Color3.fromRGB(255, 215, 0),
        TextPrimary = Color3.fromRGB(255, 255, 240)
    },
    Easing = {
        Main = Enum.EasingStyle.Exponential,
        Bounce = Enum.EasingStyle.Back,
        Elastic = Enum.EasingStyle.Elastic,
        Smooth = Enum.EasingStyle.Quart
    }
}
if CoreGui:FindFirstChild("SupremeChristmasLoader") then
    CoreGui.SupremeChristmasLoader:Destroy()
end
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SupremeChristmasLoader"
ScreenGui.Parent = CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 360, 0, 240)
MainFrame.Position = UDim2.new(0.5, -180, 0.5, -120)
MainFrame.BackgroundColor3 = Config.Colors.Background
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 40)
UICorner.Parent = MainFrame
local UIStroke = Instance.new("UIStroke")
UIStroke.Thickness = 4
UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke.Color = Config.Colors.Accent
UIStroke.Parent = MainFrame
task.spawn(function()
    local hue = 0
    while MainFrame.Parent do
        hue = hue + 0.002
        if hue > 1 then hue = 0 end
        UIStroke.Color = Color3.fromHSV(hue, 0.9, 1)
        task.wait()
    end
end)
local dragging, dragInput, dragStart, startPos
local function update(input)
    local delta = input.Position - dragStart
    MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end
MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)
MainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)
local function spawnSnowflake()
    local snowflake = Instance.new("TextLabel")
    snowflake.BackgroundTransparency = 1
    snowflake.Position = UDim2.new(math.random(), 0, 0, -30)
    snowflake.Size = UDim2.new(0, 26, 0, 26)
    snowflake.Font = Enum.Font.GothamBold
    snowflake.Text = "❄️"
    snowflake.TextSize = math.random(14, 26)
    snowflake.TextColor3 = Color3.fromRGB(240, 250, 255)
    snowflake.TextTransparency = 0.3
    snowflake.ZIndex = 1
    snowflake.Parent = MainFrame
    
    local anim = TweenService:Create(snowflake, TweenInfo.new(math.random(4, 8), Enum.EasingStyle.Sine), {
        Position = UDim2.new(snowflake.Position.X.Scale, math.random(-100, 100), 1.1, 0),
        Rotation = math.random(1080)
    })
    anim:Play()
    anim.Completed:Connect(function() snowflake:Destroy() end)
end
task.spawn(function()
    while MainFrame.Parent do
        spawnSnowflake()
        task.wait(0.35)
    end
end)
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 100)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBlack
Title.Text = "CHRISTMAS"
Title.TextColor3 = Config.Colors.TextPrimary
Title.TextSize = 36
Title.ZIndex = 6
Title.Parent = MainFrame
local TitleGrad = Instance.new("UIGradient")
TitleGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.5, Config.Colors.Gold),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))
})
TitleGrad.Parent = Title
task.spawn(function()
    while MainFrame.Parent do
        TweenService:Create(TitleGrad, TweenInfo.new(3, Enum.EasingStyle.Linear), {Offset = Vector2.new(1, 0)}):Play()
        task.wait(3)
        TitleGrad.Offset = Vector2.new(-1, 0)
    end
end)
local Subtitle = Instance.new("TextLabel")
Subtitle.Size = UDim2.new(1, 0, 0, 20)
Subtitle.Position = UDim2.new(0, 0, 0, 70)
Subtitle.BackgroundTransparency = 1
Subtitle.Font = Enum.Font.GothamMedium
Subtitle.Text = "SUPREME DESIGNER • 2025"
Subtitle.TextColor3 = Color3.fromRGB(150, 180, 160)
Subtitle.TextSize = 11
Subtitle.ZIndex = 6
Subtitle.Parent = MainFrame
local CloseWrapper = Instance.new("Frame")
CloseWrapper.Name = "CloseWrapper"
CloseWrapper.AnchorPoint = Vector2.new(0.5, 0.5)
CloseWrapper.Size = UDim2.new(0, 48, 0, 48)
CloseWrapper.Position = UDim2.new(1, -45, 0, 45)
CloseWrapper.BackgroundColor3 = Color3.fromRGB(20, 25, 22)
CloseWrapper.ZIndex = 10
CloseWrapper.Parent = MainFrame
local cwCorner = Instance.new("UICorner")
cwCorner.CornerRadius = UDim.new(1, 0)
cwCorner.Parent = CloseWrapper
local cwStroke = Instance.new("UIStroke")
cwStroke.Color = Config.Colors.Accent
cwStroke.Thickness = 2
cwStroke.Transparency = 0.4
cwStroke.Parent = CloseWrapper
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(1, 0, 1, 0)
CloseBtn.BackgroundTransparency = 1
CloseBtn.Text = "✕"
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 26
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.ZIndex = 11
CloseBtn.Parent = CloseWrapper
task.spawn(function()
    while MainFrame.Parent do
        TweenService:Create(cwStroke, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Thickness = 5, Transparency = 0}):Play()
        task.wait(1.2)
        TweenService:Create(cwStroke, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Thickness = 2, Transparency = 0.5}):Play()
        task.wait(1.2)
    end
end)
CloseBtn.MouseEnter:Connect(function()
    TweenService:Create(CloseWrapper, TweenInfo.new(0.7, Config.Easing.Elastic, Enum.EasingDirection.Out), {
        BackgroundColor3 = Config.Colors.Accent,
        Rotation = 360,
        Size = UDim2.new(0, 56, 0, 56)
    }):Play()
end)
CloseBtn.MouseLeave:Connect(function()
    TweenService:Create(CloseWrapper, TweenInfo.new(0.7, Config.Easing.Bounce, Enum.EasingDirection.Out), {
        BackgroundColor3 = Color3.fromRGB(20, 25, 22),
        Rotation = 0,
        Size = UDim2.new(0, 48, 0, 48)
    }):Play()
end)
local Content = Instance.new("Frame")
Content.Position = UDim2.new(0.5, -165, 0, 125)
Content.Size = UDim2.new(0, 330, 0, 100)
Content.BackgroundTransparency = 1
Content.Parent = MainFrame
local function createEliteButton(icon, versionText, color, pos)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 155, 1, 0)
    btn.Position = pos
    btn.BackgroundColor3 = Color3.fromRGB(12, 18, 15)
    btn.BorderSizePixel = 0
    btn.Text = ""
    btn.AutoButtonColor = false
    btn.ZIndex = 7
    btn.Parent = Content
    
    local bCorner = Instance.new("UICorner")
    bCorner.CornerRadius = UDim.new(0, 32)
    bCorner.Parent = btn
    
    local bStroke = Instance.new("UIStroke")
    bStroke.Thickness = 3
    bStroke.Color = color
    bStroke.Transparency = 0.6
    bStroke.Parent = btn
    local EmojiLbl = Instance.new("TextLabel")
    EmojiLbl.Size = UDim2.new(1, 0, 0.75, 0)
    EmojiLbl.BackgroundTransparency = 1
    EmojiLbl.Font = Enum.Font.GothamBlack
    EmojiLbl.Text = icon
    EmojiLbl.TextSize = 60
    EmojiLbl.ZIndex = 8
    EmojiLbl.Parent = btn
    local VersionLbl = Instance.new("TextLabel")
    VersionLbl.Size = UDim2.new(1, 0, 0.25, 0)
    VersionLbl.Position = UDim2.new(0, 0, 0.65, 0)
    VersionLbl.BackgroundTransparency = 1
    VersionLbl.Font = Enum.Font.GothamBold
    VersionLbl.Text = versionText
    VersionLbl.TextColor3 = Config.Colors.TextPrimary
    VersionLbl.TextSize = 20
    VersionLbl.ZIndex = 8
    VersionLbl.Parent = btn
    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.8, Config.Easing.Elastic, Enum.EasingDirection.Out), {
            BackgroundColor3 = Color3.fromRGB(22, 30, 26),
            Size = UDim2.new(0, 165, 1, 20),
            Position = UDim2.new(pos.X.Scale, pos.X.Offset - 5, pos.Y.Scale, pos.Y.Offset - 10),
            Rotation = (versionText == "V1" and -5 or 5)
        }):Play()
        TweenService:Create(bStroke, TweenInfo.new(0.4), {Transparency = 0, Thickness = 8, Color = Color3.fromRGB(255, 255, 255)}):Play()
        TweenService:Create(EmojiLbl, TweenInfo.new(0.4, Config.Easing.Elastic), {TextSize = 75}):Play()
    end)
    
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.8, Config.Easing.Bounce, Enum.EasingDirection.Out), {
            BackgroundColor3 = Color3.fromRGB(12, 18, 15),
            Size = UDim2.new(0, 155, 1, 0),
            Position = pos,
            Rotation = 0
        }):Play()
        TweenService:Create(bStroke, TweenInfo.new(0.4), {Transparency = 0.6, Thickness = 3, Color = color}):Play()
        TweenService:Create(EmojiLbl, TweenInfo.new(0.4), {TextSize = 60}):Play()
    end)
    
    return btn
end
local V1Button = createEliteButton("🎅", "V1", Config.Colors.Accent, UDim2.new(0, 0, 0, 0))
local V2Button = createEliteButton("🎁", "V2", Config.Colors.Secondary, UDim2.new(0, 175, 0, 0))
local function notify(title, text)
    StarterGui:SetCore("SendNotification", {
        Title = title,
        Text = text,
        Duration = 3
    })
end
local function closeUI()
    local flash = Instance.new("Frame")
    flash.Size = UDim2.new(3, 0, 3, 0)
    flash.Position = UDim2.new(-1, 0, -1, 0)
    flash.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    flash.ZIndex = 200
    flash.Parent = MainFrame
    Instance.new("UICorner", flash).CornerRadius = UDim.new(1, 0)
    
    TweenService:Create(flash, TweenInfo.new(0.6, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        BackgroundTransparency = 1,
        Size = UDim2.new(5, 0, 5, 0),
        Position = UDim2.new(-2, 0, -2, 0)
    }):Play()
    
    local exit = TweenService:Create(MainFrame, TweenInfo.new(1.5, Config.Easing.Elastic, Enum.EasingDirection.In), {
        Size = UDim2.new(0, 0, 0, 0),
        Rotation = 1080,
        Position = UDim2.new(0.5, 0, 2.5, 0)
    })
    exit:Play()
    exit.Completed:Wait()
    ScreenGui:Destroy()
end
CloseBtn.Activated:Connect(closeUI)
V1Button.Activated:Connect(function()
    notify("System", "Loading V1...")
    local success, err = pcall(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/Diablo4925/fb-tp/refs/heads/main/mappee.lua"))()
    end)
    if success then
        closeUI()
    else
        notify("Error", "Initialization Failed.")
    end
end)
V2Button.Activated:Connect(function()
    notify("System", "Loading V2...")
    local success, err = pcall(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/Diablo4925/to-fp-v2/refs/heads/main/mappee%20v2.lua"))()
    end)
    if success then
        closeUI()
    else
        notify("Error", "Initialization Failed.")
    end
end)
MainFrame.Size = UDim2.new(0, 0, 0, 0)
MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
MainFrame.Rotation = -180
TweenService:Create(MainFrame, TweenInfo.new(2, Config.Easing.Elastic, Enum.EasingDirection.Out), {
    Size = UDim2.new(0, 360, 0, 240),
    Position = UDim2.new(0.5, -180, 0.5, -120),
    Rotation = 0
}):Play()
notify("Merry Christmas", "Supreme Designer UI Initialized.")
