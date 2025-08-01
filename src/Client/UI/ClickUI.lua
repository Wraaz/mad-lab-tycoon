local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local remotes = ReplicatedStorage:WaitForChild("Remotes")

local module = {}

function module.Create(parentGui)
    local clickButton = Instance.new("TextButton")
    clickButton.Size = UDim2.new(0.2, 0, 0.2, 0)
    clickButton.Position = UDim2.new(0.4, 0, 0.4, 0)
    clickButton.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
    clickButton.TextColor3 = Color3.new(1, 1, 1)
    clickButton.Text = "🐔 CLIQUE !"
    clickButton.TextScaled = true
    clickButton.Font = Enum.Font.Cartoon
    clickButton.Parent = parentGui

    clickButton.MouseButton1Click:Connect(function()
        remotes:WaitForChild("AddResource"):FireServer("Slime", 1)
    end)
end

return module
