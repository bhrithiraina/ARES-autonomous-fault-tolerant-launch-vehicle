clc;
clear;

fprintf('ARES TVC RESIDUAL DETECTOR TEST\n');
fprintf('===============================\n\n');

threshold = deg2rad(0.5);

% Test 1: Healthy actuator
command = deg2rad([3; 0]);
actual = deg2rad([3; 0]);

[detected, residual] = ...
    ares_tvc_residual_detector(command, actual, threshold);

assert(~detected, 'Healthy actuator incorrectly flagged.');
fprintf('Test 1 passed: healthy actuator.\n');

% Test 2: Stuck pitch actuator
command = deg2rad([3; 0]);
actual = deg2rad([0; 0]);

[detected, residual] = ...
    ares_tvc_residual_detector(command, actual, threshold);

assert(detected, 'Stuck pitch actuator was not detected.');
fprintf('Test 2 passed: stuck pitch actuator detected.\n');
fprintf('Pitch residual: %.2f deg\n', rad2deg(residual(1)));

% Test 3: Stuck yaw actuator
command = deg2rad([0; -3]);
actual = deg2rad([0; 0]);

[detected, residual] = ...
    ares_tvc_residual_detector(command, actual, threshold);

assert(detected, 'Stuck yaw actuator was not detected.');
fprintf('Test 3 passed: stuck yaw actuator detected.\n');
fprintf('Yaw residual: %.2f deg\n', rad2deg(residual(2)));

% Test 4: Residual exactly at threshold
command = deg2rad([0.5; 0]);
actual = [0; 0];

[detected, residual] = ...
    ares_tvc_residual_detector(command, actual, threshold);

assert(~detected, 'Residual at threshold should not trigger detection.');
fprintf('Test 4 passed: threshold boundary handled correctly.\n');

fprintf('\nALL TVC RESIDUAL DETECTOR TESTS PASSED\n');