y=[0 0.02 0.04 0.06 0.08 0.10];
T=[80 74.3 72 70.2 68.6 67.4];

k=0.028;
L=2;
w=0.50;
A=L*w;
h=0.02;
N=length(y);
dTdy=zeros(size(T));

dTdy(1)=(-3*T(1)+4*T(2)-T(3))/(2*h);

for i=2:(N-1)
    dTdy(i)=(T(i+1)-T(i-1))/(2*h);
end

dTdy(N)=(3*T(N)-4*T(N-1)+T(N-2))/(2*h);

Q=-k*A*dTdy;

Result=table(y',T',dTdy',Q', ...
    'VariableNames', {'Y', 'T', 'dTdy', 'Q'});
disp(Result);



