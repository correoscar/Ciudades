Game = class
  

  // ****************
  // CONSTRUCTOR
  // ****************
  constructor = function()
  
    //Objetos
    l = new Language
    m = new Mapa
    s = new Submenu
    f = new Final
    t = new Telemetria
    
    marcador = new Marcador
    noti = new Notification
    finished = false
    finished_init = false
    idioma = "ES"
    
    //Fuente
    screen.loadFont("MisterPixel")
    
    
    //Variables generales
    global movilidad = 0
    global mambiente = 0
    global bienestar = 0
    global recursos = 0
    global topPuntos = 30
    
    //Tiempo
    tiempo = 6*60
    tiempo_restante = 15
    edificio_seleccionado = -1
    conseguido = false
    
    //Notificaciones
    notificacion_texto = ""
    notificacion_persona = 0
    
    final_iniciado = false
    
    //Panel casas
    global pagina_actual = 1
    max_pagina = 5
    _x = -163
    _y = 38
    dibujo = 1

    //Categorias
    categories = ["Viviendas","Servicios_publicos","Empresas", "Cultura_y_ocio", "Movilidad", "Espacios_verdes"]
    
    //Construcciones
    global buildings = [
    // Viviendas
    new Building("1", "Viviendas", "Unifamiliar","", -1, -1, 2, -2),
    new Building("2", "Viviendas", "Apartamentos","", 0, 0, 2, -1),
    new Building("3", "Viviendas", "Residencial","", 0, 1, 2, -1),
    new Building("4", "Viviendas", "Bloque viviendas","", 1, 0, 2, -1),
    new Building("5", "Viviendas", "Gran bloque v.","", 1, -1, 2, -2),
    new Building("6", "Viviendas", "Residencia","", 0, 0, 3, -1),
    new Building("7", "Viviendas", "Hotel","", -1, -1, 1, -2),
    new Building("8", "Viviendas", "Gran Hotel","", -2, -2, 1, -3),
    
    // Servicios públicos
    new Building("9", "Servicios_publicos", "Bomberos","", 0, 1, 2, -1),
    new Building("10", "Servicios_publicos", "Policía","", 0, 0, 2, -1),
    new Building("11", "Servicios_publicos", "Colegio","", 0, 0, 3, -1),
    new Building("12", "Servicios_publicos", "Universidad","", -1, 0, 3, -1),
    new Building("13", "Servicios_publicos", "C. de salud","", 0, 0, 3, -1),
    new Building("14", "Servicios_publicos", "Hospital","", -1, 0, 3, -2),
    new Building("15", "Servicios_publicos", "Reciclaje","", 0, 2, 0, 3),
    new Building("16", "Servicios_publicos", "Depuradora","", 0, 3, -1, 3),
    
    // Empresas
    new Building("17", "Empresas", "Fábrica","", -2, -3, 2, -2),
    new Building("18", "Empresas", "Centro logístico","", -3, -2, 1, -1),
    new Building("19", "Empresas", "Oficinas","", -1, 0, 2, -1),
    new Building("20", "Empresas", "Planta solar","", 0, 2, 0, 3),
    new Building("21", "Empresas", "Parque eólico","", 0, 2, -1, 3),
    new Building("22", "Empresas", "Centro de datos","", 0, -1, 1, -3),
    new Building("23", "Empresas", "Pequeño comercio","", 1, 0, 2, 0),
    new Building("24", "Empresas", "Centro comercial","", -2, -1, 2, -1),
    
    // Cultura y ocio
    new Building("25", "Cultura_y_ocio", "Museo","", 0, 0, 2, -1),
    new Building("26", "Cultura_y_ocio", "Cine","", 0, 0, 2, -1),
    new Building("27", "Cultura_y_ocio", "Galería de arte","", 0, 0, 2, 0),
    new Building("28", "Cultura_y_ocio", "Teatro","", 0, 0, 2, -1),
    new Building("29", "Cultura_y_ocio", "Biblioteca","", 0, 0, 2, 0),
    new Building("30", "Cultura_y_ocio", "Centro cultural","", 0, 0, 2, 0),
    new Building("31", "Cultura_y_ocio", "Auditorio","", -1, 0, 2, -1),
    new Building("32", "Cultura_y_ocio", "Sala de conciertos","", -1, -1, 2, -1),
    
    // Movilidad
    new Building("33", "Movilidad", "Estación de tren","", 3, 1, 1, -1),
    new Building("34", "Movilidad", "Parking","", 1, -2, 0, -1),
    new Building("35", "Movilidad", "E. autobuses","", 2, 0, 1, -1),
    new Building("36", "Movilidad", "Intercambiadores","", 3, 1, 1, -2),
    new Building("37", "Movilidad", "E. bicicletas","", 2, 2, 1, 0),
    new Building("38", "Movilidad", "Car sharing","", 1, 1, 0, 1),
    new Building("39", "Movilidad", "Aeropuerto","", 2, -3, 1, -3),
    new Building("40", "Movilidad", "E. de metro","", 3, 1, 1, -2),
    
    // Espacios verdes y deportivos
    new Building("41", "Espacios_verdes", "Jardines","", 0, 1, 1, -1),
    new Building("42", "Espacios_verdes", "Parques","", 0, 2, 2, 0),
    new Building("43", "Espacios_verdes", "Zonas deportivas","", 0, 0, 2, 0),
    new Building("44", "Espacios_verdes", "Estadios","", -2, -1, 2, -2),
    new Building("45", "Espacios_verdes", "Bosques urbanos","", 0, 3, 1, 1),
    new Building("46", "Espacios_verdes", "Piscinas","", 0, 0, 2, -2),
    new Building("47", "Espacios_verdes", "Huertos urbanos","", 0, 2, 1, 2),
    new Building("48", "Espacios_verdes", "Polideportivos","", 0, 0, 2, -1)
    ]
    
    
    //Limpiamos pantalla la primera vez.
    screen.clear
  
  end
  
  // ****************
  // INIT
  // ****************
  init = function(idioma)

    //Mapa
    mapa = []
    mapa = m.crearMapa()
    print("Creando mapa")

    //Musica    
    musica = audio.playMusic("musica2", 1, 1)	
    
    //Tiempo
    tiempo = 6*60
    tiempo_restante = 15
    tiempo_notificacion = 6
    
    //Idioma
    l.setLanguage(idioma)
    print("Inicio de partido con idioma " + idioma)
    
    //Marcadores
    global movilidad = 0
    global mambiente = 0
    global bienestar = 0
    global recursos = 0
    
    //Panel casas
    pagina_actual = 1
    max_pagina = 5
    _x = -163
    _y = 38
    dibujo = 1
    final_iniciado = false
    
    //Submenu
    s.cerrarSubmenu()
    edificio_seleccionado = 0
    
    //Final del juego
    finished = false
    
    //Notificaciones
    this.idioma = idioma
    noti.init(idioma)
    
  end

  
  
  // ****************
  // UPDATE
  // ****************
  updateGame = function()
    
    //Actualizando tiempo
    tiempo -= 1/60
    
    //Actualizando del tiempo si ha finalizado
    if (finished) then
      tiempo_restante-= 1/60
    end
    
    //Con táctil
    if (touch.press or mouse.press) and (debugState == "on") then
      //global.status = "game"
      //print("X:" + mouse.x + " Y:" + mouse.y  )
      //print(status)
    end
    
    //Con ratón
    if mouse.press then
        
        local pasa = false
      
        // Salir
        if mouse.x > 143 and mouse.x < 170 and mouse.y > -94 and mouse.y < -84 then
            print("¡Has hecho clic en SALIR!")
            global.status = "menu"
            musica.stop()
            pasa = true
            s.cerrarSubmenu()
        end
        
        //Flechas del menu izquierda y derecha.
        if (spriteHit( mouse.x, mouse.y, "flecha_izq") and finished==false) then
          print("Izquierda")
          if (pagina_actual > 1) then
            pagina_actual = pagina_actual - 1
            audio.playSound("clic1",0.4,0.6)
          end
          s.cerrarSubmenu()
          pasa = true
        end
        
        if (spriteHit(mouse.x, mouse.y, "flecha_der") and finished==false) then
          print("Derecha")
          if (pagina_actual < 6) then
            pagina_actual = pagina_actual + 1
            audio.playSound("clic1",0.4,0.6)
          end
          s.cerrarSubmenu()
          pasa = true
        end
        
        //Elementos del menu de seleccion de edificio
        if (finished==false) then
          for i=1 to buildings.length by 1
            //Vamos a limitar la posición donde se localiza un edificio, sino nos abre el menú con
            // los edificios del tablero.
            if (mouse.x > -173.59375 and mouse.x < -128.59375) and (mouse.y > -54.6875 and mouse.y < 54.6875) then
              //print ("*** Posicion X:" + mouse.x + ", Posocion y:" + mouse.y)
              if (spriteHit(mouse.x, mouse.y, "" + i)) then
                if (i > -1) then
                  
                  nombreVar = buildings[i-1].nombre.toLowerCase().replace(" ","_").replace(" ","_").replace(".","").replace("á","a").replace("é","e").replace("í","i").replace("ó","o").replace("ú","u").replace("ñ","n")
                  edificio = l.getPhrase("" + nombreVar)
                  descripcion = l.getPhrase(nombreVar + "_detalle")
                  valor_movilidad = buildings[i-1].movilidad
                  valor_mAmbiente = buildings[i-1].ambiental
                  valor_bienestar = buildings[i-1].bienestar
                  valor_recursos = buildings[i-1].recursos
    
                  s.abrirSubmenu(edificio, descripcion ,i-1, valor_movilidad,  valor_mAmbiente, valor_bienestar, valor_recursos)
                  audio.playSound("clic1",0.8,0.8)
                  edificio_seleccionado = i
                  pasa = true
                  break
                end
              end    
            end
          end
        
        
          //Ahora que zona de la ciudad ha seleccionado
          if (spriteHit(mouse.x, mouse.y, "" + 0) and edificio_seleccionado > 0 and pasa==false) then
            print("Ratón en posición x:" + mouse.x + ", y:"+ mouse.y)
            print("Clic en mapa: " + ", edificio seleccionado: " + edificio_seleccionado)
            credit = m.colocarEdificio(mouse.x, mouse.y, edificio_seleccionado, buildings[edificio_seleccionado-1])
            sumarPuntos(credit)
            print("Puntos actualizados // Movilidad: " + movilidad + ", M. ambiente: "+ mambiente  + ", Bienestar: " + bienestar  + " Recursos: " + recursos)
          end
        end
    end
            
    //Revisando si ha terminado el juego
    if (finished == false) then
      if (movilidad >= topPuntos and mambiente >= topPuntos and bienestar >= topPuntos and recursos >= topPuntos)  then
          //Objetivo cumplido o tiempo terminado
          f.init(movilidad, mambiente, bienestar, recursos, tiempo, true, idioma)
          t.saveResults(tiempo, 1)
          print("Iniciado final con idioma: " + idioma + " desde game")
          finished = true
          conseguido = true
      elsif (tiempo <= 0) then
          //Objetivo no cumplido
          f.init(movilidad, mambiente, bienestar, recursos, tiempo, false, idioma)
          t.saveResults(tiempo, 0)
          finished = true
          conseguido = false
          print("Iniciado final con idioma: " + idioma + " desde game")
      end
    end      
    
      
    // Si el juego ha terminado actualizamos posición confetis.
    if (finished==true and conseguido == true) then
        //print("Actualizando posicion de los cofetis")
        f.update()
    end
    
    //Actualizando el menu extra
    //PANEL EXTRA
    if (s.sub_estado == "abriendo" or s.sub_estado == "cerrando" or s.sub_estado == "ok" ) then
        s.update()
    end

    //RELOJ
    if (finished == false) then
      total = ceil(tiempo)
      minutes = floor(total / 60)
      seconds = total % 60
      if (minutes.toString().length == 1) then
        minutes = "0" + minutes
      end
          
      if (seconds.toString().length == 1) then
        seconds = "0" + seconds
      end
    end
    
    //RELOJ DE SALIDA
    if (finished == true and tiempo_restante <= 0) then
      global.status = "menu"
      musica.stop()
      pasa = true
      s.cerrarSubmenu()
    end
    
    //Notifications
    if (finished == false) then
      if ceil(tiempo) == 60*tiempo_notificacion then
        noti.actualizaInfo(movilidad, mambiente, bienestar, recursos, topPuntos)
        tiempo_notificacion = tiempo_notificacion - 1
        print("Noti enciende")
      elsif ceil(tiempo) == 60*tiempo_notificacion + 50 then
        noti.apaga()
        //print("Noti apaga")
      end
    end
    
  end
  
  
  // ****************
  // DRAW
  // ****************
  drawGame = function()
    
        screen.clear() 
        
        //Marcando la fuente
        screen.setFont("MisterPixel")
        
        //Mapa
        //print (mapa[10][10])
        m.drawMap(mapa)        
        
    
        //TITULO
        screen.setLineWidth(1)
        screen.drawTextOutline(l.getPhrase("menu_titulo"),-152,91,7,"rgb(170,227,255)")
        screen.drawText(l.getPhrase("menu_titulo"),-152,91,7,"rgb(0,70,105)")
        screen.setLineWidth(3)
        screen.drawTextOutline(l.getPhrase("menu_titulo_2"),-140,80,9,"rgb(0,131,197)")
        screen.drawText(l.getPhrase("menu_titulo_2"),-140,80,9,"rgb(227,255,255)")
        screen.setLineWidth(2)

        //RELOJ
        screen.fillRoundRect(151,85,50,20,4,"rgb(227,255,255)")
        screen.drawRoundRect(151,85,50,20,4,"rgb(44,146,197)")
        screen.drawText( minutes + ":" + seconds,152,86,10,"rgb(0,2,2)")



        //Panel de marcadores
        screen.fillRoundRect(151,36,50,62,4,"rgb(227,255,255)")
        screen.drawRoundRect(151,36,50,62,4,"rgb(44,146,197)")
        
        screen.drawText(l.getPhrase("movilidad"),140,60,3.5,"rgb(58,89,105)")
        screen.fillRoundRect(150,53, 42,5,3,"rgb(198,236,255)")
        temp_movilidad = (movilidad / topPuntos) * 41 // 0% = 0 -- 100% = 41 
        barra_movilidad = 130 + temp_movilidad / 2
        screen.fillRoundRect(barra_movilidad,53, temp_movilidad,5,3,"rgb(57,189,255)")
        screen.drawRoundRect(150,53,42 ,6,4,"rgb(16,103,147)")

        temp_bienestar = (mambiente / topPuntos) * 41 // 0% = 0 -- 100% = 41 
        barra_bienestar = 130 + temp_bienestar / 2
        screen.fillRoundRect(150,38, 42,5,3,"rgb(227,255,236)")
        screen.drawText(l.getPhrase("ambiente"),147,44,3.5,"rgb(58,105,105)")
        screen.fillRoundRect(barra_bienestar,38,temp_bienestar,5,3,"rgb(179,255,28)")
        screen.drawRoundRect(150,38,42,6,4,"rgb(109,147,33)")
          
        temp_ambiente = (bienestar / topPuntos) * 41 // 0% = 0 -- 100% = 41 
        barra_ambiente = 130 + temp_ambiente / 2          
        screen.fillRoundRect(150,24, 42,5,3,"rgb(255,227,227)")
        screen.drawText(l.getPhrase("bienestar"),140,30,3.5,"rgb(58,105,105)")
        screen.fillRoundRect(barra_ambiente,24,temp_ambiente,5,3,"rgb(255,28,28)")
        screen.drawRoundRect(150,24,42,6,4,"rgb(147,16,16)")
          
        temp_recursos = (recursos / topPuntos) * 41 // 0% = 0 -- 100% = 41 
        barra_recursos = 130 + temp_recursos / 2          
        screen.fillRoundRect(150,11, 42,5,3,"rgb(255,246,227)")
        screen.drawText(l.getPhrase("recursos"),140,17,3.5,"rgb(58,105,105)")
        screen.fillRoundRect(barra_recursos,11,temp_recursos,5,3,"rgb(255,189,57)")         
        screen.drawRoundRect(150,11,42,6,4,"rgb(147,109,33)")
        
        
        
        //Panel de selección de casa
        screen.fillRoundRect(-151,0,48,136, 5,"rgb(198,236,255)")
        screen.fillRoundRect(-151,61,48,12, 1,"rgb(22,138,197)")
        screen.drawRoundRect(-151,0,48,136, 5,"rgb(44,146,197)")
        
        screen.drawText("" + l.getPhrase(categories[pagina_actual - 1]),-151,61,4,"rgb(227,255,255)")
        _x = -163
        _y = 48
        for build in buildings
          if (build.categoria == categories[pagina_actual - 1]) then
            screen.drawSprite("" + build.id,_x,_y,25,25)
            //print("***" + build.nombre)
            nombreVar = build.nombre.toLowerCase().replace(" ","_").replace(" ","_").replace(".","").replace("á","a").replace("é","e").replace("í","i").replace("ó","o").replace("ú","u").replace("ñ","n")
            edificio = l.getPhrase("" + nombreVar)
            screen.drawText( edificio,_x,_y - 15,2,"rgb(5,43,43)")
            _x = _x + 24
            if (_x > -129) then
              _x = -163      
              _y = _y - 28
            end
          else
            //print(build.id + ": " + build.categoria + ": " + categories[pagina_actual - 1] + ":" + build.dibujo)
          end
        end
                
        if (pagina_actual == 1) then
          screen.fillRound(-159,-60,3.5,3.5,"rgb(0,98,147)")
        elsif (pagina_actual == 2) then
          screen.fillRound(-156,-60,3.5,3.5,"rgb(0,98,147)")
        elsif (pagina_actual == 3) then
          screen.fillRound(-153,-60,3.5,3.5,"rgb(0,98,147)")
        elsif (pagina_actual == 4) then
          screen.fillRound(-150,-60,3.5,3.5,"rgb(0,98,147)")
        elsif (pagina_actual == 5) then
          screen.fillRound(-147,-60,3.5,3.5,"rgb(0,98,147)")
        elsif (pagina_actual == 6) then
          screen.fillRound(-144,-60,3.5,3.5,"rgb(0,98,147)")
        end
        
        screen.fillRound(-159,-60,2,2,"rgb(153,182,197)")
        screen.fillRound(-156,-60,2,2,"rgb(153,182,197)")
        screen.fillRound(-153,-60,2,2,"rgb(153,182,197)")
        screen.fillRound(-150,-60,2,2,"rgb(153,182,197)")
        screen.fillRound(-147,-60,2,2,"rgb(153,182,197)")
        screen.fillRound(-144,-60,2,2,"rgb(153,182,197)")
        

        //PANEL EXTRA
        if (s.sub_estado == "abriendo" or s.sub_estado == "cerrando" or s.sub_estado == "ok" ) then
          s.draw()
        end
        
        //FLECHAS
        if (pagina_actual <= 1) then
          screen.setAlpha(0.5)
        end
        screen.drawSprite("flecha_izq",-166,-60,10,10)
        screen.setAlpha(1)

        if (pagina_actual >= 6) then
          screen.setAlpha(0.5)
        end
        screen.drawSprite("flecha_der",-137,-60,10,10)
        screen.setAlpha(1)
        
        //Panel de notificaciones
        if (noti.persona > 0) then
          noti.draw()
        end
        
        //Mostrando pantalla de final del juego
        if (finished) then
          f.draw()
        end
    
        //Botón de salir
        if (finished) then
          screen.fillRoundRect(158,-89,29,12, 5,"rgb(227,255,255)")
          screen.drawRoundRect(158,-89,29,12, 5,"rgb(44,146,197)")
          screen.drawText(l.getPhrase("boton_salir") + " [" + floor(tiempo_restante) + "]",159,-89,5,"rgb(16,147,147)")
        else
          screen.fillRoundRect(158,-89,29,12, 5,"rgb(227,255,255)")
          screen.drawRoundRect(158,-89,29,12, 5,"rgb(44,146,197)")
          screen.drawText(l.getPhrase("boton_salir"),159,-89,5,"rgb(16,147,147)")
        end
  end
  
  //Suma los puntos al global
  sumarPuntos = function(credit)
    
    /*
    print("*** SUMANDO VALORES ***")
    print(credit.movilidad)
    print(credit.ambiental)
    print(credit.bienestar)
    print(credit.recursos)
    */
    
    movilidad = movilidad + credit.movilidad
    if (movilidad > topPuntos) then
      movilidad = topPuntos
    end
    if (movilidad < 0) then
      movilidad = 0
    end
    
    mambiente = mambiente + credit.ambiental
    if (mambiente > topPuntos) then
      mambiente = topPuntos
    end
    if (mambiente < 0) then
      mambiente = 0
    end
    
    bienestar = bienestar + credit.bienestar
    if (bienestar > topPuntos) then
      bienestar = topPuntos
    end
    if (bienestar < 0) then
      bienestar = 0
    end
    
    recursos = recursos + credit.recursos
    if (recursos > topPuntos) then
      recursos = topPuntos
    end
    if (recursos < 0) then
      recursos = 0
    end
    
  end
  
  
end