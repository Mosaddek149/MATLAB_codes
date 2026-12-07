a=input(' coeff mat ');
b= input(' vector ');
p=input('initial guess ');
n= 20;
e=0.0001;
N=length(b);
x=zeros(N,1);
y=zeros(N,1);

for j=1:n
    for i=1:N
        x(i)=(b(i)/a(i,i)) - (a(i,[1:i-1,i+1:N])*p([1:i-1,i+1:N]))/a(i,i);
        p(i)=x(i);
    end
fprintf("iteration no %d\n ", j)
x
if abs(x-y)<e
    break
end
y=x;
end