 kokbulma(2,5,2)

 help kokbulma %yorum satırlarını getirir

 daire(4)
 x = 1:2:11
 efx1(x)

 derece(-5)
 derece(30)
 %%
a = 3;
b = 5;
c = 8;

[aritmetik, harmonik, geometrik] = ucOrt(a, b, c);

fprintf('Aritmetik Ortalama: %.4f\n', aritmetik);
fprintf('Harmonik Ortalama: %.4f\n', harmonik);
fprintf('Geometrik Ortalama: %.4f\n', geometrik);

%%
A0_nufus = 67; 

t1_nufus = 6;
At1_nufus = 79; 

t_hedef = 20;

nufus_2000 = expModel(A0_nufus, At1_nufus, t1_nufus, t_hedef);
fprintf('a) Meksika''nin 2000 yilindaki tahmini nufusu: %.2f milyon\n', nufus_2000);

%%
A0_madde = 7; 

t1_madde = 5.8; 
At1_madde = A0_madde / 2; 

t_sure = 30;

kalan_madde = expModel(A0_madde, At1_madde, t1_madde, t_sure);
fprintf('b) 30 yil sonra kalan radyoaktif madde miktari: %.4f gram\n', kalan_madde);

%%
% --- Meksika Nufusu Tahmini ---
A0 = 67;         

t1 = 1986 - 1980; 
At1 = 79;         

t = 2000 - 1980;  % t = 20

nufus_2000 = expModel(A0, At1, t1, t);

fprintf('Meksika''nin 2000 yilindaki tahmini nufusu: %.2f milyon\n', nufus_2000);
%%
clear; clc; close all;

v0_test = 230;
theta_test = 30;

[h_sonuc, d_sonuc] = mermiYorunge(v0_test, theta_test);

disp('--- Hesaplama Tamamlandı ---');
fprintf('Maksimum Yükseklik: %.2f metre\n', h_sonuc);
fprintf('Maksimum Menzil: %.2f metre\n', d_sonuc);