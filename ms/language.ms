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
        ayuda_texto = "El objetivo de este juego es generar una ciudad donde podamos seguir viviendo en el futuro, teniendo en cuenta varios valores que se convertirán en nuestros objetivos. 
                       # Consigue una ciudad donde los habitantes tengan casas, edificios o residencias donde poder vivir felices.
                       # Escoge los mejores elementos de la movilidad para que las personas se puedan mover no solo con el coche.
                       # Una ciudad necesita servicios de seguridad, mantenimiento, educación y sanidad para que los habitantes vivan bien.
                       # 
                       # ¿Cómo funciona?
                       # - Haz clic sobre los edificios del panel izquierdo; en cada página podrás encontrar más edificios.
                       # - Al escoger uno, podrás conocer más detalles de ese edificio y cómo afecta a la ciudad.
                       # - Al hacer clic sobre las diferentes baldosas que todavía no han sido construidas, construirás tu edificio.
                       # - Ten cuidado: no todos los edificios suman para conseguir ganar. Recuerda que el tiempo es limitado."
                       
        creditos_titulo = "Créditos"
        creditos_texto = "Este juego ha sido realizado por Óscar Úrbez dentro de su TFG de Ingeniería Informática de la UOC.
                          #
                          # Imágenes
                          # · Este juego contiene iconos basados en la librería de uso gratuito de Magnific.
                          # · Algunas de las imágenes utilizadas en el desarrollo del juego han sido elaboradas con IA de ChatGPT y Claude.
                          #
                          # Música
                          # · La música de este juego está basada en las librerías de canciones existentes en ElevenLabs, con permiso para uso comercial.
                          #
                          # Sonidos
                          # · Algunos de los sonidos utilizados en los efectos de sonido han sido generados o basados en la plataforma de IA de ElevenLabs."

        boton_salir = "Salir"
        boton_volver = "Volver"
        movilidad = "Movilidad"
        ambiente = "Medio ambiente"
        bienestar = "Bienestar"
        recursos = "Recursos"

        //Categorias
        Viviendas = "Viviendas"
        Servicios_publicos = "Servicios"
        Empresas ="Empresas"
        Cultura_y_ocio = "Cultura y ocio"
        Movilidad = "Movilidad"
        Espacios_verdes = "Zonas verdes"

        //Edificios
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
        mensaje_bienvenida = "¡Te damos la bienvenida a Mobilopolis! Intenta generar una ciudad que cumpla con los 4 valores de la parte superior. Selecciona un edificio en el panel izquierdo, conoce sus valores y cómo afecta a tu ciudad."
        mensaje_movilidad = "Creo que tenemos que mejorar la movilidad de la ciudad. Mejórala con transporte público, estaciones de bicicletas o car sharing y evita depender solo del coche."
        mensaje_ambiente = "Debemos cuidar la calidad ambiental: he medido la calidad del aire y el ruido, y los valores son malos. Mejórala con parques, zonas verdes y energías limpias, y aleja la industria de las viviendas."
        mensaje_bienestar = "Nuestros ciudadanos no están felices ni bien atendidos. Mejóralo con colegios, centros de salud, viviendas y espacios para el ocio y la cultura."
        mensaje_recursos = "Cuidado, es importante vigilar los recursos: el agua, la energía y los materiales disponibles. Mejóralos con placas solares, reciclaje y edificios eficientes, sin gastar más de lo necesario."
        final_mensaje_ok = "¡¡Buen trabajo!!"
        final_mensaje_ok_texto = "Has conseguido generar el proyecto de inicio de una ciudad sostenible. Recuerda que es necesario contar con los servicios de sanidad, educación, seguridad, vivienda, energía y trabajo, y cuidar del medio ambiente y sus recursos para que esta ciudad pueda prosperar."
        final_mensaje_ko = "Sigue intentándolo"
        final_mensaje_ko_texto = "Inténtalo de nuevo: selecciona diferentes tipos de viviendas, empresas y servicios de movilidad. No olvides servicios que generen empleo y lugares que permitan integrar el medio ambiente en la ciudad y cuidar de sus recursos."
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
        menu_frances = "French"
        ayuda_titulo = "Help"
        ayuda_texto = "The aim of this game is to create a city where we can keep living in the future, taking into account several values that will become our goals. 
                       # Build a city where people have houses, buildings or residences where they can live happily.
                       # Choose the best mobility options so that people do not have to rely only on cars.
                       # A city needs security, maintenance, education and health services so that its people can live well.
                       # 
                       # How does it work?
                       # - Click on the buildings in the left panel; you will find more buildings on each page.
                       # - When you choose one, you can see more details about it and how it affects the city.
                       # - Click on any tile that has not been built on yet to construct your building.
                       # - Be careful: not every building helps you win. Remember that time is limited."
        creditos_titulo = "Credits"
        creditos_texto = "This game was created by Óscar Úrbez as part of his Bachelor's Final Project in Computer Engineering at the UOC.
                          #
                          # Images
                          # · This game contains icons based on Magnific's free-to-use library.
                          # · Some of the images used in the development of the game were created with ChatGPT and Claude AI.
                          #
                          # Music
                          # · The music in this game is based on the song libraries available on ElevenLabs, licensed for commercial use.
                          #
                          # Sounds
                          # · Some of the sound effects were generated by or based on the ElevenLabs AI platform."

        boton_salir = "Exit"
        boton_volver = "Back"
        movilidad = "Mobility"
        ambiente = "Environment"
        bienestar = "Well-being"
        recursos = "Resources"
        
        //Categorias
        Viviendas = "Housing"
        Servicios_publicos = "Services"
        Empresas = "Business"
        Cultura_y_ocio = "Culture & leisure"
        Movilidad = "Mobility"
        Espacios_verdes = "Green spaces"        

        //Edificios
        unifamiliar = "Detached house"
        unifamiliar_detalle = "Standalone home for a single family, with low population density and higher land use per resident."
        apartamentos = "Apartments"
        apartamentos_detalle = "Small building of compact homes that houses more residents on less land than detached houses."
        residencial = "Residential area"
        residencial_detalle = "Neighbourhood mainly made up of homes, quiet and with basic services close to residents."
        bloque_viviendas = "Apartment block"
        bloque_viviendas_detalle = "Multi-storey building with many homes. Increases population with efficient land use."
        gran_bloque_v = "Large apartment block"
        gran_bloque_v_detalle = "High-rise residential tower with high density. Needs good public transport and nearby services."
        residencia = "Residence hall"
        residencia_detalle = "Shared housing for elderly people or students, with care and services shared by its residents."
        hotel = "Hotel"
        hotel_detalle = "Accommodation for visitors that attracts tourism and creates jobs and economic activity in the area."
        gran_hotel = "Large hotel"
        gran_hotel_detalle = "High-capacity hotel that boosts tourism, although it increases traffic and water and energy use."
        bomberos = "Fire station"
        bomberos_detalle = "Responds to fires and emergencies. Improves the safety of buildings within its coverage area."
        policia = "Police station"
        policia_detalle = "Reduces crime and increases residents' sense of safety in nearby neighbourhoods."
        colegio = "School"
        colegio_detalle = "Nursery and primary school. Improves education and attracts families to nearby neighbourhoods."
        universidad = "University"
        universidad_detalle = "Centre for higher education and research. Attracts students, talent and innovative companies to the city."
        c_de_salud = "Health centre"
        c_de_salud_detalle = "Local primary healthcare. Improves residents' health and relieves pressure on hospitals."
        hospital = "Hospital"
        hospital_detalle = "Handles emergencies, surgery and serious illness. Provides healthcare to a large part of the city."
        reciclaje = "Recycling plant"
        reciclaje_detalle = "Sorts and recovers waste for reuse. Reduces landfill waste and pollution."
        depuradora = "Wastewater treatment plant"
        depuradora_detalle = "Cleans wastewater before returning it to rivers or the sea. Essential for environmental health."
        fabrica = "Factory"
        fabrica_detalle = "Creates jobs and industrial production, but increases noise, heavy traffic and air pollution."
        oficinas = "Offices"
        oficinas_detalle = "Building for companies and services. Creates skilled jobs and concentrates commuting at peak hours."
        centro_logistico = "Logistics centre"
        centro_logistico_detalle = "Stores and distributes goods. Creates jobs, but attracts heavy truck and van traffic."
        planta_solar = "Solar plant"
        planta_solar_detalle = "Produces clean electricity with solar panels. Takes up a lot of land, but causes no pollution or noise."
        parque_eolico = "Wind farm"
        parque_eolico_detalle = "Generates renewable energy with wind turbines. Needs wind and space, and is best kept away from homes."
        centro_de_datos = "Data centre"
        centro_de_datos_detalle = "Houses servers for digital services. Attracts tech companies, but uses a lot of energy and water."
        pequeno_comercio = "Local shops"
        pequeno_comercio_detalle = "Neighbourhood shops that bring streets to life, create local jobs and reduce shopping trips."
        centro_comercial = "Shopping centre"
        centro_comercial_detalle = "Large venue with many shops and leisure options. Attracts visitors, but creates traffic and can hurt local shops."
        museo = "Museum"
        museo_detalle = "Preserves and displays art, history or science. Raises residents' cultural level and attracts tourism."
        cine = "Cinema"
        cine_detalle = "Film screening venue. Offers leisure to residents and livens up the neighbourhood."
        galeria_de_arte = "Art gallery"
        galeria_de_arte_detalle = "Space to exhibit and sell artists' work. Encourages creativity and the neighbourhood's cultural life."
        teatro = "Theatre"
        teatro_detalle = "Stage for plays, dance and live shows. Improves the cultural offer and attracts visitors."
        biblioteca = "Library"
        biblioteca_detalle = "Book lending, study space and free activities. Improves education and culture for all ages."
        centro_cultural = "Cultural centre"
        centro_cultural_detalle = "Space for workshops, exhibitions and community activities. Encourages participation and coexistence."
        auditorio = "Auditorium"
        auditorio_detalle = "Large hall for concerts, talks and conferences. Attracts events and visitors from outside the city."
        sala_de_conciertos = "Concert hall"
        sala_de_conciertos_detalle = "Venue for live music. Livens up nightlife and culture, but can create noise in its surroundings."
        estacion_de_tren = "Train station"
        estacion_de_tren_detalle = "Connects the city with other cities and the suburbs. Reduces car use on long journeys."
        parking = "Car park"
        parking_detalle = "Spaces to park vehicles. Clears streets of cars, but can also draw more traffic into the centre."
        e_autobuses = "Bus station"
        e_autobuses_detalle = "Departure and arrival point for city and intercity buses. Improves links with towns and other cities."
        intercambiadores = "Transport hub"
        intercambiadores_detalle = "Brings several means of transport together in one place to make transfers easier and save travel time."
        e_bicicletas = "Bike station"
        e_bicicletas_detalle = "Shared public bikes. Encourage sustainable mobility and reduce traffic on short trips."
        car_sharing = "Car sharing"
        car_sharing_detalle = "Cars rented by the minute. Reduce the need to own a car and the space used for parking."
        aeropuerto = "Airport"
        aeropuerto_detalle = "Connects the city with the world and boosts tourism and business, but creates a lot of noise and emissions."
        e_de_metro = "Metro station"
        e_de_metro_detalle = "Fast, high-capacity underground transport. Reduces traffic and connects neighbourhoods with the centre."
        jardines = "Gardens"
        jardines_detalle = "Ornamental green areas for walking and relaxing. Improve air quality, the landscape and residents' well-being."
        parques = "Parks"
        parques_detalle = "Large green spaces with play areas and paths. Reduce urban heat and improve health."
        zonas_deportivas = "Sports areas"
        zonas_deportivas_detalle = "Outdoor courts for playing sports. Encourage physical activity and community life."
        estadios = "Stadium"
        estadios_detalle = "Large venue for competitions and mass events. Attracts crowds and money, but jams traffic on match days."
        bosques_urbanos = "Urban forest"
        bosques_urbanos_detalle = "Dense trees within the city. Absorbs CO2, reduces heat and noise, and supports biodiversity."
        piscinas = "Swimming pool"
        piscinas_detalle = "Facility for swimming and cooling off. Encourages sport and leisure, although it uses a lot of water."
        huertos_urbanos = "Community gardens"
        huertos_urbanos_detalle = "Plots where residents grow food. Encourage community life, environmental education and local consumption."
        polideportivos = "Sports centre"
        polideportivos_detalle = "Indoor facility with courts and rooms for many sports. Offers physical activity all year round."
        mensaje_bienvenida = "Welcome to Mobilopolis! Try to create a city that meets the 4 values shown at the top. Select a building in the left panel, and find out its values and how it affects your city."
        mensaje_movilidad = "I think we need to improve mobility in the city. Improve it with public transport, bike stations or car sharing, and avoid relying only on cars."
        mensaje_ambiente = "We must look after the environment: I have measured air quality and noise, and the results are poor. Improve them with parks, green areas and clean energy, and keep industry away from homes."
        mensaje_bienestar = "Our citizens are neither happy nor well cared for. Improve this with schools, health centres, homes and spaces for leisure and culture."
        mensaje_recursos = "Careful, it is important to keep an eye on resources: the water, energy and materials available. Improve them with solar panels, recycling and efficient buildings, without using more than necessary."
        final_mensaje_ok = "Great job!!"
        final_mensaje_ok_texto = "You have created the starting plan for a sustainable city. Remember that it needs healthcare, education, security, housing, energy and jobs, and that you must care for the environment and its resources so that this city can thrive."
        final_mensaje_ko = "Keep trying"
        final_mensaje_ko_texto = "Try again: select different types of homes, companies and mobility services. Don't forget services that create jobs and places that bring nature into the city and care for its resources."
      end

      FR = object
        menu_titulo = "L'avenir de"
        menu_titulo_2 = "MOBILOPOLIS"
        menu_boton = "Commencer"
        menu_ayuda = "Aide"
        menu_creditos = "Crédits"
        menu_idioma = "Choisissez la langue :"
        menu_espanol = "Espagnol"
        menu_ingles = "Anglais"
        menu_frances = "Français"
        ayuda_titulo = "Aide"
        ayuda_texto = "L'objectif de ce jeu est de créer une ville où nous pourrons continuer à vivre à l'avenir, en tenant compte de plusieurs valeurs qui deviendront nos objectifs. 
                       # Créez une ville où les habitants disposent de maisons, d'immeubles ou de résidences où vivre heureux.
                       # Choisissez les meilleures solutions de mobilité pour que les gens ne se déplacent pas uniquement en voiture.
                       # Une ville a besoin de services de sécurité, d'entretien, d'éducation et de santé pour que ses habitants vivent bien.
                       # 
                       # Comment ça marche ?
                       # - Cliquez sur les bâtiments du panneau de gauche ; chaque page en propose d'autres.
                       # - En choisissant un bâtiment, vous pourrez en savoir plus sur lui et sur son effet sur la ville.
                       # - Cliquez sur une case encore non construite pour y construire votre bâtiment.
                       # - Attention : tous les bâtiments ne vous aident pas à gagner. N'oubliez pas que le temps est limité."
        creditos_titulo = "Crédits"
        creditos_texto = "Ce jeu a été réalisé par Óscar Úrbez dans le cadre de son projet de fin d'études en ingénierie informatique à l'UOC.
                          #
                          # Images
                          # · Ce jeu contient des icônes basées sur la bibliothèque gratuite de Magnific.
                          # · Certaines images utilisées pour le développement du jeu ont été créées avec l'IA de ChatGPT et Claude.
                          #
                          # Musique
                          # · La musique de ce jeu est basée sur les bibliothèques de chansons d'ElevenLabs, avec autorisation d'usage commercial.
                          #
                          # Sons
                          # · Certains effets sonores ont été générés par la plateforme d'IA d'ElevenLabs ou basés sur celle-ci."

        boton_salir = "Quitter"
        boton_volver = "Retour"
        movilidad = "Mobilité"
        ambiente = "Environnement"
        bienestar = "Bien-être"
        recursos = "Ressources"
        
        //Categorias
        Viviendas = "Logements"
        Servicios_publicos = "Services"
        Empresas = "Entreprises"
        Cultura_y_ocio = "Culture et loisirs"
        Movilidad = "Mobilité"
        Espacios_verdes = "Espaces verts"        

        //Edificios
        unifamiliar = "Maison individuelle"
        unifamiliar_detalle = "Maison indépendante pour une seule famille, avec une faible densité et une forte consommation de sol par habitant."
        apartamentos = "Appartements"
        apartamentos_detalle = "Petit immeuble de logements compacts qui accueille plus d'habitants sur moins de sol que les maisons individuelles."
        residencial = "Zone résidentielle"
        residencial_detalle = "Quartier principalement composé de logements, calme et avec des services de base à proximité."
        bloque_viviendas = "Immeuble de logements"
        bloque_viviendas_detalle = "Bâtiment de plusieurs étages avec de nombreux logements. Augmente la population avec un usage efficace du sol."
        gran_bloque_v = "Grand immeuble de logements"
        gran_bloque_v_detalle = "Tour résidentielle de grande hauteur à forte densité. Nécessite de bons transports en commun et des services proches."
        residencia = "Résidence"
        residencia_detalle = "Logement collectif pour personnes âgées ou étudiants, avec accompagnement et services partagés."
        hotel = "Hôtel"
        hotel_detalle = "Hébergement pour les visiteurs qui attire le tourisme et crée des emplois et de l'activité économique."
        gran_hotel = "Grand hôtel"
        gran_hotel_detalle = "Hôtel de grande capacité qui stimule le tourisme, mais augmente le trafic et la consommation d'eau et d'énergie."
        bomberos = "Caserne de pompiers"
        bomberos_detalle = "Intervient lors d'incendies et d'urgences. Améliore la sécurité des bâtiments dans sa zone de couverture."
        policia = "Commissariat de police"
        policia_detalle = "Réduit la délinquance et renforce le sentiment de sécurité des habitants des quartiers voisins."
        colegio = "École"
        colegio_detalle = "École maternelle et primaire. Améliore l'éducation et attire des familles dans les quartiers voisins."
        universidad = "Université"
        universidad_detalle = "Centre d'enseignement supérieur et de recherche. Attire étudiants, talents et entreprises innovantes."
        c_de_salud = "Centre de santé"
        c_de_salud_detalle = "Soins de santé primaires de proximité. Améliore la santé des habitants et désengorge les hôpitaux."
        hospital = "Hôpital"
        hospital_detalle = "Prend en charge les urgences, les opérations et les maladies graves. Couvre une large zone de la ville."
        reciclaje = "Centre de recyclage"
        reciclaje_detalle = "Trie et récupère les déchets pour les réutiliser. Réduit les déchets en décharge et la pollution."
        depuradora = "Station d'épuration"
        depuradora_detalle = "Nettoie les eaux usées avant de les rejeter dans les rivières ou la mer. Indispensable pour l'environnement."
        fabrica = "Usine"
        fabrica_detalle = "Crée des emplois et de la production industrielle, mais augmente le bruit, le trafic lourd et la pollution de l'air."
        oficinas = "Bureaux"
        oficinas_detalle = "Bâtiment d'entreprises et de services. Crée des emplois qualifiés et concentre les déplacements aux heures de pointe."
        centro_logistico = "Centre logistique"
        centro_logistico_detalle = "Stocke et distribue des marchandises. Crée des emplois, mais attire beaucoup de camions et de camionnettes."
        planta_solar = "Centrale solaire"
        planta_solar_detalle = "Produit de l'électricité propre avec des panneaux solaires. Occupe beaucoup de sol, mais ne pollue pas et ne fait pas de bruit."
        parque_eolico = "Parc éolien"
        parque_eolico_detalle = "Produit de l'énergie renouvelable avec des éoliennes. Nécessite du vent et de l'espace, de préférence loin des logements."
        centro_de_datos = "Centre de données"
        centro_de_datos_detalle = "Héberge des serveurs pour les services numériques. Attire des entreprises tech, mais consomme beaucoup d'énergie et d'eau."
        pequeno_comercio = "Commerce de proximité"
        pequeno_comercio_detalle = "Boutiques de quartier qui animent les rues, créent des emplois locaux et réduisent les déplacements pour faire ses courses."
        centro_comercial = "Centre commercial"
        centro_comercial_detalle = "Grande surface avec de nombreux magasins et loisirs. Attire des visiteurs, mais génère du trafic et peut nuire au commerce local."
        museo = "Musée"
        museo_detalle = "Conserve et expose l'art, l'histoire ou la science. Enrichit la culture des habitants et attire le tourisme."
        cine = "Cinéma"
        cine_detalle = "Salle de projection de films. Offre des loisirs aux habitants et anime le quartier."
        galeria_de_arte = "Galerie d'art"
        galeria_de_arte_detalle = "Espace pour exposer et vendre les œuvres d'artistes. Favorise la créativité et la vie culturelle du quartier."
        teatro = "Théâtre"
        teatro_detalle = "Scène pour pièces, danse et spectacles vivants. Enrichit l'offre culturelle et attire des visiteurs."
        biblioteca = "Bibliothèque"
        biblioteca_detalle = "Prêt de livres, espace d'étude et activités gratuites. Améliore l'éducation et la culture à tout âge."
        centro_cultural = "Centre culturel"
        centro_cultural_detalle = "Espace pour ateliers, expositions et activités de quartier. Favorise la participation et le vivre-ensemble."
        auditorio = "Auditorium"
        auditorio_detalle = "Grande salle pour concerts, conférences et congrès. Attire des événements et des visiteurs extérieurs."
        sala_de_conciertos = "Salle de concert"
        sala_de_conciertos_detalle = "Lieu de musique live. Anime la vie nocturne et culturelle, mais peut créer du bruit aux alentours."
        estacion_de_tren = "Gare ferroviaire"
        estacion_de_tren_detalle = "Relie la ville à d'autres villes et à la périphérie. Réduit l'usage de la voiture sur les longs trajets."
        parking = "Parking"
        parking_detalle = "Places pour garer les véhicules. Libère les rues des voitures, mais peut aussi attirer plus de trafic au centre."
        e_autobuses = "Gare routière"
        e_autobuses_detalle = "Point de départ et d'arrivée des bus urbains et interurbains. Améliore la liaison avec les villages et les autres villes."
        intercambiadores = "Pôle d'échange"
        intercambiadores_detalle = "Réunit plusieurs modes de transport en un même point pour faciliter les correspondances et gagner du temps."
        e_bicicletas = "Station de vélos"
        e_bicicletas_detalle = "Vélos publics partagés. Favorisent la mobilité durable et réduisent le trafic sur les courts trajets."
        car_sharing = "Autopartage"
        car_sharing_detalle = "Voitures louées à la minute. Réduisent le besoin d'avoir une voiture et l'espace consacré au stationnement."
        aeropuerto = "Aéroport"
        aeropuerto_detalle = "Relie la ville au monde et stimule le tourisme et les affaires, mais génère beaucoup de bruit et d'émissions."
        e_de_metro = "Station de métro"
        e_de_metro_detalle = "Transport souterrain rapide et de grande capacité. Réduit le trafic et relie les quartiers au centre."
        jardines = "Jardins"
        jardines_detalle = "Espaces verts ornementaux pour se promener et se reposer. Améliorent l'air, le paysage et le bien-être des habitants."
        parques = "Parcs"
        parques_detalle = "Grands espaces verts avec aires de jeux et promenades. Réduisent la chaleur urbaine et améliorent la santé."
        zonas_deportivas = "Terrains de sport"
        zonas_deportivas_detalle = "Terrains en plein air pour faire du sport. Favorisent l'activité physique et la vie de quartier."
        estadios = "Stade"
        estadios_detalle = "Grande enceinte pour compétitions et événements de masse. Attire du public et de l'argent, mais sature le trafic les jours de match."
        bosques_urbanos = "Forêt urbaine"
        bosques_urbanos_detalle = "Végétation arborée dense en ville. Absorbe le CO2, réduit la chaleur et le bruit et accueille la biodiversité."
        piscinas = "Piscine"
        piscinas_detalle = "Équipement pour nager et se rafraîchir. Favorise le sport et les loisirs, mais consomme beaucoup d'eau."
        huertos_urbanos = "Jardins potagers urbains"
        huertos_urbanos_detalle = "Parcelles où les habitants cultivent des aliments. Favorisent le vivre-ensemble, l'éducation à l'environnement et la consommation locale."
        polideportivos = "Complexe sportif"
        polideportivos_detalle = "Équipement couvert avec terrains et salles pour plusieurs sports. Permet une activité physique toute l'année."
        mensaje_bienvenida = "Bienvenue à Mobilopolis ! Essayez de créer une ville qui respecte les 4 valeurs affichées en haut. Sélectionnez un bâtiment dans le panneau de gauche, découvrez ses valeurs et son effet sur votre ville."
        mensaje_movilidad = "Je pense que nous devons améliorer la mobilité de la ville. Améliorez-la avec des transports en commun, des stations de vélos ou l'autopartage, et évitez de dépendre uniquement de la voiture."
        mensaje_ambiente = "Nous devons protéger l'environnement : j'ai mesuré la qualité de l'air et le bruit, et les résultats sont mauvais. Améliorez-les avec des parcs, des espaces verts et des énergies propres, et éloignez l'industrie des logements."
        mensaje_bienestar = "Nos citoyens ne sont ni heureux ni bien pris en charge. Améliorez la situation avec des écoles, des centres de santé, des logements et des espaces de loisirs et de culture."
        mensaje_recursos = "Attention, il est important de surveiller les ressources : l'eau, l'énergie et les matériaux disponibles. Améliorez-les avec des panneaux solaires, le recyclage et des bâtiments efficaces, sans consommer plus que nécessaire."
        final_mensaje_ok = "Bon travail !!"
        final_mensaje_ok_texto = "Vous avez créé le projet initial d'une ville durable. N'oubliez pas qu'il lui faut santé, éducation, sécurité, logement, énergie et emploi, et qu'il faut protéger l'environnement et ses ressources pour qu'elle puisse prospérer."
        final_mensaje_ko = "Continuez d'essayer"
        final_mensaje_ko_texto = "Réessayez : choisissez différents types de logements, d'entreprises et de services de mobilité. N'oubliez pas les services qui créent de l'emploi et les lieux qui intègrent la nature dans la ville et préservent ses ressources."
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