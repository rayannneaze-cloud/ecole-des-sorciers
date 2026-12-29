-- Plan du relief de la map (x = est, z = sud, 1 unite = 1 stud). Sert a sculpter et a poser les assets.
local P = {}
P.DEMI = 2048 -- demi-largeur de la map
P.EAU = 40 -- futur niveau du lac (a sec pour l'instant)
P.CHATEAU = { x = -232, z = 382, rx = 300, rz = 300, h = 170 }
P.LAC = { { 280, 190, 240, 300 }, { 216, 798, 250, 400 }, { 152, 1300, 180, 250 }, { -8, 0, 290, 112 } }
P.PLATS = {
	Village = { x = 290, z = -780, rx = 250, rz = 215, h = 125, bord = 1.35 },
	Stade = { x = -790, z = 276, rx = 130, rz = 190, h = 130, bord = 1.5 },
	Gare = { x = 590, z = -178, rx = 75, rz = 150, h = 76, bord = 1.6 },
	Cabane = { x = -570, z = -30, rx = 60, rz = 55, h = 126, bord = 1.8 },
	Cabane_hurlante = { x = 690, z = -640, rx = 60, rz = 55, h = 158, bord = 2.2 },
	Hameau_est = { x = 900, z = 620, rx = 120, rz = 100, h = 95, bord = 1.6 },
	Hameau_sud = { x = -110, z = 1240, rx = 115, rz = 95, h = 72, bord = 1.6 },
	Hameau_nord = { x = 540, z = -1560, rx = 115, rz = 95, h = 165, bord = 1.6 },
	Clairiere = { x = -850, z = -1250, rx = 95, rz = 85, h = 138, bord = 1.6 },
	Marais = { x = -350, z = -1690, rx = 270, rz = 120, h = 116, bord = 1.5 },
	Ruines = { x = 1350, z = -900, rx = 95, rz = 85, h = 235, bord = 2 },
}
-- x, z, hauteur
P.ROUTES = {
	Chateau_Village = { { -420, 340, 169 }, { -520, 250, 152 }, { -520, 80, 138 }, { -440, -130, 112 }, { -300, -300, 96 }, { -130, -390, 98 }, { 0, -480, 100 }, { 70, -560, 108 }, { 150, -650, 124 } },
	Grande_Rue = { { 150, -650, 124 }, { 270, -770, 125 }, { 400, -840, 125 }, { 430, -950, 125 }, { 425, -1085, 130 }, { 440, -1250, 145 }, { 500, -1420, 160 }, { 540, -1560, 165 } },
	Village_Gare = { { 400, -840, 125 }, { 530, -760, 126 }, { 590, -600, 122 }, { 600, -400, 96 }, { 590, -178, 76 } },
	Cabane_hurlante = { { 530, -760, 126 }, { 620, -720, 142 }, { 690, -640, 158 } },
	Rive_est = { { 590, -178, 76 }, { 690, 60, 90 }, { 780, 350, 95 }, { 900, 620, 95 }, { 840, 980, 84 }, { 640, 1350, 79 }, { 420, 1640, 82 } },
	Viaduc_sud = { { -232, 660, 169 }, { -245, 780, 169 }, { -250, 900, 150 }, { -270, 1040, 108 }, { -110, 1240, 72 }, { 10, 1480, 76 }, { 170, 1680, 82 }, { 420, 1640, 82 } },
	Stade = { { -520, 250, 152 }, { -640, 280, 138 }, { -790, 276, 130 } },
	Foret = { { -520, 80, 138 }, { -570, -30, 126 }, { -650, -260, 128 }, { -760, -600, 132 }, { -800, -930, 138 }, { -850, -1250, 138 }, { -650, -1540, 126 }, { -350, -1690, 117 }, { 80, -1660, 140 }, { 330, -1600, 158 }, { 540, -1560, 165 } },
	Ruines = { { 440, -1250, 145 }, { 700, -1180, 160 }, { 960, -1080, 186 }, { 1160, -960, 212 }, { 1350, -900, 235 } },
	Ouest = { { -790, 276, 130 }, { -1050, 180, 146 }, { -1330, -90, 170 }, { -1250, -430, 165 }, { -760, -600, 132 } },
	Porte_nord_ouest = { { 270, -770, 125 }, { 180, -900, 125 }, { 110, -1010, 126 }, { 10, -1160, 140 }, { -40, -1400, 142 }, { 80, -1660, 140 } },
	Sud_ouest = { { -270, 1040, 108 }, { -560, 1120, 118 }, { -900, 1180, 130 }, { -1180, 900, 140 }, { -1050, 180, 146 } },
	Est_montagne = { { 900, 620, 95 }, { 1150, 500, 128 }, { 1360, 260, 170 }, { 1400, -200, 205 }, { 1370, -600, 225 }, { 1350, -900, 235 } },
	-- ruelles du village
	Ruelle_ouest = { { 150, -650, 124 }, { 100, -745, 125 }, { 118, -835, 125 }, { 180, -900, 125 } },
	Ruelle_sud = { { 210, -705, 125 }, { 320, -668, 125 }, { 425, -722, 125 }, { 445, -800, 125 }, { 400, -840, 125 } },
	Ruelle_nord = { { 180, -900, 125 }, { 290, -935, 125 }, { 430, -950, 125 } },
	-- voie ferree
	Rail = { { 930, -470, 76 }, { 850, -430, 76 }, { 640, -230, 76 }, { 635, -100, 76 }, { 640, 250, 76 }, { 680, 700, 76 }, { 720, 1150, 78 }, { 780, 1800, 82 } },
}
-- x, z, hauteur du lit, demi-largeur
P.RIVIERES = {
	Village = { { 700, -1960, 176, 16 }, { 780, -1540, 152, 18 }, { 690, -1290, 132, 20 }, { 610, -1090, 112, 42 }, { 420, -1085, 108, 22 }, { 190, -1055, 105, 20 }, { -10, -940, 101, 20 }, { -40, -760, 94, 22 }, { 60, -565, 82, 22 }, { 150, -380, 58, 22 }, { 190, -190, 32, 30 } },
	Foret = { { -1960, -560, 175, 14 }, { -1500, -640, 145, 16 }, { -1000, -860, 122, 18 }, { -520, -900, 104, 18 }, { -340, -620, 84, 20 }, { -300, -310, 60, 20 }, { -190, -50, 30, 28 } },
	Viaduc = { { -1960, 640, 170, 14 }, { -1300, 760, 128, 16 }, { -700, 800, 88, 20 }, { -250, 782, 48, 24 }, { 10, 760, 22, 34 } },
}

local noise, sqrt, abs, max, min, clamp, exp, log = math.noise, math.sqrt, math.abs, math.max, math.min, math.clamp, math.exp, math.log
local function ss(a, b, x)
	local t = clamp((x - a) / (b - a), 0, 1)
	return t * t * (3 - 2 * t)
end
P.ss = ss
local function fbm(x, z, s, o, seed)
	local v, a, t = 0, 1, 0
	for i = 1, o do
		v += noise(x / s, z / s, seed + i * 7.3) * a
		t += a
		a *= 0.5
		s *= 0.5
	end
	return v / t
end
local function ridge(x, z, s, seed)
	local v, a, t = 0, 1, 0
	for i = 1, 4 do
		local n = 1 - abs(noise(x / s, z / s, seed + i * 3.7)) * 2
		v += n * n * a
		t += a
		a *= 0.48
		s *= 0.48
	end
	return v / t
end
local function line(pts, x, z)
	local bd, bh, bw = 1e9, 0, 0
	for i = 1, #pts - 1 do
		local a, b = pts[i], pts[i + 1]
		local dx, dz = b[1] - a[1], b[2] - a[2]
		local t = clamp(((x - a[1]) * dx + (z - a[2]) * dz) / (dx * dx + dz * dz), 0, 1)
		local ex, ez = x - a[1] - dx * t, z - a[2] - dz * t
		local d = ex * ex + ez * ez
		if d < bd then
			bd = d
			bh = a[3] + (b[3] - a[3]) * t
			bw = (a[4] or 0) + ((b[4] or 0) - (a[4] or 0)) * t
		end
	end
	return sqrt(bd), bh, bw
end
-- arrondit les virages (Catmull-Rom)
local function lisse(pts, n)
	local out = {}
	for i = 1, #pts - 1 do
		local p0, p1, p2, p3 = pts[max(i - 1, 1)], pts[i], pts[i + 1], pts[min(i + 2, #pts)]
		for k = 0, n - 1 do
			local t, q = k / n, {}
			for c = 1, #p1 do
				if c <= 2 then
					q[c] = 0.5 * (2 * p1[c] + (p2[c] - p0[c]) * t + (2 * p0[c] - 5 * p1[c] + 4 * p2[c] - p3[c]) * t * t + (3 * p1[c] - p0[c] - 3 * p2[c] + p3[c]) * t ^ 3)
				else
					q[c] = p1[c] + (p2[c] - p1[c]) * t
				end
			end
			table.insert(out, q)
		end
	end
	table.insert(out, pts[#pts])
	return out
end
local boxes = {}
local function box(set)
	local b = { 1e9, 1e9, -1e9, -1e9 }
	for _, p in set do
		b[1] = min(b[1], p[1]) b[2] = min(b[2], p[2]) b[3] = max(b[3], p[1]) b[4] = max(b[4], p[2])
	end
	boxes[set] = b
end
for k, r in P.ROUTES do P.ROUTES[k] = lisse(r, 4) box(P.ROUTES[k]) end
for k, r in P.RIVIERES do P.RIVIERES[k] = lisse(r, 4) box(P.RIVIERES[k]) end
local function near(set, x, z, m)
	local b = boxes[set]
	return x > b[1] - m and x < b[3] + m and z > b[2] - m and z < b[4] + m
end
function P.lac(x, z) -- < 1 dans le lac
	local sum = 0
	for _, e in P.LAC do
		sum += exp(-6 * sqrt(((x - e[1]) / e[3]) ^ 2 + ((z - e[2]) / e[4]) ^ 2))
	end
	return -log(sum + 1e-12) / 6 + noise(x / 170, z / 170, 11.5) * 0.2 + noise(x / 60, z / 60, 4.2) * 0.07
end
function P.route(x, z) -- distance, hauteur, nom
	local bd, bh, bn = 1e9, 0, nil
	for n, r in P.ROUTES do
		if near(r, x, z, 150) then
			local d, h = line(r, x, z)
			if d < bd then
				bd, bh, bn = d, h, n
			end
		end
	end
	return bd, bh, bn
end
function P.riviere(x, z)
	local best, bh, bw = 1e9, 0, 0
	for _, r in P.RIVIERES do
		if near(r, x, z, 180) then
			local d, h, w = line(r, x + noise(x / 90, z / 90, 1.1) * 16, z + noise(x / 90, z / 90, 8.8) * 16)
			if d - w < best - bw then
				best, bh, bw = d, h, w
			end
		end
	end
	return best, bh, bw
end
function P.sombre(x, z) -- grande foret au nord du chateau
	return x < -40 + noise(z / 200, 3) * 90 and z < -300 + noise(x / 170, 7) * 110 and x > -1650
end
-- hauteur, distance route, distance berge, montagne, lac, chateau, nom de route
function P.hauteur(x, z)
	local h = 108 + fbm(x, z, 560, 3, 2) * 78 + noise(x / 130, z / 130, 5.5) * 13 + noise(x / 38, z / 38, 9.1) * 2.6
	local wob = noise(x / 420, z / 420, 21) * 260 + noise(x / 150, z / 150, 33) * 80
	local d = max(abs(x), abs(z)) * 0.74 + sqrt(x * x + z * z) * 0.26 + wob
	local mt = ss(1480, 2020, d)
	if mt > 0 then
		h += mt * (150 + ridge(x, z, 560, 40) * 440) + ss(1400, 1650, d) * noise(x / 60, z / 60, 3) * 16
	end
	-- parc du chateau, a l'ouest
	local cr = 1 - ss(0.4, 1.2, sqrt(((x + 640) / 430) ^ 2 + ((z - 300) / 430) ^ 2))
	h += (136 + noise(x / 90, z / 90, 6) * 9 - h) * cr
	-- cuvette du lac
	local s = P.lac(x, z)
	local lk = 1 - ss(0.86, 1.34, s)
	if lk > 0 then
		h += ((-22 + noise(x / 90, z / 90, 2) * 10 + ss(0.6, 1.08, s) * 64) - h) * lk
	end
	-- promontoire du chateau : falaise a l'est, pente douce a l'ouest
	local c = P.CHATEAU
	local ux = (x - c.x) / c.rx
	local ax, az = abs(ux), abs(z - c.z) / c.rz
	local q = (ax ^ 3 + az ^ 3) ^ (1 / 3) + noise(x / 95, z / 95, 14) * 0.14 + noise(x / 33, z / 33, 17) * 0.045
	local large = 0.17 + 0.5 * (1 - ss(-0.95, -0.35, ux))
	local cf = 1 - ss(1, 1 + large, q)
	if cf > 0 then
		h += (c.h + noise(x / 60, z / 60, 19) * 1.2 - h) * cf
	end
	for _, f in P.PLATS do
		local r = sqrt(((x - f.x) / f.rx) ^ 2 + ((z - f.z) / f.rz) ^ 2)
		if r < f.bord then
			h += (f.h + noise(x / 70, z / 70, 25) * 1.4 - h) * (1 - ss(0.92, f.bord, r))
		end
	end
	local pd, ph, pn = P.route(x, z)
	if pd < 150 then
		local demi = pn == "Rail" and 14 or 9
		h += (ph + noise(x / 50, z / 50, 28) * 0.8 * (pn == "Rail" and 0 or 1) - h) * (1 - ss(demi, clamp(26 + abs(ph - h) * 1.7, 46, 150), pd))
	end
	-- lits des rivieres, a sec
	local rd, rh, rw = P.riviere(x, z)
	if rd < 180 then
		local bank = clamp((h - rh) * 0.5, 12, 90)
		local t = 1 - ss(rw, rw + bank, rd)
		if rh < h then
			h += (rh + min(rd / rw, 1) ^ 2 * 2.2 - h) * t
		end
	end
	return h, pd, rd - rw, mt, s, q, pn
end
return P
