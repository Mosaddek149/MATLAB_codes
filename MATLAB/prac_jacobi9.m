a=input('A ');
b=input("B ");
p=input("initial guesss ");
n=input('no of iteration');
N=length(B);
x=zeros(N,1);
y=zeros(N,1);

e=0.001

for j=1:n
    for i=1:N
        x(i)=(b(i)/a(i,i))-(a(i,[1:i-1,i+1:N])*p([1:i-1,i+1:N]))/(a(i,i));
    end
    if max(abs(x-p))<e
        break
    end
    p=x;


   
end
x
%%
a=input('A ');
b=input("B ");
p=input("initial guesss ");
n=input('no of iteration');
N=length(b);

x=zeros(N,1);
y=zeros(N,1);

for j=1:n
    for i=1:N
        x(i)=(b(i)/a(i,i))-(a(i,[1:i-1,i+1:N]))*(p([1:i-1,i+1:N]))/(a(i,i));
        p(i)=x(i);
    end
    if max(abs(x-y))<0.0001
        break

    end
    y=x;
    
end
x
