clc;
clear;

fprintf('ARES RANDOM NOISE ROBUSTNESS TEST\n');
fprintf('=================================\n\n');

rng(42);  % Reproducible random noise

threshold = deg2rad(0.5);
requiredSamples = 5;
sampleCount = 1000;

%% Test 1: Healthy signal with random noise

noiseStdDeg = 0.15;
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

assert(~faultDetected, ...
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

assert(faultDetected, ...
    'Persistent fault was not detected with random noise.');

fprintf('Test 2 passed: persistent fault detected with noise.\n');
fprintf('Detection sample: %d\n', detectionSample);

fprintf('\nALL RANDOM NOISE ROBUSTNESS TESTS PASSED\n');