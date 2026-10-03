clc;
clear;

fprintf('CLOSED-LOOP ACTUATOR FAULT INPUT TEST\n');
fprintf('====================================\n\n');

vehicle = ares_vehicle_parameters();
x = ares_state_definition();

x(13) = vehicle.mass.initial;
x(7:9) = [0; deg2rad(2); deg2rad(2)];
x(10:12) = 0;

targetAttitude = [0; 0; 0];

Kp = [0; 2; 2];
Kd = [0; 1; 1];

throttleCommand = 0.5;

%% Test 1: Existing call without fault input

dxHealthy = ares_attitude_closed_loop_rhs( ...
    0, x, vehicle, targetAttitude, ...
    Kp, Kd, throttleCommand);

assert(all(isfinite(dxHealthy)), ...
    'Default healthy-actuator call returned invalid values.');

fprintf('Test 1 passed: call without fault input.\n');

%% Test 2: Explicit healthy actuator

healthyFault.enabled = false;
healthyFault.type = 'none';
healthyFault.stuckDeflection = [0; 0];

dxExplicitHealthy = ares_attitude_closed_loop_rhs( ...
    0, x, vehicle, targetAttitude, ...
    Kp, Kd, throttleCommand, healthyFault);

assert(all(isfinite(dxExplicitHealthy)), ...
    'Explicit healthy-actuator call returned invalid values.');

assert(norm(dxHealthy - dxExplicitHealthy) < 1e-10, ...
    'Default and explicit healthy responses should match.');

fprintf('Test 2 passed: explicit healthy actuator.\n');

%% Test 3: Stuck actuator

stuckFault.enabled = true;
stuckFault.type = 'stuck';
stuckFault.stuckDeflection = [deg2rad(1); 0];

dxFault = ares_attitude_closed_loop_rhs( ...
    0, x, vehicle, targetAttitude, ...
    Kp, Kd, throttleCommand, stuckFault);

assert(all(isfinite(dxFault)), ...
    'Stuck-actuator call returned invalid values.');

assert(norm(dxFault - dxExplicitHealthy) > 1e-6, ...
    'Stuck actuator should change the vehicle response.');

fprintf('Test 3 passed: stuck actuator changes the response.\n');

fprintf('\nALL CLOSED-LOOP FAULT INPUT TESTS PASSED\n');