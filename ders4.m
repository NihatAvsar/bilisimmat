a= 1; b= -3; c= 5; hort=3*(1/(1/a+1/b+1/c));
hort
%%

clc;
clear all;
close all;

a=input("birinci sayı giriniz")
b=input("ikinci sayı giriniz")
c=input("3.sayı giriniz")

hort=3*(1/(1/a+1/b+1/c));

disp(['Harmonik Ortalama: ', num2str(hort)]);

%%
a=33;
pi=3.14157863;
fprintf("a değişkenine atanan değer = %f \n\n\n",a)


fprintf("a değişkenine atanan değer = %08.4f \n\n\n",pi)

%%
a=input("ad giriniz","s");
b=input("dogum giriniz");
c=input("yas giriniz");

fprintf("%s %f %f ",a ,b ,c)

%%
haha = sprintf("pi nin degeri = %5.3f \n",pi)

%%
x1=input("birinci x giriniz")
x2=input("ikinci x giriniz")
y1=input("birinci y giriniz")
y2=input("ikinci y giriniz")

uzaklik = sqrt((x2-x1).^2+(y2-y1).^2)

%%
% mat_yazdirma.m
a = [3.12356 4.12456 1; 5.8463 6.45111 2; 4 5 6];
fid = fopen('mat.out', 'w');
fprintf(fid, '%1.4f %10.4f %10.4f\n', a);
fclose(fid);
%%

% sonuc_yazdirma.m
kenar = 1500.123;
aciklik = 103.3367;
fid = fopen('sonuc.out', 'w');
fprintf(fid, 'kenar=%1.3f m\n', kenar);
fprintf(fid, 'aciklik=%1.4f grad', aciklik);
fclose(fid);
%%

fid=fopen("mat.out","r+");
[dizi,sayi]=fscanf(fid,"%f",inf)

%%
clear all

% 1. Hız Dönüştürme (mph -> km/h)
Vmph = 10:10:100;          % mph biriminde bir vektör
Vkmh = Vmph .* 1.609;      % mph'i km/h'e çevirme
TBL1 = [Vmph; Vkmh];       % mph ve km/h içeren iki satırlı tablo

% 2. Kuvvet Dönüştürme (lb -> N)
Flb = 200:200:2000;        % lb biriminde bir vektör
FN = Flb .* 4.448;         % lb'yi N'a dönüştürme
TBL2 = [Flb; FN];          % lb ve N içeren iki satırlı tablo

% 3. Dosya Yazma İşlemleri
fid1 = fopen('VmphtoVkm.txt', 'w'); % Dosya oluşturma/açma
fid2 = fopen('FlbtoFN.txt', 'w');

% Hız tablosunu dosyaya yazdır
fprintf(fid1, 'Hiz Donusturme Tablosu\n \n');
fprintf(fid1, '  mph    km/h \n');
fprintf(fid1, '%8.2f %8.2f\n', TBL1);

% Kuvvet tablosunu dosyaya yazdır
fprintf(fid2, 'Kuvvet Donusturme Tablosu\n \n');
fprintf(fid2, '  Pound   Newton \n');
fprintf(fid2, '%8.2f %8.2f\n', TBL2);

% Dosyaları kapat
fclose(fid1);
fclose(fid2);

disp('Dosyalar başarıyla oluşturuldu.');

%%

% 1. En temel kullanım (Sadece sayısal verileri okur)
num = xlsread(filename);

% 2. Belirli bir sayfayı okuma
num = xlsread(filename, sheet);

% 3. Belirli bir hücre aralığını okuma (Örn: 'A1:C5')
num = xlsread(filename, xlRange);

% 4. Sayfa ve aralık belirterek okuma
num = xlsread(filename, sheet, xlRange);

% 5. 'basic' modu ile okuma (Daha hızlıdır ama kısıtlı özellik sunar)
num = xlsread(filename, sheet, xlRange, 'basic');

% 6. Sayısal, metinsel ve ham verileri ayrı ayrı alma
[num, txt, raw] = xlsread(filename);

% 7. İnteraktif mod (Kullanıcıya dosya üzerinden alan seçtirir)
[num, txt, raw] = xlsread(filename, -1);

% 8. Özel bir işlem fonksiyonu (processFcn) kullanarak okuma
[num, txt, raw, custom] = xlsread(filename, sheet, xlRange, '', processFcn);

%%
clc, clear all;
everi=xlsread("enerji.xlsx");
yillar=(everi:1);
uretim=(everi:2);

plot(yillar,uretim);
plot(yillar, uretim);
xlabel('Yıllar');
ylabel('Üretim Miktarı');
title('Yıllara Göre Üretim Grafiği');
grid on;