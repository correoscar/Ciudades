ESCALA = 0.8
    
Mapa = class
  
    ANCHO_PASO = 48 * ESCALA
    ALTO_PASO = 12 * ESCALA
    ORIGEN_X = -270 * ESCALA
    ORIGEN_Y = 150 * ESCALA
    AJUSTE_X = -1.4 * ESCALA
    AJUSTE_Y = -8.4 * ESCALA
    TAM_SPRITE = 60 * ESCALA
    
    //Crear mapa aleatorio
    crearMapaDemo = function()
      
      mapa = []

      i = 0
      for fila = 1 to 36
        mapa[fila] = []
        for columna = 1 to 16
              //Metemos aleatoriamente un edificio entre 1 y 10.
              //mapa[fila][columna] = random.nextInt(10)
              mapa[fila][columna] = random.nextInt(48)
              print("Mapa: (x: " + fila + " y: " + columna + "): " + mapa[fila][columna])
              i=i+1
              
              //Reseteamos el numero de edificio
              if i > 10 then
                i = 1
              end
        end
      end

      return mapa
    end
    
  
    //Crear mapa juego
    crearMapa = function()
      
      mapa = []
      
      i = 0
      for fila = 1 to 36
        mapa[fila] = []
        for columna = 1 to 16
              mapa[fila][columna] = 0
              print("Mapa: (x: " + fila + " y: " + columna + "): " + mapa[fila][columna])
              i=i+1
              
              //Reseteamos el numero de edificio
              if i > 10 then
                i = 1
              end
        end
      end
      
      //Creando rio
      mapa[1][6] = 100
      mapa[2][6] = 100
      mapa[3][7] = 100
      mapa[4][7] = 100
      mapa[4][6] = 113
      mapa[5][7] = 100
      mapa[6][6] = 100
      mapa[7][6] = 108
      mapa[7][7] = 114
      mapa[8][6] = 100
      mapa[9][7] = 100
      mapa[10][6] = 113
      mapa[10][7] = 100
      mapa[11][7] = 100
      mapa[11][8] = 114
      mapa[12][7] = 100
      mapa[13][8] = 100
      mapa[14][8] = 100
      mapa[15][9] = 114
      mapa[16][8] = 100
      mapa[16][8] = 100
      mapa[17][8] = 113
      mapa[18][8] = 100
      mapa[19][9] = 114
      mapa[19][8] = 100
      mapa[20][8] = 100
      mapa[21][8] = 100
      mapa[22][7] = 100
      mapa[22][8] = 114
      mapa[23][8] = 100
      mapa[24][8] = 100
      mapa[24][7] = 113      
      mapa[25][8] = 100
      mapa[26][7] = 100
      mapa[27][8] = 100
      mapa[28][7] = 113
      mapa[28][8] = 100
      mapa[29][8] = 100
      mapa[30][7] = 100
      mapa[31][7] = 100
      mapa[32][6] = 100
      mapa[33][6] = 100
      mapa[33][7] = 114
      mapa[34][6] = 100
      mapa[35][7] = 100
      
      //Mobility
      mapa[15][8] = 201
      mapa[16][8] = 202
      mapa[17][9] = 203
      
      return mapa
    end
  
  
    // Dibujar el mapa isométrico escalonado
    drawMap = function(mapa)

      for fila = 1 to mapa.length - 1
        local desfase = 0
        if fila % 2 == 0 then desfase = ANCHO_PASO/2 end
    
        for col = 1 to mapa[fila].length - 1
          local px = ORIGEN_X + desfase + col * ANCHO_PASO
          local py = ORIGEN_Y - fila * ALTO_PASO
          //screen.drawSprite("" + mapa[fila][col], px, py, 30, 30)
          screen.drawSprite("" + mapa[fila][col], px, py, TAM_SPRITE, TAM_SPRITE)
        end
      end
    end    
    
  // Coloca el edificio en la zona pulsada siempre que sea 0
  colocarEdificio = function(x, y, edificio, build)

    print("Llega a colocalEdificio")

    //print("Llega a colocar " + x + ", " + y)
    //print("Buscando entre x:" + (x - ANCHO_PASO/2)  + ", " + (x + ANCHO_PASO/2))
    //print("               y:" + (y - ALTO_PASO/2)  + ", " + (y + ALTO_PASO/2))
    
    print("Build: " + build.id)
    print("Categoría: " + build.categoria)
    print("Nombre: " + build.nombre)
    print("Descripcion: " + build.descripcion)
    print("Movilidad: " + build.movilidad)
    print("Ambiental: " + build.ambiental)
    print("Bienestar: " + build.bienestar)
    print("Recursos: " + build.recursos)          
    
    c = new Credits
    c.movilidad = build.movilidad
    c.ambiental = build.ambiental
    c.bienestar = build.bienestar
    c.recursos = build.recursos

    //Buscando posición
    for fila = 1 to mapa.length - 1
      local desfase = 0
      if fila % 2 == 0 then desfase = ANCHO_PASO/2 end
  
      for col = 1 to mapa[fila].length - 1
        local px = ORIGEN_X + desfase + col * ANCHO_PASO + AJUSTE_X
        local py = ORIGEN_Y - fila * ALTO_PASO + AJUSTE_Y
  
        //if ((x >= (px - ANCHO_PASO/2) and x <= (px + ANCHO_PASO/2)) and (y >= (py - ALTO_PASO/2) and y <= (py + ALTO_PASO/2))) then
        if (abs(x - px) / (ANCHO_PASO/2) + abs(y - py) / ALTO_PASO <= 1) then //Mejorando para forma de rombo.
          print("Localizado en fila:" + fila + ",col: " + col)
          if mapa[fila][col] == 0 then
            mapa[fila][col] = edificio
          end
          
          //Sumando puntos
          print("Puntos actuales // Movilidad: " + build.movilidad + ", M ambiente: "+ build.ambiental  + ", Bienestar: " + build.bienestar  + " Recursos: " + build.recursos)

          return c
        end
      end
    end
    
 
  
    print("No hay casilla en esa posición")
    return 0
  end
      
  
  
end