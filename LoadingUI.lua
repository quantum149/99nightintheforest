local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

pcall(function()
    local old = playerGui:FindFirstChild("LoadingUI")
    if old then old:Destroy() end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "LoadingUI"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Global
gui.DisplayOrder = 999999
gui.Parent = playerGui

local bg = Instance.new("Frame")
bg.Size = UDim2.new(1,0,1,0)
bg.BackgroundColor3 = Color3.new(0,0,0)
bg.ZIndex = 10
bg.Parent = gui

local logo = Instance.new("ImageLabel")
logo.Size = UDim2.new(0,150,0,150)
logo.Position = UDim2.new(0.5,-75,0.45,-75)
logo.BackgroundTransparency = 1
logo.Image = "rbxassetid://105536828427972"
logo.ZIndex = 11
logo.Parent = bg

local text = Instance.new("TextLabel")
text.Size = UDim2.new(1,0,0,50)
text.Position = UDim2.new(0,0,0.6,0)
text.BackgroundTransparency = 1
text.Text = "Loading..."
text.TextColor3 = Color3.new(1,1,1)
text.TextSize = 22
text.Font = Enum.Font.GothamMedium
text.ZIndex = 11
text.Parent = bg

TweenService:Create(
    logo,
    TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    {Rotation = 360}
):Play()

task.delay(2, function()
    TweenService:Create(bg, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
    TweenService:Create(logo, TweenInfo.new(0.3), {ImageTransparency = 1}):Play()
    TweenService:Create(text, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
    task.wait(0.35)
    gui:Destroy()
end)
