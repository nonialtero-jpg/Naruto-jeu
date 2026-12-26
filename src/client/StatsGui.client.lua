local Players = game:GetService("Players")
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
