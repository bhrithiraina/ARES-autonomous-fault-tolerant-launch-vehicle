%% ARES EXTERNAL THROTTLE COMMAND TEST
%
% Validates that the 6DOF dynamics model accepts
% an externally supplied throttle command.

clear;
clc;
close all;

%% Vehicle and initial state

vehicle = ares_vehicle_parameters();
x = ares_state_definition();

%% Test throttle commands

throttleCommands = [0.0 0.5 1.0];

fprintf('\n');
fprintf('============================================\n');
fprintf('ARES EXTERNAL THROTTLE COMMAND TEST\n');
fprintf('============================================\n');

fprintf('\n');
fprintf('Command     Actual Throttle     Thrust [N]     Mass Flow [kg/s]\n');
fprintf('----------------------------------------------------------------\n');

for k = 1:length(throttleCommands)

    throttleCommand = throttleCommands(k);

    [thrust, massFlow, actualThrottle] = ...
        ares_thrust_model(throttleCommand, vehicle);

    % Call the 6DOF dynamics using the same external command
    dx = ares_6dof_rhs(x, vehicle, throttleCommand);

    fprintf(' %.2f            %.2f          %10.2f        %10.4f\n', ...
        throttleCommand, ...
        actualThrottle, ...
        thrust, ...
        massFlow);

    % Basic consistency checks
    assert(abs(actualThrottle - throttleCommand) < 1e-12, ...
        'Throttle command was not passed correctly.');

    assert(abs(dx(13) + massFlow) < 1e-12, ...
        'Mass derivative does not match propulsion mass flow.');

end

fprintf('\n');
fprintf('ALL EXTERNAL THROTTLE TESTS PASSED\n');
fprintf('============================================\n');