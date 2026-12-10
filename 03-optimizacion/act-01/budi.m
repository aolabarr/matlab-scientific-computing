function [x,fx,iter,t] = budi(f,a,b,tol)
% Función de busqueda dicotómica
% INPUT
% f: función anónima de matlab
% a,b: valores del intervalo [a,b]
% tol: condición de parada de tolerancia
% OUTPUT
% x: valor de x donde s da el mínimo
% fx: valor del mínimo f(x)
% iter: nº de itraciones realizadas
% t: tiempo de ejecucuón de la función
format long
tic
eps=10^-7;
iter=0;
if tol <= eps
    fprintf('La tolerancia debe ser mayor que %0.0e o modifiqué el algoritmo\n', eps);
end
while (b-a) >= tol
    x1=(a+b)/2;
    xa=x1-eps/2;
    xb=x1+eps/2;
    fxa=feval(f,xa);
    fxb=feval(f,xb);
    if fxa <= fxb
        b=xb;
    elseif fxa > fxb
        a=xa;
    end
    iter=iter+1;
end
x=(a+b)/2;
fx=feval(f,x);
t=toc;
end