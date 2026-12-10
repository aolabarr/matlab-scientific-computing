function [nodos,sol,t,iter] = DisparoNewton(funcion,a,b,alfa,beta,n,tol,maxiter)
h=(b-a)/n; x=a:h:b; 
t0=0;
iter=1; 
incre=tol+1;
while incre > tol && iter < maxiter
    [x,Y]=ode45(funcion,x,[t0,alfa-t0,1,-1]');
    yb1=Y(end,1); 
    yb1_p=Y(end,2);
    zb1=Y(end,3);
    zb1_p=Y(end,4);
    t=t0-(yb1-2*yb1_p-beta)/(zb1-2*zb1_p); % Metodo de Newton
    incre=abs(yb1-2*yb1_p-beta);
    iter=iter+1;
    t0=t; 
end

if incre <= tol
    nodos=x; sol=Y;
else
    disp('se necesitan mas iteraciones')
end
end