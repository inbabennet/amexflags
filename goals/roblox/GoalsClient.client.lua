local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local questionEvent = ReplicatedStorage:WaitForChild("GoalsQuestion")
local answerEvent = ReplicatedStorage:WaitForChild("GoalsAnswer")
local roundEvent = ReplicatedStorage:WaitForChild("GoalsRound")
local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")

Players.LocalPlayer.CharacterAdded:Connect(function(character)
  task.wait()
  for _, part in ipairs(character:GetDescendants()) do
    if part:IsA("BasePart") then
      part.Transparency = 1
      part.CastShadow = false
    elseif part:IsA("Decal") then
      part.Transparency = 1
    end
  end
end)

pcall(function()
  local character = Players.LocalPlayer.Character
  if character then
    for _, part in ipairs(character:GetDescendants()) do
      if part:IsA("BasePart") then
        part.Transparency = 1
        part.CastShadow = false
      end
    end
  end
end)

pcall(function()
  local camera = workspace.CurrentCamera
  camera.CameraType = Enum.CameraType.Scriptable
  camera.FieldOfView = 62
  camera.CFrame = CFrame.lookAt(Vector3.new(0, 42, 115), Vector3.new(0, 24, 0))
end)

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

local flag = Instance.new("TextLabel")
flag.Name = "Flag"
flag.Size = UDim2.fromScale(0.22, 0.16)
flag.Position = UDim2.fromScale(0.39, 0.24)
flag.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
flag.Font = Enum.Font.FredokaOne
flag.TextScaled = true
flag.Text = "🌍"
flag.Parent = panel

local flagCorner = Instance.new("UICorner")
flagCorner.CornerRadius = UDim.new(0, 12)
flagCorner.Parent = flag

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
  local countryFlags = {
    gb="🇬🇧", fr="🇫🇷", es="🇪🇸", pt="🇵🇹", it="🇮🇹", de="🇩🇪",
    nl="🇳🇱", be="🇧🇪", ch="🇨🇭", at="🇦🇹", pl="🇵🇱", gr="🇬🇷",
    se="🇸🇪", no="🇳🇴", fi="🇫🇮", dk="🇩🇰", ie="🇮🇪", is="🇮🇸",
    hr="🇭🇷", ua="🇺🇦", ro="🇷🇴", hu="🇭🇺", cz="🇨🇿", us="🇺🇸",
    ca="🇨🇦", mx="🇲🇽", cu="🇨🇺", br="🇧🇷", ar="🇦🇷", cl="🇨🇱",
    pe="🇵🇪", co="🇨🇴", eg="🇪🇬", ng="🇳🇬", ke="🇰🇪", za="🇿🇦",
    ma="🇲🇦", gh="🇬🇭", et="🇪🇹", dz="🇩🇿", mg="🇲🇬", cn="🇨🇳",
    ["in"]="🇮🇳", jp="🇯🇵", kr="🇰🇷", th="🇹🇭", vn="🇻🇳", id="🇮🇩",
    ph="🇵🇭", my="🇲🇾", tr="🇹🇷", sa="🇸🇦", ir="🇮🇷", iq="🇮🇶",
    pk="🇵🇰", mn="🇲🇳", au="🇦🇺", nz="🇳🇿", pg="🇵🇬",
  }
  flag.Text = countryFlags[question.CountryCode] or "🌍"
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
