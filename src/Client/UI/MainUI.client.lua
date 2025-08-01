local ClickUI = require(script.Parent.UI.ClickUI)

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MainUI"
screenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

ClickUI.Create(screenGui)
