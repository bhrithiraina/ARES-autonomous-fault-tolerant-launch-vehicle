function rho = ares_atmosphere(altitude)
% ARES_ATMOSPHERE
%
% Calculates atmospheric density using the preliminary
% standard-atmosphere troposphere model.
%
% Input:
%   altitude : altitude above reference level [m]
%
% Output:
%   rho      : atmospheric density [kg/m^3]
%
% Equation:
%   rho = P / (R*T)
%
% where:
%   P = atmospheric pressure [Pa]
%   R = specific gas constant for air [J/(kg*K)]
%   T = atmospheric temperature [K]

%% Atmospheric constant

R = 287.05;

%% Prevent negative altitude

altitude = max(altitude, 0);

%% Atmospheric properties

T = ares_temperature(altitude);
P = ares_pressure(altitude);

%% Air density

rho = P / (R * T);

end