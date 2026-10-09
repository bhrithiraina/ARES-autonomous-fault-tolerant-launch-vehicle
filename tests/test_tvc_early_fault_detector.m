clc;
clear;

fprintf('ARES TVC EARLY FAULT DETECTOR TEST\n');
fprintf('==================================\n\n');

threshold = deg2rad(0.5);
requiredSamples = 5;
counter = 0;

% Test 1: Healthy actuator
command = deg2rad([2; 0]);
actual = deg2rad([2; 0]);

[faultDetected, residual, counter] = ...
    ares_tvc_early_fault_detector( ...
    command, actual, threshold, requiredSamples, counter);

assert(~faultDetected, 'Healthy actuator flagged.');
assert(counter == 0, 'Healthy counter should remain zero.');

fprintf('Test 1 passed: healthy actuator.\n');

% Test 2: Brief mismatch
command = deg2rad([2; 0]);
actual = deg2rad([0; 0]);

[faultDetected, residual, counter] = ...
    ares_tvc_early_fault_detector( ...
    command, actual, threshold, requiredSamples, counter);

assert(~faultDetected, 'One mismatch sample should not trigger a fault.');
assert(counter == 1, 'Counter should equal one.');

fprintf('Test 2 passed: brief mismatch not yet flagged.\n');

% Test 3: Persistent mismatch
for k = 2:requiredSamples
    [faultDetected, residual, counter] = ...
        ares_tvc_early_fault_detector( ...
        command, actual, threshold, requiredSamples, counter);
end

assert(faultDetected, 'Persistent mismatch was not detected.');

fprintf('Test 3 passed: persistent mismatch detected.\n');
fprintf('Pitch residual: %.2f deg\n', rad2deg(residual(1)));
fprintf('Samples counted: %d\n', counter);

% Test 4: Healthy signal resets the counter
command = deg2rad([2; 0]);
actual = deg2rad([2; 0]);

[faultDetected, residual, counter] = ...
    ares_tvc_early_fault_detector( ...
    command, actual, threshold, requiredSamples, counter);

assert(~faultDetected && counter == 0, ...
    'Healthy signal should reset the counter.');

fprintf('Test 4 passed: healthy signal resets persistence.\n');

fprintf('\nALL EARLY FAULT DETECTOR TESTS PASSED\n');
