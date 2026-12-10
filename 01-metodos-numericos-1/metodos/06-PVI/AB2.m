function Y=AB2(F,a,b,N,Y0)
% Resolución de PVI con el método de Adams-Bashforth (orden 2)
% Sistema de ecuaciones diferenciales de 1º orden
% Parametros de entrada:
%   F   Función anónima de Matlab o nombre de la función (*.m)
%   a,b intervalo
%   N   nº de subintervalos
%   Y0  vector fila de las condiciones iniciales en t=0
h=(b-a)/N;
t=a:h:b; t=t(:);
Y=zeros(N+1,length(Y0)); 
Y(1,:)=Y0;

% Primer paso con el método de Heun
k1=(h*feval(F,t(1),Y(1,:)))';
k2=(h*feval(F,t(2),Y(1,:)+k1))';
Y(2,:)=Y(1,:)+k1/2+k2/2;

%Siguientes pasos con el método AB2
 for k=2:N
     k1=(feval(F,t(k),Y(k,:)))';
     k2=(feval(F,t(k-1),Y(k-1,:)))';
     Y(k+1,:)=Y(k,:)+h/2.*(3.*k1-k2);
 end
end