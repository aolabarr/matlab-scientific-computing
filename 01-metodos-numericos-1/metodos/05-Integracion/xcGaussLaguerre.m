function [Xi, Ci] = xcGaussLaguerre(n)
% función para cálcular los nodos Xi y los constantes de pesos Ci
% de la cuadratura de Gauss-Laguerre partiendo de un valor n que representa
% el grado del pólinomio.

syms x
P{1}=1; % P0(x)=1
P{2}=1-x; % P1(x)=1-x
for k=1:n
    P{k+2}=(2*(k-1)+3-x)*P{k+1}-k^2*P{k};
end
Xi=double(solve(P{n+1}==0,x));
aux=(subs(P{n+2},x,Xi)).^2;
Ci=double((factorial(n))^2.*Xi./aux);
end