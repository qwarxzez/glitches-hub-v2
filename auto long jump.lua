local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local plr = Players.LocalPlayer

local enabled = false
local mode = "Blatant"
local lastJump = 0
local activeJump = nil
local legitWarmup = nil

local SCAN_DISTANCE = 1000
local CORRECTION_STRENGTH = 25
local SPEED_MARGIN = 1.05

local distOptions = {20, 40, 60, 80, 100, 120}
local distIndex = 1
local maxLegitDist = distOptions[distIndex]

local gui = Instance.new("ScreenGui")
gui.Name = "AutoLongJump"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = plr:WaitForChild("PlayerGui")

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0, 70, 0, 50)
btn.Position = UDim2.new(1, -85, 0.4, 0)
btn.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
btn.TextColor3 = Color3.new(1, 1, 1)
btn.Font = Enum.Font.SourceSansBold
btn.TextScaled = true
btn.Text = "LJ OFF"
btn.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = btn

local btnMode = Instance.new("TextButton")
btnMode.Size = UDim2.new(0, 70, 0, 50)
btnMode.Position = UDim2.new(1, -85, 0.4, 0) + UDim2.new(0, 0, 0, 60)
btnMode.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
btnMode.TextColor3 = Color3.new(1, 1, 1)
btnMode.Font = Enum.Font.SourceSansBold
btnMode.TextScaled = true
btnMode.Text = "BLATANT"
btnMode.Parent = gui

local cornerMode = Instance.new("UICorner")
cornerMode.CornerRadius = UDim.new(0, 10)
cornerMode.Parent = btnMode

local btnDist = Instance.new("TextButton")
btnDist.Size = UDim2.new(0, 70, 0, 50)
btnDist.Position = UDim2.new(1, -85, 0.4, 0) + UDim2.new(0, 0, 0, 120)
btnDist.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
btnDist.TextColor3 = Color3.new(1, 1, 1)
btnDist.Font = Enum.Font.SourceSansBold
btnDist.TextScaled = true
btnDist.Text = "D:" .. maxLegitDist
btnDist.Parent = gui

local cornerDist = Instance.new("UICorner")
cornerDist.CornerRadius = UDim.new(0, 10)
cornerDist.Parent = btnDist

btn.MouseButton1Click:Connect(function()
    enabled = not enabled
    if enabled then
        btn.Text = "LJ ON"
        btn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    else
        btn.Text = "LJ OFF"
        btn.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
        activeJump = nil
        legitWarmup = nil
    end
end)

btnMode.MouseButton1Click:Connect(function()
    if mode == "Blatant" then
        mode = "Legit"
        btnMode.Text = "LEGIT"
        btnMode.BackgroundColor3 = Color3.fromRGB(50, 120, 200)
    else
        mode = "Blatant"
        btnMode.Text = "BLATANT"
        btnMode.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
    end
end)

btnDist.MouseButton1Click:Connect(function()
    distIndex = distIndex + 1
    if distIndex > #distOptions then distIndex = 1 end
    maxLegitDist = distOptions[distIndex]
    btnDist.Text = "D:" .. maxLegitDist
end)

local function getFlatDir(look)
    local flat = Vector3.new(look.X, 0, look.Z)
    if flat.Magnitude < 0.01 then return Vector3.new(0, 0, -1) end
    return flat.Unit
end

local function findNextPlatform(hrp, dir)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {plr.Character}

    local down = Vector3.new(0, -200, 0)
    local baseHit = workspace:Raycast(hrp.Position, down, params)
    if not baseHit then return nil end
    local baseY = baseHit.Position.Y

    local edgeDist = nil
    for d = 1, SCAN_DISTANCE do
        local probe = hrp.Position + dir * d
        local hit = workspace:Raycast(probe, down, params)
        if not hit or hit.Position.Y < baseY - 10 then
            edgeDist = d
            break
        end
    end
    if not edgeDist then return nil end

    for d = edgeDist + 1, edgeDist + SCAN_DISTANCE do
        local probe = hrp.Position + dir * d
        local hit = workspace:Raycast(probe, down, params)
        if hit and hit.Position.Y >= baseY - 10 then
            return d - edgeDist, hit.Position.Y - baseY, hit.Position
        end
    end
    return nil
