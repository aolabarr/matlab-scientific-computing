function [Fx0,JFx0] = Sistema1(x0,vis)
% Sistema de ecuaciones no lineales de n=2
% Input: Vector inicial
% Output: Vector de F(x0) , vector de J(x0)

syms x y
x0=x0(:); x0=x0';
F=[exp(x)*exp(y)+x*cos(y) ; x+y-1];
JF=jacobian(F);
Fx0=double(subs(F,[x,y],x0));
JFx0=double(subs(JF,[x,y],x0));
if vis==1
    figure
    hold on
    fimplicit(F,[-12,15]);
    plot(x0(1),x0(2),'o')
    xlabel('x')
    ylabel('y')
    legend('f1','f2','x0')
    
    grid on
end