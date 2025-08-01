local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer

local AddResource = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("AddResource")
local UpgradeRemote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("UpgradeClick")

local function waitForSlimeStat()
	local stats = player:WaitForChild("leaderstats")
	return stats:WaitForChild("Slime"), stats:WaitForChild("Coins"), stats:WaitForChild("ClickPower")
end

local function createUI(slime, coins, power)
	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "HUD"
	screenGui.ResetOnSpawn = false
	screenGui.Parent = player:WaitForChild("PlayerGui")

	local slimeLabel = Instance.new("TextLabel")
	slimeLabel.Size = UDim2.new(0.15, 0, 0.05, 0)
	slimeLabel.Position = UDim2.new(0.02, 0, 0.02, 0)
	slimeLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
	slimeLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
	slimeLabel.TextScaled = true
	slimeLabel.Text = "Slime: " .. slime.Value
	slimeLabel.Parent = screenGui

	slime:GetPropertyChangedSignal("Value"):Connect(function()
		slimeLabel.Text = "Slime: " .. slime.Value
	end)

	local coinLabel = Instance.new("TextLabel")
	coinLabel.Size = UDim2.new(0.15, 0, 0.05, 0)
	coinLabel.Position = UDim2.new(0.02, 0, 0.09, 0)
	coinLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
	coinLabel.TextColor3 = Color3.fromRGB(255, 223, 0)
	coinLabel.TextScaled = true
	coinLabel.Text = "Coins: " .. coins.Value
	coinLabel.Parent = screenGui

	coins:GetPropertyChangedSignal("Value"):Connect(function()
		coinLabel.Text = "Coins: " .. coins.Value
	end)

	local button = Instance.new("TextButton")
	button.Size = UDim2.new(0.15, 0, 0.15, 0)
	button.Position = UDim2.new(0.82, 0, 0.8, 0)
	button.BackgroundColor3 = Color3.fromRGB(0, 255, 140)
	button.TextColor3 = Color3.fromRGB(30, 30, 30)
	button.TextScaled = true
	button.Text = "🧪 Clique"
	button.Parent = screenGui

	button.MouseButton1Click:Connect(function()
		AddResource:FireServer()
	end)

	local upgradeButton = Instance.new("TextButton")
	upgradeButton.Size = UDim2.new(0.15, 0, 0.08, 0)
	upgradeButton.Position = UDim2.new(0.82, 0, 0.6, 0)
	upgradeButton.BackgroundColor3 = Color3.fromRGB(255, 195, 0)
	upgradeButton.TextColor3 = Color3.fromRGB(20, 20, 20)
	upgradeButton.TextScaled = true
	upgradeButton.Text = "⬆️ Upgrade"
	upgradeButton.Parent = screenGui

	upgradeButton.MouseButton1Click:Connect(function()
		UpgradeRemote:FireServer()
	end)

    local powerLabel = Instance.new("TextLabel")
    powerLabel.Name = "PowerLabel"
    powerLabel.Size = UDim2.new(0.15, 0, 0.05, 0)
    powerLabel.Position = UDim2.new(0.02, 0, 0.16, 0)
    powerLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    powerLabel.TextColor3 = Color3.fromRGB(255, 105, 180)
    powerLabel.TextScaled = true
    powerLabel.Font = Enum.Font.Cartoon
    powerLabel.Text = "Power: x" .. power.Value
    powerLabel.Parent = screenGui

    power:GetPropertyChangedSignal("Value"):Connect(function()
	    powerLabel.Text = "Power: x" .. power.Value
    end)

    local labButton = Instance.new("TextButton")
    labButton.Name = "LabButton"
    labButton.Size = UDim2.new(0.12, 0, 0.06, 0)
    labButton.Position = UDim2.new(0.85, 0, 0.02, 0)
    labButton.BackgroundColor3 = Color3.fromRGB(180, 0, 255)
    labButton.TextColor3 = Color3.new(1, 1, 1)
    labButton.TextScaled = true
    labButton.Font = Enum.Font.Cartoon
    labButton.Text = "🔬 LAB"
    labButton.Parent = screenGui

    local labFrame = Instance.new("Frame")
    labFrame.Size = UDim2.new(0.4, 0, 0.4, 0)
    labFrame.Position = UDim2.new(0.3, 0, 0.3, 0)
    labFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    labFrame.Visible = false
    labFrame.Parent = screenGui

    local craftButton = Instance.new("TextButton")
    craftButton.Size = UDim2.new(0.8, 0, 0.3, 0)
    craftButton.Position = UDim2.new(0.1, 0, 0.35, 0)
    craftButton.BackgroundColor3 = Color3.fromRGB(255, 105, 180)
    craftButton.TextColor3 = Color3.new(0, 0, 0)
    craftButton.Text = "💊 Fabriquer Potion (20 slime)"
    craftButton.TextScaled = true
    craftButton.Font = Enum.Font.Cartoon
    craftButton.Parent = labFrame

    labButton.MouseButton1Click:Connect(function()
	    labFrame.Visible = not labFrame.Visible
    end)

    local craftRemote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CraftPotion")

        craftButton.MouseButton1Click:Connect(function()
	    craftRemote:FireServer()
    end)

    local usePotionButton = Instance.new("TextButton")
    usePotionButton.Size = UDim2.new(0.8, 0, 0.2, 0)
    usePotionButton.Position = UDim2.new(0.1, 0, 0.7, 0)
    usePotionButton.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
    usePotionButton.TextColor3 = Color3.new(1,1,1)
    usePotionButton.Text = "✨ Utiliser Potion"
    usePotionButton.TextScaled = true
    usePotionButton.Font = Enum.Font.Cartoon
    usePotionButton.Parent = labFrame

    local usePotionRemote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("UsePotion")

    usePotionButton.MouseButton1Click:Connect(function()
	    usePotionRemote:FireServer()
    end)

    local autoButton = Instance.new("TextButton")
    autoButton.Name = "AutoClickerButton"
    autoButton.Size = UDim2.new(0.15, 0, 0.08, 0)
    autoButton.Position = UDim2.new(0.82, 0, 0.5, 0)
    autoButton.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
    autoButton.TextColor3 = Color3.new(1, 1, 1)
    autoButton.Text = "🤖 Acheter Auto-Clicker"
    autoButton.TextScaled = true
    autoButton.Font = Enum.Font.Cartoon
    autoButton.Parent = screenGui

    local autoRemote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("BuyAutoClicker")

    autoButton.MouseButton1Click:Connect(function()
	    autoRemote:FireServer()
    end)

end


local slime, coins, power = waitForSlimeStat()
createUI(slime, coins, power)
