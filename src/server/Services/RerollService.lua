local ReplicatedStorage = game:GetService("ReplicatedStorage")

local shared = ReplicatedStorage:WaitForChild("Shared")
local Config = require(shared:WaitForChild("Config"))
local Rarities = require(shared:WaitForChild("Rarities"))
local Database = require(shared:WaitForChild("Database"))
local Remotes = require(shared:WaitForChild("Remotes"))
local ProfileService = require(script.Parent:WaitForChild("ProfileService"))

local RerollService = {}

local TypeChances = {
	{ Type = "Kage", Chance = 5 },
	{ Type = "KekkeiGenkai", Chance = 15 },
	{ Type = "Jutsu", Chance = 80 },
}

local function RollType()
	local roll = math.random(1, 100)
	local cumulative = 0
	for _, entry in ipairs(TypeChances) do
		cumulative = cumulative + entry.Chance
		if roll <= cumulative then
			return entry.Type
		end
	end
	return "Jutsu"
end

local function RollRarity(itemType)
	local allowed = {}
	local total = 0
	for rarityName, rarity in pairs(Rarities) do
		local allowedForType = true
		if itemType == "Kage" then
			allowedForType = rarityName == "Legendary" or rarityName == "Mythic"
		elseif itemType == "KekkeiGenkai" then
			allowedForType = rarityName ~= "Common"
		end
		if allowedForType then
			table.insert(allowed, { Name = rarityName, Weight = rarity.Weight })
			total = total + rarity.Weight
		end
	end
	local roll = math.random(1, total)
	local cumulative = 0
	for _, entry in ipairs(allowed) do
		cumulative = cumulative + entry.Weight
		if roll <= cumulative then
			return entry.Name
		end
	end
	return "Common"
end

local function RollItem()
	local itemType = RollType()
	local rarityName = RollRarity(itemType)
	local candidates = {}
	for _, item in ipairs(Database.GetAll()) do
		if item.Type == itemType and item.Rarity == rarityName then
			table.insert(candidates, item)
		end
	end
	if #candidates == 0 then
		for _, item in ipairs(Database.GetAll()) do
			if item.Type == itemType then
				table.insert(candidates, item)
			end
		end
	end
	if #candidates == 0 then
		return nil
	end
	return candidates[math.random(1, #candidates)]
end

local function OwnsItem(profile, itemId)
	for _, owned in ipairs(profile.Inventory) do
		if owned.Id == itemId then
			return true
		end
	end
	return false
end

local function OnReroll(player)
	local profile = ProfileService.Get(player)
	if not profile then
		return
	end
	local resultRemote = ReplicatedStorage:WaitForChild(Remotes.RerollResult)
	if profile.Shards < Config.RerollCost then
		resultRemote:FireClient(player, { Error = "Pas assez d'éclats de chakra." })
		return
	end

	local item = RollItem()
	if not item then
		resultRemote:FireClient(player, { Error = "Aucune technique disponible." })
		return
	end

	profile.Shards = profile.Shards - Config.RerollCost
	profile.TotalRerolls = profile.TotalRerolls + 1

	local result = {
		Id = item.Id,
		Type = item.Type,
		Rarity = item.Rarity,
		IsNew = false,
		Refund = 0,
	}

	if OwnsItem(profile, item.Id) then
		profile.Shards = profile.Shards + Config.DuplicateRefund
		result.Refund = Config.DuplicateRefund
	else
		local instance = { UID = profile.NextUID, Id = item.Id }
		profile.NextUID = profile.NextUID + 1
		table.insert(profile.Inventory, instance)
		result.IsNew = true
		result.UID = instance.UID
	end

	ProfileService.MarkDirty(player)
	resultRemote:FireClient(player, result)
end

function RerollService.Start()
	ReplicatedStorage:WaitForChild(Remotes.Reroll).OnServerEvent:Connect(OnReroll)
end

return RerollService
