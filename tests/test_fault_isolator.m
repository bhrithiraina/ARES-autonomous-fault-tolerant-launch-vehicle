clc;
clear;

fprintf('ARES FAULT ISOLATOR TEST\n');
fprintf('=======================\n\n');

%% Test 1: Healthy condition

faultType = ares_fault_isolator(NaN);

assert(strcmp(faultType, 'healthy'));

fprintf('Test 1 passed: healthy condition identified correctly.\n');

%% Test 2: Negative pitch TVC stuck

faultType = ares_fault_isolator(21.218);

assert(strcmp(faultType, 'negative pitch TVC stuck'));

fprintf('Test 2 passed: negative pitch TVC fault identified correctly.\n');

%% Test 3: Positive pitch TVC stuck

faultType = ares_fault_isolator(-21.874);

assert(strcmp(faultType, 'positive pitch TVC stuck'));

fprintf('Test 3 passed: positive pitch TVC fault identified correctly.\n');

%% Test 4: Zero divergence rate

faultType = ares_fault_isolator(0);

assert(strcmp(faultType, 'undetermined'));

fprintf('Test 4 passed: zero-rate condition handled correctly.\n');

fprintf('\nALL FAULT ISOLATOR TESTS PASSED\n');