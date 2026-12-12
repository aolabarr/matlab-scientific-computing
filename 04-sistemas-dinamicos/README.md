# Modelado de Sistemas Dinámicos

Modelado de sistemas físicos con Simulink y MATLAB: dinámica no lineal, ajuste de parámetros a datos empíricos y simulación de Montecarlo.

## Actividades

| | Tema | Contenido |
|---|---|---|
| [`act‑01`](act-01) | Modelado de sistemas físicos | Oscilación de una boya cónica flotando en el agua, ÿ = g(1 − a·y³). Se modela en Simulink y se verifica con un RK4 propio. Se calculan la amplitud, el periodo y la frecuencia, las órbitas cerradas en el plano de fases, los puntos fijos y su estabilidad, y el efecto de la densidad (`a` ∈ [1, 16]) y de la posición inicial `y₀` |
| [`act‑02`](act-02) | Sistemas avanzados y estimación de parámetros · *trabajo en grupo* | Problema de los dos cuerpos modelado en Simulink: órbitas relativa y absolutas de las dos masas. La excentricidad `e` se estima a partir de datos empíricos con Parameter Estimator y con `lsqcurvefit`, y la solución se contrasta con `ode45` y con RK4 |
| [`act‑03`](act-03) | Modelos aleatorios y Montecarlo | **1.** Volumen bajo la superficie f(x, y) = x·y por Montecarlo, con la evolución de la media, la desviación y el error frente al número de puntos (valor exacto 136/3). **2.** Péndulo elástico con incertidumbre en la longitud en reposo, L ~ N(0,5; 0,02) m: distribución de la longitud r en el primer paso por θ = 0, simulada en MATLAB (`ode45` con detección de eventos, o RK4) y en Simulink |

Cada carpeta incluye el `informe.pdf` con el planteamiento y los resultados. Los modelos `.slx` no se pueden ver en GitHub; para act-01 y act-02 hay una imagen del modelo (`modelo_simulink.pdf` / `.JPG`).

## Cómo ejecutar

| | Script | Notas |
|---|---|---|
| act‑01 | `act1_main.m` | Ejecuta `Act_1.slx` y `Act_1_solver.m`. Los parámetros del barrido (`a`, `y₀`) se definen al principio de `Act_1_solver.m` |
| act‑02 | `act2_main.m` | **Antes** hay que abrir `act2_model.slx` y pulsar el botón *Callback* del modelo, que define las condiciones iniciales, las masas, `e`, `k` y `tmax` en el *workspace* |
| act‑03 | `act31_main.m`, `act32_matlab.m`, `act32_simulink.m` | El modelo `act32_model.slx` guarda sus parámetros en el *model workspace* y se ejecuta solo |

## Notas

- **act-02.** Trabajo en grupo con Marcelo Meneses Marín, Daniel Ciruelo Sanz, Sergi Subirats Ruiz y Ana Celeste Castro Benítez. `DatosEmpiricos.mat` contiene los datos empíricos proporcionados por la asignatura.
- `RungeKutta.m` es la implementación de RK4 de [Métodos Numéricos I](../01-metodos-numericos-1).

## Requisitos

- MATLAB y **Simulink** (modelos guardados con R2022b).
- **Optimization Toolbox** en `act-02` (`lsqcurvefit`). La estimación con Parameter Estimator requiere **Simulink Design Optimization**.
- **Statistics and Machine Learning Toolbox** en `act-03` (`skewness`, `kurtosis`).
- **Symbolic Math Toolbox** en `act-03` (`int`, para el volumen exacto).