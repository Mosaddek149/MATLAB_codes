a=0;
b=4;
n=input('Enter n ');
h=(b-a)/n;
s=0;
for k=1:n
    s=s+f(a+h*(k-1))+f(a+h*(k));
end
I=h*s/2;
disp(I);       