-- [[ GlassCore Hub (Extracted Buttons - Functions Unchanged) ]] --
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

if playerGui:FindFirstChild("GlassCoreHubGui") then
    playerGui.GlassCoreHubGui:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "GlassCoreHubGui"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

local openBtn = Instance.new("TextButton")
openBtn.Name = "OpenButton"
openBtn.Parent = screenGui
openBtn.Size = UDim2.new(0, 75, 0, 32)
openBtn.Position = UDim2.new(0.05, 0, 0.2, 0)
openBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
openBtn.BackgroundTransparency = 0.3
openBtn.Text = "GlassCore"
openBtn.TextColor3 = Color3.fromRGB(0, 180, 130)
openBtn.Font = Enum.Font.GothamBold
openBtn.TextSize = 11
openBtn.Visible = false
openBtn.ZIndex = 10
Instance.new("UICorner", openBtn).CornerRadius = UDim.new(0, 8)
local openStroke = Instance.new("UIStroke", openBtn)
openStroke.Color = Color3.fromRGB(0, 180, 130)
openStroke.Thickness = 1.5

local openDragging, openDragInput, openDragStart, openStartPos
openBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        openDragging = true
        openDragStart = input.Position
        openStartPos = openBtn.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                openDragging = false
            end
        end)
    end
end)

openBtn.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        openDragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == openDragInput and openDragging then
        local delta = input.Position - openDragStart
        openBtn.Position = UDim2.new(openStartPos.X.Scale, openStartPos.X.Offset + delta.X, openStartPos.Y.Scale, openStartPos.Y.Offset + delta.Y)
    end
end)

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Parent = screenGui
mainFrame.Size = UDim2.new(0, 340, 0, 220)
mainFrame.Position = UDim2.new(0.5, -170, 0.5, -110)
mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
mainFrame.BackgroundTransparency = 0.25
mainFrame.BorderSizePixel = 0
mainFrame.ZIndex = 1
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 12)

local mainStroke = Instance.new("UIStroke", mainFrame)
mainStroke.Thickness = 2.5
mainStroke.Color = Color3.fromRGB(0, 180, 130)

local titleBar = Instance.new("Frame", mainFrame)
titleBar.Size = UDim2.new(1, 0, 0, 36)
titleBar.BackgroundTransparency = 1
titleBar.ZIndex = 2

local title = Instance.new("TextLabel", titleBar)
title.Size = UDim2.new(0, 150, 1, 0)
title.Position = UDim2.new(0, 12, 0, 0)
title.BackgroundTransparency = 1
title.Text = "GlassCore Hub"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 15
title.TextXAlignment = Enum.TextXAlignment.Left

local closeBtn = Instance.new("TextButton", titleBar)
closeBtn.Size = UDim2.new(0, 26, 0, 26)
closeBtn.Position = UDim2.new(1, -32, 0, 5)
closeBtn.BackgroundColor3 = Color3.fromRGB(220, 40, 40)
closeBtn.BackgroundTransparency = 0.2
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 13
closeBtn.ZIndex = 5
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)

local dragging, dragStart, startPos
titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
    end
end)

titleBar.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

local scrollPage = Instance.new("ScrollingFrame", mainFrame)
scrollPage.Size = UDim2.new(1, -20, 1, -46)
scrollPage.Position = UDim2.new(0, 10, 0, 40)
scrollPage.BackgroundTransparency = 1
scrollPage.CanvasSize = UDim2.new(0, 0, 0, 180)
scrollPage.ScrollBarThickness = 4

local grid = Instance.new("UIGridLayout", scrollPage)
grid.CellSize = UDim2.new(0, 96, 0, 46)
grid.CellPadding = UDim2.new(0, 8, 0, 8)
grid.SortOrder = Enum.SortOrder.LayoutOrder

local function createSquareButton(parent, text, bgColor, order)
    local btn = Instance.new("TextButton", parent)
    btn.BackgroundColor3 = bgColor or Color3.fromRGB(35, 35, 35)
    btn.BackgroundTransparency = 0.3
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 10
    btn.TextWrapped = true
    btn.LayoutOrder = order
    btn.ZIndex = 4
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
    return btn
end

