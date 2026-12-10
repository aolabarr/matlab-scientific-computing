% MODELADO DE SISTEMAS DINAMICOS
% ACTIVIDAD GRUPAL

%% NOTAS IMPORTANTES
% 1: Definir los valores iniciales en Callback de Simulink.
% 2: Actualizar los valores con SET (apretar botón de Callback)
% 3: ejecutar este script

% No se ha conseguido el ajuste del parámetro e
% Se ha ajustado gráficamente, valor estimado e = 0.25

%% PROGRAMA

out=sim("act2_model.slx");
load("DatosEmpiricos.mat");
close all;
clc;

% Datos empiricos
td=t;
rd=position;
vd=velocity;
position = [td position];
velocity = [td velocity];

% Simulacion
ts=out.tout;
r1s=out.r1;
r2s=out.r2;
rs=out.r;
vs=out.v;
mod_r1 = sqrt(r1s(1,1)^2+r1s(1,2)^2);

%% Calculo con ODE y RungeKutta.m
f=@(t,y) [y(2); -k*y(1)/(norm([y(1) y(3)]))^3; y(4); -k*y(3)/(norm([y(1) y(3)]))^3];
h=0.1;
N = round(tmax/h);
h = tmax/N;
tc=0:h:tmax;
ci=[x0 vx0 y0 sqrt(1+e)];
[tode,yode] = ode45(f, tc, ci);
yrk=RungeKutta(f,0,tmax,N,ci);

%% Ajuste de parametro con LSQCURVEFIT
min = 0.1; max = 0.5;
N_step = 50;
step = (max-min)/N_step;
vector_e = (min:step:max)';
parameter = zeros(length(vector_e),1);
lb = 0.1;
ub = 1;
data = [position(:,2) velocity(:,2) position(:,3) velocity(:,3)];
for i=1:length(vector_e)
initial_e = vector_e(i);
opt = optimoptions('lsqcurvefit','StepTolerance',1e-6,'FunctionTolerance',10e-6);
%opt.Algorithm = 'levenberg-marquardt';
parameter(i) = lsqcurvefit(@model,initial_e,td,data,lb,ub,opt);
end

figure
plot(vector_e,parameter,'o')
xlabel("initial e")
ylabel("convergence e")
grid on


%% Representacion datos empiricos
% x(t) y dx(t) relativas
figure
subplot(2,1,1)
hold on
plot(td,rd(:,1),DisplayName="position 1")
plot(td,vd(:,1),DisplayName="velocity 1")
xlabel("t")
title("Datos empiricos")
legend()
grid on
% y(t) y dy(t) relativas
subplot(2,1,2)
hold on
plot(td,rd(:,2),DisplayName="position 2")
plot(td,vd(:,2),DisplayName="velocity 2")
xlabel("t")
title("Datos empiricos")
legend()
grid on

% x(t) y(t) de la posición relativa
figure
hold on
plot(td,rd(:,1),DisplayName="position 1")
plot(td,rd(:,2),DisplayName="position 2")
xlabel("t")
title("Datos empiricos")
legend()
grid on

% Orbita relativa
figure
plot(rd(:,1),rd(:,2))
xlabel("position 1(t)")
ylabel("position 2(t)")
title("Datos empiricos")
grid on

%% Representacion simulacion
% x(t) y(t) de posiciones relativas
figure 
subplot
hold on
plot(ts,rs(:,1),DisplayName="rx")
plot(ts,rs(:,2),DisplayName="ry")
xlabel("t")
title("Simulación")
legend()
grid on

% Orbita relativa
figure
hold on
plot(rs(:,1),rs(:,2))
xlabel("x")
ylabel("y")
title("Simulación - Orbita relativa")
grid on

% Orbitas absolutas de masa 1 y 2
figure
hold on
i = 128; % valor del index del vector tiempo
plot(r1s(:,1),r1s(:,2),DisplayName="masa 1")
plot(r2s(:,1),r2s(:,2),DisplayName="masa 2")
plot(r1s(i,1),r1s(i,2),'o',DisplayName="inst. m1")
plot(r2s(i,1),r2s(i,2),'o',DisplayName="inst. m2")
xlabel("x")
ylabel("y")
title("Simulación - Orbitas absolutas")
grid on

%Representacion con ODE
figure
hold on
plot(tc,yode(:,1), DisplayName="x")
plot(tc,yode(:,3),DisplayName="y")
xlabel("t")
title("Orbita con ODE")
grid on
legend()

%% Representación combinada de datos empiricos y simulación
figure
hold on
plot(rd(:,1),rd(:,2), DisplayName="Data")
plot(rs(:,1),rs(:,2),DisplayName="Sim")
%plot(yode(:,1),yode(:,3),DisplayName="ode")
plot(yrk(:,1),yrk(:,3),'--',DisplayName="RK")
xlabel("x(t)")
ylabel("y(t)")
title("Orbita relativa")
grid on
legend()

%% función para el ajuste
function y = model(e, td)
    % Initial conditions (assuming starting from rest)
    ci(1) = -1; ci(2) = 0; ci(3) = 0;
    ci(4) = sqrt(1+e);
    k = 1;
    %Solve the differential equation numerically
    options = odeset('RelTol', 1e-10, 'AbsTol', 1e-10);
    [~,y] = ode45(@(t,y) dinamica(t, y, k), td, ci, options);
    ci=y(end,:);
    [~,y] = ode45(@(t,y) dinamica(t, y, k), td, ci, options);
end

function dydt = dinamica(t, y, k)
    % System dynamics (differential equations)
    dydt = [y(2); -k*y(1)/(norm([y(1) y(3)]))^3; y(4); -k*y(3)/(norm([y(1) y(3)]))^3];
end