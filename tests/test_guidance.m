%% ARES GUIDANCE TEST

clear;
clc;
close all;

%% Test parameters

targetAltitude = 100;
gain = 0.01;

altitudes = [0 25 50 75 90 100 110];

fprintf('\n');
fprintf('============================================\n');
fprintf('ARES GUIDANCE TEST\n');
fprintf('============================================\n');

fprintf('\n');
fprintf('Altitude [m]   Error [m]   Throttle Command\n');
fprintf('--------------------------------------------\n');

for k = 1:length(altitudes)

    altitude = altitudes(k);

    throttleCommand = ...
        ares_guidance(altitude, targetAltitude, gain);

    altitudeError = targetAltitude - altitude;

    fprintf('%10.2f   %10.2f       %8.4f\n', ...
        altitude, ...
        altitudeError, ...
        throttleCommand);

    %% Validation

    assert(throttleCommand >= 0 && ...
        throttleCommand <= 1, ...
        'Throttle command is outside valid range.');

end

fprintf('\n');
fprintf('ALL GUIDANCE TESTS PASSED\n');
fprintf('============================================\n');