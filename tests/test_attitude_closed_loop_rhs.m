
%% ARES CLOSED-LOOP ATTITUDE INTEGRATION TEST

clear;
clc;

fprintf('ARES CLOSED-LOOP ATTITUDE TEST\n');
fprintf('========================================\n');

%% Initialize vehicle

vehicle = ares_vehicle_parameters();
x = ares_state_definition();

% Set initial attitude to the desired attitude
x(7:9) = [0; 0; 0];

throttleCommand = 1.0;

Kp = [0; 2.0; 2.0];
Kd = [0; 1.0; 1.0];

targetAttitude = [0; 0; 0];

%% Test 1: Zero attitude error

dx_zero = ares_attitude_closed_loop_rhs( ...
    0, x, vehicle, targetAttitude, ...
    Kp, Kd, throttleCommand);

fprintf('\nTest 1: Zero attitude error\n');
fprintf('Pitch acceleration = %.6f rad/s^2\n', dx_zero(11));
fprintf('Yaw acceleration   = %.6f rad/s^2\n', dx_zero(12));

assert(abs(dx_zero(11)) < 1e-10);
assert(abs(dx_zero(12)) < 1e-10);

%% Test 2: Positive pitch error

x_pitch = x;
x_pitch(8) = deg2rad(2);

dx_pitch = ares_attitude_closed_loop_rhs( ...
    0, x_pitch, vehicle, targetAttitude, ...
    Kp, Kd, throttleCommand);

fprintf('\nTest 2: Positive pitch error\n');
fprintf('Pitch angular acceleration = %.6f rad/s^2\n', dx_pitch(11));

assert(dx_pitch(11) < 0);

%% Test 3: Positive yaw error

x_yaw = x;
x_yaw(9) = deg2rad(2);

dx_yaw = ares_attitude_closed_loop_rhs( ...
    0, x_yaw, vehicle, targetAttitude, ...
    Kp, Kd, throttleCommand);

fprintf('\nTest 3: Positive yaw error\n');
fprintf('Yaw angular acceleration = %.6f rad/s^2\n', dx_yaw(12));

assert(dx_yaw(12) < 0);

%% Test 4: Positive pitch angular rate

x_rate = x;
x_rate(11) = deg2rad(5);

dx_rate = ares_attitude_closed_loop_rhs( ...
    0, x_rate, vehicle, targetAttitude, ...
    Kp, Kd, throttleCommand);

fprintf('\nTest 4: Positive pitch rate\n');
fprintf('Pitch angular acceleration = %.6f rad/s^2\n', dx_rate(11));

assert(dx_rate(11) < 0);

fprintf('\n========================================\n');
fprintf('ALL CLOSED-LOOP ATTITUDE TESTS PASSED\n');
fprintf('========================================\n');