-- Outils de construction du chateau (pierre, toits, fenetres, tours, ailes, arches)
local K = {}
local T = game:GetService("ServerStorage").KitPieces
local M = Enum.Material
local V3, CF, A = Vector3.new, CFrame.new, CFrame.Angles
K.PIERRE = Color3.fromRGB(98, 89, 75)
K.SOMBRE = Color3.fromRGB(80, 73, 62)
K.CLAIR = Color3.fromRGB(122, 112, 95)
K.TOIT = Color3.fromRGB(52, 59, 70)
K.BOIS = Color3.fromRGB(78, 56, 38)
K.rng = Random.new(934)
K.n = 0
local function fini(p)
	K.n += 1
	if K.n % 250 == 0 then
		task.wait()
	end
	return p
end
function K.P(g, sz, cf, col, mat, cls)
	local p = Instance.new(cls or "Part")
	p.Anchored = true
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	p.Size = sz
	p.CFrame = cf
	p.Color = col or K.PIERRE
	p.Material = mat or M.Brick
	p.CanTouch = false
	p.Parent = g
	return fini(p)
end
-- boite posee sur son dessous
function K.B(g, cf, sx, sy, sz, col, mat)
	return K.P(g, V3(sx, sy, sz), cf * CF(0, sy / 2, 0), col, mat)
end
function K.cyl(g, cf, r, h, col, mat)
	local p = K.P(g, V3(h, r * 2, r * 2), cf * CF(0, h / 2, 0) * A(0, 0, math.pi / 2), col, mat)
	p.Shape = Enum.PartType.Cylinder
	return p
end
function K.piece(g, nom, cf, sz, ombre)
	local p = T[nom]:Clone()
	if sz then
		p.Size = sz
	end
	p.CFrame = cf
	p.CastShadow = ombre == true
	p.CanTouch = false
	p.Parent = g
	return fini(p)
end
function K.cone(g, cf, r, h)
	return K.piece(g, "Cone", cf * CF(0, h / 2, 0), V3(r * 2, h, r * 2), true)
end
function K.pyr(g, cf, sx, h, sz)
	return K.piece(g, "Pyramide", cf * CF(0, h / 2, 0), V3(sx, h, sz), true)
end
function K.fleche(g, cf, h) -- pointe metallique au sommet
	K.cyl(g, cf, 0.35, h, Color3.fromRGB(40, 40, 44), M.Metal).CanCollide = false
	local b = K.P(g, V3(1.8, 1.8, 1.8), cf * CF(0, h * 0.55, 0), Color3.fromRGB(150, 120, 60), M.Metal)
	b.Shape = Enum.PartType.Ball
end
-- fenetre : cf = bas du mur, -Z vers l'exterieur
function K.fen(g, cf, w, h)
	local sx, sy = w / 8, h / 20
	local c = K.piece(g, "FenetreCadre", cf * CF(0, 9.95 * sy, 0), V3(9.7 * sx, 21.1 * sy, 2.2))
	c.CanCollide = false
	local v = K.piece(g, "FenetreVitre", cf * CF(0, 9.75 * sy, -0.25), V3(7.6 * sx, 19.5 * sy, 0.3))
	v.CanCollide = false
	local eclairee = K.rng:NextNumber() < 0.34
	v.Material = eclairee and M.Neon or M.Glass
	v.Color = eclairee and Color3.fromRGB(112, 96, 66) or Color3.fromRGB(40, 48, 58)
end
function K.toit(g, cf, L, h, W, col) -- toit a deux pans, faitage selon X
	for i = 0, 1 do
		K.P(g, V3(L, h, W / 2), cf * A(0, i * math.pi, 0) * CF(0, h / 2, -W / 4), col or K.TOIT, M.RoofShingles, "WedgePart")
	end
end
function K.pignon(g, cf, e, h, W, col, mat) -- mur triangulaire, epaisseur selon X
	for i = 0, 1 do
		K.P(g, V3(e, h, W / 2), cf * A(0, i * math.pi, 0) * CF(0, h / 2, -W / 4), col or K.PIERRE, mat or M.Brick, "WedgePart")
	end
