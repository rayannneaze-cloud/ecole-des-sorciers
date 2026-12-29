-- Masque chez le joueur les objets de Nature trop loin pour etre utiles a l'image.
-- Les collisions ne changent pas : seul l'affichage est coupe.
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local CASE = 64
-- distance d'affichage par niveau de qualite (1 a 4)
local DISTANCES = {
	ForetSombre = { 1100, 1500, 2100, 3500 },
	Sapins = { 1100, 1500, 2100, 3500 },
	Bosquets = { 1100, 1500, 2100, 3500 },
	Parois = { 700, 1000, 1500, 2500 },
	Reliefs = { 500, 700, 1000, 1600 },
	Rochers = { 170, 240, 330, 480 },
	Troncs = { 130, 180, 240, 320 },
	Sols = { 130, 180, 240, 320 },
	Neige = { 600, 800, 1000, 1200 },
	Details = { 110, 150, 210, 300 },
}

local player = Players.LocalPlayer
local nature = workspace:WaitForChild("Nature")
local grilles = {} -- [categorie][cle] = { x, z, visible, parts }
local ou = {} -- [part] = case

local function ajouter(categorie, part)
	if not part:IsA("BasePart") or part.Transparency >= 1 or ou[part] then
		return
	end
	local grille = grilles[categorie]
	local cx, cz = math.floor(part.Position.X / CASE), math.floor(part.Position.Z / CASE)
	local cle = cx * 4096 + cz
	local c = grille[cle]
	if not c then
		c = { x = (cx + 0.5) * CASE, z = (cz + 0.5) * CASE, parts = {} }
		local pos = workspace.CurrentCamera.CFrame.Position
		c.visible = math.sqrt((c.x - pos.X) ^ 2 + (c.z - pos.Z) ^ 2) < DISTANCES[categorie][player:GetAttribute("NiveauQualite") or 3] 
		grille[cle] = c
	end
	c.parts[part] = true
	ou[part] = c
	part.LocalTransparencyModifier = c.visible and 0 or 1
end

local function suivre(dossier)
	local categorie = dossier.Name
	if not DISTANCES[categorie] or grilles[categorie] then
		return
	end
	grilles[categorie] = {}
	dossier.DescendantAdded:Connect(function(d)
		ajouter(categorie, d)
	end)
	dossier.DescendantRemoving:Connect(function(d)
		local c = ou[d]
		if c then
			c.parts[d] = nil
			ou[d] = nil
		end
	end)
	for _, d in dossier:GetDescendants() do
		ajouter(categorie, d)
	end
end
nature.ChildAdded:Connect(suivre)
for _, dossier in nature:GetChildren() do
	suivre(dossier)
end

local dernier, dernierNiveau = Vector3.one * 1e6, 0
local attente = 0
RunService.Heartbeat:Connect(function(dt)
	attente += dt
	if attente < 0.2 then
		return
	end
	attente = 0
	local pos = workspace.CurrentCamera.CFrame.Position
	local niveau = player:GetAttribute("NiveauQualite") or 3
	if niveau == dernierNiveau and (pos - dernier).Magnitude < 12 then
		return
	end
	dernier, dernierNiveau = pos, niveau
	for categorie, grille in grilles do
		local limite = DISTANCES[categorie][niveau]
		for _, c in grille do
			local d = math.sqrt((c.x - pos.X) ^ 2 + (c.z - pos.Z) ^ 2)
			-- marge pour eviter le clignotement a la limite
			local visible = d < (if c.visible then limite + 30 else limite)
			if visible ~= c.visible then
				c.visible = visible
				local m = visible and 0 or 1
				for part in c.parts do
					part.LocalTransparencyModifier = m
				end
			end
		end
	end
end)
