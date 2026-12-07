A= input('A= ');
B = input( 'B= ');
aug=[A B]

n=length(B);
for j=1:n

    [m,p]=max(abs(aug(j:n,j)));
    c=aug(j,:);
    aug(j,:)=aug(j+p-1,:); 
    aug(j+p-1,:)=c;
    aug

    aug(j,:)=aug(j,:)/aug(j,j);
    for i=1:n
        if i~=j
            m=aug(i,j);
            aug(i,:)=aug(i,:)-m*aug(j,:);
        end
    end

end
aug
