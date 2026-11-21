%% ARES ATTITUDE CORRECTION SCENARIO

clc;
clear;
close all;

%% Initialize project

projectRoot = fileparts(fileparts(mfilename('fullpath')));
addpath(genpath(projectRoot));

%% Load vehicle and initial state

vehicle = ares_vehicle_parameters();
x0 = ares_state_definition();

%% Initial attitude disturbance

% Nominal vertical launch orientation
qVertical = x0(7:10);

% Small pitch and yaw disturbances
pitchDisturbance = deg2rad(2);
yawDisturbance = deg2rad(2);

qPitch = [
    cos(pitchDisturbance/2);
    0;
    sin(pitchDisturbance/2);
    0
    ];

qYaw = [
    cos(yawDisturbance/2);
    0;
    0;
    sin(yawDisturbance/2)
    ];

% Apply disturbances relative to nominal orientation
qDisturbance = ares_quaternion_multiply(qPitch, qYaw);

x0(7:10) = ares_quaternion_multiply( ...
    qVertical, qDisturbance);

% Normalize quaternion
x0(7:10) = x0(7:10) / norm(x0(7:10));

% Initial angular rates
x0(11:13) = [0; 0; 0];

%% Controller configuration

% Target is the nominal vertical orientation
targetQuaternion = qVertical;

% PD controller gains
Kp = [0; 2; 2];
Kd = [0; 1; 1];

% Constant throttle command
throttleCommand = 0.5;

%% Simulation settings

tspan = [0 10];

options = odeset( ...
    'RelTol', 1e-8, ...
    'AbsTol', 1e-9);

%% Run closed-loop simulation

[t, x] = ode45( ...
    @(t,x) ares_attitude_closed_loop_rhs( ...
    t, x, vehicle, targetQuaternion, ...
    Kp, Kd, throttleCommand), ...
    tspan, x0, options);

%% Extract attitude error and angular rates

attitudeErrorDeg = zeros(length(t), 3);

% Angular rates: p, q, r
angularRateDeg = rad2deg(x(:, 11:13));

for k = 1:length(t)

    currentQuaternion = x(k, 7:10).';

    attitudeError = ares_quaternion_error( ...
        targetQuaternion, currentQuaternion);

    attitudeErrorDeg(k, :) = rad2deg(attitudeError).';

end

% Extract pitch and yaw error
pitchErrorDeg = attitudeErrorDeg(:, 2);
yawErrorDeg = attitudeErrorDeg(:, 3);

%% Display attitude correction results

fprintf('\nARES QUATERNION ATTITUDE CORRECTION\n');
fprintf('========================================\n');

fprintf('Initial pitch error: %.4f deg\n', pitchErrorDeg(1));
fprintf('Final pitch error:   %.4f deg\n', pitchErrorDeg(end));

fprintf('Initial yaw error:   %.4f deg\n', yawErrorDeg(1));
fprintf('Final yaw error:     %.4f deg\n', yawErrorDeg(end));

fprintf('\nFinal angular rates:\n');
fprintf('Roll rate:  %.4f deg/s\n', angularRateDeg(end,1));
fprintf('Pitch rate: %.4f deg/s\n', angularRateDeg(end,2));
fprintf('Yaw rate:   %.4f deg/s\n', angularRateDeg(end,3));

%% Plot attitude error response

figure;

subplot(2,1,1);
plot(t, pitchErrorDeg, 'LineWidth', 1.5);
hold on;
yline(0, '--');
grid on;
xlabel('Time (s)');
ylabel('Pitch Error (deg)');
title('ARES Pitch Attitude Error');

subplot(2,1,2);
plot(t, yawErrorDeg, 'LineWidth', 1.5);
hold on;
yline(0, '--');
grid on;
xlabel('Time (s)');
ylabel('Yaw Error (deg)');
title('ARES Yaw Attitude Error');

%% Plot angular rates

figure;

subplot(2,1,1);
plot(t, angularRateDeg(:,2), 'LineWidth', 1.5);
grid on;
xlabel('Time (s)');
ylabel('Pitch Rate (deg/s)');
title('ARES Pitch Angular Rate');

subplot(2,1,2);
plot(t, angularRateDeg(:,3), 'LineWidth', 1.5);
grid on;
xlabel('Time (s)');
ylabel('Yaw Rate (deg/s)');
title('ARES Yaw Angular Rate');