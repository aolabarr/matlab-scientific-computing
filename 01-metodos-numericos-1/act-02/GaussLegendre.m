function I=GaussLegendre (F,a,b,n)
% Función que cálcula la integral con el método de gauss-Legendre
% en el intervalo [a,b] y con polinomio de grado n

% Cambio de variable
% x=(b-a)/2*y+(b+a)/2
% dx=(b-a)/2*dt

syms x t
x=1/2*[t*(b-a)+a+b];
Fz(t)=((b-a)/2)*F(x);
Fz=matlabFunction(Fz);  %Convertir función simbólica a función anónima

% Factores de ponderación y argumentos
[X, C] = xcGaussLegendre(n);

% Integración
I=0;
for i=1:n
    I=I+C(i).*Fz(X(i));
end
I=double(I);