function At = expModel(A0, At1, t1, t)
    k = log(At1 / A0) / t1;
    
    At = A0 * exp(k * t);
end