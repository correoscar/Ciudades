Mapa = class
  
    
    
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
  
  
    //Dibujar el mapa
    /*
    drawMap = function(mapa)
          tile_x = -190
          tile_y = 110
          for x=0 to 36
            
            if (x % 2) == 0 then
              tile_x = -180
            else
              tile_x = -192
            end
          
            for y=0 to 16
                
                //screen.drawSprite("grass",tile_x,tile_y,30,30)
                sprite = "" + mapa[x][y]
                //print("Sprite: x: " + x + ", y:" + y + ", " + mapa[x][y])
                screen.drawSprite(sprite,tile_x,tile_y,30,30)
                tile_x = tile_x + 24
            end
            
            tile_y = tile_y - 6
          
          end
    end
    */
    
    // Dibujar el mapa isométrico escalonado
    drawMap = function(mapa)
      local ANCHO_PASO = 24
      local ALTO_PASO = 6
      local ORIGEN_X = -192
      local ORIGEN_Y = 110
    
      for fila = 0 to mapa.length - 1
        local desfase = 0
        if fila % 2 == 0 then desfase = 12 end
    
        for col = 0 to mapa[fila].length - 1
          local px = ORIGEN_X + desfase + col * ANCHO_PASO
          local py = ORIGEN_Y - fila * ALTO_PASO
          screen.drawSprite("" + mapa[fila][col], px, py, 30, 30)
        end
      end
    end    

  
  end