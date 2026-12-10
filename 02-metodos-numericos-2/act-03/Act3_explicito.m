function [u,x,t] = Act3_explicito(ci,h1,h2,a,b,nx,Tmax,nt)
% Metodo explicito para la ecuacion de la actividad 3
% condiciones mixtas: No Dirichlet al inicio / Direichlet al final

% Inicializacion de valores
h=(b-a)/nx; 
x=a:h:b;
k=Tmax/nt; 
t=0:k:Tmax ;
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

if lambda>1/2
disp('No se cumple el criterio de convergencia ')
else
disp('sin problema ')
end

for j=1:nt
u(1,j+1)=2*lambda*u(2,j)+(1+k-2*lambda)*u(1,j)-(lambda+k/2/h)*2*h*h1(t(j));
u(2:nx,j+1)=(lambda-k/2/h)*u(3:nx+1,j)+(1+k-2*lambda)*u(2:nx,j)+(lambda+k/2/h)*u(1:nx-1,j);
end

end