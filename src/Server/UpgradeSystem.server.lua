local ReplicatedStorage = game:GetService("ReplicatedStorage")
        local Upgrade = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Upgrade")

        Upgrade.OnServerEvent:Connect(function(player)
            local stats = player:FindFirstChild("leaderstats")
            local upgrades = player:FindFirstChild("Upgrades")
            if not stats or not upgrades then return end

            local slime = stats:FindFirstChild("Slime")
            local click = upgrades:FindFirstChild("ClickPower")

            local cost = click.Value * 10
            if slime.Value >= cost then
                slime.Value -= cost
                click.Value += 1
            end
        end)