end
function K.creneaux(g, cf, L) -- ligne de creneaux selon X
	local n = math.max(1, math.round(L / 24))
	local l = L / n
	for i = 1, n do
		K.piece(g, "Creneaux", cf * CF(-L / 2 + (i - 0.5) * l, 2.75, 0), V3(l, 5.5, 2.9))
	end
end
-- tour ronde
function K.tour(g, x, z, y, r, h, o)
	o = o or {}
	local c = CF(x, y, z)
	K.cyl(g, c * CF(0, -(o.sous or 6), 0), r, h + (o.sous or 6), o.col, M.Brick)
	K.cyl(g, c * CF(0, -(o.sous or 6), 0), r * 1.1, 9 + (o.sous or 6), K.SOMBRE, M.Brick)
	K.cyl(g, c * CF(0, 9, 0), r * 1.07, 1.4, K.CLAIR, M.Limestone)
	local etage = (o.etage or 30) * 1.5
	for yy = etage, h - 18, etage do
		K.cyl(g, c * CF(0, yy, 0), r * 1.045, 1.3, K.CLAIR, M.Limestone).CastShadow = false
	end
	local nf = o.fen or math.clamp(math.floor(r / 6), 2, 4)
	local fw, fh = math.min(5.2, r * 0.42), o.fh or 14
	for yy = 14, h - 24, etage do
		if yy >= (o.des or 0) then
			for i = 1, nf do
				local a = i / nf * math.pi * 2 + (yy / etage % 2 < 1 and 0 or math.pi / nf)
				K.fen(g, c * A(0, a, 0) * CF(0, yy, -r + 0.15), fw, fh)
			end
		end
	end
	-- couronne en encorbellement
	K.cyl(g, c * CF(0, h - 4, 0), r * 1.08, 3, K.CLAIR, M.Limestone)
	K.cyl(g, c * CF(0, h - 1, 0), r * 1.17, 11, o.col, M.Brick)
	K.cyl(g, c * CF(0, h + 10, 0), r * 1.24, 1.6, K.CLAIR, M.Limestone)
	local nc = 4
	for i = 1, nc do
		K.fen(g, c * A(0, i / nc * math.pi * 2, 0) * CF(0, h + 0.8, -r * 1.17 + 0.15), math.min(3.4, r * 0.28), 8)
	end
	if o.creneaux then
		local n = math.floor(r * 1.2 * 6.283 / 7)
		for i = 1, n do
			K.P(g, V3(3.6, 4.5, 2), c * A(0, i / n * 6.283, 0) * CF(0, h + 13.6, -r * 1.17), K.PIERRE, M.Brick)
		end
	else
		local th = o.toit or r * 3.4
		K.cone(g, c * CF(0, h + 11.4, 0), r * 1.36, th)
		K.fleche(g, c * CF(0, h + 11.4 + th * 0.9, 0), 8 + r * 0.2 + th * 0.1)
		if r >= 15 then -- lucarnes dans le toit
			for i = 1, 4 do
				local q = c * A(0, i * math.pi / 2 + 0.4, 0) * CF(0, h + 13 + th * 0.14, -r * 1.02)
				K.P(g, V3(4, 7, 6), q * CF(0, 3.5, 2), K.PIERRE, M.Brick)
				K.fen(g, q * CF(0, 0.6, -0.9), 2.6, 5.6)
				K.pyr(g, q * CF(0, 7, 2), 6, 6, 7.5)
			end
		end
	end
	return c
end
-- tourelle accrochee a un angle, portee par un cul-de-lampe
function K.tourelle(g, x, z, y, r, h, toit)
	local c = CF(x, y, z)
	local cul = K.cone(g, c * CF(0, 0.5, 0) * A(math.pi, 0, 0), r * 1.05, r * 2.4)
	cul.Color = K.SOMBRE
	if cul:IsA("UnionOperation") then
		cul.UsePartColor = true
		cul.Material = M.Brick
	end
	K.cyl(g, c, r, h, nil, M.Brick)
	K.cyl(g, c, r * 1.1, 1.2, K.CLAIR, M.Limestone)
	K.cyl(g, c * CF(0, h - 1, 0), r * 1.15, 1.6, K.CLAIR, M.Limestone)
	for i = 1, 4 do
		K.fen(g, c * A(0, i * math.pi / 2, 0) * CF(0, h * 0.4, -r + 0.15), r * 0.55, math.min(9, h * 0.4))
	end
	K.cone(g, c * CF(0, h + 0.4, 0), r * 1.35, toit or r * 4)
	K.fleche(g, c * CF(0, h + (toit or r * 4) * 0.9, 0), 5 + r * 0.4)
