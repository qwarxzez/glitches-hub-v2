local vim = game:GetService("VirtualInputManager")
local plr = game:GetService("Players").LocalPlayer
local cg = game:GetService("CoreGui")

local isRunning = false

local function pressKey(key)
    vim:SendKeyEvent(true, key, false, game)
    task.wait(0.05)
    vim:SendKeyEvent(false, key, false, game)
end

local function doStompBounce()
    if isRunning then return end
    isRunning = true

    local char = plr.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    if not hrp or not hum then
        isRunning = false
        return
    end

    local predict_offset = 0.35

    if hum.FloorMaterial ~= Enum.Material.Air then
        pressKey(Enum.KeyCode.Space)
        task.wait(0.1)
    else
        isRunning = true
    end

    local startTime = tick()

    while hrp.AssemblyLinearVelocity.Y <= 0 do
        task.wait(0.01)
        if tick() - startTime > 1 then
            isRunning = false
            return
        end
    end

    local currentVelocity = hrp.AssemblyLinearVelocity.Y
    local gravity = workspace.Gravity
    local timeToPeak = currentVelocity / gravity

    local waitTime = timeToPeak - predict_offset
    if waitTime > 0 then
        task.wait(waitTime)
    end

    pressKey(Enum.KeyCode.Q)
    pressKey(Enum.KeyCode.E)

    isRunning = false
end

local gui = Instance.new("ScreenGui")
gui.Name = "SBMacro"
gui.ResetOnSpawn = false
gui.Parent = cg

local btn = Instance.new("TextButton")
btn.Size = UDim2.fromOffset(40, 40)
btn.Position = UDim2.new(0.05, 0, 0.45, 0)
btn.BackgroundColor3 = Color3.fromRGB(70, 70, 75)
btn.BackgroundTransparency = 0.7
btn.Text = "SB"
btn.TextColor3 = Color3.new(1, 1, 1)
btn.Font = Enum.Font.GothamBold
btn.TextSize = 14
btn.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = btn

btn.MouseButton1Click:Connect(function()
    doStompBounce()
end)
