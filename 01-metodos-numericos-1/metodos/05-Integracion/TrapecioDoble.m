function I=TrapecioDoble(F,a,b,c,d,n,m)
%{
REGLA DEL TRAPECIO (INTEGRACIÓN DOBLE)
    Parametros de integración
        F(x) función anónima a integrar
        a    inicio de intervalo en x
        b    final de intervalo  en x
        c    inicio de intervalo en y
        d    final de intervalo  en y
        n    número de intervalos en x
        m    número de intervalos en y
%}  
    h=(b-a)/n;
    k=(d-c)/m;
    x=a:h:b;
    y=c:k:d;
    I=0;
    for i=1:n
        for j=1:m
            I=I+F(x(i),y(j))+F(x(i),y(j+1))+F(x(i+1),y(j))+F(x(i+1),y(j+1));
        end
    end
    I=I*h*k/4;