end
-- tour carree
function K.carree(g, x, z, y, w, d, h, o)
	o = o or {}
	local c = CF(x, y, z) * A(0, o.rot or 0, 0)
	K.B(g, c * CF(0, -6, 0), w, h + 6, d)
	K.B(g, c * CF(0, -6, 0), w + 3, 14, d + 3, K.SOMBRE)
	K.B(g, c * CF(0, 8, 0), w + 2.4, 1.4, d + 2.4, K.CLAIR, M.Limestone)
	local etage = (o.etage or 34) * 1.35
	for yy = etage, h - 14, etage do
		K.B(g, c * CF(0, yy, 0), w + 1.6, 1.4, d + 1.6, K.CLAIR, M.Limestone).CastShadow = false
	end
	for _, sx in { -1, 1 } do
		for _, sz in { -1, 1 } do
			K.B(g, c * CF(sx * w / 2, -6, sz * d / 2), 5, h + 9, 5, K.SOMBRE)
			K.piece(g, "Pinacle", c * CF(sx * w / 2, h + 3 + 10, sz * d / 2), V3(6, 20, 6), true)
		end
	end
	for f = 0, 3 do
		local lar, pro = (f % 2 == 0) and w or d, (f % 2 == 0) and d or w
		local n = o.fen or math.max(1, math.floor((lar - 8) / 24))
		for yy = 13, h - 20, etage do
			if yy >= (o.des or 0) then
				for i = 1, n do
					K.fen(g, c * A(0, f * math.pi / 2, 0) * CF((i - (n + 1) / 2) * (lar - 6) / n, yy, -pro / 2 + 0.15), o.fw or 6, o.fh or 17)
				end
			end
		end
		K.creneaux(g, c * A(0, f * math.pi / 2, 0) * CF(0, h, -pro / 2 + 0.6), lar - 5)
	end
	if o.toit then
		K.pyr(g, c * CF(0, h, 0), w - 5, o.toit, d - 5)
		K.fleche(g, c * CF(0, h + o.toit * 0.9, 0), 14 + o.toit * 0.1)
	end
	return c
