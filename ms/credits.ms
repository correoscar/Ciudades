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
        if mouse.x > -41 and mouse.x < 41 and mouse.y > -95 and mouse.y < -81 then
            global.status = "menu"
        end
    end
    
  end
  
  // ****************
  // DRAW
  // ****************
  drawCredits = function()
    
    screen.setFont("MisterPixel")
    screen.drawText(titulo,9,87,20,"rgb(44,146,197)")
    
    //Vamos recortando el texto largo de las instrucciones

    lineas = dividirTexto(texto, 300, 6)
    for i = 0 to lineas.length - 1
      screen.drawText(lineas[i],7,63 - i * 10, 6, "#FFFFFF")
    end
    
    //Dibujar cuadro de volver
    screen.drawRoundRect(0,-89,85,16,4,"rgb(65,120,147)")
    screen.drawText("< VOLVER", 0,-89,10,"#fff")

  end


  // ****************
  // dividirTexto
  // ****************
  dividirTexto = function(texto, anchoMaximo, tamano)
    
    palabras = texto.split(" ") //diviendo por el caracter espacio en blanco
    lineas = [] //vector donde guardamos las lineas
    linea = ""  //linea de texto cortada.
  
    for palabra in palabras
      if linea == "" then
        prueba = palabra
      else
        prueba = linea + " " + palabra
      end
  
      //Una vez comprobada la longitud se mete en el vector
      if screen.textWidth(prueba, tamano) > anchoMaximo and linea != "" then
        lineas.push(linea)
        linea = palabra
      else
        linea = prueba
      end
    end
  
    if linea != "" then
      lineas.push(linea)
    end
  
    return lineas
  end
  
end