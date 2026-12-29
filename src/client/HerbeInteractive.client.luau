-- Herbe maison : pousse sur les zones vertes autour du joueur, s'ecarte et s'ecrase sous les
-- personnages, puis se redresse. Tout est cree chez le joueur ; seules les touffes proches sont animees.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local source = ReplicatedStorage:WaitForChild("HerbeModeles")
local VARIANTES = 3
local modeles = {} -- "Vert1".."Sec3"
for _, nom in { "Vert", "Sec" } do
	for v = 1, VARIANTES do
		modeles[nom .. v] = source:WaitForChild(nom .. v)
	end
end

-- Reglages, par niveau de qualite (1 = leger, 4 = maximum)
local RAYON = { 78, 114, 156, 216 } -- distance ou l'herbe pousse
local PRES = { 20, 30, 42, 60 } -- jusqu'ici : densite maximale
local MOYEN = { 42, 62, 86, 125 } -- jusqu'ici : densite moyenne, puis faible au-dela
local QUANTITE = { 16, 6, 3 } -- touffes par case selon l'eloignement
local LARGEUR = { 1, 1.5, 2.1 } -- les touffes lointaines sont plus larges pour couvrir autant
local RAYON_VENT = { 0, 14, 22, 32 } -- distance ou le vent l'anime
local CASE = 8
local PAR_COTE = 4 -- touffes par cote de case (4 = une tous les 2 studs)
local PORTEE = 3.4 -- distance a laquelle un personnage ecarte l'herbe
local COUCHE = 1.25 -- inclinaison maximale, en radians
local BUDGET = 0.0014 -- secondes de plantation par image

local player = Players.LocalPlayer
local dossier = Instance.new("Folder")
dossier.Name = "HerbeLocale"
dossier.Parent = workspace

local params = RaycastParams.new()
params.IgnoreWater = true
local cases, attente = {}, {}
local reserve = {} -- [modele] = touffes a reutiliser
for nom in modeles do
	reserve[nom] = {}
end
local LOIN = CFrame.new(0, -5000, 0)
local VERT = { [Enum.Material.Grass] = true, [Enum.Material.LeafyGrass] = true }

local function cle(cx, cz)
	return cx * 8192 + cz
end

local function planter(c)
	local nombre, largeur = QUANTITE[c.lod], LARGEUR[c.lod]
	local rang = 0
	local rng = Random.new(c.cx * 92821 + c.cz * 68917 + 3)
	local pas = CASE / PAR_COTE
	for i = 0, PAR_COTE - 1 do
		for k = 0, PAR_COTE - 1 do
			local x = c.cx * CASE + (i + rng:NextNumber()) * pas
			local z = c.cz * CASE + (k + rng:NextNumber()) * pas
			local variante, angle, taille, teinte = rng:NextInteger(1, VARIANTES), rng:NextNumber(0, 6.283), rng:NextNumber(0.75, 1.25), rng:NextNumber()
			-- ordre disperse : les premieres touffes gardees couvrent toute la case
			rang = (i * PAR_COTE + k) * 7 % 16
			local hit = rang < nombre and workspace:Raycast(Vector3.new(x, c.y + 60, z), Vector3.new(0, -180, 0), params)
			if hit and hit.Instance == workspace.Terrain and VERT[hit.Material] and hit.Normal.Y > 0.7 then
				-- plaques plus hautes ou plus rases, pour casser l'uniformite
				local relief = math.noise(x / 26, z / 26, 7.7)
				local h = taille * (1 + relief * 0.7)
				local sec = math.noise(x / 60, z / 60, 3.1) + (teinte - 0.5) * 0.7
				local nom = (sec > 0.18 and "Sec" or "Vert") .. variante
				local modele = modeles[nom]
				local part = table.remove(reserve[nom])
				if not part then
					part = modele:Clone()
					part.Parent = dossier
				end
				local hauteur = modele.Size.Y * math.clamp(h, 0.5, 1.6)
				part.Size = Vector3.new(modele.Size.X * largeur, hauteur, modele.Size.Z * largeur)
				local t = {
					part = part,
					pied = hit.Position,
					base = CFrame.fromAxisAngle(Vector3.yAxis, angle),
					centre = CFrame.new(0, hauteur / 2 - 0.3, 0),
					ix = 0, iz = 0, vx = 0, vz = 0, -- inclinaison et sa vitesse
				}
				part.CFrame = CFrame.new(hit.Position) * t.base * t.centre
				table.insert(c.touffes, t)
			end
		end
	end
