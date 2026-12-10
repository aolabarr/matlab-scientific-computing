% SISTEMAS DE ECUACIONES NO LINEALES
% TEMA 10
clear;clc; close

x0=[vpa(2);vpa(-1)];               % para sistema1
%x0=[vpa(1);vpa(1);vpa(1);vpa(1)];   % para sistema2
digits(200);
tol=1e-5;
maxiter=40;

F='Sistema1';
[ACOC_N,sol_N,iter_N]=Newton_sis(F,x0,tol,maxiter);
[ACOC_Tr,sol_Tr,iter_Tr]=Traub_sis(F,x0,tol,maxiter);
[ACOC_GR,sol_GR,iter_GR]=GoldenRatio(F,x0,tol,maxiter);
[ACOC_NA,sol_NA,iter_NA]=NA(F,x0,tol,maxiter);
[ACOC_J,sol_J,iter_J]=Jarrat_sis(F,x0,tol,maxiter);
[ACOC_RN,sol_RN,iter_RN]=RN(F,x0,tol,maxiter);

if F=='Sistema1'
    [~,~] = Sistema1(x0,1);
    hold on
    plot(sol_GR(1),sol_GR(2),'o','DisplayName','Golden Ratio');
    plot(sol_J(1),sol_J(2),'o','DisplayName','Jarrat');
    plot(sol_NA(1),sol_NA(2),'o','DisplayName','NA');
    plot(sol_RN(1),sol_RN(2),'o','DisplayName','RN');
end