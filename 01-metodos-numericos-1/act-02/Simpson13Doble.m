function I=Simpson13Doble(F,a,b,c,d,n,m)

%{
REGLA DE SIMPSON 1/3 (INTEGRACIÓN DOBLE)
    Parametros de integración
        F(x) función a integrar con variable simbólica
        a    inicio de intervalo en x
        b    final de intervalo  en x
        c    inicio de intervalo en y
        d    final de intervalo  en y
        n    número de intervalos en x
        m    número de intervalos en y
%}  
if mod(n,2)==0 && mod(m,2)==0
    h=(b-a)/n;
    k=(d-c)/m;
    X=a:h:b;
    Y=c:k:d;
    I=0;
    for i=1:2:n-1
        for j=1:2:m-1
            Ia=F(X(i),Y(j))+4.*F(X(i),Y(j+1))+F(X(i),Y(j+2));
            Ib=F(X(i+1),Y(j))+4.*F(X(i+1),Y(j+1))+F(X(i+1),Y(j+2));
            Ic=F(X(i+2),Y(j))+4.*F(X(i+2),Y(j+1))+F(X(i+2),Y(j+2));
            I=I+Ia+4*Ib+Ic;
        end
    end
    I=I*h*k/9;
else
    I=0;
    fprintf("Los números de intervalos (n,m) deben ser par\n")
    end