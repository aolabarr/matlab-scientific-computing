function [u,x,t]=Act3_CrankNicholson(ci,h1,h2,a,b,nx,Tmax,nt)

% Inicializacion de valores
h=(b-a)/nx;
x=a:h:b;
k=Tmax/nt;
t=0:k:Tmax;
% matriz solución con condiciones iniciales y de contorno
u=zeros(nx+1,nt+1);
u(:,1)=feval(ci,x);
u(nx+1,:)=feval(h2,t);
% Incosistencia: condiciones inciales vs de contorno
u(end,1)=(u(nx+1,1)+u(end,1))/2;
% Condicion de estabilidad / convergencia
lambda=k/h^2;

%Matriz A de coeficientes del sistema lineal
dp=(1+lambda-k/2)*ones(nx,1);
dp(1)=1+lambda-k/2;
dp(end)=1+lambda-k/2;
ds=(-lambda/2+k/4/h)*ones(nx-1,1);
di=(-lambda/2-k/4/h)*ones(nx-1,1);
ds(1)=-lambda;
di(end)=-lambda/2-k/4/h;

%Matriz B de coeficientes del sistema lineal
bp=(1-lambda+k/2)*ones(nx,1);
bp(1)=1+lambda-k/2;
bp(end)=1-lambda+k/2;
bs=(lambda/2-k/4/h)*ones(nx-1,1);
bi=(lambda/2+k/4/h)*ones(nx-1,1);
bs(1)=lambda;
bi(end)=lambda/2+k/4/h;

B=diag(bp)+diag(bs,1)+diag(bi,-1);

for j=1:nt
    d=B*u(1:nx,j);
    d(1)=d(1)-2*h*(lambda/2+k/4/h)*(h1(j+1)+h1(j));
    d(end)=d(end)+(lambda/2-k/4/h)*(h2(j)+h2(j+1));
    z=Act3_Crout(dp,ds,di,d);
    u(1:nx,j+1)=z;
end
end
