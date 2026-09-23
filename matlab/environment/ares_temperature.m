function T = ares_temperature(altitude)
% ARES_TEMPERATURE
%
% Calculates atmospheric temperature using a preliminary
% standard-atmosphere troposphere model.
%
% Input:
%   altitude : altitude above reference level [m]
%
% Output:
%   T        : atmospheric temperature [K]
%
% Model:
%   T = T0 - L*h
%
% Valid for the initial troposphere model up to approximately 11 km.

%% Atmospheric constants

T0 = 288.15;      % Sea-level temperature [K]
L  = 0.0065;      % Temperature lapse rate [K/m]

%% Prevent negative altitude

altitude = max(altitude, 0);

%% Temperature calculation

T = T0 - L * altitude;

end