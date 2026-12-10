function [coefs,p] = PolinomioHermite(xi,fi,dfi)
% Realiza la interpolación de Hermite
% ENTRADA: valores en los nodos (de la función y su derivada) en N+1 puntos
% SALIDA: el polinomio como función anónima 
%         y sus coeficientes de mayor a menor grado
syms x
N=length(xi)-1; % N+1 puntos
% Cálculo de las diferencias divididas para el polinomio de Hermite 
zi=zeros(2*N+2,1);
fzi=zeros(2*N+2,1);
%%% Creación de los vectores zi(z1, z2,z3,...) y fzi(f(z1),f(z2),...)
for i=1:N+1
    zi(2*i-1)=xi(i);
    zi(2*i)=xi(i);
    fzi(2*i-1)=fi(i);
    fzi(2*i)=fi(i);   
end
%Diferencias divididas de primer orden (columna 1)
dds=zeros(2*N+1);
for i=1:2*N+1
    if mod(i,2)==0
        dds(i,1)=(fzi(i+1)-fzi(i))/(zi(i+1)-zi(i));
    else
        dds(i,1)=dfi(i);
    end
end
% Las restantes diferencias divididas hasta 2*N+1
for j=2:2*N+1
    for i=1:2*N+2-j
        dds(i,j) = (dds(i+1,j-1)-dds(i,j-1))/(zi(i+j)-zi(i));
    end
end
% Obtención del polinomio de Hermite
syms x
p=x*0+fzi(1);
aux=x^0;
for i=1:2*N+1
    aux=aux*(x-zi(i));
    p=p+dds(1,i).*aux;
end
p=simplify(p);
coefs=double(coeffs(p,'All'));
p=matlabFunction(p);