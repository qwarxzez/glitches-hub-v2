local Players = game:GetService("Players")
local plr = Players.LocalPlayer
local cg = game:GetService("CoreGui")
local folder = Instance.new("Folder")
folder.Name, folder.Parent = "myesp", cg

local function createESP(char)
    local hum = char:WaitForChild("Humanoid")
    if not hum then return end
    local hl = Instance.new("Highlight")
    hl.Name = "ESP_Player"
    hl.FillColor, hl.FillTransparency = Color3.fromRGB(255, 50, 50), 0.5
    hl.OutlineColor, hl.OutlineTransparency = Color3.fromRGB(255, 255, 255), 0
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.Adornee, hl.Parent = char, folder
end

local function setupPlayer(player)
    if player == plr then return end
    if player.Character then createESP(player.Character) end
    player.CharacterAdded:Connect(createESP)
    player.CharacterRemoving:Connect(function(oldChar)
        local oldHL = folder:FindFirstChild("ESP_Player")
        if oldHL and oldHL.Adornee == oldChar then oldHL:Destroy() end
    end)
end

for _, player in ipairs(Players:GetPlayers()) do setupPlayer(player) end
Players.PlayerAdded:Connect(setupPlayer)
