%----------------------------------------------
function [ACOC,sol,iter]=NA(F,x0,tol,maxiter)
%-----------------------------------------------
    vis=0;
    iter=1;
    error_x=tol+1; % error inicial en los valores de xn
    error_f=tol+1; % error en los valores de f(xn)
    x0=x0(:);
    a=.5*(-1-sqrt(5));
    b=.5*( 3-sqrt(5));
    while (error_x(end)>tol && error_f(end)>tol)
        % resolvemos el primer sistema lineal:
        [Fx0,JFx0]=feval(F,x0,vis);
        sLineal1=JFx0\Fx0;
        y = x0 - a*sLineal1;                  %paso 1
        % resolver el segundo sistema lineal
        [Fy,~]=feval(F,y,vis);
        sLineal2=JFx0\Fy;       
        z = x0 - b*sLineal2;                  %paso 2
        [Fz,~]=feval(F,z,vis);
        x = z - JFx0\Fz;
        error_x(iter,1)=norm(x-x0);           % error en la iteración k
        [Fx,~]=feval(F,x,vis);
        error_f=norm(Fx);                   % valor de la función en la raíz obtenida en la iteración k 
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
    else
        ACOC=0;
    end
    ACOC=ACOC(end);
    sol=double(sol);           
end
%%%%%%%%%%%%%%%%