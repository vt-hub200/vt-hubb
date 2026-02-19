 -- 🔐 KEY SYSTEM (BLOQUEIO TOTAL)
------------------------------------------------

local VALID_KEYS = {
	["VT-2026-PREMIUM"] = true,
}

local Players = game:GetService("Players")
local LP = Players.LocalPlayer

local keyValidated = false

-- GUI
local keyGui = Instance.new("ScreenGui")
keyGui.Name = "VT_KEY_SYSTEM"
keyGui.ResetOnSpawn = false
keyGui.Parent = gethui()

local frame = Instance.new("Frame", keyGui)
frame.Size = UDim2.new(0, 350, 0, 180)
frame.Position = UDim2.new(0.5, -175, 0.5, -90)
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
frame.Active = true
frame.Draggable = true
Instance.new("UICorner", frame).CornerRadius = UDim.new(0,12)

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1,0,0,40)
title.BackgroundTransparency = 1
title.Text = "🔐 VT PREMIUM - KEY SYSTEM"
title.TextColor3 = Color3.fromRGB(255,50,50)
title.Font = Enum.Font.GothamBold
title.TextSize = 18

local keyBox = Instance.new("TextBox", frame)
keyBox.Size = UDim2.new(0.9,0,0,40)
keyBox.Position = UDim2.new(0.05,0,0,60)
keyBox.PlaceholderText = "Digite sua key..."
keyBox.BackgroundColor3 = Color3.fromRGB(30,30,30)
keyBox.TextColor3 = Color3.new(1,1,1)
keyBox.ClearTextOnFocus = false
Instance.new("UICorner", keyBox).CornerRadius = UDim.new(0,8)

local status = Instance.new("TextLabel", frame)
status.Size = UDim2.new(1,0,0,25)
status.Position = UDim2.new(0,0,0,105)
status.BackgroundTransparency = 1
status.Text = ""
status.TextColor3 = Color3.fromRGB(255,0,0)
status.Font = Enum.Font.Gotham
status.TextSize = 14

local checkBtn = Instance.new("TextButton", frame)
checkBtn.Size = UDim2.new(0.9,0,0,35)
checkBtn.Position = UDim2.new(0.05,0,0,130)
checkBtn.Text = "VALIDAR"
checkBtn.BackgroundColor3 = Color3.fromRGB(40,40,40)
checkBtn.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner", checkBtn).CornerRadius = UDim.new(0,8)

checkBtn.MouseButton1Click:Connect(function()
	if VALID_KEYS[keyBox.Text] then
		keyValidated = true
		status.TextColor3 = Color3.fromRGB(0,255,0)
		status.Text = "✅ Key válida!"
		task.wait(1)
		keyGui:Destroy()
	else
		status.Text = "❌ Key inválida!"
	end
end)

------------------------------------------------
-- 🔒 FUNÇÃO DO HUB
------------------------------------------------
local function startHub()

    -- VT HUB PREMIUM CLEAN | Com Aimbot + Max Speed

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Camera = workspace.CurrentCamera
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- RemoteEvent para mini
local tinyEvent = ReplicatedStorage:FindFirstChild("SetTiny")
if not tinyEvent then
    tinyEvent = Instance.new("RemoteEvent")
    tinyEvent.Name = "SetTiny"
    tinyEvent.Parent = ReplicatedStorage
end

local LP = Players.LocalPlayer
local Char = LP.Character or LP.CharacterAdded:Wait()
local Humanoid = Char:WaitForChild("Humanoid")

------------------------------------------------
-- GUI
------------------------------------------------
local parent = gethui()
pcall(function() parent:FindFirstChild("VTPREMIUM_HUB"):Destroy() end)

local gui = Instance.new("ScreenGui", parent)
gui.Name = "VTPREMIUM_HUB"
gui.ResetOnSpawn = false

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,280,0,800)
frame.Position = UDim2.new(0.05,0,0.1,0)
frame.BackgroundColor3 = Color3.fromRGB(15,15,15)
frame.Active = true
frame.Draggable = true
Instance.new("UICorner", frame).CornerRadius = UDim.new(0,15)
Instance.new("UIStroke", frame).Color = Color3.fromRGB(200,0,0)

