x=[0 1 2 3 4 5];
y=[2.1 7.7 13.6 27.2 40.9 61.1];
n=length(x);
xx=x.^2;
xy=x.*y;
xxy=(x.^2).*y;
x3=x.^3;
x4=x.^4;
A = [n sum(x) sum(xx);
    sum(x) sum(xx) sum(x3);
    sum(xx) sum(x3) sum(x4)];
b=[sum(y);
    sum(xy);
    sum(xxy)];
a=A\b;
a0=a(1);
a1=a(2);
a2=a(3);

ycalc = a0 + (a1)*x + (a2)*x.^2;

sr = sum((y-ycalc).^2);
st= sum((y-mean(y)).^2);

r2=(st-sr)/st;
disp(r2);
disp(a0);
disp(a1);
disp(a2);
