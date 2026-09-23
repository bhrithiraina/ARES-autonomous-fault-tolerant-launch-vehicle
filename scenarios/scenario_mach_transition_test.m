%% ARES MACH TRANSITION TEST
%
% Validates the integrated aerodynamic model across
% subsonic, transonic, and supersonic flight conditions.
%
% This is NOT a flight trajectory simulation.
% It is an aerodynamic model validation scenario.

clear;
clc;
close all;

%% Vehicle parameters
vehicle = ares_vehicle_parameters();

%% Test velocities
% These correspond approximately to:
% M = 0.5, 0.8, 1.0, 1.2, 1.5, 2.0

speedOfSound = ares_speed_of_sound(0);

machTargets = [0.5 0.8 1.0 1.2 1.5 2.0];

testSpeeds = machTargets * speedOfSound;

%% Preallocate results
machResults = zeros(size(testSpeeds));
cdResults = zeros(size(testSpeeds));
dynamicPressureResults = zeros(size(testSpeeds));
dragResults = zeros(size(testSpeeds));

%% Run aerodynamic tests
for k = 1:length(testSpeeds)

    V = testSpeeds(k);

    velocityBody = [V; 0; 0];

    [~, q, D, M, Cd] = ...
        ares_drag(velocityBody, 0, vehicle);

    machResults(k) = M;
    cdResults(k) = Cd;
    dynamicPressureResults(k) = q;
    dragResults(k) = D;

end

%% Display results
fprintf('\n');
fprintf('============================================\n');
fprintf('ARES MACH TRANSITION TEST\n');
fprintf('============================================\n');

fprintf('Speed of sound = %.2f m/s\n', speedOfSound);
fprintf('\n');

fprintf(' Mach     Velocity       Cd       q [Pa]       Drag [N]\n');
fprintf('--------------------------------------------------------\n');

for k = 1:length(testSpeeds)

    fprintf(' %.2f     %8.2f     %.4f    %9.2f    %10.2f\n', ...
        machResults(k), ...
        testSpeeds(k), ...
        cdResults(k), ...
        dynamicPressureResults(k), ...
        dragResults(k));

end

fprintf('============================================\n');

%% Plot Cd versus Mach
figure;

plot(machResults, cdResults, 'o-');

xlabel('Mach Number [-]');
ylabel('Drag Coefficient [-]');
title('ARES Mach-Dependent Drag Coefficient');
grid on;

%% Plot drag versus Mach
figure;

plot(machResults, dragResults, 'o-');

xlabel('Mach Number [-]');
ylabel('Drag Force [N]');
title('ARES Drag Force versus Mach Number');
grid on;