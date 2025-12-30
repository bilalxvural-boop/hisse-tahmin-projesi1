%% 1. Veri Hazırlama
gunler = (1:100)'; % 100 günlük veri
fiyatlar = 150 + (0.5 * gunler) + randn(100, 1) * 5; % Trend + Gürültü

%% 2. Doğrusal Model (Regresyon)
model = fitlm(gunler, fiyatlar);

%% 3. Gelecek Tahmini (10 Gün)
gelecek_gunler = (101:110)';
[tahmin_fiyatlar, tahmin_araligi] = predict(model, gelecek_gunler);

%% 4. Görselleştirme
figure;
plot(gunler, fiyatlar, 'b.', 'MarkerSize', 12); hold on;
plot(gunler, model.Fitted, 'r-', 'LineWidth', 2);
plot(gelecek_gunler, tahmin_fiyatlar, 'g--', 'LineWidth', 2);

title('Hisse Senedi Fiyat Tahmini (Doğrusal Regresyon)');
xlabel('Gün'); ylabel('Fiyat (TL)');
legend('Gerçek Veri', 'Model Trendi', '10 Günlük Tahmin');
grid on;

saveas(gcf, '../figures/tahmin_grafik.png');

%% 5. Tahminleri Yazdır (GitHub uyumlu çıktı)
fprintf('\nGelecek 5 gün için tahminler:\n');
fprintf('-------------------------------\n');
fprintf('Gün\tTahmini Fiyat (TL)\n');
fprintf('-------------------------------\n');

for i = 1:5
    fprintf('%d\t%.2f\n', gelecek_gunler(i), tahmin_fiyatlar(i));
end