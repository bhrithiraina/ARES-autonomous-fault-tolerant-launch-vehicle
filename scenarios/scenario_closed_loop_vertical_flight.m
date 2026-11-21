
%% ARES CLOSED-LOOP VERTICAL FLIGHT
clear;
clc;
close all;

%% Vehicle parameters
vehicle = ares_vehicle_parameters();

%% Initial state
x0 = ares_state_definition();

%% Mission target
targetAltitude = 100;      % [m]
targetVelocity = 0;        % [m/s]

%% Guidance gains
altitudeGain = 0.02;       % [1/s^2]
velocityGain = 0.20;       % [1/s]

%% Simulation time
tspan = [0 30];

%% Closed-loop simulation
[t, x] = ode45( ...
    @(t,x) ares_closed_loop_rhs( ...
        t, x, vehicle, ...
        targetAltitude, targetVelocity, ...
        altitudeGain, velocityGain), ...
    tspan, x0);

%% Extract flight data
altitude = zeros(size(t));
verticalVelocity = zeros(size(t));
throttle = zeros(size(t));

for k = 1:length(t)

    C_bn = ares_body_to_ned_dcm(x(k,7:10).');

    velocity_body = x(k,4:6).';
    velocity_ned = C_bn * velocity_body;

    altitude(k) = -x(k,3);
    verticalVelocity(k) = -velocity_ned(3);

    %% Recalculate throttle for plotting
    accelerationCommand = ares_guidance_acceleration( ...
        altitude(k), ...
        verticalVelocity(k), ...
        targetAltitude, ...
        targetVelocity, ...
        altitudeGain, ...
        velocityGain);

    [~, ~, dragMagnitude] = ares_drag( ...
        velocity_body, altitude(k), vehicle);

    throttle(k) = ares_acceleration_to_throttle_drag( ...
        accelerationCommand, ...
        x(k,14), ...
        vehicle.constants.g0, ...
        dragMagnitude, ...
        vehicle.propulsion.maxThrust);
end

%% Results
fprintf('\n');
fprintf('============================================\n');
fprintf('ARES CLOSED-LOOP VERTICAL FLIGHT\n');
fprintf('============================================\n');

fprintf('Simulation time       = %.2f s\n', t(end));
fprintf('Final altitude        = %.2f m\n', altitude(end));
fprintf('Final vertical speed  = %.2f m/s\n', verticalVelocity(end));
fprintf('Final mass            = %.2f kg\n', x(end,14));
fprintf('Maximum altitude      = %.2f m\n', max(altitude));
fprintf('Maximum throttle      = %.4f\n', max(throttle));
fprintf('Minimum throttle      = %.4f\n', min(throttle));

%% Plot altitude
figure;
plot(t, altitude, 'LineWidth', 1.5);
hold on;
yline(targetAltitude, '--');
grid on;
xlabel('Time [s]');
ylabel('Altitude [m]');
title('ARES Closed-Loop Altitude');
legend('Altitude', 'Target altitude', 'Location', 'best');

%% Plot vertical velocity
figure;
plot(t, verticalVelocity, 'LineWidth', 1.5);
grid on;
xlabel('Time [s]');
ylabel('Vertical velocity [m/s]');
title('ARES Vertical Velocity');

%% Plot throttle
figure;
plot(t, throttle, 'LineWidth', 1.5);
grid on;
xlabel('Time [s]');
ylabel('Throttle');
title('ARES Guidance-Control Throttle');
ylim([0 1.05]);

%% Plot mass
figure;
plot(t, x(:,14), 'LineWidth', 1.5);
grid on;
xlabel('Time [s]');
ylabel('Mass [kg]');
title('ARES Vehicle Mass');
