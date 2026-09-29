function x = ares_state_definition()
% ARES_STATE_DEFINITION
% Defines the 13-state representation used by the ARES 6-DOF model.
%
% State vector:
%
% x = [position
%      velocity
%      attitude
%      angular_rate
%      mass]
%
% Position     : [x y z]       [m]
% Velocity     : [u v w]       [m/s]
% Attitude     : [phi theta psi] [rad]
% Angular rate : [p q r]       [rad/s]
% Mass         : m             [kg]

%% Initial position

position = [0; 0; 0];


%% Initial velocity

velocity = [0; 0; 0];


%% Initial attitude

% Temporary vertical-launch attitude.
% A small offset from 90 degrees avoids the Euler-angle singularity.

attitude = [0; deg2rad(89); 0];


%% Initial angular velocity

angularRate = [0; 0; 0];

%% Initial Mass

vehicle = ares_vehicle_parameters;
mass = vehicle.mass.initial;


%% Complete state vector

x = [
    position;
    velocity;
    attitude;
    angularRate;
    mass
    ];

end