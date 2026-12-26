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

local function ResetClientScript(name, className, source)
	for _, old in ipairs(playerScripts:GetChildren()) do
		if old.Name == "StatsGui" or old.Name == "RerollGui" or old.Name == "InventoryGui" then
			old:Destroy()
		end
	end
	ResetScript(playerScripts, name, className, source)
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
	OwnerUserIds = { 9511315089 },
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
	AdminAction = "ShinobiAdminAction",
	AdminResult = "ShinobiAdminResult",
	FlyInput = "ShinobiFlyInput",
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
	CreateDummy(Vector3.new(0, 3, 40))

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
]==])

ResetScript(services, "VFXService", "ModuleScript", [==[local Players = game:GetService("Players")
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
	mangekyo_sharingan = Color3.fromRGB(140, 50, 220),
	byakugan = Color3.fromRGB(80, 160, 255),
	rinnegan = Color3.fromRGB(200, 130, 255),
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
	local cf = head.CFrame
	local forward = cf.LookVector
	local right = cf.RightVector
	local up = cf.UpVector
	local center = head.Position + forward * 0.55 + up * 0.15
	local eyes = {}
	for _, side in ipairs({ -1, 1 }) do
		local eye = Instance.new("Part")
		eye.Name = "ShinobiEyeGlow"
		eye.Shape = Enum.PartType.Ball
		eye.Size = Vector3.new(0.35, 0.35, 0.35)
		eye.Color = eyeColor
		eye.Material = Enum.Material.Neon
		eye.CanCollide = false
		eye.CanQuery = false
		eye.CanTouch = false
		eye.Anchored = false
		eye.CFrame = CFrame.new(center + right * (0.35 * side))
		eye.Parent = effectsFolder
		local weld = Instance.new("WeldConstraint")
		weld.Part0 = eye
		weld.Part1 = head
		weld.Parent = eye
		local light = Instance.new("PointLight")
		light.Color = eyeColor
		light.Brightness = 1.5
		light.Range = 4
		light.Parent = eye
		table.insert(eyes, eye)
	end
	eyeStates[player] = { Eyes = eyes }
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
]==])

