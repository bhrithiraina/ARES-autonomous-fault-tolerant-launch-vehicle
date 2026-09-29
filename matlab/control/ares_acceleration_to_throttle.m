function throttleCommand = ...
    ares_acceleration_to_throttle( ...
    accelerationCommand, mass, gravity, maxThrust)
% ARES_ACCELERATION_TO_THROTTLE
%
% Converts a desired vertical acceleration into
% a throttle command using a simple force-balance model.
%
% Inputs:
%   accelerationCommand : desired acceleration [m/s^2]
%   mass                : current vehicle mass [kg]
%   gravity             : gravitational acceleration [m/s^2]
%   maxThrust           : maximum available thrust [N]
%
% Output:
%   throttleCommand     : commanded throttle [0 to 1]
%
% Model:
%
%   T_required = m * (a_cmd + g)
%
%   throttle = T_required / maxThrust

%% Required thrust

requiredThrust = ...
    mass * (accelerationCommand + gravity);

%% Convert thrust to throttle

throttleCommand = ...
    requiredThrust / maxThrust;

%% Saturate command

throttleCommand = ...
    min(max(throttleCommand, 0), 1);

end