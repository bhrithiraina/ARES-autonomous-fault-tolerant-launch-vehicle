function tests = test_guidance_control_integration
% ARES guidance, control and vehicle dynamics integration test

tests = functiontests(localfunctions);

end

%% Guidance-control-dynamics integration

function test_GuidanceControlDynamics(testCase)

% Vehicle
vehicle = ares_vehicle_parameters();

% Initial state
x = ares_state_definition();

% Guidance parameters
targetAltitude = 100;
targetVelocity = 0;

altitudeGain = 0.02;
velocityGain = 0.20;

% Initial conditions
altitude = -x(3);

C_bn = ares_body_to_ned_dcm( ...
    x(7), x(8), x(9));

velocity_ned = C_bn * x(4:6);

verticalVelocity = -velocity_ned(3);

% Guidance
accelerationCommand = ares_guidance_acceleration( ...
    altitude, ...
    verticalVelocity, ...
    targetAltitude, ...
    targetVelocity, ...
    altitudeGain, ...
    velocityGain);

% Control
throttleCommand = ares_acceleration_to_throttle( ...
    accelerationCommand, ...
    x(13), ...
    vehicle.constants.g0, ...
    vehicle.propulsion.maxThrust);

% Vehicle dynamics
dx = ares_6dof_rhs(x, vehicle, throttleCommand);

% Validation
verifyGreaterThanOrEqual(testCase, throttleCommand, 0, ...
    'Throttle command is below zero.');

verifyLessThanOrEqual(testCase, throttleCommand, 1, ...
    'Throttle command exceeds one.');

verifyLessThanOrEqual(testCase, dx(13), 0, ...
    'Vehicle mass should not increase during powered flight.');

verifyTrue(testCase, all(isfinite(dx)), ...
    'Vehicle dynamics returned invalid derivatives.');

% Display results
fprintf('\nARES GUIDANCE + CONTROL INTEGRATION TEST\n');
fprintf('Altitude              = %.2f m\n', altitude);
fprintf('Vertical velocity     = %.2f m/s\n', verticalVelocity);
fprintf('Target altitude       = %.2f m\n', targetAltitude);
fprintf('Acceleration command  = %.4f m/s^2\n', ...
    accelerationCommand);
fprintf('Throttle command      = %.4f\n', throttleCommand);
fprintf('Mass                  = %.2f kg\n', x(13));
fprintf('Mass rate             = %.4f kg/s\n', dx(13));

end