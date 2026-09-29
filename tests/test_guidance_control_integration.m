%% ARES GUIDANCE + CONTROL INTEGRATION TEST
clear;
clc;
close all;

vehicle = ares_vehicle_parameters();

%% Initial state
x = ares_state_definition();

%% Guidance parameters
targetAltitude = 100;     % [m]
targetVelocity = 0;       % [m/s]

altitudeGain = 0.02;      % [1/s^2]
velocityGain = 0.20;      % [1/s]

%% Initial conditions

altitude = -x(3);

C_bn = ares_body_to_ned_dcm( ...
    x(7), x(8), x(9));

velocity_ned = C_bn * x(4:6);

verticalVelocity = -velocity_ned(3);

%% Guidance
accelerationCommand = ...
    ares_guidance_acceleration( ...
    altitude, ...
    verticalVelocity, ...
    targetAltitude, ...
    targetVelocity, ...
    altitudeGain, ...
    velocityGain);

%% Control
throttleCommand = ...
    ares_acceleration_to_throttle( ...
    accelerationCommand, ...
    x(13), ...
    vehicle.constants.g0, ...
    vehicle.propulsion.maxThrust);

%% Vehicle dynamics
dx = ares_6dof_rhs( ...
    x, ...
    vehicle, ...
    throttleCommand);

%% Display results

fprintf('\n');
fprintf('============================================\n');
fprintf('ARES GUIDANCE + CONTROL INTEGRATION TEST\n');
fprintf('============================================\n');

fprintf('\n');
fprintf('Altitude              = %.2f m\n', altitude);
fprintf('Vertical velocity     = %.2f m/s\n', verticalVelocity);
fprintf('Target altitude       = %.2f m\n', targetAltitude);
fprintf('Acceleration command  = %.4f m/s^2\n', ...
    accelerationCommand);
fprintf('Throttle command      = %.4f\n', ...
    throttleCommand);
fprintf('Mass                  = %.2f kg\n', x(13));
fprintf('Mass rate             = %.4f kg/s\n', dx(13));

%% Validation

assert(throttleCommand >= 0 && throttleCommand <= 1, ...
    'Throttle command is outside valid range.');

assert(dx(13) <= 0, ...
    'Vehicle mass should not increase during powered flight.');

fprintf('\n');
fprintf('GUIDANCE -> CONTROL -> DYNAMICS CHAIN PASSED\n');
fprintf('============================================\n');