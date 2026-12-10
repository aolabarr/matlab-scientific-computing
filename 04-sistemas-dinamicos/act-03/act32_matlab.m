% EJERCICIO 2.
% MONTECARLO CON MATLAB
clear; clc;

%Parametros de entrada del sistema
g = 9.80665;
k = 40;
m = 0.25;
L_mu = 0.5;
L_sigma = 0.02;
theta0 = 60*pi/180;
algorithm = "ode45";
t_end = 10;
h = 0.01;
numruns = 10000;
animation = 0;

% Modelo de la EDO
ode = @(t, x, L) [x(2);
                  x(1).*x(4)^2 + g*cos(x(3)) - k/m*(x(1)-L);
                  x(4);
                  (-2*x(2)*x(4) - g*sin(x(3)))/x(1)];
%system_model = @(t, x, L) ode(t, x, normrnd(L_mu, L_sigma));
options = odeset('Events', @zeroCrossingEvent);

% Vector tiempo para ode4
t_ode4 = (0:h:t_end)';
N = length(t_ode4);

% Simulación de Montecarlo
sol_zero = zeros(numruns,1);
figure
for i=1:numruns
    r0 = L_mu + L_sigma*randn;
    cc = [r0 0 theta0 0];
    system_model = @(t, x, L) ode(t, x, r0);
    
    if algorithm == "ode45"
        time_sim = [0 t_end];
        [t, sol] = ode45(system_model, time_sim, cc,options);
        %[t, sol] = ode45(system_model, time_sim, cc);
       
    elseif algorithm == "ode4"
        sol = RungeKutta(system_model, 0, t_end, N-1, cc);
        len = sum(sol(:,3) >= 0);
        aux = zeros(len,4);
        for j = 1:4
            aux(:,j) = sol(1:len,j);
        end
        sol = aux;
        t = t_ode4(1:len);
    end
    subplot(1, 3, 1)
    hold on
    plot(t,sol(:,1))
    subplot(1, 3, 2)
    hold on
    plot(t,sol(:,3))
    subplot(1, 3, 3)
    hold on
    plot(sol(:,1),sol(:,2),'o')
    % Longitud cuanto theta(t) = 0
    sol_zero(i) = sol(end,1);

end
% Representacion de r(t) y theta(t)
subplot(1, 3, 1)
title("Longitud (r)")
xlabel("t");
ylabel("r(t)");
ylim([0.4, 0.8]);
grid on
subplot(1, 3, 2)
title("Ángulo (theta)")
xlabel("t");
ylabel('theta(t)');
grid on
subplot(1, 3, 3)
title("Diagrama fase")
xlabel("r(t)");
ylabel("dr/dt(t)");
grid on
%annotation('textbox',[0.15 0.9 0.1 0.1],'String',['Matlab ', algorithm]);
sgtitle(['Matlab ', algorithm],'HorizontalAlignment','left');
% LONGITUD cuando theta(t) = 0
sol_mean = mean(sol_zero);
sol_std = std(sol_zero);
sol_fish = skewness(sol_zero);
sol_kurt = kurtosis(sol_zero);
% HISTOGRAMA
figure
histogram(sol_zero);
xlabel("longitud r (zero crossing)");
ylabel("frecuencia de suceso")
title(sprintf("Histograma\n%d sim - %s", numruns, algorithm));
grid on

% Represetacion de la distribución
figure
hold on
plot(sol_zero,'o');
plot(sol_mean*ones(length(sol_zero),1), '--', LineWidth=2);
plot((sol_mean+sol_std)*ones(length(sol_zero),1), '--', Color='g');
plot((sol_mean-sol_std)*ones(length(sol_zero),1), '--', Color='g');
ylabel("longitud (r)");
title(["Distribution theta(t) = 0 ", algorithm])
set(gca, 'XTick', []);
grid on

%% ANIMACION DEL MOVIMIENTO DEL PENDULO
if animation == 1
    position(:,1) = sol(:,1).*sin(sol(:,3));
    position(:,2) = sol(:,1).*cos(sol(:,3));
    figure(100)
    hold on
    for i = 1:length(position(:,1))
        figure(100)
        plot(position(i,1), -position(i,2), 'ro', 'MarkerSize', 10); % Graficar el punto actual
        title("Movimiento del pendulo"); % Título de la figura
        xlim([1.1*min(position(:,1)) 1.1*max(position(:,1))])
        ylim([-1 0]);
        xlabel('x'); % Etiqueta del eje x
        ylabel('y'); % Etiqueta del eje y
        grid on; % Mostrar cuadrícula
        pause(0.01); % Pausa
    end
end
    
%% ODE OPTIONS: ZERO CROSSING FUNCTION
function [value, isterminal, direction] = zeroCrossingEvent(~, x)
    % Set the value to be the variable x
    value = x(3);
    % Terminate the simulation when x crosses zero
    isterminal = 1; 
    % Detect both increasing and decreasing zero crossings
    direction = 0;
end

%% RUNGE KUTTA de orden 4
function Y = RungeKutta(F,a,b,N,Y0)
    % Resolución de PVI con el método de Runge Kutta
    % Sistema de ecuaciones diferenciales de 1º orden
    % variable independiente: t
    % variables dependientes: x, y,...
    % Parametros de entrada:
    %   F   Función anónima de Matlab o nombre de la función (*.m)
    %   a,b intervalo
    %   N   nº de subintervalos
    %   Y0  vector fila de las condiciones iniciales en t=0
    h=(b-a)/N;
    t=a:h:b;
    t=t(:);
    Y=zeros(N+1,length(Y0));
    Y(1,:)=Y0;
    for i=1:N
        k1=feval(F,t(i),Y(i,:))';
        k2=feval(F,t(i)+0.5*h,Y(i,:)+0.5*h.*k1)';
        k3=feval(F,t(i)+0.5*h,Y(i,:)+0.5*h.*k2)';
        k4=feval(F,t(i+1),Y(i,:)+h.*k3)';
        Y(i+1,:)= Y(i,:)+h/6*(k1+2*k2+2*k3+k4);
    end
end