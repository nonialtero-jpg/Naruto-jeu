local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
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

local adminPanel = MakePanel("AdminPanel", UDim2.fromOffset(360, 600), UDim2.fromScale(0.5, 0.5), Vector2.new(0.5, 0.5))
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

MakeLabel(adminPanel, "ModerationTitle", "Modération", UDim2.fromOffset(20, 416), UDim2.fromOffset(320, 24))

local playerBox = UIUtils.Create("TextBox", adminPanel, {
	Name = "PlayerBox",
	Size = UDim2.fromOffset(320, 36),
	Position = UDim2.fromOffset(20, 444),
	BackgroundColor3 = ColorSlot,
	Font = Enum.Font.Gotham,
	TextSize = 14,
	Text = "",
	PlaceholderText = "Pseudo en ligne ou UserId",
	TextColor3 = ColorText,
})
UIUtils.Corner(playerBox, 6)

local banButton = MakeButton(adminPanel, "Ban", "Ban", UDim2.fromOffset(20, 488), UDim2.fromOffset(155, 36), Color3.fromRGB(180, 60, 60))
banButton.Activated:Connect(function()
	ReplicatedStorage:WaitForChild(Remotes.AdminAction):FireServer({ Action = "Ban", Value = playerBox.Text })
end)
local unbanButton = MakeButton(adminPanel, "Unban", "Unban", UDim2.fromOffset(185, 488), UDim2.fromOffset(155, 36), Color3.fromRGB(90, 90, 110))
unbanButton.Activated:Connect(function()
	ReplicatedStorage:WaitForChild(Remotes.AdminAction):FireServer({ Action = "Unban", Value = playerBox.Text })
end)

local adminMessageLabel = MakeLabel(adminPanel, "Message", "", UDim2.fromOffset(20, 536), UDim2.fromOffset(320, 52))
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
local noclipActive = false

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
		noclipActive = result.Active
		noclipButton.Text = "Noclip : " .. (result.Active and "ON" or "OFF")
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
	if not noclipActive then
		return
	end
	local camera = Workspace.CurrentCamera
	if not camera then
		return
	end
	local look = camera.CFrame.LookVector
	local right = camera.CFrame.RightVector
	local up = Vector3.new(0, 1, 0)
	local direction = Vector3.zero
	if UserInputService:IsKeyDown(Enum.KeyCode.W) then
		direction = direction + look
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.S) then
		direction = direction - look
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.D) then
		direction = direction + right
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.A) then
		direction = direction - right
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
		direction = direction + up
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
		direction = direction - up
	end
	if direction.Magnitude > 0 then
		direction = direction.Unit * 40
	end
	flyRemote:FireServer(direction)
end)
