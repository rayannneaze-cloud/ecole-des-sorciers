-- Fait pousser herbes, fougeres, fleurs et roseaux autour de la camera, puis les recycle.
-- Rien n'est stocke dans la map : tout est cree chez le joueur, seulement pres de lui.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local Plan = require(ReplicatedStorage:WaitForChild("VerdurePlan"))
local modeles = ReplicatedStorage:WaitForChild("Verdure")
local player = Players.LocalPlayer
local RAYONS = { 70, 110, 150, 190 } -- distance d'affichage par niveau de qualite
local BUDGET = 0.0015 -- secondes de travail par image
local CASE = Plan.CASE

local dossier = Instance.new("Folder")
dossier.Name = "VerdureLocale"
dossier.Parent = workspace
local reserve = Instance.new("Folder") -- plantes en attente, hors de la map
reserve.Name = "ReserveVerdure"

local cases = {} -- [cle] = { cx, cz, plantes }
local libres = {} -- [nom] = liste de modeles recycles
local attente = {}
local params = RaycastParams.new()
params.IgnoreWater = true

local function prendre(nom, echelle)
	local pile = libres[nom]
	local m = pile and table.remove(pile)
	if not m then
		local source = modeles:FindFirstChild(nom)
		if not source then
			return nil
		end
		m = source:Clone()
		m:ScaleTo(echelle)
	end
	return m
end

local function vider(c)
	for _, m in c.plantes do
		m.Parent = reserve
		local pile = libres[m.Name]
		if not pile then
			pile = {}
			libres[m.Name] = pile
		end
		if #pile < 60 then
			table.insert(pile, m)
		else
			m:Destroy()
		end
	end
end

local function planter(c)
	for _, p in Plan.contenu(c.cx, c.cz) do
		local depart = Vector3.new(p[2], c.y + 160, p[3])
		local hit = workspace:Raycast(depart, Vector3.new(0, -420, 0), params)
		-- seulement sur le sol nu : ni sur un toit, ni sur un rocher
		if hit and hit.Instance == workspace.Terrain and hit.Normal.Y > 0.72 then
			local m = prendre(p[1], p[5])
			if m then
				local axe = Vector3.yAxis:Cross(hit.Normal)
				local pente = if axe.Magnitude > 0.001 then CFrame.fromAxisAngle(axe.Unit, math.acos(math.clamp(hit.Normal.Y, -1, 1))) else CFrame.identity
				m:PivotTo(CFrame.new(hit.Position - Vector3.new(0, 0.25, 0)) * pente * CFrame.Angles(0, p[4], 0))
				m.Parent = dossier
				table.insert(c.plantes, m)
			end
		end
	end
end

local dernierX, dernierZ, dernierRayon
local function rafraichir()
	local pos = workspace.CurrentCamera.CFrame.Position
	local rayon = RAYONS[player:GetAttribute("NiveauQualite") or 3]
	local cx, cz = math.floor(pos.X / CASE), math.floor(pos.Z / CASE)
	if cx == dernierX and cz == dernierZ and rayon == dernierRayon then
		return
	end
	dernierX, dernierZ, dernierRayon = cx, cz, rayon
	local character = player.Character
	params.FilterDescendantsInstances = character and { dossier, character } or { dossier }
	for cle, c in cases do
		local d = math.sqrt(((c.cx + 0.5) * CASE - pos.X) ^ 2 + ((c.cz + 0.5) * CASE - pos.Z) ^ 2)
		if d > rayon + CASE * 1.5 then
			c.mort = true
			vider(c)
			cases[cle] = nil
		end
	end
	local k = math.ceil(rayon / CASE)
	local nouveaux = {}
	for a = -k, k do
		for b = -k, k do
			local x, z = cx + a, cz + b
			local cle = x * 4096 + z
			local d = math.sqrt(((x + 0.5) * CASE - pos.X) ^ 2 + ((z + 0.5) * CASE - pos.Z) ^ 2)
			if d <= rayon and not cases[cle] then
				local c = { cx = x, cz = z, y = pos.Y, d = d, plantes = {} }
				cases[cle] = c
				table.insert(nouveaux, c)
			end
		end
	end
	for _, c in attente do
		if not c.mort then
			table.insert(nouveaux, c)
		end
	end
	table.sort(nouveaux, function(u, v)
		return u.d > v.d -- la plus proche en dernier : elle est traitee en premier
	end)
	attente = nouveaux
end

RunService.Heartbeat:Connect(function()
	rafraichir()
	local debut = os.clock()
	while #attente > 0 and os.clock() - debut < BUDGET do
		local c = table.remove(attente)
		if not c.mort then
			planter(c)
		end
	end
end)
