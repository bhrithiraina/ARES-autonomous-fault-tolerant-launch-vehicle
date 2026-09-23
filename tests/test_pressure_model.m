%% ARES PRESSURE MODEL TEST

clear;
clc;

altitudes = [0 5000 10000 11000];

fprintf('\n');
fprintf('============================================\n');
fprintf('ARES PRESSURE MODEL TEST\n');
fprintf('============================================\n');

for k = 1:length(altitudes)

    h = altitudes(k);

    T = ares_temperature(h);
    P = ares_pressure(h);

    fprintf(['Altitude = %6.0f m | ' ...
        'Temperature = %7.2f K | ' ...
        'Pressure = %9.2f Pa\n'], ...
        h, T, P);

end

fprintf('============================================\n');
