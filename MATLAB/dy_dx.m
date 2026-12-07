x=-5:1:5;
y= x.^3+2*x.^2-x+3;

dy=derivative(x,y);
dy_ext= 3*x.^2 +4*x-1;
result=table(x',y',dy',dy_ext', ...
    'VariableNames',{'x','y','Numerical_dydx','Exact_dydx'});
disp(result);

figure;
plot(x,dy,"r-",'LineWidth',2);
hold on;
grid on;
plot(x,dy_ext,"b--",'LineWidth',2);
xlabel('x');
ylabel('y');
legend('Numerical', 'Exact');

