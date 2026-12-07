A= input( 'coeff matrix: ');
B= input('vector ');
N=length(B);
x=zeros(N,1);


aug=[A B];

for j=1:N-1
    %pp
    [m p]=max(abs(aug(j:n,j)))
    c=aug(j,:);
    aug(j,:)=aug(j+p-1,:);
    aug(j+p-1,:)=c;




    for i=(j+1):N
        m=aug(i,j)/aug(j,j);
        aug(i,:)=aug(i,:)-m*aug(j,:);
    end
end

x(N)=aug(N,N+1)/aug(N,N);

for k= N-1:-1:1
    x(k)= (aug(k,N+1)-aug(k,k+1:N)*x(k+1:N))/aug(k,k);
end
x
