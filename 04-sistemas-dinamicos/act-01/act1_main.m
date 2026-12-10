% ACTIVIDAD 1
% VISUALIZACIÓN

clear; clc;
%close all;

out=sim("Act_1.slx");
run("Act_1_solver.m")

% Limpiar el workspace
clc;
list1 = {'out','N','t_array','a_array','ci_array'};
list2 = {'Y_rk','Y_rk_a','Y_rk_ci','Y_rk_aci'};
var = who; % Obtener los nombres de todas las variables
var_del = var(~ismember(var,list1)); % Encontrar variables no 'out'
var_del = var_del(~ismember(var_del,list2)); % Encontrar variables no 'out'
for i = 1:numel(var_del) % Borrar variables no 'out'
    eval(sprintf('clear %s', var_del{i}));
end
pause(0.1);
clear var
clear var_del

% Variables de modelo Simulink
t=out.tout;
y(:,1)=out.y.data;
y(:,2)=out.y2.data;
[A, A0, T, F] = get_signal_values(t,y);

% VALORES CONSTANTES
if length(a_array)==1 && length(ci_array)==1
    figure
    subplot (2,1,1)
    plot(t_array,Y_rk(:,1))
    xlabel("t(s)")
    ylabel("y(t)")
    title("posición")
    subplot (2,1,2)
    plot(t_array,Y_rk(:,2))  
    xlabel("t(s)")
    ylabel("y'(t)")
    title("velocidad")
    
    figure
    if (max(Y_rk(:,1)) - min(Y_rk(:,1))) < 0.01
        plot(Y_rk(:,1),Y_rk(:,2),'o')
    else
        plot(Y_rk(:,1),Y_rk(:,2),'-')
    end
    
    xlabel("y(t)")
    ylabel("y'(t)")
    name=['y',sprintf('%c', 8320),'',sprintf('=%.1f', ci_array),sprintf(' a=%.1f', a_array)];
    title("Órbitas cerradas", name)
    grid on
end


% Parámetro a variable
if length(a_array) > 1 && length(ci_array)==1
    figure
    for i=1:length(a_array)
        subplot (2,1,1)
        hold on
        plot(t_array,Y_rk_a(:,1,i))
        subplot (2,1,2)
        hold on
        plot(t_array,Y_rk_a(:,2,i))  
    end
    subplot (2,1,1)
    xlabel("t(s)")
    ylabel("y(t)")
    title("posición")
    subplot (2,1,2)
    xlabel("t(s)")
    ylabel("y'(t)")
    title("velocidad")
    
    figure
    hold on
    for i=1:length(a_array)
        name=sprintf('a=%.0f', a_array(i));
        plot(Y_rk_a(:,1,i),Y_rk_a(:,2,i),DisplayName=name)
    end
    xlabel("y(t)")
    ylabel("y'(t)")
    name=['y', sprintf('%c', 8320), '',sprintf('=%.1f', ci_array)];
    title("Órbitas cerradas", name)
    grid on
    legend('Location', 'southeastoutside')
end

% CI variable
if length(ci_array) > 1 && length(a_array)==1

    figure
    for i=1:length(ci_array)
        subplot (2,1,1)
        hold on
        plot(t_array,Y_rk_ci(:,1,i))
        subplot (2,1,2)
        hold on
        plot(t_array,Y_rk_ci(:,2,i))  
    end
    subplot (2,1,1)
    xlabel("t(s)")
    ylabel("y(t)")
    title("posición")
    subplot (2,1,2)
    xlabel("t(s)")
    ylabel("y'(t)")
    title("velocidad")
    
    figure
    hold on
    for i=1:length(ci_array)
        name=['y', sprintf('%c', 8320), '',sprintf('=%.1f', ci_array(i))];
        if (max(Y_rk_ci(:,1,i)) - min(Y_rk_ci(:,1,i))) < 0.01
            plot(Y_rk_ci(:,1,i),Y_rk_ci(:,2,i),'o',DisplayName=name)
        else
            plot(Y_rk_ci(:,1,i),Y_rk_ci(:,2,i),'-',DisplayName=name)
        end
    end
    xlabel("y(t)")
    ylabel("y'(t)")
    title(sprintf('Órbitas cerradas (a=%.1f)', a_array))
    grid on
    legend('Location', 'southeastoutside')

end

% CI & a variable (con CODIGO)
if length(ci_array) > 1 && length(a_array) > 1
    x_points = [];
    y_points = [];
    z_points = [];
    q_points = [];
    for i=1:length(a_array)
        aux=a_array(i)*ones(length(ci_array)*N,1);
        aux=aux(:,1);
        x_points=[x_points;aux];
    end
    for i=1:length(a_array)
        for j=1:length(ci_array)
            aux=ci_array(j)*ones(N,1);
            aux=aux(:,1);
            y_points=[y_points;aux];
        end
    end
    for i=1:length(a_array)
        for j=1:length(ci_array)
            z_points=[z_points;Y_rk_aci(:,1,i,j)];
        end
    end
    for i=1:length(a_array)
        for j=1:length(ci_array)
            q_points=[q_points;abs(Y_rk_aci(:,2,i,j))];
        end
    end

figure
% Graficar en 3D
scatter3(x_points, y_points, z_points, [], q_points, 'filled'); % Colores definidos por vector q_points
colorbar; % Mostrar barra de colores
xlabel('a');
ylabel('y_0');
zlabel("y(t)");
ylabel(colorbar, "y'(t)")
title("Mapa de oscilaciones")

end


%{
% SIMULACIÓN INICIAL 
% Posición y velocidad
figure
subplot (2,1,1)
plot(t,y(:,1))
current_ylim = ylim;
ylim([current_ylim(1), 1.1*current_ylim(2)]);
xlabel("t(s)")
ylabel("y(t)")
title("posición")
subplot (2,1,2)
plot(t,y(:,2))
xlabel("t(s)")
ylabel("y'(t)")
title("velocidad")
% Amplitud
figure
hold on
plot(array_max(:,1),array_max(:,2))
plot(array_min(:,1),array_min(:,2))
current_ylim = ylim;
ylim([0, 1.2*current_ylim(2)]);
xlabel("t(s)")
ylabel("A(t)")
title("Amplitud oscilación")
% Diagrama de fase
figure
plot(y(:,1),y(:,2));
xlabel("y(t)")
ylabel("y'(t)")
title("Atractor del sistema")
grid on
%}

% Funcion Busqueda de la AMPLITUD / PERIODO / FRECUENCIA
function [A, A0, T, F] = get_signal_values(t,y)
    maxs=y(1,1);
    mins=y(1,1);
    k_max=1;
    k_min=1;
    bool_min=0;
    array_max=[0 0; 0 0];
    array_min=[0 0; 0 0];
    for i=1:length(y(:,1))-1
        if y(i,1) < y(i+1,1)
            maxs = y(i+1,1);
            tmax= t(i+1);
            bool_max = 1;
        elseif bool_max==1
            array_max(k_max,:)=[tmax maxs];
            k_max=k_max+1;
            bool_max=0;
        end
        if y(i,1) > y(i+1,1)
            mins = y(i+1,1);
            tmin= t(i+1);
            bool_min = 1;
        elseif bool_min==1
            array_min(k_min,:)=[tmax maxs];
            k_min=k_min+1;
            bool_min=0;
        end
    end
    A=(mean(array_max(:,2))-mean(array_min(:,2)))/2;
    A0=(mean(array_max(:,2))+mean(array_min(:,2)))/2;
    T=array_max(10,1) - array_max(9,1);
    F=1/T;
end
