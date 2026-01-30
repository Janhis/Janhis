local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- Configuration
local ADMIN_ID = 9138224533
local ESP_ACTIVE = false
local AIM_ACTIVE = false
local SHOW_HP = false
local FOV_RADIUS = 150
local TRACER_WIDTH = 0.15
local AIM_SMOOTHNESS = 4
local COLOR_MODE = "Rainbow"

if LocalPlayer.UserId ~= ADMIN_ID then return end

----------------------------------------------------------------
-- FULL SCREEN BOOT OVERLAY
----------------------------------------------------------------
local ScreenGui = Instance.new("ScreenGui", LocalPlayer:WaitForChild("PlayerGui"))
ScreenGui.Name = "Elite_Hax_Suite_v8"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true 

local BootFrame = Instance.new("Frame", ScreenGui)
BootFrame.Size = UDim2.new(1, 0, 1, 0)
BootFrame.BackgroundColor3 = Color3.new(0, 0, 0)
BootFrame.ZIndex = 100 

local function startBinaryRain()
	task.spawn(function()
		while BootFrame and BootFrame.Parent and BootFrame.Visible do
			local binary = Instance.new("TextLabel", BootFrame)
			binary.Size = UDim2.new(0, 30, 0, 30)
			binary.Position = UDim2.new(math.random(), 0, -0.1, 0)
			binary.BackgroundTransparency = 1
			binary.TextColor3 = Color3.fromRGB(0, 255, 0)
			binary.Text = tostring(math.random(0, 1))
			binary.Font = Enum.Font.Code
			binary.TextSize = 22
			binary.ZIndex = 101
			local fallTime = math.random(2, 4)
			binary:TweenPosition(UDim2.new(binary.Position.X.Scale, 0, 1.1, 0), "Linear", "In", fallTime, true)
			task.delay(fallTime, function() binary:Destroy() end)
			task.wait(0.05)
		end
	end)
end

local StatusLabel = Instance.new("TextLabel", BootFrame)
StatusLabel.Size = UDim2.new(1, 0, 0, 100)
StatusLabel.Position = UDim2.new(0, 0, 0.5, -50)
StatusLabel.BackgroundTransparency = 1
StatusLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
StatusLabel.Font = Enum.Font.Code
StatusLabel.TextSize = 30
StatusLabel.ZIndex = 105
StatusLabel.Text = ">> RE-ROUTING_SIGNAL_BEAMS..."

startBinaryRain()
task.delay(2, function() StatusLabel.Text = ">> ACCESS_GRANTED." end)
task.delay(3, function() 
	TweenService:Create(BootFrame, TweenInfo.new(1), {BackgroundTransparency = 1}):Play()
	TweenService:Create(StatusLabel, TweenInfo.new(1), {TextTransparency = 1}):Play()
	task.wait(1)
	BootFrame.Visible = false
end)

----------------------------------------------------------------
-- UI CONSTRUCTION
----------------------------------------------------------------
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 280, 0, 480) 
MainFrame.Position = UDim2.new(0.5, -140, 0.5, -240)
MainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true
Instance.new("UICorner", MainFrame)
local PanelStroke = Instance.new("UIStroke", MainFrame)
PanelStroke.Thickness = 3

local function createLabel(text, pos)
	local lbl = Instance.new("TextLabel", MainFrame)
	lbl.Size = UDim2.new(0, 240, 0, 20)
	lbl.Position = pos
	lbl.BackgroundTransparency = 1
	lbl.Text = text
	lbl.TextColor3 = Color3.fromRGB(0, 255, 0)
	lbl.Font = Enum.Font.Code
	lbl.TextSize = 10
	return lbl
end

local function createBtn(txt, pos, sizeX, sizeY)
	local b = Instance.new("TextButton", MainFrame)
	b.Size = UDim2.new(0, sizeX or 240, 0, sizeY or 30)
	b.Position = pos
	b.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
	b.Text = txt
	b.TextColor3 = Color3.new(1, 1, 1)
	b.Font = Enum.Font.Code
	b.TextSize = 11
	Instance.new("UICorner", b)
	return b
end

