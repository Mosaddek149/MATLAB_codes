t = [1 2 3.25 4.5 6];
v = [5 6 5.5 7 5.5];
t_s = t * 60;
y = trapz(t_s, v);
fprintf('Total d = %.4f m\n', y);