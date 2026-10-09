clc;
clear;

fprintf('ARES TVC FALSE ALARM RATE TEST\n');
fprintf('==============================\n\n');

rng(2026);

threshold = deg2rad(0.5);
requiredSamples = 5;

trialCount = 100;
samplesPerTrial = 1000;
noiseStdDeg = 0.15;

falseAlarms = 0;

for trial = 1:trialCount

    noiseDeg = noiseStdDeg * ...
        randn(samplesPerTrial, 1);

    counter = 0;
    faultDetected = false;

    for k = 1:samplesPerTrial

        residual = deg2rad(noiseDeg(k));

        [faultDetected, counter] = ...
            ares_tvc_persistence_detector( ...
            residual, threshold, ...
            requiredSamples, counter);

        if faultDetected
            break;
        end
    end

    if faultDetected
        falseAlarms = falseAlarms + 1;
    end
end

falseAlarmRate = falseAlarms / trialCount * 100;

fprintf('Trials: %d\n', trialCount);
fprintf('Samples per trial: %d\n', samplesPerTrial);
fprintf('Noise standard deviation: %.2f deg\n', noiseStdDeg);
fprintf('False alarms: %d\n', falseAlarms);
fprintf('False alarm rate: %.2f%%\n', falseAlarmRate);

fprintf('\nFALSE ALARM RATE TEST COMPLETED\n');