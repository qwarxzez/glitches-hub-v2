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

Tab1:Button({
    Title = "HWID Spoofer",
    Desc = "bypass HWID locks (Delta/Arceus)",
    Callback = function()
        local url = "https://raw.githubusercontent.com/qwarxzez/glitches-hub-v2/refs/heads/main/hwid%20spoofer.lua"
        local ok, err = pcall(function() loadstring(game:HttpGet(url))() end)
        if ok then
            WindUI:Notify({ Title = "Spoofer", Content = "HWID Spoofed successfully!", Duration = 4 })
        else
            WindUI:Notify({ Title = "Error", Content = tostring(err), Duration = 4 })
        end
    end,
})

local Tab2 = Window:Tab({ Title = "Flood Escape 2", Icon = "waves" })

Tab2:Button({
    Title = "Stomp Bounce (DIVE)",
    Desc = "Do stomp bounce easily! Dive to do it",
    Callback = function()
        local url = "https://raw.githubusercontent.com/qwarxzez/glitches-hub-v2/refs/heads/main/stomp.bounce%20visualization.lua"
        local ok, err = pcall(function() loadstring(game:HttpGet(url))() end)
        if ok then
            WindUI:Notify({ Title = "Stomp Bounce", Content = "successfully executed. Dive and dive and dive..", Duration = 6 })
        else
            WindUI:Notify({ Title = "Error", Content = tostring(err), Duration = 4 })
        end
    end,
})

Tab2:Button({
    Title = "SB Macro (Stomp Bounce)",
    Desc = "Auto jump + Q/E macro",
    Callback = function()
        local url = "https://raw.githubusercontent.com/qwarxzez/glitches-hub-v2/refs/heads/main/stomp%20bounce%20macro.lua"
        local ok, err = pcall(function() loadstring(game:HttpGet(url))() end)
        if ok then
            WindUI:Notify({ Title = "SB Macro", Content = "Loaded! Button SB on screen", Duration = 4 })
        else
            WindUI:Notify({ Title = "Error", Content = tostring(err), Duration = 4 })
        end
    end,
})

Tab2:Button({
    Title = "High Jump (SEJ)",
    Desc = "High Jump for Slide Edge Jump",
    Callback = function()
        local url = "https://raw.githubusercontent.com/qwarxzez/glitches-hub-v2/refs/heads/main/high%20jump%20or%20sej.lua"
        local ok, err = pcall(function() loadstring(game:HttpGet(url))() end)
        if ok then
            WindUI:Notify({ Title = "High Jump", Content = "Loaded! Button HJ on screen", Duration = 4 })
        else
            WindUI:Notify({ Title = "Error", Content = tostring(err), Duration = 4 })
        end
    end,
})

Tab2:Button({
    Title = "Truss Flick (TF)",
    Desc = "Auto flick on trusses and ladders",
    Callback = function()
        local url = "https://raw.githubusercontent.com/qwarxzez/glitches-hub-v2/refs/heads/main/truss%20flick.lua"
        local ok, err = pcall(function() loadstring(game:HttpGet(url))() end)
        if ok then
            WindUI:Notify({ Title = "Truss Flick", Content = "Loaded! Button TF on screen", Duration = 4 })
        else
            WindUI:Notify({ Title = "Error", Content = tostring(err), Duration = 4 })
        end
    end,
})

local Tab3 = Window:Tab({ Title = "Visuals", Icon = "eye" })

Tab3:Button({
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
