function I=Simpson13(F,a,b,n)
%{
REGLA DE SIMPSON 1/3

Parametros de integración
F    función a integrar en función anónima de matlab
a    inicio de intervalo
b    final de intervalo
n    número de intervalos
%}

if mod(n,2)==0
    h=(b-a)/n;
    x=a:h:b;
    y=F(x);
    pesos=ones(1,n+1);
    pesos(2:2:n)=4;
    pesos(3:2:n-1)=2;
    I=h/3*sum(pesos.*y);
else
    I=0;
    fprintf("El número de intervalos (n) debe ser par\n")
end
