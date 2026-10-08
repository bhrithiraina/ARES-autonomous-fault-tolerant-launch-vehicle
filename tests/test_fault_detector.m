clc;
clear;

fprintf('ARES FAULT DETECTOR TEST\n');
fprintf('========================\n\n');

%% Test 1: Healthy condition

[faultDetected, faultType] = ...
    ares_fault_detector(NaN, NaN);

assert(faultDetected == false);
assert(strcmp(faultType, 'healthy'));

fprintf('Test 1 passed: healthy condition detected correctly.\n');

%% Test 2: Fault condition

[faultDetected, faultType] = ...
    ares_fault_detector(5.1657, -39.1487);

assert(faultDetected == true);
assert(strcmp(faultType, 'TVC attitude divergence'));

fprintf('Test 2 passed: TVC divergence detected correctly.\n');

%% Test 3: Fault with positive divergence rate

[faultDetected, faultType] = ...
    ares_fault_detector(8.3956, 21.218);

assert(faultDetected == true);
assert(strcmp(faultType, 'TVC attitude divergence'));

fprintf('Test 3 passed: positive-rate fault detected correctly.\n');

fprintf('\nALL FAULT DETECTOR TESTS PASSED\n');