function tests = test_integrated_aerodynamics
tests = functiontests(localfunctions);
end

function testIntegratedAerodynamics(testCase)

%% Vehicle parameters
vehicle = ares_vehicle_parameters();

%% Test conditions
altitudes = [0, 5000, 10000, 11000];

velocities = [
    100;
    272.24;
    340.30;
    408.36
    ];

%% Display header
fprintf('\n');
fprintf('============================================================\n');
fprintf('ARES INTEGRATED AERODYNAMICS TEST\n');
fprintf('============================================================\n');

fprintf('\n');
fprintf('Altitude   Velocity   Density     Temp      Sound     Mach\n');
fprintf('  [m]       [m/s]    [kg/m^3]     [K]      [m/s]      [-]\n');
fprintf('------------------------------------------------------------\n');

%% Run integrated tests
for k = 1:length(altitudes)

    altitude = altitudes(k);
    velocity = velocities(k);

    velocityBody = [velocity; 0; 0];

    %% Atmosphere
    temperature = ares_temperature(altitude);
    pressure = ares_pressure(altitude);
    density = ares_atmosphere(altitude);

    %% Speed of sound
    speedOfSound = ares_speed_of_sound(altitude);

    %% Mach number
    mach = ares_mach_number(velocityBody, altitude);

    %% Drag model
    [dragForce, dynamicPressure, dragMagnitude, ...
        machFromDrag, Cd] = ...
        ares_drag(velocityBody, altitude, vehicle);

    %% Display results
    fprintf('%6.0f     %8.2f    %8.4f   %7.2f   %8.2f   %7.4f\n', ...
        altitude, velocity, density, temperature, speedOfSound, mach);

    fprintf('          Pressure = %10.2f Pa | q = %10.2f Pa | ', ...
        pressure, dynamicPressure);

    fprintf('Cd = %.4f | Drag = %10.2f N\n', ...
        Cd, dragMagnitude);

    %% Consistency checks
    verifyLessThan(testCase, abs(mach - machFromDrag), 1e-10, ...
        'Mach number mismatch between models.');

    verifyLessThan(testCase, ...
        abs(mach - velocity/speedOfSound), 1e-10, ...
        'Mach number calculation is inconsistent.');

    verifyGreaterThanOrEqual(testCase, dynamicPressure, 0, ...
        'Dynamic pressure must be non-negative.');

    verifyGreaterThanOrEqual(testCase, dragMagnitude, 0, ...
        'Drag magnitude must be non-negative.');

    verifyLessThan(testCase, ...
        abs(norm(dragForce) - dragMagnitude), 1e-10, ...
        'Drag vector magnitude does not match drag magnitude.');

end

fprintf('============================================================\n');
fprintf('ALL INTEGRATED AERODYNAMIC TESTS PASSED\n');
fprintf('============================================================\n');

end