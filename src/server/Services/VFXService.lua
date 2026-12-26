local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local shared = ReplicatedStorage:WaitForChild("Shared")
local Database = require(shared:WaitForChild("Database"))
local ProfileService = require(script.Parent:WaitForChild("ProfileService"))

local VFXService = {}

local ElementColors = {
	Feu = Color3.fromRGB(255, 110, 20),
	Eau = Color3.fromRGB(60, 140, 255),
	Vent = Color3.fromRGB(150, 255, 220),
	Terre = Color3.fromRGB(170, 130, 80),
	Foudre = Color3.fromRGB(255, 230, 60),
	Ombre = Color3.fromRGB(150, 60, 220),
	Aucun = Color3.fromRGB(255, 255, 255),
}

local EyeItems = {
	sharingan = Color3.fromRGB(255, 40, 40),
	mangekyo_sharingan = Color3.fromRGB(190, 60, 255),
	byakugan = Color3.fromRGB(80, 160, 255),
	rinnegan = Color3.fromRGB(255, 200, 40),
}

local effectsFolder = Instance.new("Folder")
effectsFolder.Name = "ShinobiEffects"
effectsFolder.Parent = Workspace

local eyeStates = {}

local function FloatText(parent, text, color)
	local billboard = Instance.new("BillboardGui")
	billboard.Name = "DamageText"
	billboard.Size = UDim2.fromOffset(120, 60)
	billboard.Adornee = parent
	billboard.AlwaysOnTop = true
	billboard.Parent = parent

	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(1, 1)
	label.Position = UDim2.fromOffset(0, 0)
	label.BackgroundTransparency = 1
	label.Font = Enum.Font.GothamBold
	label.TextScaled = true
	label.Text = text
	label.TextColor3 = color
	label.TextTransparency = 0
	label.Parent = billboard

	local tween = TweenService:Create(label, TweenInfo.new(0.9), {
		TextTransparency = 1,
		Position = UDim2.fromOffset(0, -40),
	})
	tween:Play()
end

function VFXService.Projectile(origin, target, element, damage)
	local color = ElementColors[element] or ElementColors.Aucun
	local distance = (target - origin).Magnitude
	local duration = math.max(0.15, distance / 90)
	local size = 0.8 + math.min(damage, 100) / 125

	local ball = Instance.new("Part")
	ball.Name = "Projectile"
	ball.Shape = Enum.PartType.Ball
	ball.Size = Vector3.new(size, size, size)
	ball.Color = color
	ball.Material = Enum.Material.Neon
	ball.CanCollide = false
	ball.CanQuery = false
	ball.CanTouch = false
	ball.Anchored = true
	ball.CFrame = CFrame.new(origin)
	ball.Parent = effectsFolder

	local light = Instance.new("PointLight")
	light.Color = color
	light.Brightness = 2
	light.Range = 12
	light.Parent = ball

	local emitter = Instance.new("ParticleEmitter")
	emitter.Color = ColorSequence.new(color)
	emitter.Lifetime = NumberRange.new(0.25, 0.5)
	emitter.Rate = 30
	emitter.Speed = NumberRange.new(0, 1.5)
	emitter.Size = NumberSequence.new(0.5, 0)
	emitter.LightEmission = 1
	emitter.Parent = ball

	local tween = TweenService:Create(ball, TweenInfo.new(duration), { CFrame = CFrame.new(target) })
	tween:Play()
	tween.Completed:Connect(function()
		local boom = Instance.new("Part")
		boom.Name = "Impact"
		boom.Shape = Enum.PartType.Ball
		boom.Size = Vector3.new(size * 1.5, size * 1.5, size * 1.5)
		boom.Color = color
		boom.Material = Enum.Material.Neon
		boom.CanCollide = false
		boom.CanQuery = false
		boom.CanTouch = false
		boom.Anchored = true
		boom.CFrame = CFrame.new(target)
		boom.Parent = effectsFolder

		local boomTween = TweenService:Create(boom, TweenInfo.new(0.4), {
			Size = boom.Size * 2.5,
			Transparency = 1,
		})
		boomTween:Play()

		if damage > 0 then
			FloatText(boom, "-" .. damage, color)
		end

		task.delay(1.1, function()
			boom:Destroy()
		end)
		ball:Destroy()
	end)
end

local function ClearEyes(player)
	local state = eyeStates[player]
	if state then
		if state.Connection then
			state.Connection:Disconnect()
		end
		for _, eye in ipairs(state.Eyes) do
			eye:Destroy()
		end
		eyeStates[player] = nil
	end
end

function VFXService.UpdateEyes(player)
	ClearEyes(player)
	local profile = ProfileService.Get(player)
	local character = player.Character
	if not profile or not character then
		return
	end
	local head = character:FindFirstChild("Head")
	if not head then
		return
	end
	local eyeColor
	for _, uid in pairs(profile.Equipped) do
		local instance = ProfileService.FindItem(profile, uid)
		local item = instance and Database.GetById(instance.Id)
		if item and EyeItems[item.Id] then
			eyeColor = EyeItems[item.Id]
		end
	end
	if not eyeColor then
		return
	end
	local eyes = {}
	for _, x in ipairs({ -0.35, 0.35 }) do
		local eye = Instance.new("Part")
		eye.Name = "ShinobiEyeGlow"
		eye.Shape = Enum.PartType.Ball
		eye.Size = Vector3.new(0.25, 0.25, 0.25)
		eye.Color = eyeColor
		eye.Material = Enum.Material.Neon
		eye.CanCollide = false
		eye.CanQuery = false
		eye.CanTouch = false
		eye.Anchored = true
		eye.Parent = effectsFolder
		local light = Instance.new("PointLight")
		light.Color = eyeColor
		light.Brightness = 1.5
		light.Range = 4
		light.Parent = eye
		table.insert(eyes, eye)
	end
	local connection = RunService.Heartbeat:Connect(function()
		if not head.Parent then
			ClearEyes(player)
			return
		end
		eyes[1].CFrame = head.CFrame * CFrame.new(-0.35, 0.25, -0.55)
		eyes[2].CFrame = head.CFrame * CFrame.new(0.35, 0.25, -0.55)
	end)
	eyeStates[player] = { Eyes = eyes, Connection = connection }
end

function VFXService.Start()
	Players.PlayerAdded:Connect(function(player)
		player.CharacterAdded:Connect(function()
			VFXService.UpdateEyes(player)
		end)
	end)
	Players.PlayerRemoving:Connect(function(player)
		ClearEyes(player)
	end)
	for _, player in ipairs(Players:GetPlayers()) do
		player.CharacterAdded:Connect(function()
			VFXService.UpdateEyes(player)
		end)
	end
end

return VFXService
