local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Modules = ReplicatedStorage:WaitForChild("Modules")
local Data = require(Modules:WaitForChild("GoalsData"))

local questionEvent = ReplicatedStorage:FindFirstChild("GoalsQuestion")
if not questionEvent then
  questionEvent = Instance.new("RemoteEvent")
  questionEvent.Name = "GoalsQuestion"
  questionEvent.Parent = ReplicatedStorage
end

local answerEvent = ReplicatedStorage:FindFirstChild("GoalsAnswer")
if not answerEvent then
  answerEvent = Instance.new("RemoteEvent")
  answerEvent.Name = "GoalsAnswer"
  answerEvent.Parent = ReplicatedStorage
end

local roundEvent = ReplicatedStorage:FindFirstChild("GoalsRound")
if not roundEvent then
  roundEvent = Instance.new("RemoteEvent")
  roundEvent.Name = "GoalsRound"
  roundEvent.Parent = ReplicatedStorage
end

local hintEvent = ReplicatedStorage:FindFirstChild("GoalsHint")
if not hintEvent then
  hintEvent = Instance.new("RemoteEvent")
  hintEvent.Name = "GoalsHint"
  hintEvent.Parent = ReplicatedStorage
end

local passEvent = ReplicatedStorage:FindFirstChild("GoalsPass")
if not passEvent then
  passEvent = Instance.new("RemoteEvent")
  passEvent.Name = "GoalsPass"
  passEvent.Parent = ReplicatedStorage
end

local controlEvent = ReplicatedStorage:FindFirstChild("GoalsControl")
if not controlEvent then
  controlEvent = Instance.new("RemoteEvent")
  controlEvent.Name = "GoalsControl"
  controlEvent.Parent = ReplicatedStorage
end

local correctAnswers = {}
local scores = {}
local roundLength = 120

local questionCounts = {}
local passCounts = {}
local revealCountries = {}
local wrongTries = {}
local hintsUsed = {}
local currentRounds = {}
local pausedUntil = {}
local totalAttempts = {}
local totalPasses = {}
local foundCountries = {}

