clc;
clear;

fprintf('ARES EARLY TVC ACTUATOR INTEGRATION TEST\n');
fprintf('========================================\n\n');

vehicle = ares_vehicle_parameters();

threshold = deg2rad(0.5);
requiredSamples = 5;
counter = 0;

% Commanded pitch/yaw deflection
command = deg2rad([3; 0]);

% Configure a pitch actuator stuck at zero
fault.enabled = true;
fault.type = 'stuck';
fault.stuckDeflection = [0; 0];

% Obtain actual actuator response from the ARES model
[actual, faultActive] = ...
    ares_tvc_actuator(command, fault, vehicle);

assert(faultActive, 'Actuator model did not activate the fault.');

fprintf('Commanded pitch: %.2f deg\n', rad2deg(command(1)));
fprintf('Actual pitch:    %.2f deg\n', rad2deg(actual(1)));

% Feed the actuator outputs through the early detector
for k = 1:requiredSamples
    [faultDetected, residual, counter] = ...
        ares_tvc_early_fault_detector( ...
        command, actual, threshold, requiredSamples, counter);
end

assert(faultDetected, ...
    'Early detector failed to detect the actuator fault.');

fprintf('Pitch residual:  %.2f deg\n', rad2deg(residual(1)));
fprintf('Samples counted: %d\n', counter);
fprintf('Fault detected:  %d\n', faultDetected);

fprintf('\nEARLY TVC ACTUATOR INTEGRATION TEST PASSED\n');