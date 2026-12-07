x0= input(" x0: ");
x=x0;

for i= 1:100
    xnew= x- myfunc(x)/mydiff(x);
    err=abs(xnew-x)/abs(xnew)*100;
    fprintf("iter %d : x= %.5f , dx = %.5f\n", i, xnew, mydiff(x));
    if myfunc(xnew)<0.00001
        break
    end
    x=xnew;
end
fprintf( "Root is : %.5f ", xnew);