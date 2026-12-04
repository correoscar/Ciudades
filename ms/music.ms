Music = class
  
  
  music = ""
  
  init = function()
      musica = audio.playMusic("musica1",1,1)	
  end
  
  //Revisa si el bucle de canción ha terminado
  // hay otra opción al poner musica con parametro ,1 y entra en bucle.
  revisarBucle = function()
    if (musica.getPosition() ==  musica.getDuration()) then
        musica.stop()
        musica.play()
    end

  end
  
  //Permite cambiar la cancion a otra
  // cancion - string - nombre de la cancion
  cambiarCancion = function(cancion)
    if musica then
      musica.stop()
    end 
    musica = audio.playMusic(cancion,1,1)
  end
  
  
end