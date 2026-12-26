local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local StarterPlayer = game:GetService("StarterPlayer")

local function ResetFolder(parent, name)
	local old = parent:FindFirstChild(name)
	if old then
		old:Destroy()
	end
	local folder = Instance.new("Folder")
	folder.Name = name
	folder.Parent = parent
	return folder
end

local function ResetScript(parent, name, className, source)
	local old = parent:FindFirstChild(name)
	if old then
		old:Destroy()
	end
	local instance = Instance.new(className)
	instance.Name = name
	instance.Parent = parent
	instance.Source = source
	return instance
end

print("Installation Shinobi Reroll en cours...")

local shared = ResetFolder(ReplicatedStorage, "Shared")
local services = ResetFolder(ServerStorage, "Services")
local playerScripts = StarterPlayer:FindFirstChild("StarterPlayerScripts")
if not playerScripts then
	playerScripts = Instance.new("Folder")
	playerScripts.Name = "StarterPlayerScripts"
	playerScripts.Parent = StarterPlayer
end

ResetScript(shared, "Config", "ModuleScript", [==[return {
	RerollCost = 100,
	DuplicateRefund = 50,
	StartingShards = 500,
	FarmCooldown = 60,
	FarmMin = 40,
	FarmMax = 120,
	MaxTechniqueSlots = 3,
	DummyMaxHealth = 1000,
	DummyRespawnDelay = 5,
	SaveDebounce = 5,
	DataStoreName = "ShinobiProfiles",
}
]==])

ResetScript(shared, "Rarities", "ModuleScript", [==[return {
	Common = {
		Name = "Commun",
		Color = Color3.fromRGB(170, 170, 170),
		Weight = 5000,
		Multiplier = 1,
	},
	Rare = {
		Name = "Rare",
		Color = Color3.fromRGB(80, 140, 255),
		Weight = 3000,
		Multiplier = 1.2,
	},
	Epic = {
		Name = "Épique",
		Color = Color3.fromRGB(170, 80, 255),
		Weight = 1200,
		Multiplier = 1.5,
	},
	Legendary = {
		Name = "Légendaire",
		Color = Color3.fromRGB(255, 170, 40),
		Weight = 400,
		Multiplier = 2,
	},
	Mythic = {
		Name = "Mythique",
		Color = Color3.fromRGB(255, 60, 60),
		Weight = 50,
		Multiplier = 3,
	},
}
]==])

