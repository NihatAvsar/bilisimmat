
poly = @(x) 3*x.^5 + 4*x.^3 - x.^2 - 3*x + 2;
p = [3 0 4 -1 -3 2];
dp = polyder(p);
crit_pts = roots(dp);

values_at_crit = polyval(p, crit_pts).';  

max_val = max(values_at_crit);
min_val = min(values_at_crit);

crit_pts
values_at_crit
max_val
min_val