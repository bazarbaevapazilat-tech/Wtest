-- ==========================================================
-- 💎 NAGI-HUB SUPREME: DYNAMIC RECORDING EDITION 💎
-- ==========================================================
local UIS = game:GetService("UserInputService")
local VIM = game:GetService("VirtualInputManager")
local TweenService = game:GetService("TweenService")
local PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

local screen = Instance.new("ScreenGui", PlayerGui)
screen.ResetOnSpawn = false

local main = Instance.new("Frame", screen)
main.Size = UDim2.new(0, 260, 0, 300)
main.Position = UDim2.new(0.5, -130, 0.5, -150)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
main.Active = true
main.Draggable = true -- Меню можно свободно дёргать по экрану
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 15)

-- Кнопка записи (с динамическим цветом)
local recBtn = Instance.new("TextButton", main)
recBtn.Size = UDim2.new(0.8, 0, 0, 50)
recBtn.Position = UDim2.new(0.1, 0, 0.2, 0)
recBtn.Text = "⏺ REC"
recBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60) -- Серый (стандарт)
recBtn.TextColor3 = Color3.new(1, 1, 1)
recBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", recBtn).CornerRadius = UDim.new(0, 10)

-- Кнопка воспроизведения
local playBtn = Instance.new("TextButton", main)
playBtn.Size = UDim2.new(0.8, 0, 0, 50)
playBtn.Position = UDim2.new(0.1, 0, 0.55, 0)
playBtn.Text = "▶ PLAY"
playBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
playBtn.TextColor3 = Color3.new(1, 1, 1)
playBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", playBtn).CornerRadius = UDim.new(0, 10)

getgenv().Actions = {}
getgenv().Rec = false
getgenv().Play = false

-- Логика кнопки REC
recBtn.MouseButton1Click:Connect(function()
    getgenv().Rec = not getgenv().Rec
    
    if getgenv().Rec then
        -- РЕЖИМ ЗАПИСИ (Пульсирующий красный)
        getgenv().Actions = {}
        recBtn.Text = "⏺ RECORDING..."
        recBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    else
        -- РЕЖИМ ГОТОВНОСТИ (Зеленый - макрос записан)
        recBtn.Text = "✅ RECORDED"
        recBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
    end
end)

-- Логика кнопки PLAY
playBtn.MouseButton1Click:Connect(function()
    getgenv().Play = not getgenv().Play
    playBtn.Text = getgenv().Play and "⏸ STOP" or "▶ PLAY"
    playBtn.BackgroundColor3 = getgenv().Play and Color3.fromRGB(200, 150, 0) or Color3.fromRGB(50, 50, 60)
end)

-- Запись касаний
UIS.InputBegan:Connect(function(input)
    if getgenv().Rec and input.UserInputType == Enum.UserInputType.Touch then
        table.insert(getgenv().Actions, input.Position)
    end
end)

-- Движок воспроизведения
task.spawn(function()
    while task.wait(0.5) do
        if getgenv().Play then
            for _, pos in pairs(getgenv().Actions) do
                if not getgenv().Play then break end
                VIM:SendTouchEvent(1, 1, pos.X, pos.Y, game)
                task.wait(0.1)
                VIM:SendTouchEvent(1, 0, pos.X, pos.Y, game)
                task.wait(0.7)
            end
        end
    end
end)
