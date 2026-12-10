function [Xi, Ci] = xcGaussChevyshev(n)
% función para cálcular los nodos Xi y los constantes de pesos Ci
% de la cuadratura de Gauss-Legendre partiendo de un valor n que representa
% el grado del pólinomio.

syms x
P{1}=1; % P0(x)=1
P{2}=x; % P1(x)=x
for k=1:n-1
    P{k+2}=2*x*P{k+1}-P{k};
end
Xi=double(solve(P{n+1}==0,x));
Ci=pi/n;
end