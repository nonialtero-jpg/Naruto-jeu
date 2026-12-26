local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")
local Workspace = game:GetService("Workspace")

local shared = ReplicatedStorage:WaitForChild("Shared")
local Config = require(shared:WaitForChild("Config"))
local Remotes = require(shared:WaitForChild("Remotes"))
local ProfileService = require(script.Parent:WaitForChild("ProfileService"))

local TrainingService = {}

local dummies = {}

local function UpdateDummyGui(dummy)
	if dummy.HealthLabel then
		dummy.HealthLabel.Text = tostring(math.ceil(dummy.Health))
	end
end

local function CreateDummy(position)
	local part = Instance.new("Part")
	part.Name = "DummyEntrainement"
	part.Size = Vector3.new(2, 4, 1)
	part.Position = position
	part.Anchored = true
	part.Color = Color3.fromRGB(120, 120, 120)
	part.Parent = Workspace

	local healthLabel = Instance.new("TextLabel")
	healthLabel.Size = UDim2.fromScale(1, 0.25)
	healthLabel.Position = UDim2.fromScale(0, -0.3)
	healthLabel.BackgroundTransparency = 1
	healthLabel.TextScaled = true
	healthLabel.Font = Enum.Font.GothamBold
	healthLabel.TextColor3 = Color3.fromRGB(255, 80, 80)
	healthLabel.Text = tostring(Config.DummyMaxHealth)

	local billboard = Instance.new("BillboardGui")
	billboard.Name = "HealthGui"
	billboard.Size = UDim2.fromOffset(100, 50)
	billboard.Adornee = part
	billboard.AlwaysOnTop = true
	billboard.Parent = part
	healthLabel.Parent = billboard

	CollectionService:AddTag(part, "TrainingDummy")

	local dummy = {
		Part = part,
		Health = Config.DummyMaxHealth,
		HealthLabel = healthLabel,
	}
	dummies[part] = dummy
	return dummy
end

function TrainingService.DamageDummy(part, amount)
	local dummy = dummies[part]
	if not dummy or dummy.Health <= 0 then
		return nil
	end
	dummy.Health = math.max(0, dummy.Health - amount)
	UpdateDummyGui(dummy)
	if dummy.Health <= 0 then
		task.delay(Config.DummyRespawnDelay, function()
			if dummies[part] == dummy then
				dummy.Health = Config.DummyMaxHealth
				UpdateDummyGui(dummy)
			end
		end)
	end
	return dummy.Health
end

function TrainingService.Start()
	CreateDummy(Vector3.new(0, 5, 40))

	ReplicatedStorage:WaitForChild(Remotes.Farm).OnServerEvent:Connect(function(player)
		local profile = ProfileService.Get(player)
		if not profile then
			return
		end
		local resultRemote = ReplicatedStorage:WaitForChild(Remotes.FarmResult)
		local now = os.time()
		local readyAt = (profile.LastFarm or 0) + Config.FarmCooldown
		if now < readyAt then
			resultRemote:FireClient(player, { Ok = false, ReadyAt = readyAt })
			return
		end
		local reward = math.random(Config.FarmMin, Config.FarmMax)
		profile.LastFarm = now
		profile.Shards = profile.Shards + reward
		ProfileService.MarkDirty(player)
		resultRemote:FireClient(player, { Ok = true, Reward = reward, ReadyAt = now + Config.FarmCooldown })
	end)
end

return TrainingService
