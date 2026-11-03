function tests = test_tvc_actuator_fault_integration
tests = functiontests(localfunctions);
end

function testActuatorFaultIntegration(testCase)

%% Load vehicle parameters
vehicle = ares_vehicle_parameters();

%% Create initial state
x = ares_state_definition();

% Set mass to initial vehicle mass
x(13) = vehicle.mass.initial;

% Remove initial attitude and angular rates
x(7:12) = 0;

%% Test 1: Healthy actuator
healthyFault.enabled = false;
healthyFault.type = 'none';
healthyFault.stuckDeflection = [0; 0];

dxHealthy = ares_6dof_rhs( ...
    x, vehicle, 1, 0, 0, healthyFault);

fprintf('ARES TVC ACTUATOR FAULT INTEGRATION TEST\n');
fprintf('============================================\n\n');

fprintf('TEST 1: HEALTHY ACTUATOR\n');

fprintf('Pitch angular acceleration: %.6f rad/s^2\n', ...
    dxHealthy(11));

fprintf('Yaw angular acceleration:   %.6f rad/s^2\n\n', ...
    dxHealthy(12));

%% Test 2: Stuck actuator
stuckFault.enabled = true;
stuckFault.type = 'stuck';
stuckFault.stuckDeflection = [deg2rad(1); 0];

dxFault = ares_6dof_rhs( ...
    x, vehicle, 1, 0, 0, stuckFault);

fprintf('TEST 2: STUCK ACTUATOR\n');

fprintf('Pitch angular acceleration: %.6f rad/s^2\n', ...
    dxFault(11));

fprintf('Yaw angular acceleration:   %.6f rad/s^2\n\n', ...
    dxFault(12));

%% Verify expected behaviour
verifyLessThan(testCase, abs(dxHealthy(11)), 1e-10, ...
    'Healthy actuator should produce zero pitch acceleration.');

verifyLessThan(testCase, abs(dxHealthy(12)), 1e-10, ...
    'Healthy actuator should produce zero yaw acceleration.');

verifyGreaterThan(testCase, abs(dxFault(11)), 1e-6, ...
    'Stuck pitch actuator should produce pitch acceleration.');

verifyLessThan(testCase, abs(dxFault(12)), 1e-10, ...
    'No yaw deflection should produce zero yaw acceleration.');

fprintf('============================================\n');
fprintf('ALL ACTUATOR FAULT INTEGRATION TESTS PASSED\n');

end