ResetScript(shared, "Database", "ModuleScript", [==[local Items = {
	{ Id = "boule_de_feu", Name = "Boule de Feu", Type = "Jutsu", Rarity = "Common", Element = "Feu", Damage = 8, Cooldown = 3, Power = 10, Description = "Lance une boule de feu enflammée." },
	{ Id = "clone_dombre", Name = "Clon d'Ombre", Type = "Jutsu", Rarity = "Common", Element = "Ombre", Damage = 5, Cooldown = 12, Power = 10, Description = "Crée un clone pour distraire l'ennemi." },
	{ Id = "projection_eau", Name = "Projection d'Eau", Type = "Jutsu", Rarity = "Common", Element = "Eau", Damage = 6, Cooldown = 3, Power = 10, Description = "Projette un jet d'eau pressurisé." },
	{ Id = "mur_de_terre", Name = "Mur de Terre", Type = "Jutsu", Rarity = "Common", Element = "Terre", Damage = 7, Cooldown = 5, Power = 10, Description = "Forme un mur de pierres compact." },
	{ Id = "lame_de_vent", Name = "Lame de Vent", Type = "Jutsu", Rarity = "Common", Element = "Vent", Damage = 7, Cooldown = 3, Power = 10, Description = "Décoche une lame coupante de vent." },
	{ Id = "decharge", Name = "Décharge", Type = "Jutsu", Rarity = "Common", Element = "Foudre", Damage = 7, Cooldown = 4, Power = 10, Description = "Libère une petite décharge électrique." },

	{ Id = "chidori", Name = "Chidori", Type = "Jutsu", Rarity = "Rare", Element = "Foudre", Damage = 20, Cooldown = 6, Power = 25, Description = "Lance une lance d'éclairs concentrée." },
	{ Id = "grande_boule_de_feu", Name = "Grande Boule de Feu", Type = "Jutsu", Rarity = "Rare", Element = "Feu", Damage = 18, Cooldown = 5, Power = 25, Description = "Une boule de feu beaucoup plus massive." },
	{ Id = "lame_eau_tranchante", Name = "Lame d'Eau Tranchante", Type = "Jutsu", Rarity = "Rare", Element = "Eau", Damage = 16, Cooldown = 5, Power = 25, Description = "Une lame d'eau affûtée comme du verre." },
	{ Id = "rafale_sable", Name = "Rafale de Sable", Type = "Jutsu", Rarity = "Rare", Element = "Vent", Damage = 15, Cooldown = 5, Power = 25, Description = "Envoie une rafale de sable abrasive." },
	{ Id = "pierres_vivantes", Name = "Pierres Vivantes", Type = "Jutsu", Rarity = "Rare", Element = "Terre", Damage = 14, Cooldown = 6, Power = 25, Description = "Des rochers prennent vie et foncent sur l'ennemi." },

	{ Id = "rasenshuriken", Name = "Rasenshuriken", Type = "Jutsu", Rarity = "Epic", Element = "Vent", Damage = 30, Cooldown = 8, Power = 50, Description = "Une lame en forme d'obus tournoyant." },
	{ Id = "lame_fulminante", Name = "Lame Fulminante", Type = "Jutsu", Rarity = "Epic", Element = "Foudre", Damage = 32, Cooldown = 8, Power = 50, Description = "Une lame forgée dans la foudre." },
	{ Id = "mur_lave", Name = "Mur de Lave", Type = "Jutsu", Rarity = "Epic", Element = "Feu", Damage = 28, Cooldown = 7, Power = 50, Description = "Élève un mur de lave incandescente." },
	{ Id = "tornado_sable", Name = "Tornade de Sable Géante", Type = "Jutsu", Rarity = "Epic", Element = "Vent", Damage = 27, Cooldown = 8, Power = 50, Description = "Un vortex de sable dévastateur." },
	{ Id = "tsunami", Name = "Vague Tsunami", Type = "Jutsu", Rarity = "Epic", Element = "Eau", Damage = 29, Cooldown = 8, Power = 50, Description = "Une vague géante submersive." },

	{ Id = "rasengan", Name = "Rasengan", Type = "Jutsu", Rarity = "Legendary", Element = "Feu", Damage = 50, Cooldown = 12, Power = 100, Description = "Une sphère de chakra enflammée qui tourne." },
	{ Id = "cent_lames_eau", Name = "Cent Lames d'Eau", Type = "Jutsu", Rarity = "Legendary", Element = "Eau", Damage = 45, Cooldown = 10, Power = 100, Description = "Des centaines de lames d'eau." },
	{ Id = "seisme_pierre", Name = "Séisme de Pierre", Type = "Jutsu", Rarity = "Legendary", Element = "Terre", Damage = 48, Cooldown = 12, Power = 100, Description = "Fracture le sol et provoque un séisme." },
	{ Id = "tempete_lames_vent", Name = "Tempête de Lames de Vent", Type = "Jutsu", Rarity = "Legendary", Element = "Vent", Damage = 46, Cooldown = 10, Power = 100, Description = "Une tempête de lames tranchantes." },
	{ Id = "orage_celeste", Name = "Orage Céleste", Type = "Jutsu", Rarity = "Legendary", Element = "Foudre", Damage = 47, Cooldown = 12, Power = 100, Description = "Provoque un orage destructeur sur l'ennemi." },

	{ Id = "lame_orange_supreme", Name = "Lame d'Orage Suprême", Type = "Jutsu", Rarity = "Mythic", Element = "Foudre", Damage = 75, Cooldown = 15, Power = 200, Description = "Une lame d'éclairs d'une puissance colossale." },
	{ Id = "boule_feu_solaire", Name = "Boule de Feu Solaire", Type = "Jutsu", Rarity = "Mythic", Element = "Feu", Damage = 78, Cooldown = 15, Power = 200, Description = "Une petite étoile enflammée." },
	{ Id = "tsunami_supreme", Name = "Tsunami Suprême", Type = "Jutsu", Rarity = "Mythic", Element = "Eau", Damage = 72, Cooldown = 15, Power = 200, Description = "Un mur d'eau capable de tout submerger." },
	{ Id = "cyclone_annihilateur", Name = "Cyclone Annihilateur", Type = "Jutsu", Rarity = "Mythic", Element = "Vent", Damage = 74, Cooldown = 15, Power = 200, Description = "Un cyclone qui balaie tout sur son passage." },
	{ Id = "montagne_vivante", Name = "Montagne Vivante Suprême", Type = "Jutsu", Rarity = "Mythic", Element = "Terre", Damage = 70, Cooldown = 15, Power = 200, Description = "Une montagne entière qui s'écroule." },

	{ Id = "sens_chakra", Name = "Sens du Chakra", Type = "KekkeiGenkai", Rarity = "Rare", Element = "Aucun", Damage = 0, Cooldown = 0, Power = 30, Description = "Perçoit le chakra des autres Shinobis. Passif." },
	{ Id = "peau_de_pierre", Name = "Peau de Pierre", Type = "KekkeiGenkai", Rarity = "Rare", Element = "Terre", Damage = 0, Cooldown = 0, Power = 30, Description = "Durcit sa peau et la rend aussi dure que la pierre. Passif." },

	{ Id = "goka_mekkyu", Name = "Goka Mekkyu", Type = "KekkeiGenkai", Rarity = "Epic", Element = "Feu", Damage = 35, Cooldown = 10, Power = 60, Description = "Fait exploser l'ennemi de l'intérieur." },
	{ Id = "ecorce_supreme", Name = "Peau d'Écorce Suprême", Type = "KekkeiGenkai", Rarity = "Epic", Element = "Terre", Damage = 0, Cooldown = 0, Power = 60, Description = "Recouvre son corps d'une écorce incassable. Passif." },

	{ Id = "sharingan", Name = "Sharingan", Type = "KekkeiGenkai", Rarity = "Legendary", Element = "Aucun", Damage = 0, Cooldown = 0, Power = 120, Description = "Perçoit et copie les techniques adverses. Passif." },
	{ Id = "byakugan", Name = "Byakugan", Type = "KekkeiGenkai", Rarity = "Legendary", Element = "Aucun", Damage = 0, Cooldown = 0, Power = 120, Description = "Voit à 360 degrés, même à travers les obstacles. Passif." },
	{ Id = "kagutsuchi", Name = "Kagutsuchi", Type = "KekkeiGenkai", Rarity = "Legendary", Element = "Feu", Damage = 55, Cooldown = 12, Power = 120, Description = "Forge une flamme bleue noire inextinguible." },

	{ Id = "rinnegan", Name = "Rinnegan", Type = "KekkeiGenkai", Rarity = "Mythic", Element = "Aucun", Damage = 0, Cooldown = 0, Power = 250, Description = "L'œil de tous les mondes. Passif." },
	{ Id = "mangekyo_sharingan", Name = "Mangekyo Sharingan", Type = "KekkeiGenkai", Rarity = "Mythic", Element = "Ombre", Damage = 0, Cooldown = 0, Power = 250, Description = "L'éveil ultime du Sharingan. Passif." },
	{ Id = "amaterasu", Name = "Amaterasu", Type = "KekkeiGenkai", Rarity = "Mythic", Element = "Feu", Damage = 80, Cooldown = 15, Power = 250, Description = "Des flammes noires qui brûlent à l'infini." },

	{ Id = "hokage", Name = "Hokage", Type = "Kage", Rarity = "Legendary", Element = "Feu", Damage = 0, Cooldown = 0, Power = 500, Description = "Titre de Kage du village Feu. Passif." },
	{ Id = "kazekage", Name = "Kazekage", Type = "Kage", Rarity = "Legendary", Element = "Vent", Damage = 0, Cooldown = 0, Power = 500, Description = "Titre de Kage du village Sable. Passif." },
	{ Id = "mizukage", Name = "Mizukage", Type = "Kage", Rarity = "Legendary", Element = "Eau", Damage = 0, Cooldown = 0, Power = 500, Description = "Titre de Kage du village Eau. Passif." },
	{ Id = "tsuchikage", Name = "Tsuchikage", Type = "Kage", Rarity = "Legendary", Element = "Terre", Damage = 0, Cooldown = 0, Power = 500, Description = "Titre de Kage du village Terre. Passif." },
	{ Id = "raikage", Name = "Raikage", Type = "Kage", Rarity = "Legendary", Element = "Foudre", Damage = 0, Cooldown = 0, Power = 500, Description = "Titre de Kage du village Foudre. Passif." },
	{ Id = "kage_supreme", Name = "Kage Suprême", Type = "Kage", Rarity = "Mythic", Element = "Ombre", Damage = 0, Cooldown = 0, Power = 1000, Description = "La somme de tous les Kage. Passif." },
}

local byId = {}
for _, item in ipairs(Items) do
	byId[item.Id] = item
end

local Database = {}

function Database.GetAll()
	return Items
end

function Database.GetById(id)
	return byId[id]
end

return Database
]==])

