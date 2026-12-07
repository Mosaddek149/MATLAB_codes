x=linspace(-10,3,400);
f=@(x) x.^3+2*x.^2-x+3;
y=f(x);

x_sol=fzero(f,1.5);
y_sol=f(x_sol);

figure;
plot(x,y,"r-", LineWidth=2);
hold on;
grid on;
plot(x_sol, y_sol, "k*", MarkerFaceColor='k');

title(' Graph Method');
xlabel('x');
ylabel('y');
legend('Function');

fprintf(' solution via GM :\nx = %.4f\n',x_sol);

