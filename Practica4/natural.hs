data Natural = Cero | S Natural deriving (Eq, Show)

data Entero = Zero | Succ Entero | Neg Entero deriving (Eq, Show)

data Matrioska = Mati | Cont Matrioska deriving (Eq, Show)

{- 
Funcion : a_natural
Descipcion : convierte un entero no negativo a  Natural 
-}

a_natural :: Int -> Natural 
a_natural 0 = Cero 
a_natural  n 
  | n > 0    = S (a_natural (n - 1))

{-
Funcion : a_entero 
Decripcion : lleva un dato Natural a su valor entero 
-}

a_entero :: Natural -> Int 
a_entero Cero = 0
a_entero (S n) = 1 + a_entero n

{-
Funcion : sumaNat 
Descripcion : Suma dos naturales quitando una S al primmero  y poniendola al resultado
-}

sumaNat :: Natural -> Natural -> Natural 
sumaNat Cero m = m 
sumaNat (S n) m = S (sumaNat n m)

{-
Funcion : multNat
Descripcion : Multiplica dos naturales sumando el segundo tantas veces como indique el primero 
-}

multNat :: Natural -> Natural -> Natural 
multNat Cero _ = Cero 
multNat (S n) m = sumaNat m (multNat n m)

{-
Funcion : potenciaNat 
Descripcion : eleva el primer natural a la potencia del segundo multiplicando la base tantas veces como indique el exponente 
-}
 

potenciaNat :: Natural -> Natural -> Natural 
potenciaNat _ Cero = S Cero 
potenciaNat b (S n) = multNat b (potenciaNat b n)

{-
Funcion : facNat
Descripcion : devuelve el factorial de un natural dado
-}

facNat :: Natural -> Natural 
facNat Cero = S Cero 
facNat (S n) = multNat (S n) (facNat n)
