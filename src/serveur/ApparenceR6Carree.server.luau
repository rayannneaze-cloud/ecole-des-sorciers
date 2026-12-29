-- Garde vetements, accessoires, visage et couleurs du joueur, avec un corps R6 carre.
local Players = game:GetService("Players")
local BODY = { "Head", "Torso", "LeftArm", "RightArm", "LeftLeg", "RightLeg" }

local function onCharacter(player, character)
	local humanoid = character:WaitForChild("Humanoid")
	local ok, err = pcall(function()
		local desc = Players:GetHumanoidDescriptionFromUserIdAsync(math.max(player.UserId, 1))
		for _, part in BODY do
			desc[part] = 0
		end
		if not character:IsDescendantOf(workspace) then
			character.AncestryChanged:Wait()
		end
		humanoid:ApplyDescriptionAsync(desc)
	end)
	if not ok then
		warn("Apparence non chargee pour " .. player.Name .. " : " .. tostring(err))
	end
end

local function onPlayer(player)
	player.CharacterAdded:Connect(function(character)
		onCharacter(player, character)
	end)
	if player.Character then
		onCharacter(player, player.Character)
	end
end

Players.PlayerAdded:Connect(onPlayer)
for _, player in Players:GetPlayers() do
	task.spawn(onPlayer, player)
end
