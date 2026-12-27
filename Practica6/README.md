# Practica 6

### Objetivo 

Aprender a hacer árboles en Markdown con Mermaid e implementar funciones recursivas sobre árboles en Haskell


### Tiempo requerido 

Aproximadamente 2 horas 30 
dividido en 3 dias 


---

## Actividades

- *De acuerdo con el ejemplo de la función foldl o foldr, ¿el árbol resultante
es un BST balanceado?*

   No, no esta balanceado, porque el fold inserta los elementos uno por uno sin reorganizar y todos quedan en el mismo lado 

- *De manera conceptual, ¿cuál sería la idea para que foldr o foldl nos ayude
a insertar BST balanceados?*

   Usar el fold con un funccion de insercion que revise las alturas de los subarboles y haga rotaciones si el arbol esta desbalanceado, asi el arbol acumulado queda balanceado 

- ¿Cuáles son las ventajas que tienen las funciones foldl sobre foldr?

   La version estricta 'foldl' usa menos memoria, procesa de izquierda a derecha con un acumulador, siendo esto natural para una lista


- ¿Cuáles son las ventajas que tienen las funciones foldr sobre foldl?

   Conserva el orden al construir listas, puede detenerse antes y funciona con listas infinitas, si la funcion no necesita del resto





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

1. *¿Qué sucede cuando la lista no está ordenada y cuando lo está?*

   Cambia la forma del arbol segun el orden en que se ponen los elementos, si la lista esta ordenada, queda como una line, sino suele repartirse a ambos lados 

---

## Comentarios Extra

La revision de funciones con HUnit con el comando runhaskell dio:

*Cases: 14  Tried: 14  Errors: 0  Failures: 0*

me pase de commits cuando me di cuenta, hice 4 :worried: 