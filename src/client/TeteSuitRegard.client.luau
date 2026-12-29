-- La tete suit un peu la souris (PC) ou la camera (mobile, manette), par-dessus les animations.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local FORCE = 0.6 -- 0 = rien, 1 = regarde exactement la cible
local MAX_YAW = math.rad(50)
local MAX_PITCH = math.rad(22)
local DOUCEUR = 7 -- plus petit = plus lent

local remote = ReplicatedStorage:WaitForChild("RegardTete")
local localPlayer = Players.LocalPlayer
local states = {} -- [personnage] = { yaw, pitch, base, written }
local lastSend, sentYaw, sentPitch = 0, 0, 0

local function localTarget(character)
	local camera = workspace.CurrentCamera
	local head = character:FindFirstChild("Head")
	local root = character:FindFirstChild("HumanoidRootPart")
	if not (camera and head and root) then
		return 0, 0
	end
	local direction = camera.CFrame.LookVector
	if UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse then
		local mouse = UserInputService:GetMouseLocation()
		local ray = camera:ViewportPointToRay(mouse.X, mouse.Y)
		local distance = (camera.CFrame.Position - head.Position).Magnitude + 25
		direction = ray.Origin + ray.Direction * distance - head.Position
	end
	local d = root.CFrame:VectorToObjectSpace(direction).Unit
	local yaw = math.atan2(-d.X, -d.Z)
	local pitch = math.asin(math.clamp(d.Y, -1, 1))
	-- Cible derriere le personnage : la tete revient doucement au centre
	local fade = 1 - math.clamp((math.abs(yaw) - math.rad(100)) / math.rad(50), 0, 1)
	return math.clamp(yaw * FORCE, -MAX_YAW, MAX_YAW) * fade, math.clamp(pitch * FORCE, -MAX_PITCH, MAX_PITCH) * fade
end

RunService.PreSimulation:Connect(function(dt)
	for _, player in Players:GetPlayers() do
		local character = player.Character
		local torso = character and character:FindFirstChild("Torso")
		local neck = torso and torso:FindFirstChild("Neck")
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		if neck and humanoid and humanoid.Health > 0 then
			local yaw, pitch
			if player == localPlayer then
				yaw, pitch = localTarget(character)
				local now = os.clock()
				if now - lastSend > 0.1 and math.abs(yaw - sentYaw) + math.abs(pitch - sentPitch) > 0.03 then
					lastSend, sentYaw, sentPitch = now, yaw, pitch
					remote:FireServer(yaw, pitch)
				end
			else
				yaw = character:GetAttribute("RegardYaw") or 0
				pitch = character:GetAttribute("RegardPitch") or 0
			end

			local state = states[character]
			if not state then
				state = { yaw = 0, pitch = 0 }
				states[character] = state
			end
			local alpha = 1 - math.exp(-DOUCEUR * dt)
			state.yaw += (yaw - state.yaw) * alpha
			state.pitch += (pitch - state.pitch) * alpha

			-- Si aucune animation n'a reecrit le cou, on repart de la pose d'origine au lieu de cumuler
			local current = neck.Transform
			if not (state.written and current:FuzzyEq(state.written, 1e-5)) then
				state.base = current
			end
			local r = neck.C0.Rotation
			local offset = CFrame.Angles(0, state.yaw, 0) * CFrame.Angles(state.pitch, 0, 0)
			neck.Transform = r:Inverse() * offset * r * state.base
			state.written = neck.Transform
		end
	end
	for character in states do
		if not character.Parent then
			states[character] = nil
		end
	end
end)
