A=input('coeff mat ');
B= input(' source vector ');

n=length(B);
x=(zeros(n,1));

aug=[A B];

for j=1:n
    aug(j,:)=aug(j,:)/aug(j,j);

    for i=1:n
        if i~=j
            m=aug(i,j);
            aug(i,:)=aug(i,:)-m*aug(j,:);
        end

    end
end
aug