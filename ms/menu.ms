Menu = class
  
  
  punto = object
    x = 0
    y = 0
    velocity = 2
    angle = 45
  end
  
  constructor = function()
      l = new Language

      //Generamos el background lleno de casas para el fondo
      mapa = []
      crearMapa()
      
      //Generamos posiciones aleatorias de personas andando
      personas = []
      
      //Generamos vehículos.
      vehiculos = []
      
      lineas = []
      
  end
  
  
  //Crear mapa aleatorio
  crearMapa = function()
    i = 0
    for fila = 1 to 35
      mapa[fila] = []
      for columna = 1 to 14
            //Metemos aleatoriamente un edificio entre 1 y 10.
            //mapa[fila][columna] = random.nextInt(10)
            mapa[fila][columna] = random.nextInt(14)
            print("Mapa: (x: " + fila + " y: " + columna + "): " + mapa[fila][columna])
            i=i+1
            
            //Reseteamos el numero de edificio
            if i > 10 then
              i = 1
            end
      end
    end
  end
  
  
  animarLinea = function(punto)
    radianes = punto.angulo * PI / 180
    punto.y = punto.x + punto.velocity * cos(radianes)
    punto.y = punto.y + punto.velocity * sin(radianes)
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
        if mouse.x > -40 and mouse.x < 40 and mouse.y > -15 and mouse.y < 15 then
            print("¡Has hecho clic en JUGAR!")
            global.status = "game"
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
        
        //Lanzamos un borrado de pantalla
        screen.clear()
        
    end
    
    
  end
  
  // *****************    
  // DRAW
  // ***************** 
  drawMenu = function()
    
        //Marcando la fuente utilizada
        screen.setFont("MisterPixel")
        screen.setColor("#fff")
        screen.fillRect(0,0,377,248,267)

        if screen.isFontReady("MisterPixel") then
          
          
        //Mostrando el mapa de juego en modo demo.
        tile_x = -180
        tile_y = 100
        
        for x=0 to 35
          
          if (x % 2) == 0 then
            tile_x = -180
          else
            tile_x = -192
          end
        
        
          for y=0 to 14
              
              //screen.drawSprite("grass",tile_x,tile_y,30,30)
              sprite = "" + mapa[x][y]
              //print("Sprite: x: " + x + ", y:" + y + ", " + mapa[x][y])
              screen.drawSprite(sprite,tile_x,tile_y,30,30)
              tile_x = tile_x + 24
          end
          
          tile_y = tile_y - 6
        
        end


        //Fondo
        screen.setAlpha(0.8)
        screen.fillRoundRect(0,0,400,200, 5,"rgb(255,255,255)")
        screen.setAlpha(1)

        //Nombre del juego
        screen.drawTextOutline(l.getPhrase("menu_titulo"),-1,30,20,"rgb(44,146,197)")
        screen.drawText(l.getPhrase("menu_titulo"),0,30,20,"rgb(44,197,197)")
        
        screen.drawTextOutline(l.getPhrase("menu_titulo_2"),9,-6,20,"rgb(44,146,197)")
        screen.drawText(l.getPhrase("menu_titulo_2"),10,-6,20,"rgb(44,197,197)")
        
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
        
        
        
        end
        
  end
  
end