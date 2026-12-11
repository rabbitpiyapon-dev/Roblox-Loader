-- FISCH HUB MINI
-- Local Client GUI

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")

local Player = Players.LocalPlayer
local PG = Player:WaitForChild("PlayerGui")

local old = PG:FindFirstChild("FischHubMini")
if old then old:Destroy() end

local GUI = Instance.new("ScreenGui")
GUI.Name = "FischHubMini"
GUI.ResetOnSpawn = false
GUI.IgnoreGuiInset = true
GUI.Parent = PG

local function new(class, props, parent)
    local obj = Instance.new(class)
    for k,v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local function corner(obj, radius)
    new("UICorner", {
        CornerRadius = UDim.new(0, radius)
    }, obj)
end

local function stroke(obj, color, thickness)
    new("UIStroke", {
        Color = color,
        Thickness = thickness or 1
    }, obj)
end

local BLUE = Color3.fromRGB(20, 145, 255)
local DARK = Color3.fromRGB(15, 19, 29)
local PANEL = Color3.fromRGB(23, 29, 42)
local WHITE = Color3.fromRGB(240, 245, 255)
local GREY = Color3.fromRGB(110, 125, 145)

local function sound(id)
    local s = Instance.new("Sound")
    s.SoundId = id
    s.Volume = 0.35
    s.Parent = SoundService
    s:Play()
    s.Ended:Connect(function()
        s:Destroy()
    end)
end

local frame = new("Frame", {
    Name = "MainWindow",
    Size = UDim2.fromOffset(330, 260),
    Position = UDim2.new(0.5, -165, 0.5, -130),
    BackgroundColor3 = DARK,
    BorderSizePixel = 0
}, GUI)

corner(frame, 12)
stroke(frame, BLUE, 1.5)

local top = new("Frame", {
    Size = UDim2.new(1, 0, 0, 43),
    BackgroundColor3 = PANEL,
    BorderSizePixel = 0
}, frame)
corner(top, 12)

new("TextLabel", {
    Size = UDim2.new(1, -95, 1, 0),
    Position = UDim2.fromOffset(12, 0),
    BackgroundTransparency = 1,
    Text = "FISCH HUB",
    TextColor3 = WHITE,
    Font = Enum.Font.GothamBold,
    TextSize = 16,
    TextXAlignment = Enum.TextXAlignment.Left
}, top)

local function topButton(text, color, x)
    local b = new("TextButton", {
        Size = UDim2.fromOffset(30, 27),
        Position = UDim2.new(1, x, 0, 8),
        BackgroundColor3 = color,
        Text = text,
        TextColor3 = WHITE,
        Font = Enum.Font.GothamBold,
        TextSize = 17,
        BorderSizePixel = 0,
        AutoButtonColor = true
    }, top)
    corner(b, 7)
    return b
end

local minimize = topButton("−", Color3.fromRGB(50, 90, 145), -72)
local close = topButton("×", Color3.fromRGB(190, 55, 65), -36)

-- Drag window

local dragging = false
local dragStart, startPos

top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- Mini restore button

local mini = new("TextButton", {
    Size = UDim2.fromOffset(48, 48),
    Position = UDim2.new(0, 15, 0.5, -24),
    BackgroundColor3 = DARK,
    Text = "F",
    TextColor3 = BLUE,
    Font = Enum.Font.GothamBlack,
    TextSize = 25,
    Visible = false,
    BorderSizePixel = 0
}, GUI)
corner(mini, 24)
stroke(mini, BLUE, 2)

minimize.MouseButton1Click:Connect(function()
    frame.Visible = false
    mini.Visible = true
    sound("rbxassetid://9118823101")
end)

mini.MouseButton1Click:Connect(function()
    mini.Visible = false
    frame.Visible = true
end)

close.MouseButton1Click:Connect(function()
    GUI:Destroy()
end)

-- Navigation

local nav = new("Frame", {
    Position = UDim2.fromOffset(10, 53),
    Size = UDim2.fromOffset(92, 195),
    BackgroundColor3 = PANEL,
    BorderSizePixel = 0
}, frame)
corner(nav, 8)

local content = new("Frame", {
    Position = UDim2.fromOffset(111, 53),
    Size = UDim2.new(1, -121, 1, -63),
    BackgroundColor3 = PANEL,
    BorderSizePixel = 0
}, frame)
corner(content, 8)

