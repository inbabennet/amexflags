local GeoGoalData = {}

GeoGoalData.Places = {
  { Country="United States", Flag="US", Capital="Washington, D.C.", Continent="North America", Landmark="Statue of Liberty" },
  { Country="Canada", Flag="CA", Capital="Ottawa", Continent="North America", Landmark="CN Tower" },
  { Country="Mexico", Flag="MX", Capital="Mexico City", Continent="North America", Landmark="Chichen Itza" },
  { Country="Brazil", Flag="BR", Capital="Brasilia", Continent="South America", Landmark="Christ the Redeemer" },
  { Country="Argentina", Flag="AR", Capital="Buenos Aires", Continent="South America", Landmark="Perito Moreno Glacier" },
  { Country="Chile", Flag="CL", Capital="Santiago", Continent="South America", Landmark="Easter Island" },
  { Country="United Kingdom", Flag="GB", Capital="London", Continent="Europe", Landmark="Big Ben" },
  { Country="France", Flag="FR", Capital="Paris", Continent="Europe", Landmark="Eiffel Tower" },
  { Country="Spain", Flag="ES", Capital="Madrid", Continent="Europe", Landmark="Sagrada Familia" },
  { Country="Germany", Flag="DE", Capital="Berlin", Continent="Europe", Landmark="Brandenburg Gate" },
  { Country="Italy", Flag="IT", Capital="Rome", Continent="Europe", Landmark="Colosseum" },
  { Country="Greece", Flag="GR", Capital="Athens", Continent="Europe", Landmark="Acropolis" },
  { Country="Egypt", Flag="EG", Capital="Cairo", Continent="Africa", Landmark="Great Pyramids" },
  { Country="Kenya", Flag="KE", Capital="Nairobi", Continent="Africa", Landmark="Mount Kenya" },
  { Country="South Africa", Flag="ZA", Capital="Pretoria", Continent="Africa", Landmark="Table Mountain" },
  { Country="Nigeria", Flag="NG", Capital="Abuja", Continent="Africa", Landmark="Yankari National Park" },
  { Country="China", Flag="CN", Capital="Beijing", Continent="Asia", Landmark="Great Wall" },
  { Country="India", Flag="IN", Capital="New Delhi", Continent="Asia", Landmark="Taj Mahal" },
  { Country="Japan", Flag="JP", Capital="Tokyo", Continent="Asia", Landmark="Mount Fuji" },
  { Country="South Korea", Flag="KR", Capital="Seoul", Continent="Asia", Landmark="Gyeongbokgung" },
  { Country="Thailand", Flag="TH", Capital="Bangkok", Continent="Asia", Landmark="Grand Palace" },
  { Country="Australia", Flag="AU", Capital="Canberra", Continent="Oceania", Landmark="Sydney Opera House" },
  { Country="New Zealand", Flag="NZ", Capital="Wellington", Continent="Oceania", Landmark="Milford Sound" },
}

function shuffled(input)
  local copy = {}
  for index, value in ipairs(input) do
    copy[index] = value
  end
  for index = #copy, 2, -1 do
    local other = math.random(index)
    copy[index], copy[other] = copy[other], copy[index]
  end
  return copy
end

function GeoGoalData.MakeQuestion(mode)
  local place = GeoGoalData.Places[math.random(#GeoGoalData.Places)]
  local field = "Country"
  local prompt = "Which country has this flag?"
  if mode == "Capitals" then
    prompt = "What is the capital of " .. place.Country .. "?"
    field = "Capital"
  elseif mode == "Continents" then
    prompt = "Which continent is " .. place.Country .. " in?"
    field = "Continent"
  elseif mode == "Landmarks" then
    prompt = "Which country is home to " .. place.Landmark .. "?"
  end

  local candidates = {}
  for _, candidatePlace in ipairs(GeoGoalData.Places) do
    local value = candidatePlace[field]
    if value and value ~= place[field] and not table.find(candidates, value) then
      table.insert(candidates, value)
      if #candidates == 3 then break end
    end
  end
  table.insert(candidates, place[field])
  candidates = shuffled(candidates)
  return place, prompt, candidates, place[field]
end

return table.freeze(GeoGoalData)
