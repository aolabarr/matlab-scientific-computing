function [u,x,t] = Act3_implicito(ci,h1,h2,a,b,nx,Tmax,nt)
% Metodo implicito para la ecuacion de la actividad 3
% condiciones mixtas: No Dirichlet al inicio / Dirichlet al final
%Resolucón de sistema lineal con Crout

% Inicializacion de valores
h=(b-a)/nx;
x=a:h:b;
k=Tmax/nt;
t=0:k:Tmax;
% matriz solución con condiciones iniciales y de contorno
cix=feval(ci,x);
cbt=feval(h2,t);
u=zeros(nx+1,nt+1);
u(nx+1,:)=cbt;
u(:,1)=cix';
% Incosistencia: condiciones inciales vs de contorno
u(end,1)=(cbt(1)+cix(end))/2;
%%%u(end,1)=cbt(1);
% Condicion de estabilidad / convergencia
lambda=k/h^2;

%Matriz de coeficientes del sistema lineal
dp=(1-k+2*lambda)*ones(nx,1);
ds=(k/2/h-lambda)*ones(nx-1,1);
di=-(k/2/h+lambda)*ones(nx-1,1);

ds(1)=-2*lambda;
 
for j=2:nt+1
    d=u(1:nx,j-1);
    d(1)=d(1)-(lambda+k/2/h)*2*h*h1(t(j));
    d(end)=d(end)-(k/2/h-lambda)*h2(t(j));
    z=Act3_Crout(dp,ds,di,d);
    u(1:nx,j)=z;
    u(nx+1,j)=cbt(j);
end

end