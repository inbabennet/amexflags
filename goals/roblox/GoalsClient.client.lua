local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local questionEvent = ReplicatedStorage:WaitForChild("GoalsQuestion")
local answerEvent = ReplicatedStorage:WaitForChild("GoalsAnswer")
local roundEvent = ReplicatedStorage:WaitForChild("GoalsRound")
local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")

local gui = Instance.new("ScreenGui")
gui.Name = "Goals"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local panel = Instance.new("Frame")
panel.Size = UDim2.fromScale(0.88, 0.48)
panel.Position = UDim2.fromScale(0.06, 0.08)
panel.BackgroundColor3 = Color3.fromRGB(238, 247, 255)
panel.BorderSizePixel = 0
panel.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 24)
corner.Parent = panel

local prompt = Instance.new("TextLabel")
prompt.Size = UDim2.fromScale(1, 0.24)
prompt.BackgroundTransparency = 1
prompt.Font = Enum.Font.FredokaOne
prompt.TextScaled = true
prompt.TextColor3 = Color3.fromRGB(18, 63, 115)
prompt.Parent = panel

local score = Instance.new("TextLabel")
score.Size = UDim2.new(1, 0, 0.12, 0)
score.Position = UDim2.fromScale(0, 0.24)
score.BackgroundTransparency = 1
score.Font = Enum.Font.FredokaOne
score.TextScaled = true
score.TextColor3 = Color3.fromRGB(35, 74, 110)
score.Text = "Goals: 0"
score.Parent = panel

local answers = Instance.new("Frame")
answers.Position = UDim2.fromScale(0.04, 0.38)
answers.Size = UDim2.fromScale(0.92, 0.58)
answers.BackgroundTransparency = 1
answers.Parent = panel

local layout = Instance.new("UIGridLayout")
layout.CellPadding = UDim2.fromOffset(8, 8)
layout.CellSize = UDim2.new(0.48, -4, 0.23, 0)
layout.Parent = answers

questionEvent.OnClientEvent:Connect(function(question)
  prompt.Text = question.Prompt
  for _, child in ipairs(answers:GetChildren()) do
    if child:IsA("TextButton") then child:Destroy() end
  end
  for index, choice in ipairs(question.Choices) do
    local button = Instance.new("TextButton")
    button.LayoutOrder = index
    button.Text = choice
    button.Font = Enum.Font.FredokaOne
    button.TextScaled = true
    button.TextColor3 = Color3.fromRGB(23, 50, 77)
    button.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    button.Parent = answers
    local buttonCorner = Instance.new("UICorner")
    buttonCorner.CornerRadius = UDim.new(0, 16)
    buttonCorner.Parent = button
    button.Activated:Connect(function()
      answerEvent:FireServer(choice)
    end)
  end
end)

answerEvent.OnClientEvent:Connect(function(correct, goals)
  prompt.Text = correct and "Goal!" or "Good try!"
  score.Text = "Goals: " .. tostring(goals)
end)

roundEvent.OnClientEvent:Connect(function(state)
  if state == "start" then
    prompt.Text = "Flags level"
  elseif state == "finish" then
    prompt.Text = "Full time!"
  end
end)
