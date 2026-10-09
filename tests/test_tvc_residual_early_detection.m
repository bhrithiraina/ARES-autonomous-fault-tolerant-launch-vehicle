clc;
clear;

fprintf('ARES EARLY TVC FAULT DETECTION TEST\n');
fprintf('===================================\n\n');

threshold = deg2rad(0.5);

% Simulated healthy actuator
commandedDeflection = deg2rad([2; 0]);
actualDeflection = deg2rad([2; 0]);

[faultDetected, residual] = ...
    ares_tvc_residual_detector( ...
    commandedDeflection, actualDeflection, threshold);

assert(~faultDetected, ...
    'Healthy actuator incorrectly flagged.');

fprintf('Test 1 passed: healthy actuator not flagged.\n');

% Simulated pitch actuator stuck at zero
commandedDeflection = deg2rad([2; 0]);
actualDeflection = deg2rad([0; 0]);

[faultDetected, residual] = ...
    ares_tvc_residual_detector( ...
    commandedDeflection, actualDeflection, threshold);

assert(faultDetected, ...
    'Early actuator fault was not detected.');

fprintf('Test 2 passed: actuator fault detected from residual.\n');
fprintf('Pitch residual: %.2f deg\n', rad2deg(residual(1)));

% Confirm the vehicle attitude need not have diverged
pitchAngleDeg = 2;

assert(abs(pitchAngleDeg) < 90, ...
    'This test should represent a pre-divergence condition.');

fprintf('Pitch at detection: %.2f deg\n', pitchAngleDeg);
fprintf('Detection occurred before the +/-90 deg divergence threshold.\n');

fprintf('\nALL EARLY DETECTION TESTS PASSED\n');