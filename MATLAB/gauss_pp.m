A=input('Enter coeff matrix ' );
B=input('Source vector ');
n=length(B);
x=zeros(n,1);

aug=[A B]

for j=1:n-1
    %PARTIAL PIVOTING
    [M,p]=max(abs(aug(j:n,j)));
    c=aug(j,:);
    aug(j,:)=aug(p+j-1,:);
    aug(p+j-1,:)=c;



    %ECHLON
    for i=j+1:n
        m=aug(i,j)/aug(j,j);
        aug(i,:)=aug(i,:)-m*aug(j,:);
    end
end

aug
x(n)=aug(n,n+1)/aug(n,n);

for k=n-1:-1:1
    x(k)=(aug(k,n+1)-aug(k,k+1:n)*x(k+1:n))/aug(k,k);
end
x