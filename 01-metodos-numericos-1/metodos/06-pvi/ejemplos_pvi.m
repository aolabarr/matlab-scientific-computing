% TEMA 6 y 7 PVI
clear; clc; close;

% Pag 19. Ejercicio 3. Modelo de Verhulst
k=3; p=0.1;
a=0; b=2;
y0=10;
n=[16 32];
tol=1e-6;
maxiter=30;

dy=@(t,y) (k-p*y).*y;
Yt=@(t) k*y0./(p*y0+(k-p*y0)*exp(-k*t));

epsVH_ex=zeros(1,numel(n));
epsVH_im=zeros(1,numel(n));
epsVH_he=zeros(1,numel(n));
epsVH_rk=zeros(1,numel(n));
epsVH_ab2=zeros(1,numel(n));
epsVH_ab3=zeros(1,numel(n));
epsVH_ab4=zeros(1,numel(n));
epsVH_am2=zeros(1,numel(n));
for i=1:numel(n)
    N=n(i);
    h=(b-a)/N;
    t=a:h:b;
    Y_eulerEx = EulerExplicito(dy,a,b,N,y0);
    Y_eulerIm = EulerImplicito("VerhulstPVI",a,b,N,y0,tol,maxiter);
    Y_heun = Heun(dy,a,b,N,y0);
    Y_rk = RungeKutta(dy,a,b,N,y0);
    Y_ab2 = AB2(dy,a,b,N,y0);
    Y_ab3 = AB3(dy,a,b,N,y0);
    Y_ab4 = AB4(dy,a,b,N,y0);
    Y_am2 = AM2("VerhulstPVI",a,b,N,y0,tol,maxiter);
    epsVH_ex(i)=max(abs(Y_eulerEx-Yt(t)'));
    epsVH_im(i)=max(abs(Y_eulerIm-Yt(t)'));
    epsVH_he(i)=max(abs(Y_heun-Yt(t)'));
    epsVH_rk(i)=max(abs(Y_rk-Yt(t)'));
    epsVH_ab2(i)=max(abs(Y_ab2-Yt(t)'));
    epsVH_ab3(i)=max(abs(Y_ab3-Yt(t)'));
    epsVH_ab4(i)=max(abs(Y_ab4-Yt(t)'));
    epsVH_am2(i)=max(abs(Y_am2-Yt(t)'));
end

ordenVH_ex=log2(epsVH_ex(1)/epsVH_ex(2));
ordenVH_im=log2(epsVH_im(1)/epsVH_im(2));
ordenVH_he=log2(epsVH_he(1)/epsVH_he(2));
ordenVH_rk=log2(epsVH_rk(1)/epsVH_rk(2));
ordenVH_ab2=log2(epsVH_ab2(1)/epsVH_ab2(2));
ordenVH_ab3=log2(epsVH_ab3(1)/epsVH_ab3(2));
ordenVH_ab4=log2(epsVH_ab4(1)/epsVH_ab4(2));
ordenVH_am2=log2(epsVH_am2(1)/epsVH_am2(2));


figure
hold on
plot(t,Yt(t),"DisplayName","exacta")
%{
plot(t,Y_eulerEx,"DisplayName","euler explicito")
plot(t,Y_eulerIm,"DisplayName","euler implicito")
plot(t,Y_heun,"DisplayName","heun")
plot(t,Y_ab2,"DisplayName","AB 2 puntos")
plot(t,Y_ab3,"DisplayName","AB 3 puntos")
plot(t,Y_ab4,"DisplayName","AB 4 puntos")
plot(t,Y_am2,"DisplayName","AM 2 puntos(un paso)")
%}
plot(t,Y_rk,"DisplayName","runge-kutta")
legend()

% Pag 22. Ejercicio 4. Modelo de Malthus
k=-10;
a=0; b=2;
y0=1;
n=[16 32];
tol=1e-6;
maxiter=30;

dy=@(t,y) k*y;
Yt=@(t) y0*exp(k*t);
epsML_ex=zeros(1,numel(n));
epsML_im=zeros(1,numel(n));
epsML_tr=zeros(1,numel(n));
for i=1:numel(n)
    N=n(i);
    h=(b-a)/N;
    t=a:h:b;
    Y_eulerEx = EulerExplicito(dy,a,b,N,y0);
    Y_eulerIm = EulerImplicito("MalthusPVI",a,b,N,y0,tol,maxiter);
    Y_trapecio = Trapecio_PVI("MalthusPVI",a,b,N,y0,tol,maxiter);
    epsML_ex(i)=max(abs(Y_eulerEx-Yt(t)'));
    epsML_im(i)=max(abs(Y_eulerIm-Yt(t)'));
    epsML_tr(i)=max(abs(Y_trapecio-Yt(t)'));
end
ordenML_ex=log2(epsML_ex(1)/epsML_ex(2));
ordenML_im=log2(epsML_im(1)/epsML_im(2));
ordenML_tr=log2(epsML_tr(1)/epsML_tr(2));

figure
hold on
plot(t,Yt(t),"DisplayName","exacta")
plot(t,Y_eulerEx,"DisplayName","euler explicito")
plot(t,Y_eulerIm,"DisplayName","euler implicito")
plot(t,Y_trapecio,"-o","DisplayName","Trapecio implicito")
legend()

% Pag 32. Ejercicio 7. Modelo SIR de enfermedades infecciosas
% Sistema de ecuaciones, solo métodos explícitos
a=0; b=10;
Y0=[100,32,5];
N=50;
h=(b-a)/N;
t=a:h:b;

Y_eulerEx10 = EulerExplicito("ModeloSIR",a,b,N,Y0);
Y_eulerEx20 = EulerExplicito("ModeloSIR",a,b,N*2,Y0);
Y_eulerEx40 = EulerExplicito("ModeloSIR",a,b,N*4,Y0);
Y_heun10 = Heun("ModeloSIR",a,b,N,Y0);
Y_heun20 = Heun("ModeloSIR",a,b,N*2,Y0);
Y_heun40 = Heun("ModeloSIR",a,b,N*4,Y0);
Y_rk10 = RungeKutta("ModeloSIR",a,b,N,Y0);
Y_rk20 = RungeKutta("ModeloSIR",a,b,N*2,Y0);
Y_rk40 = RungeKutta("ModeloSIR",a,b,N*4,Y0);

epsSIR_ex1=max(abs(Y_eulerEx10(:,1)-Y_eulerEx20(1:2:end,1)));
epsSIR_ex2=max(abs(Y_eulerEx20(:,1)-Y_eulerEx40(1:2:end,1)));
epsSIR_he1=max(abs(Y_heun10(:,1)-Y_heun20(1:2:end,1)));
epsSIR_he2=max(abs(Y_heun20(:,1)-Y_heun40(1:2:end,1)));
epsSIR_rk1=max(abs(Y_rk10(:,1)-Y_rk20(1:2:end,1)));
epsSIR_rk2=max(abs(Y_rk20(:,1)-Y_rk40(1:2:end,1)));

ordenSIR_ex=log2(epsSIR_ex1/epsSIR_ex2);
ordenSIR_he=log2(epsSIR_he1/epsSIR_he2);
ordenSIR_rk=log2(epsSIR_rk1/epsSIR_rk2);

figure
subplot(1,3,1)
hold on
plot(t,Y_eulerEx10(:,1),"DisplayName","S")
plot(t,Y_eulerEx10(:,2),"DisplayName","I")
plot(t,Y_eulerEx10(:,3),"DisplayName","R")
title("Euler explicito")
legend()
subplot(1,3,2)
hold on
plot(t,Y_heun10(:,1),"DisplayName","S")
plot(t,Y_heun10(:,2),"DisplayName","I")
plot(t,Y_heun10(:,3),"DisplayName","R")
title("Heun")
legend()
subplot(1,3,3)
hold on
plot(t,Y_rk10(:,1),"DisplayName","S")
plot(t,Y_rk10(:,2),"DisplayName","I")
plot(t,Y_rk10(:,3),"DisplayName","R")
title("Runge-Kutta")
legend()


% Pag 11. Ejercicio 2. Péndulo
% Sistema de ecuaciones, solo métodos explícitos
a=0; b=2;
Y0=[pi/6, 0];
N=40*2;
h=(b-a)/N;
t=a:h:b;t=t(:);

Y_eulerEx10 = EulerExplicito("PenduloPVI",a,b,N,Y0);
Y_eulerEx20 = EulerExplicito("PenduloPVI",a,b,N*2,Y0);
Y_eulerEx40 = EulerExplicito("PenduloPVI",a,b,N*4,Y0);
Y_heun10 = Heun("PenduloPVI",a,b,N,Y0);
Y_heun20 = Heun("PenduloPVI",a,b,N*2,Y0);
Y_heun40 = Heun("PenduloPVI",a,b,N*4,Y0);
Y_rk10 = RungeKutta("PenduloPVI",a,b,N,Y0);
Y_rk20 = RungeKutta("PenduloPVI",a,b,N*2,Y0);
Y_rk40 = RungeKutta("PenduloPVI",a,b,N*4,Y0);
epsSIR_ex1=max(abs(Y_eulerEx10(:,1)-Y_eulerEx20(1:2:end,1)));
epsSIR_ex2=max(abs(Y_eulerEx20(:,1)-Y_eulerEx40(1:2:end,1)));
epsP_he1=max(abs(Y_heun10(:,1)-Y_heun20(1:2:end,1)));
epsP_he2=max(abs(Y_heun20(:,1)-Y_heun40(1:2:end,1)));
epsP_rk1=max(abs(Y_rk10(:,1)-Y_rk20(1:2:end,1)));
epsP_rk2=max(abs(Y_rk20(:,1)-Y_rk40(1:2:end,1)));

ordenP_ex=log2(epsSIR_ex1/epsSIR_ex2);
ordenP_he=log2(epsSIR_he1/epsSIR_he2);
ordenP_rk=log2(epsSIR_rk1/epsSIR_rk2);

figure

subplot(1,3,1)
hold on
plot(t,Y_eulerEx10(:,1),"DisplayName","Theta")
plot(t,Y_eulerEx10(:,2),"DisplayName","Theta prima")
title("Euler explicito")
legend()
subplot(1,3,2)
hold on
plot(t,Y_heun10(:,1),"DisplayName","Theta")
plot(t,Y_heun10(:,2),"DisplayName","Theta prima")
title("Heun")
legend()
subplot(1,3,3)
hold on
plot(t,Y_rk10(:,1),"DisplayName","Theta")
plot(t,Y_rk10(:,2),"DisplayName","Theta prima")
title("Runge-Kutta")
legend()



