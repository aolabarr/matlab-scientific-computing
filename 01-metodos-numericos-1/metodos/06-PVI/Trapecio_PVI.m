function y = Trapecio_PVI(f,a,b,N,y0,tol,maxiter)
% Resolución de PVI con el método de aproximar la integral
% con en método de los trapecios
% Sistema de ecuaciones diferenciales de 1º orden
% variable independiente: t
% variable dependiente: x,y,...
% Utiliza Newton-Raphson para resolver la ecuación implicita
% Parametros de entrada:
%   F       Función anónima de Matlab o nombre de la función (*.m)
%   a,b     intervalo
%   N       nº de subintervalos
%   Y0      vector fila de las condiciones iniciales en t=0
%   tol     tolerancia entre dos iteraciones consecutivas
%   maxiter nº maximo de iteraciones que realizará Newton-Raphson

h=(b-a)/N;
t=a:h:b;
t=t(:);
y=zeros(N+1,length(y0));
y(1,:)=y0;

for k=1:N
    iter=1;
    r=tol+1;
    [fX0k,~]=feval(f,t(k),y(k,:));
    z=y(k,:);
    while iter<maxiter && r>tol
        [fX0,dfX0]=feval(f,t(k+1),z);
        G=z-y(k,:)-h/2*(fX0k+fX0);
        dG=1-h/2*dfX0;
        z1=z-G./dG;
        r=max(abs(z1(:,1)-z(:,1))); %comparar 1º columna
        iter=iter+1;
        z=z1;
    end
    y(k+1,:)=z1;
end