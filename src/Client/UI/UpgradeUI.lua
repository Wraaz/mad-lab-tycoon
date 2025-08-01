
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local module = {}

function module.Create(parentGui)
    local upgradeButton = Instance.new("TextButton")
    upgradeButton.Size = UDim2.new(0.15, 0, 0.08, 0)
    upgradeButton.Position = UDim2.new(0.82, 0, 0.02, 0)
    upgradeButton.BackgroundColor3 = Color3.fromRGB(0, 255, 200)
    upgradeButton.TextColor3 = Color3.new(0, 0, 0)
    upgradeButton.Text = "⬆️ Upgrade"
    upgradeButton.TextScaled = true
    upgradeButton.Font = Enum.Font.Cartoon
    upgradeButton.Parent = parentGui

    upgradeButton.MouseButton1Click:Connect(function()
        ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Upgrade"):FireServer()
    end)
end

return module
