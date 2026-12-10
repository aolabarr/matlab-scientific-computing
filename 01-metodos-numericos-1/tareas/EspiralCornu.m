clear all
close all
clc
T=linspace(-8,8,1000);
dC=@(x) cos(0.5*pi*x.^2);
dS=@(x) sin(0.5*pi*x.^2);
for i= 1:length(T)
    C(i)=integral(dC,0,T(i));
    S(i)=integral(dS,0,T(i));
end

plot(S,C)
title('Espiral de Cornu')
xlabel('S(t)')
ylabel('C(t)')

