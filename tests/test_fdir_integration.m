function tests = test_fdir_integration
% ARES FDIR MULTI-FAULT INTEGRATION TEST

tests = functiontests(localfunctions);

end


function test_MultiFaultIntegration(testCase)

fprintf('ARES FDIR MULTI-FAULT INTEGRATION TEST\n');
fprintf('=====================================\n\n');

% Vehicle and simulation setup
vehicle = ares_vehicle_parameters();
x0 = ares_state_definition();

x0(13) = vehicle.mass.initial;

% Initial attitude error
x0(7:9) = [0; deg2rad(2); deg2rad(2)];

% Initial angular rates
x0(10:12) = 0;

% Controller parameters
targetAttitude = [0; 0; 0];

Kp = [0; 2; 2];
Kd = [0; 1; 1];

throttleCommand = 0.5;

tspan = [0 10];

% Fault cases
faultMagnitudesDeg = [-3 -1 0 1 3];

expectedFaultTypes = {
    'negative pitch TVC stuck'
    'negative pitch TVC stuck'
    'healthy'
    'positive pitch TVC stuck'
    'positive pitch TVC stuck'
};

% Run test cases
for i = 1:numel(faultMagnitudesDeg)

    stuckPitchDeg = faultMagnitudesDeg(i);

    % Configure fault
    if stuckPitchDeg == 0

        fault.enabled = false;
        fault.type = 'none';
        fault.stuckDeflection = [0; 0];

    else

        fault.enabled = true;
        fault.type = 'stuck';
        fault.stuckDeflection = [
            deg2rad(stuckPitchDeg);
            0
        ];

    end

    % Run simulation
    [tFault, xFault] = ode45( ...
        @(t,x) ares_attitude_closed_loop_rhs( ...
        t, x, vehicle, targetAttitude, ...
        Kp, Kd, throttleCommand, fault), ...
        tspan, x0);

    % Extract pitch response
    pitchFault = rad2deg(xFault(:,8));
    pitchRateFault = rad2deg(xFault(:,11));

    % Detect divergence
    idxNegative90 = find(pitchFault <= -90, 1, 'first');
    idxPositive90 = find(pitchFault >= 90, 1, 'first');

    divergenceTime = NaN;
    divergenceRate = NaN;

    if ~isempty(idxNegative90)

        divergenceTime = tFault(idxNegative90);
        divergenceRate = pitchRateFault(idxNegative90);

    elseif ~isempty(idxPositive90)

        divergenceTime = tFault(idxPositive90);
        divergenceRate = pitchRateFault(idxPositive90);

    end

    % Run FDIR
    [faultDetected, faultType] = ...
        ares_fdir_pipeline( ...
        divergenceTime, divergenceRate);

    % Verify classification
    expectedType = expectedFaultTypes{i};

    verifyEqual(testCase, faultType, expectedType, ...
        sprintf('Incorrect fault classification for %+.0f deg.', ...
        stuckPitchDeg));

    if stuckPitchDeg == 0

        verifyFalse(testCase, faultDetected, ...
            'Healthy actuator was incorrectly detected as faulty.');

    else

        verifyTrue(testCase, faultDetected, ...
            sprintf('Fault was not detected for %+.0f deg.', ...
            stuckPitchDeg));

    end

    fprintf( ...
        'Test %+.0f deg: detected=%d, type=%s\n', ...
        stuckPitchDeg, ...
        faultDetected, ...
        faultType);

end

fprintf('\nALL FDIR MULTI-FAULT INTEGRATION TESTS PASSED\n');

end