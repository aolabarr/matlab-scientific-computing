%% ACTIVIDAD 3.EJERCICIO 1
clear; close; clc;

%% CÁLCULO DEL VOLUMÉN

% Parámetros del area definida
    m = 0.5;    b = 2;
    y_min = 0;  y_max = 4;
    x_min = 0;  x_max = 4;

% Parametros de las simulaciones
    N = 100;        % Discretización del dominio
    VISUAL = 0;     % Visualización de la "animación"
    ONLY = 0;       % Dibujar solo el volumen calculado 1:SI 0:N0
    nsim = 100;      % Nº de simulaciones             
    % nº de puntos por cada simulación
    npoints = [1e3 1e4 1e5 1e6 1e8 1e10];
    
% Solución exacta
syms y
fun = @(x) x.*y;
x_lim = m*y + b;
integral1 = matlabFunction(int(fun,0, x_lim));
V_exacta = integral(integral1,0,4);

% Dominio de la integral
fun = @(x,y) x.*y;
x_lim = @(y) m*y + b;
x_values = linspace(x_min,x_max,N);
y_values = linspace(y_min,y_max,N);

%% SIMULACIÓN DE MONTECARLO
% Generación de la nube de puntos
num_npoints = length(npoints);
nc = zeros(nsim, num_npoints);
for i=1:num_npoints
    for k=1:nsim
        r =rand(npoints(i),3);
        y = y_min + (y_max - y_min).* r(:,2);
        x = x_min + (x_max - x_min).* r(:,1);
        h = max(fun(x_values,y_values));
        z = h * r(:,3);
        idx=( z<=fun(x,y) & x<=x_lim(y) );
        nc(k,i)=sum(idx); % Count the number of success
    end
    if npoints(i) == 10000
        graph3D(x_values, y_values, fun, x, y, z, idx, ONLY);
    end
end

% VOLUMEN ESTIMADO
Area = (y_max-y_min)*(x_max - x_min);
V_hiper = Area*h; % Definimos el hiperpoliedro R
V_aprox = zeros(nsim,num_npoints);
for k=1:nsim
    for i=1:num_npoints
        V_aprox(k,i) = V_hiper * nc(k,i)/npoints(i);
    end
end

% Analisis del incertidumbre
V_mean = zeros(1,num_npoints);
V_sigma = zeros(1,num_npoints);
error = zeros(1,num_npoints);
for i=1:num_npoints
    V_mean(i) = mean(V_aprox(:,i));
    V_sigma(i) = std(V_aprox(:,i));
    error(i) = abs(V_mean(i) - V_exacta)/V_exacta*100;
end

%% Representación gráfica
% Evolución de la incertidumbre
if VISUAL == 1
    figure(100)
    hold on
    for i = 1:num_npoints
        for k = 1:nsim
            plot(npoints(i), V_aprox(k,i), 'ro', 'MarkerSize', 10); % Graficar el punto      
        end
    end
    plot(npoints, V_exacta*ones(length(npoints)), 'b--')
    set(gca, 'XScale', 'log');
    ylim([40 50])
    %xlim([-1000 1.1*max(npoints)])
    title("Incertidumbre - 100");
    xlabel('nº points'); ylabel('Volumen');
    grid on;
end

% Graficas de los parametros estadisticos
figure
subplot(2,2,1)
hold on
plot(npoints,V_mean)
plot(npoints, V_exacta*ones(length(npoints)), 'r--')
set(gca, 'XScale', 'log'); grid on;
ylim([44 46])
title("Media");
xlabel('nº points'); ylabel('Volumen');

subplot(2,2,3)
plot(npoints,V_sigma)
set(gca, 'XScale', 'log'); grid on;
title("Desviación");
xlabel('nº points'); ylabel('Volumen');

subplot(2,2,[2 4]);
plot(npoints,error)
set(gca, 'XScale', 'log'); grid on;
title("Error (%)");
xlabel('nº points'); ylabel('error(%)');


%% FUNCIO PARA GRAFICAR en 3D
function graph3D(x_values, y_values, fun, x, y, z, idx, ONLY)
    [X, Y] = meshgrid(x_values, y_values);
    Z = fun(X, Y);
    figure
    mesh(X, Y, Z, 'FaceColor', 'interp', 'EdgeColor', 'k');
    colormap('gray');
    xlabel("x"); ylabel("y"); zlabel("f(x,y)")
    %Los puntos aleatorios
    hold on
    axis square
    box on
    plot3(x(idx,1),y(idx,1),z(idx,1),'go','MarkerSize',1) % The points satisfying the criterion
    if ONLY == 0
        plot3(x(~idx,1),y(~idx,1),z(~idx,1),'ro','MarkerSize',1) % The points that not satify the criterion
    end
        title ("Volumen bajo superficie")
end