local t1 = {}
local t2 = {}
local v3 = unpack or table.unpack
t2.value1 = game:GetService("CoreGui")
t2.value2 = game:GetService("Players")
t2.value3 = game:GetService("RunService")
t2.value4 = game:GetService("UserInputService")
game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
t2.value5 = game:GetService("Lighting")
t2.value6 = game:GetService("Debris")
t2.value7 = game:GetService("SoundService")
t2.value8 = t2.value2.LocalPlayer
t2.value9 = workspace.CurrentCamera
t2.value10 = {
	SILENT_AIM = false,
	HIT_CHANCE = 95,
	HIT_PART = "Head",
	FOV_RADIUS = 200,
	SHOW_FOV = true,
	TEAM_CHECK = false,
	SNAPLINE = false,
	TRACER = false,
	TRACER_TYPE = "Red Laser",
	TRACER_LIFE = 3,
	RAPID_FIRE = false,
	RAPID_VALUE = 1000,
	HIT_SOUND = false,
	HIT_SOUND_ID = "121566025787365",
	HIT_SOUND_VOL = 1,
	ESP = false,
	ESP_BOX = true,
	ESP_NAME = true,
	ESP_HEALTH = true,
	ESP_DIST = true,
	SKYBOX = false,
	CUSTOM_HANDS = false,
	HANDS_X = 5,
	HANDS_Y = -2,
	HANDS_Z = -8,
	SPEED = false,
	SPEED_VAL = 50,
	INF_JUMP = false,
	NO_CLIP = false,
	NOCLIP_KEY = "N",
	GIGA_JUMP = false,
	GIGA_POWER = 50,
	GIGA_KEY = "X",
	FLOAT = false,
	FLOAT_SPEED = 5,
	FLOAT_KEY = "F",
	FULLBRIGHT = false,
	TP_DIST = 50,
	TP_KEY = "T",
	JUMP_SHOT = false,
	NO_JUMP_CD = false,
	WHITELIST = false,
	NEON_GUNS = false,
	NO_ANIM_SHOOT = false,
	FOV_DETECTOR = false,
	FURRY_DROP = false,
	FURRY_DROP_DIST = 10,
	FURRY_DROP_KEY = "G"
}
t2.value11 = {
	originalJumpPower = nil,
	originalRateOfFire = {},
	floatPlatform = nil,
	skyObject = nil,
	weaponConn = nil,
	hitSoundObj = nil,
	hitSoundHook = nil,
	snapLine = nil,
	espData = {},
	rainbowOffset = 0,
	tpCooldown = 0,
	whitelist = {},
	chamsConn = nil,
	noAnimShootHook = nil,
	isTeleporting = false,
	fovDetectorGui = nil,
	fovIndicator = nil,
	teleportButton = nil,
	teleportButtonLocked = false,
	teleportButtonDragging = false,
	teleportButtonDragStart = nil,
	teleportButtonStartPos = nil,
	noclipButton = nil,
	noclipButtonLocked = false,
	noclipButtonDragging = false,
	noclipButtonDragStart = nil,
	noclipButtonStartPos = nil,
	noclipParts = {},
	furryDropButton = nil,
	furryDropButtonLocked = false,
	furryDropButtonDragging = false,
	furryDropButtonDragStart = nil,
	furryDropButtonStartPos = nil,
	furryDropActive = false,
	furryDropOriginalCFrame = nil,
	furryDropConnection = nil
}

local isMobile = t2.value4.TouchEnabled and not t2.value4.KeyboardEnabled
local scale = isMobile and 0.85 or 1
local btnScale = isMobile and 1.25 or 1

function t2.value12(p1)
    local StarterGui = game:GetService("StarterGui")
    local SetCore = StarterGui.SetCore
    local str = tostring(p1)
    SetCore(StarterGui, "SendNotification", {
		Title = "Epstein Hub V2",
		Text = str,
		Duration = 3
	})
end

t2.value13 = nil
function t2.value13()
    if t2.value11.fovDetectorGui then
        t2.value11.fovDetectorGui:Destroy()
        t2.value11.fovDetectorGui = nil
        t2.value11.fovIndicator = nil
    end
    if not t2.value10.FOV_DETECTOR then return end
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "FOV_Indicator"
    ScreenGui.Parent = t2.value1
    ScreenGui.ResetOnSpawn = false
    t2.value11.fovDetectorGui = ScreenGui
    local Frame = Instance.new("Frame")
    Frame.Name = "Indicator"
    Frame.Size = UDim2.new(0, 225 * scale, 0, 6 * btnScale)
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.new(0.5, 0, 0.5, 50)
    Frame.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
    Frame.BackgroundTransparency = 0.7
    Frame.BorderSizePixel = 0
    Frame.Parent = ScreenGui
    t2.value11.fovIndicator = Frame
    local UIStroke = Instance.new("UIStroke", Frame)
    UIStroke.Color = Color3.fromRGB(255, 255, 255)
    UIStroke.Thickness = 1.5
    UIStroke.Transparency = 0.4
    local function v81()
        for _, player in pairs(t2.value2:GetPlayers()) do
            if not (player ~= t2.value8 and player.Character) then continue end
            local v369 = player.Character:FindFirstChild(t2.value10.HIT_PART) or player.Character:FindFirstChild("Head")
            local Humanoid = player.Character:FindFirstChildOfClass("Humanoid")
            local v371 = v369
            if v369 then v371 = Humanoid and Humanoid.Health > 0 end
            if not v371 then continue end
            local v373, t3Result = t2.value9:WorldToViewportPoint(v369.Position)
            if t3Result then
                local vector2 = Vector2.new(t2.value9.ViewportSize.X / 2, t2.value9.ViewportSize.Y / 2)
                if not ((Vector2.new(v373.X, v373.Y) - vector2).Magnitude <= t2.value10.FOV_RADIUS) then continue end
                return true
            end
        end
        return false
    end
    local connection
    connection = t2.value3.RenderStepped:Connect(function()
        if not t2.value11.fovIndicator then
            if connection then connection:Disconnect() end
            return
        end
        if v81() then
            t2.value11.fovIndicator.BackgroundColor3 = Color3.fromRGB(155, 70, 255)
            t2.value11.fovIndicator.BackgroundTransparency = 0.3
            return
        end
        t2.value11.fovIndicator.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
        t2.value11.fovIndicator.BackgroundTransparency = 0.7
    end)
    t2.value9:GetPropertyChangedSignal("ViewportSize"):Connect(function()
        if t2.value11.fovIndicator then
            t2.value11.fovIndicator.Position = UDim2.new(0.5, 0, 0.5, 50)
        end
    end)
end

function t2.value14()
    t2.value10.FOV_DETECTOR = not t2.value10.FOV_DETECTOR
    if t2.value10.FOV_DETECTOR then
        t2.value13()
        return
    end
    if t2.value11.fovDetectorGui then
        t2.value11.fovDetectorGui:Destroy()
        t2.value11.fovDetectorGui = nil
        t2.value11.fovIndicator = nil
    end
end

t2.value15 = nil
function t2.value15()
    local Character = t2.value8.Character
    if Character then Character = t2.value8.Character:FindFirstChild("HumanoidRootPart") end
    return Character
end

function t2.value16()
    if t2.value11.furryDropConnection then
        t2.value11.furryDropConnection:Disconnect()
        t2.value11.furryDropConnection = nil
    end
    local v83 = t2.value15()
    if not v83 or not v83.Parent then return end
    t2.value11.furryDropOriginalCFrame = v83.CFrame
    v83.CFrame = v83.CFrame * CFrame.new(0, -t2.value10.FURRY_DROP_DIST, 0)
    t2.value11.furryDropActive = true
    t2.value11.furryDropConnection = t2.value3.Heartbeat:Connect(function()
        local v375 = t2.value15()
        local v376 = v375
        if v375 then v376 = t2.value11.furryDropActive end
        if v376 then
            v375.CFrame = t2.value11.furryDropOriginalCFrame * CFrame.new(0, -t2.value10.FURRY_DROP_DIST, 0)
        end
    end)
    if t2.value11.furryDropButton then
        t2.value11.furryDropButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
        t2.value11.furryDropButton.BackgroundTransparency = 0.1
        t2.value11.furryDropButton.ImageColor3 = Color3.fromRGB(255, 100, 100)
    end
end

t2.value17 = nil
function t2.value17()
    t2.value11.furryDropActive = false
    if t2.value11.furryDropConnection then
        t2.value11.furryDropConnection:Disconnect()
        t2.value11.furryDropConnection = nil
    end
    local v84 = t2.value15()
    local v85 = v84
    if v84 then v85 = t2.value11.furryDropOriginalCFrame end
    if v85 then
        v84.CFrame = t2.value11.furryDropOriginalCFrame
        t2.value11.furryDropOriginalCFrame = nil
    end
    if t2.value11.furryDropButton then
        t2.value11.furryDropButton.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
        t2.value11.furryDropButton.BackgroundTransparency = 0.2
        t2.value11.furryDropButton.ImageColor3 = Color3.fromRGB(255, 255, 255)
    end
end

function t2.value18()
    if t2.value11.furryDropActive then
        t2.value17()
        return
    end
    t2.value16()
end

