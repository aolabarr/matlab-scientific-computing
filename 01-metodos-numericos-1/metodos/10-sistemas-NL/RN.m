%----------------------------------------------
function [ACOC,sol,iter]=RN(F,x0,tol,maxiter)
%-----------------------------------------------
    vis=0; 
    iter=1;
    error_x=tol+1; % error inicial en los valores de xn
    error_f=tol+1; % error en los valores de f(xn)
    a=.5*(-1-sqrt(5));
    b=.5*( 3-sqrt(5));
    x0=x0(:);
    while (error_x(end)>tol && error_f(end)>tol)
        % resolvemos el primer sistema lineal
        [Fx0,JFx0]=feval(F,x0,vis);
        sLineal1=JFx0\Fx0;
        y = x0 - 2/3*sLineal1;                      %paso 1
        % calculamos la operación matriz por vector
        [~,JFy]=feval(F,y,vis);
        vect = (3*JFy+JFx0)*sLineal1;       
        % resolver el segundo sistema lineal
        sLineal2=(3*JFy-JFx0)\vect; 
        z = x0 - .5*sLineal2;
        % resolver el tercer sistema lineal
        [Fz,~]=feval(F,z,vis);
        sLineal3=a*JFx0+b*JFy;
        x = z - sLineal3\Fz;
        error_x(iter,1)=norm(x-x0);     % error en la iteración k
        [Fx,~]=feval(F,x,vis);
        error_f=norm(Fx);             % valor de función en iteración k 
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