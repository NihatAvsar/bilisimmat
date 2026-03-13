clc;
clear;

f = @(x) x^2 - 2;
df = @(x) 2*x;

x = 1; % başlangıç tahmini

for i = 1:10
    x = x - f(x)/df(x);
    fprintf('Iterasyon %d: %.10f\n', i, x);
end

fprintf('\nYaklaşık kök: %.10f\n', x);