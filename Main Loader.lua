local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local StarterGui = game:GetService("StarterGui")
local RunService = game:GetService("RunService")

local Config = {
    Colors = {
        Cyan = Color3.fromRGB(0, 160, 255),
        NeonDeep = Color3.fromRGB(0, 80, 255),
        Dark = Color3.fromRGB(1, 2, 4),
        Red = Color3.fromRGB(200, 0, 30),
        White = Color3.fromRGB(200, 240, 255)
    },
    Easing = Enum.EasingStyle.Exponential
}

if CoreGui:FindFirstChild("SystemUltraNeonHub") then
    CoreGui.SystemUltraNeonHub:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SystemUltraNeonHub"
ScreenGui.Parent = CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local function createBloom(parent, size, pos, col, trans, zi)
    local bloom = Instance.new("ImageLabel")
    bloom.Size = size
    bloom.Position = pos
    bloom.BackgroundTransparency = 1
    bloom.Image = "rbxassetid://15545938497"
    bloom.ImageColor3 = col
    bloom.ImageTransparency = trans or 0.6
    bloom.ZIndex = zi or (parent.ZIndex - 1)
    bloom.Parent = parent
    return bloom
end

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 750, 0, 450)
Main.Position = UDim2.new(0.5, -375, 0.5, -225)
Main.BackgroundTransparency = 1
Main.Parent = ScreenGui

local Panel = Instance.new("Frame")
Panel.Size = UDim2.new(0.85, 0, 0.7, 0)
Panel.Position = UDim2.new(0.075, 0, 0.15, 0)
Panel.BackgroundColor3 = Config.Colors.Dark
Panel.BackgroundTransparency = 0.1
Panel.BorderSizePixel = 0
Panel.ZIndex = 10
Panel.Parent = Main
Instance.new("UICorner", Panel).CornerRadius = UDim.new(0, 2)
local ps = Instance.new("UIStroke", Panel)
ps.Color = Config.Colors.Cyan
ps.Thickness = 1.5
ps.Transparency = 0.2

createBloom(Panel, UDim2.new(1.15, 0, 1.25, 0), UDim2.new(-0.075, 0, -0.125, 0), Config.Colors.NeonDeep, 0.7, 9)
createBloom(Panel, UDim2.new(1.05, 0, 1.1, 0), UDim2.new(-0.025, 0, -0.05, 0), Config.Colors.Cyan, 0.5)

local Texture = Instance.new("ImageLabel")
Texture.Size = UDim2.new(1, 0, 1, 0)
Texture.BackgroundTransparency = 1
Texture.Image = "rbxassetid://15545938497"
Texture.ImageColor3 = Config.Colors.Cyan
Texture.ImageTransparency = 0.95
Texture.ScaleType = Enum.ScaleType.Tile
Texture.TileSize = UDim2.new(0, 10, 0, 10)
Texture.ZIndex = 11
Texture.Parent = Panel

local function createBracket(pos, isTop)
    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1, 0, 0, 4)
    bar.Position = pos
    bar.BackgroundColor3 = Config.Colors.Cyan
    bar.BorderSizePixel = 0
    bar.ZIndex = 25
    bar.Parent = Main
    
    createBloom(bar, UDim2.new(1.2, 0, 30, 0), UDim2.new(-0.1, 0, -15, 0), Config.Colors.NeonDeep, 0.4, 24)
    createBloom(bar, UDim2.new(1.1, 0, 15, 0), UDim2.new(-0.05, 0, -7.5, 0), Config.Colors.Cyan, 0.5, 24)

    local core = Instance.new("Frame")
    core.Size = UDim2.new(1, 0, 0, 2)
    core.Position = UDim2.new(0,0,0.5,-1)
    core.BackgroundColor3 = Config.Colors.White
    core.BorderSizePixel = 0
    core.ZIndex = 26
    core.Parent = bar

    local function side(left)
        local s = Instance.new("Frame")
        s.Size = UDim2.new(0, 5, 0, 60)
        s.Position = UDim2.new(left and 0 or 1, left and 0 or -5, isTop and 0 or 1, isTop and 0 or -60)
        s.BackgroundColor3 = Config.Colors.Cyan
        s.BorderSizePixel = 0
        s.ZIndex = 25
        s.Parent = bar
        createBloom(s, UDim2.new(4,0,1.2,0), UDim2.new(-1.5,0,-0.1,0), Config.Colors.NeonDeep, 0.5, 24)
    end
    side(true)
    side(false)
    
    for i = 1, 12 do
        local seg = Instance.new("Frame")
        seg.Size = UDim2.new(0, math.random(5, 40), 0, math.random(8, 20))
        seg.Position = UDim2.new(math.random() > 0.5 and math.random(0.75, 0.99) or math.random(0.01, 0.25), 0, isTop and 1 or 0, isTop and 2 or -22)
        seg.BackgroundColor3 = Config.Colors.Cyan
        seg.BackgroundTransparency = 0.5
        seg.ZIndex = 24
        seg.Parent = bar
    end
