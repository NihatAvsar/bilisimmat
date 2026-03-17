% =========================================================================
% DOSYA YOLLARI (MNIST .ubyte):
% trainImages: 'mnist/train-images-idx3-ubyte/train-images-idx3-ubyte'
% trainLabels: 'mnist/train-labels-idx1-ubyte/train-labels-idx1-ubyte'
% =========================================================================

%% 1. Başlatma ve Veri Hazırlığı
clc; clear; close all;

% Kullanılacak MNIST dosyalarının yerel yolları tanımlanıyor
trainImagesPath = 'mnist/train-images-idx3-ubyte/train-images-idx3-ubyte';
trainLabelsPath = 'mnist/train-labels-idx1-ubyte/train-labels-idx1-ubyte';
testImagesPath  = 'mnist/t10k-images-idx3-ubyte/t10k-images-idx3-ubyte';
testLabelsPath  = 'mnist/t10k-labels-idx1-ubyte/t10k-labels-idx1-ubyte';

fprintf('Veriler yükleniyor...\n');
try
    % Yardımcı fonksiyonlarla binary veriler okunuyor
    X_all_train = readMNISTImages(trainImagesPath); 
    Y_all_train = readMNISTLabels(trainLabelsPath);
    X_all_test  = readMNISTImages(testImagesPath);
    Y_all_test  = readMNISTLabels(testLabelsPath);
catch
    error('Dosya yolları bulunamadı! Lütfen mnist klasörünün konumunu kontrol et.');
end

% Eğitim ve test için veri kümesinden bir alt küme seçiliyor (Hız için)
nTrain = 2000; 
nTest = 200;

