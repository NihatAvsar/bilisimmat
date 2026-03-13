a = [1 0 2 1];
b = [1 -1 1];

pCarpim = conv(a, b)

Q=[1 2]
[bolum kalan]= deconv(pCarpim, Q)

%%
clc; clear all;

a = 0:2:20

a = a.*a

for i=1:11
    if a(i)>100
        a(i) = a(i).*sqrt(a(i))
    end
end
%%
a = linspace(10,50,15)

a([5 12]) = []
%%
p = [2 0 -5 10 -3];

x = [-2 0 2]

polyval(p,x)

%%
a = randi([1 100], 1, 20)
buyukler = a(a> mean(a))

%%
m = eye(5)
m(m == 0) = 5

%%
a = [3 -1 2;
 2 4 -1;
-1 2 5]
d = [10 -5 15]
d/a


