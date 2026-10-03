function dx = ares_attitude_closed_loop_rhs( ...
    t, x, vehicle, targetAttitude, Kp, Kd, ...
    throttleCommand, actuatorFault)

% ARES_ATTITUDE_CLOSED_LOOP_RHS
%
% Connects the attitude controller to the 6DOF
% vehicle dynamics, including optional actuator faults.

%% Default actuator fault configuration

if nargin < 8 || isempty(actuatorFault)

    actuatorFault.enabled = false;
    actuatorFault.type = 'none';
    actuatorFault.stuckDeflection = [0; 0];

end

%% Extract vehicle attitude and angular rates

attitude = x(7:9);
angularRate = x(10:12);

%% Calculate TVC commands

[pitchCommand, yawCommand] = ...
    ares_attitude_controller( ...
    attitude, angularRate, ...
    targetAttitude, Kp, Kd, vehicle);

%% Calculate vehicle dynamics

dx = ares_6dof_rhs( ...
    x, vehicle, throttleCommand, ...
    pitchCommand, yawCommand, actuatorFault);

end