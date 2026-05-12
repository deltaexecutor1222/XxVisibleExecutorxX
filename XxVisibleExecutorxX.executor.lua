-- =============================================
-- 🔥 XxVisibleExecutorxX - GUI Completa
-- Versión lista para descargar vía HttpGet
-- =============================================

print("✅ XxVisibleExecutorxX GUI cargada")

local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")

local function notify(title, text, duration)
    StarterGui:SetCore("SendNotification", {
        Title = title or "XxVisibleExecutorxX";
        Text = text or "¡Listo!";
        Duration = duration or 5;
    })
end

notify("XxVisibleExecutorxX", "GUI Pro Max Tubo activada ✅", 6)

-- Crear GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "XxVisibleExecutorxX"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game:GetService("CoreGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 440, 0, 340)
MainFrame.Position = UDim2.new(0.5, -220, 0.5, -170)
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 14)
UICorner.Parent = MainFrame

-- Título con el nuevo nombre
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 60)
Title.BackgroundColor3 = Color3.fromRGB(0, 100, 255)
Title.Text = "XxVisibleExecutorxX"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBlack
Title.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 14)
TitleCorner.Parent = Title

-- Caja para pegar scripts
local ScriptBox = Instance.new("TextBox")
ScriptBox.Size = UDim2.new(1, -24, 0, 190)
ScriptBox.Position = UDim2.new(0, 12, 0, 70)
ScriptBox.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
ScriptBox.Text = "-- Pega tu script aquí..."
ScriptBox.TextColor3 = Color3.new(1, 1, 1)
ScriptBox.TextScaled = true
ScriptBox.TextWrapped = true
ScriptBox.ClearTextOnFocus = false
ScriptBox.MultiLine = true
ScriptBox.Parent = MainFrame

local BoxCorner = Instance.new("UICorner")
BoxCorner.CornerRadius = UDim.new(0, 10)
BoxCorner.Parent = ScriptBox

-- Botón Execute
local ExecuteBtn = Instance.new("TextButton")
ExecuteBtn.Size = UDim2.new(0.48, 0, 0, 55)
ExecuteBtn.Position = UDim2.new(0, 12, 1, -68)
ExecuteBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
ExecuteBtn.Text = "🚀 EXECUTE"
ExecuteBtn.TextColor3 = Color3.new(1, 1, 1)
ExecuteBtn.TextScaled = true
ExecuteBtn.Font = Enum.Font.GothamBold
ExecuteBtn.Parent = MainFrame

local ExecCorner = Instance.new("UICorner")
ExecCorner.CornerRadius = UDim.new(0, 12)
ExecCorner.Parent = ExecuteBtn

-- Botón Clear
local ClearBtn = Instance.new("TextButton")
ClearBtn.Size = UDim2.new(0.48, 0, 0, 55)
ClearBtn.Position = UDim2.new(0.52, 0, 1, -68)
ClearBtn.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
ClearBtn.Text = "🗑 CLEAR"
ClearBtn.TextColor3 = Color3.new(1, 1, 1)
ClearBtn.TextScaled = true
ClearBtn.Font = Enum.Font.GothamBold
ClearBtn.Parent = MainFrame

local ClearCorner = Instance.new("UICorner")
ClearCorner.CornerRadius = UDim.new(0, 12)
ClearCorner.Parent = ClearBtn

-- Funcionalidad
ExecuteBtn.MouseButton1Click:Connect(function()
    local code = ScriptBox.Text
    if code and #code > 10 then
        local success, err = pcall(loadstring(code))
        if success then
            notify("XxVisibleExecutorxX", "Script ejecutado ✅", 4)
        else
            notify("Error", "Error: " .. tostring(err), 6)
        end
    else
        notify("XxVisibleExecutorxX", "Pega un script válido", 4)
    end
end)

ClearBtn.MouseButton1Click:Connect(function()
    ScriptBox.Text = ""
    notify("XxVisibleExecutorxX", "Caja limpiada", 3)
end)

-- Arrastrar ventana
local dragging = false
local dragStart, startPos

MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
    end
end)

MainFrame.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

notify("XxVisibleExecutorxX", "Ventana cargada - Arrastra el título para moverla", 8)
print("🎉 XxVisibleExecutorxX GUI lista")
