local Players = game:GetService("Players")
local DataStoreService = game:GetService("DataStoreService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local shared = ReplicatedStorage:WaitForChild("Shared")
local Config = require(shared:WaitForChild("Config"))
local Database = require(shared:WaitForChild("Database"))
local Remotes = require(shared:WaitForChild("Remotes"))

local ProfileService = {}

local profiles = {}
local saveGenerations = {}
local dataStore = DataStoreService:GetDataStore(Config.DataStoreName)

local function DefaultProfile()
	local equipped = {}
	for slot = 1, Config.MaxTechniqueSlots do
		equipped[slot] = 0
	end
	return {
		Shards = Config.StartingShards,
		Inventory = {},
		Equipped = equipped,
		LastFarm = 0,
		TotalRerolls = 0,
		Cooldowns = {},
		NextUID = 1,
	}
end

function ProfileService.FindItem(profile, uid)
	for _, instance in ipairs(profile.Inventory) do
		if instance.UID == uid then
			return instance
		end
	end
	return nil
end

local function ComputePower(profile)
	local power = 0
	for _, uid in pairs(profile.Equipped) do
		if uid and uid ~= 0 then
			local instance = ProfileService.FindItem(profile, uid)
			local item = instance and Database.GetById(instance.Id)
			if item then
				power = power + item.Power
			end
		end
	end
	if profile.KageEquipped then
		local instance = ProfileService.FindItem(profile, profile.KageEquipped)
		local item = instance and Database.GetById(instance.Id)
		if item then
			power = power + item.Power
		end
	end
	return power
end

function ProfileService.IsAdmin(player)
	for _, id in ipairs(Config.OwnerUserIds) do
		if id == player.UserId then
			return true
		end
	end
	return false
end

local function PublicProfile(profile, player)
	return {
		Shards = profile.Shards,
		Inventory = profile.Inventory,
		Equipped = profile.Equipped,
		KageEquipped = profile.KageEquipped,
		LastFarm = profile.LastFarm,
		TotalRerolls = profile.TotalRerolls,
		Power = ComputePower(profile),
		IsAdmin = ProfileService.IsAdmin(player),
	}
end

function ProfileService.Sync(player)
	local profile = profiles[player]
	if not profile then
		return
	end
	local remote = ReplicatedStorage:FindFirstChild(Remotes.ProfileUpdate)
	if remote then
		remote:FireClient(player, PublicProfile(profile, player))
	end
end

local function Save(player)
	local profile = profiles[player]
	if not profile then
		return
	end
	local ok, err = pcall(function()
		dataStore:SetAsync(player.UserId, profile)
	end)
	if not ok then
		warn("Sauvegarde impossible pour " .. player.UserId .. " : " .. tostring(err))
	end
end

local function ScheduleSave(player)
	local generation = (saveGenerations[player] or 0) + 1
	saveGenerations[player] = generation
	task.spawn(function()
		task.wait(Config.SaveDebounce)
		if saveGenerations[player] == generation then
			Save(player)
		end
	end)
end

function ProfileService.MarkDirty(player)
	ScheduleSave(player)
	ProfileService.Sync(player)
end

local function Load(player)
	local profile = DefaultProfile()
	local ok, stored = pcall(function()
		return dataStore:GetAsync(player.UserId)
	end)
	if ok and type(stored) == "table" then
		for key, value in pairs(stored) do
			profile[key] = value
		end
	elseif not ok then
		warn("Chargement impossible pour " .. player.UserId .. " : " .. tostring(stored))
	end
	profiles[player] = profile
	ProfileService.Sync(player)
end

function ProfileService.Get(player)
	return profiles[player]
end

function ProfileService.Start()
	ReplicatedStorage:WaitForChild(Remotes.SyncRequest).OnServerEvent:Connect(function(player)
		ProfileService.Sync(player)
	end)

	Players.PlayerAdded:Connect(Load)

	Players.PlayerRemoving:Connect(function(player)
		saveGenerations[player] = (saveGenerations[player] or 0) + 1
		Save(player)
		profiles[player] = nil
		saveGenerations[player] = nil
	end)

	for _, player in ipairs(Players:GetPlayers()) do
		Load(player)
	end

	game:BindToClose(function()
		for player in pairs(profiles) do
			Save(player)
		end
	end)
end

return ProfileService
