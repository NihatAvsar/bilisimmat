function [aritmetik, harmonik, geometrik] = ucOrt(a, b, c)
    % Ana fonksiyon: Üç sayının aritmetik, harmonik ve geometrik ortalamasını döndürür
    aritmetik = hesaplaAritmetik(a, b, c);
    harmonik = hesaplaHarmonik(a, b, c);
    geometrik = hesaplaGeometrik(a, b, c);
end

function xa = hesaplaAritmetik(a, b, c)
    xa = (a + b + c) / 3;
end

function xh = hesaplaHarmonik(a, b, c)
    xh = 3 / ((1/a) + (1/b) + (1/c));
end

function xg = hesaplaGeometrik(a, b, c)
    xg = (a * b * c)^(1/3);
end