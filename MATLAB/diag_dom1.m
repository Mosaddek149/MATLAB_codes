a=input("matrix A= ");
b=input("vector B= ");
n=length(b);


r=sum(abs(a),2);
d=abs(diag(a));
w=r-d;

if all(d>=w) && any(d>w)
    disp('diagonally dominant');
else
    p=perms(1:n);
    found=false;
    for k=1:size(p,1)
        ap=a(p(k,:), :);
        bp=b(p(k,:));

        rp=sum(abs(ap),2);
        dp=abs(diag(ap));
        wp=rp-dp;

        if all(dp>=wp) && any(dp>wp)
            a=ap;
            b=bp;
            found=true;
            disp(a);
            disp(b);
            break
        end
    end
    if ~found
        error(' Not possible');
    end
end
aug=[a b]

x=jacobi_f(a,b);
disp(x);
