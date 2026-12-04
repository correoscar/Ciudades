Menu = class
  
  punto = object
    x = 0
    y = 0
    velocity = 2
    angle = 45
  end
  
  
  // *****************    
  // CONSTRUCTOR
  // *****************   
  constructor = function()
      
      m = new Mapa
      l = new Language
      
      
      //Generamos el background lleno de casas para el fondo
      mapa = []
      mapa = m.crearMapaDemo()
      
      //Generamos posiciones aleatorias de personas andando
      personas = []
      
      //Generamos vehículos.
      vehiculos = []
      lineas = []
      
  end
  
  animarLinea = function(punto)
    radianes = punto.angulo * PI / 180
    punto.y = punto.x + punto.velocity * cos(radianes)
    punto.y = punto.y + punto.velocity * sin(radianes)
  end

  
  // ****************
  // INIT
  // ****************
  init = function()
    
    musica = audio.playMusic("musica1",1,1)	
  end

  // *****************    
  // UPDATE
  // *****************    
  updateMenu = function()
  
  
    //Con táctil
    if (touch.press or mouse.press) and (debugState == "on") then
      //global.status = "game"
      print("X:" + mouse.x + " Y:" + mouse.y  )
      print(status)
    end
  
    //Con ratón
    if mouse.press then
        // En Jugar
        if mouse.x > -30 and mouse.x < 43 and mouse.y > -52 and mouse.y < -37 then
            print("¡Has hecho clic en JUGAR!")
            global.status = "game"
            global.tiempo = 60*10
        end
        
        // Ayuda
        if mouse.x > -30 and mouse.x < 9 and mouse.y > -96 and mouse.y < -90 then
            print("¡Has hecho clic en AYUDA!")
            global.status = "help"
        end
        
        // Créditos
        if mouse.x > -3 and mouse.x < 24 and mouse.y > -96 and mouse.y < -91 then
            print("¡Has hecho clic en CREDITOS!")
            global.status = "credits"
        end
        
        //En idioma español
        if mouse.x > 94 and mouse.x < 112 and mouse.y > -97 and mouse.y < -90 then
            print("Seleccionado español")
            l.setLanguage("ES")
        end
        
        //En idioma ingles
        if mouse.x > 118 and mouse.x < 136 and mouse.y > -97 and mouse.y < -90 then
            print("Seleccionado ingles")
            l.setLanguage("EN")
        end
        
        
        //En frances
        if mouse.x > 142 and mouse.x < 161 and mouse.y > -97 and mouse.y < -90 then
            print("Seleccionado frances")
            l.setLanguage("FR")
        end
        
    end
    
  end

  
  // *****************    
  // DRAW
  // ***************** 
  drawMenu = function()
    
        screen.clear()
    
        //Marcando la fuente utilizada
        screen.setFont("MisterPixel")
        screen.setColor("#fff")
        screen.fillRect(0,0,377,248,267)

        if screen.isFontReady("MisterPixel") then
          
            //Mostrando el mapa de juego en modo demo.
            m.drawMap(mapa)

            //Fondo
            screen.setAlpha(0.8)
            screen.fillRoundRect(0,0,400,200, 5,"rgb(255,255,255)")
            screen.setAlpha(1)
    
            //Nombre del juego
            screen.drawTextOutline(l.getPhrase("menu_titulo"),-1,30,20,"rgb(44,146,197)")
            screen.drawText(l.getPhrase("menu_titulo"),0,30,20,"rgb(44,197,197)")
            screen.drawTextOutline(l.getPhrase("menu_titulo_2"),9,-6,20,"rgb(44,146,197)")
            screen.drawText(l.getPhrase("menu_titulo_2"),10,-6,20,"rgb(44,197,197)")
            
            //Botón de jugar
            screen.fillRoundRect(7,-46,74,16, 5,"rgb(227,255,255)")
            screen.drawRoundRect(7,-46,74,16, 5,"rgb(66,197,197)")
            screen.drawText(l.getPhrase("menu_boton"),7,-46,6,"rgb(16,147,147)")
            
            
            
            //Ayuda y créditos
            screen.setAlpha(0.7)
            screen.fillRoundRect(0,-93,376,16, 5,"rgb(0,0,0)")
            screen.setAlpha(1)
            screen.drawText(l.getPhrase("menu_ayuda"),-19,-94,6,"rgb(44,197,197)")
            screen.drawText(l.getPhrase("menu_creditos"),11,-94,6,"rgb(44,197,197)")
    
            //Menú de selección de idioma
            screen.drawText(l.getPhrase("menu_idioma"),124,-80,6,"rgb(227,255,255)")        
            screen.fillRoundRect(104,-92,21,11,4, "#fff")
            screen.fillRoundRect(128,-92,21,11,4,"rgb(227,227,255)")
            screen.fillRoundRect(153,-92,21,11,4,"rgb(255,227,246)")
            screen.drawText(l.getPhrase("menu_espanol"),104,-92,4,"rgb(0,70,70)")
            screen.drawText(l.getPhrase("menu_ingles"),128,-92,4,"rgb(0,70,70)")
            screen.drawText(l.getPhrase("menu_frances"),153,-92,4,"rgb(0,70,70)")

        end
        
  end
  
end