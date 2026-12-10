%-----------------------------------------------
function [ACOC,sol,iter]=SuperHalley(f,df,d2f,x0,tol,maxiter)
%-----------------------------------------------
    iter=1;
    error_x=tol+1; % error inicial
    error_f=tol+1;
    while (error_x(end)>tol && error_f(end)>tol)
        Lf=f(x0)*d2f(x0)/df(x0);
        x = x0-f(x0)/df(x0)*(1+(Lf/(2*(Lf-1))));
        error_x(iter,1)=abs(x-x0); % error en la iteración k
        error_f=abs(f(x));         % valor de la función en la iteración k 
        x0=x;
        sol=x;                     %solución en la iteración k
        if (iter>maxiter)
            fprintf('No converge (Super Halley): %d iteraciones.\n',maxiter);
            break
        end
        iter=iter+1;
    end
    % orden de convergencia computacional aproximado (REVISAR)
    if length(error_x)>2
        ACOC= log(error_x(end)./error_x(end-1))./log(error_x(end-1)./error_x(end-2));
    end
end