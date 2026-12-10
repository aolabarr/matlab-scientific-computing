clear; clc; close; format long

%  pag. 12 ejemplo 1
F=@(x) sin(x).*exp(-x);
a=0; b=pi/2;
n1=4; n2=8;
I_t4=Trapecio(F,a,b,n1);
I_t8=Trapecio(F,a,b,n2);
I_s4=Simpson13(F,a,b,n1);
I_s8=Simpson13(F,a,b,n2);

%  pag. 12 ejemplo 2
Fx=[0;40.04;57.83;62.28;46.71;53.38;22.24];
ax=[0.5;1.4;0.75;0.9;1.3;1.48;1.5];
dWx=Fx.*cos(ax);
xx=[0;1.52;3.04;4.56;6.08;7.6;9.12];
I_t_datos=TrapecioDatos(xx,dWx);
I_s_datos=Simpson13Datos(xx,dWx);

% pag.34 ejemplo 10
F=@(x,y) sqrt((x.^2+y.^2)./(9-x.^2-y.^2));
a=0; b=1; c=0; d=1;
n=8; m=8;
n1=5; m1=5;
It_doble=TrapecioDoble(F,a,b,c,d,n,m);
Is_doble=Simpson13Doble(F,a,b,c,d,n,m);
syms x y
F=sqrt((x^2+y^2)/(9-x^2-y^2));
Igl_doble=GaussLegendreDoble(F,a,b,c,d,n1,m1);
Igc_doble=GaussChevyshevDoble(F,a,b,c,d,n1,m1);

% pag.21 ejemplo 5
syms x
F=exp(-x.^2);
a=1; b=1.5;
n=3;
I_Glegendre=GaussLegendre(F,a,b,n);

% pag.22 ejemplo 6
syms x
F=exp(x)/(sqrt(1-x^2));
a=-1; b=1;
n=5;
I_Gchevyshev=GaussChevyshev(F,a,b,n);

% pag.24 ejemplo 7
syms x
F=sin(x);
F=x^3+x^2-1;
a=1;
b=3;
n=2;
I_Glaguerre=GaussLaguerre(F,a,b,n);
