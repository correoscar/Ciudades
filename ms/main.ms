init = function()
  
  //Estado general del juego
  // menu, game, ranking, end
  status = "menu" 
  
  //Parametros del juego
  movilidad = 0 // calidad de la movilidad
  medioambiente = 0 // calidad medioambiental
  bienestar = 0 //grado de satisfacción de las personas
  economía = 0 // grado de riqueza de la ciudad
  recursos = 0 // consumo de recursos y su reciclado
  
end

update = function()
  
  if status == "menu" then
    updateMenu()
  elsif status == "game" then
    updateGame()
  elsif status == "ranking" then
    updateRanking()
  elsif status == "end" then
    updateEnd()
  end
  
end

draw = function()
  
  
end