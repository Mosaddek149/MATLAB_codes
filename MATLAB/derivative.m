function dy = derivative (x, y)
N= length(x);
dy=zeros(size(x));

%FDS
dy(1)=(y(1)-y(2))/(x(1)-x(2));

%CDS
for i=2:N-1
    dy(i)=(y(i+1)-y(i-1))/(x(i+1)-x(i-1));
end

%BDS
dy(N)= (y(N)-y(N-1))/(x(N)-x(N-1));
end


