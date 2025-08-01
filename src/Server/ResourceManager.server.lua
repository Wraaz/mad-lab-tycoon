local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local Remotes = ReplicatedStorage:WaitForChild("Remotes")
local AddResourceEvent = Remotes:WaitForChild("AddResource") -- 👈 pas de require !

local ResourceConfig = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("ResourceConfig"))

-- Lorsqu'un joueur rejoint le jeu
Players.PlayerAdded:Connect(function(player)
	local stats = Instance.new("Folder")
	stats.Name = "leaderstats"
	stats.Parent = player

	local slime = Instance.new("IntValue")
	slime.Name = "Slime"
	slime.Value = 0
	slime.Parent = stats

	local coins = Instance.new("IntValue")
	coins.Name = "Coins"
	coins.Value = 0
	coins.Parent = stats

	local clickPower = Instance.new("IntValue")
	clickPower.Name = "ClickPower"
	clickPower.Value = 1
	clickPower.Parent = stats

	local potions = Instance.new("IntValue")
	potions.Name = "Potions"
	potions.Value = 0
	potions.Parent = stats

	local auto = Instance.new("IntValue")
	auto.Name = "AutoClickerLevel"
	auto.Value = 0
	auto.Parent = stats

	task.spawn(function()
	while player.Parent do
		local stats = player:FindFirstChild("leaderstats")
			if stats then
				local slime = stats:FindFirstChild("Slime")
				local auto = stats:FindFirstChild("AutoClickerLevel")
				if slime and auto then
				slime.Value += auto.Value
				end
			end
			task.wait(2) -- toutes les 2 secondes
		end
	end)


end)

-- Lorsqu'un joueur clique
AddResourceEvent.OnServerEvent:Connect(function(player)
	local stats = player:FindFirstChild("leaderstats")
	if not stats then return end

	local resource = stats:FindFirstChild("Slime")
	local power = stats:FindFirstChild("ClickPower")

	if resource and power then
		resource.Value += power.Value
	end
end)

local upgradeRemote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("UpgradeClick")

upgradeRemote.OnServerEvent:Connect(function(player)
	local stats = player:FindFirstChild("leaderstats")
	if not stats then return end

	local coins = stats:FindFirstChild("Coins")
	local power = stats:FindFirstChild("ClickPower")

	local cost = power.Value * 50 -- prix = niveau * 50

	if coins.Value >= cost then
		coins.Value -= cost
		power.Value += 1
		print(player.Name .. " a amélioré son ClickPower à " .. power.Value)
	else
		warn("Pas assez de coins pour améliorer")
	end
end)

local craftRemote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CraftPotion")

craftRemote.OnServerEvent:Connect(function(player)
	local stats = player:FindFirstChild("leaderstats")
	if not stats then return end

	local slime = stats:FindFirstChild("Slime")
	local potions = stats:FindFirstChild("Potions")
	if slime and potions and slime.Value >= 20 then
		slime.Value -= 20
		potions.Value += 1
		print(player.Name .. " a fabriqué une potion.")
	else
		warn("Pas assez de slime pour une potion.")
	end
end)

local usePotionRemote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("UsePotion")

usePotionRemote.OnServerEvent:Connect(function(player)
	local stats = player:FindFirstChild("leaderstats")
	if not stats then return end

	local potions = stats:FindFirstChild("Potions")
	local power = stats:FindFirstChild("ClickPower")
	if potions and potions.Value >= 1 then
		potions.Value -= 1
		power.Value *= 2 -- double le power temporairement

		print(player.Name .. " a utilisé une potion !")

		-- Revenir à la normale après 15 secondes
		task.delay(15, function()
			if power then
				power.Value = math.floor(power.Value / 2)
				print("Effet de potion terminé pour " .. player.Name)
			end
		end)
	end
end)

local autoRemote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("BuyAutoClicker")

autoRemote.OnServerEvent:Connect(function(player)
	local stats = player:FindFirstChild("leaderstats")
	if not stats then return end

	local coins = stats:FindFirstChild("Coins")
	local auto = stats:FindFirstChild("AutoClickerLevel")
	if not coins or not auto then return end

	local cost = 100 + auto.Value * 50
	if coins.Value >= cost then
		coins.Value -= cost
		auto.Value += 1
		print(player.Name .. " a acheté un auto-clicker niveau " .. auto.Value)
	else
		warn("Pas assez de coins")
	end
end)




