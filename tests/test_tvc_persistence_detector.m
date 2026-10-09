clc;
clear;

fprintf('ARES TVC PERSISTENCE DETECTOR TEST\n');
fprintf('==================================\n\n');

threshold = deg2rad(0.5);
requiredSamples = 5;
counter = 0;

% Test 1: One brief residual spike
residual = deg2rad(2);

[faultDetected, counter] = ...
    ares_tvc_persistence_detector( ...
    residual, threshold, requiredSamples, counter);

assert(~faultDetected, ...
    'A single spike should not trigger detection.');

fprintf('Test 1 passed: single spike rejected.\n');

% Test 2: Residual returns below threshold
residual = 0;

[faultDetected, counter] = ...
    ares_tvc_persistence_detector( ...
    residual, threshold, requiredSamples, counter);

assert(~faultDetected && counter == 0, ...
    'Counter should reset after the spike.');

fprintf('Test 2 passed: counter resets correctly.\n');

% Test 3: Persistent actuator mismatch
residual = deg2rad(2);
counter = 0;

for k = 1:requiredSamples
    [faultDetected, counter] = ...
        ares_tvc_persistence_detector( ...
        residual, threshold, requiredSamples, counter);
end

assert(faultDetected, ...
    'Persistent residual should trigger detection.');

fprintf('Test 3 passed: persistent fault detected.\n');
fprintf('Samples required: %d\n', counter);

% Test 4: One normal sample interrupts persistence
counter = 3;
residual = 0;

[faultDetected, counter] = ...
    ares_tvc_persistence_detector( ...
    residual, threshold, requiredSamples, counter);

assert(~faultDetected && counter == 0, ...
    'Normal sample should reset persistence.');

fprintf('Test 4 passed: interrupted fault sequence resets.\n');

fprintf('\nALL PERSISTENCE DETECTOR TESTS PASSED\n');