local deleteLagBtn         = createSquareButton(scrollPage, "Delete\nthe lag", Color3.fromRGB(45, 45, 45), 1)
local killBtn              = createSquareButton(scrollPage, "Reset\nHP", Color3.fromRGB(220, 40, 40), 2)
local speedBtn             = createSquareButton(scrollPage, "Speed:\nON", Color3.fromRGB(0, 180, 130), 3)
local unlockExpressionsBtn = createSquareButton(scrollPage, "Unlock free expressions", Color3.fromRGB(45, 45, 45), 4)
local sideDashBtn          = createSquareButton(scrollPage, "Side Dash", Color3.fromRGB(45, 45, 45), 5)
local autoBlockBtn         = createSquareButton(scrollPage, "Auto Block:\nOFF", Color3.fromRGB(220, 40, 40), 6)
local silentAimBtn         = createSquareButton(scrollPage, "Aimbot &\nSilent Aim", Color3.fromRGB(45, 45, 45), 7)
local infiniteDashBtn      = createSquareButton(scrollPage, "Infinite\nDash", Color3.fromRGB(45, 45, 45), 8)
local loopDashBtn          = createSquareButton(scrollPage, "Loop Dash", Color3.fromRGB(45, 45, 45), 9)

-- برمجة زر Speed
local isSpeedActive = true
speedBtn.Activated:Connect(function()
    isSpeedActive = not isSpeedActive
    if isSpeedActive then
        speedBtn.Text = "Speed:\nON"
        speedBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 130)
    else
        speedBtn.Text = "Speed:\nOFF"
        speedBtn.BackgroundColor3 = Color3.fromRGB(220, 40, 40)
        if player.Character and player.Character:FindFirstChild("Humanoid") then
            player.Character.Humanoid.WalkSpeed = 16
        end
    end
end)

RunService.RenderStepped:Connect(function()
    if isSpeedActive and player.Character and player.Character:FindFirstChild("Humanoid") then
        player.Character.Humanoid.WalkSpeed = 25
    end
end)

-- برمجة زر Auto Block
local AutoBlockEnabled = false
local CloseRangeDistance = 14
local LongRangeDistance = 35
local IsBlockingActive = false

local CloseRangeAnimations = {
    "rbxassetid://16552234590", "rbxassetid://17889290569", "rbxassetid://17889461810",
    "rbxassetid://17889458563", "rbxassetid://17889471098", "rbxassetid://16515448089",
    "rbxassetid://16515520431", "rbxassetid://16515503507", "rbxassetid://15162694192",
    "rbxassetid://15240176873", "rbxassetid://15240216931", "rbxassetid://15259161390",
    "rbxassetid://14136436157", "rbxassetid://14001963401", "rbxassetid://13997092940",
    "rbxassetid://14004222985", "rbxassetid://13378708199", "rbxassetid://13378751717",
    "rbxassetid://13390230973", "rbxassetid://13295936866", "rbxassetid://13295919399",
    "rbxassetid://13296577783", "rbxassetid://13491635433", "rbxassetid://13294471966",
    "rbxassetid://13532604085", "rbxassetid://13532600125", "rbxassetid://13532562418",
    "rbxassetid://10469643643", "rbxassetid://10469630950", "rbxassetid://10469639222",
    "rbxassetid://10469493270", "rbxassetid://10479335397", "rbxassetid://17325537719",
    "rbxassetid://17325522388", "rbxassetid://17325510002", "rbxassetid://17325513870",
    "rbxassetid://13380255751", "rbxassetid://17857788598", "rbxassetid://17799224866",
    "rbxassetid://10470104242", "rbxassetid://10503381238", "rbxassetid://18464351556",
    "rbxassetid://10466974800", "rbxassetid://10468665991", "rbxassetid://12509505723",
    "rbxassetid://18179181663", "rbxassetid://17857880283", "rbxassetid://12534735382",
    "rbxassetid://12296882427", "rbxassetid://12272894215", "rbxassetid://15290930205",
    "rbxassetid://16431491215", "rbxassetid://16515850153", "rbxassetid://16139402582",
    "rbxassetid://13362587853", "rbxassetid://16139108718", "rbxassetid://14046756619",
    "rbxassetid://134775406437626", "rbxassetid://104895379416342", "rbxassetid://100059874351664",
    "rbxassetid://123005629431309", "rbxassetid://98542310119798", "rbxassetid://77509627104305",
    "rbxassetid://113166426814229", "rbxassetid://13376869471", "rbxassetid://15295895753",
    "rbxassetid://13370310513", "rbxassetid://125955606488863"
}

