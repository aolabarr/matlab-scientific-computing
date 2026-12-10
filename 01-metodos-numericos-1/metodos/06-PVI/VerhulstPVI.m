function [f,dfdy] = VerhulstPVI(t,y)
% Función de prueba de los apuntes
k=3;
p=0.1;
f=(k-p*y).*y;
dfdy=k-2*p*y;
