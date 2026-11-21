
function dx = ares_attitude_closed_loop_rhs( ...
    t, x, vehicle, targetQuaternion, Kp, Kd, ...
    throttleCommand, actuatorFault)

% ARES_ATTITUDE_CLOSED_LOOP_RHS
%
% Connects quaternion-based attitude control
% to 6DOF dynamics and optional actuator faults.

%% Default actuator fault configuration

if nargin < 8 || isempty(actuatorFault)

    actuatorFault.enabled = false;
    actuatorFault.type = 'none';
    actuatorFault.stuckDeflection = [0; 0];

end

%% Extract quaternion and angular rates

currentQuaternion = x(7:10);
angularRate = x(11:13);

%% Calculate quaternion attitude error

attitudeError = ares_quaternion_error( ...
    targetQuaternion, currentQuaternion);

%% Calculate TVC commands

[pitchCommand, yawCommand] = ...
    ares_attitude_controller( ...
    attitudeError, angularRate, Kp, Kd, vehicle);

%% Calculate vehicle dynamics

dx = ares_6dof_rhs( ...
    x, vehicle, throttleCommand, ...
    pitchCommand, yawCommand, actuatorFault);

end