-- animação de entrada
frame.Size = UDim2.new(0,0,0,0)
TweenService:Create(frame,TweenInfo.new(0.5,Enum.EasingStyle.Back),{Size=UDim2.new(0,280,0,800)}):Play()

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1,0,0,40)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBlack
title.Text = "VT HUB PREMIUM"
title.TextColor3 = Color3.fromRGB(255,50,50)
title.TextSize = 22

------------------------------------------------
-- UI HELPERS
------------------------------------------------
local function btn(text, y)
	local b = Instance.new("TextButton", frame)
	b.Size = UDim2.new(0.9,0,0,36)
	b.Position = UDim2.new(0.05,0,0,y)
	b.BackgroundColor3 = Color3.fromRGB(35,35,35)
	b.TextColor3 = Color3.new(1,1,1)
	b.Font = Enum.Font.GothamBold
	b.TextSize = 15
	b.BorderSizePixel = 0
	b.Text = text
	Instance.new("UICorner", b).CornerRadius = UDim.new(0,8)
	Instance.new("UIStroke", b).Color = Color3.fromRGB(200,0,0)
	return b
end

local function input(placeholder, y)
	local t = Instance.new("TextBox", frame)
	t.Size = UDim2.new(0.9,0,0,36)
	t.Position = UDim2.new(0.05,0,0,y)
	t.PlaceholderText = placeholder
	t.BackgroundColor3 = Color3.fromRGB(25,25,25)
	t.TextColor3 = Color3.new(1,1,1)
	t.Font = Enum.Font.Gotham
	t.TextSize = 14
	t.BorderSizePixel = 0
	t.ClearTextOnFocus = false
	Instance.new("UICorner", t).CornerRadius = UDim.new(0,8)
	return t
end

------------------------------------------------
-- INPUTS + BOTÕES
------------------------------------------------
local tpInput = input("Nick do jogador", 60)
local tpToBtn   = btn("🌀 TP ATÉ PLAYER", 110)
local tpHereBtn = btn("📍 PLAYER ATÉ MIM", 160)
local espBtn    = btn("👁️ Raio-X (OFF)",210)
local crossBtn  = btn("➕ Crosshair (OFF)",260)
local zoomBtn   = btn("🔍 Zoom (OFF)",310)
local aimBtn    = btn("🎯 Aimbot (OFF)",360)
local jumpBtn   = btn("♾ Infinite Jump (OFF)",410)
local speedBtn  = btn("⚡ Max Speed (OFF)",460)
local noclipBtn = btn("🚪 Noclip (OFF)",510)
local carBtn    = btn("🚗 TP PARA O CARRO MAIS PRÓXIMO",560)
local escapeBtn = btn("🏃 FUGIR DA PRISÃO AUTOMATICAMENTE",610)
local invisBtn  = btn("👻 Invisível (OFF)",660)
local minimizeBtn = btn("🗕 Minimizar",710)
local closeBtn = btn("❌ Fechar",760)

-- Botão ficar super pequeno
local tinyBtn = btn("🦔 Ficar Super Pequeno (OFF)", 810)
local tinyOn = false

-- Botão abrir novamente (aparece só quando minimizar)
local openBtn = Instance.new("TextButton", gui)
openBtn.Size = UDim2.new(0,180,0,40)
openBtn.Position = UDim2.new(0.05,0,0.05,0)
openBtn.BackgroundColor3 = Color3.fromRGB(35,35,35)
openBtn.TextColor3 = Color3.new(1,1,1)
openBtn.Font = Enum.Font.GothamBold
openBtn.TextSize = 16
openBtn.Text = "VT HUB PREMIUM"
openBtn.Visible = false
Instance.new("UICorner", openBtn).CornerRadius = UDim.new(0,8)
Instance.new("UIStroke", openBtn).Color = Color3.fromRGB(200,0,0)

openBtn.MouseButton1Click:Connect(function()
	frame.Visible = true
	openBtn.Visible = false
	TweenService:Create(frame,TweenInfo.new(0.5,Enum.EasingStyle.Back),{Size=UDim2.new(0,280,0,800)}):Play()
end)

minimizeBtn.MouseButton1Click:Connect(function()
	TweenService:Create(frame,TweenInfo.new(0.3),{Size=UDim2.new(0,0,0,0)}):Play()
	task.wait(0.35)
	frame.Visible = false
	openBtn.Visible = true
end)

