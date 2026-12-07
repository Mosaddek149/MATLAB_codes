
% Given data
y = [0 0.02 0.04 0.06 0.08 0.10];       % Distance (m)
T = [80 74.3 72 70.2 68.6 67.4];         % Temperature (deg C)

% Constants
k = 0.028;        % Thermal conductivity (W/m.K)
L = 2;            % Plate length (m)
W = 0.5;          % Plate width (m)
A = L * W;        % Surface area (m^2)

h = y(2) - y(1);  % Step size

n = length(y);
dTdy = zeros(1,n);

% O(h^2) numerical differentiation

% First point: 3-point forward difference
dTdy(1) = (-3*T(1) + 4*T(2) - T(3))/(2*h);

% Interior points: central difference
for i = 2:n-1
    dTdy(i) = (T(i+1) - T(i-1))/(2*h);
end

% Last point: 3-point backward difference
dTdy(n) = (3*T(n) - 4*T(n-1) + T(n-2))/(2*h);

% Heat transfer rate
Q = -k * A .* dTdy;

% Display results
Result = table(y', T', dTdy', Q', ...
    'VariableNames', {'y_m', 'T_C', 'dTdy_K_per_m', 'Q_W'});

disp(Result);