x = 1:10;
y=x;

plot(x,y);
%%

t=1:20;
y1=3*t.^2-5*t+8;
y2=6*t-5;
plot(t,y1,t,y2);
%%
plot(t,y1)
hold on
plot(t,y2)
hold off
%%
% 1. Grafik: Sinüs
subplot(2,2,1)
x = 0:pi/30:2*pi;
y1 = sin(x);
plot(x,y1)
title('Sinüs Grafiği')

% 2. Grafik: Kosinüs
subplot(2,2,2)
y2 = cos(x);
plot(x,y2)
title('Kosinüs Grafiği')

% 3. Grafik: Tanjant
subplot(2,2,3)
y3 = tan(x);
plot(x,y3)
title('Tanjant Grafiği')

% 4. Grafik: Kotanjant
subplot(2,2,4)
y4 = cot(x);
plot(x,y4)
title('Kotanjant Grafiği')
%%

subplot(1,2,1)
y5 = exp(x); % Exponential function
plot(x, y5,'<r-')
title('Exponential Grafiği')

subplot(1,2,2)
y6 = log(x); % Natural logarithm function
plot(x, y6, 'b--')
title('Logarithm Grafiği')

%%

plot(x,y1,'-Db','MarkerSize',8,"LineWidth",2,"MarkerFaceColor","r")

%% 

% X ekseni değer aralığı: -5'ten 5'e 0.1 artışla
x = -5:0.1:5;

% Birinci eğri (Mavi)
y1 = x.^2;
plot(x, y1, 'b')
hold on % Grafiği tutarak üzerine ekleme yapılmasını sağlar

% İkinci eğri (Yeşil)
y2 = (1/5)*x.^2;
plot(x, y2, 'g')

% Üçüncü eğri (Kırmızı)
y3 = (1/2)*x.^2;
plot(x, y3, 'r')

% Grafik Başlık ve Eksen Etiketleri
title('Tüm Eğriler')
xlabel('X Ekseni')
ylabel('Y Ekseni')

% Grafik Açıklaması (Lejant)
legend('Eğri 1', 'Eğri 2', 'Eğri 3')
%%
% Öğrenci sayıları matrisi (Her satır bir dersi, her sütun bir yılı temsil eder)
% Ders A: [50 60 55], Ders B: [48 73 85], Ders C: [20 34 48]
og_say = [50 60 55; 48 73 85; 20 34 48];

yillar = [2008 2009 2010];

bar(yillar, og_say)

xlabel('YILLAR')
ylabel('OGRENCİ SAYISI')
title('MATLAB ÖĞRENCİ SAYISI')

legend('Ders A', 'Ders B', 'Ders C')
%%

A=[10 20 30 40 50];
B=["ali" "veli"];
pie(A,B)

%%

%ezplot("f",limitler)
ezplot("sin(x)/(1+x^2)")

%%
fplot(@(x)x.^2+4.*sin(2.*x)-1,[-3,3])

%%
% ornek3.m
clc
clear % Değişkenleri temizlemek için eklenmesi önerilir

% --- 1. Pencere: Kosinüs Grafiği ---
figure(1)
x = -pi:pi/10:pi;
y1 = cos(x);
plot(x, y1, 'r-+') % Kırmızı renk, çizgi ve + işareti
xlabel('x'), ylabel('y')
title('y=cosx grafigi')

% --- 2. Pencere: Sinüs Grafiği ---
figure(2)
y2 = sin(x);
plot(x, y2, 'b--') % Mavi renk ve kesikli çizgi
xlabel('x'), ylabel('y')
title('y=sinx grafigi')

% --- 2. Pencere Güncelleme: Sin+Cos Grafiği ---
% Not: Burada tekrar figure(2) dendiği için mevcut pencere güncellenir
figure(3)
y3 = sin(x) + cos(x);
plot(x, y3, 'b--') 
xlabel('x'), ylabel('y')
title('y=sinx + cosx grafigi')

%%

% Zaman/Parametre vektörü: 0'dan 6*pi'ye 0.1 artışla
t = 0 : 0.1 : 6*pi;

% X, Y ve Z koordinatlarının hesaplanması
x = sqrt(t) .* sin(2*t);
y = sqrt(t) .* cos(2*t);
z = 0.5 * t;

% 3 Boyutlu çizim komutu
% '--r': Kesikli kırmızı çizgi
% 'linewidth', 1: Çizgi kalınlığı 1 birim
plot3(x, y, z, '--r', 'linewidth', 1)

% Izgara ve eksen etiketleri
grid minor
xlabel('x'); ylabel('y'); zlabel('z')

%%
y = -500:500;
x = -500:500;
[X, Y] = meshgrid(x, y);

% Fonksiyon: Z = X^2 - Y^2
Z = X.^2 - Y.^2;

% Üç boyutlu kafes grafik çizimi
mesh(X, Y, Z)

%%
y = -5:5;
x = -5:5;
[X, Y] = meshgrid(x, y);

% Fonksiyon aynı kalır
Z = X.^2 - Y.^2;

mesh(X, Y, Z)

%%

% X ve Y düzlemi için -2 ile 2 arasında 0.2 artışlı ızgara oluşturur
[X, Y] = meshgrid(-2:0.2:2, -2:0.2:2);

% Z fonksiyonu: Z = X * e^(-X^2 - Y^2)
Z = X .* exp(-X.^2 - Y.^2);

% Eş yükselti eğrilerini çizer; [C, H] matris ve tutamaç değerleridir
[C, H] = contour(X, Y, Z);

% Eğrilerin üzerine yükseklik değerlerini yazar
clabel(C, H)

