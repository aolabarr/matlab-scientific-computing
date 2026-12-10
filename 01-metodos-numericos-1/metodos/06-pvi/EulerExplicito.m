function Y = EulerExplicito(F,a,b,N,Y0)
% Resolución de PVI con el método de Euler Explícito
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
Y=zeros(N+1,length(Y0));
Y(1,:)=Y0;

for i=1:N
    Y(i+1,:)=Y(i,:)+h.*feval(F,t(i),Y(i,:))';
end