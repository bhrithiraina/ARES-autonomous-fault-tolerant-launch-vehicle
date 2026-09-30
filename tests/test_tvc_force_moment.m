%% ARES TVC FORCE AND MOMENT TEST

clear;
clc;
close all;

vehicle = ares_vehicle_parameters();

fprintf('\n');
fprintf('============================================\n');
fprintf('ARES TVC FORCE AND MOMENT TEST\n');
fprintf('============================================\n');

%% Test conditions

thrust = vehicle.propulsion.maxThrust;

%% Zero TVC

[force, moment, direction] = ...
    ares_tvc_force_moment( ...
    thrust, 0, 0, vehicle);

fprintf('\nZero TVC:\n');

fprintf('Thrust direction:\n');
fprintf('[%.6f %.6f %.6f]''\n', direction);

fprintf('Thrust force [N]:\n');
fprintf('[%.2f %.2f %.2f]''\n', force);

fprintf('Thrust moment [N*m]:\n');
fprintf('[%.2f %.2f %.2f]''\n', moment);

assert(norm(direction - [1;0;0]) < 1e-12, ...
    'Zero-TVC direction incorrect.');

assert(norm(force - [thrust;0;0]) < 1e-9, ...
    'Zero-TVC thrust force incorrect.');

assert(norm(moment) < 1e-9, ...
    'Zero-TVC should produce zero moment.');

%% Positive pitch

pitchCommand = deg2rad(5);

[force, moment, direction] = ...
    ares_tvc_force_moment( ...
    thrust, pitchCommand, 0, vehicle);

fprintf('\n+5 deg pitch:\n');

fprintf('Thrust force [N]:\n');
fprintf('[%.2f %.2f %.2f]''\n', force);

fprintf('Thrust moment [N*m]:\n');
fprintf('[%.2f %.2f %.2f]''\n', moment);

assert(force(3) < 0, ...
    'Positive pitch should create negative Z thrust.');

assert(moment(2) < 0, ...
    'Positive pitch should create the expected pitch moment.');

%% Positive yaw

yawCommand = deg2rad(5);

[force, moment, direction] = ...
    ares_tvc_force_moment( ...
    thrust, 0, yawCommand, vehicle);

fprintf('\n+5 deg yaw:\n');

fprintf('Thrust force [N]:\n');
fprintf('[%.2f %.2f %.2f]''\n', force);

fprintf('Thrust moment [N*m]:\n');
fprintf('[%.2f %.2f %.2f]''\n', moment);

assert(force(2) > 0, ...
    'Positive yaw should create positive Y thrust.');

assert(moment(3) < 0, ...
    'Positive yaw should create the expected yaw moment.');

%% Magnitude check

leverArm = vehicle.cg.x_initial;

expectedMomentPitch = ...
    leverArm * abs(force(3));

assert(abs(abs(moment(2)) - expectedMomentPitch) < 1e-6, ...
    'Pitch moment magnitude is incorrect.');

%% Saturation

[forceSaturated, momentSaturated, ~] = ...
    ares_tvc_force_moment( ...
    thrust, ...
    deg2rad(20), ...
    deg2rad(20), ...
    vehicle);

[forceLimited, momentLimited, ~] = ...
    ares_tvc_force_moment( ...
    thrust, ...
    vehicle.tvc.maxDeflectionRad, ...
    vehicle.tvc.maxDeflectionRad, ...
    vehicle);

assert(norm(forceSaturated - forceLimited) < 1e-9, ...
    'TVC force saturation failed.');

assert(norm(momentSaturated - momentLimited) < 1e-6, ...
    'TVC moment saturation failed.');

fprintf('\n');
fprintf('ALL TVC FORCE AND MOMENT TESTS PASSED\n');
fprintf('============================================\n');