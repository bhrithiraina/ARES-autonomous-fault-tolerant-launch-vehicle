
function tests = test_acceleration_to_throttle
% ARES acceleration-to-throttle tests

tests = functiontests(localfunctions);

end

%% Initialize vehicle parameters before each test

function setup(testCase)

vehicle = ares_vehicle_parameters();

testCase.TestData.mass = vehicle.mass.initial;
testCase.TestData.gravity = vehicle.constants.g0;
testCase.TestData.maxThrust = vehicle.propulsion.maxThrust;

end

%% Test acceleration commands

function test_AccelerationCommands(testCase)

mass = testCase.TestData.mass;
gravity = testCase.TestData.gravity;
maxThrust = testCase.TestData.maxThrust;

accelerationCommands = [-20 -5 0 5 10];

for k = 1:length(accelerationCommands)

    accelerationCommand = accelerationCommands(k);

    throttleCommand = ares_acceleration_to_throttle( ...
        accelerationCommand, mass, gravity, maxThrust);

    verifyGreaterThanOrEqual(testCase, throttleCommand, 0);
    verifyLessThanOrEqual(testCase, throttleCommand, 1);

end

end

%% Hover validation

function test_HoverValidation(testCase)

mass = testCase.TestData.mass;
gravity = testCase.TestData.gravity;
maxThrust = testCase.TestData.maxThrust;

hoverThrottle = ares_acceleration_to_throttle( ...
    0, mass, gravity, maxThrust);

expectedHoverThrottle = (mass * gravity) / maxThrust;

verifyEqual(testCase, hoverThrottle, expectedHoverThrottle, ...
    'AbsTol', 1e-12);

end
