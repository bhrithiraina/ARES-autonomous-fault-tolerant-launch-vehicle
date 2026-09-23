function a = ares_speed_of_sound(altitude)
% ARES_SPEED_OF_SOUND
%
% Returns the preliminary speed of sound used by the ARES
% aerodynamic model.
%
% Input:
%   altitude : altitude above reference level [m]
%
% Output:
%   a        : speed of sound [m/s]
%
% NOTE:
% This is a preliminary Level-1 model using a constant
% reference speed of sound.
% A future atmosphere model will calculate temperature
% and speed of sound as functions of altitude.

a = 340.3;

end