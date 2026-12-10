function [x,iter] = Jacobi(A,b,x0,tol,maxiter)
% Resolución de un sistema de ecuaciones lineales
% con el método de JACOBI
% condiciones de parada: tolerancia o máximo de iteraciones

x0(:)=x0;
b(:)=b;

L=tril(A,-1);
U=triu(A,1);
D=diag(diag(A));
H=-D\(L+U);
q=D\b;

res=1;
iter=1;
while res>tol && iter<=maxiter
    x=H*x0+q;
    iter=iter+1;
    res=norm(x-x0);
    x0=x;
end