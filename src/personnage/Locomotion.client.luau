-- Idle -> marche -> elan (0,5 s) -> course. Maintenir Shift (clavier), L3 (manette) ou le bouton tactile.
local AnimationClipProvider = game:GetService("AnimationClipProvider")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

-- Reglages
local VITESSE_MARCHE = 6.5
local VITESSE_COURSE = 14
local MARCHE_AVANT_COURSE = 0.35 -- secondes de marche obligatoires avant l'elan
local DUREE_ELAN = 0.5
local DUREE_RALENTI = 0.4
local PAUSE_VARIANTE = NumberRange.new(9, 16) -- secondes d'idle entre deux variantes

local character = script.Parent
local humanoid = character:WaitForChild("Humanoid")
local animator = humanoid:WaitForChild("Animator")
local root = character:WaitForChild("HumanoidRootPart")
local animate = character:WaitForChild("Animate")
local clips = ReplicatedStorage:WaitForChild("Animations")
local courir = ReplicatedStorage:WaitForChild("Inputs"):WaitForChild("PlayContext"):WaitForChild("Courir")

-- L'ID publie se met dans l'attribut PublishedId de chaque animation.
-- Sans ID, l'animation est jouee en apercu, dans Studio seulement.
local function load(name)
	local clip = clips:WaitForChild(name)
	local id = clip:GetAttribute("PublishedId")
	if not id or id == "" then
		if not RunService:IsStudio() then
			return nil
		end
		id = AnimationClipProvider:RegisterAnimationClip(clip)
	end
	local animation = Instance.new("Animation")
	animation.AnimationId = id
	local track = animator:LoadAnimation(animation)
	track.Priority = clip.Priority
	track.Looped = clip.Loop
	return track
end

local idle, walk, run, elan = load("Idle_R6"), load("MarcheChill_R6"), load("CourseChill_R6"), load("Elan_R6")
local variants = { load("IdleRegarde_R6"), load("IdleEtire_R6") }
local landing = load("Atterrissage_R6")

-- Le saut et la chute restent joues par Animate : on remplace seulement ses animations
for slot, info in { jump = { "JumpAnim", "SautChill_R6" }, fall = { "FallAnim", "ChuteChill_R6" } } do
	local track = load(info[2])
	if track then
		animate:WaitForChild(slot):WaitForChild(info[1]).AnimationId = track.Animation.AnimationId
	end
end

local ready = idle and walk and run and elan and #variants == 2

if ready then
	local deadline = os.clock() + 10
	while os.clock() < deadline and (idle.Length == 0 or walk.Length == 0 or run.Length == 0) do
		task.wait()
	end
	animate:SetAttribute("LocomotionExterne", true)
	for _, track in { idle, walk, run } do
		track:Play(0, 0.001, 1)
	end
end

local lastWeight, lastSpeed = {}, {}
local function setWeight(track, weight)
	weight = math.clamp(weight, 0.001, 1)
	local last = lastWeight[track] or 0.001
	if math.abs(weight - last) > 0.04 or (weight ~= last and (weight == 1 or weight == 0.001)) then
		lastWeight[track] = weight
		track:AdjustWeight(weight, 0.06)
	end
end
local function setSpeed(track, speed)
	if math.abs(speed - (lastSpeed[track] or 1)) > 0.03 then
		lastSpeed[track] = speed
		track:AdjustSpeed(speed)
	end
end

local function approach(value, target, step)
	return if value < target then math.min(value + step, target) else math.max(value - step, target)
end

-- Bouton tactile
local gui = Instance.new("ScreenGui")
gui.Name = "BoutonCourir"
gui.ResetOnSpawn = true
local button = Instance.new("TextButton")
button.Name = "Courir"
button.AnchorPoint = Vector2.new(1, 1)
button.Position = UDim2.new(1, -110, 1, -30)
button.Size = UDim2.fromOffset(64, 64)
button.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
button.BackgroundTransparency = 0.45
button.TextColor3 = Color3.new(1, 1, 1)
button.Font = Enum.Font.GothamBold
button.TextSize = 13
button.Text = "Courir"
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(1, 0)
corner.Parent = button
button.Parent = gui
gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
courir:WaitForChild("Tactile").UIButton = button
local function updateButton()
	gui.Enabled = UserInputService.PreferredInput == Enum.PreferredInput.Touch
end
local inputConnection = UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(updateButton)
updateButton()

local random = Random.new()
local state = "Idle"
local walkTime, elanTime = 0, 0
local blend = 0 -- 0 = marche, 1 = course
local moveWeight = 0 -- 0 = idle, 1 = deplacement
local nextVariant = random:NextNumber(PAUSE_VARIANTE.Min, PAUSE_VARIANTE.Max)
local variant, lastIndex
local airTime = 0

