a=input(' coeff mat ');
b=input(' Vector ');
p = input('initial guess ');
n=input('no. of iteration');
e=0.00001


N=length(b);
x=zeros(N,1);

for j=1:n
    for i=1:N
        x(i)=(b(i)/a(i,i)) - (a(i,[1:i-1,i+1:N])*p([1:i-1,i+1:N]))/a(i,i);
    end

  
fprintf("itertion no %d\n ",j);
x
if max(abs(x-p))<e
    break
end
p=x;  

end




