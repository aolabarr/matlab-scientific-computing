% EJERCICIO 2
% Ejercicios de la Universidad de Oviedo
% Tema de interpolación: ejercicio 1
clear
clc
close

f=@(t) 1./(1+t).^2;
a=5;

xi=[0 4 9];
fi=f(xi);

[coefs,p] = PolinomioLagrange(xi,fi);

fa=f(a);
pa=p(a);
error=abs(pa-fa);

syms x
eps=(-24*(1+x)^(-5))*x*(x-4)*(x-9)/6;
eps=simplify(eps);
figure
plot(linspace(0.1,0.3),subs(eps,x,linspace(0.1,0.3)));
eps_prima=simplify(diff(eps));
res=double(solve(eps_prima==0));
res1=res(1);
error_cota=double(subs(eps,x,res1));