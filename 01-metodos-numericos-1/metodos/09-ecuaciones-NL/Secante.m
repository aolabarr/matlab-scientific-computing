%--------------------------------------------------
function [ACOC,sol,iter]=Secante(f,x0,x1,tol,maxiter)
%-----------------------------------------------
    iter=1;
    k=1;
    error_x=tol+1; % error inicial
    error_f=tol+1;
    while (error_x(end)>tol && error_f(end)>tol)
        df=(f(x1)-f(x0))/(x1-x0);   % aproximación de la derivada
        x = x0-f(x0)/df;             
        error_x(iter,1)=abs(x-x0);  %error en la iteración k
        error_f=abs(f(x));          % valor de la función en la iteración k 
        x0 = x1;
        x1 = x;

        sol=x;                         %solución en la iteración k
        if (iter>maxiter)
            fprintf('No converge(Secante): %d iteraciones.\n',maxiter);
            break
        end
        iter=iter+1;
        k=k+1;
    end
    % orden de convergencia computacional
    if length(error_x)>2
        ACOC= log(error_x(end)./error_x(end-1))./log(error_x(end-1)./error_x(end-2));
    end
end