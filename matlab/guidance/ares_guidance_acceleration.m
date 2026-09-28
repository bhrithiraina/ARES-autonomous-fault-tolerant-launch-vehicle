function accelerationCommand = ...
    ares_guidance_acceleration( ...
    altitude, verticalVelocity, ...
    targetAltitude, targetVelocity, ...
    altitudeGain, velocityGain)
% ARES_GUIDANCE_ACCELERATION
%
% Calculates a desired vertical acceleration using
% altitude and velocity errors.
%
% Inputs:
%   altitude          : current altitude [m]
%   verticalVelocity  : current vertical velocity [m/s]
%   targetAltitude    : desired altitude [m]
%   targetVelocity    : desired vertical velocity [m/s]
%   altitudeGain      : altitude error gain [1/s^2]
%   velocityGain      : velocity error gain [1/s]
%
% Output:
%   accelerationCommand : desired vertical acceleration [m/s^2]
%
% Guidance law:
%
%   a_cmd = Kh * altitudeError + Kv * velocityError

%% Position error

altitudeError = targetAltitude - altitude;

%% Velocity error

velocityError = targetVelocity - verticalVelocity;

%% Desired acceleration

accelerationCommand = ...
    altitudeGain * altitudeError + ...
    velocityGain * velocityError;

end