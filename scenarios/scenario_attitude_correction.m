
%% ARES ATTITUDE CORRECTION SCENARIO
%
% Simulates closed-loop pitch and yaw attitude correction
% using the PD controller and 6DOF vehicle dynamics.

clc;
clear;
close all;

%% Add project folders to MATLAB path
projectRoot = fileparts(fileparts(mfilename('fullpath')));
addpath(genpath(projectRoot));

%% Load vehicle and initial state
vehicle = ares_vehicle_parameters();
x0 = ares_state_definition();

%% Initial attitude disturbance
% State: [x y z u v w phi theta psi p q r m]'

x0(7) = 0;                  % Roll (rad)
x0(8) = deg2rad(2);          % Pitch (rad)
x0(9) = deg2rad(2);          % Yaw (rad)

% Initial angular rates
x0(10:12) = [0; 0; 0];

%% Controller configuration
targetAttitude = [0; 0; 0];

Kp = [0; 2; 2];
Kd = [0; 1; 1];

throttleCommand = 0.5;

%% Simulation settings
tspan = [0 10];

options = odeset( ...
    'RelTol', 1e-8, ...
    'AbsTol', 1e-9);

%% Run closed-loop simulation
[t, x] = ode45( ...
    @(t,x) ares_attitude_closed_loop_rhs( ...
    t, x, vehicle, targetAttitude, ...
    Kp, Kd, throttleCommand), ...
    tspan, x0, options);

%% Extract attitude and angular rates
attitudeDeg = rad2deg(x(:,7:9));
angularRateDeg = rad2deg(x(:,10:12));

%% Display final attitude
fprintf('\nARES ATTITUDE CORRECTION RESULTS\n');
fprintf('========================================\n');

fprintf('Initial pitch: %.4f deg\n', attitudeDeg(1,2));
fprintf('Final pitch:   %.4f deg\n', attitudeDeg(end,2));

fprintf('Initial yaw:   %.4f deg\n', attitudeDeg(1,3));
fprintf('Final yaw:     %.4f deg\n', attitudeDeg(end,3));

%% Plot pitch and yaw response
figure;

subplot(2,1,1);
plot(t, attitudeDeg(:,2), 'LineWidth', 1.5);
hold on;
yline(0, '--');
grid on;
xlabel('Time (s)');
ylabel('Pitch (deg)');
title('ARES Pitch Attitude Response');

subplot(2,1,2);
plot(t, attitudeDeg(:,3), 'LineWidth', 1.5);
hold on;
yline(0, '--');
grid on;
xlabel('Time (s)');
ylabel('Yaw (deg)');
title('ARES Yaw Attitude Response');

%% Plot angular rates
figure;

subplot(2,1,1);
plot(t, angularRateDeg(:,2), 'LineWidth', 1.5);
grid on;
xlabel('Time (s)');
ylabel('Pitch Rate (deg/s)');
title('Pitch Angular Rate');

subplot(2,1,2);
plot(t, angularRateDeg(:,3), 'LineWidth', 1.5);
grid on;
xlabel('Time (s)');
ylabel('Yaw Rate (deg/s)');
title('Yaw Angular Rate');


%% Attitude controller performance analysis

targetPitch = rad2deg(targetAttitude(2));
targetYaw = rad2deg(targetAttitude(3));

pitchError = attitudeDeg(:,2) - targetPitch;
yawError = attitudeDeg(:,3) - targetYaw;

tolerance = 0.05;  % Settling band in degrees


% Overshoot beyond the target
pitchOvershoot = max(0, -min( ...
    sign(pitchError(1)) * pitchError));

yawOvershoot = max(0, -min( ...
    sign(yawError(1)) * yawError));

% Overshoot as a percentage of initial error
pitchOvershootPercent = ...
    100 * pitchOvershoot / abs(pitchError(1));

yawOvershootPercent = ...
    100 * yawOvershoot / abs(yawError(1));

% Settling time: first point after which error
% remains inside the tolerance band
pitchSettlingTime = NaN;
yawSettlingTime = NaN;

for k = 1:length(t)
    if all(abs(pitchError(k:end)) <= tolerance)
        pitchSettlingTime = t(k);
        break;
    end
end

for k = 1:length(t)
    if all(abs(yawError(k:end)) <= tolerance)
        yawSettlingTime = t(k);
        break;
    end
end

%% Display performance
fprintf('\nATTITUDE CONTROLLER PERFORMANCE\n');
fprintf('========================================\n');

fprintf('Pitch overshoot: %.4f deg\n', pitchOvershoot);
fprintf('Yaw overshoot:   %.4f deg\n', yawOvershoot);

fprintf('Pitch settling time: %.4f s\n', pitchSettlingTime);
fprintf('Yaw settling time:   %.4f s\n', yawSettlingTime);

fprintf('Final pitch error: %.6f deg\n', pitchError(end));
fprintf('Final yaw error:   %.6f deg\n', yawError(end));

fprintf('Pitch overshoot: %.4f%%\n', pitchOvershootPercent);
fprintf('Yaw overshoot:   %.4f%%\n', yawOvershootPercent);