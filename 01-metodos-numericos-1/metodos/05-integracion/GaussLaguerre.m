function I=GaussLaguerre (F,a,b,n)
% Función que cálcula la integral con el método de Gauss-Laguerre
% de la función g(x)=exp(-b*x)*f(x)
% en el intervalo [a,INF] y con polinomio de grado n
% Parametros de entrada
% F     la parte f(x) de la función a integrar (Función simbólica)
% a     Valor inferior del intervalo
% b     factor multiplicador en el exponente

% Cambio de variable
% x=z+a
% dx=dz
syms x

F=matlabFunction(F);  % Convertir función simbólica a función anónima
% Factores de ponderación y argumentos
[X, C] = xcGaussLaguerre(n);

% Integración
I=exp(-b*a)/b*sum(C.*F(X/b+a));
I=double(I);