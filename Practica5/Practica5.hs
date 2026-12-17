import Data.Char (toUpper)

{-
Funcion: hollerBack 
Definicion: Toma una cadena de minusculas y las devuelve Mayusculas 
-}

hollerBack :: String -> String 
hollerBack  = map toUpper 


{- 
Funcion: decimalBinario 
Definicion: Toma un entero decimal y regresa una lista de enteros en notacion binaria 
-}

decimalBinario :: Int -> [Int]
decimalBinario 0 = [0]
decimalBinario n = reverse (aux n)
  where
    aux 0 = []
    aux m = (m `mod` 2) : aux (m `div` 2)

{- 
Funcion:  replica 
Definicion : toma un entero x, un entero n y devuelve una lista que consta de n aparariciones de x 
-}

replica :: Int -> Int -> [Int]
replica _ 0 = []
replica x n = x : replica x (n - 1)

{- 
Funcion : recuperaElemento 
Definicion : Toma una lista y devuelve el elemento del indice especificado en la lista 
-}

recuperaElemento :: [Int] -> Int -> Int 
recuperaElemento (x:_) 0 = x
recuperaElemento (_:xs) n = recuperaElemento xs (n - 1)

{-
Funcion: rota
Descripcion: Toma una lista y traslada el primer elemento de una lista xs al final, se repite esta accion n veces usando la lista resultante en cada paso 
-}

rota :: [Int] -> Int -> [Int]
rota[] _ = []
rota xs n = rotaAux xs (n `mod` length xs) 
  where 
   rotaAux ys 0 = ys 
   rotaAux (y:ys) k = rotaAux (ys ++ [y]) (k - 1)

{-
Funcion : extranio 
Descripcion : dado un entero positivo regresa una lista de elementos del mismo tipo
Algoritmo : Toma como entrada un entero positivo N, Si N espar, el Algoritmo lo divide sobre dos y si N es impar el algoritmo lo multiplica por tres y agrega uno, el algoritmo repite esto hasta que N es uno, su tarea es simular la ejecucion del algoritmo para un valo dado de N 
-}

extranio :: Int -> [Int]
extranio 1 = [1]
extranio n 
  | even n    = n : extranio (n `div` 2)
  | otherwise = n : extranio (3 * n +1)