end

local function vider(c)
	for _, t in c.touffes do
		t.part.CFrame = LOIN
		t.fini = true
		if #reserve[t.part.Name] < 700 then
			table.insert(reserve[t.part.Name], t.part)
		else
			t.part:Destroy()
		end
	end
end

local dernierX, dernierZ, dernierNiveau
local function rafraichir(pos, niveau)
	local cx, cz = math.floor(pos.X / CASE), math.floor(pos.Z / CASE)
	if cx == dernierX and cz == dernierZ and niveau == dernierNiveau then
		return
	end
	dernierX, dernierZ, dernierNiveau = cx, cz, niveau
	local filtre = { dossier }
	local verdure = workspace:FindFirstChild("VerdureLocale")
	if verdure then
		table.insert(filtre, verdure)
	end
	for _, p in Players:GetPlayers() do
		if p.Character then
			table.insert(filtre, p.Character)
		end
	end
	params.FilterDescendantsInstances = filtre

	local rayon = RAYON[niveau]
	for k, c in cases do
		local d = math.sqrt(((c.cx + 0.5) * CASE - pos.X) ^ 2 + ((c.cz + 0.5) * CASE - pos.Z) ^ 2)
		if d > rayon + CASE then
			c.mort = true
			vider(c)
			cases[k] = nil
		end
	end
	local portee = math.ceil(rayon / CASE)
	local liste = {}
	for _, c in attente do
		if not c.mort then
			table.insert(liste, c)
		end
	end
	for a = -portee, portee do
		for b = -portee, portee do
			local x, z = cx + a, cz + b
			local k = cle(x, z)
			if not cases[k] and math.sqrt(((x + 0.5) * CASE - pos.X) ^ 2 + ((z + 0.5) * CASE - pos.Z) ^ 2) <= rayon then
				local c = { cx = x, cz = z, y = pos.Y, touffes = {} }
				cases[k] = c
				table.insert(liste, c)
			end
		end
	end
	-- changement de densite quand le joueur approche ou s'eloigne
	for _, c in cases do
		local d = math.sqrt(((c.cx + 0.5) * CASE - pos.X) ^ 2 + ((c.cz + 0.5) * CASE - pos.Z) ^ 2)
		local lod = d < PRES[niveau] and 1 or d < MOYEN[niveau] and 2 or 3
		if c.lod == nil then
			c.lod = lod
		elseif lod ~= c.lod and (lod < c.lod or d > (c.lod == 1 and PRES or MOYEN)[niveau] + 10) then
			c.lod = lod
			c.y = pos.Y
			if #c.touffes > 0 or c.plante then
				c.refaire = true
				if not c.enAttente then
					table.insert(liste, c)
				end
			end
		end
	end
	for _, c in liste do
		c.enAttente = true
		c.d = ((c.cx + 0.5) * CASE - pos.X) ^ 2 + ((c.cz + 0.5) * CASE - pos.Z) ^ 2
	end
	table.sort(liste, function(u, v)
		return u.d > v.d
	end)
	attente = liste
end

local actives = {} -- touffes ecartees, a suivre jusqu'a leur retour
local parts, cframes = {}, {}
local image = 0

local function pousseurs(pos)
	local liste = {}
	for _, p in Players:GetPlayers() do
		local root = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
		if root and (root.Position - pos).Magnitude < 90 then
			table.insert(liste, { x = root.Position.X, y = root.Position.Y - 3, z = root.Position.Z, v = root.AssemblyLinearVelocity })
		end
	end
	return liste
end