;(function()
    if t2.value11.furryDropButton then return end
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "FurryDropButton"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.DisplayOrder = 999
    ScreenGui.Parent = t2.value1
    local ImageButton = Instance.new("ImageButton")
    ImageButton.Size = UDim2.new(0, 80 * btnScale, 0, 80 * btnScale)
    ImageButton.Position = UDim2.new(0.7, 0, 0.5, 0)
    ImageButton.AnchorPoint = Vector2.new(0.5, 0.5)
    ImageButton.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
    ImageButton.BackgroundTransparency = 0.2
    ImageButton.BorderSizePixel = 0
    ImageButton.Image = "rbxassetid://6019251097"
    ImageButton.ImageColor3 = Color3.fromRGB(255, 255, 255)
    ImageButton.AutoButtonColor = true
    ImageButton.ZIndex = 300
    ImageButton.Parent = ScreenGui
    ImageButton.Visible = false
    Instance.new("UICorner", ImageButton).CornerRadius = UDim.new(0, 12)
    local UIStroke = Instance.new("UIStroke", ImageButton)
    UIStroke.Color = Color3.fromRGB(255, 200, 255)
    UIStroke.Thickness = 2
    UIStroke.Transparency = 0.3
    ImageButton.InputBegan:Connect(function(input)
        if t2.value11.furryDropButtonLocked then return end
        local v378 = input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
        if v378 then
            t2.value11.furryDropButtonDragging = true
            t2.value11.furryDropButtonDragStart = input.Position
            t2.value11.furryDropButtonStartPos = ImageButton.Position
        end
    end)
    ImageButton.InputEnded:Connect(function()
        t2.value11.furryDropButtonDragging = false
    end)
    t2.value4.InputChanged:Connect(function(input)
        if t2.value11.furryDropButtonDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local v381 = input.Position - t2.value11.furryDropButtonDragStart
            ImageButton.Position = UDim2.new(t2.value11.furryDropButtonStartPos.X.Scale, t2.value11.furryDropButtonStartPos.X.Offset + v381.X, t2.value11.furryDropButtonStartPos.Y.Scale, t2.value11.furryDropButtonStartPos.Y.Offset + v381.Y)
        end
    end)
    ImageButton.MouseButton1Click:Connect(function()
        if not t2.value11.furryDropButtonDragging then t2.value18() end
    end)
    ImageButton.TouchTap:Connect(function()
        if not t2.value11.furryDropButtonDragging then t2.value18() end
    end)
    t2.value11.furryDropButton = ImageButton
end)()

for _, v in pairs({"EpsteinHubV2","EpsteinButton","EpsteinFOV","FOV_Indicator"}) do
    local v2 = t2.value1:FindFirstChild(v)
    if v2 then v2:Destroy() end
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "EpsteinHubV2"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
local _syn = syn
if _syn then _syn = syn.protect_gui end
if _syn then
    syn.protect_gui(ScreenGui)
elseif gethui then
    ScreenGui.Parent = gethui()
else
    ScreenGui.Parent = t2.value1
end

t2.value19 = Instance.new("Frame")
t2.value19.Size = UDim2.new(0, 850 * scale, 0, 480 * scale)
t2.value19.Position = UDim2.new(0.5, -425 * scale, 0.5, -240 * scale)
t2.value19.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
t2.value19.BorderSizePixel = 1
t2.value19.BorderColor3 = Color3.fromRGB(150, 50, 220)
t2.value19.Active = true
t2.value19.Draggable = true
t2.value19.Visible = true
t2.value19.Parent = ScreenGui

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(1, 0, 0, 40 * btnScale)
Frame.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
Frame.BorderSizePixel = 0
Frame.Parent = t2.value19

local Frame2 = Instance.new("Frame")
Frame2.Size = UDim2.new(1, 0, 0, 1)
Frame2.Position = UDim2.new(0, 0, 1, 0)
Frame2.BackgroundColor3 = Color3.fromRGB(150, 50, 220)
Frame2.BorderSizePixel = 0
Frame2.Parent = Frame

local TextLabel = Instance.new("TextLabel")
TextLabel.Size = UDim2.new(1, 0, 1, 0)
TextLabel.BackgroundTransparency = 1
TextLabel.Text = "Epstein Hub V2  |  Mobile  |  Premium"
TextLabel.TextColor3 = Color3.fromRGB(230, 230, 230)
TextLabel.Font = Enum.Font.SourceSans
TextLabel.TextSize = 16 * btnScale
TextLabel.Parent = Frame

local TextLabel2 = Instance.new("TextLabel")
TextLabel2.Size = UDim2.new(0, 90, 1, 0)
TextLabel2.Position = UDim2.new(1, -95, 0, 0)
TextLabel2.BackgroundTransparency = 1
TextLabel2.Text = "PREMIUM"
TextLabel2.TextColor3 = Color3.fromRGB(255, 200, 0)
TextLabel2.Font = Enum.Font.SourceSansBold
TextLabel2.TextSize = 15 * btnScale
TextLabel2.TextXAlignment = Enum.TextXAlignment.Right
TextLabel2.Parent = Frame

local TextButton = Instance.new("TextButton")
TextButton.Size = UDim2.new(0, 36 * btnScale, 0, 36 * btnScale)
TextButton.Position = UDim2.new(1, -40 * btnScale, 0, 2)
TextButton.BackgroundTransparency = 1
TextButton.Text = "✕"
TextButton.TextColor3 = Color3.fromRGB(180, 180, 180)
TextButton.Font = Enum.Font.SourceSansBold
TextButton.TextSize = 18 * btnScale
TextButton.Parent = Frame
TextButton.MouseButton1Click:Connect(function()
    t2.value19.Visible = false
end)
TextButton.TouchTap:Connect(function()
    t2.value19.Visible = false
end)

t2.value20 = Instance.new("TextButton")
t2.value20.Size = UDim2.new(0, 90 * btnScale, 0, 40 * btnScale)
t2.value20.Position = UDim2.new(0, 12, 1, -55 * btnScale)
t2.value20.BackgroundColor3 = Color3.fromRGB(90, 30, 160)
t2.value20.BorderSizePixel = 1
t2.value20.BorderColor3 = Color3.fromRGB(150, 50, 220)
t2.value20.Text = "EPSTEIN"
t2.value20.TextColor3 = Color3.fromRGB(230, 230, 230)
t2.value20.Font = Enum.Font.SourceSansBold
t2.value20.TextSize = 14 * btnScale
t2.value20.ZIndex = 999
t2.value20.Parent = ScreenGui
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = t2.value20

t2.value21 = false
t2.value22 = nil
t2.value23 = nil
t2.value20.InputBegan:Connect(function(input)
    local v90 = input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
    if v90 then
        t2.value21 = true
        t2.value22 = input.Position
        t2.value23 = t2.value20.Position
    end
end)
t2.value20.InputEnded:Connect(function()
    t2.value21 = false
end)
t2.value4.InputChanged:Connect(function(input)
    if t2.value21 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local v93 = input.Position - t2.value22
        t2.value20.Position = UDim2.new(t2.value23.X.Scale, t2.value23.X.Offset + v93.X, t2.value23.Y.Scale, t2.value23.Y.Offset + v93.Y)
    end
end)

local function v16()
    if not t2.value21 then
        t2.value19.Visible = not t2.value19.Visible
    end
end
t2.value20.MouseButton1Click:Connect(v16)
t2.value20.TouchTap:Connect(v16)
t2.value4.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.KeyCode == Enum.KeyCode.Insert then
        t2.value19.Visible = not t2.value19.Visible
    end
end)

local Frame3 = Instance.new("Frame")
Frame3.Size = UDim2.new(1, 0, 0, 32 * btnScale)
Frame3.Position = UDim2.new(0, 0, 0, 40 * btnScale)
Frame3.BackgroundTransparency = 1
Frame3.Parent = t2.value19

t2.value24 = {"Combat","Visuals","Misc","Settings"}
t2.value25 = {}
t2.value26 = {}

