function tests = test_tvc_noise_robustness
tests = functiontests(localfunctions);
end

function testTVCNoiseRobustness(testCase)

fprintf('ARES TVC NOISE ROBUSTNESS TEST\n');
fprintf('==============================\n\n');

threshold = deg2rad(0.5);
requiredSamples = 5;

%% Test 1: Small noise below threshold
counter = 0;

noiseDeg = [0.1, -0.2, 0.3, -0.1, 0.2, ...
    -0.3, 0.1, 0.2, -0.2, 0.1];

faultDetected = false;

for k = 1:numel(noiseDeg)

    residual = deg2rad(noiseDeg(k));

    [faultDetected, counter] = ...
        ares_tvc_persistence_detector( ...
        residual, threshold, requiredSamples, counter);

end

verifyFalse(testCase, faultDetected, ...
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

verifyFalse(testCase, faultDetected, ...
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

verifyFalse(testCase, faultDetected, ...
    'Fault triggered before five consecutive samples.');

verifyEqual(testCase, counter, 4);

fprintf('Test 3 passed: four samples did not trigger a fault.\n');

%% Test 4: Fifth consecutive high sample
residual = deg2rad(2.0);

[faultDetected, counter] = ...
    ares_tvc_persistence_detector( ...
    residual, threshold, requiredSamples, counter);

verifyTrue(testCase, faultDetected, ...
    'Persistent residual was not detected on sample five.');

verifyEqual(testCase, counter, 5);

fprintf('Test 4 passed: fifth consecutive sample triggered detection.\n');

fprintf('\nALL TVC NOISE ROBUSTNESS TESTS PASSED\n');

end