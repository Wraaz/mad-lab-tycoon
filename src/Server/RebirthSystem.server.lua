local ReplicatedStorage = game:GetService("ReplicatedStorage")
        local Rebirth = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Rebirth")

        Rebirth.OnServerEvent:Connect(function(player)
            local stats = player:FindFirstChild("leaderstats")
            if not stats then return end

            local slime = stats:FindFirstChild("Slime")
            if slime.Value >= 1000 then
                slime.Value = 0
                -- Ajout de bonus ou stats de rebirth plus tard
            end
        end)