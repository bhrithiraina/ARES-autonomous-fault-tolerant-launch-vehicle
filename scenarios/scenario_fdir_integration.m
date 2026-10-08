clc;
clear;
close all;

fprintf('ARES FDIR INTEGRATION SCENARIO\n');
fprintf('=============================\n\n');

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

%% Fault configuration

stuckPitchDeg = 3;

stuckFault.enabled = true;
stuckFault.type = 'stuck';
stuckFault.stuckDeflection = [
    deg2rad(stuckPitchDeg);
    0
];

%% Run faulty closed-loop simulation

[tFault, xFault] = ode45( ...
    @(t,x) ares_attitude_closed_loop_rhs( ...
    t, x, vehicle, targetAttitude, ...
    Kp, Kd, throttleCommand, stuckFault), ...
    tspan, x0);

%% Convert attitude and rate to degrees

pitchFault = rad2deg(xFault(:,8));
pitchRateFault = rad2deg(xFault(:,11));

%% Detect pitch divergence

idxNegative90 = find(pitchFault <= -90, 1, 'first');
idxPositive90 = find(pitchFault >= 90, 1, 'first');

divergenceTime = NaN;
divergenceRate = NaN;

if ~isempty(idxNegative90)

    divergenceTime = tFault(idxNegative90);
    divergenceRate = pitchRateFault(idxNegative90);

elseif ~isempty(idxPositive90)

    divergenceTime = tFault(idxPositive90);
    divergenceRate = pitchRateFault(idxPositive90);

end

%% Run FDIR pipeline

[faultDetected, faultType] = ...
    ares_fdir_pipeline( ...
    divergenceTime, divergenceRate);

%% Run recovery decision

actualPitchDeflection = ...
    stuckFault.stuckDeflection(1);

normalYawCommand = 0;

[recoveryMode, recoveryPitchCommand, ...
    recoveryYawCommand] = ...
    ares_fault_recovery( ...
    faultDetected, ...
    faultType, ...
    actualPitchDeflection, ...
    normalYawCommand);

%% Display FDIR results

fprintf('FAULT CONFIGURATION\n');
fprintf('Stuck pitch deflection: %+.1f deg\n\n', ...
    stuckPitchDeg);

fprintf('DIVERGENCE ANALYSIS\n');

if isnan(divergenceTime)

    fprintf('No pitch divergence detected.\n\n');

else

    fprintf('Divergence time: %.4f s\n', ...
        divergenceTime);

    fprintf('Divergence rate: %.4f deg/s\n\n', ...
        divergenceRate);

end

fprintf('FDIR RESULT\n');
fprintf('Fault detected: %d\n', faultDetected);
fprintf('Fault type: %s\n', faultType);
fprintf('Recovery mode: %s\n', recoveryMode);
fprintf('Recovery pitch command: %.4f deg\n', ...
    rad2deg(recoveryPitchCommand));
fprintf('Recovery yaw command: %.4f deg\n', ...
    rad2deg(recoveryYawCommand));

%% Plot pitch response

figure;

plot(tFault, pitchFault, ...
    'LineWidth', 1.5);

grid on;

xlabel('Time (s)');
ylabel('Pitch Angle (deg)');
title('ARES FDIR Integration: Pitch Response');

%% Save integration results

save('results/fdir_integration_results.mat', ...
    'tFault', ...
    'xFault', ...
    'divergenceTime', ...
    'divergenceRate', ...
    'faultDetected', ...
    'faultType', ...
    'recoveryMode', ...
    'recoveryPitchCommand', ...
    'recoveryYawCommand');

fprintf('\nFDIR integration results saved.\n');