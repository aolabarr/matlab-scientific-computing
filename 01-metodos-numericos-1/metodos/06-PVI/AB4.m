function Y=AB4(F,a,b,N,Y0)
% Resolución de PVI con el método de Adams-Bashforth (orden 4)
% Sistema de ecuaciones diferenciales de 1º orden
% Parametros de entrada:
%   F   Función anónima de Matlab o nombre de la función (*.m)
%   a,b intervalo
%   N   nº de subintervalos
%   Y0  vector fila de las condiciones iniciales en t=0

h=(b-a)/N; %paso
t=a:h:b;
t=t(:);
Y=zeros(N+1,length(Y0)); 
Y(1,:)=Y0;
ff=zeros(N,length(Y0));
% 3 puntos iniciales con Runge-Kutta
for k=1:3  
    ff(k,:)=feval(F,t(k),Y(k,:));
    k1=ff(k,:); %estamos hablando de filas 
    %completas. feval, devuelve una columna
    k2=feval(F,t(k)+h/2,Y(k,:)+h*k1/2)';
    k3=feval(F,t(k)+h/2,Y(k,:)+h*k2/2)';
    k4=feval(F,t(k+1),Y(k,:)+h*k3)';
    Y(k+1,:)=Y(k,:)+h*(k1+2*k2+2*k3+k4)/6;
end
% Los puntos siguientes con Adams-Bashforth de 4 puntos
for k=4:N
    ff(k,:)=feval(F,t(k),Y(k,:));
    Y(k+1,:)=Y(k,:)+(h/24)*(55*ff(k,:)-59*ff(k-1,:)+37*ff(k-2,:)-9*ff(k-3,:));
end
