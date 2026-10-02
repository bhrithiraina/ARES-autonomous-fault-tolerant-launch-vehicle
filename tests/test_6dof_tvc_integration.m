%% ARES 6DOF TVC INTEGRATION TEST

clear;
clc;

fprintf('ARES 6DOF TVC INTEGRATION TEST\n');
fprintf('============================================\n');

%% Vehicle and initial state

vehicle = ares_vehicle_parameters();
x = ares_state_definition();

throttleCommand = 1.0;

%% Zero TVC

dx_zero = ares_6dof_rhs( ...
    x, vehicle, ...
    throttleCommand, ...
    0, ...
    0);

fprintf('\nZero TVC:\n');
fprintf('Pitch angular acceleration = %.6f rad/s^2\n', dx_zero(11));
fprintf('Yaw angular acceleration   = %.6f rad/s^2\n', dx_zero(12));

assert(abs(dx_zero(11)) < 1e-10);
assert(abs(dx_zero(12)) < 1e-10);

%% +5 degree pitch TVC

pitchCommand = vehicle.tvc.maxDeflectionRad;

dx_pitch = ares_6dof_rhs( ...
    x, vehicle, ...
    throttleCommand, ...
    pitchCommand, ...
    0);

expectedPitchMoment = ...
    -10 * vehicle.propulsion.maxThrust * ...
    sin(pitchCommand);

expectedPitchAngularAcceleration = ...
    expectedPitchMoment / vehicle.inertia.Iyy;

fprintf('\n+5 deg pitch TVC:\n');
fprintf('Expected pitch moment       = %.2f N*m\n', ...
    expectedPitchMoment);
fprintf('Actual pitch angular accel. = %.6f rad/s^2\n', ...
    dx_pitch(11));
fprintf('Expected angular accel.     = %.6f rad/s^2\n', ...
    expectedPitchAngularAcceleration);

assert(abs( ...
    dx_pitch(11) - expectedPitchAngularAcceleration) < 1e-10);

%% +5 degree yaw TVC

yawCommand = vehicle.tvc.maxDeflectionRad;

dx_yaw = ares_6dof_rhs( ...
    x, vehicle, ...
    throttleCommand, ...
    0, ...
    yawCommand);

expectedYawMoment = ...
    -10 * vehicle.propulsion.maxThrust * ...
    sin(yawCommand);

expectedYawAngularAcceleration = ...
    expectedYawMoment / vehicle.inertia.Izz;

fprintf('\n+5 deg yaw TVC:\n');
fprintf('Expected yaw moment         = %.2f N*m\n', ...
    expectedYawMoment);
fprintf('Actual yaw angular accel.   = %.6f rad/s^2\n', ...
    dx_yaw(12));
fprintf('Expected angular accel.     = %.6f rad/s^2\n', ...
    expectedYawAngularAcceleration);

assert(abs( ...
    dx_yaw(12) - expectedYawAngularAcceleration) < 1e-10);

fprintf('\n============================================\n');
fprintf('ALL 6DOF TVC INTEGRATION TESTS PASSED\n');
fprintf('============================================\n');