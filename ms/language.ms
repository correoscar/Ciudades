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
        creditos_texto = "Este juego ha sido realizado por Óscar Úrbez dentro de su TFG de Ingenieria Informática de la UOC.
                          #
                          # Imágenes 
                          # · Este juego contiene iconos basados en la librería de uso gratuito de Magnific.
                          # · Algunas de las imágenes utilizadas en el desarrollo del juego han sido elaboradas con IA de ChatGPT y Claude.
                          #
                          # Música
                          # · La música de este juego está basado en las librerías de canciones existentes en ElevenLabs, con permiso para uso comercial.
                          #
                          # Sonidos
                          # · Algunos de los sonidos utilizados en los efectos de sonido han sido generados o basados en la plataforma de IA de Eleven Labs."
                          
        boton_salir = "Salir"
        boton_volver = "Volver"
        movilidad = "Movilidad"
        ambiente = "Medio ambiente"
        bienestar = "Bienestar"
        recursos = "Recursos"
        
        //Edfiicios
        unifamiliar = "Vivienda unifamiliar"
        unifamiliar_detalle = "Casa independiente para una sola familia, con poca densidad de población y mayor consumo de suelo por habitante."
        apartamentos = "Apartamentos"
        apartamentos_detalle = "Edificio pequeño de viviendas compactas que aloja a más vecinos en menos suelo que las casas unifamiliares."
        residencial = "Zona residencial"
        residencial_detalle = "Barrio dedicado principalmente a viviendas, tranquilo y con servicios básicos cerca de los vecinos."
        bloque_viviendas = "Bloque de viviendas"
        bloque_viviendas_detalle = "Edificio de varias plantas con muchas viviendas. Aumenta la población con un uso eficiente del suelo."
        gran_bloque_v = "Gran bloque de viviendas"
        gran_bloque_v_detalle = "Torre residencial de gran altura con alta densidad. Necesita buen transporte público y servicios cercanos."
        residencia = "Residencia"
        residencia_detalle = "Alojamiento colectivo para mayores o estudiantes, con atención y servicios compartidos para sus residentes."
        hotel = "Hotel"
        hotel_detalle = "Alojamiento para visitantes que atrae turismo y genera empleo y actividad económica en la zona."
        gran_hotel = "Gran hotel"
        gran_hotel_detalle = "Hotel de gran capacidad que impulsa el turismo, aunque aumenta el tráfico y el consumo de agua y energía."
        bomberos = "Parque de bomberos"
        bomberos_detalle = "Atiende incendios y emergencias. Mejora la seguridad de los edificios dentro de su radio de cobertura."
        policia = "Comisaría de policía"
        policia_detalle = "Reduce la delincuencia y aumenta la sensación de seguridad de los vecinos en los barrios cercanos."
        colegio = "Colegio"
        colegio_detalle = "Centro de educación infantil y primaria. Mejora la educación y atrae familias a los barrios cercanos."
        universidad = "Universidad"
        universidad_detalle = "Centro de estudios superiores e investigación. Atrae estudiantes, talento y empresas innovadoras a la ciudad."
        c_de_salud = "Centro de salud"
        c_de_salud_detalle = "Atención médica primaria de cercanía. Mejora la salud de los vecinos y descongestiona los hospitales."
        hospital = "Hospital"
        hospital_detalle = "Atiende urgencias, operaciones y enfermedades graves. Da cobertura sanitaria a una zona amplia de la ciudad."
        reciclaje = "Planta de reciclaje"
        reciclaje_detalle = "Separa y recupera residuos para reutilizarlos. Reduce la basura en vertederos y la contaminación."
        depuradora = "Depuradora"
        depuradora_detalle = "Limpia las aguas residuales antes de devolverlas a ríos o al mar. Imprescindible para la salud ambiental."
        fabrica = "Fábrica"
        fabrica_detalle = "Genera empleo y producción industrial, pero aumenta el ruido, el tráfico pesado y la contaminación del aire."
        oficinas = "Oficinas"
        oficinas_detalle = "Edificio de empresas y servicios. Crea empleo cualificado y concentra desplazamientos en horas punta."
        centro_logistico = "Centro logístico"
        centro_logistico_detalle = "Almacena y distribuye mercancías. Genera empleo, pero atrae mucho tráfico de camiones y furgonetas."
        planta_solar = "Planta solar"
        planta_solar_detalle = "Produce electricidad limpia con paneles solares. Ocupa bastante suelo, pero no contamina ni hace ruido."
        parque_eolico = "Parque eólico"
        parque_eolico_detalle = "Genera energía renovable con aerogeneradores. Necesita viento y espacio, y conviene alejarlo de las viviendas."
        centro_de_datos = "Centro de datos"
        centro_de_datos_detalle = "Alberga servidores para servicios digitales. Atrae empresas tecnológicas, pero consume mucha energía y agua."
        pequeno_comercio = "Pequeño comercio"
        pequeno_comercio_detalle = "Tiendas de barrio que dan vida a las calles, crean empleo local y reducen desplazamientos para comprar."
        centro_comercial = "Centro comercial"
        centro_comercial_detalle = "Gran superficie con muchas tiendas y ocio. Atrae visitantes, pero genera tráfico y puede afectar al comercio local."
        museo = "Museo"
        museo_detalle = "Conserva y muestra arte, historia o ciencia. Aumenta la cultura de los vecinos y atrae turismo."
        cine = "Cine"
        cine_detalle = "Sala de proyección de películas. Ofrece ocio a los vecinos y anima la actividad en el barrio."
        galeria_de_arte = "Galería de arte"
        galeria_de_arte_detalle = "Espacio para exponer y vender obras de artistas. Fomenta la creatividad y la vida cultural del barrio."
        teatro = "Teatro"
        teatro_detalle = "Escenario para obras, danza y espectáculos en vivo. Mejora la oferta cultural y atrae visitantes."
        biblioteca = "Biblioteca"
        biblioteca_detalle = "Préstamo de libros, estudio y actividades gratuitas. Mejora la educación y la cultura de todas las edades."
        centro_cultural = "Centro cultural"
        centro_cultural_detalle = "Espacio para talleres, exposiciones y actividades vecinales. Fomenta la participación y la convivencia."
        auditorio = "Auditorio"
        auditorio_detalle = "Gran sala para conciertos, conferencias y congresos. Atrae eventos y visitantes de fuera de la ciudad."
        sala_de_conciertos = "Sala de conciertos"
        sala_de_conciertos_detalle = "Local para música en directo. Anima la vida nocturna y cultural, pero puede generar ruido en su entorno."
        estacion_de_tren = "Estación de tren"
        estacion_de_tren_detalle = "Conecta la ciudad con otras ciudades y la periferia. Reduce el uso del coche en trayectos largos."
        parking = "Aparcamiento"
        parking_detalle = "Plazas para aparcar vehículos. Libera las calles de coches, pero también puede atraer más tráfico al centro."
        e_autobuses = "Estación de autobuses"
        e_autobuses_detalle = "Punto de salida y llegada de autobuses urbanos e interurbanos. Mejora la conexión con pueblos y otras ciudades."
        intercambiadores = "Intercambiador de transporte"
        intercambiadores_detalle = "Une varios medios de transporte en un mismo punto para facilitar los trasbordos y ahorrar tiempo de viaje."
        e_bicicletas = "Estación de bicicletas"
        e_bicicletas_detalle = "Bicicletas públicas compartidas. Fomentan la movilidad sostenible y reducen el tráfico en trayectos cortos."
        car_sharing = "Coche compartido"
        car_sharing_detalle = "Vehículos de alquiler por minutos. Reducen la necesidad de tener coche propio y el espacio dedicado a aparcar."
        aeropuerto = "Aeropuerto"
        aeropuerto_detalle = "Conecta la ciudad con el mundo e impulsa el turismo y los negocios, pero genera mucho ruido y emisiones."
        e_de_metro = "Estación de metro"
        e_de_metro_detalle = "Transporte subterráneo rápido y de gran capacidad. Reduce el tráfico y conecta los barrios con el centro."
        jardines = "Jardines"
        jardines_detalle = "Zonas verdes ornamentales para pasear y descansar. Mejoran el aire, el paisaje y el bienestar de los vecinos."
        parques = "Parques"
        parques_detalle = "Espacios verdes amplios con zonas de juego y paseo. Reducen el calor urbano y mejoran la salud."
        zonas_deportivas = "Zonas deportivas"
        zonas_deportivas_detalle = "Pistas al aire libre para practicar deporte. Fomentan la actividad física y la convivencia vecinal."
        estadios = "Estadio"
        estadios_detalle = "Gran recinto para competiciones y eventos masivos. Atrae público y economía, pero colapsa el tráfico en los días de partido."
        bosques_urbanos = "Bosque urbano"
        bosques_urbanos_detalle = "Arbolado denso dentro de la ciudad. Absorbe CO2, reduce el calor y el ruido y acoge biodiversidad."
        piscinas = "Piscina"
        piscinas_detalle = "Instalación para nadar y refrescarse. Fomenta el deporte y el ocio, aunque consume bastante agua."
        huertos_urbanos = "Huertos urbanos"
        huertos_urbanos_detalle = "Parcelas donde los vecinos cultivan alimentos. Fomentan la convivencia, la educación ambiental y el consumo local."
        polideportivos = "Polideportivo"
        polideportivos_detalle = "Instalación cubierta con pistas y salas para varios deportes. Ofrece actividad física todo el año."
      end
      
      EN = object 
        menu_titulo = "The future of"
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