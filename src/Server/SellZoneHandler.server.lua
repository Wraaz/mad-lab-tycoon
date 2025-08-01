local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")

local sellPart = Workspace:WaitForChild("SellZone")

local function isPlayer(part)
	local character = part:FindFirstAncestorOfClass("Model")
	if character then
		local player = Players:GetPlayerFromCharacter(character)
		return player
	end
	return nil
end

-- Quand un joueur touche la zone
sellPart.Touched:Connect(function(part)
	local player = isPlayer(part)
	if not player then return end

	local stats = player:FindFirstChild("leaderstats")
	if not stats then return end

	local slime = stats:FindFirstChild("Slime")
	local coins = stats:FindFirstChild("Coins")
	if slime and coins and slime.Value > 0 then
		local gained = slime.Value * 2 -- 💰 chaque slime vaut 2 coins
		coins.Value += gained
		slime.Value = 0

		print(player.Name .. " a vendu son slime pour " .. gained .. " coins !")
	end
end)
