//Objeto Debug
Debug = class
  
  valores = [] //Lista de valores

  // Permite añadir valores a debug.
  addValue = function (nombre, valor)
      valores.push(objetoDebug) 
      
      d = new DebugValue()
      d.nombre = nombre
      d.valor = valor
      print("Insertando " + nombre + " " + valor)
      print("Valores " + valores.length) 
  end
  
  //Muestra por pantalla los valores en debug
  drawDebug = function()
    screen.setFont("EnterCommand")
    screen.fillRoundRect(152, 68, 48, 60, 5,"rgb(62,67,70)")
    screen.drawText("Debug: on",150,91,6,"rgb(28,255,104)")

    //recorremos valores de debug
    x = 135
    y = 80
    
    //print("Valores " + valores.length) 
    for element in valores
      screen.drawText( element.nombre + ": " + element.valor,x,y,6,"rgb(255,227,227)")
      y = y - 5 
      //print("Element " + element[0])
    end
    
  end
  
end


// Objeto de tipo DebugValue
DebugValue = class

  constructor = function()
      nombre = "aaa"
      valor = "aaa"
  end

end