module Auxiliar where 

{-
 Funcion: auxBin
 Definicion: devuelve los residuos de dividir entre 2 del menos al mas significativo 
-}

auxBin :: Int -> [Int]
auxBin 0 = []
auxBin m = (m `mod` 2) : auxBin (m `div` 2)

{-
Funcion: auxMayus
Definicion: toma un caracter y si es una letra minuscula (a-z) devuelve su version en mayuzcula
cualquier otro caracter se queda igual 
-}

auxMayus :: Char -> Char 
auxMayus c
  | c >= 'a' && c <= 'z' = toEnum (fromEnum c - 32)
  | otherwise            = c
