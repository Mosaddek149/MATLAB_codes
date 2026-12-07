a=0;
b=4;

n=input('n ');
h=(b-a)/n;
s=0;

for k=1:n
    s=s+f1(a+h*(k-1))+f1(a+h*k);
end;

I=h*s/2;
disp(I);