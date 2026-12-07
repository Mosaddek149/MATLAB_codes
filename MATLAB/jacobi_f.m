function x = jacobi_f(a,b)

n=100;

N=length(b);
x=zeros(N,1);
y=zeros(N,1);
p=[0;0;0];

e=0.001;

for j=1:n
    for i=1:N
        x(i)=(b(i)/a(i,i))-(a(i,[1:i-1,i+1:N])*p([1:i-1,i+1:N]))/(a(i,i));
        p(i)=x(i);
    end
    
    if max(abs(x-y))<e
        break
    end
    y=x;
    


   
end
x
end