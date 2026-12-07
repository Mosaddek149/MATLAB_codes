x0=input('x0 ');
x1=input("x1 ");

for i=1:100
    x2= (x0*f1(x1)-x1*f1(x0))/(f1(x1)-f1(x0));
    err=abs((x2-x1)/x1);

    fprintf("iteration = %d  xr =%.6f  error=%.4f\n ", i, x2, err);
    if err< 0.0005
        break
    end
    x0=x1;
    x1=x2;
end

fprintf(" root is %.6f ",x2);