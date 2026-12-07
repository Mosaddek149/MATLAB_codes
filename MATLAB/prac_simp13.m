a=input("LL ");
b=input("UL ");
n=input("n ");

h=(b-a)/n;
s=0;

for k=1:(n/2)
    s=s+f1(a+h*(2*k-2)) + 4* f1(a+h*(2*k-1)) +f1(a+h*(2*k));
end

I=h*s/3;

disp(I);
