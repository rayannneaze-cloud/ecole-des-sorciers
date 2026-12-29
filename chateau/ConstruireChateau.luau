-- Plan du chateau. require(...)(dossier) reconstruit tout l'exterieur.
return function(R, sol)
	local SS = game:GetService("ServerStorage")
	local K = require(SS.KitChateau:Clone())
	local M = Enum.Material
	local V3, CF, A = Vector3.new, CFrame.new, CFrame.Angles
	local Y, H, PI = 171, math.pi / 2, math.pi
	local g
	local function G(n) g = Instance.new("Model") g.Name = n g.Parent = R return g end

	G("GrandeSalle")
	K.aile(g, -20, 330, Y, 190, 64, 66, 54, H, { etages = { { 12, 46 } }, fw = 11, pas = 21, contreforts = true })
	for _, a in { -1, 1 } do for _, t in { -1, 1 } do K.tour(g, -20 + a * 34, 330 + t * 97, Y, 7.5, 88, { fen = 3, toit = 38 }) end end
	K.tourelle(g, -20, 330, Y + 118, 6, 20, 36)
	K.fen(g, CF(-20, Y + 10, 427.6) * A(0, PI, 0), 26, 46)
	K.fen(g, CF(-20, Y + 10, 232.4), 26, 46)

	G("Hall")
	K.aile(g, -118, 392, Y, 110, 72, 84, 46, 0, { etages = { { 10, 22 }, { 42, 28 } }, pas = 26, creneaux = true, lucarnes = true })
	K.portail(g, CF(-118, Y + 1.4, 428.4) * A(0, PI, 0), 20, 30)
	for _, a in { -1, 1 } do K.tour(g, -118 + a * 56, 430, Y, 9, 104, { fen = 4, toit = 46 }) end

	G("TourEscaliers")
	K.carree(g, -128, 300, Y, 88, 88, 214, { etage = 36, toit = 104, fw = 8, fh = 22 })
	for _, a in { -1, 1 } do for _, t in { -1, 1 } do K.tourelle(g, -128 + a * 44, 300 + t * 44, Y + 168, 9, 58, 52) end end

	G("Cloitre")
	local lit = { { 8, 16 }, { 32, 20 } }
	K.aile(g, -330, 325, Y, 186, 44, 62, 38, 0, { etages = lit, lucarnes = true, cheminees = 3 })
	K.aile(g, -440, 420, Y, 176, 44, 62, 38, H, { etages = lit, lucarnes = true, cheminees = 3 })
	K.aile(g, -215, 405, Y, 100, 36, 56, 32, H, { etages = lit, cheminees = 1 })
	K.aile(g, -392, 516, Y, 90, 42, 50, 32, 0, { etages = { { 7, 14 }, { 28, 15 } }, creneaux = true })
	K.aile(g, -258, 516, Y, 90, 42, 50, 32, 0, { etages = { { 7, 14 }, { 28, 15 } }, creneaux = true })
	K.tour(g, -440, 516, Y, 17, 112, { toit = 62 })
	K.tour(g, -440, 325, Y, 15, 104, { toit = 58 })
	K.piece(g, "Arche", CF(-215, Y + 20, 474) * A(0, H, 0), V3(38, 42, 8), true)
	K.creneaux(g, CF(-215, Y + 41, 474) * A(0, H, 0), 38)
	-- galerie du cloitre, tout autour de la cour
	for _, e in { { -330, 351, 176, 0 }, { -330, 491, 176, PI }, { -414, 421, 132, H }, { -238, 400, 90, -H } } do
		local c = CF(e[1], Y, e[2]) * A(0, e[4], 0)
		local n = math.floor(e[3] / 11)
		for i = 0, n do
			local x = (i - n / 2) * e[3] / n
			K.cyl(g, c * CF(x, 0, 6), 0.9, 11, K.CLAIR, M.Limestone)
			K.B(g, c * CF(x, 0, 6), 2.6, 1.4, 2.6, K.CLAIR, M.Limestone)
			K.B(g, c * CF(x, 10.4, 6), 2.8, 1.2, 2.8, K.CLAIR, M.Limestone)
		end
		K.B(g, c * CF(0, 11.6, 6), e[3] + 3, 3, 2.4)
		K.P(g, V3(e[3] + 3, 4, 13), c * CF(0, 16.6, 0.6) * A(0, PI, 0), K.TOIT, M.RoofShingles, "WedgePart")
	end

	G("TourHorloge")
	local c = K.carree(g, -325, 522, Y, 50, 50, 150, { etage = 36, toit = 82, fen = 2, fw = 6, fh = 18 })
	for f = 0, 3 do
		local q = c * A(0, f * H, 0) * CF(0, 118, -25.4)
		K.cyl(g, q * A(H, 0, 0), 13.5, 1, Color3.fromRGB(196, 180, 144), M.Limestone).CanCollide = false
		K.piece(g, "Rosace", q * CF(0, 0, -1), V3(29, 29, 1.6)).CanCollide = false
		for i = 1, 12 do K.P(g, V3(0.9, 2.6, 0.5), q * A(0, 0, i / 12 * PI * 2) * CF(0, 10.6, -1.4), Color3.fromRGB(34, 30, 28), M.Metal).CanCollide = false end
		for _, e in { { -0.9, 8.5, 1.2 }, { 1.9, 6, 1.6 } } do K.P(g, V3(e[3], e[2], 0.6), q * A(0, 0, e[1]) * CF(0, e[2] / 2 - 1, -1.9), Color3.fromRGB(26, 22, 20), M.Metal).CanCollide = false end
	end
	for _, a in { -1, 1 } do for _, t in { -1, 1 } do K.tourelle(g, -325 + a * 25, 522 + t * 25, Y + 112, 5, 42, 30) end end

	G("Bibliotheque")
	K.aile(g, -335, 218, Y, 136, 52, 80, 46, 0, { etages = { { 10, 24 }, { 44, 28 } }, pas = 26, contreforts = true, cheminees = 2, lucarnes = true })

	G("GrandesTours")
	K.tour(g, -222, 238, Y, 25, 214, { toit = 104 })
	K.tour(g, -178, 206, Y, 14, 168, { toit = 66 })
	K.tour(g, -256, 196, Y, 12, 146, { toit = 58 })
	for i = 1, 3 do local a = i * 2.09 + 0.5 K.tourelle(g, -222 + math.cos(a) * 27, 238 + math.sin(a) * 27, Y + 150 + i * 8, 6, 44, 36) end
	K.tour(g, -428, 232, Y, 22, 190, { toit = 94 })
	K.tour(g, -474, 286, Y, 15, 138, { toit = 64 })
	for i = 1, 2 do local a = i * 2.6 K.tourelle(g, -428 + math.cos(a) * 24, 232 + math.sin(a) * 24, Y + 138, 5.5, 38, 32) end

	G("TourAstronomie")
	K.aile(g, -30, 478, Y, 92, 34, 46, 30, H, { etages = { { 8, 24 } }, creneaux = true })
	K.tour(g, -32, 560, Y, 26, 250, { creneaux = true, etage = 34 })
	K.tour(g, -32, 560, Y + 262, 14, 40, { toit = 62, sous = 2, etage = 60, fen = 5 })
	for i = 1, 3 do local a = i * 2.09 K.tourelle(g, -32 + math.cos(a) * 28, 560 + math.sin(a) * 28, Y + 176 + i * 10, 6.5, 56, 40) end
	K.tour(g, -66, 532, Y, 11, 128, { toit = 54 })

	-- PORTE FORTIFIEE + VIADUC
	G("Porte")
	for _, a in { -1, 1 } do
		K.tour(g, -245 + a * 32, 656, Y, 15, 92, { toit = 60, sous = 40 })
		K.tourelle(g, -245 + a * 15, 645, Y + 62, 4.5, 26, 24)
	end
	K.piece(g, "Arche", CF(-245, Y + 27, 656), V3(40, 54, 26), true)
	K.B(g, CF(-245, Y + 54, 656), 40, 20, 26)
	for _, s in { 0, PI } do
		K.creneaux(g, CF(-245, Y + 74, 656) * A(0, s, 0) * CF(0, 0, -13.2), 40)
		for i = -1, 1 do K.fen(g, CF(-245, Y + 57, 656) * A(0, s, 0) * CF(i * 10, 0, -12.9), 5, 13) end
	end
	for i = -5, 5 do K.B(g, CF(-245 + i * 2.6, Y + 26, 668.4), 0.6, 13, 0.6, Color3.fromRGB(34, 32, 32), M.Metal) end

	G("Viaduc")
	local z0, z1, y0, y1 = 666, 870, Y + 0.6, 157.2
	local L = math.sqrt((z1 - z0) ^ 2 + (y1 - y0) ^ 2)
	local d = CFrame.lookAt(V3(-245, (y0 + y1) / 2, (z0 + z1) / 2), V3(-245, y1, z1))
	K.P(g, V3(26, 5, L + 10), d * CF(0, -2.5, 0), K.SOMBRE, M.Brick)
	K.P(g, V3(22, 0.5, L + 10), d * CF(0, 0.1, 0), Color3.fromRGB(98, 91, 80), M.Pavement)
	local n = 6
	for i = 0, n do
		local t = i / n
		local z, yy = z0 + (z1 - z0) * t, y0 + (y1 - y0) * t
		local bas = math.min(sol(-245, z), sol(-257, z), sol(-233, z)) - 8
		local top = yy - 5
		if top - bas > 6 then
			K.B(g, CF(-245, bas, z), 22, top - bas, 8, K.PIERRE)
			if top - bas > 40 then
				K.B(g, CF(-245, bas, z), 30, (top - bas) * 0.42, 13, K.SOMBRE)
				for _, a in { -1, 1 } do K.piece(g, "Contrefort", CF(-245 + a * 14, bas + (top - bas) / 2, z) * A(0, -a * H, 0), V3(6.5, top - bas + 6, 9), true) end
			end
		end
		for _, a in { -1, 1 } do
			K.B(g, CF(-245 + a * 12, yy, z), 3.6, 9, 3.6, K.SOMBRE)
			K.lanterne(g, CF(-245 + a * 12, yy + 9, z), 30)
		end
		if i < n then
			local zm, ym = z + (z1 - z0) / n / 2, yy + (y1 - y0) / n / 2
			local ha = math.min(34, math.max(10, ym - 5 - sol(-245, zm) + 4))
			K.piece(g, "Arche", CF(-245, ym - 5 - ha / 2, zm) * A(0, H, 0), V3((z1 - z0) / n, ha, 20), true)
		end
	end
	for _, a in { -1, 1 } do
		K.P(g, V3(1.6, 4.4, L + 8), d * CF(a * 12, 2.2, 0), K.PIERRE, M.Brick)
		K.P(g, V3(2.4, 0.8, L + 8), d * CF(a * 12, 4.6, 0), K.CLAIR, M.Limestone)
	end
	for _, a in { -1, 1 } do K.tour(g, -245 + a * 20, 878, sol(-245 + a * 20, 878), 8, 40, { toit = 34, fen = 3 }) end

	-- REMPARTS le long du plateau
	G("Remparts")
	local pts = {}
	for i = 0, 27 do
		local t = i / 28 * PI * 2
		local cx, sx = math.cos(t), math.sin(t)
		table.insert(pts, V3(-232 + 281 * math.sign(cx) * math.abs(cx) ^ 0.6667, Y, 382 + 281 * math.sign(sx) * math.abs(sx) ^ 0.6667))
	end
	for i, p in pts do
		local q = pts[i % #pts + 1]
		-- le mur s'arrete contre les deux tours de la porte, a gauche comme a droite
		local function coupe(a, b2)
			if a.Z > 600 and a.X > -291 and a.X < -199 then
				local cible = b2.X < -245 and -289 or -201
				return V3(cible, Y, a.Z + (b2.Z - a.Z) * (cible - a.X) / (b2.X - a.X) - 4)
			end
			return a
		end
		p, q = coupe(p, q), coupe(q, p)
		local mil = (p + q) / 2
		local porte = math.abs(mil.X + 245) < 30 and mil.Z > 600
		local ouest = mil.X < -470 and math.abs(mil.Z - 290) < 32
		local pont = mil.Z < 130 and math.abs(mil.X + 400) < 24
		local falaise = mil.X > 20 and math.abs(mil.Z - 480) < 34
		if not (porte or ouest or pont or falaise) and (q - p).Magnitude > 4 then
			local lg = (q - p).Magnitude
			local w = CFrame.lookAt(mil, mil + (q - p):Cross(Vector3.yAxis).Unit)
			if (w.LookVector:Dot(mil - V3(-232, Y, 382))) < 0 then w *= A(0, PI, 0) end
			K.B(g, w * CF(0, -26, 0), lg + 2, 42, 7)
			K.B(g, w * CF(0, 15, 0), lg + 2, 1.2, 9, K.CLAIR, M.Limestone)
			K.creneaux(g, w * CF(0, 16, -3.2), lg)
		end
		if i % 2 == 1 and not (math.abs(p.X + 245) < 50 and p.Z > 600) then
			K.tour(g, p.X, p.Z, Y, 9, 30, { toit = 30, fen = 3, sous = 30, etage = 40, fh = 9 })
		end
	end
	for _, zz in { 262, 318 } do K.tour(g, -508, zz, Y, 10, 46, { toit = 38, fen = 4, sous = 20 }) end
	K.piece(g, "Arche", CF(-508, Y + 16, 290) * A(0, H, 0), V3(38, 34, 9), true)
	K.creneaux(g, CF(-508, Y + 33, 290) * A(0, H, 0) * CF(0, 0, 4), 38)

	-- SERRES
	G("Serres")
	local verre = Color3.fromRGB(150, 186, 172)
	for i = 0, 2 do
		local s = CF(-340 + i * 62, Y, 142)
		K.B(g, s, 54, 3.4, 28, K.SOMBRE)
		local mur = K.B(g, s * CF(0, 3.4, 0), 53, 10, 27, verre, M.Glass)
		mur.Transparency = 0.45
		for k = 0, 1 do
			local t = K.P(g, V3(53, 10, 13.5), s * A(0, k * PI, 0) * CF(0, 18.4, -6.75), verre, M.Glass, "WedgePart")
			t.Transparency = 0.45
		end
		for x = -26.5, 26.5, 10.6 do
			for _, a in { -1, 1 } do
				K.B(g, s * CF(x, 3.4, a * 13.6), 0.6, 10, 0.6, Color3.fromRGB(52, 66, 58), M.Metal)
				K.P(g, V3(0.6, 0.6, 17), s * CF(x, 18.5, a * 6.8) * A(a * 0.637, 0, 0), Color3.fromRGB(52, 66, 58), M.Metal)
			end
		end
		K.B(g, s * CF(0, 23, 0), 54, 0.8, 0.8, Color3.fromRGB(52, 66, 58), M.Metal)
	end

	-- PONT COUVERT vers le nord, puis tour d'escalier
	G("PontCouvert")
	local pz0, pz1 = 112, -66
	local nb = 14
	local pas = (pz0 - pz1) / nb
	K.B(g, CF(-400, Y - 1, (pz0 + pz1) / 2), 15, 1.6, pz0 - pz1 + 4, K.BOIS, M.WoodPlanks)
	for i = 0, nb do
		local z = pz0 - i * pas
		for _, a in { -1, 1 } do
			K.B(g, CF(-400 + a * 6.6, Y, z), 1, 12, 1, K.BOIS, M.Wood)
			K.P(g, V3(1, 8.5, 0.9), CF(-400 + a * 3.6, Y + 13, z) * A(0, 0, a * 0.95), K.BOIS, M.Wood)
		end
		K.B(g, CF(-400, Y + 11.6, z), 15, 1, 1, K.BOIS, M.Wood)
		if i % 3 == 1 then
			local b = sol(-400, z) - 6
			if Y - 1 - b > 8 then
				for _, a in { -1, 1 } do
					local h = Y - 1 - b
					K.P(g, V3(2.2, h + 1, 2.2), CF(-400 + a * (6 + h * 0.06), b + h / 2, z) * A(0, 0, a * 0.12), K.BOIS, M.Wood)
				end
				for yy = b + 14, Y - 10, 18 do K.B(g, CF(-400, yy, z), 14 + (Y - yy) * 0.24, 1.2, 1.2, K.BOIS, M.Wood) end
			end
		end
		if i < nb then
			for _, a in { -1, 1 } do
				K.B(g, CF(-400 + a * 6.6, Y + 3.6, z - pas / 2), 0.7, 0.7, pas, K.BOIS, M.Wood)
				K.P(g, V3(0.5, 0.6, pas * 1.05), CF(-400 + a * 6.6, Y + 1.9, z - pas / 2) * A((i % 2 == 0 and 1 or -1) * 0.27, 0, 0), K.BOIS, M.Wood)
			end
		end
	end
	K.toit(g, CF(-400, Y + 12.4, (pz0 + pz1) / 2) * A(0, H, 0), pz0 - pz1 + 6, 9, 19)
	-- tour d'escalier a ciel ouvert qui redescend au sol
	local tx, tz = -400, -88
	local bas = sol(tx, tz)
	local haut = Y - 0.2
	K.cyl(g, CF(tx, bas - 8, tz), 5, haut - bas + 30, K.SOMBRE, M.Brick)
	local marches = math.ceil((haut - bas) / 1.1)
	for i = 0, marches do
		local a = H - i * 0.21
		K.P(g, V3(11, 1.1, 5), CF(tx, haut - i * 1.1 - 0.5, tz) * A(0, a, 0) * CF(-10, 0, 0), K.CLAIR, M.Limestone)
		if i % 3 == 0 then K.P(g, V3(0.8, 5, 0.8), CF(tx, haut - i * 1.1 + 2, tz) * A(0, a, 0) * CF(-15.2, 0, 0), Color3.fromRGB(40, 38, 38), M.Metal) end
	end
	K.B(g, CF(tx, haut - 1.4, tz + 10), 15, 1.6, 14, K.CLAIR, M.Limestone)
	K.cone(g, CF(tx, haut + 20, tz), 20, 30)
	K.fleche(g, CF(tx, haut + 47, tz), 9)

	-- ESCALIER DE LA FALAISE + HANGAR A BATEAUX
	G("HangarBateaux")
	local vol = { { 84, 1 }, { 95, -1 }, { 103, 1 }, { 110, -1 }, { 116, 1 }, { 124, -1 } }
	local yy = Y
	K.B(g, CF(66, Y - 1.4, 480), 40, 1.6, 12, K.CLAIR, M.Limestone)
	for i, v in vol do
		local zc = 480
		for k = 0, 19 do
			local z = zc + v[2] * (-20 + k * 2 + 1)
			K.B(g, CF(v[1], yy - 1.2 * (k + 1) - 0.4, z), 9, 1.3, 2.1, K.CLAIR, M.Limestone)
		end
		local pente = CF(v[1] + 4.4, yy - 12 + 2.6, zc) * A(v[2] * 0.54, 0, 0)
		K.P(g, V3(0.8, 3.4, 47), pente, K.SOMBRE, M.Brick)
		yy -= 24
		local z = zc + v[2] * 25
		K.B(g, CF(v[1] + 5, yy - 1.6, z), 22, 1.6, 11, K.CLAIR, M.Limestone)
		local b = sol(v[1] + 5, z) - 8
		if yy - 1.6 > b then K.B(g, CF(v[1] + 5, b, z), 14, yy - 1.6 - b, 8, K.SOMBRE) end
		local b2 = sol(v[1], zc) - 8
		if yy + 6 > b2 then K.B(g, CF(v[1], b2, zc), 7, yy + 8 - b2, 6, K.SOMBRE) end
		K.lanterne(g, CF(v[1] + 14, yy, z + v[2] * 3), 24)
	end
	local hx, hz = 176, 470
	local hy = math.max(sol(150, 455), 26)
	K.B(g, CF(150, hy - 2, 460), 46, 2.4, 14, K.BOIS, M.WoodPlanks)
	K.aile(g, hx + 14, hz - 10, hy, 66, 36, 20, 24, H, { etages = { { 5, 11 } }, pas = 12, fw = 5 })
	K.B(g, CF(hx + 14, hy - 34, hz - 10), 38, 30, 68, K.SOMBRE)
	K.piece(g, "Arche", CF(hx + 14, hy + 9, hz - 45), V3(26, 20, 4), true)
	K.tour(g, hx - 6, hz + 24, hy, 6, 34, { toit = 28, fen = 3, sous = 20 })
	for i = 0, 5 do K.cyl(g, CF(hx - 14 + i * 11, hy - 22, hz - 58), 0.9, 24, K.BOIS, M.Wood) end
	K.B(g, CF(hx + 14, hy - 1.4, hz - 58), 66, 1.4, 16, K.BOIS, M.WoodPlanks)

	-- PORTAILS de tous les batiments
	G("Portails")
	for _, e in {
		{ -330, 347.4, PI, 13, 19 }, { -417.6, 420, -H, 13, 19 }, { -233.4, 405, H, 11, 16 }, { -392, 494.6, 0, 9, 14 }, { -258, 494.6, 0, 9, 14 },
		{ -325, 548, PI, 14, 22 }, { -335, 191.4, 0, 14, 22 }, { -128, 254.6, 0, 16, 25 }, { -222, 212, 0, 11, 17 }, { -428, 209, 0, 10, 16 },
		{ -32, 587, PI, 11, 17 }, { -47.6, 478, H, 11, 17 }, { -489.5, 286, H, 8, 13 }, { -463, 420, H, 11, 17 }, { -270, 541, PI, 8, 13 },
		{ -172.8, 300, H, 12, 19 }, { -20, 232, 0, 9, 14 },
	} do
		K.portail(g, CF(e[1], Y + 1.4, e[2]) * A(0, e[3], 0), e[4], e[5])
	end

	-- BANNIERES des quatre maisons
	G("Bannieres")
	local maisons = { Color3.fromRGB(86, 44, 118), Color3.fromRGB(24, 104, 104), Color3.fromRGB(176, 104, 24), Color3.fromRGB(116, 124, 136) }
	local function banniere(cf, i, w, h)
		local col = maisons[(i - 1) % 4 + 1]
		local t = K.P(g, V3(w, h, 0.25), cf * CF(0, -h / 2, 0), col, M.Fabric)
		local p = K.P(g, V3(0.25, w * 0.5, w * 0.5), cf * CF(0, -h, 0) * A(0, H, 0) * A(PI / 4, 0, 0), col, M.Fabric)
		local bord = K.P(g, V3(w + 0.1, 0.8, 0.35), cf * CF(0, -2, 0), Color3.fromRGB(170, 140, 70), M.Fabric)
		local barre = K.P(g, V3(w + 1.6, 0.5, 0.5), cf, Color3.fromRGB(40, 34, 30), M.Metal)
		local lune = K.P(g, V3(0.36, w * 0.5, w * 0.5), cf * CF(0, -h * 0.45, 0) * A(0, H, 0), Color3.fromRGB(196, 168, 92), M.Fabric)
		lune.Shape = Enum.PartType.Cylinder
		for _, q in { t, p, bord, barre, lune } do q.CanCollide = false q.CastShadow = false end
	end
	for i = 1, 4 do
		local a = i <= 2 and -1 or 1
		banniere(CF(-118 + a * (i % 2 == 1 and 41 or 26), Y + 78, 428.9), i, 7, 26)
		banniere(CF(-245 + (i - 2.5) * 9.4, Y + 72, 669.8), i, 6, 15)
	end
	for i = 1, 8 do banniere(CF(12.8, Y + 60, 257 + (i - 0.5) * 21 - 10.5) * A(0, H, 0), i, 4.5, 20) end

	-- COURS : dallage, fontaine, bancs, lanternes
	G("Cours")
	local dalle = Color3.fromRGB(98, 91, 80)
	K.B(g, CF(-326, Y - 0.5, 421), 178, 2, 146, dalle, M.Pavement)
	K.B(g, CF(-245, Y - 0.45, 595), 26, 2, 116, dalle, M.Pavement)
	K.B(g, CF(-130, Y - 0.4, 540), 210, 2, 26, dalle, M.Pavement)
	K.B(g, CF(-118, Y - 0.45, 482), 30, 2, 92, dalle, M.Pavement)
	K.B(g, CF(-215, Y - 0.35, 484), 60, 2, 30, dalle, M.Pavement)
	local f = CF(-326, Y + 1.4, 421)
	K.cyl(g, f, 17, 1, K.CLAIR, M.Limestone)
	K.cyl(g, f, 14, 3.6, K.PIERRE, M.Limestone)
	K.cyl(g, f * CF(0, 3.2, 0), 12.6, 0.6, Color3.fromRGB(58, 78, 84), M.Glass)
	K.cyl(g, f, 2.6, 12, K.CLAIR, M.Limestone)
	K.cyl(g, f * CF(0, 11, 0), 6.4, 1.6, K.CLAIR, M.Limestone)
	K.piece(g, "Pinacle", f * CF(0, 21, 0), V3(4, 18, 4), true)
	for i = 1, 8 do
		local q = f * A(0, i * PI / 4, 0) * CF(0, -0.4, -27)
		if i % 2 == 0 then
			K.B(g, q, 9, 2.2, 2.6, K.CLAIR, M.Limestone)
		else
			K.lanterne(g, q, 34)
		end
	end
	for i = 0, 4 do for _, a in { -1, 1 } do K.lanterne(g, CF(-245 + a * 16, Y, 550 + i * 20), 30) end end
	for i = 0, 3 do for _, a in { -1, 1 } do K.lanterne(g, CF(-118 + a * 18, Y, 452 + i * 24), 30) end end

	-- fenetres et contreforts caches derriere un portail
	for _, d in R:GetDescendants() do
		if d:IsA("BasePart") and (d.Name == "FenetreCadre" or d.Name == "FenetreVitre" or d.Name == "Contrefort") then
			for _, p in K.portes do
				local q = p[1]:PointToObjectSpace(d.Position)
				if math.abs(q.X) < p[2] * 0.85 + d.Size.X * 0.3 and math.abs(q.Z) < 9 and q.Y - d.Size.Y / 2 < p[3] * 1.8 then
					d:Destroy()
					break
				end
			end
		end
	end
	require(SS.HabillerChateau:Clone())(R)
end
