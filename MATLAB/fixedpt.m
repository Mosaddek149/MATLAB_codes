x0=input(" x0: ");
x=x0;

for i = 1:100
    xnew=myg(x);
    err=abs(xnew-x)/abs(x)*100;
    fprintf("iter %d : x= %.6f , error=%.4f%%\n", i, xnew, err);
    if err<0.5
        break
    end
    x=xnew;
end
fprintf("Root is: %.6f\n ", xnew);