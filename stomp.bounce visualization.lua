local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer

local FREEZE_TIME = 0.3
local COOLDOWN = 0.4

local COLOR_ON = Color3.fromRGB(60, 200, 110)
local COLOR_OFF = Color3.fromRGB(70, 70, 75)

local enabled = false
local busy = false
local lastUsed = 0
local comboCount = 0
local wasDiving = false
local lastJumpTime = 0

local oldGui = CoreGui:FindFirstChild("LagJumpToggle")
if oldGui then oldGui:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "LagJumpToggle"
gui.ResetOnSpawn = false
gui.Parent = CoreGui

local button = Instance.new("TextButton")
button.Name = "Toggle"
button.AnchorPoint = Vector2.new(0.5, 0.5)
button.Position = UDim2.new(0.85, 0, 0.3, 0) 
button.Size = UDim2.fromOffset(45, 45)
button.BackgroundColor3 = COLOR_OFF
button.BackgroundTransparency = 0.25
button.AutoButtonColor = false
button.Active = true
button.Font = Enum.Font.GothamBold
button.TextSize = 10
button.TextColor3 = Color3.new(1, 1, 1)
button.Text = "DIVE\nOFF"
button.Parent = gui

task.spawn(function()
    task.wait(1)
    local touchGui = player.PlayerGui:FindFirstChild("TouchGui")
    if touchGui then
        local touchFrame = touchGui:FindFirstChild("TouchControlFrame")
        if touchFrame then
            for _, obj in pairs(touchFrame:GetDescendants()) do
                if obj:IsA("ImageButton") and (obj.Name:lower():find("slide") or obj.Name:lower():find("dive")) then
                    button.Position = obj.Position - UDim2.new(0, 0, 0, 60)
                    break
                end
            end
        end
    end
end)

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = button

local stroke = Instance.new("UIStroke")
stroke.Thickness = 1.5
stroke.Color = Color3.fromRGB(0, 0, 0)
stroke.Transparency = 0.5
stroke.Parent = button

local function setEnabled(state)
    enabled = state
    button.Text = state and "DIVE\nON" or "DIVE\nOFF"
    TweenService:Create(button, TweenInfo.new(0.15), {
        BackgroundColor3 = state and COLOR_ON or COLOR_OFF,
    }):Play()
end

local function lagJump()
    if busy or os.clock() - lastUsed < COOLDOWN then return end

    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not (humanoid and root) or humanoid.Health <= 0 then return end

    busy = true
    lastUsed = os.clock()
    
    local resetTime = 1.5 
    if comboCount >= 4 then resetTime = 0.8
    elseif comboCount >= 3 then resetTime = 1.1
    elseif comboCount >= 2 then resetTime = 1.3 end
    
    if os.clock() - lastJumpTime > resetTime then comboCount = 0 end
    lastJumpTime = os.clock()
    comboCount = comboCount + 1
    
    local targetHeight = 12
    if comboCount <= 5 then targetHeight = 12 + ((comboCount - 1) * 2)
    else targetHeight = 20 + (comboCount - 5) end
    if targetHeight > 24 then targetHeight = 24 end

    local freezeEnds = os.clock() + FREEZE_TIME
    local launch = math.sqrt(2 * workspace.Gravity * targetHeight)
    
    local connection
    connection = RunService.Heartbeat:Connect(function()
        if not root.Parent or humanoid.Health <= 0 then
            connection:Disconnect()
            busy = false
            return
        end
        if os.clock() < freezeEnds then
            humanoid:ChangeState(Enum.HumanoidStateType.Freefall)
            root.Velocity = Vector3.zero
            root.AssemblyLinearVelocity = Vector3.zero
            return
        end
        connection:Disconnect()
        local v = root.Velocity
        local launchVector = Vector3.new(v.X, launch, v.Z)
        root.Velocity = launchVector
        root.AssemblyLinearVelocity = launchVector
        humanoid:ChangeState(Enum.HumanoidStateType.Freefall)
        busy = false
    end)
end

button.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        setEnabled(not enabled)
    end
end)

local function setupCharacter(char)
    local humanoid = char:WaitForChild("Humanoid")
    local root = char:WaitForChild("HumanoidRootPart")
    
    RunService.Heartbeat:Connect(function()
        if not enabled or not root or not humanoid then return end
        if humanoid.FloorMaterial == Enum.Material.Air and root.Velocity.Y < -5 then
            wasDiving = true
        end
    end)

    humanoid.StateChanged:Connect(function(oldState, newState)
        if not enabled then return end
        if (oldState == Enum.HumanoidStateType.Freefall or oldState == Enum.HumanoidStateType.Jumping) 
        and (newState == Enum.HumanoidStateType.Landed or newState == Enum.HumanoidStateType.Running) then
            if wasDiving then
                lagJump()
                wasDiving = false
            end
        end
    end)
end

if player.Character then setupCharacter(player.Character) end
player.CharacterAdded:Connect(setupCharacter)
