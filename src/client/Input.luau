-- Client-side input: click dummies and interact with UI

local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local mouse = player:GetMouse()

local RemoteEvents = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents")
local DummyDamageRequest = RemoteEvents:WaitForChild("DummyDamageRequest")
local PetSpawnRequest = RemoteEvents:WaitForChild("PetSpawnRequest")

local Input = {}

-- Player damage per click
local PLAYER_DAMAGE_PER_CLICK = 10

-- Track mouse clicks on dummies
function Input.init()
	print("[Input] Initializing input system...")

	mouse.Button1Down:Connect(function()
		local target = mouse.Target
		if not target then return end

		-- Check if target is a training dummy
		local dummy = target.Parent
		if dummy and dummy:GetAttribute("IsDummy") then
			Input.onDummyClicked(dummy)
		end
	end)

	-- Listen for key presses (example: hatch egg with E)
	UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if gameProcessed then return end

		if input.KeyCode == Enum.KeyCode.E then
			print("[Input] E pressed - interact with nearest egg")
			-- Will connect to UI system later
		end
	end)

	print("[Input] Input system ready!")
end

-- Handle dummy clicked
function Input.onDummyClicked(dummy: Model)
	print("[Input] Clicked on dummy: " .. dummy.Name)

	-- Flash feedback
	local body = dummy:FindFirstChild("Body")
	if body then
		local originalColor = body.Color
		body.Color = Color3.fromRGB(255, 255, 0)
		task.wait(0.1)
		body.Color = originalColor
	end

	-- Send damage to server
	DummyDamageRequest:FireServer(dummy, PLAYER_DAMAGE_PER_CLICK)
end

-- Request pet spawn (called from UI after egg hatches)
function Input.spawnPet(villainId: number)
	PetSpawnRequest:FireServer(villainId)
end

-- Initialize on load
if RunService:IsClient() then
	Input.init()
end

return Input
