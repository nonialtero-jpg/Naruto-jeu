local Players = game:GetService("Players")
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
