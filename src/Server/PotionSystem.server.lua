local ReplicatedStorage = game:GetService("ReplicatedStorage")
        local Players = game:GetService("Players")
        local PotionData = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("PotionData"))

        local UsePotion = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("UsePotion")

        UsePotion.OnServerEvent:Connect(function(player, potionName)
            local inventory = player:FindFirstChild("PotionsInventory")
            if not inventory then return end

            local potion = inventory:FindFirstChild(potionName)
            if potion and potion.Value > 0 then
                potion.Value -= 1

                local config = PotionData[potionName]
                if config and config.Apply then
                    config.Apply(player)

                    task.delay(config.Duration or 10, function()
                        if config.Remove then
                            config.Remove(player)
                        end
                    end)
                end
            end
        end)