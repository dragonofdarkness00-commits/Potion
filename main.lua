local player = game.Players.LocalPlayer
local UIS = game:GetService("UserInputService")
_G.auto = false
_G.selected = "Oni Soul"
_G.multi = 5

-- ==================== UI AUTOMÁTICA ====================
local sg = Instance.new("ScreenGui", player.PlayerGui)
sg.Name = "GrokAutoPotion"

local f = Instance.new("Frame", sg)
f.Size = UDim2.new(0, 340, 0, 480)
f.Position = UDim2.new(0.5, -170, 0.5, -240)
f.BackgroundColor3 = Color3.fromRGB(15,15,15)
f.BorderSizePixel = 0

local title = Instance.new("TextLabel", f)
title.Size = UDim2.new(1,0,0,50)
title.BackgroundColor3 = Color3.fromRGB(255,0,100)
title.Text = "🔥 GROK AUTO POTION GLITCH 2026"
title.TextColor3 = Color3.new(1,1,1)
title.TextScaled = true
title.Font = Enum.Font.GothamBold

local scroll = Instance.new("ScrollingFrame", f)
scroll.Size = UDim2.new(1,-20,0,260)
scroll.Position = UDim2.new(0,10,0,60)
scroll.BackgroundTransparency = 1
scroll.ScrollBarThickness = 6

local list = Instance.new("UIListLayout", scroll)
list.Padding = UDim.new(0,6)

local potions = {
    "Lava Potion", "Fortune Elixir", "Aggro Elixir", "Berserkers Elixir",
    "Loot Seeker", "Oni Soul", "Monk Potion", "Invisibility Potion",
    "Materials Elixir", "Gate Potion", "Fragments Elixir"
}

local buttons = {}
for _, pot in ipairs(potions) do
    local btn = Instance.new("TextButton", scroll)
    btn.Size = UDim2.new(1,-10,0,40)
    btn.BackgroundColor3 = Color3.fromRGB(40,40,40)
    btn.Text = pot
    btn.TextColor3 = Color3.new(1,1,1)
    btn.TextScaled = true
    btn.Font = Enum.Font.Gotham
    
    btn.MouseButton1Click:Connect(function()
        _G.selected = pot
        for _,b in ipairs(buttons) do
            b.BackgroundColor3 = (b.Text == pot) and Color3.fromRGB(0,170,255) or Color3.fromRGB(40,40,40)
        end
    end)
    table.insert(buttons, btn)
end
scroll.CanvasSize = UDim2.new(0,0,0, #potions*46)

local multiLabel = Instance.new("TextLabel", f)
multiLabel.Size = UDim2.new(0.4,0,0,30)
multiLabel.Position = UDim2.new(0.05,0,0,330)
multiLabel.BackgroundTransparency = 1
multiLabel.Text = "Multi por ciclo:"
multiLabel.TextColor3 = Color3.new(1,1,1)

local multiBox = Instance.new("TextBox", f)
multiBox.Size = UDim2.new(0.5,0,0,30)
multiBox.Position = UDim2.new(0.45,0,0,330)
multiBox.Text = "5"
multiBox.FocusLost:Connect(function() _G.multi = tonumber(multiBox.Text) or 5 end)

local status = Instance.new("TextLabel", f)
status.Size = UDim2.new(1,-20,0,30)
status.Position = UDim2.new(0,10,0,370)
status.BackgroundTransparency = 1
status.TextColor3 = Color3.new(1,1,1)
status.Text = "Clique em uma poção → Press F"

local toggle = Instance.new("TextButton", f)
toggle.Size = UDim2.new(0.9,0,0,50)
toggle.Position = UDim2.new(0.05,0,0,410)
toggle.BackgroundColor3 = Color3.fromRGB(0,170,0)
toggle.Text = "▶️ INICIAR AUTO CRAFT"
toggle.TextColor3 = Color3.new(1,1,1)
toggle.TextScaled = true

-- ==================== FUNÇÃO AUTO ====================
local function hasMats()
    local total = 0
    for _,v in pairs(player.Backpack:GetChildren()) do
        if v.Name:find("Fish") or v.Name:find("Leather") or v.Name:find("Scrap") or v.Name:find("Tail") then
            total = total + (v:FindFirstChild("Amount") and v.Amount.Value or 1)
        end
    end
    return total >= _G.multi * 3
end

local function autoFish()
    for _,tool in pairs(player.Backpack:GetChildren()) do
        if tool.Name:find("Rod") then tool.Parent = player.Character end
    end
    while _G.autoFish do
        for _,w in pairs(workspace:GetDescendants()) do
            if w.Name:lower():find("water") and (w.Position - player.Character.HumanoidRootPart.Position).Magnitude < 40 then
                firetouchinterest(player.Character.HumanoidRootPart, w, 0)
                wait(0.4)
                firetouchinterest(player.Character.HumanoidRootPart, w, 1)
            end
        end
        wait(1.2)
    end
end

spawn(function()
    while wait(0.08) do
        if _G.auto then
            if not hasMats() then
                status.Text = "❌ Material baixo → Auto Fish 15s"
                _G.autoFish = true
                spawn(autoFish)
                wait(15)
                _G.autoFish = false
            end

            for i = 1, _G.multi do
                for _,obj in pairs(workspace:GetDescendants()) do
                    if obj.Name:find("Campfire") or obj.Name:find("Crafter") then
                        if obj:FindFirstChild("ProximityPrompt") then fireproximityprompt(obj.ProximityPrompt)
                        elseif obj:FindFirstChild("ClickDetector") then fireclickdetector(obj.ClickDetector) end
                    end
                end
                wait(math.random(15,35)/100)

                pcall(function()
                    for _,g in pairs(player.PlayerGui:GetDescendants()) do
                        if g:IsA("TextButton") and (g.Text:find(_G.selected) or g.Text:find("Craft")) then
                            for _=1,4 do firesignal(g.Activated) end
                        end
                    end
                end)
            end

            local count = 0
            for _,item in pairs(player.Backpack:GetChildren()) do
                if item.Name == _G.selected then
                    count = count + (item:FindFirstChild("Amount") and item.Amount.Value or 1)
                end
            end
            if count >= 99 then
                _G.auto = false
                status.Text = "✅ 99x " .. _G.selected .. " CONCLUÍDO!"
                toggle.Text = "▶️ INICIAR AUTO CRAFT"
                toggle.BackgroundColor3 = Color3.fromRGB(0,170,0)
            end
        end
    end
end)

toggle.MouseButton1Click:Connect(function()
    _G.auto = not _G.auto
    if _G.auto then
        status.Text = "🚀 RODANDO → " .. _G.selected .. " (x" .. _G.multi .. ")"
        toggle.Text = "⏹️ PARAR"
        toggle.BackgroundColor3 = Color3.fromRGB(170,0,0)
    else
        status.Text = "⏸️ Parado"
        toggle.Text = "▶️ INICIAR AUTO CRAFT"
        toggle.BackgroundColor3 = Color3.fromRGB(0,170,0)
    end
end)

UIS.InputBegan:Connect(function(i)
    if i.KeyCode == Enum.KeyCode.F then toggle.MouseButton1Click:Fire() end
end)

print("✅ UI com TODAS as poções carregada! Construa a fogueira, alinhe a câmera 1x e use.")