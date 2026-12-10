function [Fx0,JFx0] = Sistema2(x0,vis)
% Sistema de ecuaciones no lineales de n=2
% Input: Vector inicial
% Output: Vector de F(x0) , vector de J(x0)

syms t x y z
x0=x0(:); x0=x0';
F=[y*z+t*(y+z); x*z+t*(x+z); x*y+t*(x+y); x*y+x*z+y*z-1];
JF=jacobian(F);
Fx0=double(subs(F,[t,x,y,z],x0));
JFx0=double(subs(JF,[t,x,y,z],x0));

if vis==1
    figure
    hold on
    fimplicit(F);
    %plot(x0(1),x0(2),'o')
    xlabel('x')
    ylabel('y')
    legend('f1','f2','x0')
    
    grid on
end

end