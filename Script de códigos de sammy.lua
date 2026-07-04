local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- SOLO FUNCIONA EN STEAL A BRAINROT
if game.PlaceId ~= 109983668079237 then return end

-- USERID DE SPYDERSAMMY
local SPYDERSAMMY_ID = 2678001507

-- Crea la GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SpyderSammyCodeUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- BOTÓN FLOTANTE PARA ABRIR/CERRAR
local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0, 50, 0, 50)
toggleBtn.Position = UDim2.new(0, 10, 0.5, -25)
toggleBtn.BackgroundColor3 = Color3.fromRGB(255, 85, 0)
toggleBtn.Text = "IA"
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.TextSize = 18
toggleBtn.Active = true
toggleBtn.Draggable = true
toggleBtn.Parent = screenGui
Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(1, 0)

-- MENÚ PRINCIPAL - APARTADO DE CÓDIGOS
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 320, 0, 160)
frame.Position = UDim2.new(0.5, -160, 0, -200)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
frame.BorderSizePixel = 0
frame.Visible = false
frame.Parent = screenGui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

local titulo = Instance.new("TextLabel")
titulo.Size = UDim2.new(1, -30, 0, 35)
titulo.Position = UDim2.new(0, 0, 0, 0)
titulo.BackgroundTransparency = 1
titulo.Text = "CÓDIGOS SPYDERSAMMY"
titulo.TextColor3 = Color3.fromRGB(255, 85, 0)
titulo.Font = Enum.Font.GothamBold
titulo.TextSize = 15
titulo.Parent = frame

-- BOTÓN X PARA CERRAR
local cerrarBtn = Instance.new("TextButton")
cerrarBtn.Size = UDim2.new(0, 30, 0, 30)
cerrarBtn.Position = UDim2.new(1, -30, 0, 0)
cerrarBtn.BackgroundTransparency = 1
cerrarBtn.Text = "X"
cerrarBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
cerrarBtn.Font = Enum.Font.GothamBold
cerrarBtn.TextSize = 18
cerrarBtn.Parent = frame

-- APARTADO DONDE APARECEN LOS CÓDIGOS
local codigoLabel = Instance.new("TextLabel")
codigoLabel.Size = UDim2.new(1, -20, 0, 50)
codigoLabel.Position = UDim2.new(0, 10, 0, 40)
codigoLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
codigoLabel.Text = "ESPERANDO CÓDIGO..."
codigoLabel.TextColor3 = Color3.fromRGB(0, 255, 100)
codigoLabel.Font = Enum.Font.Code
codigoLabel.TextSize = 20
codigoLabel.TextWrapped = true
codigoLabel.Parent = frame
Instance.new("UICorner", codigoLabel).CornerRadius = UDim.new(0, 8)

local copiarBtn = Instance.new("TextButton")
copiarBtn.Size = UDim2.new(1, -20, 0, 35)
copiarBtn.Position = UDim2.new(0, 10, 0, 100)
copiarBtn.BackgroundColor3 = Color3.fromRGB(255, 85, 0)
copiarBtn.Text = "TOCA PARA COPIAR"
copiarBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
copiarBtn.Font = Enum.Font.GothamBold
copiarBtn.TextSize = 16
copiarBtn.Parent = frame
Instance.new("UICorner", copiarBtn).CornerRadius = UDim.new(0, 8)

local copiarTextBox = Instance.new("TextBox")
copiarTextBox.Size = UDim2.new(0, 1, 0, 1)
copiarTextBox.Position = UDim2.new(0, -10, 0, -10)
copiarTextBox.Text = ""
copiarTextBox.Visible = false
copiarTextBox.ClearTextOnFocus = false
copiarTextBox.Parent = screenGui

-- Variables
local menuAbierto = false
local ultimoCodigo = ""

-- Funciones abrir/cerrar
local function abrirMenu()
	if menuAbierto then return end
	menuAbierto = true
	frame.Visible = true
	local tweenIn = TweenService:Create(frame, TweenInfo.new(0.3, Enum.EasingStyle.Back), {Position = UDim2.new(0.5, -160, 0.5, -80)})
	tweenIn:Play()
end

local function cerrarMenu()
	if not menuAbierto then return end
	menuAbierto = false
	local tweenOut = TweenService:Create(frame, TweenInfo.new(0.3, Enum.EasingStyle.Back), {Position = UDim2.new(0.5, -160, 0, -200)})
	tweenOut:Play()
	tweenOut.Completed:Wait()
	frame.Visible = false
end

-- Botones
toggleBtn.MouseButton1Click:Connect(function()
	if menuAbierto then
		cerrarMenu()
	else
		abrirMenu()
	end
end)

cerrarBtn.MouseButton1Click:Connect(cerrarMenu)

-- Función para mostrar código en el apartado
local function mostrarCodigo(codigo)
	local codigoMayus = string.upper(codigo)
	ultimoCodigo = codigoMayus
	codigoLabel.Text = codigoMayus
	copiarTextBox.Text = codigoMayus
	
	abrirMenu() -- abre el apartado automático cuando detecta código
end

-- Botón copiar
copiarBtn.MouseButton1Click:Connect(function()
	if ultimoCodigo == "" then return end
	
	copiarTextBox.Visible = true
	copiarTextBox:CaptureFocus()
	copiarTextBox.SelectAll(copiarTextBox)
	
	if setclipboard then
		setclipboard(ultimoCodigo)
		copiarBtn.Text = "¡COPIADO!"
	else
		copiarBtn.Text = "¡SELECCIONADO!"
	end
	
	task.delay(1.5, function()
		copiarBtn.Text = "TOCA PARA COPIAR"
		copiarTextBox.Visible = false
	end)
end)

-- PROCESAR CÓDIGO: Quita "Use code:", junta palabras separadas
local function procesarCodigo(mensaje)
	local msg = mensaje:lower()
	msg = msg:gsub("use%s*code:?%s*", "")
	msg = msg:gsub("new%s*code:?%s*", "")
	msg = msg:gsub("code:?%s*", "")
	msg = msg:gsub("codigo:?%s*", "")
	msg = msg:gsub("[^%w]", "") -- quita espacios, guiones, símbolos y junta todo
	msg = string.upper(msg)
	return msg
end

-- Detectar mensaje de SpyderSammy POR USERID
local function detectarMensaje(plr, mensaje)
	if plr.UserId == SPYDERSAMMY_ID then -- ahora usa el ID, no el nombre
		local msgLower = mensaje:lower()
		if msgLower:find("code") or msgLower:find("codigo") then
			local codigoLimpio = procesarCodigo(mensaje)
			
			if #codigoLimpio >= 4 and #codigoLimpio <= 20 then
				mostrarCodigo(codigoLimpio)
			end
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

print("Detector activo para SpyderSammy [ID: 2678001507] en Steal a Brainrot")
