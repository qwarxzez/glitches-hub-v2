local plr = game:GetService("Players").LocalPlayer
local cg = game:GetService("CoreGui")
local rs = game:GetService("RunService")

local lastFlick = 0
local isAutoFlick = false

local function checkTrussAndFlick()
    local char = plr.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    if not hrp or not hum or hum.Health <= 0 then return end

    if tick() - lastFlick < 0.5 then return end

    local rayParams = RaycastParams.new()
    rayParams.FilterType = Enum.RaycastFilterType.Exclude
    rayParams.FilterDescendantsInstances = {char}

    local rayResult = workspace:Raycast(hrp.Position, Vector3.new(0, -5, 0), rayParams)

    if rayResult and rayResult.Instance then
        local hitPart = rayResult.Instance
        if hitPart:IsA("TrussPart") or hitPart.Name:lower():find("truss") or hitPart.Name:lower():find("ladder") then

            local currentVel = hrp.AssemblyLinearVelocity
            local lookDir = hrp.CFrame.LookVector

            local flickUp = 55
            local flickForward = 10

            hrp.AssemblyLinearVelocity = Vector3.new(
                currentVel.X + (lookDir.X * flickForward),
                flickUp,
                currentVel.Z + (lookDir.Z * flickForward)
            )
            
            lastFlick = tick()
        end
    end
end

rs.Heartbeat:Connect(function()
    if isAutoFlick then
        checkTrussAndFlick()
    end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "TrussFlickMacro"
gui.ResetOnSpawn = false
gui.Parent = cg

local btn = Instance.new("TextButton")
btn.Size = UDim2.fromOffset(45, 45)
btn.Position = UDim2.new(0.82, 0, 0.45, 0) 
btn.AnchorPoint = Vector2.new(0.5, 0.5)
btn.BackgroundColor3 = Color3.fromRGB(70, 70, 75)
btn.BackgroundTransparency = 0.7
btn.Text = "TF"
btn.TextColor3 = Color3.new(1, 1, 1)
btn.Font = Enum.Font.GothamBold
btn.TextSize = 12
btn.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = btn

btn.MouseButton1Click:Connect(function()
    isAutoFlick = not isAutoFlick
    if isAutoFlick then
        btn.BackgroundColor3 = Color3.fromRGB(60, 200, 110)
        btn.BackgroundTransparency = 0.3
    else
        btn.BackgroundColor3 = Color3.fromRGB(70, 70, 75)
        btn.BackgroundTransparency = 0.7
    end
end)
