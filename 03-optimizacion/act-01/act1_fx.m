% Busqueda de mínimo local en el valor positivo más pequeño

clear;clc;

% funciones a estudiar
f1=@(x) x.^8-7*x.^3+7;    % (-inf,inf)
f2=@(x) exp(sin(x))-x;  % (-inf,inf)
f3=@(x) cos(x)+log(x);  % (0,inf)

% DOMINIO
paso=0.1;
x_min=0; x_max=10;
x_min2=1; x_max2=4;

% Creación de vectores de x y f(x)
x_arr=x_min:paso:x_max;
x_arr2=x_min2:paso:x_max2;
feval1=f1(x_arr);
feval2=f2(x_arr);
feval3=f3(x_arr);
feval4=zeros(length(x_arr2),1);
for i=1:length(x_arr2)
    feval4(i)=funcionrr(x_arr2(i));
end

% Representación de funciones SIN MINIMOS
figure
subplot(2,2,1)
plot(x_arr,feval1)
xlabel("x",'FontAngle', 'italic')
ylabel("f(x)",'FontAngle', 'italic')
title("f_1(x)")
grid on
subplot(2,2,2)
plot(x_arr,feval2)
xlabel("x",'FontAngle', 'italic')
ylabel("f(x)",'FontAngle', 'italic')
title("f_2(x)")
grid on
subplot(2,2,3)
plot(x_arr,feval3)
xlabel("x",'FontAngle', 'italic')
ylabel("f(x)",'FontAngle', 'italic')
title("f_3(x)")
grid on
subplot(2,2,4)
plot(x_arr2,feval4)
xlabel("x",'FontAngle', 'italic')
ylabel("f(x)",'FontAngle', 'italic')
title("funcionrr(x)")
grid on