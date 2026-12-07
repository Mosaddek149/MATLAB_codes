xl = input('Enter a: ');
xu = input('Enter b: ');

cold=xl

if myfunc(xl)*myfunc(xu) > 0
    error('No sign change in [a,b]');
end

for i = 1:100
    c = (xl+xu)/2;
    err=abs((c-cold)/c);
    fprintf('iter %d: x = %.6f error=%.5f \n', i, c, err);
    if err < 0.00005
        break
    elseif myfunc(xl)*myfunc(c) < 0
        xu = c;
    else
        xl = c;
    end
    cold=c;
end
fprintf('Root = %.6f\n', c);