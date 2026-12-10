%--------------
function [ACOC,sol,iter]=Halley(f,df,ddf,x0,tol,maxiter)
%-----------------------------------------------
    iter=1;
    error_x=tol+1; % error inicial en los valores de xn
    error_f=tol+1; % error en los valores de f(xn)
    x0=x0(:);

    while (error_x(end) > tol && error_f(end)>tol)
        Lf = (f(x0)*ddf(x0))/((df(x0))^2);
        x = x0 - f(x0)/df(x0)*(1+Lf/(2-Lf)); % mapa de Newton
        error_x(iter,1)=abs(x-x0);           % error en la iteración k
        error_f=abs(f(x));                   % valor de la función en la iteración k 
        x0 = x;
        sol=x;                         %solución en la iteración k
        if (iter>maxiter)
            fprintf('Method Halley failed after %d iterations. \n',maxiter);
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