for i, v in ipairs(t2.value24) do
    local v20 = i
    t1.value1 = Instance.new("TextButton")
    local value1 = t1.value1
    value1.Size = UDim2.new(0.25, 0, 1, 0)
    value1.Position = UDim2.new((v20 - 1) * 0.25, 0, 0, 0)
    value1.BackgroundTransparency = 1
    value1.Text = v
    value1.TextColor3 = v20 == 1 and Color3.fromRGB(150, 50, 220) or Color3.fromRGB(140, 140, 140)
    value1.Font = Enum.Font.SourceSans
    value1.TextSize = 15 * btnScale
    value1.Parent = Frame3
    t2.value25[v] = value1

    local Frame4 = Instance.new("Frame")
    Frame4.Size = UDim2.new(1, -20, 1, -85 * btnScale)
    Frame4.Position = UDim2.new(0, 10, 0, 75 * btnScale)
    Frame4.BackgroundTransparency = 1
    Frame4.Visible = v20 == 1
    Frame4.Parent = t2.value19

    local t4 = {}
    for i2 = 1, 3 do
        local sf = Instance.new("ScrollingFrame")
        sf.Size = UDim2.new(0.333, -4, 1, 0)
        sf.Position = UDim2.new((i2 - 1) * 0.333, i2 ~= 1 and 4 or 0, 0, 0)
        sf.BackgroundTransparency = 1
        sf.BorderSizePixel = 0
        sf.ScrollBarThickness = isMobile and 6 or 3
        sf.ScrollBarImageColor3 = Color3.fromRGB(150, 50, 220)
        sf.AutomaticCanvasSize = Enum.AutomaticSize.Y
        sf.CanvasSize = UDim2.new()
        sf.Parent = Frame4
        local UIListLayout = Instance.new("UIListLayout")
        UIListLayout.Padding = UDim.new(0, 8)
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
        UIListLayout.Parent = sf
        t4[i2] = sf
    end
    t2.value26[v] = {content = Frame4, cols = t4}

    value1.MouseButton1Click:Connect(function()
        for _, v4 in ipairs(t2.value24) do
            t2.value25[v4].TextColor3 = Color3.fromRGB(140, 140, 140)
            t2.value26[v4].content.Visible = false
        end
        value1.TextColor3 = Color3.fromRGB(150, 50, 220)
        Frame4.Visible = true
    end)
    value1.TouchTap:Connect(function()
        for _, v4 in ipairs(t2.value24) do
            t2.value25[v4].TextColor3 = Color3.fromRGB(140, 140, 140)
            t2.value26[v4].content.Visible = false
        end
        value1.TextColor3 = Color3.fromRGB(150, 50, 220)
        Frame4.Visible = true
    end)
end

function t1.value1(p2)
    if not t2.value10.WHITELIST then return false end
    return t2.value11.whitelist[p2.Name] == true
end

local function v29(p3, p4, p5, p6)
    local Frame5 = Instance.new("Frame")
    Frame5.Size = UDim2.new(1, 0, 0, 28 * btnScale)
    Frame5.BackgroundTransparency = 1
    Frame5.Parent = p3
    local TextLabel3 = Instance.new("TextLabel")
    TextLabel3.Size = UDim2.new(1, -55, 1, 0)
    TextLabel3.BackgroundTransparency = 1
    TextLabel3.Text = p4
    TextLabel3.TextColor3 = Color3.fromRGB(160, 160, 160)
    TextLabel3.Font = Enum.Font.SourceSans
    TextLabel3.TextSize = 14 * btnScale
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel3.Parent = Frame5
    local TextButton2 = Instance.new("TextButton")
    TextButton2.Size = UDim2.new(0, 50, 1, 0)
    TextButton2.Position = UDim2.new(1, -50, 0, 0)
    TextButton2.BackgroundTransparency = 1
    TextButton2.Text = p5 and "ON" or "OFF"
    TextButton2.TextColor3 = p5 and Color3.fromRGB(150, 50, 220) or Color3.fromRGB(90, 90, 90)
    TextButton2.Font = Enum.Font.SourceSans
    TextButton2.TextSize = 13 * btnScale
    TextButton2.TextXAlignment = Enum.TextXAlignment.Right
    TextButton2.Parent = Frame5
    local u108 = p5
    local function v109()
        u108 = not u108
        TextButton2.Text = u108 and "ON" or "OFF"
        TextButton2.TextColor3 = u108 and Color3.fromRGB(150, 50, 220) or Color3.fromRGB(90, 90, 90)
        if p6 then p6(u108) end
    end
    TextButton2.MouseButton1Click:Connect(v109)
    TextButton2.TouchTap:Connect(v109)
    Frame5.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then v109() end
    end)
    return TextButton2
end

local function v30(p7, p8, p9)
    local Frame6 = Instance.new("Frame")
    Frame6.Size = UDim2.new(1, 0, 0, p9 * btnScale)
    Frame6.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    Frame6.BorderColor3 = Color3.fromRGB(40, 40, 40)
    Frame6.ClipsDescendants = false
    Frame6.Parent = p7
    local TextLabel4 = Instance.new("TextLabel")
    TextLabel4.Size = UDim2.new(1, -10, 0, 20)
    TextLabel4.Position = UDim2.new(0, 10, 0, -10)
    TextLabel4.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    TextLabel4.Text = "  " .. p8 .. "  "
    TextLabel4.TextColor3 = Color3.fromRGB(200, 200, 200)
    TextLabel4.Font = Enum.Font.SourceSansSemibold
    TextLabel4.TextSize = 14 * btnScale
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel4.Parent = Frame6
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.Padding = UDim.new(0, 8)
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Parent = Frame6
    local UIPadding = Instance.new("UIPadding")
    UIPadding.PaddingTop = UDim.new(0, 14)
    UIPadding.PaddingLeft = UDim.new(0, 10)
    UIPadding.PaddingRight = UDim.new(0, 10)
    UIPadding.Parent = Frame6
    return Frame6
end

local function v31(p10, p11, p12)
    local TextLabel5 = Instance.new("TextLabel")
    TextLabel5.Size = UDim2.new(1, 0, 0, 24 * btnScale)
    TextLabel5.BackgroundTransparency = 1
    TextLabel5.Text = p11
    TextLabel5.TextColor3 = p12 or Color3.fromRGB(200, 200, 200)
    TextLabel5.Font = Enum.Font.SourceSans
    TextLabel5.TextSize = 14 * btnScale
    TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel5.Parent = p10
    return TextLabel5
end

local function v32(p13, p14, p15, p16, p17, p18)
    local Frame7 = Instance.new("Frame")
    Frame7.Size = UDim2.new(1, 0, 0, 42 * btnScale)
    Frame7.BackgroundTransparency = 1
    Frame7.Parent = p13
    local TextLabel6 = Instance.new("TextLabel")
    TextLabel6.Size = UDim2.new(0.55, 0, 0, 18)
    TextLabel6.BackgroundTransparency = 1
    TextLabel6.Text = p14
    TextLabel6.TextColor3 = Color3.fromRGB(160, 160, 160)
    TextLabel6.Font = Enum.Font.SourceSans
    TextLabel6.TextSize = 14 * btnScale
    TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel6.Parent = Frame7
    local TextLabel7 = Instance.new("TextLabel")
    TextLabel7.Size = UDim2.new(0.45, 0, 0, 18)
    TextLabel7.Position = UDim2.new(0.55, 0, 0, 0)
    TextLabel7.BackgroundTransparency = 1
    TextLabel7.Text = tostring(p17)
    TextLabel7.TextColor3 = Color3.fromRGB(150, 50, 220)
    TextLabel7.Font = Enum.Font.SourceSans
    TextLabel7.TextSize = 13 * btnScale
    TextLabel7.TextXAlignment = Enum.TextXAlignment.Right
    TextLabel7.Parent = Frame7
    local Frame8 = Instance.new("Frame")
    Frame8.Size = UDim2.new(1, 0, 0, 10 * btnScale)
    Frame8.Position = UDim2.new(0, 0, 0, 24)
    Frame8.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    Frame8.BorderSizePixel = 0
    Frame8.Parent = Frame7
    local Frame9 = Instance.new("Frame")
    Frame9.Size = UDim2.new((p17 - p15) / (p16 - p15), 0, 1, 0)
    Frame9.BackgroundColor3 = Color3.fromRGB(150, 50, 220)
    Frame9.BorderSizePixel = 0
    Frame9.Parent = Frame8
    local Frame10 = Instance.new("Frame")
    Frame10.Size = UDim2.new(0, 14 * btnScale, 0, 16 * btnScale)
    Frame10.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame10.Position = UDim2.new((p17 - p15) / (p16 - p15), 0, 0.5, 0)
    Frame10.BackgroundColor3 = Color3.fromRGB(200, 100, 255)
    Frame10.BorderSizePixel = 0
    Frame10.ZIndex = 3
    Frame10.Parent = Frame8
    local u133 = p17
    local u134 = false
    local function v135(p19)
        local AbsolutePositionX = Frame8.AbsolutePosition.X
        local AbsoluteSizeX = Frame8.AbsoluteSize.X
        if AbsoluteSizeX <= 0 then return end
        local v388 = math.clamp((p19 - AbsolutePositionX) / AbsoluteSizeX, 0, 1)
        u133 = math.floor(p15 + (p16 - p15) * v388 + 0.5)
        Frame9.Size = UDim2.new(v388, 0, 1, 0)
        Frame10.Position = UDim2.new(v388, 0, 0.5, 0)
        TextLabel7.Text = tostring(u133)
        if p18 then p18(u133) end
    end
    Frame8.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            u134 = true
            v135(input.Position.X)
        end
    end)
    t2.value4.InputChanged:Connect(function(input)
        if u134 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            v135(input.Position.X)
        end
    end)
    t2.value4.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            u134 = false
        end
    end)
    return Frame7
end

