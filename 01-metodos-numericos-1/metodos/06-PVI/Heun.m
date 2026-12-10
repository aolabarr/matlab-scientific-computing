function Y = Heun(F,a,b,N,Y0)
% Resolución de PVI con el método de Heun
% Sistema de ecuaciones diferenciales de 1º orden
% variable independiente: t
% variables dependientes: x, y,...
% Parametros de entrada:
%   F   Función anónima de Matlab o nombre de la función (*.m)
%   a,b intervalo
%   N   nº de subintervalos
%   Y0  vector fila de las condiciones iniciales en t=0

h=(b-a)/N;
t=a:h:b;
t=t(:);
Y=zeros(N+1,length(Y0));
Y(1,:)=Y0;
for i=1:N
    k1=h*feval(F,t(i),Y(i,:))';
    k2=h*feval(F,t(i+1),Y(i,:)+k1)';
    Y(i+1,:)=Y(i,:)+0.5*(k1+k2);
end