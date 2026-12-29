-- Decide quelles plantes poussent dans chaque case de 24 x 24 studs, selon la zone.
-- Meme resultat a chaque visite et pour tous les joueurs (tirage lie a la case).
local P = require(script.Parent:WaitForChild("PlanTerrain"))
local V = {}
V.CASE = 24
local noise = math.noise

local ZONES = {
	-- { modele, poids, echelle min, echelle max }
	prairie = { n = 2, { "HerbeLongue", 2, 0.35, 0.6 }, { "Trefle", 2, 0.8, 1.2 }, { "HerbePenchee", 1, 0.4, 0.6 } },
	fleurs = { n = 6, { "FleurRouge", 2, 0.6, 1 }, { "PlanteRose", 1, 0.6, 1 }, { "FleursBlanches", 3, 0.8, 1.3 }, { "FleurBlanche", 2, 0.8, 1.3 }, { "Fleur1", 3, 0.7, 1.1 }, { "Fleur2", 3, 0.8, 1.2 }, { "Fleur4", 3, 0.9, 1.3 } },
	lande = { n = 4, { "Rhodo1", 2, 0.7, 1.1 }, { "Rhodo2", 3, 0.6, 1 }, { "Laurier", 2, 0.7, 1.2 }, { "Buisson1", 1, 0.7, 1.1 }, { "HerbeSeche", 2, 0.4, 0.7 } },
	foret = { n = 9, { "Fougere", 4, 0.6, 1.1 }, { "Fougere1", 3, 0.6, 1.1 }, { "FougereBasse", 5, 0.6, 1 }, { "Fougere2", 1, 0.7, 1 }, { "FougereHetre1", 4, 1, 1.7 }, { "FougereHetre2", 4, 0.9, 1.5 }, { "TapisFeuilles", 4, 0.8, 1.3 }, { "Trefle", 4, 0.8, 1.3 }, { "PlanteFeuille", 2, 0.6, 1 }, { "Arbuste1", 1, 0.6, 1 }, { "FougereSeche", 2, 0.8, 1.2 } },
	clairiere = { n = 4, { "Fougere1", 2, 0.5, 0.9 }, { "Arbuste2", 1, 0.6, 1 }, { "Laurier", 2, 0.7, 1.1 }, { "FleurFine", 2, 0.7, 1.1 }, { "Trefle", 3, 0.8, 1.2 }, { "BuissonRond", 1, 0.5, 0.9 } },
	rive = { n = 7, { "HerbePenchee", 4, 0.45, 0.8 }, { "HerbeSeche", 3, 0.5, 0.9 }, { "Iris", 3, 0.9, 1.4 }, { "GrandeFeuille", 2, 0.8, 1.3 }, { "HerbeLongue", 2, 0.4, 0.7 }, { "HerbePenchee", 2, 0.4, 0.7 } },
	marais = { n = 11, { "HerbePenchee", 5, 0.45, 0.8 }, { "HerbeSeche", 4, 0.5, 0.9 }, { "Iris", 3, 1, 1.5 }, { "GrandeFeuille", 2, 1, 1.6 }, { "HerbePenchee", 2, 0.5, 0.8 }, { "HerbeSeche", 2, 0.5, 0.8 } },
	pelouse = { n = 1, { "Trefle", 3, 0.7, 1 }, { "FleurBlanche", 1, 0.7, 1 }, },
	village = { n = 2, { "Fleur1", 1, 0.7, 1 }, { "FleurRouge", 1, 0.6, 0.9 }, { "PlanteFeuille", 1, 0.6, 0.9 }, { "Trefle", 2, 0.8, 1 } },
	altitude = { n = 2, { "HerbeSeche", 4, 0.4, 0.7 }, { "HerbeLongue", 3, 0.35, 0.55 }, { "Laurier", 1, 0.6, 0.9 } },
	seche = { n = 1, { "HerbeSeche", 3, 0.4, 0.7 }, { "Iris", 1, 0.7, 1 } },
}
for _, z in ZONES do
	local total = 0
	for _, e in ipairs(z) do
		total += e[2]
	end
	z.total = total
end

function V.zone(x, z)
	local h, pd, rd, mt, s, q = P.hauteur(x, z)
	if pd < 11 or h > 300 then
		return nil
	end
	local v, b = P.PLATS.Village, P.PLATS.Marais
	if ((x - b.x) / b.rx) ^ 2 + ((z - b.z) / b.rz) ^ 2 < 1.1 then
		return "marais"
	elseif rd < 4 then
		return rd > -8 and "rive" or nil
	elseif rd < 17 then
		return "rive"
	elseif s < 1.08 then
		return "seche"
	elseif s < 1.3 then
		return "rive"
	elseif q < 0.97 then
		return "pelouse"
	elseif ((x - v.x) / v.rx) ^ 2 + ((z - v.z) / v.rz) ^ 2 < 1 then
		return pd > 14 and "village" or nil
	elseif mt > 0.35 or h > 235 then
		return "altitude"
	elseif P.sombre(x, z) then
		return "foret"
	end
	local bosquet = noise(x / 230, z / 230, 70) + noise(x / 90, z / 90, 71) * 0.4
	if bosquet > 0.04 then
		return "clairiere"
	end
	local n = noise(x / 75, z / 75, 80)
	return n > 0.22 and "lande" or n < -0.2 and "fleurs" or "prairie"
end

-- plantes d'une case : { nom, x, z, angle, echelle }
function V.contenu(cx, cz)
	local rng = Random.new(cx * 73856 + cz * 19349 + 5)
	local out = {}
	local C = V.CASE
	local milieu = V.zone((cx + 0.5) * C, (cz + 0.5) * C)
	local nb = milieu and ZONES[milieu].n or 3
	for _ = 1, nb do
		local x, z = (cx + rng:NextNumber()) * C, (cz + rng:NextNumber()) * C
		local angle, tirage, e = rng:NextNumber(0, 6.283), rng:NextNumber(), rng:NextNumber()
		local zone = V.zone(x, z)
		if zone then
			local liste = ZONES[zone]
			local r = tirage * liste.total
			for _, p in ipairs(liste) do
				r -= p[2]
				if r <= 0 then
					table.insert(out, { p[1], x, z, angle, p[3] + (p[4] - p[3]) * e })
					break
				end
			end
		end
	end
	return out
end

return V