local function v33(p20, p21, p22, p23, p24)
    local Frame11 = Instance.new("Frame")
    Frame11.Size = UDim2.new(1, 0, 0, 42 * btnScale)
    Frame11.BackgroundTransparency = 1
    Frame11.Parent = p20
    local TextLabel8 = Instance.new("TextLabel")
    TextLabel8.Size = UDim2.new(1, 0, 0, 18)
    TextLabel8.BackgroundTransparency = 1
    TextLabel8.Text = p21
    TextLabel8.TextColor3 = Color3.fromRGB(160, 160, 160)
    TextLabel8.Font = Enum.Font.SourceSans
    TextLabel8.TextSize = 14 * btnScale
    TextLabel8.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel8.Parent = Frame11
    local TextButton3 = Instance.new("TextButton")
    TextButton3.Size = UDim2.new(1, 0, 0, 20 * btnScale)
    TextButton3.Position = UDim2.new(0, 0, 0, 20)
    TextButton3.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    TextButton3.BorderColor3 = Color3.fromRGB(45, 45, 45)
    TextButton3.Text = ""
    TextButton3.Parent = Frame11
    local TextLabel9 = Instance.new("TextLabel")
    TextLabel9.Size = UDim2.new(1, -24, 1, 0)
    TextLabel9.Position = UDim2.new(0, 6, 0, 0)
    TextLabel9.BackgroundTransparency = 1
    TextLabel9.Text = p23 or p22[1]
    TextLabel9.TextColor3 = Color3.fromRGB(200, 200, 200)
    TextLabel9.Font = Enum.Font.SourceSans
    TextLabel9.TextSize = 13 * btnScale
    TextLabel9.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel9.Parent = TextButton3
    local TextLabel10 = Instance.new("TextLabel")
    TextLabel10.Size = UDim2.new(0, 18, 1, 0)
    TextLabel10.Position = UDim2.new(1, -18, 0, 0)
    TextLabel10.BackgroundTransparency = 1
    TextLabel10.Text = "▼"
    TextLabel10.TextColor3 = Color3.fromRGB(100, 100, 100)
    TextLabel10.Font = Enum.Font.SourceSans
    TextLabel10.TextSize = 12
    TextLabel10.Parent = TextButton3
    local u146 = p23 or p22[1]
    local function v147()
        local n1 = 1
        for i, val in ipairs(p22) do
            if val == u146 then n1 = i + 1 end
        end
        if n1 > #p22 then n1 = 1 end
        u146 = p22[n1]
        TextLabel9.Text = u146
        if p24 then p24(u146) end
    end
    TextButton3.MouseButton1Click:Connect(v147)
    TextButton3.TouchTap:Connect(v147)
    return Frame11
end

t2.value27 = t1.value1

function t1.value2(p25, p26)
    if not t2.value10.TRACER then return end
    if (p26 - p25).Magnitude < 1 then return end
    local Part = Instance.new("Part")
    Part.Name = "LaserHolder"
    Part.Size = Vector3.new(0.05, 0.05, 0.05)
    Part.Transparency = 1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanTouch = false
    Part.CanQuery = false
    Part.Position = p25
    Part.Parent = workspace
    local Attachment = Instance.new("Attachment", Part)
    Attachment.WorldPosition = p25
    local Attachment2 = Instance.new("Attachment", Part)
    Attachment2.WorldPosition = p26
    local Beam = Instance.new("Beam")
    Beam.Attachment0 = Attachment
    Beam.Attachment1 = Attachment2
    Beam.FaceCamera = true
    Beam.LightEmission = 1
    Beam.LightInfluence = 0
    if t2.value10.TRACER_TYPE == "Red Laser" then
        Beam.Texture = "rbxassetid://6060542021"
        Beam.TextureMode = Enum.TextureMode.Wrap
        Beam.TextureLength = 3
        Beam.Width0 = 1.2
        Beam.Width1 = 1.2
        Beam.Color = ColorSequence.new(Color3.fromRGB(255, 10, 10))
    else
        Beam.Texture = "rbxassetid://10259604258"
        Beam.TextureMode = Enum.TextureMode.Wrap
        Beam.TextureLength = 2
        Beam.Width0 = 0.4
        Beam.Width1 = 0.4
        Beam.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(150, 50, 220)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))
		})
    end
    Beam.Parent = Part
    t2.value6:AddItem(Part, t2.value10.TRACER_LIFE)
end

function t2.value28()
    local v148
    local FOV_RADIUS = t2.value10.FOV_RADIUS
    for _, player in pairs(t2.value2:GetPlayers()) do
        local v152 = player ~= t2.value8
        if v152 then v152 = player.Character and not t2.value27(player) end
        if v152 then
            local TEAM_CHECK = t2.value10.TEAM_CHECK
            if TEAM_CHECK then TEAM_CHECK = player.Team == t2.value8.Team end
            if not TEAM_CHECK then
                local v154 = player.Character:FindFirstChild(t2.value10.HIT_PART) or player.Character:FindFirstChild("Head")
                local Humanoid = player.Character:FindFirstChildOfClass("Humanoid")
                local v156 = v154
                if v154 then v156 = Humanoid and Humanoid.Health > 0 end
                if v156 then
                    local v158, t5Result = t2.value9:WorldToViewportPoint(v154.Position)
                    if t5Result then
                        local vector2 = Vector2.new(t2.value9.ViewportSize.X / 2, t2.value9.ViewportSize.Y / 2)
                        local Magnitude = (Vector2.new(v158.X, v158.Y) - vector2).Magnitude
                        if Magnitude < FOV_RADIUS then
                            v148 = v154
                            FOV_RADIUS = Magnitude
                        end
                    end
                end
            end
        end
    end
    return v148
end

t2.value29 = t1.value2
if Drawing then
    local drawing = Drawing.new("Line")
    t2.value11.snapLine = drawing
    t2.value11.snapLine.Visible = false
    t2.value11.snapLine.Color = Color3.fromRGB(255, 0, 255)
    t2.value11.snapLine.Thickness = 2
    t2.value11.snapLine.Transparency = 0.8
end

function t1.value2()
    if not t2.value11.snapLine or not t2.value10.SILENT_AIM or not t2.value10.SNAPLINE then
        if t2.value11.snapLine then t2.value11.snapLine.Visible = false end
        return
    end
    local v168 = t2.value28()
    if not v168 then
        if t2.value11.snapLine then t2.value11.snapLine.Visible = false end
        return
    end
    local v170, t6Result = t2.value9:WorldToViewportPoint(v168.Position)
    if not t6Result then
        if t2.value11.snapLine then t2.value11.snapLine.Visible = false end
        return
    end
    local vector2 = Vector2.new(t2.value9.ViewportSize.X / 2, t2.value9.ViewportSize.Y / 2)
    if (Vector2.new(v170.X, v170.Y) - vector2).Magnitude > t2.value10.FOV_RADIUS then
        if t2.value11.snapLine then t2.value11.snapLine.Visible = false end
        return
    end
    t2.value11.snapLine.From = vector2
    t2.value11.snapLine.To = Vector2.new(v170.X, v170.Y)
    t2.value11.snapLine.Visible = true
end
t2.value3.RenderStepped:Connect(t1.value2)

local value4
local ok, mod = pcall(require, ReplicatedStorage:FindFirstChild("Blaster") and ReplicatedStorage.Blaster:FindFirstChild("Utility") and ReplicatedStorage.Blaster.Utility:FindFirstChild("castRays"))
if ok and mod and hookfunction then
    local u41
    function t1.value6(p27, p28, p29, p30)
        if p27 == t2.value8 and t2.value10.SILENT_AIM and type(p29) == "table" then
            for k, _ in pairs(p29) do
                p29[k] = Vector3.new(0, 0, -1)
            end
        end
        local v179 = u41(p27, p28, p29, p30)
        if p27 == t2.value8 then
            local v180 = t2.value28()
            if v180 then
                if t2.value10.TRACER then t2.value29(p28, v180.Position) end
                if t2.value10.HIT_CHANCE / 100 > math.random() then
                    if type(v179) == "table" then
                        if v179.position then
                            v179.position = v180.Position
                            v179.instance = v180
                            if v180.Parent then
                                v179.taggedHumanoid = v180.Parent:FindFirstChildOfClass("Humanoid")
                            end
                            return v179
                        elseif v179[1] and type(v179[1]) == "table" then
                            v179[1].position = v180.Position
                            v179[1].instance = v180
                            if v180.Parent then
                                v179[1].taggedHumanoid = v180.Parent:FindFirstChildOfClass("Humanoid")
                            end
                        end
                    end
                    return v179
                end
            end
            if t2.value10.TRACER and type(v179) == "table" then
                if v179.position then
                    t2.value29(p28, v179.position)
                elseif v179[1] and v179[1].position then
                    t2.value29(p28, v179[1].position)
                end
            end
        end
        return v179
    end
    u41 = hookfunction(mod, t1.value6)
end

function t1.value5()
    if t2.value11.isTeleporting or not t2.value8.Character then return end
    local HumanoidRootPart = t2.value8.Character:FindFirstChild("HumanoidRootPart")
    if not HumanoidRootPart then return end
    local LookVector = t2.value9.CFrame.LookVector
    t2.value11.isTeleporting = true
    HumanoidRootPart.CFrame = CFrame.new(HumanoidRootPart.Position + LookVector * t2.value10.TP_DIST)
    task.wait(0.15)
    t2.value11.isTeleporting = false
end
t2.value30 = t1.value5

