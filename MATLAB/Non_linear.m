f=@(x)[ x(1).^2 + x(2).^2+x(3).^2-14;
    x(1).^2+2*x(2).^2-9;
    x(1)-3*x(2).^2+x(3).^2];
j=@(x)[2*x(1) 2*x(2) 2*x(3);
    2*x(1) 4*x(2) 0;
    1 -6*x(2) 2*x(3)]

xold=[1;1;1];
e=0.0001;
for i=1:100
    j1=j(xold);
    f1=-f(xold);
    xnew=xold + j1\f1;
    err=max(abs((xnew-xold)./xnew));

    xold=xnew;
    if err<0.0001
        break
    end
end
disp(xnew);
disp(i);