closeBtn.MouseButton1Click:Connect(function()
	frame.Visible = false
end)

------------------------------------------------
-- FLAGS
------------------------------------------------
local espOn,crossOn,zoomOn,aimOn = false,false,false
local infJump,speedOn,noclipOn,invisOn = false,false,false,false
local aiming = false
local defaultFOV = Camera.FieldOfView

------------------------------------------------
-- CROSSHAIR
------------------------------------------------
local cross = Instance.new("Frame", gui)
cross.Size = UDim2.new(0,4,0,4)
cross.Position = UDim2.new(0.5,-2,0.5,-2)
cross.BackgroundColor3 = Color3.fromRGB(255,0,0)
cross.Visible = false

------------------------------------------------
-- ESP
------------------------------------------------
local function applyESP(plr)
	if plr == LP or not plr.Character then return end
	if plr.Character:FindFirstChild("VT_ESP") then return end
	local h = Instance.new("Highlight", plr.Character)
	h.Name = "VT_ESP"
	h.FillTransparency = 0.5
	h.OutlineTransparency = 0
	h.FillColor = (plr.Team and plr.Team.Name=="Policial") and Color3.fromRGB(0,255,0) or Color3.fromRGB(255,0,0)
end

for _,p in ipairs(Players:GetPlayers()) do
	p.CharacterAdded:Connect(function()
		if espOn then task.wait(0.5); applyESP(p) end
	end)
end

Players.PlayerAdded:Connect(function(p)
	p.CharacterAdded:Connect(function()
		if espOn then task.wait(0.5); applyESP(p) end
	end)
end)

------------------------------------------------
-- TP FUNÇÕES
------------------------------------------------
local function getPlayerByNick(nick)
	nick = nick:lower():gsub("%s","")
	for _,p in ipairs(Players:GetPlayers()) do
		if p.Name:lower():find(nick,1,true) then
			return p
		end
	end
end

local function safePivot(char, targetCF)
	local hum = char:FindFirstChildOfClass("Humanoid")
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hum or not hrp then return end
	hum:ChangeState(Enum.HumanoidStateType.Physics)
	hrp.AssemblyLinearVelocity = Vector3.zero
	hrp.AssemblyAngularVelocity = Vector3.zero
	char:PivotTo(hrp.CFrame:Lerp(targetCF,0.6))
	task.wait(0.05)
	char:PivotTo(targetCF)
	task.wait(0.15)
	hum:ChangeState(Enum.HumanoidStateType.Running)
end

tpToBtn.MouseButton1Click:Connect(function()
	local p = getPlayerByNick(tpInput.Text)
	if p and p.Character and Char then
		local thrp = p.Character:FindFirstChild("HumanoidRootPart")
		if thrp then safePivot(Char, thrp.CFrame * CFrame.new(0,3,-4)) end
	end
end)

tpHereBtn.MouseButton1Click:Connect(function()
	local p = getPlayerByNick(tpInput.Text)
	if p and p.Character and Char then
		local myHrp = Char:FindFirstChild("HumanoidRootPart")
		if myHrp then safePivot(p.Character, myHrp.CFrame * CFrame.new(0,3,-4)) end
	end
end)

------------------------------------------------
-- OUTROS FEATURES
------------------------------------------------
espBtn.MouseButton1Click:Connect(function()
	espOn = not espOn
	espBtn.Text = espOn and "👁️ Raio-X (ON)" or "👁️ Raio-X (OFF)"
	for _,p in ipairs(Players:GetPlayers()) do
		if espOn then applyESP(p)
		elseif p.Character and p.Character:FindFirstChild("VT_ESP") then
			p.Character.VT_ESP:Destroy()
		end
	end
end)

crossBtn.MouseButton1Click:Connect(function()
	crossOn = not crossOn
	cross.Visible = crossOn
	crossBtn.Text = crossOn and "➕ Crosshair (ON)" or "➕ Crosshair (OFF)"
end)

zoomBtn.MouseButton1Click:Connect(function()
	zoomOn = not zoomOn
	Camera.FieldOfView = zoomOn and 40 or defaultFOV
	zoomBtn.Text = zoomOn and "🔍 Zoom (ON)" or "🔍 Zoom (OFF)"
end)

