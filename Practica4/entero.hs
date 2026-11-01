data Entero = Zero | Succ Entero | Neg Entero deriving (Eq, Show)

mayorEnt :: Entero -> Entero -> Bool
mayorEnt Zero Zero         = False
mayorEnt (Succ _) Zero     = True
mayorEnt Zero (Succ _)     = False
mayorEnt (Neg _) Zero      = False
mayorEnt Zero (Neg _)      = True
mayorEnt (Neg _) (Succ _)  = False
mayorEnt (Succ _) (Neg _)  = True
mayorEnt (Succ n) (Succ m) = mayorEnt n m
mayorEnt (Neg n) (Neg m)   = mayorEnt m n


sumaEnt :: Entero -> Entero -> Entero
sumaEnt Zero Zero         = Zero
sumaEnt Zero (Succ m)     = Succ m
sumaEnt Zero (Neg m)      = Neg m
sumaEnt (Succ n) Zero     = Succ n
sumaEnt (Neg n) Zero      = Neg n
sumaEnt (Succ n) (Succ m) = Succ (sumaEnt n (Succ m))
sumaEnt (Neg n) (Neg m)   = Neg (sumaEnt n m)
sumaEnt (Succ n) (Neg m)  = if Succ n == m then Zero else restaEnt (Succ n) m
sumaEnt (Neg n) (Succ m)  = if n == Succ m then Zero else restaEnt (Succ m) n

restaEnt :: Entero -> Entero -> Entero
restaEnt Zero Zero        = Zero
restaEnt (Succ n) Zero    = Succ n
restaEnt (Neg n) Zero     = Neg n
restaEnt Zero (Neg m)     = m
restaEnt Zero (Succ m)    = Neg (Succ m)
restaEnt (Succ n) (Succ m)
  | Succ n == Succ m             = Zero
  | mayorEnt (Succ n) (Succ m)   = restaEnt n m
  | otherwise                    = Neg (restaEnt m n)
restaEnt (Neg n) (Neg m)  = sumaEnt (Neg n) m
restaEnt (Succ n) (Neg m) = sumaEnt (Succ n) m
restaEnt (Neg n) (Succ m) = Neg (Succ (sumaEnt n m))

negaEnt :: Entero -> Entero
negaEnt Zero     = Zero
negaEnt (Succ n) = Neg (Succ n)
negaEnt (Neg n)  = n

multiEnt :: Entero -> Entero -> Entero
multiEnt Zero _     = Zero
multiEnt _ Zero     = Zero
multiEnt (Succ n) m = sumaEnt m (multiEnt n m)
multiEnt (Neg n) m  = negaEnt (multiEnt n m)
