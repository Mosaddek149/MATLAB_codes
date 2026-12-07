x = [0 1 2 3 4 5];
y= [2.1 7.7 13.6 27.2 40.9 61.1];

[p,s]=polyfit(x,y,2);
xp=linspace(min(x),max(x),100);
yp=polyval(p,xp);

figure;
plot(xp,yp,'r-',Linewidth=2);
hold on;
plot(x, y, "o", MarkerFaceColor='b');
grid on;
xlabel('x');
ylabel('y');

st=norm(y-mean(y))^2;
sr=s.normr^2;
R2=(st-sr)/st;
disp(p);
fprintf("R2= %.4f", R2);