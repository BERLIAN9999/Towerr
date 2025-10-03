-- LocalScript: Teleport Checkpoint KING BERLIAN 👑
local player = game.Players.LocalPlayer

-- GUI Setup
local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local Toggle = Instance.new("TextButton")

ScreenGui.Parent = player:WaitForChild("PlayerGui")
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

Frame.Parent = ScreenGui
Frame.BackgroundColor3 = Color3.fromRGB(0,0,0)
Frame.Position = UDim2.new(0.3,0,0.3,0)
Frame.Size = UDim2.new(0,250,0,100)
Frame.Active = true
Frame.Draggable = true

Title.Parent = Frame
Title.BackgroundTransparency = 1
Title.Size = UDim2.new(1,0,0.5,0)
Title.Font = Enum.Font.SourceSansBold
Title.Text = "👑 KING BERLIAN 👑"
Title.TextColor3 = Color3.fromRGB(0,0,255)
Title.TextStrokeTransparency = 0
Title.TextScaled = true

Toggle.Parent = Frame
Toggle.Position = UDim2.new(0.2,0,0.6,0)
Toggle.Size = UDim2.new(0.6,0,0.3,0)
Toggle.BackgroundColor3 = Color3.fromRGB(50,50,50)
Toggle.TextColor3 = Color3.fromRGB(0,255,255)
Toggle.Font = Enum.Font.SourceSansBold
Toggle.TextScaled = true
Toggle.Text = "OFF"

-- Daftar checkpoint dari bawah ke atas
local checkpoints = {
	Vector3.new(27,9,37),
	Vector3.new(-298,140,142),
	Vector3.new(-10,198,-28),
	Vector3.new(-297,306,256),
	Vector3.new(41,330,256),
	Vector3.new(-150,329,184),
	Vector3.new(9,398,-26),
	Vector3.new(-281,470,182),
	Vector3.new(21,571,-20),
	Vector3.new(-287,571,34),
	Vector3.new(-540,717,34),
	Vector3.new(-212,755,-75),
	Vector3.new(-197,924,201),
	Vector3.new(-1,998,204),
	Vector3.new(4,1145,78)
}

local enabled = false

-- Tombol ON/OFF
Toggle.MouseButton1Click:Connect(function()
	enabled = not enabled
	Toggle.Text = enabled and "ON" or "OFF"
	if enabled then
		spawn(function()
			for _, pos in ipairs(checkpoints) do
				if not enabled then break end
				local character = player.Character or player.CharacterAdded:Wait()
				local hrp = character:WaitForChild("HumanoidRootPart")
				hrp.CFrame = CFrame.new(pos + Vector3.new(0,5,0)) -- offset 5 stud supaya tidak nempel tanah
				wait(3) -- delay 3 detik antar checkpoint
			end
		end)
	end
end)
