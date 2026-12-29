-- GENERATEUR DE LA MAP, de A a Z.
-- Dans la barre de commande de Studio (dossier GenerateurMap place dans ServerStorage) :
--   require(game.ServerStorage.GenerateurMap.GenererMap)()
-- Si une map existe deja, il s'arrete. Pour la remplacer : ...GenererMap)({ remplacer = true })
local MaterialService = game:GetService("MaterialService")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ici = script.Parent
local Terrain = require(ici.GenererTerrain)
local Objets = require(ici.PoserObjets)
local R = require(ici.Donnees.Reglages)

local function dossier(nom, parent)
	local f = Instance.new("Folder")
	f.Name = nom
	f.Parent = parent
	return f
end

return function(options)
	options = options or {}
	for _, nom in { "Nature", "Chateau", "Limites", "CROQUIS" } do
		local ancien = workspace:FindFirstChild(nom)
		if ancien then
			assert(options.remplacer, "Une map existe deja (" .. nom .. "). Utilise { remplacer = true } pour la remplacer.")
			ancien:Destroy()
		end
	end

	-- 1. matieres (pierre, ardoise, herbe...)
	for _, v in ici.Materiaux:GetChildren() do
		if not MaterialService:FindFirstChild(v.Name) then v:Clone().Parent = MaterialService end
	end
	for nom, t in R.terrain do
		workspace.Terrain:SetMaterialColor(Enum.Material[nom], Color3.fromHex(t[1]))
		if t[2] and t[2] ~= "" then MaterialService:SetBaseMaterialOverride(Enum.Material[nom], t[2]) end
	end

	-- 2. relief
	Terrain.tout()

	-- 3. chateau
	local chateau = ici.Modeles.Chateau:Clone()
	chateau.Parent = workspace
	Objets.groupe("Jardins", dossier("Jardins", chateau))
	Terrain.sousLesDalles(chateau)

	-- 4. nature, murs invisibles du bord, gabarits du village
	local nature = dossier("Nature", workspace)
	for _, c in Objets.CATEGORIES do
		print(c, Objets.groupe("Nature/" .. c, dossier(c, nature)))
	end
	Objets.groupe("Limites", dossier("Limites", workspace))
	Objets.groupe("CROQUIS", dossier("CROQUIS", workspace))

	-- 5. lumiere et point de depart
	for prop, val in R.lumiere do
		Lighting[prop] = if type(val) == "string" then Color3.fromHex(val) else val
	end
	for _, e in ici.Lumiere:GetChildren() do
		local ancien = Lighting:FindFirstChild(e.Name)
		if ancien then ancien:Destroy() end
		e:Clone().Parent = Lighting
	end
	local depart = workspace:FindFirstChildOfClass("SpawnLocation") or Instance.new("SpawnLocation")
	depart.Anchored = true
	depart.Position = Vector3.new(R.depart[1], R.depart[2], R.depart[3])
	depart.Parent = workspace

	local rates = 0
	for id, err in Objets.echecs do
		rates += 1
		warn("Modele non charge : " .. id .. " (" .. err .. ")")
	end
	print("Map terminee. Modeles non charges : " .. rates)
end
