function I=Simpson13Datos(x,f)
%{
REGLA DEL TRAPECIO con una tabla de datos

Parametros de integración
datos    función a integrar en función anónima de matlab
x    valores en X
f    valores de f(x) de la función evaluada
%}
I=0;
for i=1:2:numel(x)-2
    I=I+(f(i)+4*f(i+1)+f(i+2))*(x(i+1)-x(i))/3;
end
 
   