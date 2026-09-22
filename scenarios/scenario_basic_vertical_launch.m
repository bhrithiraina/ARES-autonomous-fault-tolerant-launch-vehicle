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

%% Time integration

for k = 1:length(time)-1

    % Calculate state derivative
    dx = ares_6dof_rhs(x, vehicle);

    % Forward Euler integration
    x = x + dx * dt;

    % Store updated state
    X(:,k+1) = x;

end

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