end

createBracket(UDim2.new(0, 0, 0.08, 0), true)
createBracket(UDim2.new(0, 0, 0.92, 0), false)

local h = Instance.new("Frame")
h.Size = UDim2.new(0.9, 0, 0, 60)
h.Position = UDim2.new(0.05, 0, 0.1, 0)
h.BackgroundTransparency = 1
h.ZIndex = 12
h.Parent = Panel

local circ = Instance.new("Frame")
circ.Size = UDim2.new(0, 60, 0, 60)
circ.Position = UDim2.new(0, 0, 0.5, -30)
circ.BackgroundColor3 = Config.Colors.Dark
circ.ZIndex = 30
circ.Parent = h
Instance.new("UICorner", circ).CornerRadius = UDim.new(1,0)
Instance.new("UIStroke", circ).Color = Config.Colors.Cyan
createBloom(circ, UDim2.new(1.8,0,1.8,0), UDim2.new(-0.4,0,-0.4,0), Config.Colors.NeonDeep, 0.6, 29)

local icon = Instance.new("TextLabel")
icon.Size = UDim2.new(1, 0, 1, 0)
icon.BackgroundTransparency = 1
icon.Text = "!"
icon.Font = Enum.Font.GothamBold
icon.TextColor3 = Config.Colors.White
icon.TextSize = 40
icon.ZIndex = 31
icon.Parent = circ

local box = Instance.new("Frame")
box.Size = UDim2.new(0, 300, 0, 50)
box.Position = UDim2.new(0, 80, 0.5, -25)
box.BackgroundColor3 = Color3.fromRGB(10, 20, 40)
box.BackgroundTransparency = 0.5
box.ZIndex = 30
box.Parent = h
Instance.new("UIStroke", box).Color = Config.Colors.Cyan
createBloom(box, UDim2.new(1.2,0,1.6,0), UDim2.new(-0.1,0,-0.3,0), Config.Colors.NeonDeep, 0.7, 29)

local t = Instance.new("TextLabel")
t.Size = UDim2.new(1, 0, 1, 0)
t.BackgroundTransparency = 1
t.Text = "NOTIFICATION"
t.Font = Enum.Font.GothamMedium
t.TextColor3 = Config.Colors.White
t.TextSize = 26
t.ZIndex = 31
t.Parent = box

local Body = Instance.new("TextLabel")
Body.Size = UDim2.new(0.9, 0, 0, 100)
Body.Position = UDim2.new(0.05, 0, 0.38, 0)
Body.BackgroundTransparency = 1
Body.Font = Enum.Font.Gotham
Body.RichText = true
Body.Text = "เมนโหลดเด้อ เลือกใช้เอาเองเด้อ เด็กๆ"
Body.TextColor3 = Config.Colors.White
Body.TextSize = 24
Body.ZIndex = 25
Body.Parent = Panel

