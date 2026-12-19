Submenu = class


  // cerrando / abriendo / oculto / ok
  sub_estado = "oculto"
  sub_height = 0
  sub_titulo = ""
  sub_texto = ""
  sub_sprite = ""
  sub_maxHeight = 50
  sub_velocidad = 1.5

  init = function()
    sub_estado = "oculto"
    sub_x = 0
    sub_y = 0
    sub_titulo = ""
    sub_texto = ""
    sub_sprite = "" 
    sub_movilidad = 0
    sub_ambiente = 0
    sub_bienestar = 0
    sub_recursos = 0
  end


  
  // *****************    
  // UPDATE
  // ***************** 
  update = function()
    
    if sub_estado == "abriendo" then
      sub_height += sub_velocidad
      if sub_height >= sub_maxHeight then
        sub_height = sub_maxHeight
        sub_estado = "ok"
      end
    elsif sub_estado == "cerrando" then
      sub_height -= sub_velocidad
      if sub_height <= 0 then
        sub_height = 0
        sub_estado = "oculto"
      end
    end
    
  end
  
  
  // *****************    
  // DRAW
  // *****************   
  draw = function()
    
    if this.sub_estado != "oculto" then
      screen.fillRoundRect(150,-23, 50, this.sub_height, 2, "rgb(227,255,255)")
      screen.drawRoundRect(150, -23, 50, this.sub_height, 2, "rgb(44,146,197)")
    end
    
    //Comprobado si mostramos texto
    if this.sub_estado == "ok" then
      
      //Textos
      screen.fillRoundRect(150,-46, 52, 15, 2,"rgb(0,131,197)")
      screen.fillRoundRect(150,-4, 50, 10, 2,"rgb(0,131,197)")
      screen.setLineWidth(1)
      
      screen.drawText(sub_titulo,151,-4,4,"rgb(227,255,255)")
      local y = -12
      for l in this.sub_texto.split("\n")
        screen.drawText(l, 151, y, 3, "rgb(0,2,2)")
        y -= 5
      end
      
      //Valores del edificio
      //Azul
      screen.fillRound(131,-45.5,11,11,"rgb(28,179,255)")
      screen.drawRound(131,-45.5,11,11,"rgb(16,103,147)")
      if this.sub_movilidad > 0 then
        screen.drawText("+" + this.sub_movilidad, 132,-45,4.5,"rgb(16,103,147)")
      else
        screen.drawText(this.sub_movilidad, 132,-45,4.5,"rgb(16,103,147)")
      end
      
      //Verde
      screen.fillRound(143,-45.5,11,11,"rgb(179,255,28)")
      screen.drawRound(143,-45.5,11,11,"rgb(103,147,16)")
      if this.sub_ambiente > 0 then      
        screen.drawText("+" + this.sub_ambiente, 143.5,-45,4.5,"rgb(103,147,16)")
      else
        screen.drawText(this.sub_ambiente, 143.5,-45,4.5,"rgb(103,147,16)")
      end
      
      //Rojo
      screen.fillRound(155.8,-45.5,11,11,"rgb(255,28,28)")
      screen.drawRound(155.8,-45.5,11,11,"rgb(147,16,16)")
      if this.sub_bienestar > 0 then      
        screen.drawText("+" + this.sub_bienestar, 156,-45,4.5,"rgb(147,16,16)")
      else
        screen.drawText(this.sub_bienestar, 156,-45,4.5,"rgb(147,16,16)")
      end
      
      //Naranja
      screen.fillRound(169,-45.5,11,11,"rgb(255,179,28)")
      screen.drawRound(169,-45.5,11,11,"rgb(147,60,16)")
      if this.sub_recursos > 0 then      
        screen.drawText("+" + this.sub_recursos, 169.8,-45,4.5,"rgb(147,60,16)")      
      else
        screen.drawText(this.sub_recursos, 169.8,-45,4.5,"rgb(147,60,16)")      
      end
      
      screen.setLineWidth(1)
      
    end
    
  end

  
  // ***************************
  // Permite cambiar el estado
  // ***************************
  cambiarEstado = function(estado)
    this.sub_estado = estado
  end
  
  
  // *****************    
  // Abrir el panel
  // *****************    
  abrirSubmenu = function(titulo, mensaje, icono, movilidad, ambiente, bienestar, recursos)
    print("Titulo: " + titulo)
    print("Descripcion: " + mensaje)
    print("Sprite: " + icono)
    this.sub_height = 0
    this.sub_estado = "abriendo"
    this.sub_titulo = titulo
    screen.setDrawAnchor(-1, 1)
    this.sub_texto = partirTexto(mensaje)
    screen.setDrawAnchor(0, 0)
    
    //Valoers
    this.sub_movilidad = movilidad
    this.sub_ambiente = ambiente
    this.sub_bienestar = bienestar
    this.sub_recursos = recursos
    
    
    print("abriendo submenu")
    return icono
  end
  
  // *****************    
  // Cerrar el panel
  // *****************    
  cerrarSubmenu = function()
    this.sub_estado = "cerrando"
  end
  
  // ******************************
  // Partir texto 
  // ******************************    
  partirTexto = function(texto)
    
    local lineas = []
    local maxLinea = 44 //Tamaño max en pixeles
    local tamano = 3 //Tamño del texto
    
    //Si el tamaño es menor al máximo
    if texto == 0 or texto.length == 0 then 
      return "" 
    end
  
    //Si hay que partir texto
    local palabras = texto.split(" ")
    local linea = ""
    for p in palabras
      local prueba = linea
      if prueba != "" then prueba += " " end
      prueba += p
  
      if screen.textWidth(prueba, tamano) <= maxLinea or linea == "" then
        linea = prueba
      else
        lineas.push(linea)
        linea = p
      end
    end
  
    if linea != "" then 
      lineas.push(linea) 
    end
    return lineas.join("\n")
  end
  
  
end