function rho = ares_atmosphere(altitude)
% ARES_ATMOSPHERE
%
% Calculates atmospheric density using an exponential atmosphere model.
%
% Input:
%   altitude : altitude above reference level [m]
%
% Output:
%   rho      : atmospheric density [kg/m^3]

%% Reference atmosphere

rho0 = 1.225;      % Sea-level density [kg/m^3]
H = 8500;          % Atmospheric scale height [m]

%% Prevent negative altitude

altitude = max(altitude, 0);

%% Calculate density

rho = rho0 * exp(-altitude / H);

end