end
-- aile : longueur selon X local
function K.aile(g, x, z, y, L, W, H, th, rot, o)
	o = o or {}
	local c = CF(x, y, z) * A(0, rot or 0, 0)
	K.B(g, c * CF(0, -6, 0), L, H + 6, W)
	K.B(g, c * CF(0, -6, 0), L + 2, 12, W + 2, K.SOMBRE)
	K.B(g, c * CF(0, H - 1.5, 0), L + 2, 2, W + 2.6, K.CLAIR, M.Limestone)
	K.toit(g, c * CF(0, H + 0.5, 0), L, th, W + 4)
	K.B(g, c * CF(0, H + th - 0.2, 0), L, 1.4, 1.6, Color3.fromRGB(44, 48, 56), M.Metal)
	for _, s in { -1, 1 } do
		K.pignon(g, c * CF(s * (L / 2 + 0.6), H, 0), 3.2, th + 4, W + 5)
		K.piece(g, "Pinacle", c * CF(s * (L / 2 + 0.6), H + th + 10, 0), V3(4, 14, 4), true)
		if not o.sansPignon then
			local q = c * CF(s * (L / 2 + 2.2), H, 0) * A(0, -s * math.pi / 2, 0)
			K.piece(g, "Rosace", q * CF(0, th * 0.34, 0.2), V3(th * 0.42, th * 0.42, 1.6)).CanCollide = false
			local v = K.cyl(g, q * CF(0, th * 0.34, 0.5) * A(math.pi / 2, 0, 0), th * 0.19, 0.4, Color3.fromRGB(150, 104, 48), M.Neon)
			v.CanCollide = false
		end
	end
	local pas = o.pas or 30
	local n = math.max(1, math.floor((L - 6) / pas))
	local ep = (L - 4) / n
	for _, s in { 0, 1 } do
		if not (o.cote and o.cote ~= s) then
			local f = c * A(0, s * math.pi, 0)
			for i = 1, n do
				local px = (i - (n + 1) / 2) * ep
				for _, e in o.etages or { { 8, 20 } } do
					K.fen(g, f * CF(px, e[1], -W / 2 + 0.15), o.fw or 7, e[2])
				end
				if o.lucarnes and (i % 2 == 0 or n < 4) then
					local q = f * CF(px, H + th * 0.14, -W / 2 * 0.8)
					K.P(g, V3(7, 10, 9), q * CF(0, 5, 3), K.PIERRE, M.Brick)
					K.fen(g, q * CF(0, 1.4, -1.4), 4, 7.6)
					for k = 0, 1 do
						K.P(g, V3(11, 6, 4.4), q * CF(0, 13, 4) * A(0, math.pi / 2 + k * math.pi, 0) * CF(0, 0, -2.2), K.TOIT, M.RoofShingles, "WedgePart")
					end
				end
			end
			if o.contreforts then
				for i = 0, n do
					K.piece(g, "Contrefort", f * CF((i - n / 2) * ep, (H + 12) / 2 - 4, -W / 2 - 5.4), V3(5, H + 16, 11), true)
				end
			elseif o.creneaux then
				K.creneaux(g, f * CF(0, H + 0.4, -W / 2 - 0.6), L)
			end
		end
	end
	for i = 1, o.cheminees or 0 do
		local px = (i - ((o.cheminees or 0) + 1) / 2) * L / (o.cheminees or 1)
		K.B(g, c * CF(px + 5, H + th * 0.4, W * 0.12), 5, th * 0.85, 4, K.SOMBRE)
		K.B(g, c * CF(px + 5, H + th * 1.25, W * 0.12), 6, 1.6, 5, K.CLAIR, M.Limestone)
	end
	return c
end
-- portail : cf au sol, -Z vers l'exterieur
K.portes = {}
function K.portail(g, cf, w, h)
	table.insert(K.portes, { cf, w, h })
	K.piece(g, "Arche", cf * CF(0, h * 0.63, -2.2), V3(w * 1.5, h * 1.26, 5), true)
	K.B(g, cf * CF(0, 0, -0.8), w * 1.02, h * 1.05, 1, K.BOIS, M.WoodPlanks)
	K.B(g, cf * CF(0, 0, -1.5), 0.5, h, 0.4, Color3.fromRGB(36, 32, 30), M.Metal)
	for _, yy in { 0.2, 0.5, 0.78 } do
		K.B(g, cf * CF(0, h * yy, -1.45), w * 0.94, 1, 0.3, Color3.fromRGB(36, 32, 30), M.Metal)
	end
	K.pignon(g, cf * CF(0, h * 1.26, -2.2) * A(0, math.pi / 2, 0), 5.4, w * 0.62, w * 1.6, K.CLAIR, M.Limestone)
	for i = 0, 2 do
		K.B(g, cf * CF(0, -0.4 - i * 0.6, -6 - i * 1.6), w * 1.6 + i * 3, 0.9, 9 + i * 3, K.CLAIR, M.Limestone)
	end
end
function K.lanterne(g, cf, portee)
	K.cyl(g, cf, 0.3, 9, Color3.fromRGB(34, 34, 38), M.Metal)
	local l = K.P(g, V3(1.5, 2, 1.5), cf * CF(0, 9.8, 0), Color3.fromRGB(255, 190, 105), M.Neon)
	K.pyr(g, cf * CF(0, 10.8, 0), 2.6, 1.6, 2.6)
	local p = Instance.new("PointLight")
	p.Color = Color3.fromRGB(255, 180, 100)
	p.Range = portee or 26
	p.Brightness = 1.2
	p.Shadows = false
	p.Parent = l
end
return K
