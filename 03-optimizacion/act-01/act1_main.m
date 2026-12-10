% ACTIVIDAD 1
% MAIN
% Busqueda de mínimo local en el valor positivo más pequeño

clear;clc;close all;
format long

% funciones a estudiar
f1=@(x) x.^8-7*x.^3+7;    % (-inf,inf)
f2=@(x) exp(sin(x))-x;  % (-inf,inf)
f3=@(x) cos(x)+log(x);  % (0,inf)

% DOMINIO
paso=0.01;
x_min1=0.5; x_max1=1.5;
x_min2=5.5; x_max2=6.5;
x_min3=2.5; x_max3=3.5;
x_min4=2;   x_max4=3;

%Parametros de entrada
tol=10^-6;
alfa=10^-4;
beta=10^-1;
maxiter=50;
muestra=2;
grado=8;

% Cálculo: Numero te iteraciones
N_iter_budi=log(tol)/log(0.5);

% Creación de vectores de x y f(x)
x_arr1=x_min1:paso:x_max1;
x_arr2=x_min2:paso:x_max2;
x_arr3=x_min3:paso:x_max3;
x_arr4=x_min4:paso:x_max4;
feval1=f1(x_arr1);
feval2=f2(x_arr2);
feval3=f3(x_arr3);
feval4=zeros(length(x_arr4),1);
for i=1:length(x_arr4)
    feval4(i)=funcionrr(x_arr4(i));
end

% Interpolación de la funcion numerica funcionrr
x_points=x_min4:(x_max4-x_min4)/grado:x_max4;
fx_points=zeros(length(x_points),1);
for i=1:length(x_points)
    fx_points(i)=funcionrr(x_points(i));
end
coefs_rr = polyfit(x_points, fx_points, grado);
f4=poly2sym(sym(coefs_rr));
f4=matlabFunction(f4);
feval4_inter=zeros(length(x_arr4),1);
for i=1:length(x_arr4)
    feval4_inter(i)=f4(x_arr4(i));
end
norma=max(abs(feval4-feval4_inter));
figure
hold on
plot(x_arr4,feval4,DisplayName="numeric")
plot(x_arr4,feval4_inter,DisplayName="interpol")
xlabel("x",'FontAngle', 'italic')
ylabel("f(x)",'FontAngle', 'italic')
title("funcionrr")
grid on
legend()

% Ejecuciones de las fuciones de optimización
timeall=zeros(4,4,muestra);
for i=1:muestra

[x1_di,fx1_di,iter1_di,time1_di] = budi(f1,x_min1,x_max1,tol);
[x2_di,fx2_di,iter2_di,time2_di] = budi(f2,x_min2,x_max2,tol);
[x3_di,fx3_di,iter3_di,time3_di] = budi(f3,x_min3,x_max3,tol);
[x4_di,fx4_di,iter4_di,time4_di] = budi("funcionrr",x_min4,x_max4,tol);

[x1_cu,fx1_cu,iter1_cu,time1_cu] = incu(f1,x_min1,x_max1,tol,maxiter);
[x2_cu,fx2_cu,iter2_cu,time2_cu] = incu(f2,x_min2,x_max2,tol,maxiter);
[x3_cu,fx3_cu,iter3_cu,time3_cu] = incu(f3,x_min3,x_max3,tol,maxiter);
[x4_cu,fx4_cu,iter4_cu,time4_cu] = incu("funcionrr",x_min4,x_max4,tol,maxiter);

[x1_nw,fx1_nw,iter1_nw,time1_nw] = new(f1,x_min1,x_max1,tol);
[x2_nw,fx2_nw,iter2_nw,time2_nw] = new(f2,x_min2,x_max2,tol);
[x3_nw,fx3_nw,iter3_nw,time3_nw] = new(f3,x_min3,x_max3,tol);
[x4_nw,fx4_nw,iter4_nw,time4_nw] = new(f4,x_min4,x_max4,tol);

