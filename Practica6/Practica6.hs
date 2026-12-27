module Practica6 where

import Auxiliar

data Recorrido = InOrden | PreOrden | PostOrden  

{- 
Funcion: nVacios 
Descripcion: devuelve el total de nodos vacios en un arbol 
-}
nVacios :: Arbol a -> Int
nVacios Vacio = 1
nVacios (AB _ izq der) = nVacios izq + nVacios der

{- 
Funcion: refleja 
Descripcion: hace que los subarboles izquierdos se vuelvan subarboles derechos y viceversa
-}
refleja :: Arbol a -> Arbol a
refleja Vacio = Vacio   
refleja (AB x izq der) = AB x (refleja der) (refleja izq)

{-
Escogi minimo
Funcion: minimo
Descripcion: devuelve el elemento mínimo en un árbol
-}
minimo :: Ord a => Arbol a -> a
minimo Vacio          = error "El árbol está vacío"
minimo (AB x Vacio Vacio) = x
minimo (AB x izq Vacio)   = min x (minimo izq)
minimo (AB x Vacio der)   = min x (minimo der)
minimo (AB x izq der)     = min x (min (minimo izq) (minimo der))

{-
Funcion: recorrido 
Descripcion: devuelve una lista con los elementos de un arbol de acuerdo a alguno de los
tres recorridos:
-InOrden
-PreOrden
-PostOrden
-}

recorrido :: Arbol a -> Recorrido -> [a]
recorrido Vacio _ = []
recorrido (AB x izq der) InOrden =
    recorrido izq InOrden ++ [x] ++ recorrido der InOrden
recorrido (AB x izq der) PreOrden =
    [x] ++ recorrido izq PreOrden ++ recorrido der PreOrden
recorrido (AB x izq der) PostOrden =
    recorrido izq PostOrden ++ recorrido der PostOrden ++ [x]


{- 
Funcion: listaArbol
Descripcion: devuelve un arbol a partir de una lista de elementos
-}

listaArbol :: Ord a => [a] -> Arbol a
listaArbol xs = insertarLis xs Vacio 

--cuando la lista no esta ordenada los elementos se reparten en ambos lados y el arbol queda mas bajo, aunque no necesariamente balanceado. 
--cuando la lista esta ordenada, todos caen del mismo lado y el arbol queda como una linea, asi que buscar elementos toma mas tiempo.

{-
Funcion: esBalanceado
Descripcion: devuelve True si el arbol esta balanceado, False en caso contrario
-}
esBalanceado :: Arbol a -> Bool
esBalanceado Vacio = True
esBalanceado (AB _ izq der) =
    abs (altura izq - altura der) <= 1 
    && esBalanceado izq
    && esBalanceado der
