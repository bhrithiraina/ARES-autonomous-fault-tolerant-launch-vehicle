clc;
clear;
close all;

fprintf('ARES TVC ACTUATOR FAULT SIMULATION\n');
fprintf('==================================\n\n');

%% Fault configuration

stuckPitchDeg = -1;

%% Vehicle and initial conditions

vehicle = ares_vehicle_parameters();
x0 = ares_state_definition();

x0(13) = vehicle.mass.initial;

% Initial attitude error
x0(7:9) = [0; deg2rad(2); deg2rad(2)];

% Initial angular rates
x0(10:12) = 0;

%% Controller parameters

targetAttitude = [0; 0; 0];

Kp = [0; 2; 2];
Kd = [0; 1; 1];

throttleCommand = 0.5;

%% Simulation time

tspan = [0 10];

%% Healthy actuator

healthyFault.enabled = false;
healthyFault.type = 'none';
healthyFault.stuckDeflection = [0; 0];

[tHealthy, xHealthy] = ode45( ...
    @(t,x) ares_attitude_closed_loop_rhs( ...
    t, x, vehicle, targetAttitude, ...
    Kp, Kd, throttleCommand, healthyFault), ...
    tspan, x0);

%% Stuck actuator

stuckFault.enabled = true;
stuckFault.type = 'stuck';
stuckFault.stuckDeflection = [deg2rad(stuckPitchDeg); 0];

[tFault, xFault] = ode45( ...
    @(t,x) ares_attitude_closed_loop_rhs( ...
    t, x, vehicle, targetAttitude, ...
    Kp, Kd, throttleCommand, stuckFault), ...
    tspan, x0);

%% Convert angles to degrees

pitchHealthy = rad2deg(xHealthy(:,8));
yawHealthy   = rad2deg(xHealthy(:,9));

pitchFault = rad2deg(xFault(:,8));
yawFault   = rad2deg(xFault(:,9));

%% Display final results

fprintf('HEALTHY ACTUATOR\n');
fprintf('Final pitch: %.4f deg\n', pitchHealthy(end));
fprintf('Final yaw:   %.4f deg\n\n', yawHealthy(end));

fprintf('STUCK ACTUATOR (%+.1f DEG PITCH)\n', stuckPitchDeg);
fprintf('Final pitch: %.4f deg\n', pitchFault(end));
fprintf('Final yaw:   %.4f deg\n\n', yawFault(end));

%% Plot pitch response

figure;

plot(tHealthy, pitchHealthy, 'LineWidth', 1.5);
hold on;
plot(tFault, pitchFault, '--', 'LineWidth', 1.5);

grid on;

xlabel('Time (s)');
ylabel('Pitch Angle (deg)');
title('ARES Pitch Response: Healthy vs Stuck TVC');

legend('Healthy actuator', 'Stuck actuator', ...
    'Location', 'best');

%% Plot yaw response

figure;

plot(tHealthy, yawHealthy, 'LineWidth', 1.5);
hold on;
plot(tFault, yawFault, '--', 'LineWidth', 1.5);

grid on;

xlabel('Time (s)');
ylabel('Yaw Angle (deg)');
title('ARES Yaw Response: Healthy vs Stuck TVC');

legend('Healthy actuator', 'Stuck actuator', ...
    'Location', 'best');

%% Fault divergence analysis

pitchRateFault = rad2deg(xFault(:,11));

%% Fault divergence analysis

pitchRateFault = rad2deg(xFault(:,11));

idxNegative90 = find(pitchFault <= -90, 1, 'first');
idxPositive90 = find(pitchFault >= 90, 1, 'first');

fprintf('\nFAULT DIVERGENCE ANALYSIS\n');

if ~isempty(idxNegative90)

    fprintf('Pitch crossed -90 deg at: %.4f s\n', ...
        tFault(idxNegative90));

    fprintf('Pitch rate at -90 deg: %.4f deg/s\n', ...
        pitchRateFault(idxNegative90));

elseif ~isempty(idxPositive90)

    fprintf('Pitch crossed +90 deg at: %.4f s\n', ...
        tFault(idxPositive90));

    fprintf('Pitch rate at +90 deg: %.4f deg/s\n', ...
        pitchRateFault(idxPositive90));

else

    fprintf('Fault did not cross +/-90 deg.\n');

end

fprintf('Simulation completed.\n');

%% Save simulation results

%% Generate readable result filename

if stuckPitchDeg < 0
    faultName = sprintf('minus%gdeg', abs(stuckPitchDeg));
elseif stuckPitchDeg > 0
    faultName = sprintf('plus%gdeg', stuckPitchDeg);
else
    faultName = 'zeroDeg';
end

resultFile = sprintf( ...
    'results/tvc_actuator_fault_%s_results.mat', ...
    faultName);

save(resultFile, ...
    'tHealthy', 'xHealthy', ...
    'tFault', 'xFault', ...
    'pitchHealthy', 'yawHealthy', ...
    'pitchFault', 'yawFault');

fprintf('Results saved to %s\n', resultFile);