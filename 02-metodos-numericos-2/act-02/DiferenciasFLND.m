function [x,y_crout,y_gauss,t_crout,t_gauss] = DiferenciasFLND(a,b,alfa,beta,N)
% Diferencias finitas
% Problema lineal de segundo orden 
% con ondiciones Dirichlet
% N es el numero de intervalos
h=(b-a)/N;
x=a:h:b;
% Resolución del sistema A*y=d
% Contrucción de las diagonales de la matriz A
ds=(1-h)*ones(N,1);             % superdiagonal de A
ds(1)=2;                        % superdiagonal de A: 1º termino
di=(1+h)*ones(N,1);             % subdiagonal de A
di(end)=2;                      % subdiagonal de A: ultimo termino
dp=(h^2-2)*ones(N+1,1);         % diagonal principal de A
dp(1)=-h^2-2*h-2;               % diagonal principal de A: 1º termino
dp(end)=-1/3*h^2+4/3*h-2;       % diagonal principal de A: ultimo termino
% vector de los terminos independientes
d=-2*h^2*cos(x);                % vector
d(1)=d(1)-alfa*(2*h+2*h^2);     % vector 1º termino
d(end)=d(end)+4/3*beta*(h-h^2); % vector 1º terminoultimo termino
d=d(:);

% Construcción de la matriz A
A=zeros(N+1);
for i=2:N+1
    A(i,i)=dp(i);
    A(i-1,i)=ds(i-1);
    A(i,i-1)=di(i-1);
end
A(1,1)=dp(1);

% Algoritmo de Crout
tic;
y_crout=Crout_act2(dp,ds,di,d);
t_crout=toc;

% Algoritmo de Gauss
tic;
y_gauss=A\d;
t_gauss=toc;

x=x(:);
end