end

local function computeFlightTime(jumpPower, gravity, heightDiff)
    local a = -0.5 * gravity
    local b = jumpPower
    local c = -heightDiff
    local disc = b * b - 4 * a * c
    if disc < 0 then return nil end
    local t1 = (-b + math.sqrt(disc)) / (2 * a)
    local t2 = (-b - math.sqrt(disc)) / (2 * a)
    local t = math.max(t1, t2)
    if t <= 0 then return nil end
    return t
end

local function performJump(hrp, hum, dir, dist, heightDiff, targetPos)
    local gravity = workspace.Gravity
    local jumpPower = hum.JumpPower or 50
    if not hum.UseJumpPower then
        jumpPower = math.sqrt(2 * gravity * (hum.JumpHeight or 7.2))
    end
    local flightTime = computeFlightTime(jumpPower, gravity, heightDiff)
    if not flightTime then return end

    local speed = (dist / flightTime) * SPEED_MARGIN
    hrp.AssemblyLinearVelocity = dir * speed + Vector3.new(0, jumpPower, 0)
    hum:ChangeState(Enum.HumanoidStateType.Jumping)

    activeJump = {
        startTime = tick(),
        flightTime = flightTime,
        targetPos = targetPos
    }
    lastJump = tick()
end

UserInputService.JumpRequest:Connect(function()
    if not enabled then return end

    local char = plr.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not (hrp and hum) then return end

    if hum:GetState() ~= Enum.HumanoidStateType.Running then return end

    local now = tick()
    if now - lastJump < 1.0 then return end

    local cam = workspace.CurrentCamera
    if not cam then return end
    local dir = getFlatDir(cam.CFrame.LookVector)

    local dist, heightDiff, targetPos = findNextPlatform(hrp, dir)
    if not dist then return end

    if mode == "Blatant" then
        performJump(hrp, hum, dir, dist, heightDiff, targetPos)
    else
        if legitWarmup then return end
        legitWarmup = {
            startTime = now,
            hrp = hrp,
            hum = hum,
            dir = dir,
            dist = dist,
            heightDiff = heightDiff,
            targetPos = targetPos,
            speed = 28
        }
    end
end)

RunService.Heartbeat:Connect(function(dt)
    if not enabled then return end

    if legitWarmup then
        local w = legitWarmup
        local elapsed = tick() - w.startTime
        local char = plr.Character
        if not char or not w.hrp or not w.hrp.Parent then
            legitWarmup = nil
            return
        end

        local targetSpeed = math.min(w.speed, 16 + elapsed * 30)
        if w.dist <= maxLegitDist then
            w.hum.WalkSpeed = targetSpeed
        else
            w.hum.WalkSpeed = 16
        end

        w.hrp.AssemblyLinearVelocity = Vector3.new(
            w.dir.X * w.hum.WalkSpeed,
            w.hrp.AssemblyLinearVelocity.Y,
            w.dir.Z * w.hum.WalkSpeed
        )

        if elapsed >= 0.5 then
            w.hum.WalkSpeed = 16
            performJump(w.hrp, w.hum, w.dir, w.dist, w.heightDiff, w.targetPos)
            legitWarmup = nil
        end
        return
    end

    if not activeJump then return end

    local char = plr.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not (hrp and hum) then return end

    local state = hum:GetState()
    local jump = activeJump
    local elapsed = tick() - jump.startTime

    if elapsed > jump.flightTime + 0.3 or state == Enum.HumanoidStateType.Landed then
        activeJump = nil
        return
    end

    local toTarget = jump.targetPos - hrp.Position
    local flatTo = Vector3.new(toTarget.X, 0, toTarget.Z)
    local remainingTime = math.max(jump.flightTime - elapsed, 0.05)
    local neededVel = flatTo / remainingTime
    local currentVel = hrp.AssemblyLinearVelocity
    local corrected = Vector3.new(neededVel.X, currentVel.Y, neededVel.Z)
    hrp.AssemblyLinearVelocity = currentVel:Lerp(corrected, math.clamp(dt * CORRECTION_STRENGTH, 0, 0.7))
end)
