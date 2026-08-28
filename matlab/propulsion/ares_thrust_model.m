function propulsion = ares_thrust_model(throttle, vehicle)
% ARES_THRUST_MODEL
%
% Computes the propulsion state for the ARES vehicle.
%
% Inputs:
%
% throttle : commanded throttle, 0 to 1
% vehicle  : ARES vehicle parameter structure
%
% Output:
%
% propulsion : structure containing thrust and mass-flow information
%
% Model:
%
% T = throttle * Tmax
%
% mdot = T / (Isp * g0)

%% Standard gravity

g0 = 9.80665;          % Standard gravity [m/s^2]


%% Limit throttle

throttle = max( ...
    vehicle.propulsion.minThrottle, ...
    min(throttle, vehicle.propulsion.maxThrottle));


%% Calculate thrust magnitude

thrustMagnitude = ...
    throttle * vehicle.propulsion.maxThrust;


%% Thrust direction

thrustDirection = ...
    vehicle.propulsion.thrustDirection;


%% Normalize thrust direction

thrustDirection = ...
    thrustDirection / norm(thrustDirection);


%% Thrust vector

thrustVector = ...
    thrustMagnitude * thrustDirection;


%% Propellant mass flow rate

if thrustMagnitude > 0

    massFlowRate = ...
        thrustMagnitude / ...
        (vehicle.propulsion.Isp * g0);

else

    massFlowRate = 0;

end


%% Store propulsion state

propulsion.throttle = throttle;

propulsion.thrustMagnitude = ...
    thrustMagnitude;

propulsion.thrustVector = ...
    thrustVector;

propulsion.massFlowRate = ...
    massFlowRate;

end