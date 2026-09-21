%% ARES MASS DEPLETION TEST
%
% Demonstrates dynamic vehicle mass reduction
% during a constant-throttle burn.

clear;
clc;

%% ARES project root
projectRoot = fileparts(fileparts(fileparts(mfilename('fullpath'))));
addpath(genpath(fullfile(projectRoot,'matlab')));

%% Load vehicle parameters
vehicle = ares_vehicle_parameters();

%% Simulation settings
dt = 1;                  % Time step [s]
simulationTime = 20;     % Simulation duration [s]
throttleCommand = 1.0;   % 100 percent throttle

%% Initial mass
mass = vehicle.mass.initial;

%% Header
fprintf('\n');
fprintf('============================================\n');
fprintf('ARES MASS DEPLETION TEST\n');
fprintf('============================================\n');

%% Time loop
for t = 0:dt:simulationTime

    %% Calculate thrust and mass flow
    [thrust, massFlow, throttle] = ...
        ares_thrust_model(throttleCommand, vehicle);

    %% Display current state
    fprintf('Time = %3.0f s | Mass = %10.2f kg | ', ...
        t, mass);

    fprintf('Thrust = %10.2f N | Mass Flow = %.4f kg/s\n', ...
        thrust, massFlow);

    %% Update mass for next time step
    mass = ares_update_mass( ...
        mass, massFlow, dt, vehicle.mass.dry);

end

%% Final message
fprintf('\n');
fprintf('============================================\n');
fprintf('MASS DEPLETION TEST COMPLETE\n');
fprintf('============================================\n');