%% ARES ALTITUDE-DEPENDENT MACH TEST

clear;
clc;

velocity = [340.3; 0; 0];

altitudes = [0 5000 10000 11000];

fprintf('\n');
fprintf('============================================\n');
fprintf('ARES ALTITUDE-DEPENDENT MACH TEST\n');
fprintf('============================================\n');

fprintf('Velocity = %.2f m/s\n\n', norm(velocity));

fprintf(' Altitude       Speed of Sound       Mach\n');
fprintf('--------------------------------------------\n');

for k = 1:length(altitudes)

    h = altitudes(k);

    a = ares_speed_of_sound(h);
    M = ares_mach_number(velocity, h);

    fprintf(' %6.0f m        %8.2f m/s        %.4f\n', ...
        h, a, M);

end

fprintf('============================================\n');