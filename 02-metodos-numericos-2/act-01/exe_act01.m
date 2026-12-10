%ACTIVIDAD 1
%EJECUTABLE
%
clear; clc; close;
digits(6)

a=0; b=pi; alfa=1; beta=2; n=10; tol=1e-8; maxiter=50;

[S_xi,S_yi,S_t,S_iter]=DisparoSecante('PVI_sec',a,b,alfa,beta,n,tol,maxiter);
[N_xi,N_yi,N_t,N_iter]=DisparoNewton('PVI_new',a,b,alfa,beta,n,tol,maxiter);

%% Solución y representación
format short e
yex=@(x) sin(x);
exacta=yex(S_xi);
S_error=abs(S_yi(:,1)-exacta);
N_error=abs(N_yi(:,1)-exacta);
Dif_error=N_error-S_error;
tabla=table(S_xi,S_yi(:,1),S_yi(:,2),S_error,N_yi(:,1),N_yi(:,2),N_error,Dif_error);
%writetable(tabla,'datos2.xlsx')

figure
hold on
plot(S_xi,S_yi(:,1),'--*',DisplayName='y(t)')
plot(S_xi,S_yi(:,2),'--*',DisplayName='dy/dt')
title('Función (Método de la secante)')
xlabel('x')
legend
grid on

figure
hold on
plot(N_xi,N_yi(:,1),'--*',DisplayName='y(t)')
plot(N_xi,N_yi(:,2),'--*',DisplayName='dy/dt')
title('Función (Método de Newton)')
xlabel('x')
legend
grid on

f=figure;
f.Position=[360 198 900 420];
subplot(2,2,1)
hold on
plot(S_xi,S_yi(:,1),'*r','DisplayName','nodos')
plot(S_xi,exacta,'b','DisplayName','exacta')
title('Función (Método de la secante)')
xlabel('x')
ylabel('y(x)')
legend
grid on
subplot(2,2,2)
hold on
plot(S_xi,S_yi(:,1),'*r','DisplayName','nodos')
plot(S_xi,exacta,'b','DisplayName','exacta')
title('Función (Método de Newton)')
xlabel('x')
ylabel('y(x)')
legend
grid on
subplot(2,2,3)
hold on
plot(S_xi,S_error,'--*r','DisplayName','met.secante')
plot(N_xi,N_error,'--*b','DisplayName','met.Newton')
legend
grid on
title('Error')
xlabel('x')
ylabel('\epsilon(x)')
subplot(2,2,4)
plot(N_xi,Dif_error,'--*')
title('Diferencia del error')
xlabel('x')
ylabel('\Delta\epsilon(x)')
grid on
