-- Adapte la qualite a l'appareil du joueur pour garder un jeu fluide.
-- Niveaux : 1 = leger, 4 = maximum. Les autres scripts lisent l'attribut NiveauQualite du joueur.
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local OBJECTIF_BAS = 27 -- images/s : en dessous, on allege
local OBJECTIF_HAUT = 52 -- au-dessus, on peut remonter
local player = Players.LocalPlayer
local niveau = UserInputService.PreferredInput == Enum.PreferredInput.Touch and 2 or 3
local ombres = Lighting.GlobalShadows
local effets = {}
for _, e in Lighting:GetChildren() do
	if (e:IsA("SunRaysEffect") or e:IsA("BloomEffect") or e:IsA("DepthOfFieldEffect")) and e.Enabled then
		table.insert(effets, e)
	end
end

local function appliquer()
	player:SetAttribute("NiveauQualite", niveau)
	Lighting.GlobalShadows = ombres and niveau >= 2
	for _, e in effets do
		e.Enabled = niveau >= 3
	end
end
appliquer()

local images, depuis, bon = 0, os.clock(), 0
local dernierChangement = os.clock() + 20 -- laisse la map se charger
RunService.RenderStepped:Connect(function()
	images += 1
	local t = os.clock()
	if t - depuis < 2 then
		return
	end
	local fps = images / (t - depuis)
	images, depuis = 0, t
	bon = if fps >= OBJECTIF_HAUT then bon + 1 else 0
	if t < dernierChangement then
		return
	end
	if fps < OBJECTIF_BAS and niveau > 1 then
		niveau -= 1
		dernierChangement = t + 6
		appliquer()
	elseif bon >= 8 and niveau < 4 then
		niveau += 1
		bon = 0
		dernierChangement = t + 20
		appliquer()
	end
end)
