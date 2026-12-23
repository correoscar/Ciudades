
//
// FINAL
//
// Permite controlar el resumen del juego y animar el fondo.

Final = class
  
  visible = false
  movilidad=0
  mambiente=0
  bienestar=0
  recursos=0
  tiempo=0
  totalConfetis = 50
  conseguido = false
  confetiEstado = true

  // ******************
  // INIT
  // ******************
  init = function(movilidad, mambiente, bienestar, recursos, tiempo, conseguido, idioma)
    
    l = new Language
      
    this.movilidad = movilidad
    this.mambiente = mambiente
    this.bienestar = bienestar
    this.recursos = recursos
    this.tiempo = tiempo
    this.visible = true
    this.confeti = []
    global.confetiEstado = true
    global.conseguido = conseguido
    
    if (global.confetiEstado == false) then
      global.conseguido = false
    end
    
    //IDioma del final
    l.setLanguage(idioma)
    print("Iniciado final con idioma: " + idioma)
    
    //Crea confetis
    if (global.conseguido) then
      print("confetis iniciado")
      global.confetiEstado = true
      for i=0 to totalConfetis
        p = new Purpurina()
        confeti.push(p)
      end
    else
      global.confetiEstado = false
    end
      
  end

  // ******************
  // UPDATE
  // ******************
  update = function()

    if not visible then 
      return 
    end
    
    //Cae el confeti
    if (global.confetiEstado) then
      for i=0 to totalConfetis
        //Ajustamos posición de caida
        confeti[i].y = confeti[i].y - 1.25
  
        //Si pasa por abajo lo pasamos arriba
        if confeti[i].y < -((screen.height/2) - 5) then
            confeti[i].reiniciar()
        end
      end
    end
  end

  // ******************
  // DRAW
  // ******************
  draw = function()
    
    if not visible then 
      return 
    end
        
    //Sombreado de la pantalla completa
    screen.setAlpha(0.8)
    screen.fillRect(0,0,screen.width, screen.height,"rgb(9,8,8)")
    screen.setAlpha(1)

    //Confetis
    if (global.confetiEstado) then
      for i=0 to totalConfetis
        r = random.nextInt(2)
        if (r==0) then
          screen.fillRound(confeti[i].x, confeti[i].y, 3, 3, confeti[i].color)
        else
          screen.fillRound(confeti[i].x, confeti[i].y, 3, 3, "rgb(255,255,255)")
        end
      end
    end

    //Panel final de puntuaciones
    screen.drawRoundRect(0,0,200,100,5,"rgb(57,189,255)")
    screen.fillRoundRect(0,0,200,100,5, "rgb(255,255,255)")
    
    screen.setFont("Pixellari")
    screen.setLineWidth(0.5)
    if (global.conseguido == false) then
      screen.drawText(l.getPhrase("final_mensaje_ko"), 0,55,18,"rgb(57,189,255)")
      screen.drawTextOutline(l.getPhrase("final_mensaje_ko"), 0,55,18,"rgb(198,236,255)")  
      screen.setDrawAnchor(-1, 1)
      lineas = dividirTexto(l.getPhrase("final_mensaje_ko_texto"), 220, 6)
      for i = 0 to lineas.length - 1
        screen.drawText(lineas[i],-90,35 - (i * 10), 5,"rgb(0,0,0)")
      end
      screen.setDrawAnchor(0,0)
      screen.drawSprite("objetivo_ko",0,-55,160,100)
    else
      screen.drawText(l.getPhrase("final_mensaje_ok"), 0,55,18,"rgb(0,170,255)")
      screen.drawTextOutline(l.getPhrase("final_mensaje_ok"), 0,55,18,"rgb(227,246,255)")
      screen.setDrawAnchor(-1, 1)
      lineas = dividirTexto(l.getPhrase("final_mensaje_ok_texto"), 220, 6)
      for i = 0 to lineas.length - 1
        screen.drawText(lineas[i],-90,35 - (i * 10), 5,"rgb(0,0,0)")
      end
      screen.setDrawAnchor(0,0)
      screen.drawSprite("objetivo_ok",0,-55,160,100)
    end
    
  end
  

  // ****************
  // dividirTexto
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
 
//CLASE PURPURINA
Purpurina = class
  x = 0
  y = 0
  color = ""
  
  constructor = function()
    reiniciar()
  end
  
  reiniciar = function()
    color = "rgb(" + random.nextInt(256) + "," + random.nextInt(256) + "," + random.nextInt(256) + ")"
    x = random.nextInt(401) - 200
    y = screen.height/2 + random.nextInt(200)
  end
end