jumpBtn.MouseButton1Click:Connect(function()
	infJump = not infJump
	jumpBtn.Text = infJump and "♾ Infinite Jump (ON)" or "♾ Infinite Jump (OFF)"
end)

speedBtn.MouseButton1Click:Connect(function()
	speedOn = not speedOn
	Humanoid.WalkSpeed = speedOn and 1000 or 16
	speedBtn.Text = speedOn and "⚡ Max Speed (ON)" or "⚡ Max Speed (OFF)"
end)

noclipBtn.MouseButton1Click:Connect(function()
	noclipOn = not noclipOn
	noclipBtn.Text = noclipOn and "🚪 Noclip (ON)" or "🚪 Noclip (OFF)"
end)

UIS.JumpRequest:Connect(function()
	if infJump then Humanoid:ChangeState(Enum.HumanoidStateType.Jumping) end
end)

RunService.Stepped:Connect(function()
	if noclipOn and Char then
		for _,v in ipairs(Char:GetDescendants()) do
			if v:IsA("BasePart") then v.CanCollide=false end
		end
	end
end)

------------------------------------------------
-- CARRO / FUGA
------------------------------------------------
local function getNearestVehicle()
	local closest, dist = nil, math.huge
	if not Char then return end
	local hrp = Char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	for _,v in ipairs(workspace:GetDescendants()) do
		if v:IsA("VehicleSeat") and v.Occupant == nil then
			local d = (v.Position - hrp.Position).Magnitude
			if d < dist then
				dist = d
				closest = v
			end
		end
	end
	return closest
end

local function tpToCar()
	local seat = getNearestVehicle()
	if not seat then return end
	local hrp = Char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	Char:PivotTo(seat.CFrame * CFrame.new(0,2,0))
	task.wait(0.1)
	seat:Sit(Humanoid)
end

carBtn.MouseButton1Click:Connect(tpToCar)

local escapePath = {
	Vector3.new(10,3,50),
	Vector3.new(30,3,90),
	Vector3.new(50,3,130)
}

local function escapePrison()
	local hrp = Char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	for _,pos in ipairs(escapePath) do
		local targetCF = CFrame.new(pos)
		Char:PivotTo(hrp.CFrame:Lerp(targetCF,0.6))
		task.wait(0.2)
		Char:PivotTo(targetCF)
	end
end

escapeBtn.MouseButton1Click:Connect(escapePrison)

------------------------------------------------
-- INVISIBILIDADE
------------------------------------------------
local function setInvis(char, state)
	for _,v in ipairs(char:GetDescendants()) do
		if v:IsA("BasePart") or v:IsA("MeshPart") then
			v.Transparency = state and 1 or 0
		elseif v:IsA("Decal") then
			v.Transparency = state and 1 or 0
		end
	end
end

invisBtn.MouseButton1Click:Connect(function()
	invisOn = not invisOn
	setInvis(Char, invisOn)
	invisBtn.Text = invisOn and "👻 Invisível (ON)" or "👻 Invisível (OFF)"
end)

------------------------------------------------
-- NOVO: BOTÃO FICAR MINI
------------------------------------------------
tinyBtn.MouseButton1Click:Connect(function()
	tinyOn = not tinyOn
	tinyBtn.Text = tinyOn and "🦔 Ficar Super Pequeno (ON)" or "🦔 Ficar Super Pequeno (OFF)"
	tinyEvent:FireServer(tinyOn)
end)

------------------------------------------------
-- RESPAWN
------------------------------------------------
LP.CharacterAdded:Connect(function(c)
	Char = c
	Humanoid = Char:WaitForChild("Humanoid")
	if invisOn then setInvis(Char,true) end
end)

------------------------------------------------
-- AIMBOT
------------------------------------------------
local AIM_FOV_DOT = 0.97
local AIM_SMOOTH = 0.18

local function getTarget()
	local camCF = Camera.CFrame
	local camLook = camCF.LookVector
	local best, bestDot = nil, AIM_FOV_DOT

	for _,p in ipairs(Players:GetPlayers()) do
		if p ~= LP and p.Character and p.Character:FindFirstChild("Head") then
			local head = p.Character.Head
			local dir = (head.Position - camCF.Position).Unit
			local dot = camLook:Dot(dir)
			if dot > bestDot then
				bestDot = dot
				best = head
			end
		end
	end
	return best
end

UIS.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton2 then
		aiming = true
	end
