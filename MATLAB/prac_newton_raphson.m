x=input('initial guess ');

for i=1:100
    xnew=x-f1(x)/f2(x);
    err=abs((xnew-x)/xnew);

    fprintf("iteration = %d  xr =%.6f  error=%.4f\n ", i, xnew, err);
    if err< 0.0005
        break
    end
    x=xnew;
end

fprintf(" root is %.6f ",xnew);