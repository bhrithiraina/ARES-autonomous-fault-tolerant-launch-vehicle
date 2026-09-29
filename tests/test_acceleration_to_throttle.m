%% ARES ACCELERATION TO THROTTLE TEST

clear;
clc;
close all;

%% Vehicle parameters

vehicle = ares_vehicle_parameters();

mass = vehicle.mass.initial;
gravity = vehicle.constants.g0;
maxThrust = vehicle.propulsion.maxThrust;

%% Test acceleration commands

accelerationCommands = [-20 -5 0 5 10];

fprintf('\n');
fprintf('============================================\n');
fprintf('ARES ACCELERATION TO THROTTLE TEST\n');
fprintf('============================================\n');

fprintf('\n');
fprintf(['Acceleration [m/s^2]   Required Thrust [N]   ', ...
    'Throttle\n']);

fprintf('---------------------------------------------------------\n');

for k = 1:length(accelerationCommands)

    accelerationCommand = accelerationCommands(k);

    requiredThrust = ...
        mass * (accelerationCommand + gravity);

    throttleCommand = ...
        ares_acceleration_to_throttle( ...
        accelerationCommand, ...
        mass, ...
        gravity, ...
        maxThrust);

    fprintf('%12.2f          %12.2f       %8.4f\n', ...
        accelerationCommand, ...
        requiredThrust, ...
        throttleCommand);

    %% Validation

    assert(throttleCommand >= 0 && ...
        throttleCommand <= 1, ...
        'Throttle command outside valid range.');

end

%% Hover validation

hoverThrottle = ...
    ares_acceleration_to_throttle( ...
    0, mass, gravity, maxThrust);

expectedHoverThrottle = ...
    (mass * gravity) / maxThrust;

assert(abs(hoverThrottle - expectedHoverThrottle) < 1e-12, ...
    'Hover throttle calculation is incorrect.');

fprintf('\n');
fprintf('Hover throttle = %.4f\n', hoverThrottle);

fprintf('\n');
fprintf('ALL ACCELERATION TO THROTTLE TESTS PASSED\n');
fprintf('============================================\n');