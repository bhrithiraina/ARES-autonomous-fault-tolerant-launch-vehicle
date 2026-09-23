%% ARES SPEED OF SOUND TEST

clear;
clc;

altitudes = [0 5000 10000 11000];

fprintf('\n');
fprintf('============================================\n');
fprintf('ARES SPEED OF SOUND TEST\n');
fprintf('============================================\n');

for k = 1:length(altitudes)

    h = altitudes(k);

    T = ares_temperature(h);
    a = ares_speed_of_sound(h);

    fprintf(['Altitude = %6.0f m | ' ...
        'Temperature = %7.2f K | ' ...
        'Speed of sound = %7.2f m/s\n'], ...
        h, T, a);

end

fprintf('============================================\n');