local function buildBtn(txt, pos, red)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 180, 0, 60)
    b.Position = pos
    b.BackgroundColor3 = Config.Colors.Dark
    b.BackgroundTransparency = 0.3
    b.Text = txt
    b.Font = Enum.Font.GothamMedium
    b.TextColor3 = Config.Colors.White
    b.TextSize = 22
    b.ZIndex = 40
    b.AutoButtonColor = false
    b.Parent = Panel
    Instance.new("UIStroke", b).Color = red and Config.Colors.Red or Config.Colors.Cyan
    createBloom(b, UDim2.new(1.3,0,1.8,0), UDim2.new(-0.15,0,-0.4,0), red and Config.Colors.Red or Config.Colors.NeonDeep, 0.6, 39)

    b.MouseEnter:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.3), {BackgroundColor3 = red and Config.Colors.Red or Config.Colors.Cyan, TextColor3 = Config.Colors.Dark, BackgroundTransparency = 0}):Play()
    end)
    b.MouseLeave:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.3), {BackgroundColor3 = Config.Colors.Dark, TextColor3 = Config.Colors.White, BackgroundTransparency = 0.3}):Play()
    end)
    
    return b
end

local V1 = buildBtn("V1 ปลอดภัย", UDim2.new(0.25, -90, 0.85, -30))
local V2 = buildBtn("V2 เสี่ยงหน่อยอร่อยแน่", UDim2.new(0.75, -90, 0.85, -30), true)

local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0, 40, 0, 40)
Close.Position = UDim2.new(1, -50, 0, 10)
Close.BackgroundTransparency = 1
Close.Text = "X"
Close.Font = Enum.Font.GothamBold
Close.TextColor3 = Config.Colors.Cyan
Close.TextSize = 25
Close.ZIndex = 50
Close.Parent = Panel

local function kill()
    local anim = TweenService:Create(Main, TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {Size = UDim2.new(0,0,0,1500), Position = UDim2.new(0.5,0,0.5,-750), BackgroundTransparency = 1})
    anim:Play()
    anim.Completed:Wait()
    ScreenGui:Destroy()
end

Close.MouseButton1Click:Connect(kill)
V1.MouseButton1Click:Connect(function() task.spawn(function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/Diablo4925/fb-tp/refs/heads/main/mappee.lua"))() end) end) kill() end)
V2.MouseButton1Click:Connect(function() task.spawn(function() pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/Diablo4925/to-fp-v2/refs/heads/main/mappee%20v2.lua"))() end) end) kill() end)

local ds, sp, dr
Main.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        dr = true ds = i.Position sp = Main.Position
        i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then dr = false end end)
    end
end)
UserInputService.InputChanged:Connect(function(i)
    if dr and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
        local dl = i.Position - ds
        Main.Position = UDim2.new(sp.X.Scale, sp.X.Offset + dl.X, sp.Y.Scale, sp.Y.Offset + dl.Y)
    end
end)

local function worldOpen()
    local line = Instance.new("Frame")
    line.Size = UDim2.new(0, 0, 0, 3)
    line.Position = UDim2.new(0.5, 0, 0.5, -1.5)
    line.BackgroundColor3 = Config.Colors.Cyan
    line.BorderSizePixel = 0
    line.ZIndex = 1100
    line.Parent = ScreenGui
    createBloom(line, UDim2.new(1.6,0,35,0), UDim2.new(-0.3,0,-17,0), Config.Colors.NeonDeep, 0.4, 1099)
    local a1 = TweenService:Create(line, TweenInfo.new(0.6, Config.Easing), {Size = UDim2.new(0, 850, 0, 3), Position = UDim2.new(0.5, -425, 0.5, -1.5)})
    a1:Play()
    a1.Completed:Wait()
    Main.Visible = true
    Main.Size = UDim2.new(0, 750, 0, 0)
    Main.Position = UDim2.new(0.5, -375, 0.5, 0)
    TweenService:Create(line, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
    local a2 = TweenService:Create(Main, TweenInfo.new(0.8, Config.Easing), {Size = UDim2.new(0, 750, 0, 450), Position = UDim2.new(0.5, -375, 0.5, -225)})
    a2:Play()
    a2.Completed:Wait()
    line:Destroy()
end

Main.Visible = false
worldOpen()
