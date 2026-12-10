% Ejemplos de TEMA 9
% Ecuaciones no lineales
clc; clear; close;
%digits=100;
syms x

f1=sin(x)-exp(-x); f2=(cos(x)).^2-x; f3=(x-1).^3-1;
df1=diff(f1); df2=diff(f2); df3=diff(f3);
ddf1=diff(df1); ddf2=diff(df2); ddf3=diff(df3);
f1=matlabFunction(f1); f2=matlabFunction(f2); f3=matlabFunction(f3);
df1=matlabFunction(df1); df2=matlabFunction(df2); df3=matlabFunction(df3);
ddf1=matlabFunction(ddf1); ddf2=matlabFunction(ddf2); ddf3=matlabFunction(ddf3);

% Representación gráfica
a=0;
b=2.5;
xx=a:0.01:b;
figure
hold on
plot (xx,f1(xx),"DisplayName","f1(x)")
plot (xx,f2(xx),"DisplayName","f2(x)")
plot (xx,f3(xx),"DisplayName","f3(x)")
legend()
grid on
% iteraciones iniciales: f1(0.1) , f2(0.1) , f3(1.7)
x0=vpa(1.7);
x1=vpa(x0+0.1);
tol=1e-100;
maxiter=60;

f=f3; df=df3; ddf=ddf3;

[ACOC_N,sol_N,iter_N]=Newton(f,df,x0,tol,maxiter);
[ACOC_ST,sol_ST,iter_ST]=Steffensen(f,x0,tol,maxiter);
[ACOC_Sec,sol_Sec,iter_Sec]=Secante(f,x0,x1,tol,maxiter);
[ACOC_H,sol_H,iter_H]=Halley(f,df,ddf,x0,tol,maxiter);
[ACOC_CH,sol_CH,iter_CH]=ChevyshevNL(f,df,ddf,x0,tol,maxiter);
[ACOC_SH,sol_SH,iter_SH]=SuperHalley(f,df,ddf,x0,tol,maxiter);
[ACOC_Trap,sol_Trap,iter_Trap]=TrapeciosNL(f,df,x0,tol,maxiter);
[ACOC_Tr,sol_Tr,iter_Tr]=Traub(f,df,x0,tol,maxiter);
[ACOC_Os,sol_Os,iter_Os]=Ostrowski(f,df,x0,tol,maxiter);
[ACOC_J,sol_J,iter_J]=Jarrat(f,df,x0,tol,maxiter);


