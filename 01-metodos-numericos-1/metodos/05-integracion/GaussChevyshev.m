function I=GaussChevyshev (F,a,b,n)
% Función que cálcula la integral con el método de Gauss-Legendre
% en el intervalo [a,b] y con polinomio de grado n
% Parametros de entrada
% F    función simbólica de la función a integrar (Función completa)

% Cambio de variable
% x=(b-a)/2*y+(b+a)/2
% dx=(b-a)/2*dt

syms x y
x1=1/2*(y*(b-a)+a+b);
Fy=((b-a)/2)*subs(F,x,x1)*sqrt(1-y^2);
Fy=matlabFunction(Fy);  % Convertir función simbólica a función anónima

% Factores de ponderación y argumentos
[X, C] = xcGaussChevyshev(n);

% Integración
I=0;
for i=1:n
    I=I+C.*Fy(X(i));
end
I=double(I);