ResetScript(shared, "Remotes", "ModuleScript", [==[return {
	ProfileUpdate = "ShinobiProfileUpdate",
	SyncRequest = "ShinobiSyncRequest",
	Reroll = "ShinobiReroll",
	RerollResult = "ShinobiRerollResult",
	Farm = "ShinobiFarm",
	FarmResult = "ShinobiFarmResult",
	Equip = "ShinobiEquip",
	Unequip = "ShinobiUnequip",
	UseJutsu = "ShinobiUseJutsu",
	JutsuResult = "ShinobiJutsuResult",
}
]==])

ResetScript(services, "ProfileService", "ModuleScript", [==[local Players = game:GetService("Players")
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

local function PublicProfile(profile)
	return {
		Shards = profile.Shards,
		Inventory = profile.Inventory,
		Equipped = profile.Equipped,
		KageEquipped = profile.KageEquipped,
		LastFarm = profile.LastFarm,
		TotalRerolls = profile.TotalRerolls,
		Power = ComputePower(profile),
	}
end

function ProfileService.Sync(player)
	local profile = profiles[player]
	if not profile then
		return
	end
	local remote = ReplicatedStorage:FindFirstChild(Remotes.ProfileUpdate)
	if remote then
		remote:FireClient(player, PublicProfile(profile))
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
]==])

