local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Data = require(ReplicatedStorage.Modules.GeoGoalData)

local questionEvent = ReplicatedStorage:FindFirstChild("GeoGoalQuestion")
if not questionEvent then
  questionEvent = Instance.new("RemoteEvent")
  questionEvent.Name = "GeoGoalQuestion"
  questionEvent.Parent = ReplicatedStorage
end

local answerEvent = ReplicatedStorage:FindFirstChild("GeoGoalAnswer")
if not answerEvent then
  answerEvent = Instance.new("RemoteEvent")
  answerEvent.Name = "GeoGoalAnswer"
  answerEvent.Parent = ReplicatedStorage
end

local currentAnswers = {}

answerEvent.OnServerEvent:Connect(function(player, selected)
  local correctAnswer = currentAnswers[player]
  if not correctAnswer then return end
  answerEvent:FireClient(player, selected == correctAnswer)
end)

local function broadcastQuestion(mode)
  local place, prompt, choices, answer = Data.MakeQuestion(mode)
  for _, player in ipairs(game:GetService("Players"):GetPlayers()) do
    currentAnswers[player] = answer
    questionEvent:FireClient(player, {
      Prompt = prompt,
      Choices = choices,
      Flag = place.Flag,
      Country = place.Country,
    })
  end
end

while true do
  broadcastQuestion("Flags")
  task.wait(8)
end
