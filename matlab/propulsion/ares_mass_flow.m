function mdot = ares_mass_flow(thrust, vehicle)
% ARES_MASS_FLOW
%
% Computes propellant mass flow rate from thrust.
%
% Formula:
% mdot = T / (Isp * g0)

%% Extract propulsion parameters
Isp = vehicle.propulsion.Isp;
g0  = vehicle.constants.g0;

%% Calculate mass flow rate
mdot = thrust / (Isp * g0);

end