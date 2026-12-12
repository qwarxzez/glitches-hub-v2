local vim = game:GetService("VirtualInputManager")
local plr = game:GetService("Players").LocalPlayer
local cg = game:GetService("CoreGui")
local uis = game:GetService("UserInputService")

local isSpeed = false

local function toggleSpeed()
    isSpeed = not isSpeed
    local char = plr.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.WalkSpeed = isSpeed and 60 or 16
    end
end

local gui = Instance.new("ScreenGui")
gui.Name = "SpeedMacro"
gui.ResetOnSpawn = false
gui.Parent = cg

local btn = Instance.new("TextButton")
btn.Size = UDim2.fromOffset(40, 40)
btn.Position = UDim2.new(0.05, 0, 0.25, 0)
btn.BackgroundColor3 = Color3.fromRGB(70, 70, 75)
btn.BackgroundTransparency = 0.7
btn.Text = "S"
btn.TextColor3 = Color3.new(1, 1, 1)
btn.Font = Enum.Font.GothamBold
btn.TextSize = 14
btn.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = btn

btn.MouseButton1Click:Connect(function()
    toggleSpeed()
    btn.BackgroundColor3 = isSpeed and Color3.fromRGB(60, 200, 110) or Color3.fromRGB(70, 70, 75)
end)
