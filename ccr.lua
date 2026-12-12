local plr = game:GetService("Players").LocalPlayer
local cg = game:GetService("CoreGui")
local ts = game:GetService("TweenService")
local uis = game:GetService("UserInputService")
local activeTween = nil

local function clipThroughWall()
    local char = plr.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    local rayParams = RaycastParams.new()
    rayParams.FilterType = Enum.RaycastFilterType.Exclude
    rayParams.FilterDescendantsInstances = {plr.Character}
    rayParams.IgnoreWater = true

    local origin = hrp.Position
    local direction = hrp.CFrame.LookVector * 100
    local result = workspace:Raycast(origin, direction, rayParams)
    if not result then return end

    local stepSize = 3
    local maxSteps = 200

    for i = 1, maxSteps do
        if not activeTween then break end
        local stepTarget = hrp.Position + direction.Unit * stepSize
        activeTween = ts:Create(hrp, TweenInfo.new(0.05), {CFrame = CFrame.new(stepTarget)})
        activeTween:Play()
        activeTween.Completed:Wait()
        local check = workspace:Raycast(hrp.Position, direction.Unit * 0.5, rayParams)
        if not check then break end
        task.wait(0.01)
    end
    activeTween = nil
end

local function startClip()
    if activeTween then
        activeTween:Cancel()
        activeTween = nil
    end
    clipThroughWall()
end

local function createUI()
    local old = cg:FindFirstChild("ClipGui")
    if old then old:Destroy() end
    local gui = Instance.new("ScreenGui")
    gui.Name = "ClipGui"
    gui.ResetOnSpawn = false
    gui.Parent = cg

    local button = Instance.new("TextButton")
    button.Size = UDim2.fromOffset(40, 40)
    button.Position = UDim2.new(0.05, 0, 0.15, 0)
    button.BackgroundColor3 = Color3.fromRGB(70, 70, 75)
    button.BackgroundTransparency = 0.7
    button.Text = "C"
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 14
    button.Parent = gui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = button
    button.MouseButton1Click:Connect(startClip)
end
createUI()

uis.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if uis:GetFocusedTextBox() then return end
    if input.KeyCode == Enum.KeyCode.Q then startClip() end
end)
getgenv().startClip = startClip
