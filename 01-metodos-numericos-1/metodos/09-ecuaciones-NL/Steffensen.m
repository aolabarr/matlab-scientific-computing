%--------------------------------------------------
function [ACOC,sol,iter]=Steffensen(f,x0,tol,maxiter)
%-----------------------------------------------
    iter=1;
    error_x=tol+1; % error inicial
    error_f=tol+1;
    while (error_x(end)>tol && error_f(end)>tol)
        x1 = x0-(f(x0))^2/(f(x0+f(x0))-f(x0));             
        error_x(iter,1)=abs(x1-x0);  %error en la iteración k
        error_f=abs(f(x1));          % valor de la función en la iteración k 
        x0 = x1;
        sol=x1;                         %solución en la iteración k
        if (iter>maxiter)
            fprintf('No converge (Steffensen): %d iteraciones.\n',maxiter);
            break
        end
        iter=iter+1;
    end
    % orden de convergencia computacional (REVISAR!!!)
    if length(error_x)>2
        ACOC= log(error_x(end)./error_x(end-1))./log(error_x(end-1)./error_x(end-2));
    end
    ACOC=ACOC(end);
end