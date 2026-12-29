local GoalsData = {}

GoalsData.Countries = {
  { Code="gb", Name="United Kingdom", Continent="Europe", Lat=54.0, Lon=-2.5 },
  { Code="fr", Name="France", Continent="Europe", Lat=46.6, Lon=2.5 },
  { Code="es", Name="Spain", Continent="Europe", Lat=40.2, Lon=-3.6 },
  { Code="pt", Name="Portugal", Continent="Europe", Lat=39.6, Lon=-8.0 },
  { Code="it", Name="Italy", Continent="Europe", Lat=42.8, Lon=12.8 },
  { Code="de", Name="Germany", Continent="Europe", Lat=51.1, Lon=10.4 },
  { Code="nl", Name="Netherlands", Continent="Europe", Lat=52.2, Lon=5.3 },
  { Code="be", Name="Belgium", Continent="Europe", Lat=50.6, Lon=4.6 },
  { Code="ch", Name="Switzerland", Continent="Europe", Lat=46.8, Lon=8.2 },
  { Code="at", Name="Austria", Continent="Europe", Lat=47.6, Lon=14.1 },
  { Code="pl", Name="Poland", Continent="Europe", Lat=52.1, Lon=19.4 },
  { Code="gr", Name="Greece", Continent="Europe", Lat=39.1, Lon=22.0 },
  { Code="se", Name="Sweden", Continent="Europe", Lat=62.0, Lon=15.0 },
  { Code="no", Name="Norway", Continent="Europe", Lat=64.5, Lon=11.5 },
  { Code="fi", Name="Finland", Continent="Europe", Lat=64.0, Lon=26.0 },
  { Code="dk", Name="Denmark", Continent="Europe", Lat=56.2, Lon=9.5 },
  { Code="ie", Name="Ireland", Continent="Europe", Lat=53.2, Lon=-8.2 },
  { Code="is", Name="Iceland", Continent="Europe", Lat=65.0, Lon=-18.7 },
  { Code="hr", Name="Croatia", Continent="Europe", Lat=45.3, Lon=16.4 },
  { Code="ua", Name="Ukraine", Continent="Europe", Lat=48.9, Lon=31.5 },
  { Code="ro", Name="Romania", Continent="Europe", Lat=45.9, Lon=25.0 },
  { Code="hu", Name="Hungary", Continent="Europe", Lat=47.2, Lon=19.5 },
  { Code="cz", Name="Czechia", Continent="Europe", Lat=49.8, Lon=15.5 },
  { Code="us", Name="United States", Continent="North America", Lat=39.8, Lon=-98.6 },
  { Code="ca", Name="Canada", Continent="North America", Lat=57.0, Lon=-102.0 },
  { Code="mx", Name="Mexico", Continent="North America", Lat=23.6, Lon=-102.5 },
  { Code="cu", Name="Cuba", Continent="North America", Lat=21.5, Lon=-78.5 },
  { Code="br", Name="Brazil", Continent="South America", Lat=-10.8, Lon=-52.9 },
  { Code="ar", Name="Argentina", Continent="South America", Lat=-38.4, Lon=-63.6 },
  { Code="cl", Name="Chile", Continent="South America", Lat=-33.5, Lon=-70.7 },
  { Code="pe", Name="Peru", Continent="South America", Lat=-9.2, Lon=-75.0 },
  { Code="co", Name="Colombia", Continent="South America", Lat=3.4, Lon=-73.0 },
  { Code="eg", Name="Egypt", Continent="Africa", Lat=26.8, Lon=30.8 },
  { Code="ng", Name="Nigeria", Continent="Africa", Lat=9.6, Lon=7.5 },
  { Code="ke", Name="Kenya", Continent="Africa", Lat=0.5, Lon=37.9 },
  { Code="za", Name="South Africa", Continent="Africa", Lat=-29.0, Lon=25.0 },
  { Code="ma", Name="Morocco", Continent="Africa", Lat=31.8, Lon=-6.0 },
  { Code="gh", Name="Ghana", Continent="Africa", Lat=7.9, Lon=-1.2 },
  { Code="et", Name="Ethiopia", Continent="Africa", Lat=9.1, Lon=40.5 },
  { Code="dz", Name="Algeria", Continent="Africa", Lat=28.0, Lon=2.6 },
  { Code="mg", Name="Madagascar", Continent="Africa", Lat=-19.0, Lon=47.0 },
  { Code="cn", Name="China", Continent="Asia", Lat=35.0, Lon=105.0 },
  { Code="in", Name="India", Continent="Asia", Lat=21.1, Lon=78.4 },
  { Code="jp", Name="Japan", Continent="Asia", Lat=36.6, Lon=138.2 },
  { Code="kr", Name="South Korea", Continent="Asia", Lat=36.4, Lon=127.9 },
  { Code="th", Name="Thailand", Continent="Asia", Lat=15.9, Lon=101.0 },
  { Code="vn", Name="Vietnam", Continent="Asia", Lat=15.9, Lon=107.8 },
  { Code="id", Name="Indonesia", Continent="Asia", Lat=-1.8, Lon=113.8 },
  { Code="ph", Name="Philippines", Continent="Asia", Lat=15.4, Lon=120.9 },
  { Code="my", Name="Malaysia", Continent="Asia", Lat=4.2, Lon=102.2 },
  { Code="tr", Name="Turkey", Continent="Asia", Lat=39.0, Lon=35.2 },
  { Code="sa", Name="Saudi Arabia", Continent="Asia", Lat=24.6, Lon=45.1 },
  { Code="ir", Name="Iran", Continent="Asia", Lat=32.4, Lon=53.7 },
  { Code="iq", Name="Iraq", Continent="Asia", Lat=33.2, Lon=43.7 },
  { Code="pk", Name="Pakistan", Continent="Asia", Lat=30.4, Lon=69.3 },
  { Code="mn", Name="Mongolia", Continent="Asia", Lat=46.9, Lon=103.8 },
  { Code="au", Name="Australia", Continent="Oceania", Lat=-25.3, Lon=133.8 },
  { Code="nz", Name="New Zealand", Continent="Oceania", Lat=-41.8, Lon=172.8 },
  { Code="pg", Name="Papua New Guinea", Continent="Oceania", Lat=-6.3, Lon=146.0 },
}

GoalsData.RandomCountry = function()
  return GoalsData.Countries[math.random(#GoalsData.Countries)]
end

GoalsData.MakeChoices = function(answer)
  local choices = { answer.Name }
  local used = { [answer.Name] = true }

  while #choices < 4 do
    local candidate = GoalsData.Countries[math.random(#GoalsData.Countries)].Name
    if not used[candidate] then
      used[candidate] = true
      table.insert(choices, candidate)
    end
  end

  for index = #choices, 2, -1 do
    local other = math.random(index)
    choices[index], choices[other] = choices[other], choices[index]
  end

  return choices
end

return table.freeze(GoalsData)
