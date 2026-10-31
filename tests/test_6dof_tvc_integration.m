
function tests = test_6dof_tvc_integration
% ARES 6DOF TVC integration tests

tests = functiontests(localfunctions);

end

%% Shared setup: runs before each test

function setupOnce(testCase)

vehicle = ares_vehicle_parameters();
x = ares_state_definition();

testCase.TestData.vehicle = vehicle;
testCase.TestData.x = x;
testCase.TestData.throttleCommand = 1.0;

end

%% Test 1: Zero TVC

function test_ZeroTVC(testCase)

vehicle = testCase.TestData.vehicle;
x = testCase.TestData.x;
throttleCommand = testCase.TestData.throttleCommand;

dx = ares_6dof_rhs(x, vehicle, throttleCommand, 0, 0);

verifyLessThan(testCase, abs(dx(11)), 1e-10);
verifyLessThan(testCase, abs(dx(12)), 1e-10);

end

%% Test 2: Positive 5-degree pitch TVC

function test_5DegreePitchTVC(testCase)

vehicle = testCase.TestData.vehicle;
x = testCase.TestData.x;
throttleCommand = testCase.TestData.throttleCommand;

pitchCommand = vehicle.tvc.maxDeflectionRad;

dx = ares_6dof_rhs(x, vehicle, throttleCommand, pitchCommand, 0);

expectedMoment = -10 * vehicle.propulsion.maxThrust * sin(pitchCommand);
expectedAngularAcceleration = expectedMoment / vehicle.inertia.Iyy;

verifyEqual(testCase, dx(11), expectedAngularAcceleration, ...
    'AbsTol', 1e-10);

end

%% Test 3: Positive 5-degree yaw TVC

function test_5DegreeYawTVC(testCase)

vehicle = testCase.TestData.vehicle;
x = testCase.TestData.x;
throttleCommand = testCase.TestData.throttleCommand;

yawCommand = vehicle.tvc.maxDeflectionRad;

dx = ares_6dof_rhs(x, vehicle, throttleCommand, 0, yawCommand);

expectedMoment = -10 * vehicle.propulsion.maxThrust * sin(yawCommand);
expectedAngularAcceleration = expectedMoment / vehicle.inertia.Izz;

verifyEqual(testCase, dx(12), expectedAngularAcceleration, ...
    'AbsTol', 1e-10);

end
