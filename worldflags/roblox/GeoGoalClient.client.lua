local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local questionEvent = ReplicatedStorage:WaitForChild("GeoGoalQuestion")
local answerEvent = ReplicatedStorage:WaitForChild("GeoGoalAnswer")

local gui = Instance.new("ScreenGui")
gui.Name = "GeoGoalAcademy"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local panel = Instance.new("Frame")
panel.Size = UDim2.fromScale(0.88, 0.42)
panel.Position = UDim2.fromScale(0.06, 0.08)
panel.BackgroundColor3 = Color3.fromRGB(238, 247, 255)
panel.BorderSizePixel = 0
panel.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 24)
corner.Parent = panel

local prompt = Instance.new("TextLabel")
prompt.Size = UDim2.fromScale(1, 0.28)
prompt.BackgroundTransparency = 1
prompt.Font = Enum.Font.FredokaOne
prompt.TextColor3 = Color3.fromRGB(18, 63, 115)
prompt.TextScaled = true
prompt.Parent = panel

local answerLayout = Instance.new("UIGridLayout")
answerLayout.CellPadding = UDim2.fromOffset(8, 8)
answerLayout.CellSize = UDim2.new(0.48, -4, 0.23, 0)
answerLayout.StartCorner = Enum.StartCorner.TopLeft
answerLayout.SortOrder = Enum.SortOrder.LayoutOrder

local answerArea = Instance.new("Frame")
answerArea.Name = "Answers"
answerArea.Position = UDim2.fromScale(0.04, 0.38)
answerArea.Size = UDim2.fromScale(0.92, 0.58)
answerArea.BackgroundTransparency = 1
answerArea.Parent = panel
answerLayout.Parent = answerArea

questionEvent.OnClientEvent:Connect(function(question)
  prompt.Text = question.Prompt
  for _, child in ipairs(answerArea:GetChildren()) do
    if child:IsA("TextButton") then child:Destroy() end
  end
  for index, choice in ipairs(question.Choices) do
    local button = Instance.new("TextButton")
    button.LayoutOrder = index
    button.Text = tostring(choice)
    button.Font = Enum.Font.FredokaOne
    button.TextScaled = true
    button.TextColor3 = Color3.fromRGB(23, 50, 77)
    button.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    button.Parent = answerArea
    local buttonCorner = Instance.new("UICorner")
    buttonCorner.CornerRadius = UDim.new(0, 16)
    buttonCorner.Parent = button
    button.Activated:Connect(function()
      answerEvent:FireServer(choice)
    end)
  end
end)

answerEvent.OnClientEvent:Connect(function(correct)
  prompt.Text = correct and "Correct!" or "Try the next question!"
end)
