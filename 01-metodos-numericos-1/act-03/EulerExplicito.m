function y = EulerExplicito(F,a,b,y0,N)
% Resolución de PVI
% Ecuacion diferencial de 1º orden
% método de Euler explícito

h=(b-a)/N;
x=a:h:b;
y=zeros(N+1,1);
y(1)=y0;

for i=1:N
    y(i+1)=y(i)+h.*F(x(i),y(i));
end