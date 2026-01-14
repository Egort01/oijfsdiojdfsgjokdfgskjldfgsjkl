local SpeedGUI = Instance.new("ScreenGui")
SpeedGUI.Name = "SpeedGUI"
SpeedGUI.DisplayOrder = 1000
SpeedGUI.IgnoreGuiInset = true
SpeedGUI.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

-- Функция для создания закругленных кнопок
local function createRoundedButton(name, parent)
    local button = Instance.new("TextButton")
    button.Name = name
    button.BackgroundColor3 = Color3.new(0.4, 0, 0.7)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.FontSize = Enum.FontSize.Size18
    button.Font = Enum.Font.Gotham
    button.TextScaled = true
    
    -- Создаем UICorner для закругления
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0.3, 0)
    corner.Parent = button
    
    -- Добавляем легкую анимацию при наведении
    local hoverAnim = Instance.new("UIStroke")
    hoverAnim.Color = Color3.new(1, 1, 1)
    hoverAnim.Thickness = 0
    hoverAnim.Parent = button
    
    button.MouseEnter:Connect(function()
        hoverAnim.Thickness = 1
    end)
    
    button.MouseLeave:Connect(function()
        hoverAnim.Thickness = 0
    end)
    
    return button
end

-- Основной контейнер для перемещения (содержит все элементы)
local DragFrame = Instance.new("Frame")
DragFrame.Name = "DragFrame"
DragFrame.Size = UDim2.new(0, 50, 0, 50)
DragFrame.Position = UDim2.new(0.05, 0, 0.9, -60)
DragFrame.BackgroundTransparency = 1
DragFrame.Parent = SpeedGUI

-- Логика перемещения GUI
local dragging = false
local dragInput
local dragStart
local startPos

local function updateInput(input)
    local delta = input.Position - dragStart
    DragFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, 
                                   startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

DragFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = DragFrame.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

DragFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        updateInput(input)
    end
end)

local SmallerFrame = Instance.new("Frame")
SmallerFrame.Name = "SmallerSpeedFrame"
SmallerFrame.Size = UDim2.new(1, 0, 1, 0)
SmallerFrame.Position = UDim2.new(0, 0, 0, 0)
SmallerFrame.BackgroundColor3 = Color3.new(0.4, 0, 0.7)
SmallerFrame.BackgroundTransparency = 0.5
SmallerFrame.Parent = DragFrame

-- Закругление для фрейма
local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0.3, 0)
frameCorner.Parent = SmallerFrame

local PlusButton = createRoundedButton("PlusButton", SmallerFrame)
PlusButton.Size = UDim2.new(1, 0, 1, 0)
PlusButton.Position = UDim2.new(0, 0, 0, 0)
PlusButton.Text = "+"
PlusButton.Parent = SmallerFrame

local SpeedLabel = Instance.new("TextLabel")
SpeedLabel.Name = "SpeedLabel"
SpeedLabel.Size = UDim2.new(0, 200, 0, 50)
SpeedLabel.Position = UDim2.new(1, 10, 0, 0)
SpeedLabel.BackgroundColor3 = Color3.new(0.4, 0, 0.7)
SpeedLabel.BackgroundTransparency = 0.5
SpeedLabel.TextColor3 = Color3.new(1, 1, 1)
SpeedLabel.Text = "Game Version GUI"
SpeedLabel.FontSize = Enum.FontSize.Size18
SpeedLabel.Font = Enum.Font.Gotham
SpeedLabel.Parent = SmallerFrame

-- Закругление для метки скорости
local labelCorner = Instance.new("UICorner")
labelCorner.CornerRadius = UDim.new(0.2, 0)
labelCorner.Parent = SpeedLabel

local FullFrame = Instance.new("Frame")
FullFrame.Name = "FullSpeedFrame"
FullFrame.Size = UDim2.new(0, 350, 0, 150)
FullFrame.Position = UDim2.new(0, 0, 0, 0) -- Позиционируется относительно DragFrame
FullFrame.BackgroundColor3 = Color3.new(0.4, 0, 0.7)
FullFrame.BackgroundTransparency = 0.5
FullFrame.Parent = DragFrame
FullFrame.Visible = false

-- Закругление для полного фрейма
local fullFrameCorner = Instance.new("UICorner")
fullFrameCorner.CornerRadius = UDim.new(0.3, 0)
fullFrameCorner.Parent = FullFrame

