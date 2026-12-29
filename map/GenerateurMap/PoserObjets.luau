-- Repose arbres, rochers, falaises et fleurs a leur place exacte.
-- Les modeles ne sont pas copies ici : on les recharge avec leur identifiant Roblox.
local AssetService = game:GetService("AssetService")
local HttpService = game:GetService("HttpService")
local D = script.Parent.Donnees
local G = {}
local gabarits = {}
G.echecs = {}

local function gabarit(i, cles)
	if gabarits[i] ~= nil then return gabarits[i] end
	local k, p = cles[i], nil
	if k.c == "MeshPart" then
		local ok, r = pcall(function()
			return AssetService:CreateMeshPartAsync(Content.fromUri(k.i), { CollisionFidelity = Enum.CollisionFidelity[k.f] })
		end)
		if not ok then
			G.echecs[k.i] = tostring(r)
			gabarits[i] = false
			return false
		end
		p = r
		p.TextureID = k.x
		p.DoubleSided = k.d == true
		if k.a then
			local s = Instance.new("SurfaceAppearance")
			s.ColorMap, s.NormalMap, s.RoughnessMap, s.MetalnessMap = k.a[1], k.a[2], k.a[3], k.a[4]
			s.AlphaMode = Enum.AlphaMode[k.a[5]]
			s.Color = Color3.fromHex(k.a[6])
			s.Parent = p
		end
	else
		p = Instance.new(k.c)
		if k.h then p.Shape = Enum.PartType[k.h] end
	end
	p.Anchored, p.CanTouch = true, false
	p.Material, p.MaterialVariant, p.Color = Enum.Material[k.m], k.v, Color3.fromHex(k.k)
	p.Transparency, p.CanCollide, p.CanQuery, p.CastShadow = k.t, k.l, k.q, k.s
	gabarits[i] = p
	return p
end

-- pose un groupe (ex : "Nature/Sapins") dans le dossier donne ; renvoie le nombre de pieces
function G.groupe(nom, dossier)
	local cles = require(D.Cles)
	local n = 0
	for _, m in D:GetChildren() do
		if m:GetAttribute("Groupe") == nom or m.Name:match("^(.-)__%d+$") == nom:gsub("/", "_") then
			for _, e in require(m) do
				local g = gabarit(e[1], cles)
				if g then
					local p = g:Clone()
					p.Name = e[2]
					p.Size = Vector3.new(e[10], e[11], e[12])
					p.CFrame = CFrame.new(e[4], e[5], e[6]) * CFrame.fromOrientation(e[7], e[8], e[9])
					p.Parent = dossier
					n += 1
					if n % 300 == 0 then task.wait() end
				end
			end
		end
	end
	return n
end

G.CATEGORIES = { "ForetSombre", "Sapins", "Bosquets", "Parois", "Reliefs", "Rochers", "Sols", "Neige", "Troncs", "Details" }
return G
