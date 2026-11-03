function tests = test_tvc_actuator
% ARES TVC actuator tests

tests = functiontests(localfunctions);

end

%% Initialize vehicle parameters before each test

function setup(testCase)

vehicle = ares_vehicle_parameters();

testCase.TestData.vehicle = vehicle;

end

%% Test 1: Normal actuator operation

function test_NormalActuatorOperation(testCase)

vehicle = testCase.TestData.vehicle;

command = [deg2rad(3); deg2rad(-2)];

fault.enabled = false;
fault.type = 'none';
fault.stuckDeflection = [0; 0];

[actual, faultActive] = ...
    ares_tvc_actuator(command, fault, vehicle);

verifyEqual(testCase, actual, command, 'AbsTol', 1e-10);
verifyFalse(testCase, faultActive);

end

%% Test 2: Stuck actuator

function test_StuckActuator(testCase)

vehicle = testCase.TestData.vehicle;

command = [deg2rad(3); deg2rad(-2)];

fault.enabled = true;
fault.type = 'stuck';
fault.stuckDeflection = [deg2rad(1); deg2rad(-1)];

[actual, faultActive] = ...
    ares_tvc_actuator(command, fault, vehicle);

verifyEqual(testCase, actual, fault.stuckDeflection, ...
    'AbsTol', 1e-10);
verifyTrue(testCase, faultActive);

end

%% Test 3: Command saturation

function test_CommandSaturation(testCase)

vehicle = testCase.TestData.vehicle;

fault.enabled = false;
fault.type = 'none';
fault.stuckDeflection = [0; 0];

command = [deg2rad(8); deg2rad(-8)];

[actual, ~] = ...
    ares_tvc_actuator(command, fault, vehicle);

verifyEqual(testCase, actual(1), ...
    vehicle.tvc.maxDeflectionRad, 'AbsTol', 1e-10);

verifyEqual(testCase, actual(2), ...
    -vehicle.tvc.maxDeflectionRad, 'AbsTol', 1e-10);

end