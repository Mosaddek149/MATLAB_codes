%Flase position
xl=input('xl : ');
xu = input (' xu : ');
cold=0;


if (f1(xl) * f1(xu)) > 0
    error('No roots');
end

for i=1:100
    c=(xl*f1(xu)-xu*f1(xl))/(f1(xu)-f1(xl));
    err= abs((c-cold)/c);
    fprintf("iteration = %d  xr =%.6f  error=%.4f\n ", i, c, err);

    if err<0.0005
        break
    
    elseif f1(xl) *f1(c)>0
        xl=c;
    else
        xu=c;
    end

    cold=c;
end

fprintf("root is %.6f\n ",c);

