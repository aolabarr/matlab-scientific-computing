% ACTIVIDAD 1
% PVI con RUNGE KUTTA

%%%%%%% PARAMETROS ENTRADA
t0=0;
t1=50;
a_min=1;  % a <= 1
a_max=16;   % a >= 1
ci_min=0.1; % a <= 1
ci_max=1.6;   % a >= 1
h=0.01;
paso_a=2;
paso_ci=0.1;
%%%%%%%%%%%%%%%%%%%%%%%%%%

if a_min~=a_max && ci_min~=ci_max
    if a_max >= 1
        a_array1=a_min:paso_a:1;
        a_array2=(1+paso_a):paso_a:a_max;
        a_array=[a_array1 a_array2];
    else
        a_array=a_min:paso_a:a_max;
    end
    if ci_max >= 1
        ci_array1=ci_min:paso_ci:1;
        ci_array2=(1+paso_ci):paso_ci:ci_max;
        ci_array=[ci_array1 ci_array2];
    else
        ci_array=ci_min:paso_ci:ci_max;
    end
elseif a_min~=a_max && ci_min==ci_max
    if a_max >= 1
        a_array1=a_min:paso_a:1;
        a_array2=(1+paso_a):paso_a:a_max;
        a_array=[a_array1 a_array2];
    else
        a_array=a_min:paso_a:a_max;
    end
    ci_array=ci_min;
elseif a_min==a_max && ci_min~=ci_max
    if ci_max >= 1
        ci_array1=ci_min:paso_ci:1;
        ci_array2=(1+paso_ci):paso_ci:ci_max;
        ci_array=[ci_array1 ci_array2];
    else
        ci_array=ci_min:paso_ci:ci_max;
    end
    a_array=a_min;
else
    a_array=a_min;
    ci_array=ci_min;
end

g=9.80665;
N=(t1-t0)/h+1;
t_array=t0:h:t1;

% a constante / ci constante

if length(a_array) == 1 && length(ci_array)==1
        a=a_array;
        Y0=[ci_array, 0];
        PVI_act1=@(t,y) [y(2) ; g*(1-a*y(1).^3)];
        Y_rk=RungeKutta(PVI_act1,t0,t1,N-1,Y0);
        %[t_array,Y_rk]=ode45(PVI_act1,t_array,Y0);
end

% a variable / ci constante
if length(a_array) > 1 && length(ci_array)==1
    Y0=[ci_array, 0];
    Y_rk_a=zeros(N,2,length(a_array)+1);
    for i=1:length(a_array)
        a=a_array(i);
        PVI_act1=@(t,y) [y(2) ; g*(1-a*y(1).^3)];
        Y_rk=RungeKutta(PVI_act1,t0,t1,N-1,Y0);
        Y_rk_a(:,:,i)=Y_rk;
        %[t_ode,Y_ode]=ode45(PVI_act1,t_code,Y0);
        %Y_ode_a(:,:,i)=Y_ode;
    end
end

% ci variable / a constante
if length(ci_array) > 1 && length(a_array)==1
    a=a_array;
    Y_rk_ci=zeros(N,2,length(ci_array)+1);
    for i=1:length(ci_array)
        Y0=[ci_array(i), 0];
        PVI_act1=@(t,y) [y(2) ; g*(1-a*y(1).^3)];
        %[t_ode,Y_rk]=ode45(PVI_act1,t_array,Y0);
        Y_rk=RungeKutta(PVI_act1,t0,t1,N-1,Y0);
        Y_rk_ci(:,:,i)=Y_rk;
    end
end

% a variable / ci variable
if length(ci_array) > 1 && length(a_array) > 1
    Y_rk_aci=zeros(N,2,length(a_array)+1,length(ci_array)+1);
    for i=1:length(a_array)
        for j=1:length(ci_array)
            Y0=[ci_array(j), 0];
            a=a_array(i);
            PVI_act1=@(t,y) [y(2) ; g*(1-a*y(1).^3)];
            %[t_ode,Y_ode]=ode45(PVI_act1,t_code,Y0);
            Y_rk=RungeKutta(PVI_act1,t0,t1,N-1,Y0);
            Y_rk_aci(:,:,i,j)=Y_rk;
        end
    end
end
