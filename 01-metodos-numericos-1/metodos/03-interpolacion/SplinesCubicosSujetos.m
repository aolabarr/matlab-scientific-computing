function [coefs,p] = SplinesCubicosSujetos(xi,fi,cc,decimales)
% Realiza una interppolacion por Splines cubicos naturales
% Condiciones de contorno: Primeras derivadas en los puntos extremos
% ENTRADA: - valores de los nodos xi y fi
%          - Condiciones de contorno: derivadas en los puntos extremos
%          - nº de decimales para los coeficientes
% SALIDA:  - Funciones SIMBÓLICAS del splines cúbicos almacenadas en un vector
%          - Coeficientes ai,bi,ci,di almacenadas en filas (cada fila son
%            los datos de cada spline)

% Inicialización de valores

funciones=spline(xi,[cc(1) fi cc(2)]);
syms x
Num_pol=numel(funciones.coefs(:,1));
coefs=zeros(Num_pol,4);
p=zeros(Num_pol,1)*x;
for i=1:Num_pol
    a=round(funciones.coefs(i,1),decimales);
    b=round(funciones.coefs(i,2),decimales);
    c=round(funciones.coefs(i,3),decimales);
    d=round(funciones.coefs(i,4),decimales);
    coefs(i,:)= [a b c d];
    pol=simplify(a*(x-xi(i))^3+b*(x-xi(i))^2+c*(x-xi(i))+d);
    p(i)=pol;
end

end