% ECUACIONES DIFERENCIALES ESTOCÁSTICAS - ACTIVIDAD 1
% PVI aleatorio x'(t) = x(t)(a - b x(t)), x(0) = X0 ~ U([0,1])
% Media y varianza por Montecarlo y comparación con la solución analítica
clear all; close all; clc;
ti=0; tf=6; h=0.1;
a=2; b=1;
N=100;
ci=rand(N,1);
%ci_r=reshape(ci,20,5);
%tabla=table(ci_r);
%writetable(tabla,'datos_ci.xlsx')
t=ti:h:tf; t=t(:);
Nt=length(t);
funciones=zeros(Nt,N);
for i=1:length(ci)
    funciones(:,i)=(a/b).*exp(a.*t)./(exp(a.*t)+a/b/ci(i)-1);
end
figure
hold on
for i=1:N
    plot(t,funciones(:,i))
end
xlabel('t')
ylabel('x(t)')
title('Trayectorias de 100 simulaciones')

media=zeros(Nt,1);
for i=1:Nt
    media(i)=mean(funciones(i,:));
    varianza(i)=var(funciones(i,:));
    up(i)=media(i)+sqrt(varianza(i));
    low(i)=media(i)-sqrt(varianza(i));
end

figure
histogram(ci)
title('Histograma del muestreo')
ylabel('frecuencia')
xlabel('valor de Xo')

figure
hold on
plot(t,media,DisplayName='E(x)')
plot(t,low,DisplayName='E(x)-sigma(x)')
plot(t,up,DisplayName='E(x)+sigma(x)')
xlabel('t')
legend
grid on
title('Media y Desviación típica')

figure
hold on
plot(t,media)
xlabel('t')
ylabel('E(t)')
title('Función de la media')

figure
hold on
plot(t,varianza)
xlabel('t')
ylabel('V(t)')
title('Función de la varianza')

%% SOLUCIÓN ANALÍTICA: E(t) y V(t)
syms x t a b x0 tau
x(t)=(a*x0*exp(a*t))/(a+b*x0*(exp(a*t)-1))

int_x=int(x,x0);
E_gen=subs(int_x,x0,1)-subs(int_x,x0,0)

int_x2=int((x-E_gen)^2,x0);
V_gen=subs(int_x2,x0,1)-subs(int_x2,x0,0)

E_part=subs(E_gen,[a,b], [2,1])
V_part=subs(V_gen,[a,b], [2,1])
E_part=matlabFunction(E_part)
V_part=matlabFunction(V_part)
T=0:0.1:6;
E=E_part(T);
V=V_part(T);

errorE=max(abs(E-media'))
errorV=max(abs(V-varianza))

figure
hold on
plot(T,E, DisplayName='analítica')
plot(T,media,DisplayName='aproximada')
xlabel('t')
ylabel ('E(t)')
title('Media del proceso')
grid on
legend
figure
hold on
plot(T,V, DisplayName='analítica')
plot(T,varianza,DisplayName='aproximada')
xlabel('t')
ylabel ('V(t)')
title('Varianza del proceso')
grid on
legend