ResetScript(services, "AdminService", "ModuleScript", [==[local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local DataStoreService = game:GetService("DataStoreService")
local RunService = game:GetService("RunService")

local shared = ReplicatedStorage:WaitForChild("Shared")
local Database = require(shared:WaitForChild("Database"))
local Remotes = require(shared:WaitForChild("Remotes"))
local ProfileService = require(script.Parent:WaitForChild("ProfileService"))

local AdminService = {}

local banStore = DataStoreService:GetDataStore("ShinobiBans")
local states = {}
local flyDirections = {}

local function GetState(player)
	if not states[player] then
		states[player] = { Noclip = false, Invisible = false, Speed = false, Fly = false }
	end
	return states[player]
end

local function ApplyState(player)
	local state = GetState(player)
	local character = player.Character
	if not character then
		return
	end
	for _, part in ipairs(character:GetDescendants()) do
		if part:IsA("BasePart") then
			part.CanCollide = not state.Noclip
			part.Transparency = state.Invisible and 1 or 0
		end
	end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if humanoid then
		humanoid.WalkSpeed = state.Fly and 0 or (state.Speed and 48 or 16)
	end
end

local function GiveItem(profile, itemId)
	local item = Database.GetById(itemId)
	if not item then
		return "Item inconnu."
	end
	for _, owned in ipairs(profile.Inventory) do
		if owned.Id == itemId then
			return "Tu possèdes déjà : " .. item.Name
		end
	end
	local instance = { UID = profile.NextUID, Id = itemId }
	profile.NextUID = profile.NextUID + 1
	table.insert(profile.Inventory, instance)
	return "Item donné : " .. item.Name
end

local function Toggle(player, name)
	local state = GetState(player)
	state[name] = not state[name]
	if name == "Fly" and not state.Fly then
		flyDirections[player] = Vector3.zero
	end
	ApplyState(player)
	local labels = { Noclip = "Noclip", Invisible = "Invisible", Speed = "Vitesse rapide", Fly = "Vol" }
	return {
		Ok = true,
		Message = labels[name] .. " : " .. (state[name] and "ON" or "OFF"),
		Toggle = name,
		Active = state[name],
	}
end

local function BanOrUnban(action, value)
	if type(value) ~= "string" or value == "" then
		return { Ok = false, Message = "Entre un pseudo ou un UserId." }
	end
	local key
	local targetName = value
	local target = Players:FindFirstChild(value)
	if target then
		key = tostring(target.UserId)
		targetName = target.Name
	else
		local asNumber = tonumber(value)
		if asNumber then
			key = tostring(asNumber)
		else
			return { Ok = false, Message = "Joueur introuvable. Il doit être en ligne, ou donne son UserId." }
		end
	end
	local ok, err = pcall(function()
		if action == "Ban" then
			banStore:SetAsync(key, true)
		else
			banStore:UpdateAsync(key, function()
				return nil
			end)
		end
	end)
	if not ok then
		return { Ok = false, Message = "Erreur sauvegarde : " .. tostring(err) }
	end
	if action == "Ban" and target then
		target:Kick("Vous avez été banni de ce jeu.")
	end
	return { Ok = true, Message = targetName .. (action == "Ban" and " a été banni." or " a été débanni.") }
end

local function CheckBan(player)
	local ok, banned = pcall(function()
		return banStore:GetAsync(tostring(player.UserId))
	end)
	if ok and banned then
		player:Kick("Vous avez été banni de ce jeu.")
	end
end

local function OnAdminAction(player, payload)
	local resultRemote = ReplicatedStorage:WaitForChild(Remotes.AdminResult)
	if not ProfileService.IsAdmin(player) then
		resultRemote:FireClient(player, { Ok = false, Message = "Accès refusé : réservé au propriétaire." })
		return
	end
	local profile = ProfileService.Get(player)
	if not profile or type(payload) ~= "table" then
		return
	end
	local result
	if payload.Action == "Shards" and type(payload.Value) == "number" then
		local amount = math.clamp(math.floor(payload.Value), 0, 1000000)
		profile.Shards = profile.Shards + amount
		result = { Ok = true, Message = "+" .. amount .. " éclats" }
	elseif payload.Action == "Item" and type(payload.Value) == "string" then
		result = { Ok = true, Message = GiveItem(profile, payload.Value) }
	elseif payload.Action == "Noclip" or payload.Action == "Invisible" or payload.Action == "Speed" or payload.Action == "Fly" then
		result = Toggle(player, payload.Action)
	elseif payload.Action == "Ban" or payload.Action == "Unban" then
		result = BanOrUnban(payload.Action, payload.Value)
	else
		result = { Ok = false, Message = "Action invalide." }
	end
	ProfileService.MarkDirty(player)
	resultRemote:FireClient(player, result)
end

function AdminService.Start()
	ReplicatedStorage:WaitForChild(Remotes.AdminAction).OnServerEvent:Connect(OnAdminAction)

	ReplicatedStorage:WaitForChild(Remotes.FlyInput).OnServerEvent:Connect(function(player, velocity)
		local state = GetState(player)
		if not state.Fly or type(velocity) ~= "Vector3" then
			return
		end
		local speed = 40
		if velocity.Magnitude > speed then
			velocity = velocity.Unit * speed
		end
		flyDirections[player] = velocity
	end)

	RunService.Heartbeat:Connect(function(dt)
		for player, direction in pairs(flyDirections) do
			local state = states[player]
			if state and state.Fly then
				local character = player.Character
				local root = character and character:FindFirstChild("HumanoidRootPart")
				if root then
					root.CFrame = root.CFrame + direction * dt
				end
			end
		end
	end)

	Players.PlayerAdded:Connect(function(player)
		CheckBan(player)
		player.CharacterAdded:Connect(function()
			ApplyState(player)
		end)
	end)

	Players.PlayerRemoving:Connect(function(player)
		states[player] = nil
		flyDirections[player] = nil
	end)

	for _, player in ipairs(Players:GetPlayers()) do
		CheckBan(player)
		player.CharacterAdded:Connect(function()
			ApplyState(player)
		end)
	end
end

return AdminService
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
local VFXService = require(services:WaitForChild("VFXService"))
local AdminService = require(services:WaitForChild("AdminService"))

ProfileService.Start()
VFXService.Start()
TrainingService.Start()
RerollService.Start()
InventoryService.Start()
AdminService.Start()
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

ResetClientScript("MainMenu", "LocalScript", [==[local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local shared = ReplicatedStorage:WaitForChild("Shared")
local Config = require(shared:WaitForChild("Config"))
local Database = require(shared:WaitForChild("Database"))
local Rarities = require(shared:WaitForChild("Rarities"))
local Remotes = require(shared:WaitForChild("Remotes"))
local UIUtils = require(script.Parent:WaitForChild("UIUtils"))

local RarityOrder = { Mythic = 5, Legendary = 4, Epic = 3, Rare = 2, Common = 1 }
local TypeNames = { Jutsu = "Jutsu", KekkeiGenkai = "Kekkei Genkai", Kage = "Kage" }

local ColorPanel = Color3.fromRGB(30, 30, 40)
local ColorButton = Color3.fromRGB(60, 120, 200)
local ColorSlot = Color3.fromRGB(50, 50, 65)
local ColorText = Color3.fromRGB(230, 230, 230)

local screenGui = UIUtils.Create("ScreenGui", player:WaitForChild("PlayerGui"), { Name = "ShinobiMenu" })

local function MakePanel(name, size, position, anchor)
	local panel = UIUtils.Create("Frame", screenGui, {
		Name = name,
		Size = size,
		Position = position,
		AnchorPoint = anchor or Vector2.new(0, 0),
		BackgroundColor3 = ColorPanel,
		BorderSizePixel = 0,
		Visible = false,
	})
	UIUtils.Corner(panel, 8)
	return panel
end

local function MakeButton(parent, name, text, position, size, color)
	local button = UIUtils.Create("TextButton", parent, {
		Name = name,
		Text = text,
		Position = position,
		Size = size,
		BackgroundColor3 = color or ColorButton,
		Font = Enum.Font.GothamBold,
		TextSize = 16,
		TextColor3 = Color3.fromRGB(255, 255, 255),
	})
	UIUtils.Corner(button, 6)
	return button
end

local function MakeLabel(parent, name, text, position, size)
	return UIUtils.Create("TextLabel", parent, {
		Name = name,
		Text = text,
		Position = position,
		Size = size,
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		TextSize = 16,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = ColorText,
	})
end

local function MakeCloseButton(parent)
	return MakeButton(parent, "Close", "X", UDim2.new(1, -42, 0, 8), UDim2.fromOffset(32, 32), Color3.fromRGB(180, 60, 60))
end

local statsPanel = UIUtils.Create("Frame", screenGui, {
	Name = "StatsPanel",
	Size = UDim2.fromOffset(280, 150),
	Position = UDim2.fromOffset(10, 10),
	BackgroundColor3 = ColorPanel,
	BorderSizePixel = 0,
})
UIUtils.Corner(statsPanel, 8)

local shardsLabel = MakeLabel(statsPanel, "ShardsLabel", "...", UDim2.fromOffset(10, 10), UDim2.fromOffset(260, 24))
local powerLabel = MakeLabel(statsPanel, "PowerLabel", "...", UDim2.fromOffset(10, 36), UDim2.fromOffset(260, 24))
local kageLabel = MakeLabel(statsPanel, "KageLabel", "...", UDim2.fromOffset(10, 62), UDim2.fromOffset(260, 24))
local farmButton = MakeButton(statsPanel, "FarmButton", "Entraînement (+éclats)", UDim2.fromOffset(10, 100), UDim2.fromOffset(260, 36))

local menuButton = MakeButton(screenGui, "MenuButton", "Menu", UDim2.new(1, -130, 0, 10), UDim2.fromOffset(120, 40))

local mainMenu = MakePanel("MainMenu", UDim2.fromOffset(360, 320), UDim2.fromScale(0.5, 0.5), Vector2.new(0.5, 0.5))
local menuTitle = MakeLabel(mainMenu, "Title", "Shinobi Reroll", UDim2.fromOffset(20, 16), UDim2.fromOffset(320, 34))
menuTitle.Font = Enum.Font.GothamBold
menuTitle.TextSize = 24
menuTitle.TextXAlignment = Enum.TextXAlignment.Center
local rerollOpenButton = MakeButton(mainMenu, "OpenReroll", "Reroll (roue)", UDim2.fromOffset(20, 70), UDim2.fromOffset(320, 44), Color3.fromRGB(140, 60, 200))
local inventoryOpenButton = MakeButton(mainMenu, "OpenInventory", "Inventaire", UDim2.fromOffset(20, 124), UDim2.fromOffset(320, 44))
local adminOpenButton = MakeButton(mainMenu, "OpenAdmin", "Admin", UDim2.fromOffset(20, 178), UDim2.fromOffset(320, 44))
adminOpenButton.Visible = false
local menuCloseButton = MakeButton(mainMenu, "CloseMenu", "Fermer", UDim2.fromOffset(20, 250), UDim2.fromOffset(320, 44), Color3.fromRGB(90, 90, 110))

local rerollPanel = MakePanel("RerollPanel", UDim2.fromOffset(320, 230), UDim2.new(1, -10, 1, -10), Vector2.new(1, 1))
local rerollTitle = MakeLabel(rerollPanel, "Title", "Reroll de techniques", UDim2.fromOffset(10, 10), UDim2.fromOffset(260, 30))
rerollTitle.Font = Enum.Font.GothamBold
rerollTitle.TextSize = 20
local rerollCloseButton = MakeCloseButton(rerollPanel)
local rouletteLabel = MakeLabel(rerollPanel, "Roulette", " ? ? ? ", UDim2.fromOffset(10, 50), UDim2.fromOffset(300, 40))
rouletteLabel.Font = Enum.Font.GothamBold
rouletteLabel.TextSize = 22
rouletteLabel.TextXAlignment = Enum.TextXAlignment.Center
rouletteLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
local rerollResultLabel = MakeLabel(rerollPanel, "Result", "", UDim2.fromOffset(10, 95), UDim2.fromOffset(300, 40))
rerollResultLabel.TextWrapped = true
local rerollButton = MakeButton(rerollPanel, "RerollButton", "Reroll (" .. Config.RerollCost .. " éclats)", UDim2.fromOffset(10, 165), UDim2.fromOffset(300, 44), Color3.fromRGB(140, 60, 200))

local inventoryPanel = MakePanel("InventoryPanel", UDim2.fromOffset(440, 540), UDim2.new(1, -10, 0.5, 0), Vector2.new(1, 0.5))
local inventoryTitle = MakeLabel(inventoryPanel, "Title", "Inventaire", UDim2.fromOffset(10, 10), UDim2.fromOffset(380, 30))
inventoryTitle.Font = Enum.Font.GothamBold
inventoryTitle.TextSize = 20
local inventoryCloseButton = MakeCloseButton(inventoryPanel)
MakeLabel(inventoryPanel, "EquippedTitle", "Équipé", UDim2.fromOffset(10, 45), UDim2.fromOffset(420, 24))

local slotButtons = {}
local useButtons = {}

local function MakeSlotButton(name, position, width)
	local button = UIUtils.Create("TextButton", inventoryPanel, {
		Name = name,
		Size = UDim2.fromOffset(width, 34),
		Position = position,
		BackgroundColor3 = ColorSlot,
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
	useButtons[slot] = MakeButton(inventoryPanel, "Use" .. slot, "Utiliser", UDim2.fromOffset(315, y), UDim2.fromOffset(110, 34))
	useButtons[slot].TextSize = 14
end

slotButtons.Kage = MakeSlotButton("KageSlot", UDim2.fromOffset(10, 195), 420)

local messageLabel = MakeLabel(inventoryPanel, "Message", "", UDim2.fromOffset(10, 235), UDim2.fromOffset(420, 40))
messageLabel.TextWrapped = true

MakeLabel(inventoryPanel, "ListTitle", "Techniques possédées (clic pour équiper)", UDim2.fromOffset(10, 280), UDim2.fromOffset(420, 24))

local listFrame = UIUtils.Create("ScrollingFrame", inventoryPanel, {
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

local adminPanel = MakePanel("AdminPanel", UDim2.fromOffset(360, 650), UDim2.fromScale(0.5, 0.5), Vector2.new(0.5, 0.5))
local adminTitle = MakeLabel(adminPanel, "Title", "Admin - Propriétaire", UDim2.fromOffset(20, 16), UDim2.fromOffset(320, 34))
adminTitle.Font = Enum.Font.GothamBold
adminTitle.TextSize = 22
adminTitle.TextXAlignment = Enum.TextXAlignment.Center
local adminCloseButton = MakeCloseButton(adminPanel)

local function MakeAdminButton(name, text, y, action, value)
	local button = MakeButton(adminPanel, name, text, UDim2.fromOffset(20, y), UDim2.fromOffset(320, 36))
	button.Activated:Connect(function()
		ReplicatedStorage:WaitForChild(Remotes.AdminAction):FireServer({ Action = action, Value = value })
	end)
	return button
end

MakeAdminButton("Give500", "+500 éclats", 60, "Shards", 500)
MakeAdminButton("Give5000", "+5000 éclats", 100, "Shards", 5000)
MakeAdminButton("GiveRasengan", "Donner Rasengan", 140, "Item", "rasengan")
MakeAdminButton("GiveRinnegan", "Donner Rinnegan", 180, "Item", "rinnegan")
MakeAdminButton("GiveKage", "Donner Kage Suprême", 220, "Item", "kage_supreme")

MakeLabel(adminPanel, "TravelTitle", "Mode voyage", UDim2.fromOffset(20, 264), UDim2.fromOffset(320, 24))
local noclipButton = MakeAdminButton("Noclip", "Noclip : OFF", 292, "Noclip")
local invisibleButton = MakeAdminButton("Invisible", "Invisible : OFF", 332, "Invisible")
local speedButton = MakeAdminButton("Speed", "Vitesse rapide : OFF", 372, "Speed")
local volButton = MakeAdminButton("Fly", "Vol : OFF", 412, "Fly")

MakeLabel(adminPanel, "ModerationTitle", "Modération", UDim2.fromOffset(20, 456), UDim2.fromOffset(320, 24))

local playerBox = UIUtils.Create("TextBox", adminPanel, {
	Name = "PlayerBox",
	Size = UDim2.fromOffset(320, 36),
	Position = UDim2.fromOffset(20, 484),
	BackgroundColor3 = ColorSlot,
	Font = Enum.Font.Gotham,
	TextSize = 14,
	Text = "",
	PlaceholderText = "Pseudo en ligne ou UserId",
	TextColor3 = ColorText,
})
UIUtils.Corner(playerBox, 6)

local banButton = MakeButton(adminPanel, "Ban", "Ban", UDim2.fromOffset(20, 528), UDim2.fromOffset(155, 36), Color3.fromRGB(180, 60, 60))
banButton.Activated:Connect(function()
	ReplicatedStorage:WaitForChild(Remotes.AdminAction):FireServer({ Action = "Ban", Value = playerBox.Text })
end)
local unbanButton = MakeButton(adminPanel, "Unban", "Unban", UDim2.fromOffset(185, 528), UDim2.fromOffset(155, 36), Color3.fromRGB(90, 90, 110))
unbanButton.Activated:Connect(function()
	ReplicatedStorage:WaitForChild(Remotes.AdminAction):FireServer({ Action = "Unban", Value = playerBox.Text })
end)

local adminMessageLabel = MakeLabel(adminPanel, "Message", "", UDim2.fromOffset(20, 576), UDim2.fromOffset(320, 52))
adminMessageLabel.TextWrapped = true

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
local farmReadyAt = 0
local pendingSlot = nil
local slotReadyAt = {}
local rolling = false
local flyActive = false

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

local function RefreshStats()
	if not profile then
		return
	end
	shardsLabel.Text = "Éclats : " .. profile.Shards
	powerLabel.Text = "Puissance : " .. profile.Power
	local kageText = "Kage : aucun"
	local kageItem = ItemByUID(profile.KageEquipped)
	if kageItem then
		kageText = "Kage : " .. kageItem.Name
	end
	kageLabel.Text = kageText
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
			BackgroundColor3 = ColorSlot,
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
			rerollResultLabel.Text = Rarities[item.Rarity].Name .. " : nouvelle technique obtenue !"
			rerollResultLabel.TextColor3 = Color3.fromRGB(120, 255, 120)
		else
			rerollResultLabel.Text = "Doublon : +" .. result.Refund .. " éclats remboursés."
			rerollResultLabel.TextColor3 = Color3.fromRGB(255, 200, 120)
		end
		rolling = false
		rerollButton.Active = true
	end)
end

local function OpenPanel(panel)
	mainMenu.Visible = false
	rerollPanel.Visible = false
	inventoryPanel.Visible = false
	adminPanel.Visible = false
	panel.Visible = true
	if panel == inventoryPanel then
		RebuildList()
	end
end

menuButton.Activated:Connect(function()
	if mainMenu.Visible then
		mainMenu.Visible = false
	else
		OpenPanel(mainMenu)
	end
end)
rerollOpenButton.Activated:Connect(function()
	OpenPanel(rerollPanel)
end)
inventoryOpenButton.Activated:Connect(function()
	OpenPanel(inventoryPanel)
end)
adminOpenButton.Activated:Connect(function()
	OpenPanel(adminPanel)
end)
menuCloseButton.Activated:Connect(function()
	mainMenu.Visible = false
end)
rerollCloseButton.Activated:Connect(function()
	rerollPanel.Visible = false
end)
inventoryCloseButton.Activated:Connect(function()
	inventoryPanel.Visible = false
end)
adminCloseButton.Activated:Connect(function()
	adminPanel.Visible = false
end)

farmButton.Activated:Connect(function()
	ReplicatedStorage:WaitForChild(Remotes.Farm):FireServer()
end)

rerollButton.Activated:Connect(function()
	if rolling then
		return
	end
	rerollResultLabel.Text = ""
	ReplicatedStorage:WaitForChild(Remotes.Reroll):FireServer()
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

ReplicatedStorage:WaitForChild(Remotes.ProfileUpdate).OnClientEvent:Connect(function(data)
	profile = data
	RefreshStats()
	RefreshSlots()
	RebuildList()
	adminOpenButton.Visible = profile.IsAdmin == true
	farmReadyAt = (profile.LastFarm or 0) + Config.FarmCooldown
end)

ReplicatedStorage:WaitForChild(Remotes.FarmResult).OnClientEvent:Connect(function(result)
	farmReadyAt = result.ReadyAt
end)

ReplicatedStorage:WaitForChild(Remotes.RerollResult).OnClientEvent:Connect(function(result)
	if result.Error then
		rerollResultLabel.Text = result.Error
		rerollResultLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
		return
	end
	PlayRoulette(result)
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

ReplicatedStorage:WaitForChild(Remotes.AdminResult).OnClientEvent:Connect(function(result)
	adminMessageLabel.Text = result.Message
	if result.Toggle == "Noclip" then
		noclipButton.Text = "Noclip : " .. (result.Active and "ON" or "OFF")
	elseif result.Toggle == "Fly" then
		flyActive = result.Active
		volButton.Text = "Vol : " .. (result.Active and "ON" or "OFF")
	elseif result.Toggle == "Invisible" then
		invisibleButton.Text = "Invisible : " .. (result.Active and "ON" or "OFF")
	elseif result.Toggle == "Speed" then
		speedButton.Text = "Vitesse rapide : " .. (result.Active and "ON" or "OFF")
	end
end)

task.spawn(function()
	ReplicatedStorage:WaitForChild(Remotes.SyncRequest):FireServer()
	while true do
		task.wait(0.5)
		local remaining = farmReadyAt - os.time()
		if remaining > 0 then
			farmButton.Text = "Recharge : " .. math.ceil(remaining) .. " s"
		else
			farmButton.Text = "Entraînement (+éclats)"
		end
		for slot = 1, Config.MaxTechniqueSlots do
			local cooldown = (slotReadyAt[slot] or 0) - os.time()
			if cooldown > 0 then
				useButtons[slot].Text = "Recharge " .. math.ceil(cooldown) .. "s"
			else
				useButtons[slot].Text = "Utiliser"
			end
		end
	end
end)

local flyRemote = ReplicatedStorage:WaitForChild(Remotes.FlyInput)

RunService.RenderStepped:Connect(function()
	if not flyActive then
		return
	end
	local camera = Workspace.CurrentCamera
	if not camera then
		return
	end
	flyRemote:FireServer(camera.CFrame.LookVector * 40)
end)
]==])


local Workspace = game:GetService("Workspace")

local oldMap = Workspace:FindFirstChild("ShinobiMap")
if oldMap then
	oldMap:Destroy()
end

local map = Instance.new("Folder")
map.Name = "ShinobiMap"
map.Parent = Workspace

local Grass = Color3.fromRGB(96, 158, 72)
local Stone = Color3.fromRGB(170, 170, 170)
local Wood = Color3.fromRGB(150, 110, 70)
local DarkWood = Color3.fromRGB(110, 80, 50)
local RoofRed = Color3.fromRGB(180, 70, 60)
local RoofBlue = Color3.fromRGB(70, 110, 180)
local Plaster = Color3.fromRGB(225, 215, 190)
local Lamp = Color3.fromRGB(255, 220, 130)

local function Box(parent, name, size, position, color, material)
	local part = Instance.new("Part")
	part.Name = name
	part.Size = size
	part.Position = position
	part.Color = color
	part.Material = material or Enum.Material.SmoothPlastic
	part.Anchored = true
	part.Parent = parent
	return part
end

Box(map, "Herbe", Vector3.new(160, 1, 160), Vector3.new(0, -0.5, 0), Grass, Enum.Material.Grass)
Box(map, "PlaceCentrale", Vector3.new(30, 1, 30), Vector3.new(0, 0.05, 0), Stone, Enum.Material.Granite)
Box(map, "CheminNordSud", Vector3.new(6, 0.4, 70), Vector3.new(0, 0.3, 0), Stone, Enum.Material.Granite)
Box(map, "CheminEstOuest", Vector3.new(70, 0.4, 6), Vector3.new(0, 0.3, 0), Stone, Enum.Material.Granite)
Box(map, "PlateformeEntrainement", Vector3.new(20, 1, 20), Vector3.new(0, 0.5, 40), Stone, Enum.Material.Granite)

local function MakeHouse(name, x, z, wallColor, roofColor)
	local house = Instance.new("Folder")
	house.Name = name
	house.Parent = map
	Box(house, "Sol", Vector3.new(10, 1, 10), Vector3.new(x, 0.5, z), Stone, Enum.Material.Granite)
	Box(house, "MurArriere", Vector3.new(10, 6, 1), Vector3.new(x, 4, z - 5), wallColor, Enum.Material.Wood)
	Box(house, "MurGauche", Vector3.new(1, 6, 10), Vector3.new(x - 5, 4, z), wallColor, Enum.Material.Wood)
	Box(house, "MurDroit", Vector3.new(1, 6, 10), Vector3.new(x + 5, 4, z), wallColor, Enum.Material.Wood)
	Box(house, "MurAvantGauche", Vector3.new(3.5, 6, 1), Vector3.new(x - 3.25, 4, z + 5), wallColor, Enum.Material.Wood)
	Box(house, "MurAvantDroit", Vector3.new(3.5, 6, 1), Vector3.new(x + 3.25, 4, z + 5), wallColor, Enum.Material.Wood)
	Box(house, "DessusPorte", Vector3.new(3, 3, 1), Vector3.new(x, 5.5, z + 5), wallColor, Enum.Material.Wood)
	Box(house, "Toit", Vector3.new(11, 1, 11), Vector3.new(x, 7.5, z), roofColor, Enum.Material.SmoothPlastic)
	Box(house, "Cheminee", Vector3.new(1.5, 3, 1.5), Vector3.new(x + 3, 9, z - 3), DarkWood, Enum.Material.Wood)
	Box(house, "Fenetre", Vector3.new(2, 2, 0.4), Vector3.new(x - 3.25, 4, z + 5.6), Lamp, Enum.Material.Neon)
end

MakeHouse("MaisonFeu", -25, -25, Plaster, RoofRed)
MakeHouse("MaisonEau", 25, -25, Plaster, RoofBlue)
MakeHouse("MaisonTerre", -25, 25, Wood, RoofRed)
MakeHouse("MaisonVent", 25, 25, Plaster, RoofBlue)

local function MakeTree(x, z)
	local tree = Instance.new("Folder")
	tree.Name = "Arbre"
	tree.Parent = map
	Box(tree, "Tronc", Vector3.new(2, 6, 2), Vector3.new(x, 3, z), DarkWood, Enum.Material.Wood)
	Box(tree, "Feuilles", Vector3.new(7, 5, 7), Vector3.new(x, 8, z), Grass, Enum.Material.Grass)
	Box(tree, "FeuillesHaut", Vector3.new(5, 3, 5), Vector3.new(x, 11.5, z), Color3.fromRGB(120, 180, 90), Enum.Material.Grass)
end

local treePositions = {
	Vector3.new(-15, 0, -15),
	Vector3.new(15, 0, -15),
	Vector3.new(-15, 0, 15),
	Vector3.new(15, 0, 15),
	Vector3.new(-40, 0, -20),
	Vector3.new(40, 0, -20),
	Vector3.new(-40, 0, 20),
	Vector3.new(40, 0, 20),
}
for _, pos in ipairs(treePositions) do
	MakeTree(pos.X, pos.Z)
end

local function MakeLantern(x, z)
	Box(map, "Lampadaire", Vector3.new(0.5, 5, 0.5), Vector3.new(x, 2.5, z), Color3.fromRGB(60, 60, 60), Enum.Material.SmoothPlastic)
	local lamp = Box(map, "Lampe", Vector3.new(1.5, 1.5, 1.5), Vector3.new(x, 5.5, z), Lamp, Enum.Material.Neon)
	local light = Instance.new("PointLight")
	light.Color = Lamp
	light.Brightness = 1.5
	light.Range = 12
	light.Parent = lamp
end

local lanternPositions = {
	Vector3.new(-12, 0, -12),
	Vector3.new(12, 0, -12),
	Vector3.new(-12, 0, 12),
	Vector3.new(12, 0, 12),
}
for _, pos in ipairs(lanternPositions) do
	MakeLantern(pos.X, pos.Z)
end

Box(map, "MurNord", Vector3.new(160, 4, 2), Vector3.new(0, 2, -79), Stone, Enum.Material.Granite)
Box(map, "MurSud", Vector3.new(160, 4, 2), Vector3.new(0, 2, 79), Stone, Enum.Material.Granite)
Box(map, "MurOuest", Vector3.new(2, 4, 160), Vector3.new(-79, 2, 0), Stone, Enum.Material.Granite)
Box(map, "MurEst", Vector3.new(2, 4, 160), Vector3.new(79, 2, 0), Stone, Enum.Material.Granite)

print("Village Shinobi construit.")

print("Installation Shinobi Reroll terminee ! Tu peux cliquer sur Play.")
