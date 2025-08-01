
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MainUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

local ClickUI = require(script.Parent.UI.ClickUI)
local StatsUI = require(script.Parent.UI.StatsUI)
local UpgradeUI = require(script.Parent.UI.UpgradeUI)
local RebirthUI = require(script.Parent.UI.RebirthUI)
local PotionUI = require(script.Parent.UI.PotionUI)
local PotionInventory = require(script.Parent.UI.PotionInventory)

ClickUI.Create(screenGui)
StatsUI.Create(screenGui)
UpgradeUI.Create(screenGui)
RebirthUI.Create(screenGui)
PotionUI.Create(screenGui)
PotionInventory.Create(screenGui)
