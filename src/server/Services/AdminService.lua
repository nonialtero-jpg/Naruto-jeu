local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local DataStoreService = game:GetService("DataStoreService")

local shared = ReplicatedStorage:WaitForChild("Shared")
local Database = require(shared:WaitForChild("Database"))
local Remotes = require(shared:WaitForChild("Remotes"))
local ProfileService = require(script.Parent:WaitForChild("ProfileService"))

local AdminService = {}

local banStore = DataStoreService:GetDataStore("ShinobiBans")
local states = {}

local function GetState(player)
	if not states[player] then
		states[player] = { Noclip = false, Invisible = false, Speed = false, Fly = false }
	end
	return states[player]
end

local function ApplyFly(player)
	local state = GetState(player)
	local character = player.Character
	if not character then
		return
	end
	local root = character:FindFirstChild("HumanoidRootPart")
	if not root then
		return
	end
	local body = root:FindFirstChild("ShinobiFlyVelocity")
	if state.Fly then
		if not body then
			body = Instance.new("BodyVelocity")
			body.Name = "ShinobiFlyVelocity"
			body.MaxForce = Vector3.new(1000000, 1000000, 1000000)
			body.Velocity = Vector3.zero
			body.Parent = root
		end
	elseif body then
		body:Destroy()
	end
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
	ApplyFly(player)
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
		if not state.Fly then
			return
		end
		local character = player.Character
		local root = character and character:FindFirstChild("HumanoidRootPart")
		if not root or type(velocity) ~= "Vector3" then
			return
		end
		local body = root:FindFirstChild("ShinobiFlyVelocity")
		if not body then
			return
		end
		local speed = 40
		if velocity.Magnitude > speed then
			velocity = velocity.Unit * speed
		end
		body.Velocity = velocity
	end)

	Players.PlayerAdded:Connect(function(player)
		CheckBan(player)
		player.CharacterAdded:Connect(function()
			ApplyState(player)
		end)
	end)

	Players.PlayerRemoving:Connect(function(player)
		states[player] = nil
	end)

	for _, player in ipairs(Players:GetPlayers()) do
		CheckBan(player)
		player.CharacterAdded:Connect(function()
			ApplyState(player)
		end)
	end
end

return AdminService
