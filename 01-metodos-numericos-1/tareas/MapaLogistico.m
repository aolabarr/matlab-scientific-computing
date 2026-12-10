% MAPA LOGISTICO
clear all
close all
clc
hold on

% ---- VALORES DE INICIO ---- %

% VALORES DE NU
% Valores de nu:    2.4 < nu < 4
nu_min=2.4;
nu_max=4;
N_nu= 1000; % Cantidad de nu

% VALORES DE X0
% Valores X0:        0 < X0 < 1
X0_min=0.1;
X0_max=0.9;
N_X0=1; % Cantidad de X0

% DISTRIBUCION DEL EJE X
N_X=2000;
eje_X=linspace(0,1,N_X);

% CANTIDAD de ITERACIONES de la FUNCION TRANSITORIA y ESTACIONARIA
N_trans=100;  
N_estac=3000;
% --------------------------- %

% Para cuando el cantidad de Nu-s y X0-s es 1, evitar el error
if N_nu~=1
    d_nu=(nu_max-nu_min)/(N_nu-1);
else
    d_nu=0;
end

if N_X0~=1
    d_X0=(X0_max-X0_min)/(N_X0-1);
else
    d_X0=0;
end

% --------------------------- %
% INICIALIZACIONES 
vector_nu=zeros(N_nu-1,1);

for i = 1:N_nu
    nu=nu_min+d_nu*(i-1);
    vector_nu(i)=nu;
    funcion = @(x) nu*x*(1-x);
    for j = 1:N_X0
        X0=X0_min+d_X0*(j-1);
        Fx_trans=X0;
        Xn=X0;
        % ejecutar parte transitoria
        for n = 1:N_trans
            Fx_trans(n+1)=funcion(Xn);
            Xn=Fx_trans(n+1);
        end
        Fx_estac=Xn;
        %ejecutar parte estacionaria
        for n = 1:N_estac
            Fx_estac(n+1)=funcion(Xn);
            Xn=Fx_estac(n+1);
        end
        matriz_X(:,i)=histcounts(Fx_estac,eje_X);
        % PARA GRAFICAR CADA FUNCION ITERADA
        %leyenda(i,j)=strcat("Nu=",num2str(nu)," y X0=",num2str(X0));
        %plot(graf_X,'DisplayName',leyenda(i,j));
    end
end
%figure
colormap(flipud(gray(256)));
image(vector_nu , eje_X, matriz_X)
%plot(vector_nu , vector_X)
%legend ('Location','southeast')
title("DIAGRAMA DE BIFURCACIÓN")
xlabel('$\mu$','Interpreter','latex','FontSize',14);
ylabel('$x\;\;$','Interpreter','latex','FontSize',14);
xlim([vector_nu(1) vector_nu(end)])
ylim([0 1])
%xlabel("Factor Nu")
%ylabel("Convergencia del Mapa Logístico")
%hold off

%set(gca,'YDir','normal');
%xlabel('$\mu$','Interpreter','latex','FontSize',14);
%ylabel('$x\;\;$','Interpreter','latex','FontSize',14);
%title('Diagrama de bifurcación del Mapa Logístico','FontSize',14)
