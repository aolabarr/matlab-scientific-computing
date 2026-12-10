function I=Simpson13(F,a,b,n)

    %{
    REGLA DE SIMPSON 1/3

    Parametros de integración
    F(x) función a integrar con variabl simbólica
    a    inicio de intervalo
    b    final de intervalo
    n    número de intervalos

    Parametros de visualización
    Xmin    Valor mínimo de abzisa
    Xmax    Valor máximo de abzisa

    %}
    if mod(n,2)==0
        % Integración: método del trapecio
        h=(b-a)/n;
        eje_x=a:h:b;
        eje_y=F(eje_x);
        pesos=ones(1,n+1);
        pesos(2:2:n)=4;
        pesos(3:2:n-1)=2;
        I=h/3*sum(pesos.*eje_y);
    else
        I=0;
        fprintf("El número de intervalos (n) debe ser par\n")
    end
