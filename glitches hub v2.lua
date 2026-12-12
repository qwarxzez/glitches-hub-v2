local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()

local Window = WindUI:CreateWindow({
    Title = "Glitches Thingy",
    Author = "by Silent (Chaz)",
    Folder = "GlitchesThingy",
    Icon = "zap",
    Theme = "Dark",
    Size = UDim2.fromOffset(580, 460),
})

local Tab1 = Window:Tab({ Title = "Roblox Glitches", Icon = "layout-grid" })

Tab1:Button({
    Title = "CCR (Corner Clip Revival)",
    Desc = "revival of corner clip (kinda unstable)",
    Callback = function()
        local url = "https://raw.githubusercontent.com/qwarxzez/glitches-hub-v2/refs/heads/main/ccr.lua"
        local ok, err = pcall(function() loadstring(game:HttpGet(url))() end)
        if ok then
            WindUI:Notify({ Title = "CCR", Content = "successfully loaded! Press Q to clip on pc!", Duration = 4 })
        else
            WindUI:Notify({ Title = "Error", Content = tostring(err), Duration = 4 })
        end
    end,
})

Tab1:Button({
    Title = "Speed Macro",
    Desc = "speed macro copy, kinda op",
    Callback = function()
        local url = "https://raw.githubusercontent.com/qwarxzez/glitches-hub-v2/refs/heads/main/speed%20macro.lua"
        local ok, err = pcall(function() loadstring(game:HttpGet(url))() end)
        if ok then
            WindUI:Notify({ Title = "Speed Macro", Content = "successfully executed, press off to stop it mid air", Duration = 4 })
        else
            WindUI:Notify({ Title = "Error", Content = tostring(err), Duration = 4 })
        end
    end,
})

Tab1:Button({
    Title = "Wallhop Assist",
    Desc = "auto camera flick + infinite jump",
    Callback = function()
        local url = "https://raw.githubusercontent.com/qwarxzez/glitches-hub-v2/refs/heads/main/wallhop%20assist.lua"
        local ok, err = pcall(function() loadstring(game:HttpGet(url))() end)
        if ok then
            WindUI:Notify({ Title = "Wallhop", Content = "successfully loaded! Button W on screen", Duration = 4 })
        else
            WindUI:Notify({ Title = "Error", Content = tostring(err), Duration = 4 })
        end
    end,
})

Tab1:Button({
    Title = "Glide Assist",
    Desc = "slide and climb walls",
    Callback = function()
        local url = "https://raw.githubusercontent.com/qwarxzez/glitches-hub-v2/refs/heads/main/glide%20assist.lua"
        local ok, err = pcall(function() loadstring(game:HttpGet(url))() end)
        if ok then
            WindUI:Notify({ Title = "Glide", Content = "successfully loaded! Press G to toggle", Duration = 4 })
        else
            WindUI:Notify({ Title = "Error", Content = tostring(err), Duration = 4 })
        end
    end,
})

local Tab2 = Window:Tab({ Title = "Visuals", Icon = "eye" })

Tab2:Button({
    Title = "Player ESP",
    Desc = "Highlight players through walls",
    Callback = function()
        local url = "https://raw.githubusercontent.com/qwarxzez/glitches-hub-v2/refs/heads/main/esp.lua"
        local ok, err = pcall(function() loadstring(game:HttpGet(url))() end)
        if ok then
            WindUI:Notify({ Title = "ESP", Content = "ESP loaded successfully!", Duration = 4 })
        else
            WindUI:Notify({ Title = "Error", Content = tostring(err), Duration = 4 })
        end
    end,
})
