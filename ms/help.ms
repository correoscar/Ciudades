Help = class
  
  // ****************
  // CONSTRUCTOR
  // ****************
  constructor = function()
  
    print("Llega a Help")

    l = new Language
    //Limpiamos pantalla
    screen.clear
    screen.loadFont("MisterPixel")
    
    //Obtenemos texto 
    titulo = l.getPhrase("ayuda_titulo")
    texto = l.getPhrase("ayuda_texto")
    
  end
  
  
  // ****************
  // UPDATE
  // ****************
  updateHelp = function()
    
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
  drawHelp = function()
    
    screen.setFont("MisterPixel")
    
    if screen.isFontReady("MisterPixel") then
      screen.drawText(titulo,9,87,20,"rgb(44,146,197)")
      screen.drawText(texto,-91,45,8,"rgb(227,255,255)")
    end
    
    //Dibujar cuadro de volver
    screen.drawRoundRect(0,-89,85,16,4,"rgb(65,120,147)")
    screen.drawText("< VOLVER", 0,-89,10,"#fff")
    
  end


  
end 