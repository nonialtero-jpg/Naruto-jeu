local Players = game:GetService("Players")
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
