function Cd = ares_drag_coefficient(M)
% ARES_DRAG_COEFFICIENT
%
% Preliminary Mach-dependent drag coefficient model.
%
% Input:
%   M  : Mach number [-]
%
% Output:
%   Cd : drag coefficient [-]
%
% NOTE:
% This is a simplified engineering approximation.
% It is not CFD or wind-tunnel data.

if M < 0.8

    % Subsonic region
    Cd = 0.50;

elseif M < 1.2

    % Transonic drag rise
    Cd = 0.50 + ...
        (0.70 - 0.50) * ...
        (M - 0.8) / (1.2 - 0.8);

elseif M < 2.0

    % Supersonic drag reduction
    Cd = 0.70 + ...
        (0.55 - 0.70) * ...
        (M - 1.2) / (2.0 - 1.2);

else

    % Higher supersonic region
    Cd = 0.55;

end

end