function [F_drag_body, dynamicPressure, dragMagnitude] = ...
    ares_drag(velocity_body, altitude, vehicle)
% ARES_DRAG
%
% Calculates aerodynamic drag acting on the vehicle.
%
% Inputs:
%   velocity_body : body-frame velocity [m/s]
%   altitude      : altitude above reference level [m]
%   vehicle       : ARES vehicle parameter structure
%
% Outputs:
%   F_drag_body   : drag force vector in body frame [N]
%   dynamicPressure : dynamic pressure [Pa]
%   dragMagnitude : drag force magnitude [N]

%% Atmospheric density

rho = ares_atmosphere(altitude);

%% Airspeed

V = norm(velocity_body);

%% Handle zero velocity

if V == 0

    dynamicPressure = 0;
    dragMagnitude = 0;
    F_drag_body = [0; 0; 0];

    return;

end

%% Dynamic pressure

dynamicPressure = 0.5 * rho * V^2;

%% Drag magnitude

Cd = vehicle.aerodynamics.Cd;
A = vehicle.aerodynamics.referenceArea;

dragMagnitude = dynamicPressure * Cd * A;

%% Drag direction

dragDirection = -velocity_body / V;

%% Drag force vector

F_drag_body = dragMagnitude * dragDirection;

end