[x1_re,fx1_re,iter1_re,time1_re] = rein(f1,x_min1,x_max1,tol,alfa,beta,maxiter);
[x2_re,fx2_re,iter2_re,time2_re] = rein(f2,x_min2,x_max2,tol,alfa,beta,maxiter);
[x3_re,fx3_re,iter3_re,time3_re] = rein(f3,x_min3,x_max3,tol,alfa,beta,maxiter);
[x4_re,fx4_re,iter4_re,time4_re] = rein(f4,x_min3,x_max3,tol,alfa,beta,maxiter);

%agrupar los tiempos
timeall(1,:,i)=[time1_di time1_cu time1_nw time1_re];
timeall(2,:,i)=[time2_di time2_cu time2_nw time2_re];
timeall(3,:,i)=[time3_di time3_cu time3_nw time3_re];
timeall(4,:,i)=[time4_di time4_cu time4_nw time4_re];
end
mat_time_mean=mean(timeall, 3);
mat_time_std=std(timeall, 0, 3);

%agrupar el Nº de iteraciones
mat_iter(1,:)=[iter1_di iter1_cu iter1_nw iter1_re];
mat_iter(2,:)=[iter2_di iter2_cu iter2_nw iter2_re];
mat_iter(3,:)=[iter3_di iter3_cu iter3_nw iter3_re];
mat_iter(4,:)=[iter4_di iter4_cu iter4_nw iter4_re];

%agrupar los x de los minimos
mat_x(1,:)=[x1_di x1_cu x1_nw x1_re];
mat_x(2,:)=[x2_di x2_cu x2_nw x2_re];
mat_x(3,:)=[x3_di x3_cu x3_nw x3_re];
mat_x(4,:)=[x4_di x4_cu x4_nw x4_re];

%agrupar los fx minimos
mat_fx(1,:)=[fx1_di fx1_cu fx1_nw fx1_re];
mat_fx(2,:)=[fx2_di fx2_cu fx2_nw fx2_re];
mat_fx(3,:)=[fx3_di fx3_cu fx3_nw fx3_re];
mat_fx(4,:)=[fx4_di fx4_cu fx4_nw fx4_re];


% Exportar los datos a excel
datos = [mat_x', mat_fx', mat_iter',mat_time_mean',mat_time_std'];
writematrix(datos,'datos_act1.xlsx');


% Representación de funciones CON MINIMOS
figure
subplot(2,2,1)
hold on
plot(x_arr1,feval1)
plot(x1_di,fx1_di,'o')
xlabel("x",'FontAngle', 'italic')
ylabel("f(x)",'FontAngle', 'italic')
title("f_1(x)")
grid on
subplot(2,2,2)
hold on
plot(x_arr2,feval2)
plot(x2_di,fx2_di,'o')
xlabel("x",'FontAngle', 'italic')
ylabel("f(x)",'FontAngle', 'italic')
title("f_2(x)")
grid on
subplot(2,2,3)
hold on
plot(x_arr3,feval3)
plot(x3_di,fx3_di,'o')
xlabel("x",'FontAngle', 'italic')
ylabel("f(x)",'FontAngle', 'italic')
title("f_3(x)")
grid on
subplot(2,2,4)
hold on
plot(x_arr4,feval4)
plot(x4_di,fx4_di,'o')
xlabel("x",'FontAngle', 'italic')
ylabel("f(x)",'FontAngle', 'italic')
title("funcionrr(x)")
grid on

% Representación de funciones SIN MINIMOS
figure
subplot(2,2,1)
plot(x_arr1,feval1)
xlabel("x",'FontAngle', 'italic')
ylabel("f(x)",'FontAngle', 'italic')
title("f_1(x)")
grid on
subplot(2,2,2)
plot(x_arr2,feval2)
xlabel("x",'FontAngle', 'italic')
ylabel("f(x)",'FontAngle', 'italic')
title("f_2(x)")
grid on
subplot(2,2,3)
plot(x_arr3,feval3)
xlabel("x",'FontAngle', 'italic')
ylabel("f(x)",'FontAngle', 'italic')
title("f_3(x)")
grid on
subplot(2,2,4)
plot(x_arr4,feval4)
xlabel("x",'FontAngle', 'italic')
ylabel("f(x)",'FontAngle', 'italic')
title("funcionrr(x)")
grid on


