-- UI/PotionUI.lua
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local usePotionRemote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("UsePotion")

local module = {}

function module.Create(parentGui)
	local labFrame = Instance.new("Frame")
	labFrame.Size = UDim2.new(0.3, 0, 0.35, 0)
	labFrame.Position = UDim2.new(0.65, 0, 0.6, 0)
	labFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
	labFrame.Parent = parentGui

	local titleLabel = Instance.new("TextLabel")
	titleLabel.Size = UDim2.new(1, 0, 0.2, 0)
	titleLabel.BackgroundTransparency = 1
	titleLabel.Text = "🧪 Potions"
	titleLabel.TextColor3 = Color3.new(1, 1, 1)
	titleLabel.TextScaled = true
	titleLabel.Font = Enum.Font.Cartoon
	titleLabel.Parent = labFrame

	local currentPotion = "SpeedPotion"

	local dropdown = Instance.new("TextButton")
	dropdown.Size = UDim2.new(0.8, 0, 0.2, 0)
	dropdown.Position = UDim2.new(0.1, 0, 0.25, 0)
	dropdown.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
	dropdown.TextColor3 = Color3.new(0, 0, 0)
	dropdown.Text = "🔽 Potion : SpeedPotion"
	dropdown.TextScaled = true
	dropdown.Font = Enum.Font.Cartoon
	dropdown.Parent = labFrame

	dropdown.MouseButton1Click:Connect(function()
		if currentPotion == "SpeedPotion" then
			currentPotion = "DoubleClickPotion"
		elseif currentPotion == "DoubleClickPotion" then
			currentPotion = "MegaPotion"
		else
			currentPotion = "SpeedPotion"
		end
		dropdown.Text = "🔽 Potion : " .. currentPotion
	end)

	local usePotionButton = Instance.new("TextButton")
	usePotionButton.Size = UDim2.new(0.8, 0, 0.2, 0)
	usePotionButton.Position = UDim2.new(0.1, 0, 0.5, 0)
	usePotionButton.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
	usePotionButton.TextColor3 = Color3.new(0, 0, 0)
	usePotionButton.Text = "✨ Utiliser Potion"
	usePotionButton.TextScaled = true
	usePotionButton.Font = Enum.Font.Cartoon
	usePotionButton.Parent = labFrame

	local durationLabel = Instance.new("TextLabel")
	durationLabel.Size = UDim2.new(0.8, 0, 0.1, 0)
	durationLabel.Position = UDim2.new(0.1, 0, 0.87, 0)
	durationLabel.BackgroundTransparency = 1
	durationLabel.TextColor3 = Color3.new(1, 1, 1)
	durationLabel.TextScaled = true
	durationLabel.Font = Enum.Font.Cartoon
	durationLabel.Text = ""
	durationLabel.Parent = labFrame

	usePotionButton.MouseButton1Click:Connect(function()
		usePotionRemote:FireServer(currentPotion)

		local durations = {
			SpeedPotion = 15,
			DoubleClickPotion = 20,
			MegaPotion = 30,
		}
		local duration = durations[currentPotion] or 10

		usePotionButton.Text = "🕐 En cours..."
		usePotionButton.BackgroundColor3 = Color3.fromRGB(120,120,120)
		usePotionButton.AutoButtonColor = false
		usePotionButton.Active = false

		for i = duration, 1, -1 do
			durationLabel.Text = "⏳ " .. i .. "s restantes..."
			task.wait(1)
		end

		durationLabel.Text = ""
		usePotionButton.Text = "✨ Utiliser Potion"
		usePotionButton.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
		usePotionButton.AutoButtonColor = true
		usePotionButton.Active = true
	end)
end

return module
