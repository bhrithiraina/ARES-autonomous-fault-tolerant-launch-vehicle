
%% ARES TVC ACTUATOR TEST

clc;
clear;

projectRoot = fileparts(fileparts(mfilename('fullpath')));
addpath(genpath(projectRoot));

vehicle = ares_vehicle_parameters();

fprintf('\nARES TVC ACTUATOR TEST\n');
fprintf('========================================\n');

%% Test 1: Normal actuator operation

command = [deg2rad(3); deg2rad(-2)];

fault.enabled = false;
fault.type = 'none';
fault.stuckDeflection = [0; 0];

[actual, faultActive] = ...
    ares_tvc_actuator(command, fault, vehicle);

fprintf('\nTest 1: Normal actuator\n');
fprintf('Commanded pitch: %.2f deg\n', rad2deg(command(1)));
fprintf('Actual pitch:    %.2f deg\n', rad2deg(actual(1)));

assert(norm(actual - command) < 1e-10);
assert(~faultActive);

%% Test 2: Stuck actuator

fault.enabled = true;
fault.type = 'stuck';
fault.stuckDeflection = [deg2rad(1); deg2rad(-1)];

[actual, faultActive] = ...
    ares_tvc_actuator(command, fault, vehicle);

fprintf('\nTest 2: Stuck actuator\n');
fprintf('Commanded pitch: %.2f deg\n', rad2deg(command(1)));
fprintf('Actual pitch:    %.2f deg\n', rad2deg(actual(1)));
fprintf('Fault active:    %d\n', faultActive);

assert(norm(actual - fault.stuckDeflection) < 1e-10);
assert(faultActive);

%% Test 3: Command saturation

fault.enabled = false;

command = [deg2rad(8); deg2rad(-8)];

[actual, ~] = ...
    ares_tvc_actuator(command, fault, vehicle);

fprintf('\nTest 3: Actuator command saturation\n');
fprintf('Actual pitch: %.2f deg\n', rad2deg(actual(1)));
fprintf('Actual yaw:   %.2f deg\n', rad2deg(actual(2)));

assert(abs(actual(1) - vehicle.tvc.maxDeflectionRad) < 1e-10);
assert(abs(actual(2) + vehicle.tvc.maxDeflectionRad) < 1e-10);

fprintf('\n========================================\n');
fprintf('ALL TVC ACTUATOR TESTS PASSED\n');