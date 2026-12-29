-- Applique les 19 matieres du chateau selon le role de chaque piece.
return function(R)
	local MS = game:GetService("MaterialService")
	local M = Enum.Material
	local function C(r, g, b) return Color3.fromRGB(r, g, b) end
	local V = {}
	for _, v in MS:GetChildren() do
		if v:IsA("MaterialVariant") and v.Name:find("^Ch_") then V[v.Name] = v end
	end
	local function met(p, nom, col)
		local v = V[nom]
		if v then
			p.Material = v.BaseMaterial
			p.MaterialVariant = v.Name
			if col then p.Color = col end
		end
	end
	local function clair(c) return (c.R + c.G + c.B) / 3 end
	for _, g in R:GetChildren() do
		if g.Name ~= "Jardins" and g.Name ~= "Details" then
			for _, p in g:GetDescendants() do
				if p:IsA("BasePart") and p.MaterialVariant == "" then
					local m, c = p.Material, p.Color
					local rond = p:IsA("Part") and p.Shape == Enum.PartType.Cylinder
					if m == M.Brick then
						if g.Name == "Remparts" then met(p, "Ch_PierreMousse", C(150, 154, 138))
						elseif clair(c) < 0.31 then met(p, "Ch_PierreBase", C(205, 198, 188))
						elseif rond then met(p, "Ch_PierreTour", C(225, 216, 202))
						elseif g.Name == "Cloitre" or g.Name == "Bibliotheque" or g.Name == "HangarBateaux" then met(p, "Ch_PierreAile", C(138, 130, 118))
						else met(p, "Ch_PierreTaille", C(150, 142, 130)) end
					elseif m == M.Limestone then
						if g.Name == "Cours" then met(p, "Ch_Marbre", C(150, 148, 142)) else met(p, "Ch_PierreSculptee", C(150, 142, 128)) end
					elseif m == M.RoofShingles then
						if g.Name == "Remparts" or g.Name == "Cloitre" or g.Name == "PontCouvert" then met(p, "Ch_ArdoiseUsee", C(78, 84, 96)) else met(p, "Ch_Ardoise", C(150, 156, 170)) end
					elseif m == M.Pavement then
						if g.Name == "Viaduc" then met(p, "Ch_PavesViaduc", C(225, 220, 210)) elseif p.Size.X > 150 and p.Size.Z > 100 then met(p, "Ch_DallesCloitre", C(150, 144, 132)) else met(p, "Ch_PavesCour", C(140, 136, 128)) end
					elseif m == M.Wood then met(p, "Ch_BoisPoutre", C(215, 195, 175))
					elseif m == M.WoodPlanks then
						if g.Name == "PontCouvert" or g.Name == "HangarBateaux" then met(p, "Ch_BoisPlancher", C(200, 188, 172)) else met(p, "Ch_BoisPorte", C(225, 200, 176)) end
					elseif m == M.Metal then
						if c.R > 0.5 then met(p, "Ch_Bronze", C(170, 176, 150)) elseif c.B > c.R + 0.03 then met(p, "Ch_Plomb", C(96, 100, 108)) else met(p, "Ch_FerForge", C(90, 88, 88)) end
					elseif m == M.Fabric then met(p, "Ch_Etoffe") end
				end
			end
		end
	end
end
