function [nodos,sol,t,iter] = DisparoSecante(funcion,a,b,alfa,beta,n,tol,maxiter)
h=(b-a)/n;  x=a:h:b;  x=x(:);
t0=0;
[x,Y]=ode45(funcion,x,[t0,1-t0]');
yb0=Y(end,1); yb0_p=Y(end,2);
t1 =(beta-alfa)/(b-a);
[x,Y]= ode45(funcion,x,[t1,1-t1]');
yb1=Y(end,1); yb1_p=Y(end,2);
%Iteraciones
iter=1; 
incre=abs(yb1-2*yb1_p-beta);
while incre >tol && iter < maxiter
    t=t1-(t1-t0)*(yb1-2*yb1_p-beta)/((yb1-2*yb1_p-beta)-(yb0-2*yb0_p-beta)); 
    [x,Y]=ode45(funcion,x,[t,1-t]');
    yb0=yb1; yb0_p=yb1_p;
    yb1=Y(end,1); yb1_p=Y(end,2);
    incre=abs(yb1-2*yb1_p-beta);
    iter=iter+1;
    t0=t1; t1=t;
end

if incre<=tol
    nodos=x;
    sol=Y;
else
    disp('se necesitan mas iteraciones ')
end

end
