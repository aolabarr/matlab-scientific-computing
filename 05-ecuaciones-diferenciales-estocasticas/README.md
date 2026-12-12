# Ecuaciones Diferenciales Estocásticas

Resolución de una ecuación diferencial aleatoria por el método de Montecarlo y comparación con su solución analítica.

## Actividad

| | Tema | Contenido |
|---|---|---|
| [`act-01`](act-01) | Ecuaciones diferenciales aleatorias · Montecarlo | PVI aleatorio de Verhulst (logístico), x′(t) = x(t)(a − b·x(t)), con condición inicial aleatoria X₀ ~ U([0, 1]) y a = 2, b = 1. Se simulan 100 trayectorias a partir de la solución analítica y se aproximan la media E(t) y la varianza V(t) del proceso. Se comparan con las expresiones exactas, obtenidas por integración simbólica respecto de la densidad de X₀ |

El script `act1_montecarlo.m` genera las trayectorias, las funciones de media y varianza y su comparación con la solución analítica. El `informe.pdf` recoge el desarrollo analítico y los resultados.

## Notas

- La muestra de X₀ se genera con `rand` sin semilla fija, así que cada ejecución produce valores distintos de los de la Tabla 1 del informe.
- Solo se publica la primera actividad de la asignatura.

## Requisitos

- MATLAB.
- **Symbolic Math Toolbox**, para E(t) y V(t) analíticas.