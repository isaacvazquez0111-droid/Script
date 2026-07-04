local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local detectorActivo = false

-- GUI Principal
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SpyderSammyCodeDetector"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Botón principal "Códigos IA"
local mainBtn = Instance.new("TextButton")
mainBtn.Size = UDim2.new(0, 120, 0, 35)
mainBtn.Position = UDim2.new(0, 10, 0, 10)
mainBtn.BackgroundColor3 = Color3.fromRGB(255, 85, 0)
mainBtn.Text = "CÓDIGOS IA"
mainBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
mainBtn.Font = Enum.Font.GothamBold
mainBtn.TextSize = 14
mainBtn.Parent = screenGui
Instance.new("UICorner", mainBtn).CornerRadius = UDim.new(0, 8)

-- Menu de activación
local menuFrame = Instance.new("Frame")
menuFrame.Size = UDim2.new(0, 250, 0, 140)
menuFrame.Position = UDim2.new(0, 10, 0, 55)
menuFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
menuFrame.Visible = false
menuFrame.Parent = screenGui
Instance.new("UICorner", menuFrame).CornerRadius = UDim.new(0, 12)

local menuTitulo = Instance.new("TextLabel")
menuTitulo.Size = UDim2.new(1, 0, 0, 40)
menuTitulo.BackgroundTransparency = 1
menuTitulo.Text = "DETECTOR SPYDERSAMMY"
menuTitulo.TextColor3 = Color3.fromRGB(255, 85, 0)
menuTitulo.Font = Enum.Font.GothamBold
menuTitulo.TextSize = 15
menuTitulo.Parent = menuFrame

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(1, -20, 0, 40)
toggleBtn.Position = UDim2.new(0, 10, 0, 45)
toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
toggleBtn.Text = "ACTIVAR"
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.TextSize = 16
toggleBtn.Parent = menuFrame
Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(0, 8)

local estadoLabel = Instance.new("TextLabel")
estadoLabel.Size = UDim2.new(1, -20, 0, 30)
estadoLabel.Position = UDim2.new(0, 10, 0, 95)
estadoLabel.BackgroundTransparency = 1
estadoLabel.Text = "Estado: Desactivado"
estadoLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
estadoLabel.Font = Enum.Font.Gotham
estadoLabel.TextSize = 13
estadoLabel.Parent = menuFrame

-- Frame donde aparece el código detectado
local codigoFrame = Instance.new("Frame")
codigoFrame.Size = UDim2.new(0, 320, 0, 120)
codigoFrame.Position = UDim2.new(0.5, -160, 0, -200)
codigoFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
codigoFrame.BorderSizePixel = 0
codigoFrame.Parent = screenGui
Instance.new("UICorner", codigoFrame).CornerRadius = UDim.new(0, 12)

local codigoTitulo = Instance.new("TextLabel")
codigoTitulo.Size = UDim2.new(1, 0, 0, 30)
codigoTitulo.BackgroundTransparency = 1
codigoTitulo.Text = "CÓDIGO DETECTADO"
codigoTitulo.TextColor3 = Color3.fromRGB(255, 85, 0)
codigoTitulo.Font = Enum.Font.GothamBold
codigoTitulo.TextSize = 14
codigoTitulo.Parent = codigoFrame

local codigoLabel = Instance.new("TextLabel")
codigoLabel.Size = UDim2.new(1, -20, 0, 40)
codigoLabel.Position = UDim2.new(0, 10, 0, 35)
codigoLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
codigoLabel.Text = ""
codigoLabel.TextColor3 = Color3.fromRGB(0, 255, 100)
codigoLabel.Font = Enum.Font.Code
codigoLabel.TextSize = 22
codigoLabel.TextWrapped = true
codigoLabel.Parent = codigoFrame
Instance.new("UICorner", codigoLabel).CornerRadius = UDim.new(0, 8)

