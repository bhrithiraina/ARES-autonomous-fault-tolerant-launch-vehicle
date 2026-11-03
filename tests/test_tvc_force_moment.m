function tests = test_tvc_force_moment
% ARES TVC force and moment tests

tests = functiontests(localfunctions);

end

%% Initialize vehicle parameters before each test

function setup(testCase)

vehicle = ares_vehicle_parameters();

testCase.TestData.vehicle = vehicle;
testCase.TestData.thrust = vehicle.propulsion.maxThrust;

end

%% Zero TVC

function test_ZeroTVC(testCase)

vehicle = testCase.TestData.vehicle;
thrust = testCase.TestData.thrust;

[force, moment, direction] = ...
    ares_tvc_force_moment(thrust, 0, 0, vehicle);

verifyEqual(testCase, direction, [1; 0; 0], ...
    'AbsTol', 1e-12);

verifyEqual(testCase, force, [thrust; 0; 0], ...
    'AbsTol', 1e-9);

verifyEqual(testCase, moment, [0; 0; 0], ...
    'AbsTol', 1e-9);

end

%% Positive pitch

function test_PositivePitch(testCase)

vehicle = testCase.TestData.vehicle;
thrust = testCase.TestData.thrust;

pitchCommand = deg2rad(5);

[force, moment, ~] = ...
    ares_tvc_force_moment(thrust, pitchCommand, 0, vehicle);

verifyLessThan(testCase, force(3), 0);
verifyLessThan(testCase, moment(2), 0);

end

%% Positive yaw

function test_PositiveYaw(testCase)

vehicle = testCase.TestData.vehicle;
thrust = testCase.TestData.thrust;

yawCommand = deg2rad(5);

[force, moment, ~] = ...
    ares_tvc_force_moment(thrust, 0, yawCommand, vehicle);

verifyGreaterThan(testCase, force(2), 0);
verifyLessThan(testCase, moment(3), 0);

end

%% Magnitude check

function test_MagnitudeCheck(testCase)

vehicle = testCase.TestData.vehicle;
thrust = testCase.TestData.thrust;

pitchCommand = deg2rad(5);

[force, moment, ~] = ...
    ares_tvc_force_moment(thrust, pitchCommand, 0, vehicle);

leverArm = vehicle.cg.x_initial;

expectedMomentPitch = leverArm * abs(force(3));

verifyEqual(testCase, abs(moment(2)), expectedMomentPitch, ...
    'AbsTol', 1e-6);

end

%% Saturation

function test_Saturation(testCase)

vehicle = testCase.TestData.vehicle;
thrust = testCase.TestData.thrust;

[forceSaturated, momentSaturated, ~] = ...
    ares_tvc_force_moment( ...
    thrust, deg2rad(20), deg2rad(20), vehicle);

[forceLimited, momentLimited, ~] = ...
    ares_tvc_force_moment( ...
    thrust, vehicle.tvc.maxDeflectionRad, ...
    vehicle.tvc.maxDeflectionRad, vehicle);

verifyEqual(testCase, forceSaturated, forceLimited, ...
    'AbsTol', 1e-9);

verifyEqual(testCase, momentSaturated, momentLimited, ...
    'AbsTol', 1e-6);

end