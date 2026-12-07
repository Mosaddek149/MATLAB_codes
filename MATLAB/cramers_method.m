A = [9 4 1; 1 -2 -6; 1 6 0]; % Coefficient matrix
b = [-17; 14; 4];
%% Cramer's Rule
A1 = A;
A1(1: end, 1) = b;
x1 = det(A1)/det (A)
% First unknown
A2 = A;
A2 (1: end, 2) = b;
x2 = det(A2)/det(A)
% Second unknown
A3 = A;
A3 (1:end, 3)=b;
x3= det(A3)/det(A)