% Renk ölçeğini (skalasını) yan tarafa ekler
colorbar

%%
% MATLAB Drive > Hafta4_Grafikler_Cozum.m

figure(2)
x = -2*pi : pi/50 : 2*pi;

plot(x, sin(x), 'r--', 'LineWidth', 2)
hold on
plot(x, cos(x), 'b-', 'LineWidth', 2)
hold off

title('sin(x) ve cos(x)')
xlabel('x (radyan)')
ylabel('y')
legend('sin(x)', 'cos(x)')
grid on

%%
% MATLAB Drive > Hafta4_Soru3_Subplot.m

x = -2*pi : pi/50 : 2*pi; % Tanım aralığı

% 1. Grafik: sin(x)
subplot(2, 2, 1)
plot(x, sin(x), 'r')
title('sin(x) Grafiği')
grid on

% 2. Grafik: cos(x)
subplot(2, 2, 2)
plot(x, cos(x), 'b')
title('cos(x) Grafiği')
grid on

% 3. Grafik: x^2
subplot(2, 2, 3)
plot(x, x.^2, 'g') % Noktalı üs (.) kullanıldığına dikkat et
title('x^2 Grafiği')
grid on

% 4. Grafik: x^3
subplot(2, 2, 4)
plot(x, x.^3, 'm')
title('x^3 Grafiği')
grid on
%%
clc
%%

t = 0 : pi/50 : 2*pi; % 0 ile 2pi arası zaman dizisi
y = exp(-0.3*t) .* sin(t); % Fonksiyon tanımı (Noktalı çarpıma dikkat!)

plot(t, y, '-or', ...
    'LineWidth', 2, ...
    'MarkerSize', 6, ...
    'MarkerFaceColor', 'y')

title('y = e^{-0.3t} sin(t) Grafiği')
xlabel('t (zaman)')
ylabel('y (genlik)')
%%

% MATLAB Drive > Hafta4_Parabol_Eksen.m

x = -5 : 0.1 : 5;           % x aralığı (-5 ile 5 arası)
y = x.^2 - 3*x + 2;         % Parabol denklemi (y = x^2 - 3x + 2)

figure(1)
plot(x, y, 'b', 'LineWidth', 2)
grid on
xlabel('x ekseni')
ylabel('y ekseni')
title('y = x^2 - 3x + 2 Parabolü')

% Eksen sınırlarını belirleme: [xmin xmax ymin ymax]
axis([-4 4 -2 20])

% --- Eksen Komutları Arasındaki Fark ---
%axis equal  % Her iki eksendeki birim uzunlukları (pixel/unit) eşitler.
%axis square % Grafik kutusunun kendisini kare şekline getirir.
axis normal

%%
og_say = [45 60 55;70 85 90; 30 45 50];

yillar = [2008 2009 2010];

bar(yillar, og_say)

xlabel('YILLAR')
ylabel('OGRENCİ SAYISI')
title('MATLAB ÖĞRENCİ SAYISI')

legend('Ders A', 'Ders B', 'Ders C')

%%
b = [0 0 0; 0 0 1; 0 0 0]
pie(og_say,b)

%%
% 1. Fonksiyonu anonim olarak tanımla ve -3 ile 3 aralığında çiz
f1 = @(x) x.^2 + 4.*sin(2.*x) - 1;
fplot(f1, [-3, 3], 'LineWidth', 2)

hold on % İkinci grafiği aynı pencereye eklemek için

% 2. Fonksiyonu (y = x^2) aynı aralıkta çiz
f2 = @(x) x.^2;
fplot(f2, [-3, 3], 'LineWidth', 2, 'LineStyle', '--')

hold off
%%
% 1. Eksen aralıklarını tanımla (-8 ile 8 arası)
% Not: 0.5 artış miktarı grafiğin detay seviyesini belirler.
x = -8:0.5:8;
y = -8:0.5:8;

% 2. İki boyutlu ızgarayı (grid) oluştur
[X, Y] = meshgrid(x, y);

% 3. Fonksiyonu hesapla
% Önemli: Karekök için sqrt, eleman bazlı işlemler için nokta (.) kullanılır.
R = sqrt(X.^2 + Y.^2);
Z = sin(R);

% 4. 3B Tel çerçeve yüzeyi çizdir
mesh(X, Y, Z)

% 5. Renk çubuğunu (colorbar) ekle
colorbar

% 6. Eksen etiketlerini ekle (Opsiyonel ama iyi bir alışkanlıktır)
xlabel('X Ekseni')
ylabel('Y Ekseni')
zlabel('Z Değeri')
title('z = sin(sqrt(x^2 + y^2))')

%%
% 1. X ve Y aralığını oluştur (-2 ile 2 arası, 0.1 hassasiyetle)
[X, Y] = meshgrid(-2:0.1:2, -2:0.1:2);

% 2. Fonksiyonu hesapla
% Not: exp komutu e tabanını, .* ve .^ eleman bazlı işlemleri temsil eder
Z = X .* exp(-X.^2 - Y.^2);

% 3. Yüzey grafiğini (surf) çiz
surf(X, Y, Z)

% 4. Renk haritasını 'jet' olarak ayarla
colormap jet

% 5. Saydamlık (Alpha) ayarı yap
% %30 saydamlık demek, %70 (0.7) görünürlük (opaklık) demektir.
alpha(0.7)

% 6. Grafik detayları
colorbar % Renk skalasını göster
xlabel('X Ekseni')
ylabel('Y Ekseni')
zlabel('Z Değeri')
title('z = x*e^{(-x^2-y^2)} Yüzey Grafiği')
%%
