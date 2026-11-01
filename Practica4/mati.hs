data Matrioska = Mati | Cont Matrioska deriving (Eq, Show)

{- 
FUncion: mayorIgual
Descripcion :compara dos matrioskas y devuelve la matrioska q esta adentro 
-}

mayorIgual :: Matrioska -> Matrioska -> Bool
mayorIgual _ Mati            = True
mayorIgual Mati (Cont _)     = False
mayorIgual (Cont a) (Cont b) = mayorIgual a b

{-
Funcion : aplana 
Descripcion : convierte una matrioska animada en una  lista plana de todas las matrioskas que la componen, desde la mas externa hasta la mas interna 
-}

aplana :: Matrioska -> [Matrioska]
aplana Mati     = [Mati]
aplana (Cont m) = Cont m : aplana m 
