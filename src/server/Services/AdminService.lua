local ReplicatedStorage = game:GetService("ReplicatedStorage")

local shared = ReplicatedStorage:WaitForChild("Shared")
local Database = require(shared:WaitForChild("Database"))
local Remotes = require(shared:WaitForChild("Remotes"))
local ProfileService = require(script.Parent:WaitForChild("ProfileService"))

local AdminService = {}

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

function AdminService.Start()
	ReplicatedStorage:WaitForChild(Remotes.AdminAction).OnServerEvent:Connect(function(player, payload)
		local resultRemote = ReplicatedStorage:WaitForChild(Remotes.AdminResult)
		if not ProfileService.IsAdmin(player) then
			resultRemote:FireClient(player, { Ok = false, Message = "Accès refusé : réservé au propriétaire." })
			return
		end
		local profile = ProfileService.Get(player)
		if not profile or type(payload) ~= "table" then
			return
		end
		local message
		if payload.Action == "Shards" and type(payload.Value) == "number" then
			local amount = math.clamp(math.floor(payload.Value), 0, 1000000)
			profile.Shards = profile.Shards + amount
			message = "+" .. amount .. " éclats"
		elseif payload.Action == "Item" and type(payload.Value) == "string" then
			message = GiveItem(profile, payload.Value)
		else
			message = "Action invalide."
		end
		ProfileService.MarkDirty(player)
		resultRemote:FireClient(player, { Ok = true, Message = message })
	end)
end

return AdminService
