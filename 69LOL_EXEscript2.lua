-- 69LOL_EXEscript для Roblox
-- Вставлять через Executor
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()
local RunService = game:GetService("RunService")

-- Создание GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "69LOL_EXEscript"
ScreenGui.Parent = game.CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 250, 0, 300)
MainFrame.Position = UDim2.new(0, 50, 0, 50)
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.BackgroundTransparency = 0.3
MainFrame.Active = true
MainFrame.Draggable = true

-- Заголовок
local Title = Instance.new("TextLabel")
Title.Text = "69LOL_EXEscript"
Title.Size = UDim2.new(1, 0, 0, 25)
Title.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Parent = MainFrame

-- Кнопка закрытия
local CloseText = Instance.new("TextLabel")
CloseText.Text = "Close Menu [F4]"
CloseText.Size = UDim2.new(0, 100, 0, 25)
CloseText.Position = UDim2.new(1, -100, 0, 0)
CloseText.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseText.Parent = MainFrame

-- Вкладки
local ESPTab = Instance.new("Frame")
-- ... и так далее для всех элементов

-- ESP функция для Roblox
local function ESPFunction()
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            -- Рисуем бокс вокруг персонажа
            -- Показываем HP и дистанцию
            -- Проверяем команду и жив ли игрок
        end
    end
end

-- AimBot для Roblox
local function AimbotFunction()
    if aimbotEnabled then
        local closestPlayer = nil
        local shortestDistance = circleRadius
        
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character then
                local distance = (player.Character.Head.Position - LocalPlayer.Character.Head.Position).Magnitude
                if distance < shortestDistance then
                    closestPlayer = player
                    shortestDistance = distance
                end
            end
        end
        
        if closestPlayer then
            -- Наведение на выбранную часть тела
        end
    end
end

-- Привязка к клавише F4
Mouse.KeyDown:Connect(function(key)
    if key == "f4" then
        MainFrame.Visible = not MainFrame.Visible
    end
end)

MainFrame.Parent = ScreenGui
