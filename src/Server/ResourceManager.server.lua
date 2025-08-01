local Players = game:GetService("Players")

        Players.PlayerAdded:Connect(function(player)
            local stats = Instance.new("Folder")
            stats.Name = "leaderstats"
            stats.Parent = player

            local slime = Instance.new("IntValue")
            slime.Name = "Slime"
            slime.Value = 0
            slime.Parent = stats

            local upgrades = Instance.new("Folder")
            upgrades.Name = "Upgrades"
            upgrades.Parent = player

            local click = Instance.new("IntValue")
            click.Name = "ClickPower"
            click.Value = 1
            click.Parent = upgrades

            local potions = Instance.new("Folder")
            potions.Name = "PotionsInventory"
            potions.Parent = player

            for _, potionName in pairs({ "SpeedPotion", "DoubleClickPotion", "MegaPotion" }) do
                local potion = Instance.new("IntValue")
                potion.Name = potionName
                potion.Value = 3
                potion.Parent = potions
            end
        end)