function [t,y] = EulerImplicito(f,a,b,y0,N,tol,maxiter)
% Resolución de PVI de primer orden
% 1 ecuación diferencial de primer orden (EDO)
% variable independiente: t
% variable dependiente: x
% Resolución con método de Euler Implícito
syms t x

h=(b-a)/N;
t=a:h:b;
y=zeros(N+1,1);
y(1)=y0;

dfdx=diff(f,x,1);
dfdx=matlabFunction(dfdx,'vars',{'t','x'});
x0=y0;
for k=2:N
    iter=1;
    r=tol+1;
    while iter<maxiter && r>tol
        g=-h*feval(f,t(k+1),y(k));
        dg=1-h*feval(dfdx,t(k+1),y(k));
        y(k+1)=y(k)-g/dg;
        iter=iter+1;
        r=y(k+1)-y(k);
    end
end