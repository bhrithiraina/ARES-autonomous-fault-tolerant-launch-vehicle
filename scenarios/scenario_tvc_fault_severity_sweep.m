clc;
clear;
close all;

fprintf('ARES TVC FAULT SEVERITY SWEEP\n');
fprintf('============================\n\n');

%% Fault magnitudes to test

faultMagnitudesDeg = [-3 -2 -1 0 1 2 3];


%% Preallocate result storage

numCases = numel(faultMagnitudesDeg);

divergenceTime = nan(numCases, 1);
divergenceRate = nan(numCases, 1);
finalPitch = nan(numCases, 1);
finalYaw = nan(numCases, 1);

%% Vehicle and simulation setup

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

%% Run fault severity sweep

for i = 1:numCases

    stuckPitchDeg = faultMagnitudesDeg(i);

    %% Configure actuator fault

    stuckFault.enabled = true;
    stuckFault.type = 'stuck';
    stuckFault.stuckDeflection = [ ...
        deg2rad(stuckPitchDeg); ...
        0];

    %% Run simulation

    [tFault, xFault] = ode45( ...
        @(t,x) ares_attitude_closed_loop_rhs( ...
        t, x, vehicle, targetAttitude, ...
        Kp, Kd, throttleCommand, stuckFault), ...
        tspan, x0);

    %% Convert results to degrees

    pitchFault = rad2deg(xFault(:,8));
    yawFault = rad2deg(xFault(:,9));
    pitchRateFault = rad2deg(xFault(:,11));

    %% Detect pitch divergence

    idxNegative90 = find(pitchFault <= -90, 1, 'first');
    idxPositive90 = find(pitchFault >= 90, 1, 'first');

    if ~isempty(idxNegative90)

        divergenceTime(i) = tFault(idxNegative90);
        divergenceRate(i) = pitchRateFault(idxNegative90);

    elseif ~isempty(idxPositive90)

        divergenceTime(i) = tFault(idxPositive90);
        divergenceRate(i) = pitchRateFault(idxPositive90);

    end

    %% Store final attitude

    finalPitch(i) = pitchFault(end);
    finalYaw(i) = yawFault(end);

end

%% Display fault severity results

resultsTable = table( ...
    faultMagnitudesDeg(:), ...
    divergenceTime, ...
    divergenceRate, ...
    finalPitch, ...
    finalYaw, ...
    'VariableNames', { ...
    'FaultMagnitudeDeg', ...
    'DivergenceTime_s', ...
    'DivergenceRate_deg_s', ...
    'FinalPitch_deg', ...
    'FinalYaw_deg'});

disp(resultsTable);

%% Plot divergence time vs fault magnitude

figure;

plot(faultMagnitudesDeg, divergenceTime, ...
    'o-', 'LineWidth', 1.5);

grid on;

xlabel('TVC Stuck Deflection (deg)');
ylabel('Time to ±90° Pitch (s)');
title('ARES TVC Fault Severity vs Divergence Time');

%% Plot divergence rate vs fault magnitude

figure;

plot(faultMagnitudesDeg, divergenceRate, ...
    'o-', 'LineWidth', 1.5);

grid on;

xlabel('TVC Stuck Deflection (deg)');
ylabel('Pitch Rate at ±90° (deg/s)');
title('ARES TVC Fault Severity vs Divergence Rate');

%% Save fault severity results

save('results/tvc_fault_severity_sweep_results.mat', ...
    'faultMagnitudesDeg', ...
    'divergenceTime', ...
    'divergenceRate', ...
    'finalPitch', ...
    'finalYaw', ...
    'resultsTable');

fprintf('\nFault severity results saved.\n');