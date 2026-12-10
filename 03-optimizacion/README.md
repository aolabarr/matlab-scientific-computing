# Optimización

Optimización unidimensional, optimización sin restricciones con el método del gradiente y optimización combinatoria con el problema del agente viajero.

## Actividades

| | Tema | Contenido |
|---|---|---|
| [`act-01`](act-01) | Optimización unidimensional | Búsqueda del primer mínimo local positivo de cuatro funciones con búsqueda dicotómica, interpolación cuadrática, Newton-Raphson y rectas inexactas (condiciones de Armijo y Goldstein). Una de las funciones es numérica: el resultado de un PVI con `ode45`, que se interpola con un polinomio para poder derivarla. Se comparan mínimos, iteraciones y tiempos de ejecución |
| [`act-02`](act-02) | Optimización sin restricciones · *trabajo en grupo* | Superficie de revolución de área mínima. El funcional se discretiza con la regla del trapecio y se minimiza con el método del gradiente, con búsqueda dicotómica del paso. La solución se compara con la catenaria analítica para distintos tamaños de discretización |
| [`act-03`](act-03) | Problema del agente viajero | Ruta mínima de reparto en un grafo ponderado no completo de 8 vértices, resuelta por fuerza bruta (con y sin filtrado de soluciones factibles) y con el algoritmo de Held-Karp. Se comparan los tiempos y el orden de complejidad, O(n!) frente a O(n²·2ⁿ) |

En cada carpeta, el script principal es `act1_main.m`, `act2_main.m` o `act3_main.m`, y el `informe.pdf` recoge el planteamiento y los resultados.

## Notas

- **act-01.** `funcionrr.m` (la función numérica del péndulo forzado) viene con el enunciado. `act1_fx.m` dibuja las funciones en un intervalo amplio para localizar los mínimos.
- **act-02.** Trabajo en grupo con Marcelo Meneses Marín, Daniel Ciruelo Sanz, Sergi Subirats Ruiz y Ana Celeste Castro Benítez.
- **act-03.** La fuerza bruta es una implementación propia. Para Held-Karp se usa la función de [Elad Kivelevitch en MATLAB File Exchange](https://www.mathworks.com/matlabcentral/fileexchange/31454-dynamic-programming-solution-to-the-tsp), incluida en el script con su cabecera original. El informe compara además con una versión de Held-Karp proporcionada en la asignatura (`act3_Held_Karp.m`), que no se publica.

## Requisitos

- MATLAB.
- **Symbolic Math Toolbox** en `act-01`: `new.m` y `rein.m` calculan las derivadas de forma simbólica.
- **Optimization Toolbox** en `act-02`: `fsolve` para la solución analítica de la catenaria.