# Practica 6

## *Primer arbol*
```mermaid
   graph TB
   A((4)) --> V1[ ]
   A --> B((3))
   B --> V2[ ]
   B --> C((5))

   classDef oculto fill:none,stroke:none
   class V1,V2 oculto
```
---
## *Segundo arbol* 
```mermaid
   graph TB
   A((3)) --> B((7))
   A --> D((6))
   B --> V1[ ]
   B --> C((12))
   D --> E((11))
   D --> F((10))

   


    classDef oculto fill:none,stroke:none
    class V1, oculto
```
---
## *Tercer arbol*
```mermaid
   graph TB
   A((8)) --> B((6))
   A --> G((15))
   B --> C((1))
   B --> D((7))
   C --> V1[ ]
   C --> E((4))
   E --> F((2))
   E --> V2[ ]

   


 classDef oculto fill:none,stroke:none
 class V1,V2 oculto
```
