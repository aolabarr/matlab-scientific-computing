function [F,dFdY] = PenduloPVI(t,Y)
% Función de prueba de los apuntes
g=9.8;
L=1;
Y1=Y(1); Y2=Y(2);

F=[Y2 ; g/L*sin(Y1)];

% Siendo sistema de ecuaciones hay que devolver la matriz jacobiana
% Queda pendiente para implementar
dFdY=0;


