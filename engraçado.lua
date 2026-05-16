local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local LP = Players.LocalPlayer
local PG = LP:WaitForChild("PlayerGui")

local ScreenGui = Instance.new("ScreenGui")
local Main = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local Credits = Instance.new("TextLabel")
local Holder = Instance.new("Frame")

local PhenButton = Instance.new("TextButton")
local MorphButton = Instance.new("TextButton")
local R6Button = Instance.new("TextButton")

local UICorner1 = Instance.new("UICorner")
local UICorner2 = Instance.new("UICorner")
local UICorner3 = Instance.new("UICorner")
local UICorner4 = Instance.new("UICorner")
local UICorner5 = Instance.new("UICorner")
local UICorner6 = Instance.new("UICorner")

ScreenGui.Parent = PG
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.ResetOnSpawn = false

Main.Parent = ScreenGui
Main.BackgroundColor3 = Color3.fromRGB(46,122,126)
Main.BorderSizePixel = 0
Main.Position = UDim2.new(0.2,0,0.15,0)
Main.Size = UDim2.new(0,646,0,412)

UICorner1.Parent = Main

Title.Parent = Main
Title.BackgroundColor3 = Color3.fromRGB(14,99,109)
Title.BorderSizePixel = 0
Title.Position = UDim2.new(0,16,0,6)
Title.Size = UDim2.new(0,600,0,28)
Title.Font = Enum.Font.SourceSansBold
Title.Text = "MORPH GUI CLIENT(COPY REQUIRES)"
Title.TextColor3 = Color3.fromRGB(255,255,255)
Title.TextSize = 19

UICorner2.Parent = Title

Credits.Parent = Main
Credits.BackgroundColor3 = Color3.fromRGB(14,99,109)
Credits.BorderSizePixel = 0
Credits.Position = UDim2.new(0,20,0,42)
Credits.Size = UDim2.new(0,600,0,28)
Credits.Font = Enum.Font.SourceSansBold
Credits.Text = "BY W00BYDOLAN TEAM ON TIKTOK"
Credits.TextColor3 = Color3.fromRGB(255,255,255)
Credits.TextSize = 19

UICorner3.Parent = Credits

Holder.Parent = Main
Holder.BackgroundColor3 = Color3.fromRGB(14,99,109)
Holder.BorderSizePixel = 0
Holder.Position = UDim2.new(0,12,0,76)
Holder.Size = UDim2.new(0,600,0,246)

UICorner4.Parent = Holder

PhenButton.Parent = Holder
PhenButton.BackgroundColor3 = Color3.fromRGB(22,78,71)
PhenButton.BorderSizePixel = 0
PhenButton.Position = UDim2.new(0,18,0,10)
PhenButton.Size = UDim2.new(0,170,0,38)
PhenButton.Font = Enum.Font.SourceSansBold
PhenButton.Text = "PHEN 228"
PhenButton.TextColor3 = Color3.fromRGB(255,255,255)
PhenButton.TextSize = 18

UICorner5.Parent = PhenButton

MorphButton.Parent = Holder
MorphButton.BackgroundColor3 = Color3.fromRGB(20,69,63)
MorphButton.BorderSizePixel = 0
MorphButton.Position = UDim2.new(0,18,0,66)
MorphButton.Size = UDim2.new(0,168,0,38)
MorphButton.Font = Enum.Font.SourceSansBold
MorphButton.Text = "DEMONGORGON"
MorphButton.TextColor3 = Color3.fromRGB(255,255,255)
MorphButton.TextSize = 18

UICorner6.Parent = MorphButton

R6Button.Parent = Main
R6Button.BackgroundColor3 = Color3.fromRGB(22,78,71)
R6Button.BorderSizePixel = 0
R6Button.Position = UDim2.new(0,54,0,330)
R6Button.Size = UDim2.new(0,170,0,70)
R6Button.Font = Enum.Font.SourceSansBold
R6Button.Text = "R6"
R6Button.TextColor3 = Color3.fromRGB(255,255,255)
R6Button.TextSize = 42

local UICorner7 = Instance.new("UICorner")
UICorner7.Parent = R6Button

local dragging = false
local dragStart
local startPos

Main.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = Main.Position

		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

UIS.InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - dragStart

		Main.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end
end)

PhenButton.MouseButton1Click:Connect(function()
	setclipboard('require(122588279096344).MorphMonster("'..LP.Name..'", "phen")')
end)

MorphButton.MouseButton1Click:Connect(function()
	setclipboard('require(90079465185110).load("'..LP.Name..'")')
end)

R6Button.MouseButton1Click:Connect(function()
	setclipboard('require(3436957371):r6("'..LP.Name..'")')
end)