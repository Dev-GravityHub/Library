local Lighting = game:GetService("Lighting")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local function formatNumber(n: number): string
local s = tostring(math.floor(n))
local result = ""
local count = 0
for i = #s, 1, -1 do
result = s:sub(i, i) .. result
count = count + 1
if count % 3 == 0 and i > 1 then
result = "," .. result
end
end
return result
end
local function getBounty(): number
local ls = LocalPlayer:FindFirstChild("leaderstats")
if ls then
for _, name in ipairs({ "Bounty/Honor", "Bounty", "Bounty / Honor", "Honor" }) do
local b = ls:FindFirstChild(name)
if b then
local v = tonumber(b.Value)
if v then return v end
end
end
end
return 0
end
local blur = Lighting:FindFirstChild("GravityHubBlur")
if not blur then
blur = Instance.new("BlurEffect")
blur.Name = "GravityHubBlur"
blur.Size = 24
blur.Parent = Lighting
end
blur.Enabled = true
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "GravityHubUI"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.DisplayOrder = 999
screenGui.Parent = CoreGui or PlayerGui
screenGui.Enabled = true
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 460, 0, 130)
mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
mainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
mainFrame.BackgroundTransparency = 0.35
mainFrame.BorderSizePixel = 0
mainFrame.Active = false
mainFrame.Parent = screenGui
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 18)
corner.Parent = mainFrame
local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(255, 255, 255)
stroke.Transparency = 0.75
stroke.Thickness = 1
stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
stroke.Parent = mainFrame
local grad = Instance.new("UIGradient")
grad.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromRGB(45, 45, 65)),
ColorSequenceKeypoint.new(0.5, Color3.fromRGB(25, 25, 38)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(45, 45, 65)),
})
grad.Rotation = 90
grad.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0.55),
NumberSequenceKeypoint.new(0.5, 0.75),
NumberSequenceKeypoint.new(1, 0.55),
})
grad.Parent = mainFrame
local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(1, -40, 0, 52)
title.Position = UDim2.new(0, 20, 0, 16)
title.BackgroundTransparency = 1
title.Text = "Gravity Hub | Auto Bounty"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 30
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Center
title.TextYAlignment = Enum.TextYAlignment.Center
title.Parent = mainFrame
local titleGrad = Instance.new("UIGradient")
titleGrad.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
ColorSequenceKeypoint.new(0.5, Color3.fromRGB(180, 220, 255)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
})
titleGrad.Rotation = 0
titleGrad.Parent = title
local titleStroke = Instance.new("UIStroke")
titleStroke.Color = Color3.fromRGB(0, 0, 0)
titleStroke.Transparency = 0.85
titleStroke.Thickness = 1
titleStroke.Parent = title
local subtitle = Instance.new("TextLabel")
subtitle.Name = "Subtitle"
subtitle.Size = UDim2.new(1, -40, 0, 34)
subtitle.Position = UDim2.new(0, 20, 0, 74)
subtitle.BackgroundTransparency = 1
subtitle.Text = "Bounty : " .. formatNumber(getBounty())
subtitle.TextColor3 = Color3.fromRGB(255, 215, 90)
subtitle.TextSize = 22
subtitle.Font = Enum.Font.GothamMedium
subtitle.TextXAlignment = Enum.TextXAlignment.Center
subtitle.TextYAlignment = Enum.TextYAlignment.Center
subtitle.Parent = mainFrame
local subtitleStroke = Instance.new("UIStroke")
subtitleStroke.Color = Color3.fromRGB(0, 0, 0)
subtitleStroke.Transparency = 0.85
subtitleStroke.Thickness = 1
subtitleStroke.Parent = subtitle
task.spawn(function()
while screenGui.Parent do
local t = tick()
stroke.Transparency = 0.75 + math.sin(t * 1.5) * 0.1
task.wait(0.05)
end
end)
task.spawn(function()
while screenGui.Parent do
subtitle.Text = "Bounty : " .. formatNumber(getBounty())
task.wait(0.5)
end
end)
local toggleGui = Instance.new("ScreenGui")
toggleGui.Name = "GravityHubToggle"
toggleGui.ResetOnSpawn = false
toggleGui.IgnoreGuiInset = true
toggleGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
toggleGui.DisplayOrder = 1000
toggleGui.Parent = CoreGui or PlayerGui
local mainBtn = Instance.new("TextButton")
mainBtn.Name = "ToggleButton"
mainBtn.Parent = toggleGui
mainBtn.BackgroundTransparency = 1
mainBtn.Position = UDim2.new(0.02, 0, 0.1, 0)
mainBtn.Size = UDim2.fromOffset(64, 64)
mainBtn.Text = ""
mainBtn.AutoButtonColor = false
mainBtn.ZIndex = 100
local frontImage = Instance.new("ImageLabel")
frontImage.Parent = mainBtn
frontImage.Size = UDim2.fromOffset(60, 60)
frontImage.Position = UDim2.new(0.5, 0, 0.5, 0)
frontImage.AnchorPoint = Vector2.new(0.5, 0.5)
frontImage.BackgroundTransparency = 1
frontImage.Image = "rbxassetid://128972793928157"
frontImage.ZIndex = 101
local function setBtnScale(s)
frontImage.Size = UDim2.fromOffset(60 * s, 60 * s)
end
mainBtn.MouseEnter:Connect(function() setBtnScale(1.08) end)
mainBtn.MouseLeave:Connect(function() setBtnScale(1) end)
mainBtn.MouseButton1Down:Connect(function() setBtnScale(0.92) end)
mainBtn.MouseButton1Up:Connect(function() setBtnScale(1.08) end)
mainBtn.MouseButton1Click:Connect(function()
screenGui.Enabled = not screenGui.Enabled
blur.Enabled = screenGui.Enabled
end)
UserInputService.InputBegan:Connect(function(input, gp)
if gp then return end
if input.KeyCode == Enum.KeyCode.Insert or input.KeyCode == Enum.KeyCode.RightControl then
screenGui.Enabled = not screenGui.Enabled
blur.Enabled = screenGui.Enabled
end
end)
if getgenv then
getgenv().GravityHubUI = {
screenGui = screenGui,
toggleGui = toggleGui,
mainFrame = mainFrame,
title = title,
subtitle = subtitle,
blur = blur,
toggle = function()
screenGui.Enabled = not screenGui.Enabled
blur.Enabled = screenGui.Enabled
end,
setBounty = function(n)
subtitle.Text = "Bounty : " .. formatNumber(n)
end,
destroy = function()
if blur then blur:Destroy() end
screenGui:Destroy()
toggleGui:Destroy()
end
}
end
