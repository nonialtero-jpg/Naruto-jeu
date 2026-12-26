local ReplicatedStorage = game:GetService("ReplicatedStorage")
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
