%% ARES GUIDANCE ACCELERATION TEST

clear;
clc;
close all;

%% Guidance parameters

targetAltitude = 100;
targetVelocity = 0;

altitudeGain = 0.01;
velocityGain = 0.20;

%% Test conditions

altitudes = [0 50 90 95 95 100 105];

verticalVelocities = ...
    [0 0 0 2 50 0 -5];

fprintf('\n');
fprintf('============================================\n');
fprintf('ARES GUIDANCE ACCELERATION TEST\n');
fprintf('============================================\n');

fprintf('\n');
fprintf(['Altitude [m]   Velocity [m/s]   ', ...
    'Accel Command [m/s^2]\n']);

fprintf('--------------------------------------------\n');

for k = 1:length(altitudes)

    altitude = altitudes(k);
    verticalVelocity = verticalVelocities(k);

    accelerationCommand = ...
        ares_guidance_acceleration( ...
        altitude, ...
        verticalVelocity, ...
        targetAltitude, ...
        targetVelocity, ...
        altitudeGain, ...
        velocityGain);

    fprintf('%10.2f      %10.2f          %10.4f\n', ...
        altitude, ...
        verticalVelocity, ...
        accelerationCommand);

    %% Basic validation

    assert(isfinite(accelerationCommand), ...
        'Acceleration command is not finite.');

end

fprintf('\n');
fprintf('ALL GUIDANCE ACCELERATION TESTS PASSED\n');
fprintf('============================================\n');