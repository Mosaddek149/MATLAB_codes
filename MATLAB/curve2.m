x=[1 3 5 6 9];
y=[9 18 1 -6 5];

[p,s]=polyfit(x,y,4);

f41=polyval(p,4);
fprintf("f(4)=%.5f\n",f41);

f42=interp1(x,y,4,'spline');
fprintf("f(4)=%.5f\n",f42);