Menu = class
  
  //Pruebas para pintar linas moviendose
  punto = object
    x = 0
    y = 0
    velocity = 2
    angle = 45
  end
  
  volumen = 0
  
  // *****************    
  // CONSTRUCTOR
  // *****************   
  constructor = function()
      
      m = new Mapa
      l = new Language
      global idioma = "ES"
      global volumen = 0

      //Generamos el background lleno de casas para el fondo
      mapa = []
      mapa = m.crearMapaDemo()
      
      //Generamos posiciones aleatorias de personas andando
      personas = []
      
      //Generamos vehículos.
      vehiculos = []
      lineas = []
      
  end

  // ****************
  // INIT
  // ****************
  init = function()
    global.volumen = 0
    global musica = audio.playMusic("musica1",global.volumen,1)	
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
      
        print("X:" + mouse.x + " Y:" + mouse.y  )
      
        // En Jugar
        if mouse.x > -30 and mouse.x < 43 and mouse.y > -45 and mouse.y < -26 then
            print("¡Has hecho clic en JUGAR!")
            musica.stop()
            global.status = "game"
            global.tiempo = 60*10
            audio.playSound("clic1", 0.5, 1)
        end
        
        // Ayuda
        if mouse.x > -30 and mouse.x < 9 and mouse.y > -96 and mouse.y < -90 then
            print("¡Has hecho clic en AYUDA!")
            audio.playSound("clic3", 0.5, 1)
            global.status = "help"
        end
        
        // Créditos
        if mouse.x > -3 and mouse.x < 24 and mouse.y > -96 and mouse.y < -91 then
            print("¡Has hecho clic en CREDITOS!")
            audio.playSound("clic1", 0.5, 1)
            global.status = "credits"
        end
        
        //En idioma español
        if mouse.x > 94 and mouse.x < 112 and mouse.y > -97 and mouse.y < -90 then
            print("Seleccionado español")
            audio.playSound("clic1", 0.5, 1)
            l.setLanguage("ES")
            idioma = "ES"
        end
        
        //En idioma ingles
        if mouse.x > 118 and mouse.x < 136 and mouse.y > -97 and mouse.y < -90 then
            print("Seleccionado ingles")
            audio.playSound("clic1", 0.5, 1)
            l.setLanguage("EN")
            idioma = "EN"
        end
        
        
        //En frances
        if mouse.x > 142 and mouse.x < 161 and mouse.y > -97 and mouse.y < -90 then
            print("Seleccionado frances")
            audio.playSound("clic1", 0.5, 1)
            l.setLanguage("FR")
            idioma = "FR"
        end
        
    end
    
    //Volumen de música en fade 
    if (global.volumen < 1) then
      global.volumen = global.volumen + 0.1
      if (global.volumen > 1) then
        global.volumen = 1
      end
      musica.setVolume(global.volumen)
      //print("Sube volumen" + global.volumen)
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
            screen.fillRoundRect(0,0,400,200, 5,"rgb(198,236,255)")
            screen.setAlpha(1)
    
            //Nombre del juego
            screen.drawTextOutline(l.getPhrase("menu_titulo"),-1,30,20,"rgb(255,255,255)")
            screen.drawText(l.getPhrase("menu_titulo"),0,30,20,"rgb(0,63,93)")
            
            screen.drawTextOutline(l.getPhrase("menu_titulo_2"),7.5,-4,20,"rgb(227,246,255)")
            screen.drawTextOutline(l.getPhrase("menu_titulo_2"),9,-5,20,"rgb(5,68,100)")
            screen.drawTextOutline(l.getPhrase("menu_titulo_2"),10,-6,20,"rgb(5,68,100)")
            screen.drawText(l.getPhrase("menu_titulo_2"),10,-6,20,"rgb(44,197,197)")
            
            
            //Botón de jugar - comenzar
            screen.fillRoundRect(7,-37,76,20, 5,"rgb(1,75,106)")
            screen.fillRoundRect(7,-36,74,16, 4,"rgb(2,189,204)")
            screen.drawText(l.getPhrase("menu_boton"),7,-36,6,"rgb(255,255,255)")
            

            //Color blanco sombra
            screen.setAlpha(0.8)
            screen.fillRoundRect(0,-93,376,20, 5,"rgb(0,62,93)")
            screen.fillRoundRect(0,-83,376,1.5, 5,"rgb(75,215,224)")
            screen.setAlpha(1)            
            
            //Ayuda y créditos
            screen.drawSprite("icon_help",-42,-92,8,8)
            screen.drawText(l.getPhrase("menu_ayuda"),-25,-92,6,"rgb(122,234,240)")
            screen.drawSprite("icon_info",-3,-92,8,8)
            screen.drawText(l.getPhrase("menu_creditos"),18,-92,6,"rgb(122,234,240)")
    
            //Menú de selección de idioma
            //screen.drawText(l.getPhrase("menu_idioma"),124,-80,6,"rgb(227,255,255)")        
            
            if (idioma == "ES") then
              screen.drawRoundRect(100,-92,26,12,4.4, "rgb(57,255,255)")
              screen.fillRoundRect(100,-92,25,11,4, "#fff")
              screen.drawText(l.getPhrase("menu_espanol"),100,-92,4,"rgb(0,70,70)")
            else
              screen.fillRoundRect(100,-92,25,11,4, "#fff")
              screen.drawText(l.getPhrase("menu_espanol"),100,-92,4,"rgb(0,70,70)")
            end
            
            if (idioma == "EN") then  
              screen.drawRoundRect(129,-92,26,12,4.4, "rgb(57,255,255)")
              screen.fillRoundRect(129,-92,25,11,4,"#fff")
              screen.drawText(l.getPhrase("menu_ingles"),129,-92,4,"rgb(0,70,70)")
            else
              screen.fillRoundRect(129,-92,25,11,4,"#fff")
              screen.drawText(l.getPhrase("menu_ingles"),129,-92,4,"rgb(0,70,70)")              
            end
            
            if (idioma == "FR") then              
              screen.drawRoundRect(157,-92,26,12,4.4,"rgb(57,255,255)")
              screen.fillRoundRect(157,-92,25,11,4,"#fff")
              screen.drawText(l.getPhrase("menu_frances"),157,-92,4,"rgb(0,70,70)")
            else
              screen.fillRoundRect(157,-92,25,11,4,"#fff")
              screen.drawText(l.getPhrase("menu_frances"),157,-92,4,"rgb(0,70,70)")              
            end
        end
        
  end
  
    
  animarLinea = function(punto)
    radianes = punto.angulo * PI / 180
    punto.y = punto.x + punto.velocity * cos(radianes)
    punto.y = punto.y + punto.velocity * sin(radianes)
  end
  
  getIdioma = function()
    return idioma
  end
  
end