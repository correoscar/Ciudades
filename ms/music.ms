Music = class
  
  
  music = ""
  
  init = function()
      musica = audio.playMusic("musica1")	
  end
  
  
  
  //Revisa si el bucle de canción ha terminado
  revisarBucle = function()
    if (musica.getPosition() ==  musica.getDuration()) then
        musica.stop()
        musica.play()
    end

  end
  
  //Permite cambiar la cancion al numero X
  cambiarCancion = function(cancion)
    musica.stop()
    musica = audio.playMusic("musica" + cancion)	
    musica.play()
  end
  
  
end