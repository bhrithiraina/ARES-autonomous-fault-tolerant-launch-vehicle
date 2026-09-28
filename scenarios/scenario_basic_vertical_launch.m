%% ARES BASIC VERTICAL LAUNCH SCENARIO
%
% Simulates a basic vertical launch using:
% - 6-DOF rigid-body dynamics
% - constant maximum throttle
% - gravity
% - propellant mass depletion
%
% This is an initial physics validation scenario.
% Aerodynamics, guidance, control and faults are not included yet.

clear;
clc;
close all;

%% Initialize vehicle

vehicle = ares_vehicle_parameters();

%% Initial state

x = ares_state_definition();

% Vertical launch orientation
x(8) = deg2rad(90);

%% Simulation settings

dt = 0.1;              % Simulation time step [s]
tFinal = 30;            % Simulation duration [s]

time = 0:dt:tFinal;

%% Preallocate state history

X = zeros(length(x), length(time));

%% Store initial state

X(:,1) = x;

dynamicPressure = zeros(size(time));
dragMagnitude = zeros(size(time));
airDensity = zeros(size(time));
machNumber = zeros(size(time));
dragCoefficient = zeros(size(time));
%% Time integration

for k = 1:length(time)-1
    
    throttleCommand = 1.0;
    dx = ares_6dof_rhs(x, vehicle, throttleCommand);

    x = x + dx * dt;

    X(:,k+1) = x;

    altitude = -x(3);
    velocity_body = x(4:6);

    [~, q, D, M, Cd] = ares_drag( ...
        velocity_body, altitude, vehicle);

    rho = ares_atmosphere(altitude);

    dynamicPressure(k+1) = q;
    dragMagnitude(k+1) = D;
    airDensity(k+1) = rho;
    machNumber(k+1) = M;
    dragCoefficient(k+1) = Cd;

end

maxMach = max(machNumber);
maxDynamicPressure = max(dynamicPressure);
maxDrag = max(dragMagnitude);

fprintf('Maximum Mach           = %.4f\n', maxMach);
fprintf('Maximum dynamic pressure = %.2f Pa\n', ...
    maxDynamicPressure);
fprintf('Maximum drag           = %.2f N\n', maxDrag);
fprintf('Maximum Cd             = %.4f\n', ...
    max(dragCoefficient));

%% Extract states

position = X(1:3,:);
velocity = X(4:6,:);
attitude = X(7:9,:);
angularRate = X(10:12,:);
mass = X(13,:);

%% Display final state

fprintf('\n============================================\n');
fprintf('ARES BASIC VERTICAL LAUNCH SIMULATION\n');
fprintf('============================================\n');

fprintf('Final time       = %.1f s\n', time(end));
fprintf('Final mass       = %.2f kg\n', mass(end));
fprintf('Final body X vel = %.2f m/s\n', velocity(1,end));
fprintf('Final body Z vel = %.2f m/s\n', velocity(3,end));

fprintf('============================================\n');

%% Plot results

figure;

plot(time, -position(3,:));
xlabel('Time [s]');
ylabel('Altitude [m]');
title('ARES Altitude');
grid on;

figure;

plot(time, velocity(1,:));
xlabel('Time [s]');
ylabel('Body X Velocity [m/s]');
title('ARES Velocity');
grid on;

figure;

plot(time, mass);
xlabel('Time [s]');
ylabel('Mass [kg]');
title('ARES Vehicle Mass');
grid on;

figure;
plot(time, dynamicPressure);
xlabel('Time [s]');
ylabel('Dynamic Pressure [Pa]');
title('ARES Dynamic Pressure');
grid on;

figure;
plot(time, dragMagnitude);
xlabel('Time [s]');
ylabel('Drag Force [N]');
title('ARES Aerodynamic Drag');
grid on;

figure;
plot(time, airDensity);
xlabel('Time [s]');
ylabel('Air Density [kg/m^3');
title('ARES Atmospheric Density');
grid on;

figure;
plot(time, machNumber);
xlabel('Time [s]');
ylabel('Mach Number [-]');
title('ARES Mach Number');
grid on;

figure;
plot(time, dragCoefficient);
xlabel('Time [s]');
ylabel('Drag Coefficient [-]');
title('ARES Drag Coefficient');
grid on;