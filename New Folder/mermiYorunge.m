function [hmax, dmax] = mermiYorunge(v0, theta_deg)
    % Sabitler
    g = 9.81; 
    
    % Derece -> Radyan dönüşümü
    theta_rad = theta_deg * pi / 180;
    
    % Hız bileşenleri
    v0x = v0 * cos(theta_rad);
    v0y = v0 * sin(theta_rad);
    
    % Formüller
    hmax = (v0y^2) / (2 * g);
    dmax = (2 * v0x * v0y) / g;
    
    % Zaman vektörü (İpucu: linspace(0, ttop, 200))
    ttop = (2 * v0y) / g;
    t = linspace(0, ttop, 200);
    
    % Koordinat hesapları
    x = v0x * t;
    y = (v0y * t) - (0.5 * g * t.^2);
    
    % Grafikleme
    plot(x, y, 'LineWidth', 1.5);
    grid on;
    xlabel('Menzil (m)');
    ylabel('Yükseklik (m)');
    title(sprintf('V0: %d m/s, Açı: %d°', v0, theta_deg));
end