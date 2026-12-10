function I=Trapecio(F,a,b,n)
%{
REGLA DEL TRAPECIO

Parametros de integración
F    función a integrar en función anónima de matlab
a    inicio de intervalo
b    final de intervalo
n    número de intervalos
%}

h=(b-a)/n;
x=a:h:b;
y=F(x);
sum=y(1);
for i=2:n
    sum=sum+2*y(i);
end
sum=sum+y(end);
I=h*sum/2;
 
   
