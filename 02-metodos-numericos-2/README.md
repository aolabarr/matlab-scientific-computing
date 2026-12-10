# Métodos Numéricos Aplicados II

Problemas de contorno unidimensionales y ecuaciones en derivadas parciales: método de disparo, diferencias finitas y esquemas explícito, implícito y de Crank-Nicholson.

## Actividades

| | Tema | Contenido |
|---|---|---|
| [`act-01`](act-01) | Problemas de contorno · método de disparo | Problema de frontera no lineal con condiciones no Dirichlet en ambos extremos, resuelto con disparo y las iteraciones de la secante y de Newton (PVI con `ode45`). Comparación con la solución exacta y(x) = sin(x) |
| [`act-02`](act-02) | Problemas de contorno · diferencias finitas · *trabajo en grupo (Grupo 6)* | Problema lineal con condiciones no Dirichlet resuelto con diferencias finitas centrales. El sistema tridiagonal se resuelve con Crout y con eliminación de Gauss, y se comparan sus tiempos de ejecución para N = 100, 500, 1000 y 5000. Se comprueba con la solución exacta y con el método de disparo (Newton) |
| [`act-03`](act-03) | EDP parabólicas | Variante de la ecuación del calor, uₜ = uₓₓ − uₓ + u, con condiciones de contorno mixtas (no Dirichlet en x = 0 y Dirichlet en x = 1), resuelta con los métodos explícito, implícito y de Crank-Nicholson. Los sistemas lineales se resuelven con el algoritmo de Crout |

En cada carpeta, el ejecutable es el script principal: `exe_act01.m`, `Act2_exe.m` o `Act3_codigo.mlx`. Las funciones `.m` que llama están en la misma carpeta, y el `informe.pdf` recoge el planteamiento y los resultados. En `act-01` y `act-03`, `codigo.pdf` es el anexo de código tal como se entregó.

## Notas

- **act-02.** El código de esta carpeta es mi implementación del problema. El informe es el trabajo del grupo, y su anexo A recoge la implementación de un compañero, que fue la que se entregó.
- **act-03.** Como se indica en el propio informe, el resultado numérico obtenido no fue el correcto. El código se publica tal como quedó.

## Requisitos

- MATLAB (R2020a o posterior, por `renamevars` en `act-03`).
- **Symbolic Math Toolbox** solo para `digits` en `act-01`.