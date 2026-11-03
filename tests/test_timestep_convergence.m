function tests = test_timestep_convergence
tests = functiontests(localfunctions);
end

function testTimestepConvergence(testCase)

%% Vehicle
vehicle = ares_vehicle_parameters();

%% Timesteps to test
dt_values = [0.1, 0.05, 0.01];

%% Simulation duration
tFinal = 30;

%% Storage
finalAltitude = zeros(size(dt_values));
finalVelocity = zeros(size(dt_values));
finalMass = zeros(size(dt_values));

%% Run each timestep
for i = 1:length(dt_values)

    dt = dt_values(i);

    %% Initial state
    x = ares_state_definition();

    % Vertical launch orientation
    x(8) = deg2rad(90);

    %% Time vector
    time = 0:dt:tFinal;

    %% Time integration
    for k = 1:length(time)-1

        dx = ares_6dof_rhs(x, vehicle);

        x = x + dx * dt;

    end

    %% Store final results
    finalAltitude(i) = -x(3);
    finalVelocity(i) = x(4);
    finalMass(i) = x(13);

end

%% Display results
fprintf('\n============================================\n');
fprintf('ARES TIMESTEP CONVERGENCE TEST\n');
fprintf('============================================\n');

fprintf('\n');
fprintf('   dt [s]     Altitude [m]     Velocity [m/s]     Mass [kg]\n');
fprintf('-------------------------------------------------------------\n');

for i = 1:length(dt_values)

    fprintf('   %6.2f       %10.4f        %10.4f       %10.4f\n', ...
        dt_values(i), ...
        finalAltitude(i), ...
        finalVelocity(i), ...
        finalMass(i));

end

fprintf('\n============================================\n');

%% Basic validity checks
verifyTrue(testCase, all(isfinite(finalAltitude)), ...
    'Final altitude contains invalid values.');

verifyTrue(testCase, all(isfinite(finalVelocity)), ...
    'Final velocity contains invalid values.');

verifyTrue(testCase, all(isfinite(finalMass)), ...
    'Final mass contains invalid values.');

verifyTrue(testCase, all(finalMass > 0), ...
    'Final mass must be positive.');

end