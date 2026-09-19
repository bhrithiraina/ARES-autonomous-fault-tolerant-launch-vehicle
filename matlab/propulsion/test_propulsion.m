%% ARES Propulsion Test
%
% Tests:
% 1. Zero throttle
% 2. 50 percent throttle
% 3. Maximum throttle
% 4. Thrust vector
% 5. Throttle saturation
% 6. Mass flow function
% 7. Approximate propellant burn time

clear;
clc;

%% ARES project root
projectRoot = fileparts(fileparts(fileparts(mfilename('fullpath'))));
addpath(genpath(fullfile(projectRoot,'matlab')));

%% Load vehicle parameters
vehicle = ares_vehicle_parameters();

fprintf('\n');
fprintf('============================================\n');
fprintf('ARES DAY 7 PROPULSION TEST\n');
fprintf('============================================\n');

%% TEST 1: ZERO THROTTLE

commandedThrottle = 0.00;

[thrust, massFlow, actualThrottle] = ...
    ares_thrust_model(commandedThrottle, vehicle);

fprintf('\nTEST 1: ZERO THROTTLE\n');
fprintf('Throttle = %.2f\n', actualThrottle);
fprintf('Thrust = %.2f N\n', thrust);
fprintf('Mass flow = %.4f kg/s\n', massFlow);

%% TEST 2: 50 PERCENT THROTTLE

commandedThrottle = 0.50;

[thrust, massFlow, actualThrottle] = ...
    ares_thrust_model(commandedThrottle, vehicle);

fprintf('\nTEST 2: 50 PERCENT THROTTLE\n');
fprintf('Throttle = %.2f\n', actualThrottle);
fprintf('Thrust = %.2f N\n', thrust);
fprintf('Mass flow = %.4f kg/s\n', massFlow);

%% TEST 3: MAXIMUM THROTTLE

commandedThrottle = 1.00;

[thrust, massFlow, actualThrottle] = ...
    ares_thrust_model(commandedThrottle, vehicle);

fprintf('\nTEST 3: MAXIMUM THROTTLE\n');
fprintf('Throttle = %.2f\n', actualThrottle);
fprintf('Thrust = %.2f N\n', thrust);
fprintf('Mass flow = %.4f kg/s\n', massFlow);

%% TEST 4: THRUST VECTOR

thrustVector = thrust * vehicle.propulsion.thrustDirection;

fprintf('\nTEST 4: THRUST VECTOR\n');
fprintf('Fx = %.2f N\n', thrustVector(1));
fprintf('Fy = %.2f N\n', thrustVector(2));
fprintf('Fz = %.2f N\n', thrustVector(3));

%% TEST 5: THROTTLE SATURATION

commandedThrottle = 1.50;

[thrust, massFlow, actualThrottle] = ...
    ares_thrust_model(commandedThrottle, vehicle);

fprintf('\nTEST 5: THROTTLE SATURATION\n');
fprintf('Commanded throttle = %.2f\n', commandedThrottle);
fprintf('Actual throttle = %.2f\n', actualThrottle);
fprintf('Thrust = %.2f N\n', thrust);

%% TEST 6: MASS FLOW FUNCTION

fprintf('\nTEST 6: MASS FLOW FUNCTION\n');

thrust_test = vehicle.propulsion.maxThrust;

mdot_test = ares_mass_flow(thrust_test, vehicle);

fprintf('Thrust = %.2f N\n', thrust_test);
fprintf('Mass flow = %.4f kg/s\n', mdot_test);

%% TEST 7: PROPELLANT BURN TIME

fprintf('\nTEST 7: PROPELLANT BURN TIME\n');

propellantMass = vehicle.mass.propellant;
maxMassFlow = vehicle.propulsion.maxMassFlow;

burnTime = propellantMass / maxMassFlow;

fprintf('Propellant mass = %.2f kg\n', propellantMass);
fprintf('Maximum mass flow = %.4f kg/s\n', maxMassFlow);
fprintf('Approximate burn time = %.2f s\n', burnTime);

%% Finish

fprintf('\n');
fprintf('============================================\n');
fprintf('DAY 8 TEST COMPLETE\n');
fprintf('============================================\n');