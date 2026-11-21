
function [pitchCommand, yawCommand] = ...
    ares_attitude_controller( ...
    attitudeError, angularRate, Kp, Kd, vehicle)

% ARES_ATTITUDE_CONTROLLER
%
% Quaternion-error-based PD attitude controller.
%
% attitudeError : 3-axis rotation error [rad]
% angularRate   : Body angular rates [rad/s]

attitudeError = attitudeError(:);
angularRate = angularRate(:);

if numel(attitudeError) ~= 3 || numel(angularRate) ~= 3
    error('Attitude error and angular rate must have 3 components.');
end

% Desired angular rates
targetAngularRate = [0; 0; 0];

% Angular rate error
rateError = targetAngularRate - angularRate;

% PD control
controlOutput = Kp(:) .* attitudeError + ...
    Kd(:) .* rateError;

% Match TVC commands to the actual moment convention
pitchCommand = -controlOutput(2);
yawCommand = -controlOutput(3);

% TVC command limits
limit = vehicle.tvc.maxDeflectionRad;

pitchCommand = min(max(pitchCommand, -limit), limit);
yawCommand = min(max(yawCommand, -limit), limit);

end