function t1.value5()
    if t2.value11.teleportButton then return end
    local ScreenGui2 = Instance.new("ScreenGui")
    ScreenGui2.Name = "Epstein_Teleport"
    ScreenGui2.ResetOnSpawn = false
    ScreenGui2.IgnoreGuiInset = true
    ScreenGui2.DisplayOrder = 999
    ScreenGui2.Parent = t2.value1
    local TextButton4 = Instance.new("TextButton")
    TextButton4.Size = UDim2.fromOffset(55 * btnScale, 55 * btnScale)
    TextButton4.Position = UDim2.new(0.9, 0, 0.5, 0)
    TextButton4.AnchorPoint = Vector2.new(0.5, 0.5)
    TextButton4.BackgroundColor3 = Color3.fromRGB(100, 50, 200)
    TextButton4.Text = "TP"
    TextButton4.TextColor3 = Color3.new(1, 1, 1)
    TextButton4.Font = Enum.Font.GothamBold
    TextButton4.TextSize = 16 * btnScale
    TextButton4.ZIndex = 300
    TextButton4.Parent = ScreenGui2
    TextButton4.Visible = false
    local UICorner2 = Instance.new("UICorner")
    UICorner2.CornerRadius = UDim.new(1, 0)
    UICorner2.Parent = TextButton4
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = Color3.fromRGB(150, 80, 255)
    UIStroke.Thickness = 2
    UIStroke.Parent = TextButton4
    TextButton4.InputBegan:Connect(function(input)
        if t2.value11.teleportButtonLocked then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            t2.value11.teleportButtonDragging = true
            t2.value11.teleportButtonDragStart = input.Position
            t2.value11.teleportButtonStartPos = TextButton4.Position
        end
    end)
    TextButton4.InputEnded:Connect(function()
        t2.value11.teleportButtonDragging = false
    end)
    t2.value4.InputChanged:Connect(function(input)
        if t2.value11.teleportButtonDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local v402 = input.Position - t2.value11.teleportButtonDragStart
            TextButton4.Position = UDim2.new(t2.value11.teleportButtonStartPos.X.Scale, t2.value11.teleportButtonStartPos.X.Offset + v402.X, t2.value11.teleportButtonStartPos.Y.Scale, t2.value11.teleportButtonStartPos.Y.Offset + v402.Y)
        end
    end)
    TextButton4.MouseButton1Click:Connect(function()
        if not t2.value11.teleportButtonDragging then t2.value30() end
    end)
    TextButton4.TouchTap:Connect(function()
        if not t2.value11.teleportButtonDragging then t2.value30() end
    end)
    t2.value11.teleportButton = TextButton4
end

function t2.value31()
    t2.value11.noclipParts = {}
    for _, v189 in pairs(workspace:GetDescendants()) do
        if v189:IsA("BasePart") and v189.CanCollide == true then
            table.insert(t2.value11.noclipParts, v189)
            v189.CanCollide = false
        end
    end
    t2.value10.NO_CLIP = true
    if t2.value11.noclipButton then
        t2.value11.noclipButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        t2.value11.noclipButton.Text = "NC ON"
    end
end

function t2.value32()
    for _, v193 in pairs(t2.value11.noclipParts) do
        if v193 and v193.Parent then
            pcall(function() v193.CanCollide = true end)
        end
    end
    t2.value11.noclipParts = {}
    t2.value10.NO_CLIP = false
    if t2.value11.noclipButton then
        t2.value11.noclipButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
        t2.value11.noclipButton.Text = "NC OFF"
    end
end

function t2.value33()
    if t2.value10.NO_CLIP then
        t2.value32()
        return
    end
    t2.value31()
end

t1.value5()

;(function()
    if t2.value11.noclipButton then return end
    local ScreenGui3 = Instance.new("ScreenGui")
    ScreenGui3.Name = "NoclipButton"
    ScreenGui3.ResetOnSpawn = false
    ScreenGui3.IgnoreGuiInset = true
    ScreenGui3.DisplayOrder = 999
    ScreenGui3.Parent = t2.value1
    local TextButton5 = Instance.new("TextButton")
    TextButton5.Size = UDim2.fromOffset(90 * btnScale, 50 * btnScale)
    TextButton5.Position = UDim2.new(0.5, 0, 0.92, 0)
    TextButton5.AnchorPoint = Vector2.new(0.5, 0.5)
    TextButton5.BackgroundColor3 = t2.value10.NO_CLIP and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(200, 0, 0)
    TextButton5.Text = t2.value10.NO_CLIP and "NC ON" or "NC OFF"
    TextButton5.TextColor3 = Color3.new(1, 1, 1)
    TextButton5.Font = Enum.Font.GothamBold
    TextButton5.TextSize = 17 * btnScale
    TextButton5.ZIndex = 300
    TextButton5.Parent = ScreenGui3
    TextButton5.Visible = false
    local UICorner3 = Instance.new("UICorner")
    UICorner3.CornerRadius = UDim.new(0, 12)
    UICorner3.Parent = TextButton5
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = Color3.fromRGB(255, 255, 255)
    UIStroke.Thickness = 2
    UIStroke.Parent = TextButton5
    TextButton5.InputBegan:Connect(function(input)
        if t2.value11.noclipButtonLocked then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            t2.value11.noclipButtonDragging = true
            t2.value11.noclipButtonDragStart = input.Position
            t2.value11.noclipButtonStartPos = TextButton5.Position
        end
    end)
    TextButton5.InputEnded:Connect(function()
        t2.value11.noclipButtonDragging = false
    end)
    t2.value4.InputChanged:Connect(function(input)
        if t2.value11.noclipButtonDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local v407 = input.Position - t2.value11.noclipButtonDragStart
            TextButton5.Position = UDim2.new(t2.value11.noclipButtonStartPos.X.Scale, t2.value11.noclipButtonStartPos.X.Offset + v407.X, t2.value11.noclipButtonStartPos.Y.Scale, t2.value11.noclipButtonStartPos.Y.Offset + v407.Y)
        end
    end)
    TextButton5.MouseButton1Click:Connect(function()
        if not t2.value11.noclipButtonDragging then t2.value33() end
    end)
    TextButton5.TouchTap:Connect(function()
        if not t2.value11.noclipButtonDragging then t2.value33() end
    end)
    t2.value11.noclipButton = TextButton5
end)()

function t2.value34(p31)
    if not p31:IsA("Tool") then return end
    for k in pairs(p31:GetAttributes()) do
        if string.lower(k) == "rateoffire" then
            local v204 = p31.Name .. tostring(p31)
            if t2.value11.originalRateOfFire[v204] == nil then
                t2.value11.originalRateOfFire[v204] = p31:GetAttribute(k)
            end
            p31:SetAttribute(k, t2.value10.RAPID_FIRE and t2.value10.RAPID_VALUE or t2.value11.originalRateOfFire[v204])
        end
    end
end

local function v42(p32)
    if not p32 then return end
    for _, child in ipairs(p32:GetChildren()) do
        t2.value34(child)
    end
    p32.ChildAdded:Connect(function(child)
        task.wait(0.05)
        t2.value34(child)
    end)
end

t2.value8.CharacterAdded:Connect(function(character)
    task.wait(0.3)
    v42(character)
    if t2.value10.SPEED then
        local Humanoid = character:FindFirstChildOfClass("Humanoid")
        if Humanoid then Humanoid.WalkSpeed = t2.value10.SPEED_VAL end
    end
    if t2.value10.GIGA_JUMP then
        local Humanoid = character:FindFirstChildOfClass("Humanoid")
        if Humanoid then
            t2.value11.originalJumpPower = t2.value11.originalJumpPower or Humanoid.JumpPower
            Humanoid.JumpPower = t2.value10.GIGA_POWER
        end
    end
    if t2.value10.FLOAT and not t2.value11.floatPlatform then
        local Part = Instance.new("Part")
        Part.Size = Vector3.new(5, 0.5, 5)
        Part.Anchored = true
        Part.CanCollide = true
        Part.Transparency = 0.3
        Part.BrickColor = BrickColor.new("Bright blue")
        Part.Parent = workspace
        t2.value11.floatPlatform = Part
    end
    if t2.value10.NO_JUMP_CD then
        task.wait(0.5)
        local JumpCooldown = t2.value8.PlayerGui:FindFirstChild("JumpCooldown")
        if JumpCooldown then JumpCooldown.Disabled = true end
    end
    if t2.value10.NEON_GUNS then
        t2.value39(character)
    end
    if t2.value10.CUSTOM_HANDS then
        t2.value36()
    end
end)
pcall(v42, t2.value8.Character)

