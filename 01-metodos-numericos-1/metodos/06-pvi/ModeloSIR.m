function [F,dFdY] = ModeloSIR(t,Y)
% Función de prueba de los apuntes
beta=0.01;
nu=0.5;
S0=Y(1); I0=Y(2);

F=[-beta*S0*I0 ; beta*S0*I0-nu*I0 ; nu*I0];

% Siendo sistema de ecuaciones hay que devolver la matriz jacobiana
% Queda pendiente para implementar
dFdY=0;