ResetScript(services, "TrainingService", "ModuleScript", [==[local ReplicatedStorage = game:GetService("ReplicatedStorage")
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
	CreateDummy(Vector3.new(0, 5, 20))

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
]==])

ResetScript(services, "RerollService", "ModuleScript", [==[local ReplicatedStorage = game:GetService("ReplicatedStorage")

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
]==])

ResetScript(services, "InventoryService", "ModuleScript", [==[local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")
local Workspace = game:GetService("Workspace")

local shared = ReplicatedStorage:WaitForChild("Shared")
local Config = require(shared:WaitForChild("Config"))
local Database = require(shared:WaitForChild("Database"))
local Remotes = require(shared:WaitForChild("Remotes"))
local ProfileService = require(script.Parent:WaitForChild("ProfileService"))
local TrainingService = require(script.Parent:WaitForChild("TrainingService"))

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
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		params.FilterDescendantsInstances = { character }
		local hit = Workspace:Raycast(root.Position, root.CFrame.LookVector * 100, params)
		if hit and CollectionService:HasTag(hit.Instance, "TrainingDummy") then
			local remaining = TrainingService.DamageDummy(hit.Instance, item.Damage)
			if remaining ~= nil then
				result.Hit = true
				result.Damage = item.Damage
				result.DummyHealth = remaining
			end
		end
	end
	resultRemote:FireClient(player, result)
end

function InventoryService.Start()
	ReplicatedStorage:WaitForChild(Remotes.Equip).OnServerEvent:Connect(OnEquip)
	ReplicatedStorage:WaitForChild(Remotes.Unequip).OnServerEvent:Connect(OnUnequip)
	ReplicatedStorage:WaitForChild(Remotes.UseJutsu).OnServerEvent:Connect(OnUseJutsu)
end

return InventoryService
]==])

ResetScript(ServerScriptService, "Bootstrap", "Script", [==[local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")

local shared = ReplicatedStorage:WaitForChild("Shared")
local Remotes = require(shared:WaitForChild("Remotes"))

for _, remoteName in pairs(Remotes) do
	if not ReplicatedStorage:FindFirstChild(remoteName) then
		local remote = Instance.new("RemoteEvent")
		remote.Name = remoteName
		remote.Parent = ReplicatedStorage
	end
end

local services = ServerStorage:WaitForChild("Services")
local ProfileService = require(services:WaitForChild("ProfileService"))
local TrainingService = require(services:WaitForChild("TrainingService"))
local RerollService = require(services:WaitForChild("RerollService"))
local InventoryService = require(services:WaitForChild("InventoryService"))

ProfileService.Start()
TrainingService.Start()
RerollService.Start()
InventoryService.Start()
]==])

ResetScript(playerScripts, "UIUtils", "ModuleScript", [==[local UIUtils = {}

function UIUtils.Create(className, parent, props)
	local instance = Instance.new(className)
	for key, value in pairs(props or {}) do
		instance[key] = value
	end
	instance.Parent = parent
	return instance
end

function UIUtils.Corner(parent, radius)
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, radius or 8)
	corner.Parent = parent
	return corner
end

return UIUtils
]==])