local EspBtn = createBtn("INJECT_ESP: [OFF]", UDim2.new(0.5, -120, 0, 40), 240, 35)
local AimBtn = createBtn("LOCK_ON: [OFF]", UDim2.new(0.5, -120, 0, 80), 240, 35)
local HpBtn = createBtn("SHOW_VITALS: [OFF]", UDim2.new(0.5, -120, 0, 120), 240, 35)
local fovLbl = createLabel("> LOCK_RANGE: " .. FOV_RADIUS, UDim2.new(0.5, -120, 0, 160))
local fovM = createBtn("<<", UDim2.new(0.5, -120, 0, 180), 115, 25)
local fovP = createBtn(">>", UDim2.new(0.5, 5, 0, 180), 115, 25)
local thickLbl = createLabel("> SIGNAL_THICKNESS: " .. TRACER_WIDTH, UDim2.new(0.5, -120, 0, 210))
local thickM = createBtn("<<", UDim2.new(0.5, -120, 0, 230), 115, 25)
local thickP = createBtn(">>", UDim2.new(0.5, 5, 0, 230), 115, 25)
local smoothLbl = createLabel("> L0CK_INTERP: " .. AIM_SMOOTHNESS, UDim2.new(0.5, -120, 0, 260))
local smoothM = createBtn("<<", UDim2.new(0.5, -120, 0, 280), 115, 25)
local smoothP = createBtn(">>", UDim2.new(0.5, 5, 0, 280), 115, 25)
local colorBtn = createBtn("COLOR: RAINBOW", UDim2.new(0.5, -120, 0, 320), 240, 35)

local TogglePanelBtn = Instance.new("TextButton", ScreenGui)
TogglePanelBtn.Size = UDim2.new(0, 120, 0, 30)
TogglePanelBtn.Position = UDim2.new(0.5, -60, 0, 10)
TogglePanelBtn.Text = "[ TERMINAL ]"
TogglePanelBtn.BackgroundColor3 = Color3.new(0,0,0)
TogglePanelBtn.TextColor3 = Color3.new(0,1,0)
TogglePanelBtn.Font = Enum.Font.Code
Instance.new("UICorner", TogglePanelBtn)

----------------------------------------------------------------
-- CORE ESP ENGINE (LINE FIX)
----------------------------------------------------------------
local TracerFolder = Instance.new("Folder", workspace)
TracerFolder.Name = "Overload_Tracers"

-- Global attachment for your position
local MyAttachment = Instance.new("Attachment")

local FOVCircle = Drawing.new("Circle")
FOVCircle.Thickness = 2
FOVCircle.Transparency = 0.5

local function applyRecon(p, char)
	task.wait(1)
	local root = char:WaitForChild("HumanoidRootPart", 15)
	if not root then return end

	-- Remove old if exists
	if char:FindFirstChild("Hl_Hax") then char.Hl_Hax:Destroy() end
	if char:FindFirstChild("Hp_Hax") then char.Hp_Hax:Destroy() end

	-- Highlight
	local hl = Instance.new("Highlight", char)
	hl.Name = "Hl_Hax"
	hl.OutlineColor = Color3.new(0,0,0)
	hl.Enabled = ESP_ACTIVE
	
	-- HP Gui
	local bb = Instance.new("BillboardGui", char)
	bb.Name = "Hp_Hax"
	bb.Size = UDim2.new(0, 100, 0, 60)
	bb.AlwaysOnTop = true
	bb.StudsOffset = Vector3.new(0, 3.5, 0)
	local txt = Instance.new("TextLabel", bb)
	txt.Size = UDim2.new(1,0,1,0)
	txt.BackgroundTransparency = 1
	txt.Font = Enum.Font.Code
	txt.TextSize = 11

	-- The Beam (Line)
	local targetAtt = Instance.new("Attachment", root)
	targetAtt.Name = "EspHook"
	local beam = Instance.new("Beam", TracerFolder)
	beam.Name = p.Name .. "_Tracer"
	beam.Attachment0 = MyAttachment
	beam.Attachment1 = targetAtt
	beam.FaceCamera = true
	beam.Width0, beam.Width1 = TRACER_WIDTH, TRACER_WIDTH
	beam.Enabled = ESP_ACTIVE
end

