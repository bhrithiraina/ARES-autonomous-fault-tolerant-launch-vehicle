
function dx = ares_6dof_rhs( ...
    x, vehicle, ...
    throttleCommand, ...
    pitchTvcCommand, ...
    yawTvcCommand, ...
    actuatorFault)

% ARES_6DOF_RHS
%
% Computes the time derivative of the ARES 14-state
% quaternion-based 6-DOF model.
%
% State:
% x = [x y z u v w q0 q1 q2 q3 p q r m]'
%
% Frames:
% Body = X forward, Y right, Z down
% NED  = North, East, Down
%
% External forces:
% Gravity, thrust and aerodynamic drag.
%
% External moments:
% TVC-generated thrust moment.

%% Validate state

if numel(x) ~= 14
    error('ARES requires a 14-element state vector.');
end

x = x(:);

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

%% Extract states

% Position in NED frame
pos = x(1:3);

% Velocity in body frame
vel = x(4:6);

% Scalar-first quaternion
quaternion = x(7:10);

% Body angular rates
omega = x(11:13);

p = omega(1);
q = omega(2);
r = omega(3);

% Vehicle mass
m = x(14);

%% Vehicle inertia

Ixx = vehicle.inertia.Ixx;
Iyy = vehicle.inertia.Iyy;
Izz = vehicle.inertia.Izz;

%% Propulsion

[thrust, massFlow, throttle] = ...
    ares_thrust_model(throttleCommand, vehicle);

%% Gravity

g_ned = ares_gravity();

%% Body-to-NED transformation

C_bn = ares_body_to_ned_dcm(quaternion);

%% Transform gravity into body frame

g_body = C_bn' * g_ned;

F_gravity_body = m * g_body;

%% TVC actuator model

commandedDeflection = [
    pitchTvcCommand;
    yawTvcCommand
];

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

M_body = thrustMoment;

%% Translational equations

% V_dot = F/m - omega x V

V = vel;

V_dot = F_body/m - cross(omega, V);

%% Rotational equations

% I*omega_dot + omega x (I*omega) = M

I = diag([Ixx Iyy Izz]);

omega_dot = I \ ...
    (M_body - cross(omega, I*omega));

%% Quaternion kinematics

% Scalar-first Hamilton quaternion.
% Quaternion represents body-to-NED orientation.

q0 = quaternion(1);
q1 = quaternion(2);
q2 = quaternion(3);
q3 = quaternion(4);

quaternion_dot = 0.5 * [
    -q1*p - q2*q - q3*r;
     q0*p - q3*q + q2*r;
     q0*q + q3*p - q1*r;
     q0*r - q2*p + q1*q
];

%% Position kinematics

% Transform body velocity into NED frame.

position_dot = C_bn * V;

%% Mass dynamics

mass_dot = -massFlow;

%% Assemble 14-state derivative

dx = [
    position_dot;
    V_dot;
    quaternion_dot;
    omega_dot;
    mass_dot
];

end
