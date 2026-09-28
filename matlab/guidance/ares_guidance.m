function throttleCommand = ares_guidance(altitude, targetAltitude, gain)
% ARES_GUIDANCE
%
% Simple proportional altitude guidance law.
%
% Inputs:
%   altitude       : current altitude [m]
%   targetAltitude : desired altitude [m]
%   gain           : altitude guidance gain [1/m]
%
% Output:
%   throttleCommand : commanded throttle [0 to 1]
%
% Guidance principle:
%   altitude error -> throttle command

%% Altitude error

altitudeError = targetAltitude - altitude;

%% Proportional guidance law

throttleCommand = gain * altitudeError;

%% Command saturation

throttleCommand = min(max(throttleCommand, 0), 1);

end