local function createWorld()
  local existing = workspace:FindFirstChild("GoalsWorld")
  if existing then existing:Destroy() end

  local world = Instance.new("Folder")
  world.Name = "GoalsWorld"
  world.Parent = workspace

  local pitch = Instance.new("Part")
  pitch.Name = "Pitch"
  pitch.Size = Vector3.new(240, 1, 160)
  pitch.Position = Vector3.new(0, -0.5, 0)
  pitch.Anchored = true
  pitch.Material = Enum.Material.Grass
  pitch.Color = Color3.fromRGB(64, 154, 86)
  pitch.Parent = world

  local apron = pitch:Clone()
  apron.Name = "Apron"
  apron.Size = Vector3.new(260, 0.2, 180)
  apron.Position = Vector3.new(0, -0.7, 0)
  apron.Material = Enum.Material.SmoothPlastic
  apron.Color = Color3.fromRGB(190, 205, 214)
  apron.Parent = world

  for side = -1, 1, 2 do
    local stand = Instance.new("Part")
    stand.Name = side == -1 and "NorthStand" or "SouthStand"
    stand.Size = Vector3.new(240, 28, 28)
    stand.Position = Vector3.new(0, 13, side * 94)
    stand.Anchored = true
    stand.Material = Enum.Material.SmoothPlastic
    stand.Color = Color3.fromRGB(18, 63, 115)
    stand.Parent = world

    for row = 0, 3 do
      local fans = Instance.new("Part")
      fans.Name = "LightBlueFans"
      fans.Size = Vector3.new(236, 3, 4)
      fans.Position = Vector3.new(0, 5 + row * 5, side * (81 - row * 4))
      fans.Anchored = true
      fans.Material = Enum.Material.SmoothPlastic
      fans.Color = row % 2 == 0
        and Color3.fromRGB(139, 206, 255)
        or Color3.fromRGB(101, 180, 235)
      fans.Parent = world
    end
  end

  local globe = Instance.new("Part")
  globe.Name = "Globe"
  globe.Shape = Enum.PartType.Ball
  globe.Size = Vector3.new(48, 48, 48)
  globe.Position = Vector3.new(0, 25, 0)
  globe.Anchored = true
  globe.CanCollide = false
  globe.Material = Enum.Material.SmoothPlastic
  globe.Color = Color3.fromRGB(45, 126, 198)
  globe.Parent = world

  local highlight = Instance.new("Highlight")
  highlight.Name = "GlobeHighlight"
  highlight.Adornee = globe
  highlight.FillColor = Color3.fromRGB(180, 220, 255)
  highlight.FillTransparency = 0.82
  highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
  highlight.OutlineTransparency = 0.5
  highlight.Parent = globe

  local markerFolder = Instance.new("Folder")
  markerFolder.Name = "CountryMarkers"
  markerFolder.Parent = world

  for _, country in ipairs(Data.Countries) do
    local lat = math.rad(country.Lat)
    local lon = math.rad(country.Lon)
    local radius = 25

    local marker = Instance.new("Part")
    marker.Name = country.Name
    marker.Shape = Enum.PartType.Ball
    marker.Size = Vector3.new(2.4, 2.4, 2.4)
    marker.Position = Vector3.new(
      globe.Position.X + radius * math.cos(lat) * math.cos(lon),
      globe.Position.Y + radius * math.sin(lat),
      globe.Position.Z + radius * math.cos(lat) * math.sin(lon)
    )
    marker.Anchored = true
    marker.CanCollide = false
    marker.Material = Enum.Material.SmoothPlastic
    marker.Color = Color3.fromRGB(255, 183, 0)
    marker.Transparency = 1
    marker.Parent = markerFolder

    local click = Instance.new("ClickDetector")
    click.MaxActivationDistance = 200
    click.Parent = marker
  end

  for index = -3, 3 do
    local gridLine = Instance.new("Part")
    gridLine.Name = "GlobeGrid"
    gridLine.Size = Vector3.new(49, 0.08, 49)
    gridLine.Position = Vector3.new(0, 25 + index * 6, 0)
    gridLine.Shape = Enum.PartType.Cylinder
    gridLine.Anchored = true
    gridLine.CanCollide = false
    gridLine.Color = Color3.fromRGB(220, 242, 255)
    gridLine.Transparency = 0.25
    gridLine.Parent = world
  end

  local spawn = workspace:FindFirstChild("SpawnLocation")
  if not spawn then
    spawn = Instance.new("SpawnLocation")
  end
  spawn.Name = "SpawnLocation"
  spawn.Size = Vector3.new(8, 1, 8)
  spawn.Position = Vector3.new(0, 1, 58)
  spawn.Anchored = true
  spawn.Neutral = true
  spawn.Transparency = 1
  spawn.Parent = workspace
end

createWorld()

local function reduceBaseplateFlicker()
  for _, descendant in ipairs(workspace:GetDescendants()) do
    if descendant:IsA("BasePart")
      and descendant.Name ~= "Pitch"
      and descendant.Name ~= "Globe"
      and descendant.Name ~= "GlobeGrid"
      and descendant.Name ~= "LightBlueFans"
      and descendant.Name ~= "NorthStand"
      and descendant.Name ~= "SouthStand"
      and descendant.Name ~= "SpawnLocation"
      and not descendant:IsDescendantOf(workspace.GoalsWorld)
      and descendant.Position.Y < 2
      and descendant.Size.X > 200
      and descendant.Size.Z > 200
    then
      descendant.Transparency = 1
      descendant.CanCollide = false
    end
  end
end

reduceBaseplateFlicker()

local function broadcastQuestion(player)
  local country = Data.RandomCountry()
  local choices = Data.MakeChoices(country)
  correctAnswers[player] = country.Name
  wrongTries[player] = 0
  questionCounts[player] = (questionCounts[player] or 0) + 1

  questionEvent:FireClient(player, {
    Prompt = "Which country has this flag?",
    CountryCode = country.Code,
    CountryName = country.Name,
    Choices = choices,
  })
end

local function startRound(player)
  scores[player] = 0
  wrongTries[player] = 0
  hintsUsed[player] = 0
  passCounts[player] = 0
  totalAttempts[player] = 0
  totalPasses[player] = 0
  foundCountries[player] = {}
  questionCounts[player] = 0
  revealCountries[player] = {}
  pausedUntil[player] = nil
  currentRounds[player] = os.clock() + roundLength
  roundEvent:FireClient(player, "start", roundLength)
  broadcastQuestion(player)
end

