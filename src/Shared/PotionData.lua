local module = {}

        module.SpeedPotion = {
            Duration = 15,
            Apply = function(player)
                -- Exemple : augmenter WalkSpeed
                local char = player.Character
                if char and char:FindFirstChild("Humanoid") then
                    char.Humanoid.WalkSpeed *= 1.5
                end
            end,
            Remove = function(player)
                local char = player.Character
                if char and char:FindFirstChild("Humanoid") then
                    char.Humanoid.WalkSpeed /= 1.5
                end
            end
        }

        module.DoubleClickPotion = {
            Duration = 20,
            Apply = function(player)
                local upgrades = player:FindFirstChild("Upgrades")
                if upgrades and upgrades:FindFirstChild("ClickPower") then
                    upgrades.ClickPower.Value *= 2
                end
            end,
            Remove = function(player)
                local upgrades = player:FindFirstChild("Upgrades")
                if upgrades and upgrades:FindFirstChild("ClickPower") then
                    upgrades.ClickPower.Value /= 2
                end
            end
        }

        module.MegaPotion = {
            Duration = 30,
            Apply = function(player)
                local slime = player:FindFirstChild("leaderstats"):FindFirstChild("Slime")
                if slime then slime.Value += 100 end
            end
        }

        return module