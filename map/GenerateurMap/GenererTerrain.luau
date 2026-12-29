-- Sculpte tout le relief a partir de PlanTerrain (montagnes, ravin, rivieres, routes).
-- La map fait 4096 x 4096 studs, decoupee en 16 x 16 blocs.
local P = require(script.Parent.PlanTerrain)
local M = Enum.Material
local noise, clamp = math.noise, math.clamp
local CELLULES = 64 -- voxels par bloc (1 voxel = 4 studs)
local G = {}
G.BLOCS = 16

-- choisit la matiere du sol selon la pente, la zone et l'altitude
local function matiere(x, z, h, pente, i)
	local pd, rd, mt, s, pn = i[1], i[2], i[3], i[4], i[5]
	local n, n2, n3 = noise(x / 45, z / 45, 50), noise(x / 14, z / 14, 60), noise(x / 160, z / 160, 90)
	local v, b = P.PLATS.Village, P.PLATS.Marais
	local rv = math.sqrt(((x - v.x) / v.rx) ^ 2 + ((z - v.z) / v.rz) ^ 2)
	local rb = math.sqrt(((x - b.x) / b.rx) ^ 2 + ((z - b.z) / b.rz) ^ 2)
	if mt > 0.3 and h > 300 + n * 70 and pente < 1 + (h - 300) / 220 then return M.Snow
	elseif pente > 1.05 + n * 0.25 then return n > 0.15 and M.Slate or M.Rock
	elseif rd < 2 + n * 3 then return rd < -10 + n * 6 and M.Ground or (n2 > 0.1 and M.Rock or M.Sand)
	elseif rv < 1 and pd < 13 then return M.Cobblestone
	elseif pn == "Rail" and pd < 12 then return M.Basalt
	elseif pd < 8 + n2 * 3 then return M.Ground
	elseif s < 0.98 + n3 * 0.12 then return M.Mud
	elseif s < 1.14 then return n > 0.32 and M.Rock or M.Sand
	elseif s < 1.27 and h < 52 + n * 8 then return n2 > 0.2 and M.Rock or M.Sand
	elseif rb < 1 and n + n2 * 0.5 > -0.1 then return M.Mud
	elseif pente > 0.85 + n * 0.2 then return M.Rock
	elseif P.sombre(x, z) and mt < 0.5 and n + n2 * 0.4 > -0.12 then return n2 > 0.3 and M.Ground or M.LeafyGrass
	end
	return n > 0.38 and M.LeafyGrass or M.Grass
end

-- calcule un bloc sans rien ecrire : region, matieres, remplissage
function G.calculer(cx, cz)
	local C = CELLULES
	local X0, Z0 = -P.DEMI + cx * 256, -P.DEMI + cz * 256
	local H, I, bas, haut = {}, {}, 1e9, -1e9
	for i = 0, C + 1 do
		H[i], I[i] = {}, {}
		for k = 0, C + 1 do
			local h, pd, rd, mt, s, _, pn = P.hauteur(X0 + (i - 0.5) * 4, Z0 + (k - 0.5) * 4)
			H[i][k], I[i][k] = h, { pd, rd, mt, s, pn }
			bas, haut = math.min(bas, h), math.max(haut, h)
		end
		if i % 16 == 0 then task.wait() end
	end
	local y0, y1 = math.floor((bas - 30) / 4) * 4, math.ceil((haut + 8) / 4) * 4
	local ny = (y1 - y0) / 4
	local mat, occ = {}, {}
	for i = 1, C do
		local a, b = table.create(ny), table.create(ny)
		for y = 1, ny do a[y], b[y] = table.create(C, M.Air), table.create(C, 0) end
		mat[i], occ[i] = a, b
		for k = 1, C do
			local h = H[i][k]
			local gx, gz = (H[i + 1][k] - H[i - 1][k]) / 8, (H[i][k + 1] - H[i][k - 1]) / 8
			local pente = math.sqrt(gx * gx + gz * gz)
			local m = matiere(X0 + (i - 0.5) * 4, Z0 + (k - 0.5) * 4, h, pente, I[i][k])
			local w = 4 * math.max(1, math.min(pente, 3))
			for y = 1, ny do
				local o = clamp((h - (y0 + (y - 0.5) * 4)) / w + 0.5, 0, 1)
				if o > 0 then a[y][k], b[y][k] = m, o end
			end
		end
	end
	return Region3.new(Vector3.new(X0, y0, Z0), Vector3.new(X0 + 256, y1, Z0 + 256)), mat, occ
end

function G.tout()
	workspace.Terrain:Clear()
	for cx = 0, G.BLOCS - 1 do
		for cz = 0, G.BLOCS - 1 do
			local region, mat, occ = G.calculer(cx, cz)
			workspace.Terrain:WriteVoxels(region, 4, mat, occ)
			task.wait()
		end
		print(("Terrain : %d %%"):format((cx + 1) / G.BLOCS * 100))
	end
end

-- enleve l'herbe sous les dalles et les chemins du chateau
function G.sousLesDalles(chateau)
	local dalles = { Ch_PavesCour = true, Ch_DallesCloitre = true, Ch_PavesViaduc = true }
	for _, p in chateau:GetDescendants() do
		if p:IsA("BasePart") and dalles[p.MaterialVariant] and p.Position.Y > 150 and p.Size.X * p.Size.Z > 40 and p.Size.Y < 6 and p.CFrame.UpVector.Y > 0.9 then
			local ax, az = p.CFrame.RightVector * p.Size.X / 2, p.CFrame.LookVector * p.Size.Z / 2
			local ex, ez = math.abs(ax.X) + math.abs(az.X), math.abs(ax.Z) + math.abs(az.Z)
			local r = Region3.new(p.Position - Vector3.new(ex, 8, ez), p.Position + Vector3.new(ex, 6, ez)):ExpandToGrid(4)
			workspace.Terrain:ReplaceMaterial(r, 4, M.Grass, M.Ground)
			workspace.Terrain:ReplaceMaterial(r, 4, M.LeafyGrass, M.Ground)
		end
	end
end
return G
