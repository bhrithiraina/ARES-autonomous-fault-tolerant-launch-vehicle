function tests = test_attitude_closed_loop_rhs
% ARES closed-loop attitude integration tests

tests = functiontests(localfunctions);

end

%% Initialize test data

function setup(testCase)

vehicle = ares_vehicle_parameters();
x = ares_state_definition();

x(7:9) = [0; 0; 0];

Kp = [0; 2.0; 2.0];
Kd = [0; 1.0; 1.0];

testCase.TestData.vehicle = vehicle;
testCase.TestData.initialState = x;
testCase.TestData.Kp = Kp;
testCase.TestData.Kd = Kd;
testCase.TestData.targetAttitude = [0; 0; 0];
testCase.TestData.throttleCommand = 1.0;

end

%% Test 1: Zero attitude error

function test_ZeroAttitudeError(testCase)

vehicle = testCase.TestData.vehicle;
x = testCase.TestData.initialState;
Kp = testCase.TestData.Kp;
Kd = testCase.TestData.Kd;
targetAttitude = testCase.TestData.targetAttitude;
throttleCommand = testCase.TestData.throttleCommand;

dx = ares_attitude_closed_loop_rhs( ...
    0, x, vehicle, targetAttitude, ...
    Kp, Kd, throttleCommand);

verifyLessThan(testCase, abs(dx(11)), 1e-10);
verifyLessThan(testCase, abs(dx(12)), 1e-10);

end

%% Test 2: Positive pitch error

function test_PositivePitchError(testCase)

vehicle = testCase.TestData.vehicle;
x = testCase.TestData.initialState;
Kp = testCase.TestData.Kp;
Kd = testCase.TestData.Kd;
targetAttitude = testCase.TestData.targetAttitude;
throttleCommand = testCase.TestData.throttleCommand;

x(8) = deg2rad(2);

dx = ares_attitude_closed_loop_rhs( ...
    0, x, vehicle, targetAttitude, ...
    Kp, Kd, throttleCommand);

verifyLessThan(testCase, dx(11), 0);

end

%% Test 3: Positive yaw error

function test_PositiveYawError(testCase)

vehicle = testCase.TestData.vehicle;
x = testCase.TestData.initialState;
Kp = testCase.TestData.Kp;
Kd = testCase.TestData.Kd;
targetAttitude = testCase.TestData.targetAttitude;
throttleCommand = testCase.TestData.throttleCommand;

x(9) = deg2rad(2);

dx = ares_attitude_closed_loop_rhs( ...
    0, x, vehicle, targetAttitude, ...
    Kp, Kd, throttleCommand);

verifyLessThan(testCase, dx(12), 0);

end

%% Test 4: Positive pitch angular rate

function test_PositivePitchAngularRate(testCase)

vehicle = testCase.TestData.vehicle;
x = testCase.TestData.initialState;
Kp = testCase.TestData.Kp;
Kd = testCase.TestData.Kd;
targetAttitude = testCase.TestData.targetAttitude;
throttleCommand = testCase.TestData.throttleCommand;

x(11) = deg2rad(5);

dx = ares_attitude_closed_loop_rhs( ...
    0, x, vehicle, targetAttitude, ...
    Kp, Kd, throttleCommand);

verifyLessThan(testCase, dx(11), 0);

end