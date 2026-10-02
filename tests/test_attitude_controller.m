
%% ARES ATTITUDE CONTROLLER TEST

clear;
clc;

fprintf('ARES ATTITUDE CONTROLLER TEST\n');
fprintf('====================================\n');

vehicle = ares_vehicle_parameters();

% Initial controller gains (radians-based)
Kp = [0; 2.0; 2.0];
Kd = [0; 1.0; 1.0];

%% Test 1: Zero attitude and rate error

attitude = [0; 0; 0];
angularRate = [0; 0; 0];
targetAttitude = [0; 0; 0];

[pitch, yaw] = ares_attitude_controller( ...
    attitude, angularRate, targetAttitude, ...
    Kp, Kd, vehicle);

fprintf('\nTest 1: Zero error\n');
fprintf('Pitch command = %.6f deg\n', rad2deg(pitch));
fprintf('Yaw command   = %.6f deg\n', rad2deg(yaw));

assert(abs(pitch) < 1e-10);
assert(abs(yaw) < 1e-10);

%% Test 2: Positive pitch error

attitude = [0; deg2rad(2); 0];
targetAttitude = [0; 0; 0];

[pitch, yaw] = ares_attitude_controller( ...
    attitude, angularRate, targetAttitude, ...
    Kp, Kd, vehicle);

fprintf('\nTest 2: Positive pitch error\n');
fprintf('Pitch command = %.6f deg\n', rad2deg(pitch));

assert(pitch > 0);

%% Test 3: Positive pitch rate

attitude = [0; 0; 0];
angularRate = [0; deg2rad(5); 0];

[pitch, yaw] = ares_attitude_controller( ...
    attitude, angularRate, targetAttitude, ...
    Kp, Kd, vehicle);

fprintf('\nTest 3: Positive pitch rate\n');
fprintf('Pitch command = %.6f deg\n', rad2deg(pitch));

assert(pitch > 0);

%% Test 4: TVC saturation

attitude = [0; deg2rad(30); deg2rad(-30)];
angularRate = [0; 0; 0];

[pitch, yaw] = ares_attitude_controller( ...
    attitude, angularRate, targetAttitude, ...
    Kp, Kd, vehicle);

fprintf('\nTest 4: TVC saturation\n');
fprintf('Pitch command = %.6f deg\n', rad2deg(pitch));
fprintf('Yaw command   = %.6f deg\n', rad2deg(yaw));

limitDeg = vehicle.tvc.maxDeflectionDeg;

assert(abs(rad2deg(pitch)) <= limitDeg + 1e-10);
assert(abs(rad2deg(yaw)) <= limitDeg + 1e-10);

assert(abs(rad2deg(pitch)) == limitDeg);
assert(abs(rad2deg(yaw)) == limitDeg);

fprintf('\n====================================\n');
fprintf('ALL ATTITUDE CONTROLLER TESTS PASSED\n');
fprintf('====================================\n');