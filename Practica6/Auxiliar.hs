module Auxiliar where

data Arbol a = Vacio | AB a (Arbol a) (Arbol a)
  deriving (Eq, Ord, Show)
  
{-
Auxiliar: insertar
Descripcion: mete los elementos en el arbol de busqueda
-}
insertar :: Ord a => a -> Arbol a -> Arbol a
insertar y Vacio = AB y Vacio Vacio
insertar y (AB x izq der)
  | y < x     = AB x (insertar y izq) der
  | otherwise = AB x izq (insertar y der)

{-
Auxiliar: insertarLis
Descripcion: mete los elementos de la lista uno por uno
-}
insertarLis :: Ord a => [a] -> Arbol a -> Arbol a
insertarLis [] arbol = arbol
insertarLis (y:ys) arbol = insertarLis ys (insertar y arbol)

{-
Auxiliar: altura
Descripcion: saca la altura de un árbol
-}
altura :: Arbol a -> Int
altura Vacio = 0
altura (AB _ izq der) = 1 + max (altura izq) (altura der)
