x=[0 2 2.5 1 4 7];
y=[0 1 2 3 6 2];
w=[5 10 9 0 3 27];

xx=x.^2;
yy=y.^2;
xy=x.*y;
wx=w.*x;
wy=w.*y;
n=length(w);

A=[n sum(x) sum(y); sum(x) sum(xx) sum(xy); sum(y) sum(xy) sum(yy)];
B=[ sum(w);sum(wx);sum(wy)];

a=A\B;

a0=a(1);
a1=a(2);
a2=a(3);

fprintf("w= %.4f + %.4f x + %.4f y", a0,a1,a2);