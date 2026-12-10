% EJERCICIO 2
% MONTECARLO CON SIMULINK
clear; clc; close all;

numruns = 100;

sol_zero = zeros(numruns, 1);
figure
for i=1:numruns
    sim("act32_model");
    t = ans.tout;
    r = ans.r;
    theta = ans.theta;
    rdot = ans.rdot;
    w = ans.thetadot;
     
    subplot(1,3,1)
    hold on
    plot(t,r);
    subplot(1,3,2)
    hold on
    plot(t,theta);
    subplot(1,3,3)
    hold on
    plot(r,rdot,'o')
    
    sol_zero(i) = r(end,1);
end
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
sgtitle('Simulink','HorizontalAlignment','left');

% LONGITUD cuando theta(t) = 0
sol_mean = mean(sol_zero);
sol_std = std(sol_zero);
sol_fish = skewness(sol_zero);
sol_kurt = kurtosis(sol_zero);

figure
hold on
plot(sol_zero,'o');
plot(sol_mean*ones(length(sol_zero),1), '--', LineWidth=2);
plot((sol_mean+sol_std)*ones(length(sol_zero),1), '--', Color='g');
plot((sol_mean-sol_std)*ones(length(sol_zero),1), '--', Color='g');
ylabel("longitud (r)");
title("Distribution theta(t) = 0 - Simulink")
set(gca, 'XTick', []);
grid on

% HISTOGRAMA
figure
histogram(sol_zero);
xlabel("longitud r (zero crossing)");
ylabel("frecuencia de suceso")
title("Histograma");
grid on