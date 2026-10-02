
function [pitchCommand, yawCommand] = ...
    ares_attitude_controller( ...
    attitude, angularRate, ...
    targetAttitude, Kp, Kd, vehicle)

% ARES_ATTITUDE_CONTROLLER
%
% Calculates pitch and yaw TVC commands
% using proportional-derivative control.

%% Attitude errors

attitudeError = targetAttitude - attitude;

%% Angular rate errors

targetAngularRate = [0; 0; 0];

rateError = targetAngularRate - angularRate;

%% PD controller

controlOutput = Kp .* attitudeError + ...
    Kd .* rateError;

%% Pitch and yaw commands

% Reverse signs to match the TVC moment convention
pitchCommand = -controlOutput(2);
yawCommand = -controlOutput(3);

%% TVC command limits

limit = vehicle.tvc.maxDeflectionRad;

pitchCommand = min(max(pitchCommand, -limit), limit);
yawCommand = min(max(yawCommand, -limit), limit);

end