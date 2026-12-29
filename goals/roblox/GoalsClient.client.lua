local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ContextActionService = game:GetService("ContextActionService")
local UserInputService = game:GetService("UserInputService")

local questionEvent = ReplicatedStorage:WaitForChild("GoalsQuestion")
local answerEvent = ReplicatedStorage:WaitForChild("GoalsAnswer")
local roundEvent = ReplicatedStorage:WaitForChild("GoalsRound")
local hintEvent = ReplicatedStorage:WaitForChild("GoalsHint")
local passEvent = ReplicatedStorage:WaitForChild("GoalsPass")
local controlEvent = ReplicatedStorage:WaitForChild("GoalsControl")
local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")

local playing = false
local paused = false
local remaining = 120
local answerButtons = {}
local selectedAnswerIndex = 1

local function updateAnswerSelection()
  for index, button in ipairs(answerButtons) do
    if index == selectedAnswerIndex then
      button.BorderSizePixel = 4
      button.BorderColor3 = Color3.fromRGB(255, 217, 102)
    else
      button.BorderSizePixel = 0
    end
  end
end

ContextActionService:BindAction(
  "GoalsAnswerSelection",
  function(_, inputState, inputObject)
    if not playing or paused or inputState ~= Enum.UserInputState.Begin then
      return Enum.ContextActionResult.Sink
    end

    if inputObject.KeyCode == Enum.KeyCode.ButtonR1
      or inputObject.KeyCode == Enum.KeyCode.DPadRight
    then
      selectedAnswerIndex = math.min(#answerButtons, selectedAnswerIndex + 1)
      updateAnswerSelection()
    elseif inputObject.KeyCode == Enum.KeyCode.ButtonL1
      or inputObject.KeyCode == Enum.KeyCode.DPadLeft
    then
      selectedAnswerIndex = math.max(1, selectedAnswerIndex - 1)
      updateAnswerSelection()
    elseif inputObject.KeyCode == Enum.KeyCode.DPadDown then
      selectedAnswerIndex = math.min(#answerButtons, selectedAnswerIndex + 2)
      updateAnswerSelection()
    elseif inputObject.KeyCode == Enum.KeyCode.DPadUp then
      selectedAnswerIndex = math.max(1, selectedAnswerIndex - 2)
      updateAnswerSelection()
    elseif inputObject.KeyCode == Enum.KeyCode.ButtonA
      or inputObject.KeyCode == Enum.KeyCode.Return
    then
      local button = answerButtons[selectedAnswerIndex]
      if button then button:Activate() end
    end

    return Enum.ContextActionResult.Sink
  end,
  false,
  Enum.KeyCode.ButtonR1,
  Enum.KeyCode.ButtonL1,
  Enum.KeyCode.DPadRight,
  Enum.KeyCode.DPadLeft,
  Enum.KeyCode.DPadUp,
  Enum.KeyCode.DPadDown,
  Enum.KeyCode.ButtonA,
  Enum.KeyCode.Return
)

local function hideAvatar(character)
  task.wait()
  for _, part in ipairs(character:GetDescendants()) do
    if part:IsA("BasePart") then
      part.Transparency = 1
      part.CastShadow = false
      part.CanCollide = false
    elseif part:IsA("Decal") then
      part.Transparency = 1
    end
  end
end

Players.LocalPlayer.CharacterAdded:Connect(hideAvatar)
if Players.LocalPlayer.Character then
  hideAvatar(Players.LocalPlayer.Character)
end

pcall(function()
  local camera = workspace.CurrentCamera
  camera.CameraType = Enum.CameraType.Scriptable
  camera.FieldOfView = 62
  camera.CFrame = CFrame.lookAt(Vector3.new(0, 42, 115), Vector3.new(0, 24, 0))
end)

local cameraYaw = 0
local cameraPitch = 0.14
local cameraDistance = 115
local orbiting = false
local lastMousePosition = nil

local function updateCamera()
  local camera = workspace.CurrentCamera
  if not camera or playing == false then return end
  local horizontal = math.cos(cameraYaw) * cameraDistance
  local vertical = math.sin(cameraPitch) * cameraDistance + 24
  local position = Vector3.new(
    math.sin(cameraYaw) * horizontal,
    vertical,
    math.cos(cameraYaw) * cameraDistance
  )
  camera.CameraType = Enum.CameraType.Scriptable
  camera.CFrame = CFrame.lookAt(position, Vector3.new(0, 24, 0))
end

UserInputService.InputBegan:Connect(function(input)
  if input.UserInputType == Enum.UserInputType.MouseButton2
    or input.KeyCode == Enum.KeyCode.ButtonR2
  then
    orbiting = true
    lastMousePosition = input.Position
  end
end)

UserInputService.InputChanged:Connect(function(input)
  if input.UserInputType == Enum.UserInputType.MouseWheel then
    local camera = workspace.CurrentCamera
    if camera then
      cameraDistance = math.max(72, math.min(150, cameraDistance - input.Position.Z * 8))
      updateCamera()
    end
  elseif orbiting and input.UserInputType == Enum.UserInputType.MouseMovement then
    local position = input.Position
    if lastMousePosition then
      local delta = position - lastMousePosition
      cameraYaw -= delta.X * 0.004
      cameraPitch = math.max(-0.15, math.min(0.55, cameraPitch + delta.Y * 0.003))
      updateCamera()
    end
    lastMousePosition = position
  end
end)

UserInputService.InputEnded:Connect(function(input)
  if input.UserInputType == Enum.UserInputType.MouseButton2
    or input.KeyCode == Enum.KeyCode.ButtonR2
  then
    orbiting = false
  end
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
prompt.Size = UDim2.fromScale(0.92, 0.20)
prompt.Position = UDim2.fromScale(0.04, 0.12)
prompt.TextWrapped = true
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
score.Position = UDim2.fromScale(0, 0.40)
score.BackgroundTransparency = 1
score.Font = Enum.Font.FredokaOne
score.TextScaled = true
score.TextColor3 = Color3.fromRGB(35, 74, 110)
score.Text = "Goals: 0"
score.Parent = panel

local answers = Instance.new("Frame")
answers.Position = UDim2.fromScale(0.04, 0.52)
answers.Size = UDim2.fromScale(0.92, 0.44)
answers.BackgroundTransparency = 1
answers.Parent = panel

local layout = Instance.new("UIGridLayout")
layout.CellPadding = UDim2.fromOffset(8, 8)
layout.CellSize = UDim2.new(0.48, -4, 0.23, 0)
layout.Parent = answers

local topRow = Instance.new("Frame")
topRow.Size = UDim2.fromScale(1, 0.12)
topRow.Position = UDim2.fromScale(0, 0)
topRow.BackgroundTransparency = 1
topRow.Parent = panel

local timer = Instance.new("TextLabel")
timer.Size = UDim2.fromScale(0.24, 1)
timer.Position = UDim2.fromScale(0.38, 0)
timer.BackgroundColor3 = Color3.fromRGB(255, 217, 102)
timer.Font = Enum.Font.FredokaOne
timer.TextScaled = true
timer.TextColor3 = Color3.fromRGB(107, 78, 0)
timer.Text = "2:00"
timer.Parent = topRow
local timerCorner = Instance.new("UICorner")
timerCorner.CornerRadius = UDim.new(0, 12)
timerCorner.Parent = timer

local function createControlButton(name, text, position)
  local button = Instance.new("TextButton")
  button.Name = name
  button.Size = UDim2.fromScale(0.16, 0.8)
  button.Position = position
  button.BackgroundColor3 = Color3.fromRGB(18, 63, 115)
  button.Font = Enum.Font.FredokaOne
  button.TextScaled = true
  button.TextColor3 = Color3.fromRGB(255, 255, 255)
  button.Text = text
  button.Parent = topRow
  local buttonCorner = Instance.new("UICorner")
  buttonCorner.CornerRadius = UDim.new(0, 10)
  buttonCorner.Parent = button
  return button
end

local pauseButton = createControlButton("Pause", "Pause", UDim2.fromScale(0.02, 0.1))
local hintButton = createControlButton("Hint", "Hint", UDim2.fromScale(0.64, 0.1))
local passButton = createControlButton("Pass", "Pass", UDim2.fromScale(0.82, 0.1))

pauseButton.Activated:Connect(function()
  if paused then
    controlEvent:FireServer("resume")
  else
    controlEvent:FireServer("pause")
  end
end)

hintButton.Activated:Connect(function()
  hintEvent:FireServer()
end)

passButton.Activated:Connect(function()
  passEvent:FireServer()
end)

ContextActionService:BindAction(
  "GoalsPause",
  function(_, inputState)
    if inputState == Enum.UserInputState.Begin then
      if paused then
        controlEvent:FireServer("resume")
      else
        controlEvent:FireServer("pause")
      end
    end
  end,
  false,
  Enum.KeyCode.ButtonStart,
  Enum.KeyCode.P
)

ContextActionService:BindAction(
  "GoalsGlobeOrbit",
  function(_, inputState, inputObject)
    if inputObject.KeyCode == Enum.KeyCode.Thumbstick2 then
      local position = inputObject.Position
      if inputState ~= Enum.UserInputState.End then
        cameraYaw -= position.X * 0.035
        cameraPitch = math.max(-0.15, math.min(0.55, cameraPitch - position.Y * 0.025))
        updateCamera()
      end
    elseif inputObject.KeyCode == Enum.KeyCode.Thumbstick1 then
      local position = inputObject.Position
      if inputState ~= Enum.UserInputState.End then
        cameraDistance = math.max(72, math.min(150, cameraDistance - position.Y * 4))
        updateCamera()
      end
    end
  end,
  false,
  Enum.KeyCode.Thumbstick1,
  Enum.KeyCode.Thumbstick2
)

local startCard = Instance.new("Frame")
startCard.Size = UDim2.fromScale(0.84, 0.62)
startCard.Position = UDim2.fromScale(0.08, 0.19)
startCard.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
startCard.BorderSizePixel = 0
startCard.Parent = gui
local startCorner = Instance.new("UICorner")
startCorner.CornerRadius = UDim.new(0, 24)
startCorner.Parent = startCard

local startTitle = Instance.new("TextLabel")
startTitle.Size = UDim2.fromScale(1, 0.28)
startTitle.BackgroundTransparency = 1
startTitle.Font = Enum.Font.FredokaOne
startTitle.TextScaled = true
startTitle.TextColor3 = Color3.fromRGB(18, 63, 115)
startTitle.Text = "Goals"
startTitle.Parent = startCard

local startSub = Instance.new("TextLabel")
startSub.Size = UDim2.fromScale(0.84, 0.24)
startSub.Position = UDim2.fromScale(0.08, 0.28)
startSub.BackgroundTransparency = 1
startSub.Font = Enum.Font.FredokaOne
startSub.TextScaled = true
startSub.TextColor3 = Color3.fromRGB(55, 92, 130)
startSub.Text = "Match flags to countries. 2-minute match."
startSub.Name = "StartSub"
startSub.Parent = startCard

local minuteSetting = 2

local minusButton = Instance.new("TextButton")
minusButton.Size = UDim2.fromScale(0.16, 0.16)
minusButton.Position = UDim2.fromScale(0.20, 0.48)
minusButton.BackgroundColor3 = Color3.fromRGB(234, 244, 255)
minusButton.Font = Enum.Font.FredokaOne
minusButton.TextScaled = true
minusButton.TextColor3 = Color3.fromRGB(18, 63, 115)
minusButton.Text = "-"
minusButton.Parent = startCard

local minuteLabel = Instance.new("TextLabel")
minuteLabel.Size = UDim2.fromScale(0.28, 0.16)
minuteLabel.Position = UDim2.fromScale(0.36, 0.48)
minuteLabel.BackgroundTransparency = 1
minuteLabel.Font = Enum.Font.FredokaOne
minuteLabel.TextScaled = true
minuteLabel.TextColor3 = Color3.fromRGB(18, 63, 115)
minuteLabel.Text = "2 minutes"
minuteLabel.Parent = startCard

local plusButton = Instance.new("TextButton")
plusButton.Size = UDim2.fromScale(0.16, 0.16)
plusButton.Position = UDim2.fromScale(0.64, 0.48)
plusButton.BackgroundColor3 = Color3.fromRGB(234, 244, 255)
plusButton.Font = Enum.Font.FredokaOne
plusButton.TextScaled = true
plusButton.TextColor3 = Color3.fromRGB(18, 63, 115)
plusButton.Text = "+"
plusButton.Parent = startCard

minusButton.Activated:Connect(function()
  minuteSetting = math.max(1, minuteSetting - 1)
  minuteLabel.Text = tostring(minuteSetting) .. (minuteSetting == 1 and " minute" or " minutes")
end)

plusButton.Activated:Connect(function()
  minuteSetting = math.min(10, minuteSetting + 1)
  minuteLabel.Text = tostring(minuteSetting) .. (minuteSetting == 1 and " minute" or " minutes")
end)

local playButton = Instance.new("TextButton")
playButton.Size = UDim2.fromScale(0.64, 0.26)
playButton.Position = UDim2.fromScale(0.18, 0.68)
playButton.BackgroundColor3 = Color3.fromRGB(40, 167, 69)
playButton.Font = Enum.Font.FredokaOne
playButton.TextScaled = true
playButton.TextColor3 = Color3.fromRGB(255, 255, 255)
playButton.Text = "Play"
playButton.Parent = startCard
local playCorner = Instance.new("UICorner")
playCorner.CornerRadius = UDim.new(0, 16)
playCorner.Parent = playButton

local fullTimeCard = startCard:Clone()
fullTimeCard.Visible = false
fullTimeCard.Parent = gui

local fullTitle = fullTimeCard:FindFirstChildOfClass("TextLabel")
local againButton = fullTimeCard:FindFirstChildOfClass("TextButton")

playButton.Activated:Connect(function()
  controlEvent:FireServer("start", minuteSetting)
end)

againButton.Activated:Connect(function()
  controlEvent:FireServer("start", minuteSetting)
end)


local confettiColors = {
  Color3.fromRGB(255, 217, 102),
  Color3.fromRGB(40, 167, 69),
  Color3.fromRGB(18, 63, 115),
  Color3.fromRGB(255, 255, 255),
  Color3.fromRGB(255, 105, 180),
}

local function burstConfetti()
  for index = 1, 28 do
    local piece = Instance.new("Frame")
    piece.Size = UDim2.fromOffset(8 + (index % 4) * 3, 14)
    piece.Position = UDim2.fromScale(0.5, 0.42)
    piece.BackgroundColor3 = confettiColors[index % #confettiColors + 1]
    piece.BorderSizePixel = 0
    piece.ZIndex = 30
    piece.Parent = gui

    local dx = math.random(-260, 260)
    local dy = math.random(180, 420)
    piece:TweenPosition(
      UDim2.new(0.5, dx, 0.42, dy),
      Enum.EasingDirection.Out,
      Enum.EasingStyle.Quart,
      1.1,
      true,
      function()
        piece:Destroy()
      end
    )
  end
end

local function cheerCrowd()
  local world = workspace:FindFirstChild("GoalsWorld")
  if not world then return end
  for _, child in ipairs(world:GetDescendants()) do
    if child:IsA("BasePart") and child.Name == "LightBlueFans" then
      local original = child.Size
      local pulse = Instance.new("NumberValue")
      pulse.Value = 0
      local connection
      connection = pulse.Changed:Connect(function(value)
        child.Size = original + Vector3.new(0, value * 2, 0)
      end)
      pulse.Value = 1
      task.delay(0.8, function()
        pulse.Value = 0
        task.delay(0.2, function()
          if connection then connection:Disconnect() end
          pulse:Destroy()
        end)
      end)
    end
  end
end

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

local dragFlag = Instance.new("TextLabel")
dragFlag.Name = "DragFlag"
dragFlag.Size = UDim2.fromScale(0.10, 0.10)
dragFlag.Position = UDim2.fromScale(0.45, 0.30)
dragFlag.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
dragFlag.Font = Enum.Font.FredokaOne
dragFlag.TextScaled = true
dragFlag.Text = "🌍"
dragFlag.ZIndex = 20
dragFlag.Visible = false
dragFlag.Active = true
dragFlag.Parent = gui
local dragCorner = Instance.new("UICorner")
dragCorner.CornerRadius = UDim.new(0, 12)
dragCorner.Parent = dragFlag

local dragging = false
local dragOffset = Vector2.zero
local dragReturnPosition = UDim2.fromScale(0.45, 0.30)

local function screenRay(screenPosition)
  local camera = workspace.CurrentCamera
  if not camera then return nil end
  local ray = camera:ViewportPointToRay(screenPosition.X, screenPosition.Y)
  local params = RaycastParams.new()
  params.FilterType = Enum.RaycastFilterType.Exclude
  params.FilterDescendantsInstances = { Players.LocalPlayer.Character }

  local result = workspace:Raycast(ray.Origin, ray.Direction * 500, params)
  if result and result.Instance and result.Instance.Parent then
    if result.Instance.Parent.Name == "CountryMarkers" then
      return result.Instance.Name
    end
  end
  return nil
end

dragFlag.InputBegan:Connect(function(input)
  if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch
  then
    dragging = true
    local position = input.Position
    dragOffset = Vector2.new(position.X, position.Y)
  end
end)

UserInputService.InputChanged:Connect(function(input)
  if not dragging then return end
  if input.UserInputType == Enum.UserInputType.MouseMovement
    or input.UserInputType == Enum.UserInputType.Touch
  then
    local position = input.Position
    dragFlag.Position = UDim2.fromOffset(position.X - 36, position.Y - 36)
  end
end)

UserInputService.InputEnded:Connect(function(input)
  if not dragging then return end
  if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch
  then
    dragging = false
    local hitName = screenRay(input.Position)
    dragFlag.Visible = false
    dragFlag.Position = dragReturnPosition
    if hitName then
      answerEvent:FireServer(hitName)
    end
  end
end)

task.spawn(function()
  local world = workspace:WaitForChild("GoalsWorld", 30)
  if not world then return end
  local markerFolder = world:WaitForChild("CountryMarkers", 30)
  if not markerFolder then return end

  for _, marker in ipairs(markerFolder:GetChildren()) do
    if marker:IsA("BasePart") then
      local click = marker:FindFirstChildOfClass("ClickDetector")
      if click then
        click.MouseClick:Connect(function()
          answerEvent:FireServer(marker.Name)
        end)
      end
    end
  end
end)

questionEvent.OnClientEvent:Connect(function(question)
  prompt.Text = "Find the country for this flag!"
  flag.Text = countryFlags[question.CountryCode] or "🌍"
  dragFlag.Text = flag.Text
  dragFlag.Visible = true
  answerButtons = {}
  selectedAnswerIndex = 1

  local markerFolder = workspace:FindFirstChild("GoalsWorld")
    and workspace.GoalsWorld:FindFirstChild("CountryMarkers")

  if markerFolder then
    for _, marker in ipairs(markerFolder:GetChildren()) do
      if marker:IsA("BasePart") then
        local highlight = marker:FindFirstChildOfClass("Highlight")
        if highlight then highlight:Destroy() end
        marker.Transparency = 1
        marker.Color = Color3.fromRGB(255, 183, 0)

        if marker.Name == question.CountryName then
          marker.Transparency = 0
          marker.Color = Color3.fromRGB(80, 220, 120)
          local targetHighlight = Instance.new("Highlight")
          targetHighlight.Name = "TargetHighlight"
          targetHighlight.Adornee = marker
          targetHighlight.FillColor = Color3.fromRGB(80, 220, 120)
          targetHighlight.FillTransparency = 0.55
          targetHighlight.OutlineColor = Color3.fromRGB(255, 255, 255)
          targetHighlight.OutlineTransparency = 0
          targetHighlight.Parent = marker
        end

      end
    end
  end

  for _, child in ipairs(answers:GetChildren()) do
    if child:IsA("TextButton") then
      child:Destroy()
    end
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
    table.insert(answerButtons, button)

    local buttonCorner = Instance.new("UICorner")
    buttonCorner.CornerRadius = UDim.new(0, 16)
    buttonCorner.Parent = button

    button.Activated:Connect(function()
      button.BackgroundColor3 = Color3.fromRGB(255, 216, 216)
      button.BorderSizePixel = 3
      button.BorderColor3 = Color3.fromRGB(201, 74, 74)
      answerEvent:FireServer(choice)
    end)
  end
  updateAnswerSelection()
end)

answerEvent.OnClientEvent:Connect(function(correct, goals, answerName, revealAnswer)
  dragFlag.Visible = false
  for _, button in ipairs(answerButtons) do
    if button.Text == answerName then
      button.BackgroundColor3 = Color3.fromRGB(191, 247, 199)
      button.BorderSizePixel = 3
      button.BorderColor3 = Color3.fromRGB(28, 155, 69)
    elseif not correct and button.BorderSizePixel > 0 then
      button.BackgroundColor3 = Color3.fromRGB(255, 216, 216)
      button.BorderSizePixel = 3
      button.BorderColor3 = Color3.fromRGB(201, 74, 74)
    end
  end
  if revealAnswer then
    prompt.Text = "The answer is " .. tostring(answerName)
  else
    prompt.Text = correct and "Goal!" or "Good try!"
  end
  score.Text = "Goals: " .. tostring(goals)
  if correct then
    burstConfetti()
    cheerCrowd()
  end
  if revealAnswer or answerName then
    local markerFolder = workspace:FindFirstChild("GoalsWorld")
      and workspace.GoalsWorld:FindFirstChild("CountryMarkers")
    if markerFolder then
      local marker = markerFolder:FindFirstChild(answerName)
      if marker then
        marker.Transparency = 0
        marker.Color = Color3.fromRGB(255, 183, 0)
        local highlight = Instance.new("Highlight")
        highlight.Adornee = marker
        highlight.FillColor = Color3.fromRGB(255, 183, 0)
        highlight.FillTransparency = 0.35
        highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
        highlight.OutlineTransparency = 0
        highlight.Parent = marker
        local pin = marker:FindFirstChild("AnswerPin")
        if pin then pin:Destroy() end
        pin = Instance.new("Part")
        pin.Name = "AnswerPin"
        pin.Shape = Enum.PartType.Cylinder
        pin.Size = Vector3.new(0.35, 3.2, 0.35)
        pin.Position = marker.Position + marker.Position.Unit * 1.7
        pin.CFrame = CFrame.lookAt(pin.Position, marker.Position)
        pin.Anchored = true
        pin.CanCollide = false
        pin.Color = Color3.fromRGB(255, 217, 102)
        pin.Parent = marker
        local camera = workspace.CurrentCamera
        if camera then
          camera.CameraType = Enum.CameraType.Scriptable
          camera.CFrame = camera.CFrame:Lerp(
            CFrame.lookAt(marker.Position + marker.Position.Unit * 18, marker.Position),
            0.6
          )
        end
      end
    end
  end
end)

hintEvent.OnClientEvent:Connect(function(level, firstLetter, continent, answerName)
  if level == 1 then
    prompt.Text = "Hint 1: continent " .. tostring(continent)
  elseif level == 2 then
    prompt.Text = "Hint 2: starts with " .. tostring(firstLetter)
  else
    prompt.Text = "Hint 3: the globe target is highlighted"
  end

  if level >= 3 then
    local markerFolder = workspace:FindFirstChild("GoalsWorld")
      and workspace.GoalsWorld:FindFirstChild("CountryMarkers")
    if markerFolder then
      for _, marker in ipairs(markerFolder:GetChildren()) do
        if marker:IsA("BasePart") then
          local highlight = marker:FindFirstChildOfClass("Highlight")
          if highlight then highlight:Destroy() end
          marker.Transparency = 1
          marker.Color = Color3.fromRGB(255, 183, 0)
        end
      end
      local marker = markerFolder:FindFirstChild(answerName)
      if marker then
        marker.Transparency = 0
        marker.Color = Color3.fromRGB(80, 220, 120)
        local targetHighlight = Instance.new("Highlight")
        targetHighlight.Adornee = marker
        targetHighlight.FillColor = Color3.fromRGB(80, 220, 120)
        targetHighlight.FillTransparency = 0.55
        targetHighlight.OutlineColor = Color3.fromRGB(255, 255, 255)
        targetHighlight.OutlineTransparency = 0
        targetHighlight.Parent = marker
      end
    end
  end
end)

passEvent.OnClientEvent:Connect(function(answerName)
  prompt.Text = "Passed: " .. tostring(answerName)
  local markerFolder = workspace:FindFirstChild("GoalsWorld")
    and workspace.GoalsWorld:FindFirstChild("CountryMarkers")
  if markerFolder then
    local marker = markerFolder:FindFirstChild(answerName)
    if marker then
      marker.Transparency = 0
      marker.Color = Color3.fromRGB(255, 183, 0)
      local highlight = Instance.new("Highlight")
      highlight.Adornee = marker
      highlight.FillColor = Color3.fromRGB(255, 183, 0)
      highlight.FillTransparency = 0.35
      highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
      highlight.OutlineTransparency = 0
      highlight.Parent = marker
      local camera = workspace.CurrentCamera
      if camera then
        camera.CameraType = Enum.CameraType.Scriptable
        camera.CFrame = camera.CFrame:Lerp(
          CFrame.lookAt(marker.Position + marker.Position.Unit * 18, marker.Position),
          0.6
        )
      end
    end
  end
end)

roundEvent.OnClientEvent:Connect(function(state, value)
  if state == "start" then
    playing = true
    paused = false
    remaining = tonumber(value) or 120
    panel.Visible = true
    startCard.Visible = false
    fullTimeCard.Visible = false
    prompt.Text = "Find the country for this flag!"
    pauseButton.Text = "Pause"
  elseif state == "pause" then
    paused = true
    pauseButton.Text = "Resume"
  elseif state == "resume" then
    paused = false
    pauseButton.Text = "Pause"
  elseif state == "finish" then
    playing = false
    paused = false
    panel.Visible = false
    startCard.Visible = false
    fullTimeCard.Visible = true
    fullTitle.Text = "Full Time!"
    local subtitle = fullTimeCard:FindFirstChild("StartSub")
    if subtitle and type(value) == "table" then
      subtitle.Text =
        "Goals: " .. tostring(value.Goals) ..
        "\nPasses: " .. tostring(value.Passes) ..
        "\nAccuracy: " .. tostring(value.Accuracy) .. "%"
      if value.Found then
        local foundNames = {}
        for name in pairs(value.Found) do
          table.insert(foundNames, name)
        end
        if #foundNames > 0 then
          subtitle.Text = subtitle.Text .. "\nFound: " .. table.concat(foundNames, ", ")
        end
      end
    end
    if againButton then
      againButton.Text = "Play Again"
    end
  elseif state == "menu" then
    playing = false
    panel.Visible = false
    startCard.Visible = true
    fullTimeCard.Visible = false
  end
end)

task.spawn(function()
  while true do
    task.wait(0.5)
    if playing and not paused then
      remaining = math.max(0, remaining - 0.5)
      local minutes = math.floor(remaining / 60)
      local seconds = math.ceil(remaining % 60)
      timer.Text = tostring(minutes) .. ":" .. string.format("%02d", seconds)
    end
  end
end)
