function dx = ares_closed_loop_rhs( ...
    t, x, vehicle, ...
    targetAltitude, targetVelocity, ...
    altitudeGain, velocityGain)
% ARES_CLOSED_LOOP_RHS
%
% Closed-loop vehicle dynamics.
%
% The function performs:
%
%   Vehicle state
%       ↓
%   Guidance
%       ↓
%   Desired acceleration
%       ↓
%   Control
%       ↓
%   Throttle command
%       ↓
%   6DOF vehicle dynamics
%
% Inputs:
%   t               : simulation time [s]
%   x               : vehicle state vector
%   vehicle         : ARES vehicle parameters
%   targetAltitude  : desired altitude [m]
%   targetVelocity  : desired vertical velocity [m/s]
%   altitudeGain    : altitude guidance gain [1/s^2]
%   velocityGain    : velocity guidance gain [1/s]
%
% Output:
%   dx              : state derivative

%% Current attitude

phi = x(7);
theta = x(8);
psi = x(9);

%% Convert body velocity to NED velocity

C_bn = ares_body_to_ned_dcm(phi, theta, psi);

velocity_ned = C_bn * x(4:6);

%% Extract vertical flight quantities

% NED convention:
% Down direction is positive.
% Therefore altitude is negative Down position.

altitude = -x(3);

% Upward velocity is negative Down velocity.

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

%% Time input

% t is intentionally included because MATLAB ODE solvers
% require the standard RHS form dx = f(t,x).
%
% The current controller does not explicitly use time.

end