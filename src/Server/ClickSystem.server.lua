local ReplicatedStorage = game:GetService("ReplicatedStorage")

local AddResource = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("AddResource")

AddResource.OnServerEvent:Connect(function(player, resourceName, amount)
	local stats = player:FindFirstChild("leaderstats")
	local upgrades = player:FindFirstChild("Upgrades")
	local inventory = player:FindFirstChild("Inventory")

	if stats and upgrades then
		local clickPower = upgrades:FindFirstChild("ClickPower")
		local power = clickPower and clickPower.Value or 1
		local total = amount * power

		if stats:FindFirstChild(resourceName) then
			stats[resourceName].Value += total
		end

		-- Ajoute aussi à l’inventaire si utile
		if inventory and inventory:FindFirstChild(resourceName) then
			inventory[resourceName].Value += total
		end
	end
end)
