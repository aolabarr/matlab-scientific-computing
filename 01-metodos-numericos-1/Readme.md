# Métodos Numéricos Aplicados I

Interpolación, integración numérica, problemas de valor inicial y resolución de ecuaciones y sistemas no lineales.

## Actividades

| | Tema | Contenido |
|---|---|---|
| [`act-01`](act-01) | Interpolación | Interpolación lineal a trozos, polinomio de Newton y polinomio de Hermite sobre un conjunto de 8 puntos |
| [`act-02`](act-02) | Integración numérica | Longitud de curva, área y volumen de una semiesfera con trapecio, Simpson 1/3 y Gauss-Legendre, simples y dobles |
| [`act-03`](act-03) | Problemas de valor inicial · *trabajo en grupo (Grupo 7)* | Oscilador forzado en resonancia, ecuación rígida (Euler explícito frente a implícito) y oscilador de Van der Pol (Adams-Bashforth de orden 2 y 4) |

Cada actividad incluye los *Live Scripts* (`.mlx`), sus funciones auxiliares (`.m`) y el `informe.pdf` con los resultados.

## Biblioteca de métodos

Implementaciones propias de los métodos de la asignatura. Cada carpeta es autocontenida e incluye un script `ejemplo*.m` con casos resueltos.

| Tema | Métodos |
|---|---|
| [`03 · Interpolación`](metodos/03-interpolacion) | Polinomios de Lagrange, Newton (diferencias divididas) y Hermite; splines cúbicos naturales y sujetos |
| [`05 · Integración`](metodos/05-integracion) | **Newton-Cotes:** trapecio y Simpson 1/3, para funciones, tablas de datos e integrales dobles<br>**Cuadraturas de Gauss:** Legendre, Chebyshev (simples y dobles) y Laguerre en intervalos [a, ∞)<br>**Nodos y pesos** de Legendre, Chebyshev, Laguerre y Hermite a partir de la recurrencia de los polinomios ortogonales |
| [`06 · Problemas de valor inicial`](metodos/06-pvi) | **Un paso:** Euler explícito, Heun y Runge-Kutta 4<br>**Implícitos:** Euler implícito y trapecio, con Newton-Raphson<br>**Multipaso:** Adams-Bashforth de orden 2, 3 y 4 y Adams-Moulton de 2 pasos<br>**Modelos:** Malthus, Verhulst, SIR y péndulo |
| [`08 · Sistemas lineales`](metodos/08-sistemas-lineales) | Método iterativo de Jacobi, comparado con Gauss-Jordan |
| [`09 · Ecuaciones no lineales`](metodos/09-ecuaciones-no-lineales) | Newton, secante, Steffensen, Traub, Ostrowski, Jarratt, trapecios, Halley, Chebyshev y Super-Halley, con cálculo del orden de convergencia computacional (ACOC) |
| [`10 · Sistemas no lineales`](metodos/10-sistemas-no-lineales) | Newton, Traub, Jarratt, Golden Ratio, NA y RN para sistemas, con el jacobiano calculado de forma simbólica |

> Los temas 9 y 10 parten de la estructura del código de la asignatura (Newton, secante, Traub, Golden Ratio y Jarratt). El resto de métodos y la adaptación a sistemas definidos en fichero son propios.

## Tareas

| | Contenido |
|---|---|
| [`EspiralCornu.m`](tareas/EspiralCornu.m) | Espiral de Cornu a partir de las integrales de Fresnel |
| [`MapaLogistico.m`](tareas/MapaLogistico.m) | Diagrama de bifurcación del mapa logístico |

## Requisitos

- MATLAB con **Symbolic Math Toolbox** (se usa `syms` en la mayoría de los métodos).
- **Curve Fitting Toolbox** para los splines cúbicos naturales (`csape`).