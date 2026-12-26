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
