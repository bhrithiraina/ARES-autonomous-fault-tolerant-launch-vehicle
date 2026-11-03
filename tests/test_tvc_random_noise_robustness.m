function tests = test_tvc_random_noise_robustness
tests = functiontests(localfunctions);
end

function testRandomNoiseRobustness(testCase)

fprintf('ARES RANDOM NOISE ROBUSTNESS TEST\n');
fprintf('=================================\n\n');

%% Common parameters
threshold = deg2rad(0.5);
requiredSamples = 5;
sampleCount = 1000;
noiseStdDeg = 0.15;

%% Test 1: Healthy signal with random noise
rng(42);

noiseDeg = noiseStdDeg * randn(sampleCount, 1);

counter = 0;
faultDetected = false;

for k = 1:sampleCount

    residual = deg2rad(noiseDeg(k));

    [faultDetected, counter] = ...
        ares_tvc_persistence_detector( ...
        residual, threshold, requiredSamples, counter);

    if faultDetected
        break;
    end
end

verifyFalse(testCase, faultDetected, ...
    'Healthy random noise triggered a fault.');

fprintf('Test 1 passed: healthy noise did not trigger a fault.\n');

%% Test 2: Persistent fault with random noise
rng(42);

faultResidualDeg = 2.0;
noiseDeg = noiseStdDeg * randn(sampleCount, 1);
residualDeg = faultResidualDeg + noiseDeg;

counter = 0;
faultDetected = false;
detectionSample = NaN;

for k = 1:sampleCount

    residual = deg2rad(residualDeg(k));

    [faultDetected, counter] = ...
        ares_tvc_persistence_detector( ...
        residual, threshold, requiredSamples, counter);

    if faultDetected
        detectionSample = k;
        break;
    end
end

verifyTrue(testCase, faultDetected, ...
    'Persistent fault was not detected with random noise.');

verifyEqual(testCase, detectionSample, 5, ...
    'Persistent fault should be detected on sample five.');

fprintf('Test 2 passed: persistent fault detected with noise.\n');
fprintf('Detection sample: %d\n', detectionSample);

fprintf('\nALL RANDOM NOISE ROBUSTNESS TESTS PASSED\n');

end