% Veriler 0-1 arasına normalize ediliyor (Piksel değerleri 255'e bölünüyor)
X_train = double(X_all_train(:, 1:nTrain)) / 255;
Y_train = double(Y_all_train(1:nTrain));
X_test  = double(X_all_test(:, 1:nTest)) / 255;
Y_test  = double(Y_all_test(1:nTest));

% Başarı oranlarını ve yöntem isimlerini tutacak diziler
accuracies = zeros(1, 5);
methodNames = {'ANN', 'k-NN', 'Centroid', 'Naive Bayes', 'Template Match'};

%% 2. Yöntem: Manuel ANN (Yapay Sinir Ağı) - 5 Epoch
fprintf('1/5: ANN (5 Epoch) eğitiliyor...\n');
% Ağırlık matrisleri (W) ve sapma (bias - b) değerleri küçük rastgele sayılarla başlatılıyor
W1 = randn(64, 784) * 0.01; b1 = zeros(64, 1); % Giriş -> Gizli Katman
W2 = randn(10, 64) * 0.01;  b2 = zeros(10, 1); % Gizli -> Çıkış Katmanı

% Etiketler "One-Hot Encoding" formatına dönüştürülüyor (Örn: 3 -> [0,0,0,1,0...])
Y_hot = zeros(10, nTrain);
for i = 1:nTrain, Y_hot(Y_train(i)+1, i) = 1; end

% Eğitim döngüsü (Epoch: Tüm verinin ağdan kaç kez geçeceği)
for e = 1:5
    for i = 1:nTrain
        % --- İleri Yayılım (Forward Propagation) ---
        % Sigmoid aktivasyon fonksiyonu kullanılarak gizli katman hesaplanıyor
        a1 = 1 ./ (1 + exp(-(W1 * X_train(:,i) + b1)));
        % Softmax ile çıkış katmanında olasılık dağılımı oluşturuluyor
        z2 = W2 * a1 + b2; 
        a2 = exp(z2) ./ sum(exp(z2));
        
        % --- Geri Yayılım (Backpropagation) ---
        % Çıkış katmanındaki hata payı (Kayıp fonksiyonu türevi)
        dz2 = a2 - Y_hot(:,i);
        % Gizli katmana aktarılan hata payı
        dz1 = (W2' * dz2) .* (a1 .* (1-a1));
        
        % --- Gradyan İnişi (Gradient Descent) ---
        % Ağırlıklar öğrenme oranı (0.1) ile güncelleniyor
        W1 = W1 - 0.1 * (dz1 * X_train(:,i)');
        b1 = b1 - 0.1 * dz1;
        W2 = W2 - 0.1 * (dz2 * a1');
        b2 = b2 - 0.1 * dz2;
    end
end

% ANN Test aşaması
corr = 0;
for i = 1:nTest
    a1 = 1 ./ (1 + exp(-(W1 * X_test(:,i) + b1)));
    [~, p] = max(W2 * a1 + b2); % En yüksek olasılıklı sınıf seçiliyor
    if (p-1) == Y_test(i), corr = corr + 1; end
end
accuracies(1) = (corr / nTest) * 100;

%% 3. Yöntem: Manuel k-NN (k=3)
fprintf('2/5: k-NN hesaplanıyor...\n');
knn_preds = zeros(1, nTest);
for i = 1:nTest
    % Öklid mesafesi kareleri hesaplanıyor
    d = sum((X_train - X_test(:,i)).^2, 1);
    % En yakın mesafeler sıralanıyor
    [~, idx] = sort(d);
    % En yakın 3 komşunun en çok tekrar eden etiketi (mode) atanıyor
    knn_preds(i) = mode(Y_train(idx(1:3)));
end
accuracies(2) = (sum(knn_preds(:) == Y_test(:)) / nTest) * 100;

%% 4. Yöntem: Centroid Classifier (Merkez Noktası Sınıflandırıcı)
fprintf('3/5: Centroid hesaplanıyor...\n');
% Her rakam (0-9) için ortalama görüntü (centroid) hesaplanıyor
mu = zeros(784, 10);
for c = 0:9, mu(:, c+1) = mean(X_train(:, Y_train == c), 2); end

c_preds = zeros(1, nTest);
for i = 1:nTest
    % Test görüntüsü hangi merkeze en yakınsa o sınıfa atanıyor
    [~, p] = min(sum((mu - X_test(:,i)).^2, 1));
    c_preds(i) = p-1;
end
accuracies(3) = (sum(c_preds(:) == Y_test(:)) / nTest) * 100;

%% 5. Yöntem: Naive Bayes (Pixel Probabilities)
fprintf('4/5: Naive Bayes hesaplanıyor...\n');
% Standart sapma hesaplanarak olasılık tahmini yapılıyor
sigma = std(X_train, 0, 2) + 0.1; 
for i = 1:nTest
    scores = zeros(1, 10);
    for c = 1:10
        % Normal dağılım varsayımıyla log-olasılık puanı hesaplanıyor
        scores(c) = -sum(((X_test(:,i) - mu(:,c)).^2) ./ (2 * sigma.^2));
    end
    [~, p] = max(scores); nb_preds(i) = p-1;
end
accuracies(4) = (sum(nb_preds(:) == Y_test(:)) / nTest) * 100;

%% 6. Yöntem: Template Matching (Cosine Similarity)
fprintf('5/5: Template Matching hesaplanıyor...\n');
tm_preds = zeros(1, nTest);
for i = 1:nTest
    corrs = zeros(1, 10);
    for c = 1:10
        % İki vektör arasındaki açısal benzerlik (dot product) hesaplanıyor
        corrs(c) = dot(X_test(:,i), mu(:,c)) / (norm(X_test(:,i)) * norm(mu(:,c)));
    end
    [~, p] = max(corrs); tm_preds(i) = p-1;
end
accuracies(5) = (sum(tm_preds(:) == Y_test(:)) / nTest) * 100;

%% 7. Görselleştirme
fprintf('Sonuçlar çizdiriliyor...\n');
figure('Color', 'w');
b = bar(accuracies, 'FaceColor', [0.2 0.5 0.8]); % Sütun grafiği
set(gca, 'XTickLabel', methodNames, 'FontSize', 10);
ylabel('Doğruluk Oranı (%)');
title('MNIST Sınıflandırma: Toolbox Olmadan 5 Farklı Yöntem');
ylim([0 110]); grid on;

% Grafik barlarının üzerine yüzde değerlerini yazdır
for i = 1:5
    text(i, accuracies(i)+2, sprintf('%.1f%%', accuracies(i)), ...
        'HorizontalAlignment', 'center', 'FontWeight', 'bold');
end

%% YARDIMCI FONKSİYONLAR
function images = readMNISTImages(filename)
    % Görüntü dosyasını byte olarak okur ve [784 x N] matrisine dönüştürür
    fid = fopen(filename, 'r', 'b');
    fread(fid, 4, 'int32'); % İlk 16 byte'lık üst bilgiyi (magic number vb.) atla
    images = fread(fid, inf, 'unsigned char');
    images = reshape(images, 784, []);
    fclose(fid);
end

function labels = readMNISTLabels(filename)
    % Etiket dosyasını byte olarak okur ve vektör haline getirir
    fid = fopen(filename, 'r', 'b');
    fread(fid, 2, 'int32'); % İlk 8 byte'lık üst bilgiyi atla
    labels = fread(fid, inf, 'unsigned char');
    fclose(fid);
end