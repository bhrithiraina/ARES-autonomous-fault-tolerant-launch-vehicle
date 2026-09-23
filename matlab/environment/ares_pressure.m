function P = ares_pressure(altitude)
% ARES_PRESSURE
%
% Calculates atmospheric pressure using the preliminary
% standard-atmosphere troposphere model.
%
% Input:
%   altitude : altitude above reference level [m]
%
% Output:
%   P        : atmospheric pressure [Pa]
%
% Equation:
%   P = P0 * (T/T0)^(g0/(L*R))
%
% where:
%   P0 = sea-level standard pressure [Pa]
%   T0 = sea-level standard temperature [K]
%   T  = local atmospheric temperature [K]
%   g0 = standard gravitational acceleration [m/s^2]
%   L  = temperature lapse rate [K/m]
%   R  = specific gas constant for air [J/(kg*K)]

%% Atmospheric constants

P0 = 101325;
T0 = 288.15;
g0 = 9.80665;
L  = 0.0065;
R  = 287.05;

%% Prevent negative altitude

altitude = max(altitude, 0);

%% Local atmospheric temperature

T = ares_temperature(altitude);

%% Atmospheric pressure

P = P0 * (T / T0)^(g0 / (L * R));

end