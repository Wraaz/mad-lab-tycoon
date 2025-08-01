
local Players = game:GetService("Players")

local module = {}

function module.Create(parentGui)
    local player = Players.LocalPlayer
    local statsFrame = Instance.new("Frame")
    statsFrame.Size = UDim2.new(0.3, 0, 0.08, 0)
    statsFrame.Position = UDim2.new(0.35, 0, 0.02, 0)
    statsFrame.BackgroundTransparency = 1
    statsFrame.Parent = parentGui

    local slimeLabel = Instance.new("TextLabel")
    slimeLabel.Size = UDim2.new(1, 0, 1, 0)
    slimeLabel.BackgroundTransparency = 1
    slimeLabel.TextColor3 = Color3.new(1, 1, 1)
    slimeLabel.TextScaled = true
    slimeLabel.Font = Enum.Font.Cartoon
    slimeLabel.Text = "🐸 Slime : 0"
    slimeLabel.Parent = statsFrame

    local function updateStats()
        local stats = player:FindFirstChild("leaderstats")
        if stats and stats:FindFirstChild("Slime") then
            slimeLabel.Text = "🐸 Slime : " .. stats.Slime.Value
        end
    end

    player:WaitForChild("leaderstats"):WaitForChild("Slime"):GetPropertyChangedSignal("Value"):Connect(updateStats)
    updateStats()
end

return module
