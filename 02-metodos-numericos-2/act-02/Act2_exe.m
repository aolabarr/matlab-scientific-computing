% ACTIVIDAD 2 grupal
clear; close; clc;
alfa=-1; beta=1;
a=0; b=pi/2;
N=100;
tol=1e-07;
maxiter=100;
% Aproximación con diferencias finitas
[xi,yi_crout,yi_gauss,t_crout,t_gauss]=DiferenciasFLND(a,b,alfa,beta,N);
% Aproximación con Disparo Newton
[xi_new,yi_new,t,iter,incre]=DisparoNewton_Act2('PVI_act2',a,b,alfa,beta,N,tol,maxiter);

%% Solución exacta y errores
yex=@(x) sin(x);
exacta=yex(xi);
% Errores respecto a la solución exacta
error_crout=abs(yi_crout-exacta);
error_gauss=abs(yi_gauss-exacta);
error_new=abs(yi_new-exacta);
% Diferencia entre los errores con Crout y Gauss
dif_error=abs(error_crout-error_gauss);

%% Representación gráfica
figure
hold on
plot(xi,exacta,'b',DisplayName='exacta')
plot(xi,yi_crout,'r-',DisplayName='Crout')
plot(xi,yi_gauss,'g-',DisplayName='Gauss')
plot(xi,yi_new(:,1),'k-',DisplayName='Newton')
xlabel('x')

ylabel('y(x)')
legend(Location='southeast')
grid on

figure
subplot (2,2,1)
plot(xi,error_crout)
xlabel('x')
ylabel('eps(x)')
title('Error con Crout')
subplot (2,2,2)
plot(xi,error_gauss)
xlabel('x')
ylabel('eps(x)')
title('Error con Gauss')
subplot (2,2,3)
plot(xi,dif_error)
title('Dif. Crout/Gauss')
xlabel('x')
ylabel('eps(x)')
subplot (2,2,4)
plot(xi,dif_error)
title('Error con Newton')
xlabel('x')
ylabel('eps(x)')

%% Tiempos de ejecución
N=[100 500 1000 5000];
n=50;
tiempos_crout=zeros(n,numel(N));
tiempos_gauss=zeros(n,numel(N));
for i=1:n
    for j=1:numel(N)
[xi,yi_crout,yi_gauss,t_crout,t_gauss]=DiferenciasFLND(a,b,alfa,beta,N(j));
tiempos_crout(i,j)=t_crout;
tiempos_gauss(i,j)=t_gauss;
    end
end
media_crout=mean(tiempos_crout)';
media_gauss=mean(tiempos_gauss)';
sigma_crout=sqrt(var(tiempos_crout))';
sigma_gauss=sqrt(var(tiempos_gauss))';
N=N(:);

datos= [N media_crout sigma_crout media_gauss sigma_gauss];
writematrix(datos,'tiempos.xlsx')
table(N,media_crout,sigma_crout,media_gauss,sigma_gauss)



