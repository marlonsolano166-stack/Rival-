
-- SAB RIVAL HUB
-- GUI Starter for Roblox

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SABRivalHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 300, 0, 350)
Main.Position = UDim2.new(0.5, -150, 0.5, -175)
Main.BackgroundColor3 = Color3.fromRGB(15,15,15)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0,12)
Corner.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,0,0,45)
Title.BackgroundColor3 = Color3.fromRGB(180,0,0)
Title.Text = "SAB RIVAL HUB"
Title.TextColor3 = Color3.new(1,1,1)
Title.TextSize = 22
Title.Font = Enum.Font.GothamBold
Title.Parent = Main

local function makeButton(name, y, callback)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(0.85,0,0,38)
    Button.Position = UDim2.new(0.075,0,0,y)
    Button.BackgroundColor3 = Color3.fromRGB(45,45,45)
    Button.TextColor3 = Color3.new(1,1,1)
    Button.Text = name
    Button.TextSize = 15
    Button.Font = Enum.Font.GothamBold
    Button.Parent = Main

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0,8)
    corner.Parent = Button

    Button.MouseButton1Click:Connect(callback)
    return Button
end

makeButton("Fly (GUI)",60,function()
    print("Fly interface selected")
end)

makeButton("Auto Bat (Placeholder)",105,function()
    print("Auto Bat selected")
end)

makeButton("Auto Aim (Placeholder)",150,function()
    print("Auto Aim selected")
end)

makeButton("WalkSpeed +",195,function()
    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid.WalkSpeed = math.min(humanoid.WalkSpeed + 5, 50)
    end
end)

makeButton("JumpPower +",240,function()
    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid.UseJumpPower = true
        humanoid.JumpPower = math.min(humanoid.JumpPower + 5, 100)
    end
end)

makeButton("Close GUI",285,function()
    ScreenGui:Destroy()
end)

print("SAB RIVAL HUB loaded!")
