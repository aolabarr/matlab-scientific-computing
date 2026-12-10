function [x,fx,iter,t] = incu(f,a,b,tol,maxiter)
% Función de Interpolación Cuadratica
% INPUT
% f: función anónima de matlab
% a,b: valores del intervalo [a,b]
% tol: condición de parada de tolerancia
% maxiter: condición de parada de nº máximo de iteraciones
% OUTPUT
% x: valor de x donde s da el mínimo
% fx: valor del mínimo f(x)
% iter: nº de itraciones realizadas
% t: tiempo de ejecucuón de la función
format long
tic
iter=0;
xm=(b+a)/2;
while (b-a) > tol && iter < maxiter
    xi=[a xm b];
    fi=[feval(f,a) feval(f,xm) feval(f,b)];
    coefs = polyfit(xi, fi, 2);
    %coefs = PolinomioLagrange(xi,fi);
    x_min=-coefs(2)/(2*coefs(1));
    if abs(x_min - xm) < tol
        break
    end
    if x_min <= xm
        if feval(f,x_min) <= feval(f,xm)
            b=xm;
            xm=x_min;
        else
            a=x_min;
        end
    else
        if feval(f,x_min) <= feval(f,xm)
            a=xm;
            xm=x_min;
        else
            b=x_min;
        end
            
    end
    iter=iter+1;
end
if iter >= maxiter
    if ~isa(f,"string")
        fprintf("función %s",func2str(f))
    else
        fprintf("%s\n",f)
    end
    fprintf("Interpolación cuadrática > %d iteraciones\n", maxiter)
end
x=x_min;
fx=feval(f,x);
t=toc;
end