function a = ares_speed_of_sound(altitude)
% ARES_SPEED_OF_SOUND
%
% Calculates the local speed of sound from atmospheric temperature.
%
% Input:
%   altitude : altitude above reference level [m]
%
% Output:
%   a        : speed of sound [m/s]
%
% Equation:
%   a = sqrt(gamma * R * T)
%
% where:
%   gamma = ratio of specific heats for air
%   R     = specific gas constant for air
%   T     = atmospheric temperature [K]

%% Atmospheric constants

gamma = 1.4;
R = 287.05;

%% Atmospheric temperature

T = ares_temperature(altitude);

%% Speed of sound

a = sqrt(gamma * R * T);

end