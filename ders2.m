linspace(1,2,40)
A=[1 2 4];
A

A(5)=12
A'
A.^2
A.*A
A./A
A+A
sum(A)
meanA = mean(A);
maxA = max(A);
minA = min(A);

polyval(A,3)
conv(maxA,minA,"full")
