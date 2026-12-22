

# README de la practica 5 

## Objetivo

Practicar la recursion en haskell, sobre listas, enteros y funciones auxiliares, tambien comprobar
si las funciones son correctas con pruebas unitarias, HUnit 

## Detalles

**tiempo:** 2 horas y 8 minutos 

**prueba de haskell** Cases: 22  Tried: 22  Errors: 0  Failures: 0

---

# Preguntas 

**Que es la recursion de la cola?**
es cuando la funcion se llama asi misma como lo ultimo que hace, sin dejar nada perndiente,
para lograrlo usa el acumulador que va guardando el resultado en cada paso, cuando se acaba 
la recursion la respuesta ya esta en el acumulador, esto evita que se vayan llenando las 
llamadas de espera, ahorrando memoria 


**Que relacion tienen foldr y foldl con ese tipo de recursion?**
*foldl-* se parece, recorre la lista de izquierda a derecha y va guardando el resultado mientras avanza (con un acumulador)
*foldr-* no es de cola, primero llega hasta el final de la lista y luego va combinando de regreso, asi que deja operaciones pendientes
en cada

---
## Comentarios Extra
vi lo de los 3 commits pero acabe la practica y despues me acorde :pensive:
