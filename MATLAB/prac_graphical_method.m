f=@(x) x.^3+2*x.^2-x+3;
x=linspace(-4,2,400);
y=f(x);

x_sol=fzero(f,[-3 1.5]);
y_sol=f(x_sol);

figure;
plot(x,y,'-',x_sol,y_sol,'o');
title('Graphical Method');
xlabel('x');
ylabel('y');
grid on;
legend('function','solution');

disp(x_sol);