local function finishRound(player)
  if not currentRounds[player] then return end
  local score = scores[player] or 0
  local passCount = passCounts[player] or 0
  local questionCount = questionCounts[player] or 0
  local attempts = totalAttempts[player] or 0
  local accuracy = attempts > 0 and math.floor(score / attempts * 100) or 0
  currentRounds[player] = nil
  roundEvent:FireClient(player, "finish", {
    Goals = score,
    Passes = passCount,
    Tries = questionCount,
    Accuracy = accuracy,
    Found = foundCountries[player] or {},
  })
  correctAnswers[player] = nil
end

answerEvent.OnServerEvent:Connect(function(player, selected)
  local answer = correctAnswers[player]
  if not answer then return end
  if pausedUntil[player] then return end

  local correct = selected == answer
  if correct then
    scores[player] = (scores[player] or 0) + 1
    totalAttempts[player] = (totalAttempts[player] or 0) + 1
    foundCountries[player][answer] = true
    for _, playerCharacter in ipairs(player.Character and { player.Character } or {}) do
      for _, part in ipairs(playerCharacter:GetDescendants()) do
        if part:IsA("BasePart") then
          part.Transparency = 1
          part.CanCollide = false
        end
      end
    end
    answerEvent:FireClient(player, correct, scores[player] or 0)
    task.delay(0.8, function()
      if currentRounds[player] then broadcastQuestion(player) end
    end)
  else
    wrongTries[player] = (wrongTries[player] or 0) + 1
    totalAttempts[player] = (totalAttempts[player] or 0) + 1
    answerEvent:FireClient(player, false, scores[player] or 0, answer)
    if wrongTries[player] >= 5 then
      revealCountries[player][answer] = true
      answerEvent:FireClient(player, false, scores[player] or 0, answer, true)
      task.delay(1.2, function()
        if currentRounds[player] then broadcastQuestion(player) end
      end)
    end
  end
end)

hintEvent.OnServerEvent:Connect(function(player)
  local answer = correctAnswers[player]
  if not answer or pausedUntil[player] then return end
  hintsUsed[player] = math.min((hintsUsed[player] or 0) + 1, 3)
  local continent = ""
  for _, country in ipairs(Data.Countries) do
    if country.Name == answer then
      continent = country.Continent
      break
    end
  end
  hintEvent:FireClient(
    player,
    hintsUsed[player],
    string.sub(answer, 1, 1),
    continent,
    answer
  )
end)

passEvent.OnServerEvent:Connect(function(player)
  if not correctAnswers[player] or pausedUntil[player] then return end
  local answer = correctAnswers[player]
  passCounts[player] = (passCounts[player] or 0) + 1
  totalPasses[player] = (totalPasses[player] or 0) + 1
  revealCountries[player][answer] = true
  passEvent:FireClient(player, answer)
  task.delay(1.0, function()
    if currentRounds[player] then broadcastQuestion(player) end
  end)
end)

controlEvent.OnServerEvent:Connect(function(player, action, minutes)
  if action == "pause" then
    if not pausedUntil[player] then
      pausedUntil[player] = os.clock()
      roundEvent:FireClient(player, "pause")
    end
  elseif action == "resume" then
    if pausedUntil[player] then
      local pausedFor = os.clock() - pausedUntil[player]
      if currentRounds[player] then
        currentRounds[player] = currentRounds[player] + pausedFor
      end
      pausedUntil[player] = nil
      roundEvent:FireClient(player, "resume")
    end
  elseif action == "start" then
    if type(minutes) == "number" then
      roundLength = math.max(60, math.min(600, minutes * 60))
    else
      roundLength = 120
    end
    startRound(player)
  end
end)

Players.PlayerAdded:Connect(function(player)
  scores[player] = 0
  task.delay(1, function()
    if player.Parent then
      roundEvent:FireClient(player, "menu")
    end
  end)
end)

Players.PlayerRemoving:Connect(function(player)
  scores[player] = nil
  correctAnswers[player] = nil
  currentRounds[player] = nil
  pausedUntil[player] = nil
end)

task.spawn(function()
  while true do
    task.wait(0.5)
    local now = os.clock()
    for player, deadline in pairs(currentRounds) do
      if not pausedUntil[player] and deadline and now >= deadline then
        finishRound(player)
      end
    end
  end
end)
