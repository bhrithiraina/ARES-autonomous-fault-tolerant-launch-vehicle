function C_bn = ares_body_to_ned_dcm(phi, theta, psi)
% ARES_BODY_TO_NED_DCM
%
% Computes the direction cosine matrix that transforms
% a vector from the rocket body frame to the NED
% navigation frame.
%
% Convention:
%
% Navigation frame:
%   N = North
%   E = East
%   D = Down
%
% Body frame:
%   Xb = forward
%   Yb = right
%   Zb = down
%
% Euler angle sequence:
%   3-2-1 (yaw-pitch-roll)
%
% Inputs:
%   phi   = roll angle  [rad]
%   theta = pitch angle [rad]
%   psi   = yaw angle   [rad]
%
% Output:
%   C_bn = body-to-NED direction cosine matrix

%% Trigonometric terms

cphi = cos(phi);
sphi = sin(phi);

ctheta = cos(theta);
stheta = sin(theta);

cpsi = cos(psi);
spsi = sin(psi);


%% Body-to-NED DCM

C_bn = [
    ctheta*cpsi, ...
    sphi*stheta*cpsi - cphi*spsi, ...
    cphi*stheta*cpsi + sphi*spsi;

    ctheta*spsi, ...
    sphi*stheta*spsi + cphi*cpsi, ...
    cphi*stheta*spsi - sphi*cpsi;

    -stheta, ...
    sphi*ctheta, ...
    cphi*ctheta
    ];

end