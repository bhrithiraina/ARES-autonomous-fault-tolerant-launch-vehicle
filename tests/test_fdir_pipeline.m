clc;
clear;

fprintf('ARES FDIR PIPELINE TEST\n');
fprintf('=======================\n\n');

%% Test 1: Healthy condition

[faultDetected, faultType] = ...
    ares_fdir_pipeline(NaN, NaN);

assert(faultDetected == false);
assert(strcmp(faultType, 'healthy'));

fprintf('Test 1 passed: healthy condition handled correctly.\n');

%% Test 2: Negative pitch TVC stuck

[faultDetected, faultType] = ...
    ares_fdir_pipeline(8.3956, 21.218);

assert(faultDetected == true);
assert(strcmp(faultType, 'negative pitch TVC stuck'));

fprintf('Test 2 passed: negative pitch TVC fault isolated correctly.\n');

%% Test 3: Positive pitch TVC stuck

[faultDetected, faultType] = ...
    ares_fdir_pipeline(8.6554, -21.874);

assert(faultDetected == true);
assert(strcmp(faultType, 'positive pitch TVC stuck'));

fprintf('Test 3 passed: positive pitch TVC fault isolated correctly.\n');

%% Test 4: Undetermined condition

[faultDetected, faultType] = ...
    ares_fdir_pipeline(5.0, 0);

assert(faultDetected == true);
assert(strcmp(faultType, 'undetermined'));

fprintf('Test 4 passed: undetermined fault handled correctly.\n');

fprintf('\nALL FDIR PIPELINE TESTS PASSED\n');