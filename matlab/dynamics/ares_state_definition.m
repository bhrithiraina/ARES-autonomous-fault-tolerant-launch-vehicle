function x = ares_state_definition()
% ARES_STATE_DEFINITION
% Defines the 12-state representation used by the ARES 6-DOF model.
%
% State vector:
%
% x = [position
%      velocity
%      attitude
%      angular_rate]
%
% Position     : [x y z]       [m]
% Velocity     : [u v w]       [m/s]
% Attitude     : [phi theta psi] [rad]
% Angular rate : [p q r]       [rad/s]

%% Initial position

position = [0; 0; 0];


%% Initial velocity

velocity = [0; 0; 0];


%% Initial attitude

attitude = [0; 0; 0];


%% Initial angular velocity

angularRate = [0; 0; 0];


%% Complete state vector

x = [
    position;
    velocity;
    attitude;
    angularRate
    ];

end