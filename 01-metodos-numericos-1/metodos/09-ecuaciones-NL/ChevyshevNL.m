%-----------------
function [ACOC,sol,iter]=ChevyshevNL(F,DF,DDF,x0,tol,maxiter)
%-----------------------------------------------
    iter=1;
    error_x=tol+1; % error inicial en los valores de xn
    error_f=tol+1; % error en los valores de f(xn)
    while (error_x(end)> tol && error_f(end)>tol)
        LF = (F(x0)*DDF(x0))/(DF(x0)^2);
        x = x0 - F(x0)/DF(x0)*(1+LF/2);            % iteración principal del mapa de Newton
        error_x(iter,1)=abs(x-x0);           % error en la iteración k
        error_f=abs(F(x));                   % valor de la función en la raíz obtenida en la iteración k 
        x0 = x;
        sol=x;                         %solución en la iteración k
        if (iter>maxiter)
            fprintf('Method failed after %d iterations. \n',maxiter);
            break
        end
        iter=iter+1;
    end
    % orden de convergencia computacional aproximado
    if length(error_x)>2
        ACOC= log(error_x(3:end)./error_x(2:end-1))./log(error_x(2:end-1)./error_x(1:end-2));
    end
    ACOC=ACOC(end);
end
%------------------