RunService.RenderStepped:Connect(function()
	local rainbow = Color3.fromHSV((tick() * 0.3) % 1, 0.8, 1)
	local curColor = (COLOR_MODE == "Rainbow" and rainbow or (COLOR_MODE == "Red" and Color3.new(1,0,0) or (COLOR_MODE == "Green" and Color3.new(0,1,0) or Color3.new(0,0.5,1))))
	
	PanelStroke.Color = rainbow
	FOVCircle.Position = UserInputService:GetMouseLocation()
	FOVCircle.Radius = FOV_RADIUS
	FOVCircle.Visible = AIM_ACTIVE
	FOVCircle.Color = curColor

	-- IMPORTANT: Keep our attachment glued to our own character
	if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
		MyAttachment.Parent = LocalPlayer.Character.HumanoidRootPart
	end

	for _, p in pairs(Players:GetPlayers()) do
		if p ~= LocalPlayer and p.Character then
			local hl = p.Character:FindFirstChild("Hl_Hax")
			local hp = p.Character:FindFirstChild("Hp_Hax")
			local tr = TracerFolder:FindFirstChild(p.Name .. "_Tracer")
			
			if hl then hl.Enabled = ESP_ACTIVE hl.FillColor = curColor end
			if tr then 
				tr.Enabled = ESP_ACTIVE 
				tr.Color = ColorSequence.new(curColor) 
				tr.Width0, tr.Width1 = TRACER_WIDTH, TRACER_WIDTH 
				tr.Attachment0 = MyAttachment -- Forces the link to stay active
			end
			if hp and p.Character:FindFirstChild("Humanoid") then
				hp.Enabled = SHOW_HP
				local dist = math.floor((LocalPlayer.Character.HumanoidRootPart.Position - p.Character.HumanoidRootPart.Position).Magnitude)
				hp.TextLabel.Text = "VIT: " .. math.floor(p.Character.Humanoid.Health) .. "\nDIST: " .. dist
				hp.TextLabel.TextColor3 = curColor
			end
		end
	end

	if AIM_ACTIVE and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
		local target, dist = nil, FOV_RADIUS
		local mPos = UserInputService:GetMouseLocation()
		for _, p in pairs(Players:GetPlayers()) do
			if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("Head") then
				local pos, onScreen = Camera:WorldToViewportPoint(p.Character.Head.Position)
				if onScreen then
					local mag = (Vector2.new(pos.X, pos.Y) - mPos).Magnitude
					if mag < dist then target = p.Character.Head; dist = mag end
				end
			end
		end
		if target then Camera.CFrame = Camera.CFrame:Lerp(CFrame.new(Camera.CFrame.Position, target.Position), 1 / (AIM_SMOOTHNESS + 1)) end
	end
end)

----------------------------------------------------------------
-- INTERACTION
----------------------------------------------------------------
TogglePanelBtn.MouseButton1Click:Connect(function() MainFrame.Visible = not MainFrame.Visible end)
EspBtn.MouseButton1Click:Connect(function() ESP_ACTIVE = not ESP_ACTIVE EspBtn.Text = "INJECT_ESP: [" .. (ESP_ACTIVE and "ON" or "OFF") .. "]" end)
AimBtn.MouseButton1Click:Connect(function() AIM_ACTIVE = not AIM_ACTIVE AimBtn.Text = "LOCK_ON: [" .. (AIM_ACTIVE and "ON" or "OFF") .. "]" end)
HpBtn.MouseButton1Click:Connect(function() SHOW_HP = not SHOW_HP HpBtn.Text = "SHOW_VITALS: [" .. (SHOW_HP and "ON" or "OFF") .. "]" end)
fovP.MouseButton1Click:Connect(function() FOV_RADIUS = math.min(800, FOV_RADIUS + 25) fovLbl.Text = "> LOCK_RANGE: " .. FOV_RADIUS end)
fovM.MouseButton1Click:Connect(function() FOV_RADIUS = math.max(10, FOV_RADIUS - 25) fovLbl.Text = "> LOCK_RANGE: " .. FOV_RADIUS end)
thickP.MouseButton1Click:Connect(function() TRACER_WIDTH = math.min(2, TRACER_WIDTH + 0.05) thickLbl.Text = "> SIGNAL_THICKNESS: " .. string.format("%.2f", TRACER_WIDTH) end)
thickM.MouseButton1Click:Connect(function() TRACER_WIDTH = math.max(0.01, TRACER_WIDTH - 0.05) thickLbl.Text = "> SIGNAL_THICKNESS: " .. string.format("%.2f", TRACER_WIDTH) end)
smoothP.MouseButton1Click:Connect(function() AIM_SMOOTHNESS = math.min(30, AIM_SMOOTHNESS + 1) smoothLbl.Text = "> L0CK_INTERP: " .. AIM_SMOOTHNESS end)
smoothM.MouseButton1Click:Connect(function() AIM_SMOOTHNESS = math.max(0, AIM_SMOOTHNESS - 1) smoothLbl.Text = "> L0CK_INTERP: " .. AIM_SMOOTHNESS end)
colorBtn.MouseButton1Click:Connect(function() 
	local colors = {"Rainbow", "Red", "Green", "Blue"}
	local cIdx = table.find(colors, COLOR_MODE) or 1
	COLOR_MODE = colors[cIdx % #colors + 1]
	colorBtn.Text = "COLOR: " .. COLOR_MODE:upper()
end)

local function setupPlayer(p)
	if p == LocalPlayer then return end
	p.CharacterAdded:Connect(function(c) applyRecon(p, c) end)
	if p.Character then task.spawn(function() applyRecon(p, p.Character) end) end
end
for _, p in pairs(Players:GetPlayers()) do setupPlayer(p) end
Players.PlayerAdded:Connect(setupPlayer)
