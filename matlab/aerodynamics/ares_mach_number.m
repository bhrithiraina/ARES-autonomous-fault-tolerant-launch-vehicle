function M = ares_mach_number(velocity, altitude)
% ARES_MACH_NUMBER
%
% Calculates Mach number from vehicle airspeed and altitude.
%
% Inputs:
%   velocity : airspeed [m/s]
%   altitude : altitude above reference level [m]
%
% Output:
%   M        : Mach number [-]
%
% Equation:
%   M = V / a
%
% where:
%   V = airspeed
%   a = local speed of sound

%% Speed of sound
a = ares_speed_of_sound(altitude);

%% Airspeed magnitude
V = norm(velocity);

%% Mach number
M = V / a;

end