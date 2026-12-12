local plr = game:GetService("Players").LocalPlayer
local runs = game:GetService("RunService")
local uis = game:GetService("UserInputService")
local cg = game:GetService("CoreGui")
local button = nil
local cfg = { Enabled = false, GlideSpeed = 5, FallSpeed = 13, CheckDistance = 10 }
local activeVelocity = nil

local function createVelocity(hrp)
    local attachment = hrp:FindFirstChild("RootAttachment")
    if not attachment then attachment = Instance.new("Attachment"); attachment.Name = "RootAttachment"; attachment.Parent = hrp end
    local lv = Instance.new("LinearVelocity")
    lv.Attachment0, lv.MaxForce, lv.VectorVelocity, lv.Parent = attachment, 50000, Vector3.zero, hrp
    return lv
end

local function createUI()
    local old = cg:FindFirstChild("GlideGui")
    if old then old:Destroy() end
    local gui = Instance.new("ScreenGui")
    gui.Name, gui.ResetOnSpawn, gui.Parent = "GlideGui", false, cg
    button = Instance.new("TextButton")
    button.Size, button.Position = UDim2.fromOffset(40, 40), UDim2.new(0.05, 0, 0.25, 0)
    button.BackgroundColor3, button.BackgroundTransparency = Color3.fromRGB(70, 70, 75), 0.7
    button.Text, button.TextColor3 = "G", Color3.new(1, 1, 1)
    button.Font, button.TextSize, button.Parent = Enum.Font.GothamBold, 14, gui
    local corner = Instance.new("UICorner")
    corner.CornerRadius, corner.Parent = UDim.new(0, 10), button
    button.MouseButton1Click:Connect(function()
        cfg.Enabled = not cfg.Enabled
        button.BackgroundColor3 = cfg.Enabled and Color3.fromRGB(60, 200, 110) or Color3.fromRGB(70, 70, 75)
    end)
end
createUI()

runs.Heartbeat:Connect(function()
    if not cfg.Enabled then if activeVelocity then activeVelocity:Destroy(); activeVelocity = nil end return end
    local char = plr.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local rp = RaycastParams.new()
    rp.FilterType, rp.FilterDescendantsInstances, rp.IgnoreWater = Enum.RaycastFilterType.Exclude, {char}, true
    local result = workspace:Raycast(hrp.Position, hrp.CFrame.LookVector * cfg.CheckDistance, rp)
    if result then
        if not activeVelocity then activeVelocity = createVelocity(hrp) end
        local wallDirection = result.Normal:Cross(Vector3.yAxis).Unit
        if wallDirection.Magnitude ~= wallDirection.Magnitude then return end
        local velocity = (wallDirection * cfg.GlideSpeed) + Vector3.new(0, cfg.FallSpeed, 0)
        if velocity.Magnitude > 50 then velocity = velocity.Unit * 50 end
        activeVelocity.VectorVelocity = velocity
    else if activeVelocity then activeVelocity:Destroy(); activeVelocity = nil end end
end)
uis.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if uis:GetFocusedTextBox() then return end
    if input.KeyCode == Enum.KeyCode.G then
        cfg.Enabled = not cfg.Enabled
        if button then button.BackgroundColor3 = cfg.Enabled and Color3.fromRGB(60, 200, 110) or Color3.fromRGB(70, 70, 75) end
    end
end)
plr.CharacterAdded:Connect(function() if activeVelocity then activeVelocity:Destroy(); activeVelocity = nil end end)