local tabs = {"Main", "ESP", "Misc"}
local currentTab = "Main"
local toggles = {}

local function clearContent()
    for _,v in ipairs(content:GetChildren()) do
        v:Destroy()
    end
    toggles = {}
end

local function addToggle(name, description)
    local holder = new("Frame", {
        Size = UDim2.new(1, -12, 0, 52),
        BackgroundColor3 = DARK,
        BorderSizePixel = 0
    }, content)
    corner(holder, 7)

    local title = new("TextLabel", {
        Position = UDim2.fromOffset(9, 5),
        Size = UDim2.new(1, -65, 0, 20),
        BackgroundTransparency = 1,
        Text = name,
        TextColor3 = WHITE,
        TextSize = 12,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left
    }, holder)

    new("TextLabel", {
        Position = UDim2.fromOffset(9, 26),
        Size = UDim2.new(1, -65, 0, 17),
        BackgroundTransparency = 1,
        Text = description,
        TextColor3 = GREY,
        TextSize = 9,
        Font = Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left
    }, holder)

    local button = new("TextButton", {
        Position = UDim2.new(1, -48, 0.5, -11),
        Size = UDim2.fromOffset(39, 22),
        BackgroundColor3 = Color3.fromRGB(65, 70, 80),
        Text = "",
        BorderSizePixel = 0
    }, holder)
    corner(button, 15)

    local dot = new("Frame", {
        Size = UDim2.fromOffset(16, 16),
        Position = UDim2.fromOffset(3, 3),
        BackgroundColor3 = WHITE,
        BorderSizePixel = 0
    }, button)
    corner(dot, 20)

    local enabled = false

    button.MouseButton1Click:Connect(function()
        enabled = not enabled

        TweenService:Create(button, TweenInfo.new(0.18), {
            BackgroundColor3 = enabled and BLUE
                or Color3.fromRGB(65, 70, 80)
        }):Play()

        TweenService:Create(dot, TweenInfo.new(0.18), {
            Position = enabled
                and UDim2.fromOffset(20, 3)
                or UDim2.fromOffset(3, 3)
        }):Play()

        sound(enabled
            and "rbxassetid://9118823101"
            or "rbxassetid://9118828561")

        -- UI state only. No Fisch game manipulation.
        toggles[name] = enabled
    end)
end

local function showTab(tab)
    currentTab = tab
    clearContent()

    for _,b in ipairs(nav:GetChildren()) do
        if b:IsA("TextButton") then
            b.BackgroundColor3 =
                b.Name == tab and BLUE or DARK
        end
    end

    new("TextLabel", {
        Size = UDim2.new(1, -12, 0, 28),
        Position = UDim2.fromOffset(6, 4),
        BackgroundTransparency = 1,
        Text = tab .. " FEATURES",
        TextColor3 = BLUE,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left
    }, content)

    local list = new("Frame", {
        Position = UDim2.fromOffset(6, 36),
        Size = UDim2.new(1, -12, 1, -42),
        BackgroundTransparency = 1
    }, content)

    local layout = new("UIListLayout", {
        Padding = UDim.new(0, 7),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, list)

    -- Redirect toggle parent to the feature list
    local original = content
    content = list

    if tab == "Main" then
        addToggle("Auto Shake", "Shake UI helper - setup needed")
        addToggle("Perfect Fishing", "Fishing UI helper - setup needed")
    elseif tab == "ESP" then
        addToggle("Player ESP", "Display player information - setup needed")
        addToggle("Fish ESP", "Display fish information - setup needed")
    elseif tab == "Misc" then
        addToggle("UI Sounds", "Toggle interface sound state")
        addToggle("Mini Mode", "Compact interface")
    end

    content = original
end

for i,tab in ipairs(tabs) do
    local b = new("TextButton", {
        Name = tab,
        Size = UDim2.new(1, -10, 0, 38),
        Position = UDim2.fromOffset(5, 6 + (i-1)*44),
        BackgroundColor3 = DARK,
        Text = tab,
        TextColor3 = WHITE,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        BorderSizePixel = 0
    }, nav)

    corner(b, 7)

    b.MouseButton1Click:Connect(function()
        showTab(tab)
    end)
end

showTab("Main")

print("FISCH HUB MINI loaded")