t2.value3.Stepped:Connect(function()
    if t2.value10.NO_CLIP and t2.value8.Character then
        for _, descendant in ipairs(t2.value8.Character:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.CanCollide = false
            end
        end
    end
    if t2.value11.floatPlatform and t2.value10.FLOAT and t2.value8.Character then
        local HumanoidRootPart = t2.value8.Character:FindFirstChild("HumanoidRootPart")
        if HumanoidRootPart then
            t2.value11.floatPlatform.Position = Vector3.new(HumanoidRootPart.Position.X, HumanoidRootPart.Position.Y - 2.8, HumanoidRootPart.Position.Z)
        end
    end
end)

t2.value4.JumpRequest:Connect(function()
    if t2.value10.INF_JUMP then
        local Character = t2.value8.Character and t2.value8.Character:FindFirstChildOfClass("Humanoid")
        if Character then
            Character:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

local ScreenGui4 = Instance.new("ScreenGui")
ScreenGui4.Name = "EpsteinFOV"
ScreenGui4.IgnoreGuiInset = true
ScreenGui4.ResetOnSpawn = false
if syn and syn.protect_gui then
    syn.protect_gui(ScreenGui4)
elseif gethui then
    ScreenGui4.Parent = gethui()
else
    ScreenGui4.Parent = t2.value1
end
t2.value35 = Instance.new("Frame")
t2.value35.BackgroundTransparency = 1
t2.value35.BorderSizePixel = 0
t2.value35.Visible = true
t2.value35.ZIndex = 999
t2.value35.Parent = ScreenGui4
local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Color3.fromRGB(150, 50, 220)
UIStroke.Thickness = 1.5
UIStroke.Transparency = 0.3
UIStroke.Parent = t2.value35
local UICorner4 = Instance.new("UICorner")
UICorner4.CornerRadius = UDim.new(1, 0)
UICorner4.Parent = t2.value35

t2.value3.RenderStepped:Connect(function()
    local vector2 = Vector2.new(t2.value9.ViewportSize.X / 2, t2.value9.ViewportSize.Y / 2)
    local FOV_RADIUS = t2.value10.FOV_RADIUS
    t2.value35.Position = UDim2.new(0, vector2.X - FOV_RADIUS, 0, vector2.Y - FOV_RADIUS)
    t2.value35.Size = UDim2.new(0, FOV_RADIUS * 2, 0, FOV_RADIUS * 2)
    t2.value35.Visible = t2.value10.SHOW_FOV
end)

t2.value4.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode[t2.value10.GIGA_KEY] and t2.value10.GIGA_JUMP then
        local Character = t2.value8.Character and t2.value8.Character:FindFirstChild("HumanoidRootPart")
        if Character then
            Character.Velocity = Vector3.new(0, t2.value10.GIGA_POWER, 0)
        end
    end
    if input.KeyCode == Enum.KeyCode[t2.value10.TP_KEY] then
        t2.value30()
    end
    if input.KeyCode == Enum.KeyCode[t2.value10.FLOAT_KEY] then
        t2.value10.FLOAT = not t2.value10.FLOAT
        if t2.value10.FLOAT then
            if not t2.value11.floatPlatform then
                local Part = Instance.new("Part")
                Part.Size = Vector3.new(5, 0.5, 5)
                Part.Anchored = true
                Part.CanCollide = true
                Part.Transparency = 0.3
                Part.BrickColor = BrickColor.new("Bright blue")
                Part.Parent = workspace
                t2.value11.floatPlatform = Part
            end
        elseif t2.value11.floatPlatform then
            t2.value11.floatPlatform:Destroy()
            t2.value11.floatPlatform = nil
        end
    end
    if input.KeyCode == Enum.KeyCode[t2.value10.NOCLIP_KEY] then
        t2.value33()
    end
    if input.KeyCode == Enum.KeyCode[t2.value10.FURRY_DROP_KEY] then
        t2.value18()
    end
end)

local function v47()
    if t2.value11.skyObject then
        t2.value11.skyObject:Destroy()
        t2.value11.skyObject = nil
    end
    if t2.value10.SKYBOX then
        local Sky = Instance.new("Sky")
        local s1 = "rbxassetid://159454299"
        Sky.SkyboxBk = s1
        Sky.SkyboxDn = s1
        Sky.SkyboxFt = s1
        Sky.SkyboxLf = s1
        Sky.SkyboxRt = s1
        Sky.SkyboxUp = s1
        Sky.Parent = t2.value5
        t2.value11.skyObject = Sky
    end
end

function t2.value36()
    if t2.value11.weaponConn then
        t2.value11.weaponConn:Disconnect()
        t2.value11.weaponConn = nil
    end
    if not t2.value10.CUSTOM_HANDS then return end
    t2.value11.weaponConn = t2.value3.RenderStepped:Connect(function()
        local Character = t2.value8.Character
        if not Character then return end
        local Tool = Character:FindFirstChildOfClass("Tool")
        if not Tool then return end
        local ToolName = workspace:FindFirstChild(Tool.Name)
        if not ToolName then return end
        ToolName:PivotTo(t2.value9.CFrame * CFrame.new(t2.value10.HANDS_X, t2.value10.HANDS_Y, t2.value10.HANDS_Z))
    end)
end

pcall(function()
    if not getgc then return end
    for _, v in pairs(getgc(true)) do
        if type(v) == "table" and rawget(v, "canShoot") then
            local canShoot = v.canShoot
            function v.canShoot(...)
                if t2.value10.JUMP_SHOT then return true end
                return canShoot(...)
            end
        end
    end
end)

t2.value37 = nil
function t2.value38(p33)
    local p33_2 = workspace:FindFirstChild(p33)
    if not p33_2 then return end
    local Blaster = p33_2:FindFirstChild("Blaster") and p33_2.Blaster:FindFirstChild("Body")
    if not Blaster then return end
    for _, v in ipairs(Blaster:GetDescendants()) do
        if v:IsA("BasePart") then
            v.Material = Enum.Material.Neon
            v.Color = Color3.fromRGB(60, 0, 120)
        end
    end
end

function t2.value39(p34)
    if t2.value37 then
        t2.value37:Disconnect()
        t2.value37 = nil
    end
    for _, v in ipairs(p34:GetChildren()) do
        if v:IsA("Tool") then
            if t2.value37 then t2.value37:Disconnect() end
            t2.value37 = t2.value3.RenderStepped:Connect(function()
                t2.value38(v.Name)
            end)
        end
    end
    p34.ChildAdded:Connect(function(child)
        if child:IsA("Tool") then
            if t2.value37 then t2.value37:Disconnect() end
            t2.value37 = t2.value3.RenderStepped:Connect(function()
                t2.value38(child.Name)
            end)
        end
    end)
    p34.ChildRemoved:Connect(function(child)
        if child:IsA("Tool") and t2.value37 then
            t2.value37:Disconnect()
            t2.value37 = nil
        end
    end)
end

function t2.value40()
    t2.value10.NEON_GUNS = false
    if t2.value37 then t2.value37:Disconnect() end
end

function t2.value41()
    t2.value10.NO_ANIM_SHOOT = true
    _G.BlockShootAnimation = true
    if not t2.value11.noAnimShootHook then
        local u225
        u225 = hookmetamethod(game, "__namecall", function(p35, ...)
            local v410 = getnamecallmethod()
            if _G.BlockShootAnimation and v410 == "Play" and typeof(p35) == "Instance" and p35:IsA("AnimationTrack") then
                if p35.Name == "Shoot" or (p35.Animation and p35.Animation.Name == "Shoot") then
                    return
                end
            end
            return u225(p35, ...)
        end)
        t2.value11.noAnimShootHook = u225
    end
end

function t2.value42()
    t2.value10.NO_ANIM_SHOOT = false
    _G.BlockShootAnimation = false
end

if not Drawing then
    warn("Drawing не поддерживается, ESP не будет работать")
else
    local function v48(p36)
        if p36 == t2.value8 or t2.value11.espData[p36] then return end
        local drawing = Drawing.new("Square")
        local drawing2 = Drawing.new("Text")
        local drawing3 = Drawing.new("Square")
        local drawing4 = Drawing.new("Text")
        local t7 = {Box = drawing, Name = drawing2, Health = drawing3, Dist = drawing4}
        t7.Box.Filled = false
        t7.Box.Thickness = 1.5
        t7.Box.Visible = false
        t7.Name.Size = 13
        t7.Name.Center = true
        t7.Name.Outline = true
        t7.Name.OutlineColor = Color3.fromRGB(0, 0, 0)
        t7.Name.Font = 3
        t7.Name.Visible = false
        t7.Health.Filled = true
        t7.Health.Thickness = 1
        t7.Health.Visible = false
        t7.Dist.Size = 11
        t7.Dist.Center = true
        t7.Dist.Outline = true
        t7.Dist.OutlineColor = Color3.fromRGB(0, 0, 0)
        t7.Dist.Font = 3
        t7.Dist.Visible = false
        t2.value11.espData[p36] = t7
    end
    for _, player in pairs(t2.value2:GetPlayers()) do
        v48(player)
    end
    t2.value2.PlayerAdded:Connect(v48)
    t2.value2.PlayerRemoving:Connect(function(player)
        local v253 = t2.value11.espData[player]
        if v253 then
            pcall(function()
                v253.Box:Remove()
                v253.Name:Remove()
                v253.Health:Remove()
                v253.Dist:Remove()
            end)
            t2.value11.espData[player] = nil
        end
    end)
    t2.value3.RenderStepped:Connect(function()
        if not t2.value10.ESP then
            for _, v in pairs(t2.value11.espData) do
                v.Box.Visible = false
                v.Name.Visible = false
                v.Health.Visible = false
                v.Dist.Visible = false
            end
            return
        end
        t2.value11.rainbowOffset = (t2.value11.rainbowOffset + 0.005) % 1
        local color3 = Color3.fromHSV(t2.value11.rainbowOffset, 1, 1)
        for k, v in pairs(t2.value11.espData) do
            local Character = k.Character
            if not Character or not Character.Parent then
                v.Box.Visible = false
                v.Name.Visible = false
                v.Health.Visible = false
                v.Dist.Visible = false
            else
                local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
                local Head = Character:FindFirstChild("Head")
                if not HumanoidRootPart or not Head then
                    v.Box.Visible = false
                    v.Name.Visible = false
                    v.Health.Visible = false
                    v.Dist.Visible = false
                else
                    local v263 = Head.Position + Vector3.new(0, Head.Size.Y / 2, 0)
                    local v264 = HumanoidRootPart.Position - Vector3.new(0, HumanoidRootPart.Size.Y / 2, 0)
                    local v265 = HumanoidRootPart.CFrame:VectorToWorldSpace(Vector3.new(HumanoidRootPart.Size.X / 2, 0, 0))
                    local v268 = HumanoidRootPart.CFrame:VectorToWorldSpace(Vector3.new(-HumanoidRootPart.Size.X / 2, 0, 0))
                    local v269 = HumanoidRootPart.Position + v265
                    local v270 = HumanoidRootPart.Position + v268
                    local v271, v272 = t2.value9:WorldToViewportPoint(v263)
                    local v273, v274 = t2.value9:WorldToViewportPoint(v264)
                    local v275, v276 = t2.value9:WorldToViewportPoint(v269)
                    local v277, v278 = t2.value9:WorldToViewportPoint(v270)
                    if not (v272 or v274 or v276 or v278) then
                        v.Box.Visible = false
                        v.Name.Visible = false
                        v.Health.Visible = false
                        v.Dist.Visible = false
                    else
                        local v279 = math.max(math.abs(v271.Y - v273.Y), 5)
                        local v280 = math.max(math.abs(v275.X - v277.X), 5)
                        local v281 = (v277.X + v275.X) / 2
                        local v285 = (v271.Y + v273.Y) / 2
                        local Magnitude = (t2.value9.CFrame.Position - HumanoidRootPart.Position).Magnitude
                        if t2.value10.ESP_BOX then
                            v.Box.Visible = true
                            v.Box.Size = Vector2.new(v280, v279)
                            v.Box.Position = Vector2.new(v281 - v280 / 2, v285 - v279 / 2)
                            v.Box.Color = color3
                        else
                            v.Box.Visible = false
                        end
                        if t2.value10.ESP_NAME then
                            v.Name.Visible = true
                            v.Name.Text = k.Name
                            v.Name.Position = Vector2.new(v281, v271.Y - 15)
                            v.Name.Color = color3
                        else
                            v.Name.Visible = false
                        end
                        if t2.value10.ESP_HEALTH then
                            local Humanoid = Character:FindFirstChildOfClass("Humanoid")
                            if Humanoid and Humanoid.MaxHealth > 0 then
                                local v291 = math.clamp(Humanoid.Health / Humanoid.MaxHealth, 0, 1)
                                v.Health.Visible = true
                                v.Health.Size = Vector2.new(2, v279 * v291)
                                v.Health.Position = Vector2.new(v281 - v280 / 2 - 4, v285 + v279 / 2 - v279 * v291)
                                v.Health.Color = Color3.fromRGB(255 * (1 - v291), 255 * v291, 0)
                            else
                                v.Health.Visible = false
                            end
                        else
                            v.Health.Visible = false
                        end
                        if t2.value10.ESP_DIST then
                            v.Dist.Visible = true
                            v.Dist.Text = math.floor(Magnitude) .. "m"
                            v.Dist.Position = Vector2.new(v281, v273.Y + 15)
                            v.Dist.Color = color3
                        else
                            v.Dist.Visible = false
                        end
                    end
                end
            end
        end
    end)
end

local cols = t2.value26.Combat.cols
local cols2 = t2.value26.Visuals.cols
local cols3 = t2.value26.Misc.cols

local v55 = v30(cols[1], "Silent Aim", 260)
v29(v55, "Enabled", false, function(p37) t2.value10.SILENT_AIM = p37 end)
v29(v55, "Team Check", false, function(p38) t2.value10.TEAM_CHECK = p38 end)
v29(v55, "Show FOV", true, function(p39) t2.value10.SHOW_FOV = p39 end)
v29(v55, "Snapline", false, function(p40) t2.value10.SNAPLINE = p40 end)
v32(v55, "Hit Chance", 0, 100, 95, function(p41) t2.value10.HIT_CHANCE = p41 end)
v32(v55, "FOV Radius", 1, 500, 200, function(p42) t2.value10.FOV_RADIUS = p42 end)
v33(v55, "Hit Part", {"Head","Torso","HumanoidRootPart","Random"}, "Head", function(p43) t2.value10.HIT_PART = p43 end)

local v56 = v30(cols[2], "Rapid Fire", 90)
v29(v56, "Enabled", false, function(p44) t2.value10.RAPID_FIRE = p44 end)
v32(v56, "Rate of Fire", 1, 100000, 1000, function(p45) t2.value10.RAPID_VALUE = p45 end)

local v57 = v30(cols[2], "Bullet Tracer", 100)
v29(v57, "Enabled", false, function(p46) t2.value10.TRACER = p46 end)
v32(v57, "Lifetime", 1, 10, 3, function(p47) t2.value10.TRACER_LIFE = p47 end)
v33(v57, "Type", {"Red Laser","Neon Linia Bruh"}, "Red Laser", function(p48) t2.value10.TRACER_TYPE = p48 end)

local v58 = v30(cols[3], "Hit Sound", 130)
v29(v58, "Enabled", false, function(p49)
    t2.value10.HIT_SOUND = p49
    if p49 then
        if not t2.value11.hitSoundObj then
            t2.value11.hitSoundObj = Instance.new("Sound")
            t2.value11.hitSoundObj.SoundId = "rbxassetid://" .. t2.value10.HIT_SOUND_ID
            t2.value11.hitSoundObj.Volume = t2.value10.HIT_SOUND_VOL
            t2.value11.hitSoundObj.Parent = t2.value7
        end
        if not t2.value11.hitSoundHook and hookmetamethod then
            t2.value11.hitSoundHook = hookmetamethod(game, "__namecall", function(p50, ...)
                local v423 = getnamecallmethod and getnamecallmethod():lower() or ""
                if (v423 == "fireserver" or v423 == "invokeserver") and (p50.Name == "BulletHit" or p50.Name == "HitShot") then
                    task.spawn(function()
                        if t2.value11.hitSoundObj and t2.value10.HIT_SOUND then
                            t2.value11.hitSoundObj:Play()
                        end
                    end)
                end
                return t2.value11.hitSoundHook(p50, ...)
            end)
        end
    end
end)
v32(v58, "Volume", 0, 10, 1, function(p51)
    t2.value10.HIT_SOUND_VOL = p51
    if t2.value11.hitSoundObj then t2.value11.hitSoundObj.Volume = p51 end
end)
v33(v58, "Sound ID", {"121566025787365","2375539277","9120255535"}, "121566025787365", function(p52)
    t2.value10.HIT_SOUND_ID = p52
    if t2.value11.hitSoundObj then t2.value11.hitSoundObj.SoundId = "rbxassetid://" .. p52 end
end)

local v59 = v30(cols2[1], "ESP", 160)
v29(v59, "Enabled", false, function(p53) t2.value10.ESP = p53 end)
v29(v59, "Boxes", true, function(p54) t2.value10.ESP_BOX = p54 end)
v29(v59, "Names", true, function(p55) t2.value10.ESP_NAME = p55 end)
v29(v59, "Health", true, function(p56) t2.value10.ESP_HEALTH = p56 end)
v29(v59, "Distance", true, function(p57) t2.value10.ESP_DIST = p57 end)

local v60 = v30(cols2[2], "Misc Visuals", 120)
v32(v60, "FOV Changer", 60, 120, 70, function(p58) t2.value9.FieldOfView = p58 end)
v29(v60, "Skybox", false, function(p59)
    t2.value10.SKYBOX = p59
    v47()
end)

local v61 = v30(cols2[3], "Custom Hands", 160)
v29(v61, "Enabled", false, function(p60)
    t2.value10.CUSTOM_HANDS = p60
    t2.value36()
end)
v32(v61, "X", -20, 20, 5, function(p61)
    t2.value10.HANDS_X = p61
    if t2.value10.CUSTOM_HANDS then t2.value36() end
end)
v32(v61, "Y", -20, 20, -2, function(p62)
    t2.value10.HANDS_Y = p62
    if t2.value10.CUSTOM_HANDS then t2.value36() end
end)
v32(v61, "Z", -20, 20, -8, function(p63)
    t2.value10.HANDS_Z = p63
    if t2.value10.CUSTOM_HANDS then t2.value36() end
end)

local v62 = v30(cols3[1], "Movement", 300)
v29(v62, "Speed Hack", false, function(p64)
    t2.value10.SPEED = p64
    local Character = t2.value8.Character and t2.value8.Character:FindFirstChildOfClass("Humanoid")
    if Character then
        Character.WalkSpeed = p64 and t2.value10.SPEED_VAL or 16
    end
end)
v32(v62, "Speed Value", 16, 500, 50, function(p65)
    t2.value10.SPEED_VAL = p65
    if t2.value10.SPEED then
        local Character = t2.value8.Character and t2.value8.Character:FindFirstChildOfClass("Humanoid")
        if Character then Character.WalkSpeed = p65 end
    end
end)
v29(v62, "Infinite Jump", false, function(p66) t2.value10.INF_JUMP = p66 end)
v29(v62, "No Clip", false, function(p67)
    if p67 then t2.value31() else t2.value32() end
    if t2.value11.noclipButton then
        t2.value11.noclipButton.BackgroundColor3 = p67 and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(200, 0, 0)
        t2.value11.noclipButton.Text = p67 and "NC ON" or "NC OFF"
    end
end)
v33(v62, "Noclip Keybind", {"N","B","V","C","X","Z","F","G","H"}, "N", function(p68) t2.value10.NOCLIP_KEY = p68 end)
v29(v62, "Show Noclip Button", false, function(p69)
    if t2.value11.noclipButton then t2.value11.noclipButton.Visible = p69 end
end)
v29(v62, "Lock Noclip Button", false, function(p70) t2.value11.noclipButtonLocked = p70 end)
v29(v62, "Fullbright", false, function(p71)
    t2.value10.FULLBRIGHT = p71
    if p71 then
        t2.value5.Brightness = 3
        t2.value5.ClockTime = 14
        t2.value5.FogEnd = 1000000000
        t2.value5.GlobalShadows = false
    else
        t2.value5.Brightness = 1
        t2.value5.GlobalShadows = true
        t2.value5.FogEnd = 100000
    end
end)
v29(v62, "Jump Shot", false, function(p72) t2.value10.JUMP_SHOT = p72 end)
v29(v62, "No Jump CD", false, function(p73)
    t2.value10.NO_JUMP_CD = p73
    local JumpCooldown = t2.value8.PlayerGui:FindFirstChild("JumpCooldown")
    if JumpCooldown then JumpCooldown.Disabled = p73 end
end)
v29(v62, "FOV Detector", false, function(_) t2.value14() end)
v29(v62, "Furry Drop", false, function(p75)
    t2.value10.FURRY_DROP = p75
    if t2.value11.furryDropButton then t2.value11.furryDropButton.Visible = p75 end
    if not p75 and t2.value11.furryDropActive then t2.value17() end
    t2.value12("Furry Drop " .. (p75 and "ON" or "OFF"))
end)
v32(v62, "Drop Distance", 1, 100, 10, function(p76) t2.value10.FURRY_DROP_DIST = p76 end)
v33(v62, "Furry Keybind", {"G","H","V","B","N","M","F","X","Z","C"}, "G", function(p77) t2.value10.FURRY_DROP_KEY = p77 end)
v29(v62, "Show Furry Button", false, function(p78)
    if t2.value11.furryDropButton then t2.value11.furryDropButton.Visible = p78 end
end)
v29(v62, "Lock Furry Button", false, function(p79) t2.value11.furryDropButtonLocked = p79 end)

local v63 = v30(cols3[2], "Giga Jump", 100)
v29(v63, "Enabled", false, function(p80)
    t2.value10.GIGA_JUMP = p80
    local Character = t2.value8.Character
    if Character then
        local Humanoid = Character:FindFirstChildOfClass("Humanoid")
        if Humanoid then
            if p80 then
                t2.value11.originalJumpPower = t2.value11.originalJumpPower or Humanoid.JumpPower
                Humanoid.JumpPower = t2.value10.GIGA_POWER
            elseif t2.value11.originalJumpPower then
                Humanoid.JumpPower = t2.value11.originalJumpPower
            end
        end
    end
end)
v32(v63, "Power", 30, 500, 50, function(p81)
    t2.value10.GIGA_POWER = p81
    if t2.value10.GIGA_JUMP then
        local Character = t2.value8.Character and t2.value8.Character:FindFirstChildOfClass("Humanoid")
        if Character then Character.JumpPower = p81 end
    end
end)
v33(v63, "Keybind", {"X","C","V","B","N","M"}, "X", function(p82) t2.value10.GIGA_KEY = p82 end)

local v64 = v30(cols3[2], "Float", 90)
v29(v64, "Enabled", false, function(p83)
    t2.value10.FLOAT = p83
    if p83 then
        if not t2.value11.floatPlatform then
            local Part = Instance.new("Part")
            Part.Size = Vector3.new(5, 0.5, 5)
            Part.Anchored = true
            Part.CanCollide = true
            Part.Transparency = 0.3
            Part.BrickColor = BrickColor.new("Bright blue")
            Part.Parent = workspace
            t2.value11.floatPlatform = Part
        end
    elseif t2.value11.floatPlatform then
        t2.value11.floatPlatform:Destroy()
        t2.value11.floatPlatform = nil
    end
end)
v32(v64, "Speed", 1, 20, 5, function(p84) t2.value10.FLOAT_SPEED = p84 end)
v33(v64, "Keybind", {"F","G","H","V","B"}, "F", function(p85) t2.value10.FLOAT_KEY = p85 end)

v29(v30(cols3[3], "Neon Guns", 70), "Enabled", false, function(p86)
    if p86 then
        t2.value10.NEON_GUNS = true
        if t2.value8.Character then t2.value39(t2.value8.Character) end
    else
        t2.value40()
    end
end)

v29(v30(cols3[3], "No Anim Shoot", 70), "Enabled", false, function(p87)
    if p87 then t2.value41() else t2.value42() end
end)

local v65 = v30(cols3[3], "Teleport", 130)
v32(v65, "Distance", 1, 500, 50, function(p88) t2.value10.TP_DIST = p88 end)
v33(v65, "Keybind", {"T","F","G","H","V","B","N"}, "T", function(p89) t2.value10.TP_KEY = p89 end)
v29(v65, "Show Teleport Button", false, function(p90)
    if t2.value11.teleportButton then t2.value11.teleportButton.Visible = p90 end
end)
v29(v65, "Lock Teleport Button", false, function(p91) t2.value11.teleportButtonLocked = p91 end)

local cols4 = t2.value26.Settings.cols
local v70 = v30(cols4[1], "Whitelist", 200)
v29(v70, "Enabled", false, function(p92)
    t2.value10.WHITELIST = p92
    if t2.value43 then t2.value43() end
end)

t2.value44 = Instance.new("ScrollingFrame")
t2.value44.Size = UDim2.new(1, 0, 0, 130)
t2.value44.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
t2.value44.BorderColor3 = Color3.fromRGB(40, 40, 40)
t2.value44.ScrollBarThickness = isMobile and 6 or 3
t2.value44.ScrollBarImageColor3 = Color3.fromRGB(150, 50, 220)
t2.value44.AutomaticCanvasSize = Enum.AutomaticSize.Y
t2.value44.CanvasSize = UDim2.new()
t2.value44.Parent = v70
local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Padding = UDim.new(0, 4)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Parent = t2.value44

function t2.value43()
    for _, v360 in ipairs(t2.value44:GetChildren()) do
        if v360:IsA("TextButton") then v360:Destroy() end
    end
    for _, player in ipairs(t2.value2:GetPlayers()) do
        if player ~= t2.value8 then
            local TextButton6 = Instance.new("TextButton")
            TextButton6.Size = UDim2.new(1, -6, 0, 26 * btnScale)
            TextButton6.BackgroundColor3 = t2.value11.whitelist[player.Name] and Color3.fromRGB(90, 30, 160) or Color3.fromRGB(20, 20, 20)
            TextButton6.BorderSizePixel = 0
            TextButton6.Text = player.Name .. (t2.value11.whitelist[player.Name] and " ✓" or "")
            TextButton6.TextColor3 = Color3.fromRGB(200, 200, 200)
            TextButton6.Font = Enum.Font.SourceSans
            TextButton6.TextSize = 13 * btnScale
            TextButton6.TextXAlignment = Enum.TextXAlignment.Left
            TextButton6.Parent = t2.value44
            local UICorner5 = Instance.new("UICorner")
            UICorner5.CornerRadius = UDim.new(0, 4)
            UICorner5.Parent = TextButton6
            TextButton6.MouseButton1Click:Connect(function()
                t2.value11.whitelist[player.Name] = not t2.value11.whitelist[player.Name] or nil
                t2.value43()
            end)
            TextButton6.TouchTap:Connect(function()
                t2.value11.whitelist[player.Name] = not t2.value11.whitelist[player.Name] or nil
                t2.value43()
            end)
        end
    end
end
t2.value2.PlayerAdded:Connect(t2.value43)
t2.value2.PlayerRemoving:Connect(t2.value43)
t2.value43()

local v72 = v30(cols4[2], "Credits", 120)
v31(v72, "Epstein Hub V2 Mobile", Color3.fromRGB(150, 50, 220))
v31(v72, "Тг: t.me/epsteinhub", Color3.fromRGB(150, 50, 220))
v31(v72, "Разрабы игры — сосите", Color3.fromRGB(200, 200, 200))

if t2.value10.FOV_DETECTOR then t2.value13() end
if t2.value10.FURRY_DROP and t2.value11.furryDropButton then
    t2.value11.furryDropButton.Visible = true
end

t2.value12("Epstein Hub V2 Mobile loaded | Version 2.7.0")
print("Epstein Hub V2 Mobile loaded | Version 2.7.0")
