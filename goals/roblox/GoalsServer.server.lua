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
