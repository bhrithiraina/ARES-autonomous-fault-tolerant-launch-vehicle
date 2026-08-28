%% ARES Propulsion Test
%
% Day 7:
% Basic thrust and mass-flow model

clear;
clc;


%% ARES project root

projectRoot = ...
    fileparts(fileparts(fileparts(mfilename('fullpath'))));

addpath(genpath(fullfile(projectRoot,'matlab')));


%% Load vehicle parameters

vehicle = ares_vehicle_parameters();


%% Header

fprintf('\n');
fprintf('============================================\n');
fprintf('ARES DAY 7 PROPULSION TEST\n');
fprintf('============================================\n');


%% TEST 1
% Zero throttle

propulsion = ...
    ares_thrust_model(0,vehicle);

fprintf('\nTEST 1: ZERO THROTTLE\n');

fprintf('Throttle = %.2f\n', ...
    propulsion.throttle);

fprintf('Thrust = %.2f N\n', ...
    propulsion.thrustMagnitude);

fprintf('Mass flow = %.4f kg/s\n', ...
    propulsion.massFlowRate);


%% TEST 2
% 50 percent throttle

propulsion = ...
    ares_thrust_model(0.5,vehicle);

fprintf('\nTEST 2: 50 PERCENT THROTTLE\n');

fprintf('Throttle = %.2f\n', ...
    propulsion.throttle);

fprintf('Thrust = %.2f N\n', ...
    propulsion.thrustMagnitude);

fprintf('Mass flow = %.4f kg/s\n', ...
    propulsion.massFlowRate);


%% TEST 3
% Maximum throttle

propulsion = ...
    ares_thrust_model(1.0,vehicle);

fprintf('\nTEST 3: MAXIMUM THROTTLE\n');

fprintf('Throttle = %.2f\n', ...
    propulsion.throttle);

fprintf('Thrust = %.2f N\n', ...
    propulsion.thrustMagnitude);

fprintf('Mass flow = %.4f kg/s\n', ...
    propulsion.massFlowRate);


%% TEST 4
% Thrust direction

fprintf('\nTEST 4: THRUST VECTOR\n');

fprintf('Fx = %.2f N\n', ...
    propulsion.thrustVector(1));

fprintf('Fy = %.2f N\n', ...
    propulsion.thrustVector(2));

fprintf('Fz = %.2f N\n', ...
    propulsion.thrustVector(3));


%% TEST 5
% Throttle saturation

propulsion = ...
    ares_thrust_model(1.5,vehicle);

fprintf('\nTEST 5: THROTTLE SATURATION\n');

fprintf('Commanded throttle = 1.50\n');

fprintf('Actual throttle = %.2f\n', ...
    propulsion.throttle);

fprintf('Thrust = %.2f N\n', ...
    propulsion.thrustMagnitude);


%% Finish

fprintf('\n');
fprintf('============================================\n');
fprintf('DAY 7 TEST COMPLETE\n');
fprintf('============================================\n');