ResetScript(playerScripts, "StatsGui", "LocalScript", [==[local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local shared = ReplicatedStorage:WaitForChild("Shared")
local Config = require(shared:WaitForChild("Config"))
local Database = require(shared:WaitForChild("Database"))
local Remotes = require(shared:WaitForChild("Remotes"))
local UIUtils = require(script.Parent:WaitForChild("UIUtils"))

local screenGui = UIUtils.Create("ScreenGui", player:WaitForChild("PlayerGui"), { Name = "ShinobiStats" })

local panel = UIUtils.Create("Frame", screenGui, {
	Name = "StatsPanel",
	Size = UDim2.fromOffset(280, 150),
	Position = UDim2.fromOffset(10, 10),
	BackgroundColor3 = Color3.fromRGB(30, 30, 40),
	BorderSizePixel = 0,
})
UIUtils.Corner(panel, 8)

local function MakeLabel(name, position)
	return UIUtils.Create("TextLabel", panel, {
		Name = name,
		Size = UDim2.fromOffset(260, 24),
		Position = position,
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		TextSize = 18,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = Color3.fromRGB(230, 230, 230),
		Text = "...",
	})
end

local shardsLabel = MakeLabel("ShardsLabel", UDim2.fromOffset(10, 10))
local powerLabel = MakeLabel("PowerLabel", UDim2.fromOffset(10, 36))
local kageLabel = MakeLabel("KageLabel", UDim2.fromOffset(10, 62))

local farmButton = UIUtils.Create("TextButton", panel, {
	Name = "FarmButton",
	Size = UDim2.fromOffset(260, 36),
	Position = UDim2.fromOffset(10, 100),
	BackgroundColor3 = Color3.fromRGB(60, 120, 200),
	Font = Enum.Font.GothamBold,
	TextSize = 16,
	Text = "Entraînement (+éclats)",
	TextColor3 = Color3.fromRGB(255, 255, 255),
})
UIUtils.Corner(farmButton, 6)

local profile = nil
local farmReadyAt = 0

local function Refresh()
	if not profile then
		return
	end
	shardsLabel.Text = "Éclats : " .. profile.Shards
	powerLabel.Text = "Puissance : " .. profile.Power
	local kageText = "Kage : aucun"
	if profile.KageEquipped then
		for _, owned in ipairs(profile.Inventory) do
			if owned.UID == profile.KageEquipped then
				local item = Database.GetById(owned.Id)
				if item then
					kageText = "Kage : " .. item.Name
				end
			end
		end
	end
	kageLabel.Text = kageText
	farmReadyAt = (profile.LastFarm or 0) + Config.FarmCooldown
end

ReplicatedStorage:WaitForChild(Remotes.ProfileUpdate).OnClientEvent:Connect(function(data)
	profile = data
	Refresh()
end)

ReplicatedStorage:WaitForChild(Remotes.FarmResult).OnClientEvent:Connect(function(result)
	farmReadyAt = result.ReadyAt
end)

farmButton.Activated:Connect(function()
	ReplicatedStorage:WaitForChild(Remotes.Farm):FireServer()
end)

task.spawn(function()
	local syncRequest = ReplicatedStorage:WaitForChild(Remotes.SyncRequest)
	syncRequest:FireServer()
	while true do
		task.wait(0.5)
		local remaining = farmReadyAt - os.time()
		if remaining > 0 then
			farmButton.Text = "Recharge : " .. math.ceil(remaining) .. " s"
		else
			farmButton.Text = "Entraînement (+éclats)"
		end
	end
end)
]==])

