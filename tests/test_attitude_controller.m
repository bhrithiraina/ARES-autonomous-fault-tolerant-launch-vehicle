function tests = test_attitude_controller
% ARES attitude controller tests

tests = functiontests(localfunctions);

end

%% Initialize test data

function setup(testCase)

vehicle = ares_vehicle_parameters();

Kp = [0; 2.0; 2.0];
Kd = [0; 1.0; 1.0];

testCase.TestData.vehicle = vehicle;
testCase.TestData.Kp = Kp;
testCase.TestData.Kd = Kd;
testCase.TestData.targetAttitude = [0; 0; 0];

end

%% Test 1: Zero attitude and rate error

function test_ZeroAttitudeAndRateError(testCase)

vehicle = testCase.TestData.vehicle;
Kp = testCase.TestData.Kp;
Kd = testCase.TestData.Kd;
targetAttitude = testCase.TestData.targetAttitude;

attitude = [0; 0; 0];
angularRate = [0; 0; 0];

[pitch, yaw] = ares_attitude_controller( ...
    attitude, angularRate, targetAttitude, Kp, Kd, vehicle);

verifyLessThan(testCase, abs(pitch), 1e-10);
verifyLessThan(testCase, abs(yaw), 1e-10);

end

%% Test 2: Positive pitch error

function test_PositivePitchError(testCase)

vehicle = testCase.TestData.vehicle;
Kp = testCase.TestData.Kp;
Kd = testCase.TestData.Kd;
targetAttitude = testCase.TestData.targetAttitude;

attitude = [0; deg2rad(2); 0];
angularRate = [0; 0; 0];

[pitch, ~] = ares_attitude_controller( ...
    attitude, angularRate, targetAttitude, Kp, Kd, vehicle);

verifyGreaterThan(testCase, pitch, 0);

end

%% Test 3: Positive pitch rate

function test_PositivePitchRate(testCase)

vehicle = testCase.TestData.vehicle;
Kp = testCase.TestData.Kp;
Kd = testCase.TestData.Kd;
targetAttitude = testCase.TestData.targetAttitude;

attitude = [0; 0; 0];
angularRate = [0; deg2rad(5); 0];

[pitch, ~] = ares_attitude_controller( ...
    attitude, angularRate, targetAttitude, Kp, Kd, vehicle);

verifyGreaterThan(testCase, pitch, 0);

end

%% Test 4: TVC saturation

function test_TVCSaturation(testCase)

vehicle = testCase.TestData.vehicle;
Kp = testCase.TestData.Kp;
Kd = testCase.TestData.Kd;
targetAttitude = testCase.TestData.targetAttitude;

attitude = [0; deg2rad(30); deg2rad(-30)];
angularRate = [0; 0; 0];

[pitch, yaw] = ares_attitude_controller( ...
    attitude, angularRate, targetAttitude, Kp, Kd, vehicle);

limitDeg = vehicle.tvc.maxDeflectionDeg;

verifyLessThanOrEqual(testCase, abs(rad2deg(pitch)), ...
    limitDeg + 1e-10);

verifyLessThanOrEqual(testCase, abs(rad2deg(yaw)), ...
    limitDeg + 1e-10);

verifyEqual(testCase, abs(rad2deg(pitch)), limitDeg, ...
    'AbsTol', 1e-10);

verifyEqual(testCase, abs(rad2deg(yaw)), limitDeg, ...
    'AbsTol', 1e-10);

end