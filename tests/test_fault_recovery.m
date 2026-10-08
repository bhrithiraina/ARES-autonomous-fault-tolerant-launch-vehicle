clc;
clear;

fprintf('ARES FAULT RECOVERY TEST\n');
fprintf('========================\n\n');

%% Test 1: Healthy operation

[faultMode, pitchCommand, yawCommand] = ...
    ares_fault_recovery( ...
    false, ...
    'healthy', ...
    0, ...
    deg2rad(2));

assert(strcmp(faultMode, 'normal'));
assert(pitchCommand == 0);
assert(abs(yawCommand - deg2rad(2)) < 1e-12);

fprintf('Test 1 passed: healthy operation handled correctly.\n');

%% Test 2: Positive pitch TVC stuck

[faultMode, pitchCommand, yawCommand] = ...
    ares_fault_recovery( ...
    true, ...
    'positive pitch TVC stuck', ...
    deg2rad(3), ...
    deg2rad(2));

assert(strcmp(faultMode, 'pitch actuator accommodation'));
assert(abs(pitchCommand - deg2rad(3)) < 1e-12);
assert(abs(yawCommand - deg2rad(2)) < 1e-12);

fprintf('Test 2 passed: positive pitch fault accommodated correctly.\n');

%% Test 3: Negative pitch TVC stuck

[faultMode, pitchCommand, yawCommand] = ...
    ares_fault_recovery( ...
    true, ...
    'negative pitch TVC stuck', ...
    deg2rad(-2), ...
    deg2rad(-1));

assert(strcmp(faultMode, 'pitch actuator accommodation'));
assert(abs(pitchCommand - deg2rad(-2)) < 1e-12);
assert(abs(yawCommand - deg2rad(-1)) < 1e-12);

fprintf('Test 3 passed: negative pitch fault accommodated correctly.\n');

%% Test 4: Unknown fault

[faultMode, pitchCommand, yawCommand] = ...
    ares_fault_recovery( ...
    true, ...
    'unknown fault', ...
    deg2rad(2), ...
    deg2rad(3));

assert(strcmp(faultMode, 'safe fallback'));
assert(abs(pitchCommand - deg2rad(2)) < 1e-12);
assert(yawCommand == 0);

fprintf('Test 4 passed: unknown fault enters safe fallback.\n');

fprintf('\nALL FAULT RECOVERY TESTS PASSED\n');