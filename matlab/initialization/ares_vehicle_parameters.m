function vehicle = ares_vehicle_parameters()
% ARES_VEHICLE_PARAMETERS
% Preliminary reference vehicle parameters for the ARES project.
%
% Project:
% Autonomous Fault-Tolerant Launch Vehicle
%
% Status:
% Preliminary reference configuration
%
% Revision:
% 0.1

%% Constants

vehicle.constants.g0 = 9.80665;       % Standard gravitational acceleration [m/s^2]
vehicle.constants.pi = pi;            % Mathematical constant


%% Mass Properties

vehicle.mass.initial = 20000;         % Initial mass [kg]
vehicle.mass.propellant = 14000;      % Propellant mass [kg]
vehicle.mass.dry = 6000;              % Dry/residual mass [kg]

vehicle.mass.propellantFraction = ...
    vehicle.mass.propellant / vehicle.mass.initial;


%% Geometry

vehicle.geometry.length = 18.0;       % Vehicle length [m]
vehicle.geometry.diameter = 1.8;      % Vehicle diameter [m]
vehicle.geometry.radius = ...
    vehicle.geometry.diameter / 2;    % Vehicle radius [m]



%% Aerodynamic properties

vehicle.aerodynamics.referenceArea = ...
    pi * vehicle.geometry.radius^2;

vehicle.aerodynamics.Cd = 0.5;


%% Center of Gravity

vehicle.cg.x_initial = 10.0;          % Initial CG location [m]


%% Propulsion

vehicle.propulsion.maxThrust = 275e3; % Maximum thrust [N]

vehicle.propulsion.minThrottle = 0.00; % Minimum throttle [0-1]
vehicle.propulsion.maxThrottle = 1.00; % Maximum throttle [0-1]

vehicle.propulsion.thrustDirection = [1; 0; 0];
% Thrust direction expressed in body frame
% [Forward; Right; Down]

vehicle.propulsion.Isp = 300;         % Specific impulse [s]

vehicle.propulsion.exhaustVelocity = ...
    vehicle.propulsion.Isp * vehicle.constants.g0;


%% Propellant Mass Flow

vehicle.propulsion.maxMassFlow = ...
    vehicle.propulsion.maxThrust / ...
    vehicle.propulsion.exhaustVelocity;


%% Approximate Burn Time

vehicle.propulsion.approxBurnTime = ...
    vehicle.mass.propellant / ...
    vehicle.propulsion.maxMassFlow;


%% Thrust-to-Weight Ratio

vehicle.propulsion.initialTWR = ...
    vehicle.propulsion.maxThrust / ...
    (vehicle.mass.initial * vehicle.constants.g0);


%% Thrust Vector Control

vehicle.tvc.maxDeflectionDeg = 5.0;    % Maximum TVC angle [deg]

vehicle.tvc.maxDeflectionRad = ...
    deg2rad(vehicle.tvc.maxDeflectionDeg);


%% Initial Moments of Inertia
%
% Preliminary slender-cylinder approximation.

m = vehicle.mass.initial;
r = vehicle.geometry.radius;
L = vehicle.geometry.length;

vehicle.inertia.Ixx = 0.5 * m * r^2;

vehicle.inertia.Iyy = ...
    (1/12) * m * (3*r^2 + L^2);

vehicle.inertia.Izz = vehicle.inertia.Iyy;


%% Weight

vehicle.mass.initialWeight = ...
    vehicle.mass.initial * vehicle.constants.g0;


%% Initial Net Vertical Acceleration
%
% Simplified calculation:
%
% a = (T - W) / m

vehicle.propulsion.initialNetAcceleration = ...
    (vehicle.propulsion.maxThrust - ...
    vehicle.mass.initialWeight) / ...
    vehicle.mass.initial;


%% Vehicle Identification

vehicle.name = ...
    "ARES Preliminary Reference Vehicle";

vehicle.revision = "0.1";

%% Basic Consistency Checks

assert(vehicle.mass.initial > 0, ...
    'Initial mass must be positive.');

assert(vehicle.mass.propellant > 0, ...
    'Propellant mass must be positive.');

assert(vehicle.mass.propellant < vehicle.mass.initial, ...
    'Propellant mass cannot exceed initial mass.');

assert(vehicle.geometry.length > 0, ...
    'Vehicle length must be positive.');

assert(vehicle.geometry.diameter > 0, ...
    'Vehicle diameter must be positive.');

assert(vehicle.propulsion.maxThrust > 0, ...
    'Maximum thrust must be positive.');

assert(vehicle.propulsion.Isp > 0, ...
    'Specific impulse must be positive.');

assert(vehicle.tvc.maxDeflectionDeg > 0, ...
    'TVC deflection must be positive.');
end