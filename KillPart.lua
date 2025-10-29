-- Kill Part Script
-- Place this script inside a Part in Roblox Studio

local part = script.Parent

local function onTouch(hit)
	-- Check if the thing that touched has a Humanoid (is a player/NPC)
	local humanoid = hit.Parent:FindFirstChild("Humanoid")
	
	if humanoid then
		-- Kill the player by setting their health to 0
		humanoid.Health = 0
	end
end

-- Connect the touch event to our function
part.Touched:Connect(onTouch)
