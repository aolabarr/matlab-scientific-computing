function [ACOC,sol,iter]=Newton_sis(F,x0,tol,maxiter)
%-----------------------------------------------
    vis=0;
    iter=1;
    error_x=tol+1; % error inicial en los valores de xn
    error_f=tol+1; % error en los valores de f(xn)
    x0=x0(:);

    while (error_x(end)>tol && error_f(end)>tol)
        [Fx0,JFx0]=feval(F,x0,vis);
        x = x0 - JFx0\Fx0;           % iteración mapa de Newton
        error_x(iter,1)=norm(x-x0);  % error en iteración k
        [Fx,~]=feval(F,x0,vis);
        error_f=norm(Fx);          % valor de la función en iteración k 
        x0 = x;
        sol=x;                        %solución en la iteración k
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
    sol=double(sol);
end
%---------------------------