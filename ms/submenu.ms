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
    
    if this.sub_estado == "ok" then
      screen.drawText(sub_titulo,151,-4,4,"rgb(0,2,2)")
      local y = -12
      for l in this.sub_texto.split("\n")
        screen.drawText(l, 151, y, 3, "rgb(0,2,2)")
        y -= 5
      end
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
  abrirSubmenu = function(titulo, mensaje, icono)
    print("Titulo: " + titulo)
    print("Descripcion: " + mensaje)
    print("Sprite: " + icono)
    this.sub_height = 0
    this.sub_estado = "abriendo"
    this.sub_titulo = titulo
    this.sub_texto = partirTexto(mensaje)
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
    local maxLinea = 48 //Tamaño max en pixeles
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