-- Partage l'orientation de la tete de chaque joueur avec les autres.
local remote = game:GetService("ReplicatedStorage"):WaitForChild("RegardTete")
local MAX_YAW, MAX_PITCH = math.rad(50), math.rad(22)

remote.OnServerEvent:Connect(function(player, yaw, pitch)
	if type(yaw) ~= "number" or type(pitch) ~= "number" or yaw ~= yaw or pitch ~= pitch then
		return
	end
	local character = player.Character
	if character then
		character:SetAttribute("RegardYaw", math.clamp(yaw, -MAX_YAW, MAX_YAW))
		character:SetAttribute("RegardPitch", math.clamp(pitch, -MAX_PITCH, MAX_PITCH))
	end
end)
