X=[0 2 5 7];
Y=[-1 5 12 20];
w=[1 1 10 1];

D=X.^2;
G=X.*Y;

A=[sum(w) sum(w.*X); sum(w.*X) sum(w.*D)];
B=[sum(w.*Y); sum(w.*G)];

a=A\B;  % Aa=B

a0=a(1);
a1=a(2);

fprintf(" y= %.4f + %.4f x \n", a0,a1);



xp=linspace(min(X),max(X),100);
yp=a0+a1*xp;

plot(X,Y, 'o', xp,yp, '-' )
xlabel('x');
ylabel('y');
legend('data points','best fitted curve');
grid on