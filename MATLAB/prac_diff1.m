x=-5:1:5;
f=@(x) x.^3+2*x.^2 - x + 3;
y=f(x);
dy=deri(x,y);
dy_dx=3*x.^2 + 4*x -1;

Result=table(x',y',dy',dy_dx', ...
    'VariableNames',{'x','y','NA','Exact'});
disp(Result);


figure;
plot(x,dy,"b-",x,dy_dx,'r-');
grid on;
xlabel('x');
ylabel('dy/dx');
legend('NA','Exact');