local LongRangeAnimations = {
    "rbxassetid://10479335397", "rbxassetid://10468665991", "rbxassetid://12684185971",
    "rbxassetid://12509505723", "rbxassetid://12684390285", "rbxassetid://17275150809",
    "rbxassetid://131820095363270", "rbxassetid://13362587853", "rbxassetid://14046756619",
    "rbxassetid://15295895753", "rbxassetid://15290930205", "rbxassetid://13380255751"
}

local function IsPlayingAnimation(humanoid, animationList)
    if not humanoid then return false end
    for _, track in ipairs(humanoid:GetPlayingAnimationTracks()) do
        if table.find(animationList, track.Animation.AnimationId) then
            return true
        end
    end
    return false
end

local function StartBlock()
    local char = player.Character
    if char and char:FindFirstChild("Communicate") then
        char.Communicate:FireServer({ Goal = "KeyPress", Key = Enum.KeyCode.F })
    end
end

local function StopBlock()
    local char = player.Character
    if char and char:FindFirstChild("Communicate") then
        char.Communicate:FireServer({ Goal = "KeyRelease", Key = Enum.KeyCode.F })
    end
end

RunService.Heartbeat:Connect(function()
    if not AutoBlockEnabled then return end

    local character = player.Character
    if not character or not character:FindFirstChild("HumanoidRootPart") then return end
    local myPosition = character.HumanoidRootPart.Position

    local shouldBlock = false

    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= player then
            local targetChar = p.Character
            if targetChar and targetChar:FindFirstChild("HumanoidRootPart") and targetChar:FindFirstChildOfClass("Humanoid") then
                local distance = (myPosition - targetChar.HumanoidRootPart.Position).Magnitude
                local targetHumanoid = targetChar:FindFirstChildOfClass("Humanoid")

                if (distance <= CloseRangeDistance and IsPlayingAnimation(targetHumanoid, CloseRangeAnimations)) or
                   (distance <= LongRangeDistance and IsPlayingAnimation(targetHumanoid, LongRangeAnimations)) then
                    shouldBlock = true
                    break
                end
            end
        end
    end

    if shouldBlock then
        if not IsBlockingActive then
            StartBlock()
            IsBlockingActive = true
        end
    else
        if IsBlockingActive then
            StopBlock()
            IsBlockingActive = false
        end
    end
end)

autoBlockBtn.Activated:Connect(function()
    AutoBlockEnabled = not AutoBlockEnabled
    if AutoBlockEnabled then
        autoBlockBtn.Text = "Auto Block:\nON"
        autoBlockBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 130)
    else
        autoBlockBtn.Text = "Auto Block:\nOFF"
        autoBlockBtn.BackgroundColor3 = Color3.fromRGB(220, 40, 40)
        if IsBlockingActive then
            StopBlock()
            IsBlockingActive = false
        end
    end
end)

-- بقية الأزرار
deleteLagBtn.Activated:Connect(function()
    pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/marianscriptKing/SUPER-MAX.lau/main/SUPER%20MAX%20PERFORMANCE"))() end)
end)

killBtn.Activated:Connect(function()
    if player.Character and player.Character:FindFirstChild("Humanoid") then
        player.Character.Humanoid.Health = 0
    end
end)

unlockExpressionsBtn.Activated:Connect(function()
    pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/M11NEGERO/Emote-Extra-X2-Script-/refs/heads/main/Emote%20Extra%20X2%20Script"))() end)
end)

sideDashBtn.Activated:Connect(function()
    pcall(function() loadstring(game:HttpGet("https://api.luarmor.net/files/v3/loaders/54d6b993fe3a4c1f5c3e375eba35e5ec.lua"))() end)
end)

silentAimBtn.Activated:Connect(function()
    pcall(function() loadstring(game:HttpGet("https://rawscripts.net/raw/The-Strongest-Battlegrounds-Tsb-Op-Silent-And-LockOn-44541"))() end)
end)

infiniteDashBtn.Activated:Connect(function()
    pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/truly1ndonly/made-this-script-enjoy-teehee/refs/heads/main/TSB%20Infinite%20Dash"))() end)
end)

loopDashBtn.Activated:Connect(function()
    pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/au7863286-cpu/Katy-Hub/main/loop%20dash%20me%20.md"))() end)
end)

closeBtn.Activated:Connect(function()
    mainFrame.Visible = false
    openBtn.Visible = true
end)

openBtn.Activated:Connect(function()
    mainFrame.Visible = true
    openBtn.Visible = false
end)
