a=0;
b=4;
n=input("Enter n ");
h=(b-a)/n;
s=0;
m=n/2;
for k=1:m
    s=s+f(a+h*(2*k-2))+4*f(a+h*(2*k-1))+f(a+h*(2*k));
end

I=h*s/3;
disp(I);
    