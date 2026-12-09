init = function()
  
  //Estado general del juego
  // menu, game, ranking, end
  status = "menu" 
  ultimoStatus = "menu"
  debugState = "off"
  
  //Clases
  musica = new Music
  lan = new Language
  debug = new Debug
  credits = new Credits
  help = new Help
  menu = new Menu
  game = new Game
  
  
  //Parametros del juego
  movilidad = 0 // calidad de la movilidad
  medioambiente = 0 // calidad medioambiental
  bienestar = 0 //grado de satisfacción de las personas
  economía = 0 // grado de riqueza de la ciudad
  recursos = 0 // consumo de recursos y su reciclado
  global cambioEstado = 0
  
  //Probando fuentes
  /*
  AESystematic, Alkhemikal, AlphaBeta, Arpegius, Awesome, BitCell, Blocktopia, 
  Comicoro, Commodore64, DigitalDisco, Edunline, EnchantedSword, EnterCommand, 
  Euxoi, FixedBold, GenericMobileSystem, GrapeSoda, JupiterCrash, Kapel, KiwiSoda, 
  Litebulb8bit, LycheeSoda, MisterPixel, ModernDos, NokiaCellPhone, PearSoda, 
  PixAntiqua, PixChicago, PixelArial, PixelOperator, Pixellari, Pixolde, 
  PlanetaryContact, PressStart2P, RainyHearts, RetroGaming, Revolute, Romulus, 
  Scriptorium, Squarewave, Thixel, Unbalanced, UpheavalPro, VeniceClassic, ZXSpectrum, 
  Zepto*/
  
  //Cargando fuente
  screen.loadFont("MisterPixel")

  //Pruebas
  debug.addValue("status", status)
  debug.addValue("debug", debugstate)
  
  //Lanzando menu
  menu.init()
  
  
end

//UPDATE
update = function()
  
  //Detección de cambio de escena
  if (status != ultimoStatus) then //Cambio de estado 
    cambioEstado = 1
    ultimoStatus = status
  end
  
  //Gestión de estados
  if status == "menu" then
    menu.updateMenu()
  elsif status == "game" then
    if (cambioEstado == 1) then
      game.init()
      print("Pasa por game init")
      cambioEstado = 0
    else
      game.updateGame()
    end
  elsif status == "help" then
    help.updateHelp()
  elsif status == "credits" then
    credits.updateCredits()    
  elsif status == "ranking" then
    updateRanking()
  elsif status == "end" then
    updateEnd()
  end
  
  
  //Revisar posición de música
  //musica.revisarBucle()
  
end

//DRAW
draw = function()
  if status == "menu" then
    //screen.setFont("MisterPixel")
    menu.drawMenu()
    //screen.drawTextOutline("Menu",0,0,30, "#F00")
  elsif status == "game" then
    game.drawGame()
  elsif status == "help" then
    help.drawHelp()
  elsif status == "credits" then
    credits.drawCredits()    
  elsif status == "ranking" then
    drawRanking()
  elsif status == "end" then
    drawEnd()
  end
  
  if debugState == "on" then
    debug.drawDebug()
  end 
  
  
end