local copiarBtn = Instance.new("TextButton")
copiarBtn.Size = UDim2.new(1, -20, 0, 30)
copiarBtn.Position = UDim2.new(0, 10, 0, 80)
copiarBtn.BackgroundColor3 = Color3.fromRGB(0, 140, 255)
copiarBtn.Text = "TOCA PARA COPIAR"
copiarBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
copiarBtn.Font = Enum.Font.GothamBold
copiarBtn.TextSize = 16
copiarBtn.Parent = codigoFrame
Instance.new("UICorner", copiarBtn).CornerRadius = UDim.new(0, 8)

local copiarTextBox = Instance.new("TextBox")
copiarTextBox.Size = UDim2.new(0, 1, 0, 1)
copiarTextBox.Position = UDim2.new(0, -10, 0, -10)
copiarTextBox.Text = ""
copiarTextBox.Visible = false
copiarTextBox.ClearTextOnFocus = false
copiarTextBox.Parent = screenGui

-- Funciones
local function mostrarCodigo(codigo)
	codigoLabel.Text = codigo
	copiarTextBox.Text = codigo
	
	local tweenIn = TweenService:Create(codigoFrame, TweenInfo.new(0.4, Enum.EasingStyle.Back), {Position = UDim2.new(0.5, -160, 0, 20)})
	tweenIn:Play()
	
	task.delay(20, function()
		local tweenOut = TweenService:Create(codigoFrame, TweenInfo.new(0.4, Enum.EasingStyle.Back), {Position = UDim2.new(0.5, -160, 0, -200)})
		tweenOut:Play()
	end)
end

local function procesarMensajeCompleto(mensaje)
	-- Quita todo lo que no sea letra o número y junta todo
	local limpio = mensaje:gsub("[^%w]", "")
	limpio = string.upper(limpio)
	return limpio
end

-- Toggle Activar/Desactivar
toggleBtn.MouseButton1Click:Connect(function()
	detectorActivo = not detectorActivo
	
	if detectorActivo then
		toggleBtn.Text = "DESACTIVAR"
		toggleBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
		estadoLabel.Text = "Estado: Activado"
		estadoLabel.TextColor3 = Color3.fromRGB(0, 255, 100)
	else
		toggleBtn.Text = "ACTIVAR"
		toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
		estadoLabel.Text = "Estado: Desactivado"
		estadoLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
	end
end)

-- Abrir/cerrar menú
mainBtn.MouseButton1Click:Connect(function()
	menuFrame.Visible = not menuFrame.Visible
end)

-- Botón copiar
copiarBtn.MouseButton1Click:Connect(function()
	copiarTextBox.Visible = true
	copiarTextBox:CaptureFocus()
	copiarTextBox.SelectAll(copiarTextBox)
	
	if setclipboard then
		setclipboard(copiarTextBox.Text)
		copiarBtn.Text = "¡COPIADO!"
	else
		copiarBtn.Text = "¡SELECCIONADO!"
	end
	
	task.delay(1.5, function()
		copiarBtn.Text = "TOCA PARA COPIAR"
		copiarTextBox.Visible = false
	end)
end)

-- Detectar mensaje de SpyderSammy
local function detectarMensaje(plr, mensaje)
	if not detectorActivo then return end
	
	if plr.Name:lower() == "spydersammy" then
		local codigoProcesado = procesarMensajeCompleto(mensaje)
		
		-- Solo mostrar si tiene 4+ caracteres para evitar mensajes cortos
		if #codigoProcesado >= 4 then
			mostrarCodigo(codigoProcesado)
		end
	end
end

-- Conectar al chat
for _, plr in pairs(Players:GetPlayers()) do
	plr.Chatted:Connect(function(msg) detectarMensaje(plr, msg) end)
end
Players.PlayerAdded:Connect(function(plr)
	plr.Chatted:Connect(function(msg) detectarMensaje(plr, msg) end)
end)

print("Detector de SpyderSammy cargado. Actívalo desde el botón CÓDIGOS IA")
