function y = AM2(f,a,b,N,y0,tol,maxiter)
% Resolución de PVI con el método de Adams-Moulton (2 pasos)
% Una ecuacion diferencial de 1º orden
% variable independiente: t
% variable dependiente: x,y,...
% Parametros de entrada:
%   F   Función anónima de Matlab o nombre de la función (*.m)
%   a,b intervalo
%   N   nº de subintervalos
%   Y0  vector fila de las condiciones iniciales en t=0

h=(b-a)/N;
t=a:h:b; t=t(:);
y=zeros(N+1,1);
y(1)=y0;

% Primer paso con el método de Heun
k1=(h*feval(f,t(1),y(1)))';
k2=(h*feval(f,t(2),y(1)+k1))';
y(2)=y(1)+k1/2+k2/2;

% Iteraciones Adams-Moulton de 2 pasos
for k=2:N
    iter=1;
    r=tol+1;
    [ff,~]=feval(f,t(k),y(k));
    z=y(k);
    while iter<maxiter && r>tol
        [fx0,dfx0]=feval(f,t(k+1),z);
        g=z-y(k)-h/2*(fx0+ff);
        dg=1-h/2*dfx0;
        z1=z-g/dg;
        iter=iter+1;
        r=abs(z1-z);
        z=z1;
    end
    y(k+1,:)=y(k)+h/2*(feval(f,t(k+1),z)+ff);
end