local function setState(new)
	if state ~= new then
		state = new
		character:SetAttribute("Locomotion", new)
	end
end

local function stopVariant(fade)
	if variant then
		variant:Stop(fade)
		variant = nil
	end
end

local connection = RunService.Heartbeat:Connect(function(dt)
	local anim = animate:GetAttribute("Anim")
	local grounded = if ready then (anim == "idle" or anim == "walk") else humanoid.FloorMaterial ~= Enum.Material.Air
	local velocity = root.AssemblyLinearVelocity
	local speed = Vector3.new(velocity.X, 0, velocity.Z).Magnitude
	local moving = grounded and speed > 0.6 and humanoid.MoveDirection.Magnitude > 0.05

	-- Atterrissage : complet a l'arret, leger en mouvement
	if anim == "jump" or anim == "fall" then
		airTime += dt
	else
		if grounded and airTime > 0.25 and landing then
			landing:Play(0.05, if moving then 0.35 else 1)
		end
		airTime = 0
	end
	if landing and landing.IsPlaying and (not grounded or landing.TimePosition > landing.Length - 0.12) then
		landing:Stop(0.12)
	end

	-- Etats. En l'air on garde l'etat pour ne pas perdre l'elan pendant un saut.
	if grounded then
		if not moving then
			walkTime = 0
			setState("Idle")
		else
			local wantsRun = courir:GetState() == true
			walkTime += dt
			if state == "Idle" then
				setState("Marche")
			elseif state == "Marche" and wantsRun and walkTime >= MARCHE_AVANT_COURSE and blend < 0.2 then
				elanTime = 0
				setState("Elan")
				if ready then
					elan:Play(0.08)
				end
			elseif state == "Elan" then
				elanTime += dt
				if not wantsRun then
					setState("Marche")
				elseif elanTime >= DUREE_ELAN then
					setState("Course")
				end
			elseif state == "Course" and not wantsRun then
				setState("Marche")
			end
		end

		if state == "Elan" then
			local t = math.clamp(elanTime / DUREE_ELAN, 0, 1)
			blend = math.max(blend, t * t * (3 - 2 * t))
		else
			blend = approach(blend, if state == "Course" then 1 else 0, dt / DUREE_RALENTI)
		end
	end
	humanoid.WalkSpeed = VITESSE_MARCHE + (VITESSE_COURSE - VITESSE_MARCHE) * blend

	if not ready then
		return
	end
	if elan.IsPlaying and (state ~= "Elan" or elanTime >= DUREE_ELAN - 0.12) then
		elan:Stop(0.15)
	end

	-- Marche et course avancent a la meme phase, donc les jambes ne sautent pas pendant le melange
	if moveWeight == 0 and moving then
		walk.TimePosition = 0
		run.TimePosition = 0
	end
	if grounded then -- en l'air on garde la valeur, pour retomber directement dans la course
		moveWeight = approach(moveWeight, if moving then 1 else 0, dt / 0.2)
	end
	local walkCadence = math.max(speed, 1.5) / VITESSE_MARCHE / math.max(walk.Length, 0.1)
	local runCadence = math.max(speed, 1.5) / VITESSE_COURSE / math.max(run.Length, 0.1)
	local cadence = walkCadence + (runCadence - walkCadence) * blend
	setSpeed(walk, cadence * walk.Length)
	setSpeed(run, cadence * run.Length)

	setWeight(idle, if grounded then 1 - moveWeight else 0)
	setWeight(walk, if grounded then moveWeight * (1 - blend) else 0)
	setWeight(run, if grounded then moveWeight * blend else 0)

	-- Variantes d'idle
	if grounded and state == "Idle" and not character:FindFirstChildOfClass("Tool") then
		if variant then
			if not variant.IsPlaying or variant.TimePosition >= variant.Length - 0.5 then
				stopVariant(0.5)
			end
		else
			nextVariant -= dt
			if nextVariant <= 0 then
				nextVariant = random:NextNumber(PAUSE_VARIANTE.Min, PAUSE_VARIANTE.Max)
				lastIndex = if lastIndex then lastIndex % #variants + 1 else random:NextInteger(1, #variants)
				variant = variants[lastIndex]
				variant:Play(0.5)
			end
		end
	else
		stopVariant(0.2)
		nextVariant = random:NextNumber(PAUSE_VARIANTE.Min, PAUSE_VARIANTE.Max)
	end
end)

humanoid.Died:Once(function()
	connection:Disconnect()
	inputConnection:Disconnect()
	for _, track in animator:GetPlayingAnimationTracks() do
		track:Stop(0.1)
	end
end)
