function g_ned = ares_gravity()
% ARES_GRAVITY
%
% Returns the gravitational acceleration vector
% expressed in the NED navigation frame.
%
% NED convention:
%   North = +X
%   East  = +Y
%   Down  = +Z
%
% Therefore gravity acts in the +Z direction.
%
% Output:
%   g_ned = gravitational acceleration [m/s^2]

%% Standard gravitational acceleration

g = 9.80665;


%% Gravity vector in NED

g_ned = [
    0;
    0;
    g
    ];

end