clear
clc
close all

A=[10 -1 2 0; -1 11 -1 3; 2 -1 10 -1; 0 3 -1 8];
b=[6; 25; -11; 15];
tol=10^(-3);
maxiter=100;

% Gauss Jordan
c=rref([A b]);
sol_GJ=c(:,end);
% Crammer
Sol_CR=A\b;
% Jacobi
x0=[0 0 0 0]';
[x,iter] = Jacobi(A,b,x0,tol,maxiter);

disp("Gauss-Jordan")
disp(sol_GJ')
disp("Jacobi")
disp(x')
disp("nº de iteraciones")
disp(iter)