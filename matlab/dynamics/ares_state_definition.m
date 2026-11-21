
function x = ares_state_definition()
% ARES_STATE_DEFINITION
%
% Defines the 14-state quaternion-based 6-DOF model.
%
% State vector:
% [x y z u v w q0 q1 q2 q3 p q r m]'
%
% Position       : NED frame [m]
% Velocity       : Body frame [m/s]
% Quaternion    : Body-to-NED, scalar first
% Angular rates  : Body frame [rad/s]
% Mass           : [kg]

%% Position

position = [0; 0; 0];

%% Body velocity

velocity = [0; 0; 0];

%% Initial quaternion
% Vertical launch orientation:
% +90 degree rotation about Y-axis.

quaternion = [
    cos(pi/4);
    0;
    sin(pi/4);
    0
    ];

%% Initial angular velocity

angularRate = [0; 0; 0];

%% Initial vehicle mass

vehicle = ares_vehicle_parameters();

mass = vehicle.mass.initial;

%% Assemble 14-state vector

x = [
    position;
    velocity;
    quaternion;
    angularRate;
    mass
    ];

end
