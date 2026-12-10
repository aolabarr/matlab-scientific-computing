function [x,fx,iter,t] = rein(f,a,b,tol,alfa,beta,maxiter)
% Función del método de las Rectas Inexactas
% INPUT
% f: función anónima de matlab
% a,b: valores del intervalo [a,b]
% tol: condición de parada de tolerancia
% alfa: parámetro de condición de Armijo
% beta: parámetro de condición de Goldstein
% maxiter: condición de parada de nº máximo de iteraciones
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
f=matlabFunction(f); 
iter=0;  
xk=(a+b)/2;
while abs(df(xk)) > tol && iter < maxiter
    dk=-sign(df(xk));
    lambda=1;
    while ~(f(xk+lambda*dk) < (f(xk)+alfa*lambda*df(xk)*dk) && beta*df(xk)*dk < df(xk+lambda*dk)*dk)
        lambda=0.5*lambda;
    end
    xk=xk + dk*lambda;
    iter=iter+1;          
end
if iter >= maxiter
    if ~isa(f,"string")
        fprintf("función %s",func2str(f))
    else
        fprintf("%s\n",f)
    end
    fprintf("Método recta inexactas > %d iteraciones\n", maxiter)
end
x=xk;
fx=f(x);
t=toc;
end





