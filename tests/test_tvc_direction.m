%% ARES TVC DIRECTION TEST

clear;
clc;
close all;

vehicle = ares_vehicle_parameters();

fprintf('\n');
fprintf('============================================\n');
fprintf('ARES TVC DIRECTION TEST\n');
fprintf('============================================\n');

%% Zero deflection

direction = ares_tvc_direction(0, 0, vehicle);

fprintf('\nZero deflection:\n');
fprintf('[%.6f %.6f %.6f]''\n', direction);

assert(norm(direction - [1; 0; 0]) < 1e-12, ...
    'Zero-deflection thrust direction is incorrect.');

%% Positive pitch

pitchCommand = deg2rad(5);

direction = ares_tvc_direction( ...
    pitchCommand, 0, vehicle);

fprintf('\n+5 deg pitch:\n');
fprintf('[%.6f %.6f %.6f]''\n', direction);

assert(abs(norm(direction) - 1) < 1e-12, ...
    'TVC direction is not a unit vector.');

assert(direction(3) < 0, ...
    'Positive pitch did not produce the expected Z direction.');

%% Positive yaw

yawCommand = deg2rad(5);

direction = ares_tvc_direction( ...
    0, yawCommand, vehicle);

fprintf('\n+5 deg yaw:\n');
fprintf('[%.6f %.6f %.6f]''\n', direction);

assert(abs(norm(direction) - 1) < 1e-12, ...
    'TVC yaw direction is not a unit vector.');

assert(direction(2) > 0, ...
    'Positive yaw did not produce the expected Y direction.');

%% Command saturation

direction = ares_tvc_direction( ...
    deg2rad(20), ...
    deg2rad(-20), ...
    vehicle);

fprintf('\n20 deg commands after saturation:\n');
fprintf('[%.6f %.6f %.6f]''\n', direction);

expectedPitch = deg2rad(5);
expectedYaw = deg2rad(-5);

expectedDirection = [
    cos(expectedPitch) * cos(expectedYaw);
    sin(expectedYaw);
    -sin(expectedPitch)
    ];

expectedDirection = ...
    expectedDirection / norm(expectedDirection);

assert(norm(direction - expectedDirection) < 1e-12, ...
    'TVC command saturation failed.');

fprintf('\n');
fprintf('ALL TVC DIRECTION TESTS PASSED\n');
fprintf('============================================\n');