function [y] = efx1(x)
    
    y = ((x.^5) .* sqrt((5*x)-4)) ./ (((x.^2)-1).^3);
end