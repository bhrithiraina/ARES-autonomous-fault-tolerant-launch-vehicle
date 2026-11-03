function tests = test_tvc_direction
% ARES TVC direction tests

tests = functiontests(localfunctions);

end

%% Initialize vehicle parameters before each test

function setup(testCase)

vehicle = ares_vehicle_parameters();
testCase.TestData.vehicle = vehicle;

end

%% Zero deflection

function test_ZeroDeflection(testCase)

vehicle = testCase.TestData.vehicle;

direction = ares_tvc_direction(0, 0, vehicle);

verifyEqual(testCase, direction, [1; 0; 0], ...
    'AbsTol', 1e-12);

end

%% Positive pitch

function test_PositivePitch(testCase)

vehicle = testCase.TestData.vehicle;

pitchCommand = deg2rad(5);

direction = ares_tvc_direction(pitchCommand, 0, vehicle);

verifyEqual(testCase, norm(direction), 1, 'AbsTol', 1e-12);
verifyLessThan(testCase, direction(3), 0);

end

%% Positive yaw

function test_PositiveYaw(testCase)

vehicle = testCase.TestData.vehicle;

yawCommand = deg2rad(5);

direction = ares_tvc_direction(0, yawCommand, vehicle);

verifyEqual(testCase, norm(direction), 1, 'AbsTol', 1e-12);
verifyGreaterThan(testCase, direction(2), 0);

end

%% Command saturation

function test_CommandSaturation(testCase)

vehicle = testCase.TestData.vehicle;

direction = ares_tvc_direction( ...
    deg2rad(20), deg2rad(-20), vehicle);

expectedPitch = deg2rad(5);
expectedYaw = deg2rad(-5);

expectedDirection = [
    cos(expectedPitch) * cos(expectedYaw);
    sin(expectedYaw);
    -sin(expectedPitch)
    ];

expectedDirection = expectedDirection / norm(expectedDirection);

verifyEqual(testCase, direction, expectedDirection, ...
    'AbsTol', 1e-12);

end