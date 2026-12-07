v=[0 2 4 6 8];
F=[0 18 52 98 160];
[p,s]=polyfit(v,F,4);
x=polyval(p,4.45);
fprintf(" F= %.4f\n ",x);

x1=interp1(v,F,4.45,'spline');
x2=interp1(v,F,4.45,'linear');
x3=interp1(v,F,4.45,'cubic');
fprintf(" F= %.4f\n F= %.4f\nF= %.4f\n",x1,x2,x3);