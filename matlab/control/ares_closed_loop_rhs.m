function dx = ares_closed_loop_rhs( ...
    t, x, vehicle, ...
    targetAltitude, targetVelocity, ...
    altitudeGain, velocityGain)

% ARES_CLOSED_LOOP_RHS
%
% Closed-loop vertical flight controller.
%
% Flow:
%
%   State
%     ↓
%   Guidance
%     ↓
%   Desired acceleration
%     ↓
%   Aerodynamic drag
%     ↓
%   Drag-compensated throttle
%     ↓
%   6DOF dynamics

%% Current attitude

phi = x(7);
theta = x(8);
psi = x(9);

%% Body-to-NED transformation

C_bn = ares_body_to_ned_dcm(phi, theta, psi);

%% Convert body velocity to NED velocity

velocity_body = x(4:6);

velocity_ned = C_bn * velocity_body;

%% Current altitude and vertical velocity

altitude = -x(3);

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

%% Current aerodynamic drag

[F_drag_body, dynamicPressure, ...
    dragMagnitude, mach, Cd] = ...
    ares_drag( ...
    velocity_body, ...
    altitude, ...
    vehicle);

%% Drag-compensated control

throttleCommand = ...
    ares_acceleration_to_throttle_drag( ...
    accelerationCommand, ...
    x(13), ...
    vehicle.constants.g0, ...
    dragMagnitude, ...
    vehicle.propulsion.maxThrust);

%% Vehicle dynamics

dx = ares_6dof_rhs( ...
    x, ...
    vehicle, ...
    throttleCommand);

end