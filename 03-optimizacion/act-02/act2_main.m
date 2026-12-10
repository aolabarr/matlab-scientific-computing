% Actividad 2 grupal de optimizacion
clear; close all; clc; format long

%% OBSERVACIONES
% Importante no utilizar los valores extremos de la gradiente en el calculo
% de la norma.

%% ALGORITMO DE OPTIMIZACIÓN. MÉTODO DEL GRADIENTE
% Parámetros
N_vector = [5 10 20 50]';

for i=1:length(N_vector)
N = N_vector(i);                    % nº de intervalos de discretización
maxiter = 10000;            % maximo de iteraciones
tol = 1e-6;
tmin = 0;                   % Min intervalo de paso unidimensional t
tmax = 1;                   % Max intervalo de paso unidimensional t

% Intervalo discretizado x entre[0,1];
a = 0; b = 1;
h = (b-a)/N;
x = a:h:b; x=x';

% Inicialización de variables
u=ones(N+1,1);              % Primer iterado de la función u(x)
u(1) = 1;                   % Valor extremo izquierdo (0,1)
u(end) = 1;                 % valor extremo derecho (1,1)

iter = 0;
Gk = gradiente_fun(u);
while norm(Gk(2:N)) >= tol && iter < maxiter 
    %t = bu_fibo(@fun_t,tmin, tmax, tol, u, Gk);
    t = budi(@fun_t, tmin, tmax, tol, u, Gk);
    %fprintf('paso:%.4f\n', t);
    u(2:N) = u(2:N) - t*Gk(2:N); % Actualizar función excepto los extremos
    Gk = gradiente_fun(u);
    iter = iter + 1;
end
Gk_norma(i,1) = norm(Gk);
T(i,1) = 2*pi*fun(u); % Valor del area final
N_iter(i,1) = iter;
figure(1)
hold on
plot(x,u,'-',DisplayName= num2str(N_vector(i)))
end
solucion = [N_vector T Gk_norma N_iter];

%% Resultado analitico.
% Ecuación de la catenaria.
x_sol = a:0.01:b; x_sol=x_sol';
ec = @(x) x*cosh(0.5/x)-1;
sol0 = 1;
A = fsolve (ec,sol0);       % Amplitud en y de la flecha más baja de la catenaria
B = 0.5;                    % Posición en x de la flecha más baja de la catenaria
fun_an=@(x) A*cosh((x-B)/A);
y_sol=fun_an(x_sol);

%% Resultado

% Valores obtenidos de area y el norma del error
%fprintf('PUNTO ÓPTIMO\n');
%fprintf('Valor area: %.6f\nNorma del Gradiente: %.6f\n', T,norm(Gk));

% Representación grafica
figure(1)
hold on
%plot(x,u,'o-',DisplayName="numeric")
plot(x_sol,y_sol,'--',DisplayName="analitic", LineWidth=1, color="k")
xlabel("x")
ylabel("u(x)")
%ylim([0.95*min(u) 1]);
grid on
legend()

%% FUNCIÓN OBJETIVO
function T = fun(u)
    N = length(u) - 1;
    Tj=zeros(N,1);    % vector de los sumandos de T
    for j=1:N
        Tj(j) = 1/(2*N) * (u(j+1)+u(j)) * sqrt(1 + N^2*(u(j+1)-u(j))^2);
    end
    T = sum(Tj);
end

%% GRADIENTE DE LA FUNCIÓN OBJETIVO
function Gk = gradiente_fun(u)
    N = length(u) - 1;
    Gk=zeros(N+1,1);
    % primer componente del gradiente
    k1=sqrt(1+N^2*(u(2)-u(1))^2);
    Gk(1)=1/(2*N) * (k1 - N^2 * (u(2)-u(1)) * (u(1)+u(2)) / k1);
    % Componentes intermendios del gradiente
    for j=2:N
        k1 = sqrt(1 + N^2*(u(j+1)-u(j))^2);
        k2 = sqrt(1 + N^2*(u(j)-u(j-1))^2);
        Gk(j) = (k1 - N^2 * (u(j+1)-u(j)) * (u(j+1)+u(j)) / k1);
        Gk(j) = Gk(j) + (k2 + N^2 * (u(j)-u(j-1)) * (u(j-1)+u(j)) / k2);
        Gk(j) = 1/(2*N) * Gk(j);
    end
    % (n+1) El ultimo componente del gradiente
    k1=sqrt(1 + N^2*(u(end)-u(end-1))^2);
    Gk(end)=1/(2*N)*(k1 + N^2 * (u(end)-u(end-1)) * (u(end-1)+u(end)) / k1);
end

%% FUNCION UNIDIMENSIONAL DE BUSQUEDA DE PASO
function Ft = fun_t(t, x0, Gk0)
    n = length(x0) - 1;
    x1 = x0;
    x1(2:n) = x0(2:n) - t.*Gk0(2:n);
    Ft = fun(x1);
end

%% BUSQUEDA UNIDIMENSIONAL DICOTOMICA
function x = budi(f,a,b,tol,x0, Gk0)
% Función de busqueda dicotómica
% INPUT
% f: función anónima de matlab
% a,b: valores del intervalo [a,b]
% tol: condición de parada de tolerancia
% OUTPUT
% x: valor de x donde s da el mínimo
% fx: valor del mínimo f(x)
% iter: nº de iteraciones realizadas
format long
eps=10^-7;
iter=0;
if tol <= eps
    fprintf('La tolerancia debe ser mayor que %0.0e\n', eps);
end
while (b-a) >= tol
    x1=(a+b)/2;
    xa=x1-eps/2;
    xb=x1+eps/2;
    fxa=f(xa, x0, Gk0);
    fxb=f(xb, x0, Gk0);
    if fxa <= fxb
        b=xb;
    elseif fxa > fxb
        a=xa;
    end
    iter=iter+1;
end
x=(a+b)/2;
end

%% BUSQUEDA UNIDIMENSIONAL fibonacci
function x = bu_fibo(f,a,b,tol,x0, Gk0)
format long
w = b-a;
n = 1;
ratio = w/tol;
F=[1 1];
while ratio >= F(n)
    F(n+2)=F(n+1)+F(n);
    n=n+1;
end
k=0;
while w >= tol
    w=F(n-k-1)/F(n-k)*w;
    xa=b-w;
    xb=a+w;
    fxa=f(xa, x0, Gk0);
    fxb=f(xb, x0, Gk0);
    if fxa >= fxb
        a=xa;
    else
        b=xb;
    end
    w=b-a;
    k=k+1;
end
x=(a+b)/2;
end