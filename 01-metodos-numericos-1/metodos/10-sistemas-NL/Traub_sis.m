%-----------------------------------------------
function [ACOC,sol,iter]=Traub_sis(F,x0,tol,maxiter)
%-----------------------------------------------
    vis=0;
    iter=1;
    error_x=tol+1; % error inicial
    error_f=tol+1;
    x0=x0(:);
    while (error_x(end)>tol && error_f(end)>tol)
        [Fx0,JFx0]=feval(F,x0,vis);
        z0 = x0 - JFx0\Fx0;          % paso 1 
        [Fz0,~]=feval(F,z0,vis);
        x = z0 - JFx0\Fz0;           % paso 2      
        error_x(iter,1)=norm(x-x0);  % error en iteración k
        [Fx,~]=feval(F,x,vis);
        error_f=norm(Fx);            % valor de la función en iteración k 
        x0 = x;
        sol=x;                       %solución en la iteración k
        if (iter>maxiter)
            fprintf('Method failed after %d iterations. \n',maxiter);
            break
        end
        iter=iter+1;
    end
    % orden de convergencia computacional
    if length(error_x)>2
        ACOC= log(error_x(3:end)./error_x(2:end-1))./log(error_x(2:end-1)./error_x(1:end-2));
    end
    ACOC=ACOC(end);
    sol=double(sol);  
end