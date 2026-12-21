Notification = class
  
  texto = ""
  persona = ""
  idioma = ""
  bienvenida = true
  l = new Language

  // ****************
  // INIT
  // ****************  
  init = function(lang)
    texto = ""
    persona = ""
    bienvenida = true
    idioma = lang
    l.setLanguage(idioma)
  end

  // ****************
  // UPDATE
  // ****************    
  update = function()
    
  end
  
  // ****************
  // DRAW
  // ****************   
  draw = function()
    screen.setLineWidth(1)
    screen.drawSprite("person_" + persona,-101,-81,20,40)
    screen.drawRoundRect(-12,-68,146,32,5,"rgb(2,0,0)")
    screen.fillRoundRect(-12,-68,146,32,5,"rgb(255,255,255)")
    //screen.drawText(texto,-12,-68, 4, "rgb(0,0,0)")
    lineas = dividirTexto(texto, 140, 4)
    for i = 0 to lineas.length - 1
      screen.drawText(lineas[i],-12,-58 - (i * 6), 4,"rgb(0,0,0)")
    end

  end
  
  // ****************
  // apaga
  // Permite apagar el cartel de explicación
  // ****************   
  actualizaInfo = function(movilidad, mambiente, bienestar, recursos, topPuntos)
    
    //Activamos sonido
    audio.playSound("speak", 0.5, 1.2)
    
    //Miramos mensaje
    if (bienvenida) then
      texto = l.getPhrase("mensaje_bienvenida")
      persona = "1"
      bienvenida = false
    else
      //Revisamos valores para ofrecer un mensaje u otro
      //calculamos el porcentaje de juego y mostramos uno de los mensajes
      menor = movilidad
      texto = l.getPhrase("mensaje_movilidad")
      persona = "3"
      if mambiente < menor then
        menor = mambiente
        texto = l.getPhrase("mensaje_ambiente")
        persona = "4"
      end
      
      if bienestar < menor then
        menor = bienestar
        texto = l.getPhrase("mensaje_bienestar")
        persona = "5"
      end
      
      if recursos < menor then
        menor = recursos
        texto = l.getPhrase("mensaje_recursos")
        persona = "6"        
      end
    end
  end
  
  // ****************
  // apaga
  // Permite apagar el cartel de explicación
  // ****************  
  apaga = function()
    texto = ""
    persona = ""
  end  
  
  // ****************
  // dividirTexto
  // texto: texto a dividir
  // anchoMaximo: número de caracteres máximos
  // tamano: tamaño de la letra.
  // RETURN: devuelve el conjunto de lineas
  // ****************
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