# Reflexión de la práctica

> Archivos de la práctica: `natural.hs` (tipo `Natural`), `entero.hs` (tipo `Entero`) y `mati.hs` (tipo `Matrioska`). La comparación se hace principalmente entre `natural.hs` y `entero.hs`.

## 1. Diferencia entre las operaciones y manejo de casos

**`natural.hs`** (`Cero | S Natural`) no tiene signo y solo tiene dos constructores:

- Cada función tiene únicamente **dos casos**: `Cero` (caso base) y `S n` (caso recursivo). Así se resuelven `sumaNat`, `multNat`, `potenciaNat` y `facNat`, con recursión directa sobre un argumento.
- No es necesario comparar números ni cambiar signos.
- Todos los valores del tipo son números válidos, por lo que no existen representaciones inválidas.
- El único caso problemático es `a_natural` con un número negativo, que se maneja con `error`.

**`entero.hs`** (`Zero | Succ Entero | Neg Entero`) añade el signo:

- Las operaciones binarias deben considerar **todas las combinaciones de signo** (`Zero`, `Succ` y `Neg` en cada argumento), llegando a 9 casos en `mayorEnt`, `sumaEnt` y `restaEnt`.
- `sumaEnt` y `restaEnt` son **mutuamente recursivas**: sumar números de signo distinto se reduce a una resta, y restar con signo se reduce a una suma (por ejemplo, `a - (-b) = a + b`).
- `multiEnt` usa la función auxiliar `negaEnt` para manejar el signo del primer factor.
- El tipo permite valores sin sentido como `Neg Zero` o `Neg (Neg x)`. Las funciones **suponen** que `Neg` solo se aplica a `Succ _`, y el tipo no lo garantiza.

**Resumen:** en `natural.hs` los casos se reducen a base y recursión; en `entero.hs` hay que separar por signo y apoyarse en funciones auxiliares.

## 2. ¿Por qué `mayorEnt` está en `entero.hs`?

Porque la resta de enteros necesita saber **cuál de los dos números es mayor** para decidir el signo del resultado. En `restaEnt (Succ n) (Succ m)`:

- Si el primero es mayor, el resultado es positivo: `restaEnt n m`.
- Si es menor, el resultado es negativo: `Neg (restaEnt m n)`.

Sin `mayorEnt` no se podría decidir cuál de los dos casos aplica. Además, como `sumaEnt` con signos distintos depende de `restaEnt`, `mayorEnt` termina siendo la base de las tres operaciones.

En `natural.hs` no hace falta, porque ahí no existen resultados negativos.

## 3. Implementación que conservaría

Me quedaría con **`entero.hs`**, por las siguientes razones:

- **Es más general:** los naturales son un subconjunto de los enteros (`Zero`, `Succ ...`), así que `Entero` representa todo lo que `Natural` representa y además los negativos.
- **La resta es cerrada:** con `Natural`, `2 - 3` no tiene resultado; con `Entero` sí.
- **Reutiliza el trabajo:** con las mismas operaciones se pueden definir potencia o factorial sobre los positivos.

**Desventajas:**

- Es más compleja, con más casos y más posibilidad de errores.
- Permite valores inválidos (`Neg Zero`).

`natural.hs` sería preferible si solo se necesitaran números no negativos, ya que es más simple, más fácil de probar y no tiene estados inválidos. Sin embargo, al tener que elegir una sola implementación, `entero.hs` cubre más situaciones y es la opción más útil.
