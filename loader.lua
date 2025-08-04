local TweenService = game:GetService("TweenService")
-- Sistema de contraseña con fecha de cambio automático
local currentTime = os.time()
local switchTime = os.time({
    year = 2025,
    month = 8,
    day = 6,
    hour = 13,
    min = 0,
    sec = 0
})

local password
if currentTime < switchTime then
    password = "key123456"
else
    password = "key1324"
end


-- GUI
local gui = Instance.new("ScreenGui", game.Players.LocalPlayer:WaitForChild("PlayerGui"))
gui.Name = "KeySystem"

-- Frame principal
local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 420, 0, 260)
frame.Position = UDim2.new(0.5, -210, 0.5, -130)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
frame.BorderSizePixel = 0
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)

-- Título "ScriptFlow"
local title = Instance.new("TextLabel", frame)
title.Text = "ScriptFlow"
title.Size = UDim2.new(1, -40, 0, 30)
title.Position = UDim2.new(0, 10, 0, 5)
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamSemibold
title.TextSize = 18
title.TextXAlignment = Enum.TextXAlignment.Left

-- Botón de cerrar "X"
local close = Instance.new("TextButton", frame)
close.Text = "X"
close.Size = UDim2.new(0, 30, 0, 30)
close.Position = UDim2.new(1, -35, 0, 5)
close.BackgroundTransparency = 1
close.TextColor3 = Color3.fromRGB(200, 200, 200)
close.Font = Enum.Font.GothamBlack
close.TextSize = 22
close.ZIndex = 2

-- Instrucción
local desc = Instance.new("TextLabel", frame)
desc.Text = "Click the Get Password button, open the copied link,\ncomplete the steps, then redeem your key here."
desc.Size = UDim2.new(0.92, 0, 0.23, 0)
desc.Position = UDim2.new(0.04, 0, 0.19, 0)
desc.TextColor3 = Color3.fromRGB(200, 200, 200)
desc.BackgroundTransparency = 1
desc.Font = Enum.Font.Gotham
desc.TextScaled = true
desc.TextWrapped = true

-- Input Background
local inputBG = Instance.new("Frame", frame)
inputBG.Size = UDim2.new(0.92, 0, 0.17, 0)
inputBG.Position = UDim2.new(0.04, 0, 0.47, 0)
inputBG.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Instance.new("UICorner", inputBG).CornerRadius = UDim.new(0, 6)

-- Icono
local keyIcon = Instance.new("TextLabel", inputBG)
keyIcon.Text = "🔑"
keyIcon.Size = UDim2.new(0.1, 0, 1, 0)
keyIcon.Position = UDim2.new(0.02, 0, 0, 0)
keyIcon.BackgroundTransparency = 1
keyIcon.TextColor3 = Color3.fromRGB(255, 255, 255)
keyIcon.Font = Enum.Font.Gotham
keyIcon.TextScaled = true

-- Caja de texto
local input = Instance.new("TextBox", inputBG)
input.PlaceholderText = "xxxxxxxxxxxx"
input.Text = ""
input.Size = UDim2.new(0.85, 0, 1, 0)
input.Position = UDim2.new(0.13, 0, 0, 0)
input.BackgroundTransparency = 1
input.TextColor3 = Color3.fromRGB(255, 255, 255)
input.Font = Enum.Font.Gotham
input.TextScaled = true

-- Botón "Get Password"
local getPassword = Instance.new("TextButton", frame)
getPassword.Text = "Get Password"
getPassword.Size = UDim2.new(0.44, 0, 0.15, 0)
getPassword.Position = UDim2.new(0.04, 0, 0.74, 0)
getPassword.BackgroundColor3 = Color3.fromRGB(0, 0, 255)
getPassword.TextColor3 = Color3.fromRGB(255, 255, 255)
getPassword.Font = Enum.Font.Gotham
getPassword.TextSize = 14
Instance.new("UICorner", getPassword).CornerRadius = UDim.new(0, 6)

-- Botón "Redeem"
local redeem = Instance.new("TextButton", frame)
redeem.Text = "Redeem"
redeem.Size = UDim2.new(0.44, 0, 0.15, 0)
redeem.Position = UDim2.new(0.52, 0, 0.74, 0)
redeem.BackgroundColor3 = Color3.fromRGB(0, 0, 255)
redeem.TextColor3 = Color3.fromRGB(255, 255, 255)
redeem.Font = Enum.Font.Gotham
redeem.TextSize = 14
Instance.new("UICorner", redeem).CornerRadius = UDim.new(0, 6)

-- Hover efecto
local function hover(btn)
	btn.MouseEnter:Connect(function()
		btn.BackgroundColor3 = Color3.fromRGB(40, 40, 255)
	end)
	btn.MouseLeave:Connect(function()
		btn.BackgroundColor3 = Color3.fromRGB(0, 0, 255)
	end)
end

hover(getPassword)
hover(redeem)

-- Función para animar salida
local function fadeOutAndClose()
	local tweenInfo = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

	-- Tween para transparencia del frame y botones
	local goal = {BackgroundTransparency = 1, TextTransparency = 1}
	local tweens = {}

	-- Animar frame
	table.insert(tweens, TweenService:Create(frame, tweenInfo, {BackgroundTransparency = 1, Size = UDim2.new(0, 0, 0, 0), Position = UDim2.new(0.5, 0, 0.5, 0)}))

	-- Animar todos los hijos TextLabel y TextButton
	for _, child in pairs(frame:GetDescendants()) do
		if child:IsA("TextLabel") or child:IsA("TextButton") then
			table.insert(tweens, TweenService:Create(child, tweenInfo, goal))
		end
	end

	-- Reproducir todos los tweens
	for _, tween in pairs(tweens) do
		tween:Play()
	end

	-- Esperar que terminen
	wait(0.5)

	gui:Destroy()
end

-- Eventos de cerrar con animación
close.MouseButton1Click:Connect(fadeOutAndClose)

-- Funciones
getPassword.MouseButton1Click:Connect(function()
	setclipboard("https://paste-drop.com/paste/F1VO5jd9k4")
	getPassword.Text = "Copied ✅"
	wait(1.5)
	getPassword.Text = "Get Password"
end)

redeem.MouseButton1Click:Connect(function()
	if input.Text == password then
		fadeOutAndClose()
		wait(0.5) -- Por si la animación no termina, pero la función ya espera 0.5s
		loadstring(game:HttpGet("https://raw.githubusercontent.com/tienkhanh1/spicy/main/Chilli.lua"))()
	else
		redeem.Text = "Wrong ❌"
		wait(1.5)
		redeem.Text = "Redeem"
	end
end)

-- Función para mover la interfaz con el mouse
local UIS = game:GetService("UserInputService")
local dragging, dragInput, dragStart, startPos

local function update(input)
	local delta = input.Position - dragStart
	frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

frame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragStart = input.Position
		startPos = frame.Position

		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

frame.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement then
		dragInput = input
	end
end)

UIS.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		update(input)
	end
end)
