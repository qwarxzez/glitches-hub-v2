local plr = game:GetService("Players").LocalPlayer
local cg = game:GetService("CoreGui")
local uis = game:GetService("UserInputService")
local isRunning, isAutoJump = false, false

local function doHighJump()
    if isRunning then return end
    isRunning = true
    local char = plr.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then isRunning = false return end
    task.wait(0.05)
    local currentVel = hrp.AssemblyLinearVelocity
    hrp.AssemblyLinearVelocity = Vector3.new(currentVel.X, 65, currentVel.Z)
    isRunning = false
end

uis.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if isAutoJump and input.KeyCode == Enum.KeyCode.Space then doHighJump() end
end)
if plr.Character then
    local hum = plr.Character:WaitForChild("Humanoid")
    hum.Jumping:Connect(function() if isAutoJump then doHighJump() end end)
end
plr.CharacterAdded:Connect(function(char)
    local hum = char:WaitForChild("Humanoid")
    hum.Jumping:Connect(function() if isAutoJump then doHighJump() end end)
end)

local gui = Instance.new("ScreenGui")
gui.Name, gui.ResetOnSpawn, gui.Parent = "HighJumpMacro", false, cg
local btn = Instance.new("TextButton")
btn.Size, btn.Position = UDim2.fromOffset(45, 45), UDim2.new(0.75, 0, 0.6, 0)
btn.AnchorPoint, btn.BackgroundColor3, btn.BackgroundTransparency = Vector2.new(0.5, 0.5), Color3.fromRGB(70, 70, 75), 0.7
btn.Text, btn.TextColor3, btn.Font, btn.TextSize, btn.Parent = "HJ", Color3.new(1, 1, 1), Enum.Font.GothamBold, 12, gui
local corner = Instance.new("UICorner")
corner.CornerRadius, corner.Parent = UDim.new(0, 10), btn
btn.MouseButton1Click:Connect(function()
    isAutoJump = not isAutoJump
    btn.BackgroundColor3 = isAutoJump and Color3.fromRGB(60, 200, 110) or Color3.fromRGB(70, 70, 75)
    btn.BackgroundTransparency = isAutoJump and 0.3 or 0.7
end)
