function [x,fx,iter,t] = new(f,a,b,tol)
% Funcion de Newton-Raphson
% INPUT
% f: función anónima de matlab
% a,b: valores del intervalo [a,b]
% tol: condición de parada de tolerancia
% OUTPUT
% x: valor de x donde s da el mínimo
% fx: valor del mínimo f(x)
% iter: nº de itraciones realizadas
% t: tiempo de ejecucuón de la función
tic
syms x                             
format long
f=sym(f(x));
df=matlabFunction(diff(f));
d2f=matlabFunction(diff(f,2));
f=matlabFunction(f);
error=1;   
iter=0;  
x0=(a+b)/2;
while error > tol
     xk=x0-(df(x0)/d2f(x0));   % Iteración de Newton 
     error=abs(xk-x0);         % Calculamos el porcentaje de error
     x0=xk;                    % Actualizamos el término x_k
     iter=iter+1;              % Actualizamos el contador
end
x=xk;
fx=f(x);
t=toc;
end





