function tests = test_attitude_closed_loop_fault_input
% ARES closed-loop actuator fault input tests

tests = functiontests(localfunctions);

end

%% Initialize test data

function setup(testCase)

vehicle = ares_vehicle_parameters();
x = ares_state_definition();

x(13) = vehicle.mass.initial;
x(7:9) = [0; deg2rad(2); deg2rad(2)];
x(10:12) = 0;

targetAttitude = [0; 0; 0];

Kp = [0; 2; 2];
Kd = [0; 1; 1];

throttleCommand = 0.5;

testCase.TestData.vehicle = vehicle;
testCase.TestData.initialState = x;
testCase.TestData.targetAttitude = targetAttitude;
testCase.TestData.Kp = Kp;
testCase.TestData.Kd = Kd;
testCase.TestData.throttleCommand = throttleCommand;

end

%% Test 1: Existing call without fault input

function test_DefaultHealthyActuator(testCase)

vehicle = testCase.TestData.vehicle;
x = testCase.TestData.initialState;
targetAttitude = testCase.TestData.targetAttitude;
Kp = testCase.TestData.Kp;
Kd = testCase.TestData.Kd;
throttleCommand = testCase.TestData.throttleCommand;

dxHealthy = ares_attitude_closed_loop_rhs( ...
    0, x, vehicle, targetAttitude, ...
    Kp, Kd, throttleCommand);

verifyTrue(testCase, all(isfinite(dxHealthy)), ...
    'Default healthy-actuator call returned invalid values.');

end

%% Test 2: Explicit healthy actuator

function test_ExplicitHealthyActuator(testCase)

vehicle = testCase.TestData.vehicle;
x = testCase.TestData.initialState;
targetAttitude = testCase.TestData.targetAttitude;
Kp = testCase.TestData.Kp;
Kd = testCase.TestData.Kd;
throttleCommand = testCase.TestData.throttleCommand;

dxHealthy = ares_attitude_closed_loop_rhs( ...
    0, x, vehicle, targetAttitude, ...
    Kp, Kd, throttleCommand);

healthyFault.enabled = false;
healthyFault.type = 'none';
healthyFault.stuckDeflection = [0; 0];

dxExplicitHealthy = ares_attitude_closed_loop_rhs( ...
    0, x, vehicle, targetAttitude, ...
    Kp, Kd, throttleCommand, healthyFault);

verifyTrue(testCase, all(isfinite(dxExplicitHealthy)), ...
    'Explicit healthy-actuator call returned invalid values.');

verifyEqual(testCase, dxHealthy, dxExplicitHealthy, ...
    'AbsTol', 1e-10);

end

%% Test 3: Stuck actuator

function test_StuckActuator(testCase)

vehicle = testCase.TestData.vehicle;
x = testCase.TestData.initialState;
targetAttitude = testCase.TestData.targetAttitude;
Kp = testCase.TestData.Kp;
Kd = testCase.TestData.Kd;
throttleCommand = testCase.TestData.throttleCommand;

healthyFault.enabled = false;
healthyFault.type = 'none';
healthyFault.stuckDeflection = [0; 0];

dxHealthy = ares_attitude_closed_loop_rhs( ...
    0, x, vehicle, targetAttitude, ...
    Kp, Kd, throttleCommand, healthyFault);

stuckFault.enabled = true;
stuckFault.type = 'stuck';
stuckFault.stuckDeflection = [deg2rad(1); 0];

dxFault = ares_attitude_closed_loop_rhs( ...
    0, x, vehicle, targetAttitude, ...
    Kp, Kd, throttleCommand, stuckFault);

verifyTrue(testCase, all(isfinite(dxFault)), ...
    'Stuck-actuator call returned invalid values.');

verifyGreaterThan(testCase, norm(dxFault - dxHealthy), 1e-6, ...
    'Stuck actuator should change the vehicle response.');

end