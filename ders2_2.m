rng(0);
Zor = randi([1,100],5,5);
mu = mean(Zor(:));

for i=1:5
    for j=1:5
        if i==j
            Zor(i,j) = 0;
        end
    end
end

Zor(:,[2 4]) =[];
Zor