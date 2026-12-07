x0 = input(' x0 :');
x1= input (' x1 :');

for i= 1:100
    x2 = x1-myfunc(x1)*(x1-x0)/((myfunc(x1)-myfunc(x0)));
    err = abs(x2-x1)/abs(x2)*100;
    fprintf("iter %d : x = %.6f , Error= %.4f%%\n",i ,x2, err);
    if err < 0.5
        break
    end
    x0=x1;
    x1=x2;
end

fprintf("Root is :%.6f\n", x2);


  