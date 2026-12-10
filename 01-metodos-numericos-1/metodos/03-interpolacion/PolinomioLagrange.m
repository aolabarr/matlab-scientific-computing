function [coefs,p] = PolinomioLagrange(xi,fi)
% Realiza la interpolación de Lagrange
% ENTRADA: valores en los nodos N+1 puntos
% SALIDA: el polinomio como función anónima
syms x
N=length(xi)-1; % N grado del polinomio
for i=1:N+1
    aux1=x^0;
    aux2=x^0;
    for j=1:N+1
        if i~=j
            aux1=aux1*(x-xi(j));
            aux2=aux2*(xi(i)-xi(j));
        end
    end
    L(i)=aux1/aux2;
end

% Creación del polinomio de Lagrange
p=x*0;
for i=1:N+1
    p=p+L(i)*fi(i);
end
p=simplify(p);
coefs=double(coeffs(p,'All'));
p=matlabFunction(p);
end