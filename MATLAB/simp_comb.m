a=0;
b=4;
p=input('enter P(even) ');
q=input('enter q (multiple of 3) ');
n=p+q;
h=(b-a)/n;
s1=0;


for k=1:(p/2)
    s1=s1+ f1(a+h*(2*k-2)) + 4*f1(a + h*(2*k-1)) + f1(a+h*2*k);
end

I1=h*s1/3;


d=a+p*h;
s2=0;
for k=1:(q/3)
    s2=s2+ f1(d + h*(3*k-3))+ 3*f1(d + h*(3*k-2)) + 3*f1(d+h*(3*k-1)) + f1(d+h*3*k);
end

I2=3*h*s2/8;

I=I1+I2


