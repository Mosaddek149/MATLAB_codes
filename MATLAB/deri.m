function dy =deri(x,y)
    N=length(x);
    h=x(2)-x(1);
    dy=zeros(size(x));

    %FDS
    dy(1)=(-3*y(1)+4*y(2)-y(3))/(2*h);

    %cds
    for i=2:N-1
        dy(i)=(y(i+1)-y(i-1))/(x(i+1)-x(i-1));
    end

    %BDS

    dy(N)=(3*y(N)-4*y(N-1)+y(N-2))/(2*h);
end
