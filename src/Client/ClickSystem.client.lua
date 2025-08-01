local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local mainUI = playerGui:WaitForChild("MainUI")
local mainFrame = mainUI:WaitForChild("MainFrame")
local clickButton = mainFrame:WaitForChild("ClickButton")

local AddResource = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("AddResource")

clickButton.MouseButton1Click:Connect(function()
	AddResource:FireServer("Slime", 1)
end)

