local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")
local Workspace = game:GetService("Workspace")

local shared = ReplicatedStorage:WaitForChild("Shared")
local Config = require(shared:WaitForChild("Config"))
local Database = require(shared:WaitForChild("Database"))
local Remotes = require(shared:WaitForChild("Remotes"))
local ProfileService = require(script.Parent:WaitForChild("ProfileService"))
local TrainingService = require(script.Parent:WaitForChild("TrainingService"))
local VFXService = require(script.Parent:WaitForChild("VFXService"))

local InventoryService = {}

local function OnEquip(player, payload)
	local profile = ProfileService.Get(player)
	if not profile or type(payload) ~= "table" then
		return
	end
	local instance = ProfileService.FindItem(profile, payload.UID)
	if not instance then
		return
	end
	local item = Database.GetById(instance.Id)
	if not item then
		return
	end
	if item.Type == "Kage" then
		if payload.Slot ~= "Kage" then
			return
		end
		profile.KageEquipped = instance.UID
	else
		local slot = payload.Slot
		if type(slot) ~= "number" or slot < 1 or slot > Config.MaxTechniqueSlots then
			return
		end
		profile.Equipped[slot] = instance.UID
	end
	ProfileService.MarkDirty(player)
	VFXService.UpdateEyes(player)
end

local function OnUnequip(player, payload)
	local profile = ProfileService.Get(player)
	if not profile or type(payload) ~= "table" then
		return
	end
	if payload.Slot == "Kage" then
		profile.KageEquipped = nil
	else
		local slot = payload.Slot
		if type(slot) ~= "number" or slot < 1 or slot > Config.MaxTechniqueSlots then
			return
		end
		profile.Equipped[slot] = 0
	end
	ProfileService.MarkDirty(player)
	VFXService.UpdateEyes(player)
end

local function OnUseJutsu(player, payload)
	local profile = ProfileService.Get(player)
	if not profile or type(payload) ~= "table" then
		return
	end
	local resultRemote = ReplicatedStorage:WaitForChild(Remotes.JutsuResult)
	local slot = payload.Slot
	local uid = type(slot) == "number" and profile.Equipped[slot]
	if not uid or uid == 0 then
		return
	end
	local instance = ProfileService.FindItem(profile, uid)
	local item = instance and Database.GetById(instance.Id)
	if not item then
		return
	end
	if item.Type ~= "Jutsu" or item.Damage <= 0 then
		resultRemote:FireClient(player, { Error = "Cette technique est passive.", Slot = slot })
		return
	end

	local now = os.time()
	local readyAt = profile.Cooldowns[item.Id] or 0
	if now < readyAt then
		resultRemote:FireClient(player, { Error = "Technique en recharge.", ReadyAt = readyAt, Slot = slot })
		return
	end
	profile.Cooldowns[item.Id] = now + item.Cooldown
	ProfileService.MarkDirty(player)

	local result = { Id = item.Id, Hit = false, Damage = 0, Slot = slot }
	local character = player.Character
	local root = character and character:FindFirstChild("HumanoidRootPart")
	if root then
		local look = root.CFrame.LookVector
		local origin = root.Position + look * 2
		local target = origin + look * 60
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		params.FilterDescendantsInstances = { character }
		local hit = Workspace:Raycast(root.Position, look * 100, params)
		if hit then
			target = hit.Position
			if CollectionService:HasTag(hit.Instance, "TrainingDummy") then
				local remaining = TrainingService.DamageDummy(hit.Instance, item.Damage)
				if remaining ~= nil then
					result.Hit = true
					result.Damage = item.Damage
					result.DummyHealth = remaining
				end
			end
		end
		VFXService.Projectile(origin, target, item.Element, result.Damage)
	end
	resultRemote:FireClient(player, result)
end

function InventoryService.Start()
	ReplicatedStorage:WaitForChild(Remotes.Equip).OnServerEvent:Connect(OnEquip)
	ReplicatedStorage:WaitForChild(Remotes.Unequip).OnServerEvent:Connect(OnUnequip)
	ReplicatedStorage:WaitForChild(Remotes.UseJutsu).OnServerEvent:Connect(OnUseJutsu)
end

return InventoryService
