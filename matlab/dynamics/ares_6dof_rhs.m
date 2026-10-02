function dx = ares_6dof_rhs( ...
    x, vehicle, ...
    throttleCommand, ...
    pitchTvcCommand, ...
    yawTvcCommand, ...
    actuatorFault)


%% Default input values

if nargin < 3 || isempty(throttleCommand)
    throttleCommand = 0;
end

if nargin < 4 || isempty(pitchTvcCommand)
    pitchTvcCommand = 0;
end

if nargin < 5 || isempty(yawTvcCommand)
    yawTvcCommand = 0;
end

%% Default actuator fault configuration

if nargin < 6 || isempty(actuatorFault)

    actuatorFault.enabled = false;
    actuatorFault.type = 'none';
    actuatorFault.stuckDeflection = [0; 0];

end
% ARES_6DOF_RHS
%
% Computes the time derivative of the ARES 13-state vector.
%
% State:
%
% x = [x y z u v w phi theta psi p q r m]'
%
% Inputs:
%
% x       : 13x1 state vector
% vehicle : ARES vehicle parameter structure
%
% Output:
%
% dx      : 13x1 state derivative
%
% NOTE:
% External forces include gravity, thrust, and aerodynamic drag.
% Propulsion moments include the TVC-generated thrust moment.

%% Extract states

% Position
pos = x(1:3);

% Body-frame velocity
vel = x(4:6);

% Euler angles
phi   = x(7);
theta = x(8);
psi   = x(9);

% Body angular rates
omega = x(10:12);

u = vel(1);
v = vel(2);
w = vel(3);

p = omega(1);
q = omega(2);
r = omega(3);


%% Vehicle mass and inertia

% Mass is now a dynamic state
m = x(13);

Ixx = vehicle.inertia.Ixx;
Iyy = vehicle.inertia.Iyy;
Izz = vehicle.inertia.Izz;


%% Propulsion
% Throttle command is provided externally by the
% guidance/control system.

[thrust, massFlow, throttle] = ...
    ares_thrust_model(throttleCommand, vehicle);


%% Gravity

g_ned = ares_gravity();

%% Body-to-NED transformation

C_bn = ares_body_to_ned_dcm(phi,theta,psi);

%% Transform gravity from NED to body frame

g_body = C_bn' * g_ned;

%% Gravitational force in body frame

F_gravity_body = m * g_body;



%% TVC actuator model

% Combine pitch and yaw TVC commands
commandedDeflection = [
    pitchTvcCommand;
    yawTvcCommand
    ];

% Calculate actual actuator deflection
[actualDeflection, faultActive] = ...
    ares_tvc_actuator( ...
    commandedDeflection, actuatorFault, vehicle);
%% TVC thrust force and moment

[thrustForce, thrustMoment] = ...
    ares_tvc_force_moment( ...
    thrust, ...
    actualDeflection(1), ...
    actualDeflection(2), ...
    vehicle);

F_thrust_body = thrustForce;

%% Aerodynamics
altitude = -pos(3);

[F_drag_body, dynamicPressure, dragMagnitude] = ...
    ares_drag(vel, altitude, vehicle);

%% External forces
F_body = F_gravity_body + F_thrust_body + F_drag_body;


%% External moments

% No external moments are currently applied.

M_body = thrustMoment;


%% Translational equations
%
% Newton's second law in the body frame:
%
% m * V_dot + omega x (mV) = F
%
% Therefore:
%
% V_dot = F/m - omega x V

V = [u; v; w];

V_dot = F_body/m - cross(omega, V);


%% Rotational equations
%
% Euler's rigid-body equation:
%
% I * omega_dot + omega x (I*omega) = M
%
% Therefore:
%
% omega_dot = I^(-1) *
%             (M - omega x (I*omega))

I = diag([Ixx Iyy Izz]);

omega_dot = I \ ...
    (M_body - cross(omega, I*omega));


%% Euler angle kinematics
%
% Relates body angular velocity [p q r]
% to Euler angle rates [phi_dot theta_dot psi_dot].

T = [
    1, sin(phi)*tan(theta),  cos(phi)*tan(theta);
    0, cos(phi),            -sin(phi);
    0, sin(phi)/cos(theta),  cos(phi)/cos(theta)
];


angle_dot = T * omega;


%% Position kinematics

% Transform body velocity into NED navigation frame.

position_dot = C_bn * V;


%% Mass dynamics

% Vehicle mass decreases as propellant is consumed.

mass_dot = -massFlow;


%% Assemble state derivative

dx = [
    position_dot;
    V_dot;
    angle_dot;
    omega_dot;
    mass_dot
];

end