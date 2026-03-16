-- SAFE HALO SPAWNER DEMO
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local head = character:WaitForChild("Head")

-- Create GUI
local screenGui = Instance.new("ScreenGui", player.PlayerGui)

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0,300,0,200)
frame.Position = UDim2.new(0.5,-150,0.5,-100)
frame.BackgroundColor3 = Color3.fromRGB(30,30,35)
frame.BorderSizePixel = 0
frame.Parent = screenGui
local corner = Instance.new("UICorner", frame)
corner.CornerRadius = UDim.new(0,12)

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,40)
title.Position = UDim2.new(0,0,0,0)
title.BackgroundTransparency = 1
title.Text = "Halo Spawner Demo"
title.Font = Enum.Font.GothamBold
title.TextSize = 20
title.TextColor3 = Color3.fromRGB(255,255,255)
title.Parent = frame

-- Spawn Halo Button
local spawnBtn = Instance.new("TextButton")
spawnBtn.Size = UDim2.new(0.8,0,0,40)
spawnBtn.Position = UDim2.new(0.1,0,0,60)
spawnBtn.BackgroundColor3 = Color3.fromRGB(100,150,255)
spawnBtn.TextColor3 = Color3.new(1,1,1)
spawnBtn.Font = Enum.Font.GothamBold
spawnBtn.TextSize = 18
spawnBtn.Text = "Spawn Halo"
spawnBtn.Parent = frame
local cornerBtn = Instance.new("UICorner", spawnBtn)
cornerBtn.CornerRadius = UDim.new(0,8)

-- Halo object (Sphere above head)
local halo
spawnBtn.MouseButton1Click:Connect(function()
	if halo then
		halo:Destroy() -- Remove previous halo
		halo = nil
	else
		halo = Instance.new("Part")
		halo.Shape = Enum.PartType.Ball
		halo.Material = Enum.Material.Neon
		halo.Size = Vector3.new(2,0.2,2)
		halo.Anchored = false
		halo.CanCollide = false
		halo.Color = Color3.fromRGB(255,255,0)
		halo.Parent = character
		-- Weld it to the head
		local weld = Instance.new("WeldConstraint")
		weld.Part0 = head
		weld.Part1 = halo
		weld.Parent = halo
		-- Position halo above head
		halo.Position = head.Position + Vector3.new(0,2,0)
	end
end)

-- Make GUI draggable
local dragging = false
local dragStart, startPos
local UserInputService = game:GetService("UserInputService")

frame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragStart = input.Position
		startPos = frame.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

frame.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement then
		dragInput = input
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if dragging and input == dragInput then
		local delta = input.Position - dragStart
		frame.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end
end)
