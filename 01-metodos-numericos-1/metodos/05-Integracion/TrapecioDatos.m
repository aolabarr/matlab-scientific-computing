function I=TrapecioDatos(x,f)
%{
REGLA DEL TRAPECIO con una tabla de datos

Parametros de integración
datos    función a integrar en función anónima de matlab
x    valores en X
f    valores de f(x) de la función evaluada
%}
I=0;
for i=1:numel(x)-1
    I=I+(f(i)+f(i+1))*(x(i+1)-x(i))/2;
end
 
   