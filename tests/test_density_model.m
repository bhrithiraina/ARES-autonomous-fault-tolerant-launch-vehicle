%% ARES DENSITY MODEL TEST

clear;
clc;

altitudes = [0 5000 10000 11000];

fprintf('\n');
fprintf('============================================\n');
fprintf('ARES DENSITY MODEL TEST\n');
fprintf('============================================\n');

for k = 1:length(altitudes)

    h = altitudes(k);

    T = ares_temperature(h);
    P = ares_pressure(h);
    rho = ares_atmosphere(h);

    fprintf(['Altitude = %6.0f m | ' ...
        'Temperature = %7.2f K | ' ...
        'Pressure = %9.2f Pa | ' ...
        'Density = %.4f kg/m^3\n'], ...
        h, T, P, rho);

end

fprintf('============================================\n');