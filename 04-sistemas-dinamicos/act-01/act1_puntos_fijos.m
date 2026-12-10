% MODELADO DE SISTEMAS DINAMICOS
% ACTIVIDAD 1
% Cálculo de los puntos fijos del sistema
clear; clc; close;

f=@(a) a^(-1/3);
a=0.1:0.1:16;
y=zeros(length(a),1);
fix_points=zeros(a(end),2);
k=1;
for i=1:length(a)
    y(i)=f(a(i));
    if (mod(a(i),1)==0 && a(i)>=1) || (mod(a(i),0.1)==0 && a(i)<=1)
        fix_points(k,:)=[a(i) y(i)];
        k=k+1;
    end
end
plot(a,y)
xlabel("a","FontAngle","italic")
ylabel("y_0","FontAngle","italic")
title("Condiciones de los puntos fijos")
grid on

% ESTABILIDAD
lambda=zeros(length(a),2);
for i=1:length(a)
    lambda(i,:)=eigs([0, 1; -3*a(i)*y(i), 0])';
end