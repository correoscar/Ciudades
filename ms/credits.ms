Credits = class
  
  // ****************
  // CONSTRUCTOR
  // ****************
  constructor = function()
    print("Llega a credits")
  
    //Cargar fuentes  
    screen.loadFont("MisterPixel")
    screen.setColor("#fff")
    l = new Language
    //Limpiamos pantalla
    screen.clear
    
    //Obtenemos texto 
    titulo = l.getPhrase("creditos_titulo")
    texto = l.getPhrase("creditos_texto")

  end
  
  // ****************
  // UPDATE
  // ****************
  updateCredits = function()
    
    //Para táctil
    if (touch.press or mouse.press) and (debugState == "on") then
      //global.status = "game"
      print("X:" + mouse.x + " Y:" + mouse.y  )
      print(status)
    end
    
    //Con ratón
    if mouse.press then
        // En volver
        if mouse.x > 97 and mouse.x < 173 and mouse.y > -97 and mouse.y < -81 then
            global.status = "menu"
            audio.playSound("clic3", 0.5, 1)
        end
    end
    
  end
  
  // ****************
  // DRAW
  // ****************
  drawCredits = function()
    
    screen.clear()
    
    screen.fillRect(0,0,682,366,"rgb(227,255,255)")
    screen.fillRect(0,0,341,183,"rgb(2,2,2)")
    screen.drawRect(0,0,341,183,"rgb(2,189,204)")
    
    screen.setFont("MisterPixel")
    screen.setLineWidth(4)
    screen.drawTextOutline(l.getPhrase("menu_creditos"),0,90,14,"rgb(2,2,2)")
    screen.drawText(l.getPhrase("menu_creditos"),0,90,14,"rgb(44,197,197)")
    
    //Vamos recortando el texto largo de las instrucciones
    screen.setDrawAnchor(-1, 1)
    lineas = dividirTexto(texto, 340, 6)
    for i = 0 to lineas.length - 1
      screen.drawText(lineas[i],-150,63 - (i * 10), 5, "#FFFFFF")
    end
    screen.setDrawAnchor(0,0)
    
    //Dibujar cuadro de volver
    screen.fillRoundRect(135,-89,76,20, 5,"rgb(1,75,106)")
    screen.fillRoundRect(135,-89,74,16, 4,"rgb(2,189,204)")    
    screen.drawText("< " + l.getPhrase("boton_volver"), 135,-89,6,"#fff")
    
  end
  
  // *********************************************************************
  // setLanguage
  // Permite ajustar el idioma y obtener las variables de titulo y texto
  // *********************************************************************
  setLanguage = function(idioma)
    l.setLanguage(idioma)
    titulo = l.getPhrase("creditos_titulo")
    texto = l.getPhrase("creditos_texto")
  end


  // ******************************************************************
  // dividirTexto
  // Permite dividir un texto en lineas dependiendo de los parámetros
  // texto: string a dividir
  // anchoMaximo: número máximo de caracteres por línea
  // tamano: tamaño de la fuente utilizada.
  // ******************************************************************
  dividirTexto = function(texto, anchoMaximo, tamano)
    local salto = "#"
    local lineas = []
  
    // Cada trozo entre "#" es un párrafo que empieza en línea nueva
    for parrafo in texto.split(salto)
      local linea = ""
  
      for palabra in parrafo.split(" ")
        if palabra != "" then            // ignora espacios dobles
          local prueba = palabra
          if linea != "" then
            prueba = linea + " " + palabra
          end
  
          if screen.textWidth(prueba, tamano) > anchoMaximo and linea != "" then
            lineas.push(linea)
            linea = palabra
          else
            linea = prueba
          end
        end
      end
  
      lineas.push(linea)   // también guarda líneas vacías ("##" = línea en blanco)
    end
  
    return lineas
  end


  
end