function tests = test_closed_loop_vertical_flight
% ARES closed-loop vertical flight test

tests = functiontests(localfunctions);

end

%% Closed-loop vertical flight simulation

function test_ClosedLoopVerticalFlight(testCase)

% Vehicle
vehicle = ares_vehicle_parameters();

% Initial state
x0 = ares_state_definition();

% Mission target
targetAltitude = 100;
targetVelocity = 0;

% Guidance gains
altitudeGain = 0.02;
velocityGain = 0.20;

% Simulation
tspan = [0 30];

[t, x] = ode45( ...
    @(t,x) ares_closed_loop_rhs( ...
    t, x, vehicle, ...
    targetAltitude, ...
    targetVelocity, ...
    altitudeGain, ...
    velocityGain), ...
    tspan, ...
    x0);

% Calculate altitude and vertical velocity
altitude = zeros(size(t));
verticalVelocity = zeros(size(t));

for k = 1:length(t)

    C_bn = ares_body_to_ned_dcm( ...
        x(k,7), ...
        x(k,8), ...
        x(k,9));

    velocity_ned = C_bn * x(k,4:6).';

    altitude(k) = -x(k,3);

    verticalVelocity(k) = -velocity_ned(3);

end

% Final values
finalAltitude = altitude(end);
finalVelocity = verticalVelocity(end);

% Assertions
verifyGreaterThan(testCase, finalAltitude, 90, ...
    'Vehicle did not reach the target altitude region.');

verifyLessThan(testCase, finalAltitude, 110, ...
    'Vehicle exceeded the acceptable altitude region.');

verifyLessThan(testCase, abs(finalVelocity), 1, ...
    'Vehicle did not stabilize its vertical velocity.');

verifyLessThanOrEqual(testCase, ...
    max(x(:,13)), vehicle.mass.initial + 1e-9, ...
    'Vehicle mass exceeded initial mass.');

verifyGreaterThanOrEqual(testCase, ...
    min(x(:,13)), vehicle.mass.dry - 1e-9, ...
    'Vehicle mass dropped below dry mass.');

% Display results
fprintf('\nARES CLOSED-LOOP VERTICAL FLIGHT TEST\n');
fprintf('Final altitude       = %.2f m\n', finalAltitude);
fprintf('Target altitude      = %.2f m\n', targetAltitude);
fprintf('Final vertical speed = %.2f m/s\n', finalVelocity);
fprintf('Final mass           = %.2f kg\n', x(end,13));

end