{-
 Datos de las lineas de metrobus cercanas a mi + la indicada 
 Proyecto de Sofia Hernandez 
-}
module LineasMetrobus where

type Estacion = String


{-
 Esto es la repressentacion del numero de la linea y sus estaciones 
 -}

data Linea = Linea
    { numero :: Int
    , estaciones :: [Estacion]
    } deriving (Show, Eq)

{-
Linea 1, la asignada, Indios Verdes - El Caminero
-}
linea1 :: Linea
linea1 = Linea 1 
  ["Indios Verdes", "Deportivo 18 de Marzo", "Euzkaro", "Portero", "La Raza", "Circuito", "San Simón", "Manuel González", "Buenavista", "El Chopo"
  , "Revolución", "Plaza de la República", "Reforma", "Hamburgo", "Insurgentes"
  , "Durango", "Álvaro Obregón", "Sonora", "Campeche", "Chilpancingo"
  , "Nuevo León", "La Piedad", "Poliforum", "Nápoles", "Colonia del Valle"
  , "Ciudad de los Deportes", "Parque Hundido", "Félix Cuevas", "Río Churubusco"
  , "Teatro Insurgentes", "José María Velasco", "Francia", "Olivo", "Altavista"
  , "La Bombilla", "Doctor Gálvez", "C.U.", "Centro Cultural Universitario"
  , "Perisur", "Villa Olímpica", "Corregidora", "Ayuntamiento"
  , "Fuentes Brotantes", "Santa Úrsula", "La Joya", "El Caminero"]

{-
Linea 3, Tenayuca - Pueblo Santa Cruz Atoyac
-}
linea3 :: Linea
linea3 = Linea 3
  ["Tenayuca", "San José de la Escalera", "Progreso Nacional", "Tres Anegas"
  , "Júpiter", "La Patera", "Poniente 146", "Montevideo", "Poniente 134"
  , "Poniente 128", "Magdalena de las Salinas", "Coltongo", "Cuitláhuac"
  , "Héroe de Nacozari", "Hospital La Raza", "La Raza", "Circuito", "Tolnáhuac"
  , "Tlatelolco", "Ricardo Flores Magón", "Guerrero", "Buenavista", "Mina"
  , "Hidalgo", "Juárez", "Balderas", "Cuauhtémoc", "Jardín Pushkin"
  , "Hospital General", "Doctor Márquez", "Centro Médico", "Obrero Mundial"
  , "Etiopía/Plaza de la Transparencia", "Luz Saviñón", "Eugenia"
  , "División del Norte", "Miguel Laurent", "Pueblo Santa Cruz Atoyac"
  ]

{-
Linea 4, Buenavista - San Lázaro
-}
linea4 :: Linea
linea4 = Linea 4
  [ "Buenavista", "Delegación Cuauhtémoc", "Puente de Alvarado"
  , "Museo de San Carlos", "Hidalgo", "Bellas Artes", "Teatro Blanquita"
  , "República de Chile", "República de Argentina", "Teatro del Pueblo"
  , "Mixcalco", "Ferrocarril de Cintura", "Morelos", "Archivo General"
  , "San Lázaro"
  ]

{-
Linea 6, El Rosario - Villa de Aragón
-}
linea6 :: Linea
linea6 = Linea 6
  [ "El Rosario", "Colegio de Bachilleres 1", "De las Culturas"
  , "Ferrocarriles Nacionales", "UAM Azcapotzalco", "Tecnoparque", "Norte 59"
  , "Norte 45", "Montevideo", "Lindavista Vallejo", "Instituto del Petróleo"
  , "San Bartolo", "Instituto Politécnico Nacional", "Riobamba"
  , "Deportivo 18 de Marzo", "La Villa", "De los Misterios"
  , "Hospital Infantil La Villa", "Delegación Gustavo A. Madero"
  , "Martín Carrera", "Hospital General La Villa", "San Juan de Aragón"
  , "Gran Canal", "Casas Alemán", "Pueblo San Juan de Aragón", "Loreto Fabela"
  , "482", "414", "416 Oriente", "416 Poniente", "Deportivo Los Galeana"
  , "Ampliación Providencia", "Volcán de Fuego", "La Pradera"
  , "Colegio de Bachilleres 9", "Francisco Morazán", "Villa de Aragón"
  ]

{-
Lineas registradas en el proyecto, 1, 3, 4 y 6
-}
lineas :: [Linea]
lineas = [linea1, linea3, linea4, linea6]