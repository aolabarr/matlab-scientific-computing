% TEMA 3 EJERCICIO INTERPOLACIÓN
% ejercicio de una página
clc
clear
close

f=@(t) sin(t);

xi= [0 pi/4 pi/2];
fi= [0 sqrt(2)/2 1];
decimales=3;


a=pi/8;
fa=sqrt(2-sqrt(2))/2;

%Interpolación lineal a trozos
n=1; % grado del polinomio
p1=polyfit([xi(1) xi(2)],[fi(1) fi(2)],n);
p2=polyfit([xi(2) xi(3)],[fi(2) fi(3)],n);
% Polinomio newton
[coefsN,pN] = PolinomioNewton(xi,fi);
% Spline cubicos
[coefsS,pS] = SplinesCubicosNaturales(xi,fi,decimales);
pS1=pS(1);
pS1=matlabFunction(pS1);
pS2=pS(2);
pS2=matlabFunction(pS2);

figure
hold on
plot(xi,fi,'o')
plot(linspace(xi(1),xi(2)),polyval(p1,linspace(xi(1),xi(2))),Color="k")
plot(linspace(xi(2),xi(3)),polyval(p2,linspace(xi(2),xi(3))),Color="k")

plot(linspace(0,pi/2),f(linspace(0,pi/2)),Color="r")

plot(linspace(0,pi/2),pN(linspace(0,pi/2)),Color="b")

plot(linspace(xi(1),xi(2)),pS1(linspace(xi(1),xi(2))),Color="g")
plot(linspace(xi(2),xi(3)),pS2(linspace(xi(2),xi(3))),Color="g")

errorL=abs(polyval(p1,a)-fa)/fa;
errorN=abs(pN(a)-fa)/fa;
errorS=abs(pS1(a)-fa)/fa;

