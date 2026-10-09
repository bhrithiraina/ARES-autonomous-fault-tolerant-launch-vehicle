clc;
clear;

fprintf('ARES TVC NOISE ROBUSTNESS TEST\n');
fprintf('==============================\n\n');

threshold = deg2rad(0.5);
requiredSamples = 5;
counter = 0;

%% Test 1: Small noise below threshold

noiseDeg = [0.1, -0.2, 0.3, -0.1, 0.2, ...
    -0.3, 0.1, 0.2, -0.2, 0.1];

faultDetected = false;

for k = 1:numel(noiseDeg)

    residual = deg2rad(noiseDeg(k));

    [faultDetected, counter] = ...
        ares_tvc_persistence_detector( ...
        residual, threshold, requiredSamples, counter);

end

assert(~faultDetected, ...
    'Small below-threshold noise triggered a fault.');

fprintf('Test 1 passed: small noise did not trigger a fault.\n');

%% Test 2: One brief spike

counter = 0;

spikeSequenceDeg = [0.1, 0.2, 2.0, 0.1, 0.2];

for k = 1:numel(spikeSequenceDeg)

    residual = deg2rad(spikeSequenceDeg(k));

    [faultDetected, counter] = ...
        ares_tvc_persistence_detector( ...
        residual, threshold, requiredSamples, counter);

end

assert(~faultDetected, ...
    'A brief residual spike triggered a fault.');

fprintf('Test 2 passed: brief spike rejected.\n');

%% Test 3: Four consecutive high samples

counter = 0;

for k = 1:4

    residual = deg2rad(2.0);

    [faultDetected, counter] = ...
        ares_tvc_persistence_detector( ...
        residual, threshold, requiredSamples, counter);

end

assert(~faultDetected && counter == 4, ...
    'Fault triggered before five consecutive samples.');

fprintf('Test 3 passed: four samples did not trigger a fault.\n');

%% Test 4: Fifth consecutive high sample

residual = deg2rad(2.0);

[faultDetected, counter] = ...
    ares_tvc_persistence_detector( ...
    residual, threshold, requiredSamples, counter);

assert(faultDetected && counter == 5, ...
    'Persistent residual was not detected on sample five.');

fprintf('Test 4 passed: fifth consecutive sample triggered detection.\n');

fprintf('\nALL TVC NOISE ROBUSTNESS TESTS PASSED\n');