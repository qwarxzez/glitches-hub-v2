local Players = game:GetService("Players")
local rs = game:GetService("RunService")
local camera = workspace.CurrentCamera
local plr = Players.LocalPlayer
local config = { FlickAngle = 45, JumpCooldown = 0.3 }
local enabled, lastJumpTime, isFlicking = false, 0, false

local function doFlickAndJump()
    if not isFlicking then
        isFlicking = true
        local startCFrame = camera.CFrame
        camera.CFrame = startCFrame * CFrame.Angles(0, math.rad(config.FlickAngle), 0)
        task.delay(0.05, function()
            if camera then camera.CFrame = startCFrame end
            task.wait(0.05)
            isFlicking = false
        end)
    end
    local currentTime = tick()
    if currentTime - lastJumpTime >= config.JumpCooldown then
        local char = plr.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping); lastJumpTime = currentTime end
    end
end

rs.Heartbeat:Connect(function() if enabled then doFlickAndJump() end end)

local gui = Instance.new("ScreenGui")
gui.Name = "WallhopHelper"
gui.ResetOnSpawn = false
gui.Parent = plr:WaitForChild("PlayerGui")
local flickBtn = Instance.new("TextButton")
flickBtn.Size = UDim2.fromOffset(40, 40)
flickBtn.Position = UDim2.new(0.05, 0, 0.35, 0)
flickBtn.BackgroundColor3, flickBtn.BackgroundTransparency = Color3.fromRGB(70, 70, 75), 0.7
flickBtn.TextSize, flickBtn.Text = 14, "W"
flickBtn.TextColor3, flickBtn.Font = Color3.new(1, 1, 1), Enum.Font.GothamBold
flickBtn.Parent = gui
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = flickBtn
flickBtn.MouseButton1Click:Connect(function()
    enabled = not enabled
    flickBtn.BackgroundColor3 = enabled and Color3.fromRGB(60, 200, 110) or Color3.fromRGB(70, 70, 75)
    flickBtn.BackgroundTransparency = enabled and 0.3 or 0.7
end)