ResetScript(playerScripts, "RerollGui", "LocalScript", [==[local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local shared = ReplicatedStorage:WaitForChild("Shared")
local Config = require(shared:WaitForChild("Config"))
local Database = require(shared:WaitForChild("Database"))
local Rarities = require(shared:WaitForChild("Rarities"))
local Remotes = require(shared:WaitForChild("Remotes"))
local UIUtils = require(script.Parent:WaitForChild("UIUtils"))

local screenGui = UIUtils.Create("ScreenGui", player:WaitForChild("PlayerGui"), { Name = "ShinobiReroll" })

local panel = UIUtils.Create("Frame", screenGui, {
	Name = "RerollPanel",
	Size = UDim2.fromOffset(320, 210),
	Position = UDim2.fromOffset(-330, -220),
	AnchorPoint = Vector2.new(1, 1),
	BackgroundColor3 = Color3.fromRGB(30, 30, 40),
	BorderSizePixel = 0,
})
UIUtils.Corner(panel, 8)

local titleLabel = UIUtils.Create("TextLabel", panel, {
	Name = "Title",
	Size = UDim2.fromOffset(300, 30),
	Position = UDim2.fromOffset(10, 10),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	TextSize = 20,
	TextColor3 = Color3.fromRGB(255, 255, 255),
	Text = "Reroll de techniques",
})

local rouletteLabel = UIUtils.Create("TextLabel", panel, {
	Name = "Roulette",
	Size = UDim2.fromOffset(300, 40),
	Position = UDim2.fromOffset(10, 50),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	TextSize = 22,
	TextColor3 = Color3.fromRGB(200, 200, 200),
	Text = " ? ? ? ",
})

local resultLabel = UIUtils.Create("TextLabel", panel, {
	Name = "Result",
	Size = UDim2.fromOffset(300, 30),
	Position = UDim2.fromOffset(10, 95),
	BackgroundTransparency = 1,
	Font = Enum.Font.Gotham,
	TextSize = 16,
	TextWrapped = true,
	TextColor3 = Color3.fromRGB(200, 200, 200),
	Text = "",
})

local rerollButton = UIUtils.Create("TextButton", panel, {
	Name = "RerollButton",
	Size = UDim2.fromOffset(300, 40),
	Position = UDim2.fromOffset(10, 155),
	BackgroundColor3 = Color3.fromRGB(140, 60, 200),
	Font = Enum.Font.GothamBold,
	TextSize = 18,
	Text = "Reroll (" .. Config.RerollCost .. " éclats)",
	TextColor3 = Color3.fromRGB(255, 255, 255),
})
UIUtils.Corner(rerollButton, 6)

local rolling = false

local function PlayRoulette(result)
	rolling = true
	rerollButton.Active = false
	local items = Database.GetAll()
	local startTime = os.clock()
	task.spawn(function()
		while os.clock() - startTime < 2.5 do
			local item = items[math.random(1, #items)]
			rouletteLabel.Text = item.Name
			rouletteLabel.TextColor3 = Rarities[item.Rarity].Color
			task.wait(0.08)
		end
		local item = Database.GetById(result.Id)
		rouletteLabel.Text = item.Name
		rouletteLabel.TextColor3 = Rarities[item.Rarity].Color
		if result.IsNew then
			resultLabel.Text = Rarities[item.Rarity].Name .. " : nouvelle technique obtenue !"
			resultLabel.TextColor3 = Color3.fromRGB(120, 255, 120)
		else
			resultLabel.Text = "Doublon : +" .. result.Refund .. " éclats remboursés."
			resultLabel.TextColor3 = Color3.fromRGB(255, 200, 120)
		end
		rolling = false
		rerollButton.Active = true
	end)
end

rerollButton.Activated:Connect(function()
	if rolling then
		return
	end
	resultLabel.Text = ""
	ReplicatedStorage:WaitForChild(Remotes.Reroll):FireServer()
end)

ReplicatedStorage:WaitForChild(Remotes.RerollResult).OnClientEvent:Connect(function(result)
	if result.Error then
		resultLabel.Text = result.Error
		resultLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
		return
	end
	PlayRoulette(result)
end)
]==])

ResetScript(playerScripts, "InventoryGui", "LocalScript", [==[local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local shared = ReplicatedStorage:WaitForChild("Shared")
local Config = require(shared:WaitForChild("Config"))
local Database = require(shared:WaitForChild("Database"))
local Rarities = require(shared:WaitForChild("Rarities"))
local Remotes = require(shared:WaitForChild("Remotes"))
local UIUtils = require(script.Parent:WaitForChild("UIUtils"))

local RarityOrder = { Mythic = 5, Legendary = 4, Epic = 3, Rare = 2, Common = 1 }
local TypeNames = { Jutsu = "Jutsu", KekkeiGenkai = "Kekkei Genkai", Kage = "Kage" }

local screenGui = UIUtils.Create("ScreenGui", player:WaitForChild("PlayerGui"), { Name = "ShinobiInventory" })

local toggleButton = UIUtils.Create("TextButton", screenGui, {
	Name = "ToggleButton",
	Size = UDim2.fromOffset(120, 40),
	Position = UDim2.new(1, -130, 0, 10),
	BackgroundColor3 = Color3.fromRGB(60, 120, 200),
	Font = Enum.Font.GothamBold,
	TextSize = 16,
	Text = "Inventaire",
	TextColor3 = Color3.fromRGB(255, 255, 255),
})
UIUtils.Corner(toggleButton, 6)

local panel = UIUtils.Create("Frame", screenGui, {
	Name = "InventoryPanel",
	Size = UDim2.fromOffset(440, 540),
	Position = UDim2.new(1, -10, 0.5, 0),
	AnchorPoint = Vector2.new(1, 0.5),
	BackgroundColor3 = Color3.fromRGB(30, 30, 40),
	BorderSizePixel = 0,
	Visible = false,
})
UIUtils.Corner(panel, 8)

local function MakeLabel(name, text, position, size)
	return UIUtils.Create("TextLabel", panel, {
		Name = name,
		Text = text,
		Position = position,
		Size = size,
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		TextSize = 16,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = Color3.fromRGB(220, 220, 220),
	})
end

MakeLabel("Title", "Inventaire", UDim2.fromOffset(10, 10), UDim2.fromOffset(420, 30))
MakeLabel("EquippedTitle", "Équipé", UDim2.fromOffset(10, 45), UDim2.fromOffset(420, 24))

local slotButtons = {}
local useButtons = {}

local function MakeSlotButton(name, position, width)
	local button = UIUtils.Create("TextButton", panel, {
		Name = name,
		Size = UDim2.fromOffset(width, 34),
		Position = position,
		BackgroundColor3 = Color3.fromRGB(50, 50, 65),
		Font = Enum.Font.Gotham,
		TextSize = 15,
		Text = "...",
		TextColor3 = Color3.fromRGB(180, 180, 180),
	})
	UIUtils.Corner(button, 6)
	return button
end

for slot = 1, Config.MaxTechniqueSlots do
	local y = 75 + (slot - 1) * 40
	slotButtons[slot] = MakeSlotButton("Slot" .. slot, UDim2.fromOffset(10, y), 300)
	useButtons[slot] = UIUtils.Create("TextButton", panel, {
		Name = "Use" .. slot,
		Size = UDim2.fromOffset(110, 34),
		Position = UDim2.fromOffset(315, y),
		BackgroundColor3 = Color3.fromRGB(60, 120, 200),
		Font = Enum.Font.GothamBold,
		TextSize = 14,
		Text = "Utiliser",
		TextColor3 = Color3.fromRGB(255, 255, 255),
	})
	UIUtils.Corner(useButtons[slot], 6)
end

slotButtons.Kage = MakeSlotButton("KageSlot", UDim2.fromOffset(10, 195), 420)

local messageLabel = MakeLabel("Message", "", UDim2.fromOffset(10, 235), UDim2.fromOffset(420, 40))
messageLabel.TextWrapped = true

MakeLabel("ListTitle", "Techniques possédées (clic pour équiper)", UDim2.fromOffset(10, 280), UDim2.fromOffset(420, 24))

local listFrame = UIUtils.Create("ScrollingFrame", panel, {
	Name = "ItemList",
	Size = UDim2.fromOffset(420, 210),
	Position = UDim2.fromOffset(10, 310),
	BackgroundColor3 = Color3.fromRGB(40, 40, 55),
	BorderSizePixel = 0,
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
})
UIUtils.Corner(listFrame, 6)
UIUtils.Create("UIListLayout", listFrame, {
	SortOrder = Enum.SortOrder.LayoutOrder,
	Padding = UDim.new(0, 4),
})

local hitMarker = UIUtils.Create("TextLabel", screenGui, {
	Name = "HitMarker",
	Size = UDim2.fromOffset(200, 60),
	Position = UDim2.fromScale(0.5, 0.4),
	AnchorPoint = Vector2.new(0.5, 0.5),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	TextSize = 36,
	TextColor3 = Color3.fromRGB(255, 80, 80),
	Text = "",
})

local profile = nil
local pendingSlot = nil
local slotReadyAt = {}

local function ItemByUID(uid)
	if not profile or not uid or uid == 0 then
		return nil
	end
	for _, owned in ipairs(profile.Inventory) do
		if owned.UID == uid then
			return Database.GetById(owned.Id), owned
		end
	end
	return nil
end

local function RefreshSlots()
	for slot = 1, Config.MaxTechniqueSlots do
		local item = ItemByUID(profile and profile.Equipped[slot])
		if item then
			slotButtons[slot].Text = "Slot " .. slot .. " : " .. item.Name
			slotButtons[slot].TextColor3 = Rarities[item.Rarity].Color
		else
			slotButtons[slot].Text = "Slot " .. slot .. " : vide"
			slotButtons[slot].TextColor3 = Color3.fromRGB(180, 180, 180)
		end
	end
	local kageItem = ItemByUID(profile and profile.KageEquipped)
	if kageItem then
		slotButtons.Kage.Text = "Kage : " .. kageItem.Name
		slotButtons.Kage.TextColor3 = Rarities[kageItem.Rarity].Color
	else
		slotButtons.Kage.Text = "Kage : aucun"
		slotButtons.Kage.TextColor3 = Color3.fromRGB(180, 180, 180)
	end
end

local function RebuildList()
	for _, child in ipairs(listFrame:GetChildren()) do
		if child:IsA("TextButton") then
			child:Destroy()
		end
	end
	if not profile then
		return
	end
	local entries = {}
	for _, owned in ipairs(profile.Inventory) do
		local item = Database.GetById(owned.Id)
		if item then
			table.insert(entries, { Owned = owned, Item = item })
		end
	end
	table.sort(entries, function(a, b)
		if a.Item.Rarity == b.Item.Rarity then
			return a.Item.Name < b.Item.Name
		end
		return RarityOrder[a.Item.Rarity] > RarityOrder[b.Item.Rarity]
	end)
	for order, entry in ipairs(entries) do
		local item = entry.Item
		local button = UIUtils.Create("TextButton", listFrame, {
			Name = "Item_" .. item.Id,
			Size = UDim2.new(1, -20, 0, 34),
			LayoutOrder = order,
			BackgroundColor3 = Color3.fromRGB(50, 50, 65),
			Font = Enum.Font.Gotham,
			TextSize = 15,
			TextXAlignment = Enum.TextXAlignment.Left,
			Text = item.Name .. "  [" .. TypeNames[item.Type] .. "]",
			TextColor3 = Rarities[item.Rarity].Color,
		})
		UIUtils.Corner(button, 6)
		button.Activated:Connect(function()
			local slot = "Kage"
			if item.Type ~= "Kage" then
				slot = 1
				for s = 1, Config.MaxTechniqueSlots do
					if not profile.Equipped[s] or profile.Equipped[s] == 0 then
						slot = s
						break
					end
				end
			end
			ReplicatedStorage:WaitForChild(Remotes.Equip):FireServer({ UID = entry.Owned.UID, Slot = slot })
		end)
	end
end

local function ShowHitMarker(damage)
	hitMarker.Text = "-" .. damage
	hitMarker.TextTransparency = 0
	local tween = TweenService:Create(hitMarker, TweenInfo.new(0.8), { TextTransparency = 1 })
	tween:Play()
end

ReplicatedStorage:WaitForChild(Remotes.ProfileUpdate).OnClientEvent:Connect(function(data)
	profile = data
	RefreshSlots()
	RebuildList()
end)

for slot = 1, Config.MaxTechniqueSlots do
	slotButtons[slot].Activated:Connect(function()
		ReplicatedStorage:WaitForChild(Remotes.Unequip):FireServer({ Slot = slot })
	end)
	useButtons[slot].Activated:Connect(function()
		pendingSlot = slot
		ReplicatedStorage:WaitForChild(Remotes.UseJutsu):FireServer({ Slot = slot })
	end)
end

slotButtons.Kage.Activated:Connect(function()
	ReplicatedStorage:WaitForChild(Remotes.Unequip):FireServer({ Slot = "Kage" })
end)

toggleButton.Activated:Connect(function()
	panel.Visible = not panel.Visible
end)

ReplicatedStorage:WaitForChild(Remotes.JutsuResult).OnClientEvent:Connect(function(result)
	local slot = result.Slot or pendingSlot
	if result.Error then
		messageLabel.Text = result.Error
		if result.ReadyAt and slot then
			slotReadyAt[slot] = result.ReadyAt
		end
		return
	end
	local item = ItemByUID(profile and profile.Equipped[slot])
	if slot and item then
		slotReadyAt[slot] = os.time() + item.Cooldown
		messageLabel.Text = item.Name
	end
	if result.Hit then
		ShowHitMarker(result.Damage)
		messageLabel.Text = messageLabel.Text .. " touche le dummy : -" .. result.Damage .. " PV (reste " .. result.DummyHealth .. ")"
	elseif item then
		messageLabel.Text = messageLabel.Text .. " : aucun impact. Vise le dummy d'entraînement."
	end
end)

task.spawn(function()
	while true do
		task.wait(0.5)
		for slot = 1, Config.MaxTechniqueSlots do
			local remaining = (slotReadyAt[slot] or 0) - os.time()
			if remaining > 0 then
				useButtons[slot].Text = "Recharge " .. math.ceil(remaining) .. "s"
			else
				useButtons[slot].Text = "Utiliser"
			end
		end
	end
end)
]==])

print("Installation Shinobi Reroll terminee ! Tu peux cliquer sur Play.")
