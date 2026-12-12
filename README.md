# matlab-scientific-computing

Cálculo científico en MATLAB y Simulink: actividades del Máster Universitario en Ingeniería Matemática y Computación (UNIR), cursado entre 2023 y 2025.

Métodos numéricos, ecuaciones diferenciales ordinarias y en derivadas parciales, optimización, modelado de sistemas dinámicos y simulación de Montecarlo, con implementaciones propias de los algoritmos y un informe por actividad.

## Asignaturas

| Asignatura | Actividades | Temas principales |
|---|---|---|
| [**01 · Métodos Numéricos Aplicados I**](01-metodos-numericos-1) | 3 + biblioteca de métodos | Interpolación (Newton, Hermite, splines), integración numérica (trapecio, Simpson, cuadraturas gaussianas), PVI (Euler, Runge-Kutta, Adams), sistemas lineales (Jacobi), ecuaciones y sistemas no lineales con orden de convergencia |
| [**02 · Métodos Numéricos Aplicados II**](02-metodos-numericos-2) | 3 | Problemas de contorno (método de disparo con secante y Newton, diferencias finitas, Crout vs Gauss) y EDP parabólicas (explícito, implícito, Crank-Nicholson) |
| [**03 · Optimización**](03-optimizacion) | 3 | Optimización unidimensional (dicotomía, interpolación cuadrática, Newton, rectas inexactas), método del gradiente (superficie de área mínima) y agente viajero (fuerza bruta vs Held-Karp) |
| [**04 · Modelado de Sistemas Dinámicos**](04-sistemas-dinamicos) | 3 | Modelos en Simulink de sistemas no lineales (boya flotante, problema de los dos cuerpos), estimación de parámetros con datos empíricos y simulación de Montecarlo |
| [**05 · Ecuaciones Diferenciales Estocásticas**](05-ecuaciones-diferenciales-estocasticas) | 1 | Ecuación diferencial aleatoria (Verhulst) por Montecarlo y comparación con la media y la varianza analíticas |

Cada asignatura tiene su propio README con el detalle de las actividades, cómo ejecutarlas y los toolboxes necesarios.

## Estructura

```
matlab-scientific-computing/
├── 01-metodos-numericos-1/
│   ├── act-01/ … act-03/
│   ├── metodos/        # biblioteca de métodos por tema, con un ejemplo de uso en cada uno
│   └── tareas/
├── 02-metodos-numericos-2/
├── 03-optimizacion/
├── 04-sistemas-dinamicos/
└── 05-ecuaciones-diferenciales-estocasticas/
```

Cada carpeta `act-XX` contiene:
- el **script principal** (`.m` o `.mlx`) y las funciones que usa, todos en la misma carpeta;
- los modelos de **Simulink** (`.slx`), cuando los hay;
- el **`informe.pdf`** con el planteamiento, los resultados y su análisis.

## Cómo verlo

- **Sin MATLAB:** el `informe.pdf` de cada actividad muestra el desarrollo y los resultados. Los ficheros `.m` se leen directamente en GitHub. Los `.mlx` y `.slx` no se pueden ver en GitHub, y por eso cada actividad incluye el informe (y, en algunos casos, el código o el modelo exportado a PDF o imagen).
- **Con MATLAB:** abre la carpeta de la actividad como carpeta actual y ejecuta el script principal.

Requisitos generales: MATLAB R2022b o posterior. Según la actividad se usan **Simulink**, **Symbolic Math Toolbox**, **Optimization Toolbox**, **Statistics and Machine Learning Toolbox** y **Curve Fitting Toolbox**; cada README lo detalla.

## Autoría

El código es de elaboración propia, salvo lo que se indica en cada README:
- **Trabajos en grupo:** MNA I act-03, MNA II act-02, Optimización act-02 y Sistemas Dinámicos act-02. Los integrantes figuran en cada informe.
- **Código de terceros:** la función de Held-Karp de MATLAB File Exchange (Optimización act-03), con su autor y enlace.
- **Datos y funciones del enunciado:** algunos ficheros proporcionados por la asignatura, necesarios para ejecutar las actividades, están señalados en cada README.

No se incluye material docente de la universidad, como las soluciones del profesorado o los exámenes.

## Otros repositorios del máster

- [python-machine-learning](https://github.com/aolabarr/python-machine-learning): ejercicios y actividades de Python y Machine Learning.