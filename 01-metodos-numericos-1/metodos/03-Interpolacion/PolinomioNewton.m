function [coefs,p] = PolinomioNewton(xi,fi)
% Realiza la interpolación de Newton
% ENTRADA: valores en los nodos en N+1 puntos
% SALIDA: el polinomio como función anónima

syms x

N=length(xi)-1; % N grado del polinomio
dds=zeros(N);
% Creación de las diferencias divididas
for j=1:N
    for i=1:N-j+1
        if j==1
            dds(i,j)=(fi(i+1)-fi(i))/(xi(i+1)-xi(i));
        else
            dds(i,j)=(dds(i+1,j-1)-dds(i,j-1))/(xi(i+j)-xi(i));
        end
    end
end
% Creación del polinomio de Newton
p=x*0+fi(1);
aux=x^0;
for i=1:N
    aux=aux.*(x-xi(i));
    p=p+dds(1,i)*aux;
end
p=simplify(p);
coefs=double(coeffs(p,'All'));
p=matlabFunction(p);
end