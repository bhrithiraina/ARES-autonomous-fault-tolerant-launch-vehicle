function throttleCommand = ...
    ares_acceleration_to_throttle_drag( ...
    accelerationCommand, ...
    mass, ...
    gravity, ...
    dragMagnitude, ...
    maxThrust)

% ARES_ACCELERATION_TO_THROTTLE_DRAG
%
% Converts a desired vertical acceleration into
% a throttle command while compensating for
% aerodynamic drag.
%
% Inputs:
%   accelerationCommand : desired acceleration [m/s^2]
%   mass                : current vehicle mass [kg]
%   gravity             : gravitational acceleration [m/s^2]
%   dragMagnitude       : aerodynamic drag [N]
%   maxThrust           : maximum available thrust [N]
%
% Output:
%   throttleCommand     : commanded throttle [0 to 1]
%
% Model:
%
%   T_required = m*(a_cmd + g) + D
%
%   throttle = T_required / maxThrust


%% Required thrust

requiredThrust = ...
    mass * (accelerationCommand + gravity) ...
    + dragMagnitude;


%% Convert thrust to throttle

throttleCommand = ...
    requiredThrust / maxThrust;


%% Saturate throttle

throttleCommand = ...
    min(max(throttleCommand, 0), 1);

end