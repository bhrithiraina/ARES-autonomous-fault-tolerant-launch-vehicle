%% ARES TEMPERATURE MODEL TEST

clear;
clc;

altitudes = [0 5000 10000 11000];

fprintf('\n');
fprintf('============================================\n');
fprintf('ARES TEMPERATURE MODEL TEST\n');
fprintf('============================================\n');

for k = 1:length(altitudes)

    h = altitudes(k);

    T = ares_temperature(h);

    fprintf('Altitude = %6.0f m | Temperature = %.2f K\n', ...
        h, T);

end

fprintf('============================================\n');