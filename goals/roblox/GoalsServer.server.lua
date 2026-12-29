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

local correctAnswers = {}
local scores = {}
local roundLength = 120

local function material(part, color, roughness)
  part.Color = color
  part.Material = Enum.Material.SmoothPlastic
  part.TopSurface = Enum.SurfaceType.Smooth
  part.BottomSurface = Enum.SurfaceType.Smooth
  if roughness then
    part.Material = Enum.Material.Pavement
  end
end

local function createWorld()
  local old = workspace:FindFirstChild("GoalsWorld")
  if old then old:Destroy() end

  local world = Instance.new("Folder")
  world.Name = "GoalsWorld"
  world.Parent = workspace

  local base = Instance.new("Part")
  base.Name = "Pitch"
  base.Size = Vector3.new(240, 1, 160)
  base.Position = Vector3.new(0, -0.5, 0)
  base.Anchored = true
  material(base, Color3.fromRGB(64, 154, 86), false)
  base.Parent = world

  for side = -1, 1, 2 do
    local stand = Instance.new("Part")
    stand.Name = side == -1 and "NorthStand" or "SouthStand"
    stand.Size = Vector3.new(240, 28, 28)
    stand.Position = Vector3.new(0, 13, side * 94)
    stand.Anchored = true
    material(stand, Color3.fromRGB(18, 63, 115), false)
    stand.Parent = world

    for row = 0, 3 do
      local crowd = Instance.new("Part")
      crowd.Name = "LightBlueFans"
      crowd.Size = Vector3.new(236, 3, 4)
      crowd.Position = Vector3.new(0, 5 + row * 5, side * (81 - row * 4))
      crowd.Anchored = true
      material(crowd, row % 2 == 0 and Color3.fromRGB(139, 206, 255) or Color3.fromRGB(101, 180, 235), true)
      crowd.Parent = world
    end
  end

  local globe = Instance.new("Part")
  globe.Name = "Globe"
  globe.Shape = Enum.PartType.Ball
  globe.Size = Vector3.new(48, 48, 48)
  globe.Position = Vector3.new(0, 25, 0)
  globe.Anchored = true
  material(globe, Color3.fromRGB(45, 126, 198), false)
  globe.Parent = world

  local globeMarker = Instance.new("Highlight")
  globeMarker.Name = "GlobeHighlight"
  globeMarker.Adornee = globe
  globeMarker.FillColor = Color3.fromRGB(180, 220, 255)
  globeMarker.FillTransparency = 0.82
  globeMarker.OutlineColor = Color3.fromRGB(255, 255, 255)
  globeMarker.OutlineTransparency = 0.5
  globeMarker.Parent = globe

  for index = -3, 3 do
    local ring = Instance.new("CylinderMesh")
    local line = Instance.new("Part")
    line.Name = "GlobeGrid"
    line.Size = Vector3.new(49, 0.08, 49)
    line.Position = Vector3.new(0, 25 + index * 6, 0)
    line.Shape = Enum.PartType.Cylinder
    line.Anchored = true
    line.CanCollide = false
    material(line, Color3.fromRGB(220, 242, 255), false)
    line.Parent = world
  end

  local spawn = workspace:FindFirstChild("SpawnLocation") or Instance.new("SpawnLocation")
  spawn.Name = "SpawnLocation"
  spawn.Size = Vector3.new(8, 1, 8)
  spawn.Position = Vector3.new(0, 1, 58)
  spawn.Anchored = true
  spawn.Neutral = true
  spawn.Transparency = 1
  spawn.Parent = workspace

  workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
end

createWorld()

answerEvent.OnServerEvent:Connect(function(player, selected)
  local answer = correctAnswers[player]
  if not answer then return end
  local correct = selected == answer
  if correct then scores[player] = (scores[player] or 0) + 1 end
  answerEvent:FireClient(player, correct, scores[player] or 0)
end)

local function broadcastQuestion()
  local country = Data.RandomCountry()
  local choices = Data.MakeChoices(country)
  for _, player in ipairs(Players:GetPlayers()) do
    correctAnswers[player] = country.Name
    questionEvent:FireClient(player, {
      Prompt = "Which country has this flag?",
      CountryCode = country.Code,
      Choices = choices,
    })
  end
end

Players.PlayerAdded:Connect(function(player)
  scores[player] = 0
end)

Players.PlayerRemoving:Connect(function(player)
  scores[player] = nil
  correctAnswers[player] = nil
end)

while true do
  scores = {}
  roundEvent:FireAllClients("start", roundLength)
  local deadline = os.clock() + roundLength
  while os.clock() < deadline do
    broadcastQuestion()
    task.wait(8)
  end
  roundEvent:FireAllClients("finish", scores)
  task.wait(10)
end
