function [thrust, massFlow, throttle] = ...
    ares_thrust_model(throttleCommand, vehicle)
% ARES_THRUST_MODEL
%
% Computes engine thrust and propellant mass flow.
%
% Inputs:
%   throttleCommand : Commanded throttle [0-1]
%   vehicle         : ARES vehicle parameter structure
%
% Outputs:
%   thrust          : Engine thrust [N]
%   massFlow        : Propellant mass flow rate [kg/s]
%   throttle        : Saturated throttle command [0-1]

%% Throttle saturation
throttle = min(max(throttleCommand, ...
    vehicle.propulsion.minThrottle), ...
    vehicle.propulsion.maxThrottle);

%% Thrust
thrust = throttle * vehicle.propulsion.maxThrust;

%% Mass flow
massFlow = ares_mass_flow(thrust, vehicle);

end