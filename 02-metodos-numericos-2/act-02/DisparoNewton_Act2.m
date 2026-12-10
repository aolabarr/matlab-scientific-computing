function [nodos,solaprox,t,iter,incre]=DisparoNewton_Act2(funcion,a,b,alfa,beta,N,tol,maxiter)
h=(b-a)/N;
x=a:h:b; 
t0=(beta-alfa)/(b-a);
[x,Y]=ode45(funcion,x,[t0,t0-alfa,1,1]');
yb1=Y(end,1); 
yb2=Y(end,2);
zb1=Y(end,3);
zb2=Y(end,4);
iter=1; 
incre=tol+1;
while incre>tol && iter<maxiter
t=t0-(yb1+yb2-beta)/(zb1+zb2); %Metodo de Newton
[x,Y]= ode45 (funcion,x,[t,t-alfa,1,1]');
incre=abs(Y(end,1)-3/2*Y(end,2)-beta);
iter= iter +1;
t0=t; 
yb1=Y(end,1); 
yb2=Y(end,2);
zb1=Y(end,3);
zb2=Y(end,4);
end
if incre <= tol
nodos =x;
solaprox =Y;
else
disp('se necesitan mas iteraciones ')
end
end