end)

UIS.InputEnded:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton2 then
		aiming = false
	end
end)

RunService.RenderStepped:Connect(function()
	if aimOn and aiming then
		local t = getTarget()
		if t then
			Camera.CFrame = Camera.CFrame:Lerp(
				CFrame.new(Camera.CFrame.Position, t.Position),
				AIM_SMOOTH
			)
		end
	end
end)

aimBtn.MouseButton1Click:Connect(function()
	aimOn = not aimOn
	aimBtn.Text = aimOn and "🎯 Aimbot (ON)" or "🎯 Aimbot (OFF)"
end)-- FLY EXTREMO ON / OFF (TUDO JUNTO)

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local LP = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local Char = LP.Character or LP.CharacterAdded:Wait()
local Humanoid = Char:WaitForChild("Humanoid")
local HRP = Char:WaitForChild("HumanoidRootPart")

-- BOTÃO (usa sua função btn)
local flyBtn = btn("🛩️ Fly (OFF)", 860)

-- CONFIGURAÇÃO EXTREMA
local flying = false
local flySpeed = 600 -- EXTREMO (aumenta se quiser: 800 / 1000)

local bv, bg
local move = {f=0,b=0,l=0,r=0,u=0,d=0}

local function startFly()
	Humanoid:ChangeState(Enum.HumanoidStateType.Physics)

	bv = Instance.new("BodyVelocity")
	bv.MaxForce = Vector3.new(1e9,1e9,1e9)
	bv.P = 1e5
	bv.Velocity = Vector3.zero
	bv.Parent = HRP

	bg = Instance.new("BodyGyro")
	bg.MaxTorque = Vector3.new(1e9,1e9,1e9)
	bg.P = 1e5
	bg.CFrame = HRP.CFrame
	bg.Parent = HRP
end

local function stopFly()
	if bv then bv:Destroy() bv = nil end
	if bg then bg:Destroy() bg = nil end
	Humanoid:ChangeState(Enum.HumanoidStateType.Running)
end

flyBtn.MouseButton1Click:Connect(function()
	flying = not flying
	flyBtn.Text = flying and "🛩️ Fly (ON)" or "🛩️ Fly (OFF)"

	if flying then
		startFly()
	else
		stopFly()
	end
end)

UIS.InputBegan:Connect(function(i,gp)
	if gp then return end
	if i.KeyCode == Enum.KeyCode.W then move.f = 1 end
	if i.KeyCode == Enum.KeyCode.S then move.b = 1 end
	if i.KeyCode == Enum.KeyCode.A then move.l = 1 end
	if i.KeyCode == Enum.KeyCode.D then move.r = 1 end
	if i.KeyCode == Enum.KeyCode.Space then move.u = 1 end
	if i.KeyCode == Enum.KeyCode.LeftControl then move.d = 1 end
end)

UIS.InputEnded:Connect(function(i)
	if i.KeyCode == Enum.KeyCode.W then move.f = 0 end
	if i.KeyCode == Enum.KeyCode.S then move.b = 0 end
	if i.KeyCode == Enum.KeyCode.A then move.l = 0 end
	if i.KeyCode == Enum.KeyCode.D then move.r = 0 end
	if i.KeyCode == Enum.KeyCode.Space then move.u = 0 end
	if i.KeyCode == Enum.KeyCode.LeftControl then move.d = 0 end
end)

RunService.RenderStepped:Connect(function()
	if not flying or not bv or not bg then return end

	local dir =
		(Camera.CFrame.LookVector * (move.f - move.b)) +
		(Camera.CFrame.RightVector * (move.r - move.l)) +
		(Vector3.new(0,1,0) * (move.u - move.d))

	if dir.Magnitude > 0 then
		bv.Velocity = dir.Unit * flySpeed
	else
		bv.Velocity = Vector3.zero
	end

	bg.CFrame = Camera.CFrame
end)

-- RESPAWN SAFE
LP.CharacterAdded:Connect(function(c)
	Char = c
	Humanoid = Char:WaitForChild("Humanoid")
	HRP = Char:WaitForChild("HumanoidRootPart")
	if flying then
		stopFly()
		startFly()
	end
end)

end

------------------------------------------------
-- 🔓 LIBERAÇÃO
------------------------------------------------
repeat task.wait() until keyValidated
startHub()
