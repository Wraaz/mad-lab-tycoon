-- UI/PotionInventory.lua
local Players = game:GetService("Players")

local player = Players.LocalPlayer

local module = {}

function module.Create(parentGui)
	local invButton = Instance.new("TextButton")
	invButton.Size = UDim2.new(0.12, 0, 0.06, 0)
	invButton.Position = UDim2.new(0.71, 0, 0.02, 0)
	invButton.BackgroundColor3 = Color3.fromRGB(0, 255, 120)
	invButton.TextColor3 = Color3.new(0, 0, 0)
	invButton.Text = "📦 Potions"
	invButton.TextScaled = true
	invButton.Font = Enum.Font.Cartoon
	invButton.Parent = parentGui

	local invFrame = Instance.new("Frame")
	invFrame.Size = UDim2.new(0.3, 0, 0.4, 0)
	invFrame.Position = UDim2.new(0.05, 0, 0.3, 0)
	invFrame.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
	invFrame.Visible = false
	invFrame.Parent = parentGui

	invButton.MouseButton1Click:Connect(function()
		invFrame.Visible = not invFrame.Visible
	end)

	local inventory = player:WaitForChild("PotionsInventory")

	local function refreshInventoryUI()
		for _, child in pairs(invFrame:GetChildren()) do
			if child:IsA("TextButton") then
				child:Destroy()
			end
		end

		local y = 0
		for _, potion in pairs(inventory:GetChildren()) do
			local btn = Instance.new("TextButton")
			btn.Size = UDim2.new(0.9, 0, 0.15, 0)
			btn.Position = UDim2.new(0.05, 0, 0.02 + y * 0.17, 0)
			btn.BackgroundColor3 = Color3.fromRGB(150, 100, 255)
			btn.TextColor3 = Color3.new(1, 1, 1)
			btn.Font = Enum.Font.Cartoon
			btn.TextScaled = true
			btn.Text = potion.Name .. " x" .. potion.Value
			btn.Parent = invFrame
			y += 1
		end
	end

	inventory.ChildAdded:Connect(refreshInventoryUI)
	inventory.ChildRemoved:Connect(refreshInventoryUI)
	for _, v in pairs(inventory:GetChildren()) do
		v:GetPropertyChangedSignal("Value"):Connect(refreshInventoryUI)
	end
	refreshInventoryUI()
end

return module
