function I=GaussLegendreDoble (F,a,b,c,d,n,m)
    
syms x y t
% PRIMERA INTEGRACION CON VARIABLE X  
% Cambio de variable
   % x=(b-a)/2*y+(b+a)/2
   % dx=(b-a)/2*dt    
x=1/2*(t*(b-a)+a+b);
Fz1(t,y)=((b-a)/2)*F(x,y);
% Factores de ponderación y argumentos
[Zx, Cx] = xcGaussLegendre(n);  
% Aplicación de la fórmula de Gauss-Legendre (de forma simbólica)
I1=y^0;
for i=1:n
    I1=I1+Cx(i).*eval(Fz1(Zx(i),y));
end
I1=matlabFunction(I1);    % convertir función simbolica en anónima
% SEGUNDA INTEGRACION CON VARIABLE Y
% Cambio de variable
y=1/2*(t*(d-c)+c+d);
Fz2(t)=((d-c)/2)*I1(y);
Fz2=matlabFunction(Fz2);  % convertir función simbolica en anónima
% Factores de ponderación y argumentos
[Zy, Cy] = xcGaussLegendre(m);
% Aplicación de la fórmula de Gauss-Legendre (de forma numérica)
I=0;
for i=1:m
    I=I+Cy(i).*Fz2(Zy(i));
end
I=double(I);