local SetSpeedLabel = Instance.new("TextLabel")
SetSpeedLabel.Name = "SetSpeedLabel"
SetSpeedLabel.Size = UDim2.new(1, 0, 0.2, 0)
SetSpeedLabel.Position = UDim2.new(0, 0, 0, 0)
SetSpeedLabel.BackgroundColor3 = Color3.new(0.4, 0, 0.7)
SetSpeedLabel.TextColor3 = Color3.new(1, 1, 1)
SetSpeedLabel.Text = "Set Game Version"
SetSpeedLabel.FontSize = Enum.FontSize.Size18
SetSpeedLabel.Font = Enum.Font.Gotham
SetSpeedLabel.Parent = FullFrame

-- ДОБАВЛЕНО: Закругление для таблички "Set Game Version"
local setSpeedLabelCorner = Instance.new("UICorner")
setSpeedLabelCorner.CornerRadius = UDim.new(0.2, 0)
setSpeedLabelCorner.Parent = SetSpeedLabel

local SpeedInput = Instance.new("TextBox")
SpeedInput.Name = "SpeedInput"
SpeedInput.Size = UDim2.new(0.7, 0, 0.2, 0)
SpeedInput.Position = UDim2.new(0.15, 0, 0.3, 0)
SpeedInput.BackgroundColor3 = Color3.new(1, 1, 1)
SpeedInput.PlaceholderText = "Enter Version"
SpeedInput.FontSize = Enum.FontSize.Size18
SpeedInput.Font = Enum.Font.Gotham
SpeedInput.TextColor3 = Color3.new(0, 0, 0)
SpeedInput.Parent = FullFrame

-- Закругление для текстового поля
local inputCorner = Instance.new("UICorner")
inputCorner.CornerRadius = UDim.new(0.2, 0)
inputCorner.Parent = SpeedInput

local SetSpeedButton = createRoundedButton("SetSpeedButton", FullFrame)
SetSpeedButton.Size = UDim2.new(0.7, 0, 0.2, 0)
SetSpeedButton.Position = UDim2.new(0.15, 0, 0.6, 0)
SetSpeedButton.BackgroundColor3 = Color3.new(0.2, 0, 0.4)
SetSpeedButton.Text = "Set Version"
SetSpeedButton.Parent = FullFrame

local MinusButton = createRoundedButton("MinusButton", FullFrame)
MinusButton.Size = UDim2.new(0.1, 0, 0.1, 0)
MinusButton.Position = UDim2.new(0.9, 0, 0, 0)
MinusButton.BackgroundColor3 = Color3.new(0.2, 0, 0.4)
MinusButton.Text = "-"
MinusButton.Parent = FullFrame

-- Функция для расширения полного GUI и скрытия маленького
local function expandFullGUI()
    SmallerFrame.Visible = false
    FullFrame.Visible = true
    DragFrame.Size = UDim2.new(0, 350, 0, 150)
end

-- Функция для возврата к маленькому GUI при нажатии кнопки минус
MinusButton.MouseButton1Click:Connect(function()
    SmallerFrame.Visible = true
    FullFrame.Visible = false
    DragFrame.Size = UDim2.new(0, 50, 0, 50)
end)

-- Функция для обновления метки скорости и установки скорости игрока при нажатии кнопки
SetSpeedButton.MouseButton1Click:Connect(function()
    local newSpeed = tonumber(SpeedInput.Text)
    if newSpeed then
        SpeedLabel.Text = "Game Version: " .. newSpeed
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = newSpeed
        SpeedInput.Text = ""
    else
        warn("Invalid speed input")
        SpeedInput.Text = ""
        SpeedInput.PlaceholderText = "Enter valid number!"
        wait(1)
        SpeedInput.PlaceholderText = "Enter Version"
    end
end)

-- Переключение полного GUI при нажатии кнопки плюс
PlusButton.MouseButton1Click:Connect(function()
    if FullFrame.Visible then
        SmallerFrame.Visible = true
        FullFrame.Visible = false
        DragFrame.Size = UDim2.new(0, 50, 0, 50)
    else
        expandFullGUI()
    end
end)

-- Также делаем полный фрейм перетаскиваемым
FullFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = DragFrame.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)
