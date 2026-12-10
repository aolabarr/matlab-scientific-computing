function I=GaussChevyshevDoble (F,a,b,c,d,n,m)
% Parametros de entrada
% F   función simbólica de dos variables f(x,y)

syms x y z t

x1=(b-a)/2*z+(b+a)/2;
y1=(d-c)/2*t+(d+c)/2;

F=(b-a)*(d-c)/4*subs(F,[x,y],[x1,y1])*sqrt(1-z^2)*sqrt(1-t^2);
F=simplify(F);
F=matlabFunction(F);

[Xn, Cn] = xcGaussChevyshev(n);
[Xm, Cm] = xcGaussChevyshev(m);

I=0;
for i=1:n
    for j=1:m
        I=I+Cn*Cm*F(Xn(i),Xm(j));
    end
end