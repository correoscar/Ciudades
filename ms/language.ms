Language = class

  selectedLanguage = "ES"

  // Constructor de la clase y gestión de las traducciones.  
  constructor = function()
  
     idiomas = object
    
      ES = object
        menu_titulo = "El futuro de"
        menu_titulo_2 = "MOBILOPOLIS"
        menu_boton = "Comenzar"
        menu_ayuda = "Ayuda"
        menu_creditos = "Créditos"
        menu_idioma = "Selecciona idioma:"
        menu_espanol = "Español"
        menu_ingles = "Inglés"
        menu_frances = "Francés"
        ayuda_titulo = "Ayuda"
        ayuda_texto = "Aquí se ve la ayuda del juego."
        creditos_titulo = "Créditos"
        creditos_texto = "Lorem ipsum dolor sit amet consectetur adipiscing elit cum accumsan, metus tortor sagittis in at aliquam nunc montes molestie, condimentum litora mattis a posuere vivamus aptent malesuada. Commodo et ante enim condimentum fames velit aptent non, blandit ac ultrices montes fringilla gravida bibendum, senectus purus tincidunt porttitor est nam accumsan. Sociis enim sollicitudin blandit eu vel viverra venenatis nostra nullam facilisi pretium sodales dis erat, vivamus accumsan lacinia cubilia egestas hendrerit tempus ac senectus ad arcu et.
                          \nMolestie dictumst litora nulla nascetur quam praesent ridiculus venenatis, nec cras natoque suscipit fusce ultrices erat lectus ad, montes euismod quisque etiam sed non pellentesque. Lectus a tellus fames tristique senectus vehicula et convallis, nibh dapibus facilisis curae montes imperdiet condimentum venenatis, volutpat auctor nisl leo tempor congue nunc. Platea non sociosqu vivamus posuere ante nisl ullamcorper fusce ut tortor nostra tincidunt phasellus egestas, elementum purus eleifend taciti euismod ridiculus aliquet nascetur convallis in congue pulvinar. "
        boton_salir = "Salir"
        movilidad = "Movilidad"
        ambiente = "Medio ambiente"
        bienestar = "Bienestar"
        recursos = "Recursos"
        
      end
      
      EN = object 
        menu_titulo = "THE FUTURE OF"
        menu_titulo_2 = "MOBILOPOLIS"
        menu_boton = "Start"
        menu_ayuda = "Help"
        menu_creditos = "Credits"
        menu_idioma = "Select language:"
        menu_espanol = "Spanish"
        menu_ingles = "English"
        menu_frances = "Francais"
        ayuda_titulo = ""
        ayuda_texto = ""
        creditos_titulo = "Créditos"
        creditos_texto = "Lorem ipsum dolor sit amet consectetur adipiscing elit cum accumsan, metus tortor sagittis in at aliquam nunc montes molestie, condimentum litora mattis a posuere vivamus aptent malesuada. Commodo et ante enim condimentum fames velit aptent non, blandit ac ultrices montes fringilla gravida bibendum, senectus purus tincidunt porttitor est nam accumsan. Sociis enim sollicitudin blandit eu vel viverra venenatis nostra nullam facilisi pretium sodales dis erat, vivamus accumsan lacinia cubilia egestas hendrerit tempus ac senectus ad arcu et.
                          \nMolestie dictumst litora nulla nascetur quam praesent ridiculus venenatis, nec cras natoque suscipit fusce ultrices erat lectus ad, montes euismod quisque etiam sed non pellentesque. Lectus a tellus fames tristique senectus vehicula et convallis, nibh dapibus facilisis curae montes imperdiet condimentum venenatis, volutpat auctor nisl leo tempor congue nunc. Platea non sociosqu vivamus posuere ante nisl ullamcorper fusce ut tortor nostra tincidunt phasellus egestas, elementum purus eleifend taciti euismod ridiculus aliquet nascetur convallis in congue pulvinar. "
        boton_salir = "Salir"        
        
      end
      
      FR = object 
        menu_titulo = "VILLES"
        menu_titulo_2 = "DU FUTUR"
        menu_boton = "Commencer"
        menu_ayuda = "Aide"
        menu_creditos = "Crédits"
        menu_idioma = "Choisissez la langue :"
        menu_espanol = "Espagnol"
        menu_ingles = "Anglais"
        menu_frances = "Français"
        ayuda_titulo = ""
        ayuda_texto = ""
        creditos_titulo = "Créditos"
        creditos_texto = "Lorem ipsum dolor sit amet consectetur adipiscing elit cum accumsan, metus tortor sagittis in at aliquam nunc montes molestie, condimentum litora mattis a posuere vivamus aptent malesuada. Commodo et ante enim condimentum fames velit aptent non, blandit ac ultrices montes fringilla gravida bibendum, senectus purus tincidunt porttitor est nam accumsan. Sociis enim sollicitudin blandit eu vel viverra venenatis nostra nullam facilisi pretium sodales dis erat, vivamus accumsan lacinia cubilia egestas hendrerit tempus ac senectus ad arcu et.
                          \nMolestie dictumst litora nulla nascetur quam praesent ridiculus venenatis, nec cras natoque suscipit fusce ultrices erat lectus ad, montes euismod quisque etiam sed non pellentesque. Lectus a tellus fames tristique senectus vehicula et convallis, nibh dapibus facilisis curae montes imperdiet condimentum venenatis, volutpat auctor nisl leo tempor congue nunc. Platea non sociosqu vivamus posuere ante nisl ullamcorper fusce ut tortor nostra tincidunt phasellus egestas, elementum purus eleifend taciti euismod ridiculus aliquet nascetur convallis in congue pulvinar. "
        boton_salir = "Salir"        
        
      end
    end

  end

 // Método para obtener las traducciones.
  getPhrase = function(key)
    texto = idiomas[selectedLanguage][key]
    return texto
  end
  
  //Cambiar idioma a ES EN o FR
  setLanguage = function(language)
    if language == "ES" or language == "EN" or language == "FR" then
      selectedLanguage = language
    end
  end

end