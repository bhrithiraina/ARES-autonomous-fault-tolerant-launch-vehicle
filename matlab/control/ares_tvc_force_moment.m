function [thrustForce, thrustMoment, thrustDirection] = ...
    ares_tvc_force_moment( ...
    thrust, pitchCommand, yawCommand, vehicle)

% ARES_TVC_FORCE_MOMENT
%
% Calculates thrust force and the resulting TVC moment
% about the vehicle center of gravity.
%
% Inputs:
%   thrust       : thrust magnitude [N]
%   pitchCommand : TVC pitch command [rad]
%   yawCommand   : TVC yaw command [rad]
%   vehicle      : ARES vehicle parameter structure
%
% Outputs:
%   thrustForce     : thrust force in body frame [N]
%   thrustMoment    : thrust moment about CG [N*m]
%   thrustDirection : unit thrust direction

%% Thrust direction

thrustDirection = ...
    ares_tvc_direction( ...
    pitchCommand, ...
    yawCommand, ...
    vehicle);

%% Thrust force

thrustForce = ...
    thrust * thrustDirection;

%% Engine location relative to CG

engineX = ...
    -vehicle.cg.x_initial;

r_thrust = [
    engineX;
    0;
    0
    ];

%% Thrust moment about CG

thrustMoment = ...
    cross(r_thrust, thrustForce);

end