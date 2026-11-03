function tests = test_acceleration_to_throttle_drag
% ARES DRAG-COMPENSATED ACCELERATION TO THROTTLE TEST

tests = functiontests(localfunctions);

end


function test_DragCompensatedThrottle(testCase)

% Vehicle parameters
vehicle = ares_vehicle_parameters();

mass = vehicle.mass.initial;
gravity = vehicle.constants.g0;
maxThrust = vehicle.propulsion.maxThrust;

% Test conditions
accelerationCommands = [-5 0 2 5];
dragMagnitude = 10000;  % [N]

fprintf('\n');
fprintf('============================================\n');
fprintf('ARES DRAG-COMPENSATED CONTROL TEST\n');
fprintf('============================================\n');

fprintf('\n');
fprintf('Acceleration [m/s^2]   Drag [N]   Throttle\n');
fprintf('--------------------------------------------\n');

% Run acceleration command cases
for k = 1:length(accelerationCommands)

    accelerationCommand = accelerationCommands(k);

    throttleCommand = ...
        ares_acceleration_to_throttle_drag( ...
        accelerationCommand, ...
        mass, ...
        gravity, ...
        dragMagnitude, ...
        maxThrust);

    fprintf('      %6.2f          %8.0f      %.4f\n', ...
        accelerationCommand, ...
        dragMagnitude, ...
        throttleCommand);

    % Throttle must remain within physical limits
    verifyGreaterThanOrEqual(testCase, throttleCommand, 0);
    verifyLessThanOrEqual(testCase, throttleCommand, 1);

end

% Zero acceleration case
% Required thrust: T = m*g + D

expectedThrust = mass * gravity + dragMagnitude;
expectedThrottle = expectedThrust / maxThrust;

actualThrottle = ...
    ares_acceleration_to_throttle_drag( ...
    0, mass, gravity, dragMagnitude, maxThrust);

verifyEqual(testCase, actualThrottle, expectedThrottle, ...
    'AbsTol', 1e-12, ...
    'Drag-compensated throttle calculation is incorrect.');

% Saturation test
highAcceleration = 10;

saturatedThrottle = ...
    ares_acceleration_to_throttle_drag( ...
    highAcceleration, mass, gravity, dragMagnitude, maxThrust);

verifyEqual(testCase, saturatedThrottle, 1, ...
    'Throttle did not saturate at 1.');

% Zero-drag comparison
baselineThrottle = ...
    ares_acceleration_to_throttle( ...
    0, mass, gravity, maxThrust);

dragCompensatedThrottle = ...
    ares_acceleration_to_throttle_drag( ...
    0, mass, gravity, dragMagnitude, maxThrust);

verifyGreaterThan(testCase, dragCompensatedThrottle, baselineThrottle, ...
    'Drag compensation did not increase throttle.');

fprintf('\n');
fprintf('Zero-drag throttle      = %.4f\n', baselineThrottle);
fprintf('With 10 kN drag         = %.4f\n', dragCompensatedThrottle);

fprintf('\n');
fprintf('ALL DRAG-COMPENSATED CONTROL TESTS PASSED\n');
fprintf('============================================\n');

end