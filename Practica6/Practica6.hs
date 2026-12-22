nVacios :: Arbol a -> Int
nVacios vacio = 1
nVacios (AB _ izq der) = nVacios izq + nVacios der

refleja :: Arbol a -> Arbol a
refleja vacio = vacio   
refleja (AB x izq der) = AB x (refleja der) (refleja izq)

minimo :: Ord a => Arbol a -> a
minimo vacio          = error "El árbol está vacío"
minimo (AB x vacio vacio) = x
minimo (AB x izq vacio)   = min x (minimo izq)
minimo (AB x vacio der)   = min x (minimo der)
minimo (AB x izq der)     = min x (min (minimo izq) (minimo der))