RunService.PreRender:Connect(function(dt)
	dt = math.min(dt, 1 / 20)
	image += 1
	local niveau = player:GetAttribute("NiveauQualite") or 3
	local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	local pos = root and root.Position or workspace.CurrentCamera.CFrame.Position
	rafraichir(pos, niveau)
	local debut = os.clock()
	while #attente > 0 and os.clock() - debut < BUDGET do
		local c = table.remove(attente)
		if not c.mort then
			c.enAttente = false
			if c.refaire then
				vider(c)
				c.touffes = {}
				c.refaire = false
			end
			planter(c)
			c.plante = true
		end
	end

	-- 1) touffes proches d'un personnage : cible d'inclinaison a l'oppose de lui
	for t in actives do
		t.cx, t.cz = 0, 0
	end
	for _, p in pousseurs(pos) do
		local ax, bx = math.floor((p.x - PORTEE) / CASE), math.floor((p.x + PORTEE) / CASE)
		local az, bz = math.floor((p.z - PORTEE) / CASE), math.floor((p.z + PORTEE) / CASE)
		for a = ax, bx do
			for b = az, bz do
				local c = cases[cle(a, b)]
				if c then
					for _, t in c.touffes do
						local dx, dz = t.pied.X - p.x, t.pied.Z - p.z
						local d = math.sqrt(dx * dx + dz * dz)
						-- rien si le personnage est en l'air au-dessus de l'herbe
						if d < PORTEE and math.abs(p.y - t.pied.Y) < 2.2 then
							if d < 0.4 then
								dx, dz = p.v.X + 0.01, p.v.Z
								d = math.max(math.sqrt(dx * dx + dz * dz), 0.01)
								dx, dz = dx / d, dz / d
								d = 0.4
							else
								dx, dz = dx / d, dz / d
							end
							local force = COUCHE * math.min((1 - d / PORTEE) * 1.6, 1)
							if not actives[t] then
								actives[t] = true
								t.cx, t.cz = 0, 0
							end
							t.cx += dx * force
							t.cz += dz * force
						end
					end
				end
			end
		end
	end

	table.clear(parts)
	table.clear(cframes)
	local temps = os.clock()
	local function placer(t, vent)
		local ix, iz = t.ix, t.iz
		if vent > 0 then
			local souffle = math.sin(temps * 1.7 + t.pied.X * 0.16 + t.pied.Z * 0.11) + 0.4 * math.sin(temps * 3.9 + t.pied.X * 0.5)
			ix += souffle * 0.085 * vent
			iz += souffle * 0.05 * vent
		end
		local a = math.sqrt(ix * ix + iz * iz)
		local cf = CFrame.new(t.pied)
		if a > 0.002 then
			cf *= CFrame.fromAxisAngle(Vector3.new(iz / a, 0, -ix / a), math.min(a, 1.45))
		end
		table.insert(parts, t.part)
		table.insert(cframes, cf * t.base * t.centre)
	end

	-- 2) ressort : s'ecrase vite, se redresse doucement avec un petit rebond
	for t in actives do
		if t.fini then
			actives[t] = nil
			continue
		end
		local pousse = t.cx ~= 0 or t.cz ~= 0
		local norme = math.sqrt(t.cx * t.cx + t.cz * t.cz)
		if norme > COUCHE then
			t.cx, t.cz = t.cx / norme * COUCHE, t.cz / norme * COUCHE
		end
		local raideur, frein = if pousse then 260 else 18, if pousse then 28 else 5.5
		t.vx += ((t.cx - t.ix) * raideur - t.vx * frein) * dt
		t.vz += ((t.cz - t.iz) * raideur - t.vz * frein) * dt
		t.ix += t.vx * dt
		t.iz += t.vz * dt
		if not pousse and math.abs(t.ix) + math.abs(t.iz) < 0.01 and math.abs(t.vx) + math.abs(t.vz) < 0.03 then
			t.ix, t.iz, t.vx, t.vz = 0, 0, 0, 0
			actives[t] = nil
		end
		placer(t, 0)
	end

	-- 3) vent : un quart des touffes proches a chaque image
	local rv = RAYON_VENT[niveau]
	if rv > 0 then
		local k = math.ceil(rv / CASE)
		local cx, cz = math.floor(pos.X / CASE), math.floor(pos.Z / CASE)
		for a = -k, k do
			for b = -k, k do
				if (a + b * 3 + image) % 3 == 0 then
					local c = cases[cle(cx + a, cz + b)]
					if c then
						local d = math.sqrt((a * CASE) ^ 2 + (b * CASE) ^ 2)
						local vent = math.clamp(1.2 - d / rv, 0, 1)
						if vent > 0 then
							for _, t in c.touffes do
								if not actives[t] then
									placer(t, vent)
								end
							end
						end
					end
				end
			end
		end
	end
	if #parts > 0 then
		workspace:BulkMoveTo(parts, cframes, Enum.BulkMoveMode.FireCFrameChanged)
	end
end)
